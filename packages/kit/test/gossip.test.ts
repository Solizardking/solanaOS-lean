import { describe, expect, it } from 'vitest';

import { createGossipApi, parseGossipHeader, parseGossipStatusLine, summarizeGossipLog } from '../src/gossip';
import { jsonResponse, mockFetch } from './helpers';

const LOG = `gossip-client v1 cluster=mainnet entrypoint=1.2.3.4:8001 bind-port=8001
id=Abc
t=5s nodes=0 records=0 verified=0 bad=0 malformed=0 pkts=0 pongs=0 pulls=1
t=10s nodes=812 records=4100 verified=4100 bad=0 malformed=2 pkts=950 pongs=3 pulls=2
t=15s nodes=790 records=5000 verified=4999 bad=1 malformed=2 pkts=1200 pongs=3 pulls=3
SUMMARY ...`;

describe('gossip', () => {
    it('parses status lines exactly like demo/server.py', () => {
        expect(parseGossipStatusLine('t=25s nodes=0 records=0 verified=0 bad=0 malformed=0 pkts=0 pongs=0 pulls=5')!.status).toBe('no-inbound');
        expect(parseGossipStatusLine('t=5s nodes=0 records=0 verified=0 bad=0 malformed=0 pkts=0 pongs=0 pulls=1')!.status).toBe('starting');
        expect(parseGossipStatusLine('garbage')).toBeNull();
        expect(parseGossipHeader(LOG.split('\n')[0]!)).toEqual({ cluster: 'mainnet', entrypoint: '1.2.3.4:8001', bindPort: 8001 });
    });

    it('summarises a capture', () => {
        const s = summarizeGossipLog(LOG);
        expect(s).toMatchObject({ nodesMax: 812, statusLines: 3, sawInbound: true, badSignatures: 1 });
        expect(s.last!.verified).toBe(4999);
    });

    it('snapshot needs a base URL and reads /api/gossip', async () => {
        const { fetch, calls } = mockFetch([[/api\/gossip$/, () => jsonResponse({ status: 'live', nodes: 5 })]]);
        if (!process.env.LEAN_GOSSIP_URL) expect(() => createGossipApi({ fetch }).snapshot()).toThrow(/baseUrl/);
        expect((await createGossipApi({ fetch, baseUrl: 'https://demo.example' }).snapshot()).status).toBe('live');
        expect(calls[0]!.url).toBe('https://demo.example/api/gossip');
    });
});
