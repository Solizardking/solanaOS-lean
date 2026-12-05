import { describe, expect, it } from 'vitest';

import { createLeanProverApi, defaultEndpoints, extractLean, parseNdjson, pickModel, ProverFallbackError } from '../src/prover';
import { jsonResponse, mockFetch } from './helpers';

const LEAN = 'theorem t : 1 + 1 = 2 := by sorry';

describe('model chain', () => {
    it('defaults to gateway then infer, and adds OpenRouter only when a key exists', () => {
        const noKey = defaultEndpoints({ openRouterApiKey: undefined });
        expect(noKey.slice(0, 2).map(e => e.name)).toEqual(['musebook-gateway', 'musebook-infer']);
        const withKey = defaultEndpoints({ openRouterApiKey: 'test-key', openRouterModel: 'qwen/qwen4-35b-a3b' });
        expect(withKey.at(-1)).toMatchObject({ name: 'openrouter', model: 'qwen/qwen4-35b-a3b', apiKey: 'test-key' });
    });

    it('auto model prefers lean/prover ids among chat models', () => {
        expect(pickModel([{ id: 'emb', kind: 'embeddings' }, { id: 'a', kind: 'chat' }, { id: 'musebook/lean-prover', kind: 'chat' }])).toBe('musebook/lean-prover');
        expect(pickModel([{ id: 'emb', kind: 'embeddings' }, { id: 'a', kind: 'chat' }])).toBe('a');
    });

    it('falls back gateway(500) -> infer(402, never paid) -> openrouter and only sends the key to openrouter', async () => {
        const { fetch, calls } = mockFetch([
            [/gateway.*\/models$/, () => jsonResponse({ data: [{ id: 'x:free', kind: 'chat' }] })],
            [/gateway.*chat/, () => jsonResponse({ error: 'upstream down' }, 500)],
            [/infer.*chat/, () => jsonResponse({ x402Version: 1, error: 'Payment required.', accepts: [{ scheme: 'exact' }] }, 402)],
            [/openrouter.*chat/, () => jsonResponse({ choices: [{ message: { content: 'ok\n```lean\ntheorem t : 1 + 1 = 2 := by rfl\n```' } }] })],
        ]);
        const api = createLeanProverApi({ fetch, openRouterApiKey: 'test-key', openRouterModel: 'qwen/qwen4-35b-a3b' });
        const r = await api.suggestProof(LEAN);
        expect(r.endpoint).toBe('openrouter');
        expect(r.model).toBe('qwen/qwen4-35b-a3b');
        expect(r.lean).toBe('theorem t : 1 + 1 = 2 := by rfl');
        expect(r.verified).toBe(false);
        expect(r.attempts.map(a => [a.endpoint, a.ok, a.status])).toEqual([
            ['musebook-gateway', false, 500],
            ['musebook-infer', false, 402],
            ['openrouter', true, undefined],
        ]);
        expect(r.attempts[1]!.error).toMatch(/not paid/);
        for (const c of calls) {
            if (c.url.includes('openrouter')) expect(c.headers.authorization).toBe('Bearer test-key');
            else expect(c.headers.authorization).toBeUndefined();
        }
        expect(calls.find(c => c.url.includes('gateway') && c.method === 'POST')!.body.model).toBe('x:free');
    });

    it('throws ProverFallbackError with every attempt when all fail', async () => {
        const { fetch } = mockFetch([[/./, () => jsonResponse({ error: 'nope' }, 503)]]);
        const api = createLeanProverApi({ fetch, endpoints: [{ name: 'a', baseUrl: 'https://a/v1', model: 'm' }, { name: 'b', baseUrl: 'https://b/v1', model: 'm' }] });
        await expect(api.complete([{ role: 'user', content: 'x' }])).rejects.toBeInstanceOf(ProverFallbackError);
    });

    it('returns the gateway receipt when present', async () => {
        const { fetch } = mockFetch([[/chat/, () => jsonResponse({ choices: [{ message: { content: 'hi' } }], _clawd: { receipt_id: 'r1' } })]]);
        const api = createLeanProverApi({ fetch, endpoints: [{ name: 'g', baseUrl: 'https://g/v1', model: 'm' }] });
        expect((await api.complete([{ role: 'user', content: 'x' }])).receipt).toEqual({ receipt_id: 'r1' });
    });
});

