import { defineConfig } from 'vitest/config';

export default defineConfig({
    test: {
        include: ['test/**/*.test.ts'],
        exclude: process.env.SOLANAOS_KIT_LIVE === '1' ? [] : ['test/live.test.ts'],
        environment: 'node',
    },
});
