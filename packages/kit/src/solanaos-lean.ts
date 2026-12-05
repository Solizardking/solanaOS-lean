import { extendClient } from '@solana/kit';

import { type FetchLike, readEnv, resolveFetch, SolanaOSHttpError } from './http';

export const SOLANAOS_LEAN_REPO = 'Solizardking/solanaOS-lean';

/** The PoC programs shipped in solanaOS-lean (Lean executables + `poc/web/<name>.html` front ends). */
export const SOLANAOS_POCS = ['perps', 'x402', 'airdrop', 'amm', 'swap', 'darkpool', 'attestations', 'rwa', 'ptoken', 'amm-cpi'] as const;
export type SolanaOSPoc = (typeof SOLANAOS_POCS)[number];

/** Lean module for each PoC under `Poc/`. */
export const SOLANAOS_POC_MODULES: Record<SolanaOSPoc, string> = {
    perps: 'Poc/Perps.lean',
    x402: 'Poc/X402.lean',
    airdrop: 'Poc/Airdrop.lean',
    amm: 'Poc/Amm.lean',
    swap: 'Poc/Swap.lean',
    darkpool: 'Poc/DarkPool.lean',
    attestations: 'Poc/Attestations.lean',
    rwa: 'Poc/Rwa.lean',
    ptoken: 'Poc/PToken.lean',
    'amm-cpi': 'Poc/AmmCpi.lean',
};

/** Tools in solanaOS-lean/scripts and client/ that the Node entry can run in a local checkout. */
export const SOLANAOS_TOOLS = {
    test: ['bash', 'scripts/test.sh'],
    'check-sorry': ['python3', 'scripts/check-sorry.py'],
    'check-axioms': ['bash', 'scripts/check-axioms.sh'],
    'build-client': ['bash', 'scripts/build-client.sh'],
    'build-client-smoke': ['bash', 'scripts/build-client.sh', '--smoke'],
    'fetch-client': ['bash', 'client/fetch.sh'],
    'lake-build': ['lake', 'build'],
} as const satisfies Record<string, readonly string[]>;
export type SolanaOSTool = keyof typeof SOLANAOS_TOOLS;

export interface LeanFinding {
    line: number;
    kind: 'sorry' | 'admit' | 'native_decide' | 'axiom';
}

/** Blanks comments (nested `/- -/`, `--`) and string literals, keeping newlines. Port of scripts/check-sorry.py. */
export function stripLeanComments(src: string): string {
    let out = '';
    let i = 0;
    let depth = 0;
    const n = src.length;
    while (i < n) {
        const c = src[i]!;
        const nxt = src.slice(i, i + 2);
        if (depth) {
            if (nxt === '/-') { depth++; out += '  '; i += 2; continue; }
            if (nxt === '-/') { depth--; out += '  '; i += 2; continue; }
            out += c === '\n' ? '\n' : ' '; i++; continue;
        }
        if (nxt === '/-') { depth = 1; out += '  '; i += 2; continue; }
        if (nxt === '--') {
            let j = src.indexOf('\n', i);
            if (j < 0) j = n;
            out += ' '.repeat(j - i); i = j; continue;
        }
        if (c === '"') {
            let j = i + 1;
            while (j < n && src[j] !== '"') j += src[j] === '\\' ? 2 : 1;
            out += src.slice(i, j + 1).replace(/[^\n]/g, ' ');
            i = j + 1; continue;
        }
        out += c; i++;
    }
    return out;
}

const BANNED = /(?<![\w.'])(sorry|admit|native_decide)(?![\w'])/g;
const AXIOM = /^\s*(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|unsafe|partial)\s+)*axiom\s/gm;

