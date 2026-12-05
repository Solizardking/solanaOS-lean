import { extendClient } from '@solana/kit';

import { type FetchLike, joinUrl, parseBody, PaymentRequiredError, readEnv, requestJson, resolveFetch, sendRequest, SolanaOSHttpError } from './http';

/** An OpenAI-compatible chat endpoint (Musebook gateway, Musebook infer, OpenRouter, or your own). */
export interface ChatEndpoint {
    name: string;
    /** Base URL including the version segment, e.g. `https://gateway.musebook.trade/v1`. */
    baseUrl: string;
    /** Model id, or `'auto'` to pick from the endpoint's `/models` list (prefers ids with "lean"/"prover"). */
    model: string;
    /** Optional bearer key. Never bundled: pass it at runtime or via env. */
    apiKey?: string;
    headers?: Record<string, string>;
}

export const MUSEBOOK_GATEWAY_URL = 'https://gateway.musebook.trade/v1';
export const MUSEBOOK_INFER_URL = 'https://infer.musebook.trade/v1';
export const OPENROUTER_URL = 'https://openrouter.ai/api/v1';
export const MUSEBOOK_PROVER_URL = 'https://musebook-prover.fly.dev';
export const DEFAULT_OPENROUTER_MODEL = 'qwen/qwen4-35b-a3b';

export interface LeanProverConfig {
    /** Ordered fallback chain. Defaults to gateway -> infer -> OpenRouter (only if a key is available). */
    endpoints?: ChatEndpoint[];
    /** Model for the Musebook gateway. Default `MUSEBOOK_PROVER_MODEL` env or `'auto'`. */
    gatewayModel?: string;
    /** Model for Musebook infer. Default `'deepseek-v4.1-flash'`. infer is x402: without payment it returns 402 and the kit falls through. */
    inferModel?: string;
    /** OpenRouter key. Default `OPENROUTER_API_KEY` env (server-side only; never ship it to a browser). */
    openRouterApiKey?: string;
    /** Default `OPENROUTER_MODEL` env or `qwen/qwen4-35b-a3b`. */
    openRouterModel?: string;
    /** lean-prover HTTP API (prove/verify with the Lean kernel). Default `LEAN_PROVER_URL` env or `https://musebook-prover.fly.dev`. */
    proverUrl?: string;
    /** Bearer token for the lean-prover API. Default `LEAN_PROVER_TOKEN` env. Never bundled. */
    proverToken?: string;
    timeoutMs?: number;
    fetch?: FetchLike;
}

export interface ChatMessage {
    role: 'system' | 'user' | 'assistant';
    content: string;
}

export interface CompletionResult {
    endpoint: string;
    model: string;
    content: string;
    /** Gateway receipt / attestation block (`_clawd`) when the endpoint returns one. */
    receipt?: unknown;
    attempts: FallbackAttempt[];
}

export interface FallbackAttempt {
    endpoint: string;
    model?: string;
    ok: boolean;
    status?: number;
    error?: string;
}

export class ProverFallbackError extends Error {
    readonly attempts: FallbackAttempt[];
    constructor(attempts: FallbackAttempt[]) {
        super(`every prover endpoint failed: ${attempts.map(a => `${a.endpoint}(${a.status ?? a.error})`).join(', ')}`);
        this.name = 'ProverFallbackError';
        this.attempts = attempts;
    }
}

export interface ModelInfo {
    id: string;
    kind?: string;
    [k: string]: unknown;
}

export interface ProofSuggestion extends CompletionResult {
    /** Lean source extracted from the model reply. NOT verified: pass it to `verify()`. */
    lean: string;
    verified: false;
}

export interface VerifyOptions {
    /** Original source: the verifier then also proves the theorem statements did not change. */
    original?: string;
    project?: 'core' | 'mathlib';
    allowNative?: boolean;
}

export interface VerifyResult {
    type: 'result';
    kind: 'verify';
    verified?: boolean;
    verdict?: string;
    text?: string;
    [k: string]: unknown;
}

export interface ProveOptions {
    project?: 'core' | 'mathlib';
    model?: 'local' | 'none';
    holeSeconds?: number;
    maxTactics?: number;
    maxOutputTokens?: number;
    allowNative?: boolean;
}

export interface ProveResult {
    type: 'result';
    kind: 'prove';
    verified: boolean;
    verdict: string;
    solved: number;
    remaining: number;
    proved_source: string | null;
    holes: Array<Record<string, unknown>>;
    [k: string]: unknown;
}

export type ProverEvent =
    | { type: 'log'; line: string }
    | { type: 'model_start' | 'model_delta' | 'model_end'; [k: string]: unknown }
    | ProveResult
    | VerifyResult
    | { type: 'error'; status?: number; error: string };

export interface ProverStatus {
    lean: string;
    projects: string[];
    model: string;
    model_ready: boolean;
    busy: boolean;
}

export const LEAN_PROOF_SYSTEM_PROMPT =
    'You are a Lean 4 proof assistant. Replace every `sorry` with a complete proof. ' +
    'Never change theorem statements, never add axioms, never use sorry, admit or native_decide. ' +
    'Reply with the full Lean file in one ```lean code block.';

