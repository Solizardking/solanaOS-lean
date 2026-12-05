/** lean-solana-client status readers. Mainnet is allowed here because these are reads only. */
import { readFile } from 'node:fs/promises';

import { createSolanaOSClient, type VoteLoopStatus } from '@musebook/solanaos-kit';

const mainnet = createSolanaOSClient({ cluster: 'mainnet' }); // read-only: no signer possible
const vote: VoteLoopStatus = await mainnet.voteLoop.status();
console.log(vote.voteAccountState, `${vote.identityLamports} lamports`, vote.slotsBehind);

// Gossip: summarise a capture log, or read a running demo server's /api/gossip.
if (process.argv[2]) {
    const summary = mainnet.gossip.summarizeLog(await readFile(process.argv[2], 'utf8'));
    console.log(summary.nodesMax, summary.sawInbound, summary.badSignatures);
}
if (process.env.LEAN_GOSSIP_URL) console.log(await mainnet.gossip.snapshot());
