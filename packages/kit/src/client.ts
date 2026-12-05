import { createClient, extendClient, type GetGenesisHashApi, type Rpc, type TransactionSigner } from '@solana/kit';
import {
    rpcAirdrop,
    rpcGetMinimumBalance,
    rpcTransactionPlanner,
    rpcTransactionPlanSendingExecutor,
    solanaRpcConnection,
} from '@solana/kit-plugin-rpc';
import { signer as signerPlugin } from '@solana/kit-plugin-signer';

import { clef, type ClefConfig } from './clef';
import { leanGossip, type GossipConfig } from './gossip';
import { leanProver, type LeanProverConfig } from './prover';
import { solanaosLean, type SolanaOSLeanConfig } from './solanaos-lean';
import { leanVoteLoop, type VoteLoopConfig } from './vote-loop';

export type SolanaOSCluster = 'devnet' | 'localnet' | 'testnet' | 'mainnet';

export const CLUSTER_RPC: Record<SolanaOSCluster, string> = {
    devnet: 'https://api.devnet.solana.com',
    localnet: 'http://127.0.0.1:8899',
    testnet: 'https://api.testnet.solana.com',
    mainnet: 'https://api.mainnet-beta.solana.com',
};

interface BaseConfig {
    rpcUrl?: string;
    rpcSubscriptionsUrl?: string;
    prover?: LeanProverConfig;
    clef?: ClefConfig;
    gossip?: GossipConfig;
    voteLoop?: VoteLoopConfig;
    solanaosLean?: SolanaOSLeanConfig;
}

export interface SolanaOSReadOnlyConfig extends BaseConfig {
    /** Default `'devnet'`. `'mainnet'` is read-only in this kit: no signer, no transaction sending. */
    cluster?: SolanaOSCluster;
    signer?: undefined;
}

export interface SolanaOSSigningConfig extends BaseConfig {
    /** Signing is limited to devnet / localnet / testnet. */
    cluster?: Exclude<SolanaOSCluster, 'mainnet'>;
    /**
     * The user's wallet signer (e.g. from `@solana/kit-plugin-wallet` or a wallet adapter).
     * The kit never creates, loads or bundles keys.
     */
    signer: TransactionSigner;
}

/** Genesis hash of Solana mainnet-beta. */
export const MAINNET_GENESIS_HASH = '5eykt4UsFv8P8NJdTREpY1vzqKqZKvdp';

export class MainnetSendBlockedError extends Error {
    constructor() {
        super('SolanaOS kit: refusing to send a transaction to mainnet (genesis hash matched mainnet-beta).');
        this.name = 'MainnetSendBlockedError';
    }
}

/**
 * Kit plugin: wraps `sendTransaction(s)` so they first check the RPC's genesis hash and refuse mainnet,
 * whatever the RPC URL looks like. Install after the transaction executor.
 */
export function mainnetSendGuard() {
    return <
        T extends {
            rpc: Rpc<GetGenesisHashApi>;
            sendTransaction: (...args: never[]) => Promise<unknown>;
            sendTransactions: (...args: never[]) => Promise<unknown>;
        },
    >(
        client: T,
    ) => {
        let checked: Promise<void> | undefined;
        const assertNotMainnet = () =>
            (checked ??= client.rpc
                .getGenesisHash()
                .send()
                .then(h => {
                    if (h === MAINNET_GENESIS_HASH) throw new MainnetSendBlockedError();
                })
                .catch(e => {
                    checked = undefined;
                    throw e;
                }));
        const send = client.sendTransaction;
        const sendMany = client.sendTransactions;
        return extendClient(client, {
            assertNotMainnet,
            sendTransaction: (async (...args: never[]) => {
                await assertNotMainnet();
                return send(...args);
            }) as T['sendTransaction'],
            sendTransactions: (async (...args: never[]) => {
                await assertNotMainnet();
                return sendMany(...args);
            }) as T['sendTransactions'],
        });
    };
}

function composeReadOnly(config: BaseConfig & { cluster?: SolanaOSCluster }) {
    const cluster = config.cluster ?? 'devnet';
    return createClient()
        .use(solanaRpcConnection({ rpcUrl: config.rpcUrl ?? CLUSTER_RPC[cluster], rpcSubscriptionsUrl: config.rpcSubscriptionsUrl }))
        .use(rpcGetMinimumBalance())
        .use(leanProver(config.prover))
        .use(clef(config.clef))
        .use(leanGossip(config.gossip))
        .use(leanVoteLoop(config.voteLoop))
        .use(solanaosLean(config.solanaosLean))
        .use(c => extendClient(c, { cluster, readOnly: true as const }));
}

function composeSigning(config: SolanaOSSigningConfig) {
    const cluster = config.cluster ?? 'devnet';
    return createClient()
        .use(signerPlugin(config.signer))
        .use(solanaRpcConnection({ rpcUrl: config.rpcUrl ?? CLUSTER_RPC[cluster], rpcSubscriptionsUrl: config.rpcSubscriptionsUrl }))
        .use(rpcGetMinimumBalance())
        .use(rpcAirdrop())
        .use(rpcTransactionPlanner())
        .use(rpcTransactionPlanSendingExecutor())
        .use(mainnetSendGuard())
        .use(leanProver(config.prover))
        .use(clef(config.clef))
        .use(leanGossip(config.gossip))
        .use(leanVoteLoop(config.voteLoop))
        .use(solanaosLean(config.solanaosLean))
        .use(c => extendClient(c, { cluster, readOnly: false as const }));
}

export type SolanaOSReadOnlyClient = ReturnType<typeof composeReadOnly>;
export type SolanaOSSigningClient = ReturnType<typeof composeSigning>;

/**
 * Composes every SolanaOS kit plugin on top of a Solana Kit client.
 *
 * - No signer: read-only client (RPC reads, prover, Clef, gossip, vote-loop status, repo tooling). Devnet by default.
 * - With the user's wallet signer: adds transaction planning and sending, devnet/localnet/testnet only.
 */
export function createSolanaOSClient(config?: SolanaOSReadOnlyConfig): SolanaOSReadOnlyClient;
export function createSolanaOSClient(config: SolanaOSSigningConfig): SolanaOSSigningClient;
export function createSolanaOSClient(config: SolanaOSReadOnlyConfig | SolanaOSSigningConfig = {}) {
    if (config.signer) {
        if ((config.cluster as SolanaOSCluster | undefined) === 'mainnet' || /mainnet/i.test(config.rpcUrl ?? '')) {
            throw new Error('SolanaOS kit: transaction sending on mainnet is disabled. Use a read-only client (no signer) for mainnet reads.');
        }
        return composeSigning(config as SolanaOSSigningConfig);
    }
    return composeReadOnly(config);
}
