import { describe, expect, it } from 'vitest';

import { createClefApi, summarizeProofCheck } from '../src/clef';
import { jsonResponse, mockFetch } from './helpers';

describe('clef', () => {
    it('ask defaults to devnet and record:false (server default is true)', async () => {
        const { fetch, calls } = mockFetch([[/api\/ask$/, () => jsonResponse({ model: 'clef', answers: {} })]]);
        const api = createClefApi({ fetch });
        await api.ask({ programId: 'Prog111', canonical: true });
        expect(calls[0]!.url).toBe('https://clef.clawdcompute.us/api/ask');
        expect(calls[0]!.body).toMatchObject({ model: 'clef', cluster: 'devnet', programId: 'Prog111', canonical: true, record: false });
    });

    it('ask needs a program or state', () => {
        expect(() => createClefApi({ fetch: async () => jsonResponse({}) }).ask({})).toThrow(/programId or state/);
    });

    it('state and ledger hit the documented routes', async () => {
        const { fetch, calls } = mockFetch([
            [/api\/state/, () => jsonResponse({ executable: true })],
            [/api\/ledger$/, () => jsonResponse({ cluster: 'devnet', recorder: { can_sign: false, cluster: 'devnet', recorder: '' }, batches: [] })],
            [/api\/ledger\//, () => jsonResponse({ status: 'ok' })],
        ]);
        const api = createClefApi({ fetch, baseUrl: 'https://clef.test/' });
        await api.state('Abc', { cluster: 'mainnet', defillama: 'x' });
        expect(calls[0]!.url).toBe('https://clef.test/api/state?program=Abc&cluster=mainnet&defillama=x');
        expect((await api.ledger()).recorder.can_sign).toBe(false);
        await api.ledgerBatch('a/b');
        expect(calls[2]!.url).toBe('https://clef.test/api/ledger/a%2Fb');
    });

    it('proofCheck labels proof coverage honestly', () => {
        expect(summarizeProofCheck('P', 'devnet', { lean_proofs: { present: false } }).label).toBe('no-lean-proofs');
        const bound = summarizeProofCheck('P', 'devnet', {
            executable: true,
            elf: { sha256_trimmed: 'ab' },
            lean_proofs: { present: true, theorems_proved: 3, theorems_total: 4, binds_to_deployed_bytes: true },
        });
        expect(bound).toMatchObject({ label: 'lean-proofs-bound-to-deployed-bytes', elfSha256: 'ab', lean: { proved: 3, total: 4 } });
        expect(summarizeProofCheck('P', 'devnet', { lean_proofs: { present: true, binds_to_deployed_bytes: false } }).label).toBe('lean-proofs-unbound');
    });
});
