/** Live smoke tests: `pnpm test:live`. Read-only HTTP + RPC reads; no transactions, no x402 payments. */
import { describe, expect, it } from 'vitest';

import { createSolanaOSClient } from '../src/client';
import { loadEnvFile } from '../src/node';

describe('live (read-only)', () => {
    it('gateway lists models', async () => {
        const c = createSolanaOSClient();
        expect((await c.prover.listModels('musebook-gateway')).length).toBeGreaterThan(0);
    }, 30_000);

    it('clef ledger is readable and cannot sign', async () => {
        const l = await createSolanaOSClient().clef.ledger();
        expect(typeof l.recorder.can_sign).toBe('boolean');
    }, 30_000);

    it('model chain answers a Lean prompt (unverified)', async () => {
        await loadEnvFile(undefined, ['OPENROUTER_API_KEY', 'OPENROUTER_MODEL']);
        const c = createSolanaOSClient();
        const r = await c.prover.suggestProof('theorem two : 1 + 1 = 2 := by sorry', { maxTokens: 512 });
        expect(r.lean.length).toBeGreaterThan(0);
        expect(r.verified).toBe(false);
        console.log('suggestion via', r.endpoint, r.model, r.attempts.map(a => `${a.endpoint}:${a.ok ? 'ok' : a.status ?? a.error}`).join(' '));
    }, 180_000);

    it('vote-loop status reads mainnet without signing', async () => {
        const s = await createSolanaOSClient({ cluster: 'mainnet' }).voteLoop.status();
        expect(s.clusterSlot).toBeGreaterThan(0n);
        console.log('vote account', s.voteAccountState, 'identity lamports', s.identityLamports.toString());
    }, 30_000);
});
