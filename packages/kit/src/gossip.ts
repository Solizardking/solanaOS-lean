import { extendClient } from '@solana/kit';

import { type FetchLike, joinUrl, requestJson, resolveFetch } from './http';

/** Status line printed every 5 s by lean-solana-client's `prog/gossip/gossip.lean`. */
export interface GossipStatusLine {
    t_s: number;
    nodes: number;
    records: number;
    verified: number;
    bad: number;
    malformed: number;
    pkts: number;
    pongs: number;
    pulls: number;
    status: 'live' | 'no-inbound' | 'starting';
}

/** Snapshot served by lean-solana-client `demo/server.py` at `/api/gossip`. */
export interface GossipSnapshot {
    status: string;
    cluster: string;
    entrypoint: string | null;
    id: string | null;
    t_s: number;
    nodes: number;
    records: number;
    verified: number;
    bad: number;
    malformed: number;
    pkts: number;
    pongs: number;
    pulls: number;
    verified_per_s: number;
    cum_records: number;
    cum_verified: number;
    cum_bad: number;
    nodes_max: number;
    restarts: number;
    last_line: string | null;
    [k: string]: unknown;
}

const STATUS_RE = /t=(\d+)s nodes=(\d+) records=(\d+) verified=(\d+) bad=(\d+) malformed=(\d+) pkts=(\d+) pongs=(\d+) pulls=(\d+)/;
const HEADER_RE = /gossip-client v1 cluster=(\S+) entrypoint=(\S+) bind-port=(\d+)/;

/** Same parse as demo/server.py's GOSSIP_STATUS_RE (status = live once any inbound packet arrived). */
export function parseGossipStatusLine(line: string): GossipStatusLine | null {
    const m = STATUS_RE.exec(line);
    if (!m) return null;
    const [t_s, nodes, records, verified, bad, malformed, pkts, pongs, pulls] = m.slice(1).map(Number) as number[];
    return {
        t_s: t_s!, nodes: nodes!, records: records!, verified: verified!, bad: bad!, malformed: malformed!, pkts: pkts!, pongs: pongs!, pulls: pulls!,
        status: pkts! > 0 ? 'live' : t_s! >= 20 ? 'no-inbound' : 'starting',
    };
}

export function parseGossipHeader(line: string): { cluster: string; entrypoint: string; bindPort: number } | null {
    const m = HEADER_RE.exec(line);
    return m ? { cluster: m[1]!, entrypoint: m[2]!, bindPort: Number(m[3]) } : null;
}

/** Folds a whole log (e.g. a Fly capture) into the last status, peak node count and the run summary. */
export function summarizeGossipLog(log: string) {
    let header: ReturnType<typeof parseGossipHeader> = null;
    let last: GossipStatusLine | null = null;
    let nodesMax = 0;
    let lines = 0;
    for (const line of log.split(/\r?\n/)) {
        header ??= parseGossipHeader(line);
        const s = parseGossipStatusLine(line);
        if (s) {
            last = s;
            lines++;
            nodesMax = Math.max(nodesMax, s.nodes);
        }
    }
    return { header, last, nodesMax, statusLines: lines, sawInbound: !!last && last.pkts > 0, badSignatures: last?.bad ?? 0 };
}

export interface GossipConfig {
    /** Base URL of a running lean-solana-client demo server (serves `/api/gossip`). Default `LEAN_GOSSIP_URL` env. */
    baseUrl?: string;
    timeoutMs?: number;
    fetch?: FetchLike;
}

export function createGossipApi(config: GossipConfig = {}) {
    const fetchFn = resolveFetch(config.fetch);
    const envUrl = (globalThis as { process?: { env?: Record<string, string | undefined> } }).process?.env?.LEAN_GOSSIP_URL;
    const base = config.baseUrl ?? envUrl;
    return {
        baseUrl: base,
        parseStatusLine: parseGossipStatusLine,
        summarizeLog: summarizeGossipLog,
        /** Live snapshot from the demo server. Read-only. */
        snapshot: () => {
            if (!base) throw new Error('gossip.snapshot needs `baseUrl` (or LEAN_GOSSIP_URL)');
            return requestJson<GossipSnapshot>(fetchFn, joinUrl(base, 'api/gossip'), { timeoutMs: config.timeoutMs ?? 15_000 });
        },
    };
}

export type GossipApi = ReturnType<typeof createGossipApi>;

/** Kit plugin: adds `client.gossip` (lean-solana-client gossip status reader). */
export function leanGossip(config: GossipConfig = {}) {
    return <T extends object>(client: T) => extendClient(client, { gossip: createGossipApi(config) });
}
