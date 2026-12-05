import { execFileSync } from 'node:child_process';
import { mkdtemp, writeFile } from 'node:fs/promises';
import { tmpdir } from 'node:os';
import { join, resolve } from 'node:path';

import { describe, expect, it } from 'vitest';

import { loadEnvFile, localCheckoutReader, scanCheckout } from '../src/node';

const REPO = resolve(__dirname, '../../..');

describe('node helpers', () => {
    it('scanCheckout agrees with scripts/check-sorry.py on this repo', async () => {
        const r = await scanCheckout(REPO);
        let py = '';
        try {
            py = execFileSync('python3', [join(REPO, 'scripts/check-sorry.py'), REPO], { encoding: 'utf8' });
        } catch (e) {
            py = String((e as { stdout?: string }).stdout ?? '');
        }
        const m = /(\d+) (?:\.lean files|files)/.exec(py);
        expect(m).not.toBeNull();
        expect(r.scanned).toBe(Number(m![1]));
        const pyFindings = /FAILED: (\d+) finding/.exec(py);
        expect(r.findings.length).toBe(pyFindings ? Number(pyFindings[1]) : 0);
    });

    it('local reader refuses to escape the checkout', async () => {
        const read = localCheckoutReader(REPO);
        expect((await read('lean-toolchain')).trim()).toMatch(/^leanprover\/lean4:/);
        await expect(read('../../etc/passwd')).rejects.toThrow(/escapes/);
    });

    it('loadEnvFile fills only missing keys and returns names, not values', async () => {
        const dir = await mkdtemp(join(tmpdir(), 'sos-kit-'));
        const f = join(dir, 'x.env');
        await writeFile(f, 'SOS_KIT_A=1\nexport SOS_KIT_B="two"\nSOS_KIT_C=3\n# c\n');
        process.env.SOS_KIT_C = 'keep';
        const loaded = await loadEnvFile(f, ['SOS_KIT_A', 'SOS_KIT_B', 'SOS_KIT_C']);
        expect(loaded).toEqual(['SOS_KIT_A', 'SOS_KIT_B']);
        expect(process.env.SOS_KIT_B).toBe('two');
        expect(process.env.SOS_KIT_C).toBe('keep');
        expect(await loadEnvFile(join(dir, 'missing.env'))).toEqual([]);
    });
});
