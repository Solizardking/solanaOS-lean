import { readFile } from 'node:fs/promises';

import { createSolanaOSClient, type SolanaOSCluster } from './client';
import { loadEnvFile, scanCheckout } from './node';
import { address } from '@solana/kit';

const HELP = `solanaos-kit (Musebook) — read-only / devnet by default

  solanaos-kit status                         prover health, gateway models, Clef ledger
  solanaos-kit models [endpoint]              list models (musebook-gateway | musebook-infer | openrouter)
  solanaos-kit suggest <file.lean>            ask the model chain for a proof (NOT verified)
  solanaos-kit verify <file.lean> [orig]      Lean-kernel verify on the lean-prover API (needs LEAN_PROVER_TOKEN)
  solanaos-kit prove <file.lean>              lean-prover prove, streamed (needs LEAN_PROVER_TOKEN)
  solanaos-kit proof-check <program> [--cluster devnet|mainnet]   Clef verified-program lookup
  solanaos-kit vote-status [--cluster devnet|mainnet] [--identity X --vote Y]
  solanaos-kit gossip <logfile | url>         summarise a gossip log, or read /api/gossip from a demo server
  solanaos-kit scan [dir]                     zero-sorry / axiom scan of a Lean checkout

Env: OPENROUTER_API_KEY, OPENROUTER_MODEL, MUSEBOOK_PROVER_MODEL, LEAN_PROVER_URL, LEAN_PROVER_TOKEN, LEAN_GOSSIP_URL.
Loads missing values from SOLANAOS_ENV_FILE (default /home/box/.secrets/lean-tool.env). Secrets are never printed.`;

function flag(args: string[], name: string): string | undefined {
    const i = args.indexOf(`--${name}`);
    return i >= 0 ? args[i + 1] : undefined;
}

const json = (v: unknown) => JSON.stringify(v, (_k, x) => (typeof x === 'bigint' ? x.toString() : x), 2);

async function main(argv: string[]) {
    const [cmd, ...args] = argv;
    if (!cmd || cmd === '-h' || cmd === '--help') return console.log(HELP);
    await loadEnvFile(undefined, ['OPENROUTER_API_KEY', 'OPENROUTER_MODEL', 'LEAN_PROVER_TOKEN', 'LEAN_PROVER_URL', 'MUSEBOOK_PROVER_MODEL']);
    const cluster = (flag(args, 'cluster') ?? 'devnet') as SolanaOSCluster;
    const client = createSolanaOSClient({
        cluster,
        voteLoop: {
            identity: flag(args, 'identity') ? address(flag(args, 'identity')!) : undefined,
            voteAccount: flag(args, 'vote') ? address(flag(args, 'vote')!) : undefined,
        },
    });
    switch (cmd) {
        case 'status': {
            const [prover, models, ledger] = await Promise.allSettled([
                client.prover.health(),
                client.prover.listModels('musebook-gateway'),
                client.clef.ledger(),
            ]);
            console.log(json({
                prover: { url: client.prover.proverUrl, healthy: prover.status === 'fulfilled' ? prover.value : false },
                endpoints: client.prover.endpoints.map(e => ({ name: e.name, baseUrl: e.baseUrl, model: e.model, auth: !!e.apiKey })),
                gatewayModels: models.status === 'fulfilled' ? models.value.length : String(models.reason),
                clefLedger: ledger.status === 'fulfilled' ? { cluster: ledger.value.cluster, batches: ledger.value.batches.length, canSign: ledger.value.recorder.can_sign } : String(ledger.reason),
            }));
            return;
        }
        case 'models': {
            const m = await client.prover.listModels(args[0] ?? 'musebook-gateway');
            return console.log(m.map(x => `${x.id}${x.kind ? `  (${x.kind})` : ''}`).join('\n'));
        }
        case 'suggest': {
            const r = await client.prover.suggestProof(await readFile(args[0]!, 'utf8'));
            console.error(`# via ${r.endpoint} / ${r.model} — unverified suggestion; run \`solanaos-kit verify\``);
            return console.log(r.lean);
        }
        case 'verify': {
            const r = await client.prover.verify(await readFile(args[0]!, 'utf8'), { original: args[1] ? await readFile(args[1], 'utf8') : undefined });
            console.log(r.text ?? json(r));
            process.exitCode = r.verified ? 0 : 1;
            return;
        }
        case 'prove': {
            for await (const ev of client.prover.proveStream(await readFile(args[0]!, 'utf8'))) {
                if (ev.type === 'log') console.error(ev.line);
                else if (ev.type === 'result') console.log(json(ev));
                else if (ev.type === 'error') throw new Error(ev.error);
            }
            return;
        }
        case 'proof-check':
            return console.log(json(await client.clef.proofCheck(args[0]!, cluster === 'mainnet' ? 'mainnet' : 'devnet')));
        case 'vote-status':
            return console.log(json(await client.voteLoop.status()));
        case 'gossip': {
            const src = args[0];
            if (src && /^https?:/.test(src)) {
                const { createGossipApi } = await import('./gossip');
                return console.log(json(await createGossipApi({ baseUrl: src }).snapshot()));
            }
            return console.log(json(client.gossip.summarizeLog(await readFile(src!, 'utf8'))));
        }
        case 'scan': {
            const r = await scanCheckout(args[0] ?? '.');
            for (const f of r.findings) console.log(`${f.path}:${f.line}: \`${f.kind}\``);
            console.log(`${r.findings.length ? 'FAILED' : 'OK'}: ${r.scanned} .lean files, ${r.findings.length} finding(s)`);
            process.exitCode = r.findings.length ? 1 : 0;
            return;
        }
        default:
            console.error(HELP);
            process.exitCode = 2;
    }
}

main(process.argv.slice(2)).catch(e => {
    console.error(`solanaos-kit: ${(e as Error).message}`);
    process.exitCode = 1;
});