export function extractLean(reply: string): string {
    const blocks = [...reply.matchAll(/```(?:lean4?|)\s*\n([\s\S]*?)```/g)].map(m => m[1] ?? '');
    if (blocks.length === 0) return reply.trim();
    return blocks.reduce((a, b) => (b.length > a.length ? b : a)).trim();
}

export function defaultEndpoints(config: LeanProverConfig = {}): ChatEndpoint[] {
    const out: ChatEndpoint[] = [
        { name: 'musebook-gateway', baseUrl: MUSEBOOK_GATEWAY_URL, model: config.gatewayModel ?? readEnv('MUSEBOOK_PROVER_MODEL') ?? 'auto' },
        { name: 'musebook-infer', baseUrl: MUSEBOOK_INFER_URL, model: config.inferModel ?? 'deepseek-v4.1-flash' },
    ];
    const key = config.openRouterApiKey ?? readEnv('OPENROUTER_API_KEY');
    if (key) {
        out.push({
            name: 'openrouter',
            baseUrl: OPENROUTER_URL,
            model: config.openRouterModel ?? readEnv('OPENROUTER_MODEL') ?? DEFAULT_OPENROUTER_MODEL,
            apiKey: key,
            headers: { 'X-Title': 'Musebook SolanaOS kit' },
        });
    }
    return out;
}

export function pickModel(models: ModelInfo[]): string | undefined {
    const chat = models.filter(m => !m.kind || m.kind === 'chat');
    return (chat.find(m => /lean|prover/i.test(m.id)) ?? chat[0])?.id;
}

function authHeaders(e: { apiKey?: string; headers?: Record<string, string> }): Record<string, string> {
    return { ...(e.headers ?? {}), ...(e.apiKey ? { authorization: `Bearer ${e.apiKey}` } : {}) };
}

