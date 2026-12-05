import { defineConfig } from 'tsup';

export default defineConfig([
    {
        entry: { index: 'src/index.ts', node: 'src/node.ts' },
        format: ['esm', 'cjs'],
        dts: true,
        sourcemap: true,
        clean: false,
        target: 'node22',
        external: ['@solana/kit', '@solana/kit-plugin-rpc', '@solana/kit-plugin-signer'],
    },
    {
        entry: { cli: 'src/cli.ts' },
        format: ['esm'],
        sourcemap: true,
        clean: false,
        target: 'node22',
        banner: { js: '#!/usr/bin/env node' },
        external: ['@solana/kit', '@solana/kit-plugin-rpc', '@solana/kit-plugin-signer'],
    },
]);
