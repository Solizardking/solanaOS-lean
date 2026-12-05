/** Node / E2B sandbox: load the private env file, scan a solanaOS-lean checkout, run its own tools. */
import { createSolanaOSClient, loadEnvFile, localCheckoutReader, runSolanaOSTool, scanCheckout } from '@musebook/solanaos-kit/node';

const loaded = await loadEnvFile(); // names only, values are never printed
console.log('env loaded:', loaded);

const dir = process.env.SOLANAOS_LEAN_DIR ?? '.';
const client = createSolanaOSClient({ solanaosLean: { readFile: localCheckoutReader(dir) } });
console.log('client pin:', await client.solanaosLean.pinnedClient());

const scan = await scanCheckout(dir);
console.log(`${scan.scanned} files, ${scan.findings.length} findings`);

if (process.env.RUN_LEAN_TESTS === '1') {
    const run = await runSolanaOSTool(dir, 'check-sorry');
    console.log(run.code, run.stdout);
}
