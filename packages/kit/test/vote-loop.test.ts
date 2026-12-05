import { address } from '@solana/kit';
import { describe, expect, it } from 'vitest';

import { LEAN_VALIDATOR_IDENTITY, LEAN_VALIDATOR_VOTE, readVoteLoopStatus, VOTE_PROGRAM } from '../src/vote-loop';

function fakeRpc(account: unknown, slot = 1000n, lamports = 2_050_000_000n) {
    const calls: string[] = [];
    const rpc = {
        getSlot: () => ({ send: async () => (calls.push('getSlot'), slot) }),
        getBalance: (a: string) => ({ send: async () => (calls.push(`getBalance:${a}`), { context: { slot }, value: lamports }) }),
        getAccountInfo: (a: string, cfg: { encoding: string }) => ({ send: async () => (calls.push(`getAccountInfo:${a}:${cfg.encoding}`), { context: { slot }, value: account }) }),
    };
    return { rpc: rpc as any, calls };
}

describe('vote-loop status (read-only)', () => {
    it('reports NOT_CREATED with the PR #6 defaults', async () => {
        const { rpc, calls } = fakeRpc(null);
        const s = await readVoteLoopStatus(rpc);
        expect(s).toMatchObject({ identity: LEAN_VALIDATOR_IDENTITY, voteAccount: LEAN_VALIDATOR_VOTE, voteAccountState: 'NOT_CREATED', identityLamports: 2_050_000_000n });
        expect(calls).toContain(`getAccountInfo:${LEAN_VALIDATOR_VOTE}:jsonParsed`);
    });

    it('parses a vote account and checks the node matches', async () => {
        const { rpc } = fakeRpc({
            owner: VOTE_PROGRAM,
            data: { parsed: { type: 'vote', info: { nodePubkey: LEAN_VALIDATOR_IDENTITY, authorizedWithdrawer: 'W', rootSlot: 900, votes: [{ slot: 990, confirmationCount: 2 }, { slot: 995, confirmationCount: 1 }] } }, program: 'vote', space: 3762 },
        });
        const s = await readVoteLoopStatus(rpc);
        expect(s).toMatchObject({ voteAccountState: 'CREATED', nodeMatches: true, rootSlot: 900n, lastVotedSlot: 995n, slotsBehind: 5n });
    });

    it('flags an account not owned by the vote program', async () => {
        const { rpc } = fakeRpc({ owner: '11111111111111111111111111111111', data: ['', 'base64'] });
        expect((await readVoteLoopStatus(rpc, { identity: address('11111111111111111111111111111111') })).voteAccountState).toBe('WRONG_OWNER');
    });
});
