/**
 * Ask the model chain (Musebook gateway -> Musebook infer -> OpenRouter) for a proof,
 * then let the Lean kernel decide on the lean-prover API. A suggestion is never "verified" on its own.
 */
import { createSolanaOSClient, type ProofSuggestion, type VerifyResult } from '@musebook/solanaos-kit';

const client = createSolanaOSClient({
    prover: {
        // Server-side only. Never ship these to a browser.
        openRouterApiKey: process.env.OPENROUTER_API_KEY,
        proverToken: process.env.LEAN_PROVER_TOKEN,
    },
});

const source = 'theorem add_comm_two (a b : Nat) : a + b = b + a := by sorry';
const suggestion: ProofSuggestion = await client.prover.suggestProof(source);
console.log(`suggested via ${suggestion.endpoint}/${suggestion.model}:\n${suggestion.lean}`);

if (process.env.LEAN_PROVER_TOKEN) {
    const verdict: VerifyResult = await client.prover.verify(suggestion.lean, { original: source });
    console.log(verdict.verified ? 'formally verified under documented assumptions' : `not verified: ${verdict.verdict}`);

    // Or run the full prover loop (automation + local model + best-first search), streamed:
    for await (const ev of client.prover.proveStream(source, { holeSeconds: 60 })) {
        if (ev.type === 'log') console.log(ev.line);
        if (ev.type === 'result') console.log('result:', ev.verdict);
    }
}
