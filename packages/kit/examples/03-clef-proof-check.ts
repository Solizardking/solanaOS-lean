/** Verified-program lookup through Clef: live program state + Lean proof coverage. Nothing is recorded. */
import { createSolanaOSClient, type ProofCheck } from '@musebook/solanaos-kit';

const client = createSolanaOSClient();
const programId = process.argv[2] ?? 'MemoSq4gqABAXKb96qnH8TysNcWxMyWCqXgDLGmfcHr';

const check: ProofCheck = await client.clef.proofCheck(programId, 'devnet');
console.log(check.label, check.lean);

// Typed System One questions (record defaults to false in the kit).
const answers = await client.clef.ask({ programId, cluster: 'devnet', canonical: ['proof_coverage', 'single_key_upgradeable'] });
console.log(answers.answers);
