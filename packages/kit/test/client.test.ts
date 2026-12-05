import { createClient, extendClient, generateKeyPairSigner } from '@solana/kit';
import { describe, expect, it } from 'vitest';

import { createSolanaOSClient, MAINNET_GENESIS_HASH, MainnetSendBlockedError, mainnetSendGuard } from '../src/client';
import { clef, leanGossip, leanProver, leanVoteLoop, solanaosLean } from '../src/index';

describe('createSolanaOSClient', () => {
    it('is read-only on devnet by default with every plugin installed', () => {
        const c = createSolanaOSClient();
        expect(c.cluster).toBe('devnet');
        expect(c.readOnly).toBe(true);
        for (const k of ['rpc', 'prover', 'clef', 'gossip', 'voteLoop', 'solanaosLean', 'getMinimumBalance']) expect(c).toHaveProperty(k);
        expect('sendTransaction' in c).toBe(false);
        expect('payer' in c).toBe(false);
    });

    it('allows mainnet only as read-only', async () => {
        const signer = await generateKeyPairSigner(); // in-memory test signer, stands in for a wallet signer
        expect(createSolanaOSClient({ cluster: 'mainnet' }).readOnly).toBe(true);
        // @ts-expect-error mainnet + signer is a type error too
        expect(() => createSolanaOSClient({ cluster: 'mainnet', signer })).toThrow(/mainnet is disabled/);
        expect(() => createSolanaOSClient({ signer, rpcUrl: 'https://my-mainnet-rpc.example' })).toThrow(/mainnet/);
    });

    it('installs the wallet signer and sending on devnet', async () => {
        const signer = await generateKeyPairSigner();
        const c = createSolanaOSClient({ signer });
        expect(c.readOnly).toBe(false);
        expect(c.payer).toBe(signer);
        expect(c.identity).toBe(signer);
        expect(typeof c.sendTransaction).toBe('function');
        expect(typeof c.assertNotMainnet).toBe('function');
    });
});

describe('mainnetSendGuard', () => {
    const base = (genesis: string) => {
        let sent = 0;
        const client = createClient()
            .use(c =>
                extendClient(c, {
                    rpc: { getGenesisHash: () => ({ send: async () => genesis }) } as any,
                    sendTransaction: async (_x: unknown) => ++sent,
                    sendTransactions: async (_x: unknown) => ++sent,
                }),
            )
            .use(mainnetSendGuard());
        return { client, sent: () => sent };
    };

    it('refuses to send when the RPC is mainnet, whatever its URL', async () => {
        const { client, sent } = base(MAINNET_GENESIS_HASH);
        await expect(client.sendTransaction(1 as never)).rejects.toBeInstanceOf(MainnetSendBlockedError);
        await expect(client.sendTransactions(1 as never)).rejects.toBeInstanceOf(MainnetSendBlockedError);
        expect(sent()).toBe(0);
    });

    it('passes through on devnet', async () => {
        const { client, sent } = base('EtWTRABZaYq6iMfeYKouRu166VU2xqa1wcaWoxPkrZBG');
        await client.sendTransaction(1 as never);
        expect(sent()).toBe(1);
    });
});

describe('granular composition', () => {
    it('plugins compose with plain createClient()', () => {
        const c = createClient().use(leanProver()).use(clef()).use(leanGossip()).use(solanaosLean());
        expect(Object.keys(c)).toEqual(expect.arrayContaining(['prover', 'clef', 'gossip', 'solanaosLean']));
        // @ts-expect-error leanVoteLoop needs client.rpc first
        createClient().use(leanVoteLoop());
    });
});
