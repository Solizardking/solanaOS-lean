/** Node-only helpers: local checkouts, running solanaOS-lean tools, loading a private env file. */
import { spawn } from 'node:child_process';
import { readdir, readFile } from 'node:fs/promises';
import { join, relative, resolve } from 'node:path';

import { type FileReader, type LeanFinding, scanLeanSource, SOLANAOS_TOOLS, type SolanaOSTool } from './solanaos-lean';

export * from './index';

/** Reads files from a local solanaOS-lean checkout (pass to `solanaosLean({ readFile })`). */
export function localCheckoutReader(dir: string): FileReader {
    const root = resolve(dir);
    return async (path: string) => {
        const full = resolve(root, path);
        if (!full.startsWith(root)) throw new Error(`path escapes checkout: ${path}`);
        return readFile(full, 'utf8');
    };
}

const SKIP_DIRS = new Set(['.lake', '.git', '.deps', 'target', 'node_modules', 'dist']);

/** Walks a checkout like scripts/check-sorry.py and returns every finding. */
export async function scanCheckout(dir: string): Promise<{ scanned: number; findings: Array<LeanFinding & { path: string }> }> {
    const root = resolve(dir);
    const findings: Array<LeanFinding & { path: string }> = [];
    let scanned = 0;
    async function walk(d: string): Promise<void> {
        for (const ent of await readdir(d, { withFileTypes: true })) {
            const p = join(d, ent.name);
            if (ent.isDirectory()) {
                if (!SKIP_DIRS.has(ent.name) && ent.name !== 'scratch') await walk(p);
            } else if (ent.name.endsWith('.lean')) {
                const src = await readFile(p, 'utf8');
                if (src.startsWith('-- scratch')) continue;
                scanned++;
                for (const f of scanLeanSource(src)) findings.push({ ...f, path: relative(root, p) });
            }
        }
    }
    await walk(root);
    return { scanned, findings };
}

export interface ToolRun {
    tool: SolanaOSTool;
    code: number | null;
    stdout: string;
    stderr: string;
}

/** Runs one of the repo's own scripts in a local checkout (no network beyond what the script itself does). */
export function runSolanaOSTool(dir: string, tool: SolanaOSTool, opts: { timeoutMs?: number; onLine?: (line: string) => void } = {}): Promise<ToolRun> {
    const [cmd, ...args] = SOLANAOS_TOOLS[tool];
    return new Promise((res, rej) => {
        const child = spawn(cmd, args, { cwd: resolve(dir), env: process.env, timeout: opts.timeoutMs });
        let stdout = '';
        let stderr = '';
        child.stdout.on('data', (b: Buffer) => {
            stdout += b;
            if (opts.onLine) for (const l of String(b).split('\n')) if (l) opts.onLine(l);
        });
        child.stderr.on('data', (b: Buffer) => (stderr += b));
        child.on('error', rej);
        child.on('close', code => res({ tool, code, stdout, stderr }));
    });
}

/**
 * Loads KEY=VALUE pairs from a private env file (default /home/box/.secrets/lean-tool.env) into `process.env`
 * without overriding existing values. Values are never logged or returned.
 */
export async function loadEnvFile(path = process.env.SOLANAOS_ENV_FILE ?? '/home/box/.secrets/lean-tool.env', keys?: string[]): Promise<string[]> {
    let text: string;
    try {
        text = await readFile(path, 'utf8');
    } catch {
        return [];
    }
    const loaded: string[] = [];
    for (const raw of text.split('\n')) {
        const m = /^\s*(?:export\s+)?([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*)\s*$/.exec(raw);
        if (!m) continue;
        const [, k, v] = m as unknown as [string, string, string];
        if (keys && !keys.includes(k)) continue;
        if (process.env[k] === undefined) {
            process.env[k] = v.replace(/^(['"])(.*)\1$/, '$2');
            loaded.push(k);
        }
    }
    return loaded;
}