export function createLeanProverApi(config: LeanProverConfig = {}) {
    const fetchFn = resolveFetch(config.fetch);
    const endpoints = config.endpoints ?? defaultEndpoints(config);
    const timeoutMs = config.timeoutMs ?? 120_000;
    const proverUrl = config.proverUrl ?? readEnv('LEAN_PROVER_URL') ?? MUSEBOOK_PROVER_URL;
    const proverToken = config.proverToken ?? readEnv('LEAN_PROVER_TOKEN');
    const modelCache = new Map<string, string>();

    async function listModels(endpointName: string): Promise<ModelInfo[]> {
        const e = endpoints.find(x => x.name === endpointName);
        if (!e) throw new Error(`unknown endpoint ${endpointName}`);
        const res = await requestJson<{ data?: ModelInfo[] }>(fetchFn, joinUrl(e.baseUrl, 'models'), { headers: authHeaders(e), timeoutMs: 20_000 });
        return res?.data ?? [];
    }

    async function resolveModel(e: ChatEndpoint): Promise<string> {
        if (e.model !== 'auto') return e.model;
        const cached = modelCache.get(e.name);
        if (cached) return cached;
        const id = pickModel(await listModels(e.name));
        if (!id) throw new Error(`no chat model listed at ${e.baseUrl}`);
        modelCache.set(e.name, id);
        return id;
    }

    async function complete(messages: ChatMessage[], opts: { maxTokens?: number; temperature?: number; signal?: AbortSignal } = {}): Promise<CompletionResult> {
        const attempts: FallbackAttempt[] = [];
        for (const e of endpoints) {
            let model: string | undefined;
            try {
                model = await resolveModel(e);
                const res = await requestJson<{ choices?: Array<{ message?: { content?: string } }>; _clawd?: unknown }>(
                    fetchFn,
                    joinUrl(e.baseUrl, 'chat/completions'),
                    {
                        headers: authHeaders(e),
                        body: { model, messages, max_tokens: opts.maxTokens ?? 2048, temperature: opts.temperature ?? 0.2 },
                        timeoutMs,
                        signal: opts.signal,
                    },
                );
                const content = res?.choices?.[0]?.message?.content;
                if (typeof content !== 'string' || !content.trim()) throw new Error('empty completion');
                attempts.push({ endpoint: e.name, model, ok: true });
                return { endpoint: e.name, model, content, receipt: res._clawd, attempts };
            } catch (err) {
                attempts.push({
                    endpoint: e.name,
                    model,
                    ok: false,
                    status: err instanceof SolanaOSHttpError ? err.status : undefined,
                    error: err instanceof PaymentRequiredError ? 'x402 payment required (not paid by the kit)' : String((err as Error).message ?? err),
                });
            }
        }
        throw new ProverFallbackError(attempts);
    }

    async function suggestProof(leanSource: string, opts: { hint?: string; maxTokens?: number; signal?: AbortSignal } = {}): Promise<ProofSuggestion> {
        const user = `${opts.hint ? opts.hint + '\n\n' : ''}\`\`\`lean\n${leanSource}\n\`\`\``;
        const r = await complete(
            [
                { role: 'system', content: LEAN_PROOF_SYSTEM_PROMPT },
                { role: 'user', content: user },
            ],
            { maxTokens: opts.maxTokens ?? 4096, signal: opts.signal },
        );
        return { ...r, lean: extractLean(r.content), verified: false };
    }

    function proverHeaders(): Record<string, string> {
        if (!proverToken) throw new Error('lean-prover token missing: pass `proverToken` or set LEAN_PROVER_TOKEN');
        return { authorization: `Bearer ${proverToken}` };
    }

    async function status(): Promise<ProverStatus> {
        return requestJson<ProverStatus>(fetchFn, joinUrl(proverUrl, 'v1/status'), { headers: proverHeaders(), timeoutMs: 20_000 });
    }

    async function health(): Promise<boolean> {
        try {
            const r = await requestJson<{ ok?: boolean }>(fetchFn, joinUrl(proverUrl, 'healthz'), { timeoutMs: 10_000 });
            return r?.ok === true;
        } catch {
            return false;
        }
    }

    async function callFinal<T>(path: string, body: Record<string, unknown>, signal?: AbortSignal): Promise<T> {
        const res = await requestJson<T | { type: 'error'; error: string; status?: number }>(fetchFn, joinUrl(proverUrl, path), {
            headers: proverHeaders(),
            body: { ...body, stream: false },
            timeoutMs: 0,
            signal,
        });
        const r = res as { type?: string; error?: string; status?: number };
        if (r?.type === 'error') throw new SolanaOSHttpError(`lean-prover error: ${r.error}`, r.status ?? 500, path, res);
        return res as T;
    }

    async function verify(source: string, opts: VerifyOptions & { signal?: AbortSignal } = {}): Promise<VerifyResult> {
        return callFinal<VerifyResult>('v1/verify', { source, original: opts.original, project: opts.project ?? 'core', allow_native: !!opts.allowNative }, opts.signal);
    }

    function proveBody(source: string, o: ProveOptions) {
        return {
            source,
            project: o.project ?? 'core',
            model: o.model ?? 'local',
            hole_seconds: o.holeSeconds,
            max_tactics: o.maxTactics,
            max_output_tokens: o.maxOutputTokens,
            allow_native: !!o.allowNative,
        };
    }

    async function prove(source: string, opts: ProveOptions & { signal?: AbortSignal } = {}): Promise<ProveResult> {
        return callFinal<ProveResult>('v1/prove', proveBody(source, opts), opts.signal);
    }

    async function* proveStream(source: string, opts: ProveOptions & { signal?: AbortSignal } = {}): AsyncGenerator<ProverEvent> {
        const url = joinUrl(proverUrl, 'v1/prove');
        const res = await sendRequest(fetchFn, url, { headers: proverHeaders(), body: { ...proveBody(source, opts), stream: true }, signal: opts.signal });
        if (!res.ok) throw new SolanaOSHttpError(`HTTP ${res.status} from ${url}`, res.status, url, await parseBody(res));
        if (!res.body) throw new Error('streaming body unavailable');
        yield* parseNdjson(res.body);
    }

    /** Model suggestion, then the Lean kernel decides. `verified` is only true when the verifier says so. */
    async function suggestAndVerify(source: string, opts: { hint?: string; project?: 'core' | 'mathlib' } = {}) {
        const suggestion = await suggestProof(source, opts);
        const verdict = await verify(suggestion.lean, { original: source, project: opts.project });
        return { suggestion, verdict, verified: verdict.verified === true };
    }

    return { endpoints, proverUrl, listModels, complete, suggestProof, status, health, verify, prove, proveStream, suggestAndVerify };
}

export async function* parseNdjson(body: ReadableStream<Uint8Array>): AsyncGenerator<ProverEvent> {
    const reader = body.getReader();
    const dec = new TextDecoder();
    let buf = '';
    for (;;) {
        const { value, done } = await reader.read();
        if (value) buf += dec.decode(value, { stream: true });
        let nl: number;
        while ((nl = buf.indexOf('\n')) >= 0) {
            const line = buf.slice(0, nl).trim();
            buf = buf.slice(nl + 1);
            const ev = parseEventLine(line);
            if (ev) yield ev;
        }
        if (done) break;
    }
    const ev = parseEventLine(buf.trim());
    if (ev) yield ev;
}

function parseEventLine(line: string): ProverEvent | undefined {
    if (!line) return undefined;
    try {
        const ev = JSON.parse(line) as ProverEvent | { type: 'ping' };
        return ev.type === 'ping' ? undefined : (ev as ProverEvent);
    } catch {
        return { type: 'log', line };
    }
}

export type LeanProverApi = ReturnType<typeof createLeanProverApi>;

/** Kit plugin: adds `client.prover` (LLM proof suggestions with fallback + Lean-kernel verify/prove). */
export function leanProver(config: LeanProverConfig = {}) {
    return <T extends object>(client: T) => extendClient(client, { prover: createLeanProverApi(config) });
}