/** Same rules as the repo's zero-sorry gate. A file whose first line is `-- scratch` is exempt. */
export function scanLeanSource(src: string): LeanFinding[] {
    if (src.startsWith('-- scratch')) return [];
    const code = stripLeanComments(src);
    const findings: LeanFinding[] = [];
    code.split('\n').forEach((line, idx) => {
        for (const m of line.matchAll(BANNED)) findings.push({ line: idx + 1, kind: m[1] as LeanFinding['kind'] });
    });
    for (const m of code.matchAll(AXIOM)) findings.push({ line: code.slice(0, m.index).split('\n').length, kind: 'axiom' });
    return findings.sort((a, b) => a.line - b.line);
}

export interface PinnedClient {
    repo: string;
    commit: string;
    date: string | null;
}

/** Parses client/PINNED.md (the lean-solana-client pin). */
export function parsePinned(md: string): PinnedClient | null {
    const row = md.split('\n').find(l => /^\|\s*\[[^\]]+\]\(https:\/\/github\.com\/[^)]+\)\s*\|\s*`[0-9a-f]{7,40}`/.test(l));
    if (!row) return null;
    const repo = /\[([^\]]+)\]/.exec(row)?.[1] ?? '';
    const commit = /`([0-9a-f]{7,40})`/.exec(row)?.[1] ?? '';
    const cells = row.split('|').map(s => s.trim());
    return { repo, commit, date: cells[3] || null };
}

export type FileReader = (path: string) => Promise<string>;

export interface SolanaOSLeanConfig {
    repo?: string;
    ref?: string;
    /** GitHub token for reading the repo (it is private). Default `GITHUB_TOKEN` env. Read-only use. */
    githubToken?: string;
    /** Custom reader, e.g. `localCheckoutReader(dir)` from `@musebook/solanaos-kit/node`. Overrides GitHub. */
    readFile?: FileReader;
    fetch?: FetchLike;
}

export function githubReader(config: SolanaOSLeanConfig = {}): FileReader {
    const fetchFn = resolveFetch(config.fetch);
    const repo = config.repo ?? SOLANAOS_LEAN_REPO;
    const ref = config.ref ?? 'main';
    const token = config.githubToken ?? readEnv('GITHUB_TOKEN');
    return async (path: string) => {
        const url = `https://api.github.com/repos/${repo}/contents/${path.split('/').map(encodeURIComponent).join('/')}?ref=${encodeURIComponent(ref)}`;
        const res = await fetchFn(url, {
            headers: { accept: 'application/vnd.github.raw+json', 'user-agent': 'musebook-solanaos-kit', ...(token ? { authorization: `Bearer ${token}` } : {}) },
        });
        if (!res.ok) throw new SolanaOSHttpError(`HTTP ${res.status} reading ${repo}/${path}@${ref}${res.status === 404 && !token ? ' (repo is private: pass githubToken)' : ''}`, res.status, url, null);
        return res.text();
    };
}

export function createSolanaOSLeanApi(config: SolanaOSLeanConfig = {}) {
    const read = config.readFile ?? githubReader(config);
    return {
        repo: config.repo ?? SOLANAOS_LEAN_REPO,
        pocs: SOLANAOS_POCS,
        tools: Object.keys(SOLANAOS_TOOLS) as SolanaOSTool[],
        readFile: read,
        scanSource: scanLeanSource,
        scanFile: async (path: string) => ({ path, findings: scanLeanSource(await read(path)) }),
        pinnedClient: async () => parsePinned(await read('client/PINNED.md')),
        leanToolchain: async () => (await read('lean-toolchain')).trim(),
        pocSource: (poc: SolanaOSPoc) => read(SOLANAOS_POC_MODULES[poc]),
    };
}

export type SolanaOSLeanApi = ReturnType<typeof createSolanaOSLeanApi>;

/** Kit plugin: adds `client.solanaosLean` (repo tooling: zero-sorry scan, client pin, PoC sources). */
export function solanaosLean(config: SolanaOSLeanConfig = {}) {
    return <T extends object>(client: T) => extendClient(client, { solanaosLean: createSolanaOSLeanApi(config) });
}
