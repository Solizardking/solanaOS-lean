import { address, type Address, type GetAccountInfoApi, type GetBalanceApi, type GetSlotApi, type Rpc, extendClient } from '@solana/kit';

/** Default identity / vote accounts from lean-solana-client PR #6 (musebook-validator). Public keys only. */
export const LEAN_VALIDATOR_IDENTITY = address('8iFRYZ4HFy8ehaSSNDz5ADob2hjWMUsLg62aQysU52m9');
export const LEAN_VALIDATOR_VOTE = address('5Ro2MvJRW6wx4hFtD1NzAqSug1m1p8xBh8dd9vhXvHRf');
export const VOTE_PROGRAM = 'Vote111111111111111111111111111111111111111';

export interface VoteLoopConfig {
    identity?: Address;
    voteAccount?: Address;
}

export interface VoteLoopStatus {
    clusterSlot: bigint;
    identity: Address;
    identityLamports: bigint;
    voteAccount: Address;
    voteAccountState: 'NOT_CREATED' | 'CREATED' | 'WRONG_OWNER';
    owner: string | null;
    nodeMatches: boolean | null;
    authorizedWithdrawer: string | null;
    rootSlot: bigint | null;
    lockouts: Array<{ slot: bigint; confirmationCount: number }>;
    lastVotedSlot: bigint | null;
    /** Slots between the cluster tip and the last vote, when there is one. */
    slotsBehind: bigint | null;
}

type VoteRpc = Rpc<GetSlotApi & GetBalanceApi & GetAccountInfoApi>;

interface ParsedVoteInfo {
    nodePubkey?: string;
    authorizedWithdrawer?: string;
    rootSlot?: number | bigint | null;
    votes?: Array<{ slot: number | bigint; confirmationCount: number | bigint }>;
}

export function parseVoteAccount(owner: string, data: unknown) {
    const parsed = (data as { parsed?: { info?: ParsedVoteInfo } } | null)?.parsed?.info;
    if (owner !== VOTE_PROGRAM || !parsed) return null;
    const lockouts = (parsed.votes ?? []).map(v => ({ slot: BigInt(v.slot), confirmationCount: Number(v.confirmationCount) }));
    return {
        node: parsed.nodePubkey ?? null,
        authorizedWithdrawer: parsed.authorizedWithdrawer ?? null,
        rootSlot: parsed.rootSlot == null ? null : BigInt(parsed.rootSlot),
        lockouts,
    };
}

/** Read-only equivalent of `scripts/vote_loop.py status`. Never signs or sends. */
export async function readVoteLoopStatus(rpc: VoteRpc, config: VoteLoopConfig = {}): Promise<VoteLoopStatus> {
    const identity = config.identity ?? LEAN_VALIDATOR_IDENTITY;
    const voteAccount = config.voteAccount ?? LEAN_VALIDATOR_VOTE;
    const [slot, bal, acct] = await Promise.all([
        rpc.getSlot().send(),
        rpc.getBalance(identity).send(),
        rpc.getAccountInfo(voteAccount, { encoding: 'jsonParsed' }).send(),
    ]);
    const base = { clusterSlot: slot, identity, identityLamports: bal.value as bigint, voteAccount };
    const info = acct.value;
    if (!info) {
        return { ...base, voteAccountState: 'NOT_CREATED', owner: null, nodeMatches: null, authorizedWithdrawer: null, rootSlot: null, lockouts: [], lastVotedSlot: null, slotsBehind: null };
    }
    const vs = parseVoteAccount(info.owner, info.data);
    if (!vs) {
        return { ...base, voteAccountState: 'WRONG_OWNER', owner: info.owner, nodeMatches: null, authorizedWithdrawer: null, rootSlot: null, lockouts: [], lastVotedSlot: null, slotsBehind: null };
    }
    const last = vs.lockouts.length ? vs.lockouts[vs.lockouts.length - 1]!.slot : null;
    return {
        ...base,
        voteAccountState: 'CREATED',
        owner: info.owner,
        nodeMatches: vs.node === identity,
        authorizedWithdrawer: vs.authorizedWithdrawer,
        rootSlot: vs.rootSlot,
        lockouts: vs.lockouts,
        lastVotedSlot: last,
        slotsBehind: last == null ? null : slot - last,
    };
}

/** Kit plugin: adds `client.voteLoop.status()` (needs `client.rpc`, e.g. from `solanaRpcConnection`). */
export function leanVoteLoop(config: VoteLoopConfig = {}) {
    return <T extends { rpc: VoteRpc }>(client: T) =>
        extendClient(client, {
            voteLoop: {
                identity: config.identity ?? LEAN_VALIDATOR_IDENTITY,
                voteAccount: config.voteAccount ?? LEAN_VALIDATOR_VOTE,
                status: () => readVoteLoopStatus(client.rpc, config),
            },
        });
}
