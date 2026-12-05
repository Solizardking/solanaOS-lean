import { readFile, stat } from 'node:fs/promises';
import { resolve } from 'node:path';

import { describe, expect, it } from 'vitest';

import { createSolanaOSLeanApi, githubReader, parsePinned, scanLeanSource, SOLANAOS_POC_MODULES, SOLANAOS_TOOLS } from '../src/solanaos-lean';
import { jsonResponse, mockFetch } from './helpers';

const REPO = resolve(__dirname, '../../..');

describe('zero-sorry scan', () => {
    it('ignores comments and strings, catches holes and axioms', () => {
        const src = [
            '/- sorry in a /- nested -/ comment -/',
            'def s := "sorry"',
            '-- admit',
            'theorem a : True := by sorry',
            'theorem b : True := by native_decide',
            'private axiom bad : False',
            'theorem my_sorry_lemma : True := trivial',
        ].join('\n');
        expect(scanLeanSource(src)).toEqual([
            { line: 4, kind: 'sorry' },
            { line: 5, kind: 'native_decide' },
            { line: 6, kind: 'axiom' },
        ]);
        expect(scanLeanSource('-- scratch\ntheorem a : True := by sorry')).toEqual([]);
    });
});

describe('repo tooling', () => {
    it('parses the real client/PINNED.md', async () => {
        const pin = parsePinned(await readFile(resolve(REPO, 'client/PINNED.md'), 'utf8'));
        expect(pin?.repo).toBe('Solizardking/lean-solana-client');
        expect(pin?.commit).toMatch(/^[0-9a-f]{40}$/);
    });

    it('every PoC module and tool script exists in this checkout', async () => {
        for (const p of Object.values(SOLANAOS_POC_MODULES)) await expect(stat(resolve(REPO, p))).resolves.toBeTruthy();
        for (const [, ...args] of Object.values(SOLANAOS_TOOLS)) {
            const script = args.find(a => a.includes('/'));
            if (script) await expect(stat(resolve(REPO, script))).resolves.toBeTruthy();
        }
    });

    it('github reader asks for raw content and explains a private-repo 404', async () => {
        const { fetch, calls } = mockFetch([[/lean-toolchain/, () => new Response('leanprover/lean4:v4.36.0\n')]]);
        const api = createSolanaOSLeanApi({ fetch, githubToken: 'gh-test' });
        expect(await api.leanToolchain()).toBe('leanprover/lean4:v4.36.0');
        expect(calls[0]!.headers.authorization).toBe('Bearer gh-test');
        expect(calls[0]!.headers.accept).toBe('application/vnd.github.raw+json');
        const r = githubReader({ fetch: async () => jsonResponse({}, 404), githubToken: undefined });
        if (!process.env.GITHUB_TOKEN) await expect(r('x')).rejects.toThrow(/private/);
    });
});
