import { extendClient } from '@solana/kit';

import { type FetchLike, joinUrl, requestJson, resolveFetch } from './http';

export const CLEF_URL = 'https://clef.clawdcompute.us';

export type ClefCluster = 'mainnet' | 'devnet';

export interface ClefConfig {
    baseUrl?: string;
    timeoutMs?: number;
    fetch?: FetchLike;
}

export interface ClefAskRequest {
    programId?: string;
    state?: Record<string, unknown>;
    cluster?: ClefCluster;
    /** Free-form typed questions (same shape as Clawd Primitives). */
    questions?: Record<string, unknown>;
    /** `true` for every canonical question, or a list of canonical ids. */
    canonical?: true | string[];
    /** Log the decisions to Clef's ledger. Default `false` here (the server defaults to true). */
    record?: boolean;
    defillama?: string;
}

export interface ClefAnswer {
    [k: string]: unknown;
}

export interface ClefAskResponse {
    model: string;
    answers: Record<string, ClefAnswer>;
    usage?: unknown;
    state_hash?: string;
    decisions?: Record<string, { decision_id: string; p_raw?: number; p_cal?: number; routing?: string; leaf?: string }>;
    recording?: string;
    disclaimer?: string;
}

export interface ClefLedger {
    cluster: string;
    recorder: { can_sign: boolean; cluster: string; recorder: string; reasons?: string[] };
    batches: Array<{ id: string; created_at: string; root: string; count: number; status: string; signature?: string | null; slot?: number | null; [k: string]: unknown }>;
}

export interface ClefProgramState {
    program_id?: string;
    cluster?: string;
    executable?: boolean;
    loader?: string;
    upgrade_authority?: { kind?: string; address?: string | null; [k: string]: unknown };
    elf?: { size?: number; sha256?: string; sha256_trimmed?: string };
    verified_build?: { is_verified?: boolean; hash_matches_loader?: boolean | null; source?: string; note?: string; error?: string };
    lean_proofs?: {
        present: boolean;
        theorems_proved?: number;
        theorems_total?: number;
        elf_sha256_claimed?: string | null;
        binds_to_deployed_bytes?: boolean | null;
        note?: string;
    };
    [k: string]: unknown;
}

export interface ProofCheck {
    programId: string;
    cluster: ClefCluster;
    executable: boolean | null;
    elfSha256: string | null;
    upgradeAuthority: string | null;
    verifiedBuild: boolean | null;
    lean: { present: boolean; proved: number | null; total: number | null; bindsToDeployedBytes: boolean | null };
    /** Strongest honest label for what was found. Never stronger than "formally verified under documented assumptions". */
    label: 'lean-proofs-bound-to-deployed-bytes' | 'lean-proofs-unbound' | 'no-lean-proofs';
}

export function summarizeProofCheck(programId: string, cluster: ClefCluster, s: ClefProgramState): ProofCheck {
    const lp = s.lean_proofs;
    const present = !!lp?.present;
    const binds = present ? (lp?.binds_to_deployed_bytes ?? null) : null;
    return {
        programId,
        cluster,
        executable: typeof s.executable === 'boolean' ? s.executable : null,
        elfSha256: s.elf?.sha256_trimmed ?? s.elf?.sha256 ?? null,
        upgradeAuthority: s.upgrade_authority?.kind ?? null,
        verifiedBuild: s.verified_build?.is_verified ?? null,
        lean: { present, proved: lp?.theorems_proved ?? null, total: lp?.theorems_total ?? null, bindsToDeployedBytes: binds },
        label: !present ? 'no-lean-proofs' : binds ? 'lean-proofs-bound-to-deployed-bytes' : 'lean-proofs-unbound',
    };
}

export function createClefApi(config: ClefConfig = {}) {
    const fetchFn = resolveFetch(config.fetch);
    const base = config.baseUrl ?? CLEF_URL;
    const timeoutMs = config.timeoutMs ?? 60_000;
    const get = <T>(path: string) => requestJson<T>(fetchFn, joinUrl(base, path), { timeoutMs });

    return {
        baseUrl: base,
        questions: () => get<{ questions: unknown; resolvers: Record<string, unknown> }>('api/questions'),
        state: (programId: string, opts: { cluster?: ClefCluster; defillama?: string } = {}) => {
            const q = new URLSearchParams({ program: programId, cluster: opts.cluster ?? 'devnet' });
            if (opts.defillama) q.set('defillama', opts.defillama);
            return get<ClefProgramState>(`api/state?${q}`);
        },
        ask: (req: ClefAskRequest) => {
            if (!req.programId && !req.state) throw new Error('clef.ask needs programId or state');
            return requestJson<ClefAskResponse>(fetchFn, joinUrl(base, 'api/ask'), {
                body: { model: 'clef', cluster: 'devnet', ...req, record: req.record ?? false },
                timeoutMs,
            });
        },
        ledger: () => get<ClefLedger>('api/ledger'),
        ledgerBatch: (id: string) => get<Record<string, unknown>>(`api/ledger/${encodeURIComponent(id)}`),
        verifyDecision: (decisionId: string) => get<Record<string, unknown>>(`api/verify/${encodeURIComponent(decisionId)}`),
        calibration: () => get<Record<string, unknown>>('api/calibration'),
        /** Verified-program lookup: reads live program state and summarises its Lean proof coverage. */
        proofCheck: async (programId: string, cluster: ClefCluster = 'devnet') =>
            summarizeProofCheck(programId, cluster, await get<ClefProgramState>(`api/state?${new URLSearchParams({ program: programId, cluster })}`)),
    };
}

export type ClefApi = ReturnType<typeof createClefApi>;

/** Kit plugin: adds `client.clef` (Clef proof checks, typed questions, Merkle-anchored ledger reads). */
export function clef(config: ClefConfig = {}) {
    return <T extends object>(client: T) => extendClient(client, { clef: createClefApi(config) });
}
