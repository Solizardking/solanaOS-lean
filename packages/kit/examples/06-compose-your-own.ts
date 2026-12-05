/** The plugins are ordinary Kit plugins: compose only what you need. */
import { createClient } from '@solana/kit';
import { solanaRpcConnection } from '@solana/kit-plugin-rpc';

import { clef, leanProver, leanVoteLoop } from '@musebook/solanaos-kit';

const client = createClient()
    .use(solanaRpcConnection({ rpcUrl: 'https://api.devnet.solana.com' }))
    .use(leanProver({ endpoints: [{ name: 'my-gateway', baseUrl: 'https://gateway.musebook.trade/v1', model: 'auto' }] }))
    .use(clef())
    .use(leanVoteLoop()); // needs client.rpc, enforced by the type system

const status = await client.voteLoop.status();
console.log(status.voteAccountState, client.prover.endpoints.map(e => e.name), client.clef.baseUrl);
