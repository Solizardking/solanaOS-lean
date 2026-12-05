/** Minimal fetch helpers shared by every SolanaOS kit plugin. No secrets are logged or embedded. */

export type FetchLike = (input: string, init?: RequestInit) => Promise<Response>;

export class SolanaOSHttpError extends Error {
    readonly status: number;
    readonly url: string;
    readonly body: unknown;
    constructor(message: string, status: number, url: string, body: unknown) {
        super(message);
        this.name = 'SolanaOSHttpError';
        this.status = status;
        this.url = url;
        this.body = body;
    }
}

/** HTTP 402 from an x402 endpoint. The kit never pays automatically: payment is a signed transaction. */
export class PaymentRequiredError extends SolanaOSHttpError {
    readonly accepts: unknown[];
    constructor(url: string, body: unknown) {
        const b = (body ?? {}) as { error?: string; accepts?: unknown[] };
        super(`payment required (x402) at ${url}${b.error ? `: ${b.error}` : ''}`, 402, url, body);
        this.name = 'PaymentRequiredError';
        this.accepts = Array.isArray(b.accepts) ? b.accepts : [];
    }
}

export interface RequestOptions {
    method?: 'GET' | 'POST';
    headers?: Record<string, string>;
    body?: unknown;
    timeoutMs?: number;
    signal?: AbortSignal;
}

export function resolveFetch(fetchFn?: FetchLike): FetchLike {
    if (fetchFn) return fetchFn;
    if (typeof globalThis.fetch !== 'function') throw new Error('No fetch available: pass `fetch` in the plugin config');
    return globalThis.fetch.bind(globalThis) as FetchLike;
}

export function joinUrl(base: string, path: string): string {
    return base.replace(/\/+$/, '') + '/' + path.replace(/^\/+/, '');
}

function withTimeout(timeoutMs: number | undefined, signal?: AbortSignal): AbortSignal | undefined {
    const signals: AbortSignal[] = [];
    if (signal) signals.push(signal);
    if (timeoutMs && timeoutMs > 0) signals.push(AbortSignal.timeout(timeoutMs));
    if (signals.length === 0) return undefined;
    return signals.length === 1 ? signals[0] : AbortSignal.any(signals);
}

export async function sendRequest(fetchFn: FetchLike, url: string, opts: RequestOptions = {}): Promise<Response> {
    const headers: Record<string, string> = { accept: 'application/json', ...(opts.headers ?? {}) };
    let body: string | undefined;
    if (opts.body !== undefined) {
        headers['content-type'] = 'application/json';
        body = JSON.stringify(opts.body);
    }
    const signal = withTimeout(opts.timeoutMs, opts.signal);
    return fetchFn(url, { method: opts.method ?? (body ? 'POST' : 'GET'), headers, body, signal });
}

export async function parseBody(res: Response): Promise<unknown> {
    const text = await res.text();
    if (!text.trim()) return null;
    try {
        return JSON.parse(text);
    } catch {
        return text;
    }
}

export async function requestJson<T>(fetchFn: FetchLike, url: string, opts: RequestOptions = {}): Promise<T> {
    const res = await sendRequest(fetchFn, url, opts);
    const body = await parseBody(res);
    if (res.status === 402) throw new PaymentRequiredError(url, body);
    if (!res.ok) {
        const msg =
            body && typeof body === 'object' && 'error' in body ? String((body as { error: unknown }).error) : res.statusText;
        throw new SolanaOSHttpError(`HTTP ${res.status} from ${url}: ${msg}`, res.status, url, body);
    }
    return body as T;
}

/** Reads an env var in Node, Bun or Deno-with-process; returns undefined in browsers. */
export function readEnv(name: string): string | undefined {
    const proc = (globalThis as { process?: { env?: Record<string, string | undefined> } }).process;
    const v = proc?.env?.[name];
    return v && v.trim() ? v.trim() : undefined;
}
