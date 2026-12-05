/** Read-only SolanaOS client on devnet: no signer, nothing can be sent. */
import { createSolanaOSClient } from '@musebook/solanaos-kit';

const client = createSolanaOSClient(); // devnet, read-only

const slot: bigint = await client.rpc.getSlot().send();
const models = await client.prover.listModels('musebook-gateway');
const ledger = await client.clef.ledger();

console.log({ slot, gatewayModels: models.length, clefBatches: ledger.batches.length, readOnly: client.readOnly });
