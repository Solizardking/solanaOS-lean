/**
 * Signing goes through the user's own wallet signer only. The kit never loads or bundles keys.
 * In a browser, get the signer from @solana/kit-plugin-wallet, Dynamic, Phantom or a wallet adapter.
 */
import type { Instruction, TransactionSigner } from '@solana/kit';

import { createSolanaOSClient } from '@musebook/solanaos-kit';

export async function sendOnDevnet(walletSigner: TransactionSigner, instructions: Instruction[]) {
    const client = createSolanaOSClient({ cluster: 'devnet', signer: walletSigner });
    await client.assertNotMainnet(); // genesis-hash check; sendTransaction runs it too
    return client.sendTransaction(instructions);
}

// createSolanaOSClient({ cluster: 'mainnet', signer })  -> type error and runtime error.