describe('extractLean', () => {
    it('takes the longest lean block, or the raw text', () => {
        expect(extractLean('a\n```lean\nx\n```\n```lean\nlonger\n```')).toBe('longer');
        expect(extractLean('theorem x := rfl')).toBe('theorem x := rfl');
    });
});

describe('lean-prover HTTP API', () => {
    it('requires a token and never invents one', async () => {
        const { fetch } = mockFetch([]);
        const api = createLeanProverApi({ fetch, proverUrl: 'https://p', proverToken: undefined });
        if (!process.env.LEAN_PROVER_TOKEN) await expect(api.verify(LEAN)).rejects.toThrow(/token missing/);
    });

    it('verify posts stream:false with bearer and parses the final JSON (leading ping whitespace ok)', async () => {
        const { fetch, calls } = mockFetch([[/\/v1\/verify$/, () => jsonResponse('\n\n{"type":"result","kind":"verify","verified":true,"verdict":"formally verified under documented assumptions"}')]]);
        const api = createLeanProverApi({ fetch, proverUrl: 'https://p', proverToken: 't0k' });
        const r = await api.verify('x', { original: 'y' });
        expect(r.verified).toBe(true);
        expect(calls[0]!.headers.authorization).toBe('Bearer t0k');
        expect(calls[0]!.body).toMatchObject({ source: 'x', original: 'y', stream: false, project: 'core', allow_native: false });
    });

    it('surfaces error events as exceptions', async () => {
        const { fetch } = mockFetch([[/prove$/, () => jsonResponse({ type: 'error', status: 400, error: 'bad source' })]]);
        const api = createLeanProverApi({ fetch, proverUrl: 'https://p', proverToken: 't' });
        await expect(api.prove('x')).rejects.toThrow(/bad source/);
    });

    it('health is false when unreachable', async () => {
        const api = createLeanProverApi({ fetch: async () => { throw new Error('ECONNREFUSED'); }, proverUrl: 'https://p' });
        expect(await api.health()).toBe(false);
    });

    it('parses NDJSON split across chunks and drops pings', async () => {
        const enc = new TextEncoder();
        const chunks = ['{"type":"log","line":"a"}\n{"type":"pi', 'ng"}\n{"type":"result","kind":"prove","verified":true,"verdict":"v","solved":1,"remaining":0,"proved_source":"s","holes":[]}'];
        const body = new ReadableStream<Uint8Array>({ start(c) { for (const ch of chunks) c.enqueue(enc.encode(ch)); c.close(); } });
        const evs = [];
        for await (const e of parseNdjson(body)) evs.push(e);
        expect(evs.map(e => e.type)).toEqual(['log', 'result']);
    });

    it('suggestAndVerify only reports verified when the kernel says so', async () => {
        const { fetch, calls } = mockFetch([
            [/chat/, () => jsonResponse({ choices: [{ message: { content: '```lean\ntheorem t : 1 + 1 = 2 := by decide\n```' } }] })],
            [/verify$/, () => jsonResponse({ type: 'result', kind: 'verify', verified: false, verdict: 'not verified' })],
        ]);
        const api = createLeanProverApi({ fetch, endpoints: [{ name: 'g', baseUrl: 'https://g/v1', model: 'm' }], proverUrl: 'https://p', proverToken: 't' });
        const r = await api.suggestAndVerify(LEAN);
        expect(r.verified).toBe(false);
        expect(calls.at(-1)!.body.original).toBe(LEAN);
    });
});
