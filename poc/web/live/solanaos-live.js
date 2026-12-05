// SolanaOS live: wallet connect (Wallet Standard + injected providers), cluster switch, transaction helpers.
// No keys ever leave the wallet; fresh account keypairs made here only sign their own creation.
import * as web3 from "https://esm.sh/@solana/web3.js@1.98.4";
import { Buffer } from "https://esm.sh/buffer@6.0.3";
import { CLUSTERS, BUILDS } from "./config.js";

export { web3, CLUSTERS, BUILDS };
const { Connection, PublicKey, Keypair, Transaction, SystemProgram, TransactionInstruction } = web3;

const state = { cluster: "devnet", wallet: null, pubkey: null, conn: null, listeners: [] };
export const live = state;

export function cluster() { return CLUSTERS[state.cluster]; }
export function conn() {
  if (!state.conn) state.conn = new Connection(cluster().rpc, "confirmed");
  return state.conn;
}
export function programId(name) {
  const id = cluster().programs[name];
  return id ? new PublicKey(id) : null;
}
export function onChange(fn) { state.listeners.push(fn); }
function changed() { for (const fn of state.listeners) { try { fn(state); } catch (e) { console.error(e); } } }

// ---------- wallets ----------
const standard = [];
function registerStandard(w) {
  if (!w || !w.features || !w.features["standard:connect"]) return;
  if (!w.chains || !w.chains.some((c) => c.startsWith("solana:"))) return;
  if (!w.features["solana:signTransaction"] && !w.features["solana:signAndSendTransaction"]) return;
  if (!standard.includes(w)) standard.push(w);
}
try {
  window.addEventListener("wallet-standard:register-wallet", ({ detail: cb }) => cb({ register: registerStandard }));
  window.dispatchEvent(new CustomEvent("wallet-standard:app-ready", { detail: { register: registerStandard } }));
} catch (_) {}

function injected() {
  const out = [];
  const add = (name, p) => { if (p && (p.signTransaction || p.signAndSendTransaction) && !out.some((x) => x.p === p)) out.push({ name, p }); };
  add("Phantom", window.phantom?.solana);
  add("Solflare", window.solflare);
  add("Backpack", window.backpack?.solana || window.backpack);
  add("Wallet", window.solana);
  return out;
}

export function wallets() {
  const list = standard.map((w) => ({ name: w.name, kind: "standard", w }));
  for (const i of injected()) if (!list.some((x) => x.name === i.name)) list.push({ name: i.name, kind: "injected", p: i.p });
  return list;
}

export async function connect(choice) {
  const options = wallets();
  const pick = choice || options[0];
  if (!pick) throw new Error("No Solana wallet found. Install Phantom, Solflare or Backpack, then reload.");
  if (pick.kind === "standard") {
    const res = await pick.w.features["standard:connect"].connect();
    const acct = (res.accounts || pick.w.accounts)[0];
    state.wallet = { name: pick.name, kind: "standard", w: pick.w, account: acct };
    state.pubkey = new PublicKey(acct.address);
  } else {
    const r = await pick.p.connect();
    state.wallet = { name: pick.name, kind: "injected", p: pick.p };
    state.pubkey = new PublicKey((r && r.publicKey) || pick.p.publicKey);
  }
  changed();
  return state.pubkey;
}
export async function disconnect() {
  try {
    if (state.wallet?.kind === "injected") await state.wallet.p.disconnect?.();
    else await state.wallet?.w.features["standard:disconnect"]?.disconnect();
  } catch (_) {}
  state.wallet = null; state.pubkey = null; changed();
}

// Sign with the wallet (fresh keypairs partially sign first), send, confirm. Returns the signature.
export async function send(ixs, extraSigners = []) {
  if (!state.pubkey) throw new Error("Connect a wallet first.");
  if (!cluster().enabled) throw new Error("This cluster is not live yet.");
  const c = conn();
  const { blockhash, lastValidBlockHeight } = await c.getLatestBlockhash("confirmed");
  const tx = new Transaction({ feePayer: state.pubkey, blockhash, lastValidBlockHeight }).add(...ixs);
  if (extraSigners.length) tx.partialSign(...extraSigners);
  let signed;
  if (state.wallet.kind === "injected") {
    signed = await state.wallet.p.signTransaction(tx);
  } else {
    const f = state.wallet.w.features["solana:signTransaction"];
    const bytes = tx.serialize({ requireAllSignatures: false, verifySignatures: false });
    const [out] = await f.signTransaction({ transaction: bytes, account: state.wallet.account, chain: "solana:" + state.cluster });
    signed = Transaction.from(out.signedTransaction);
  }
  const sig = await c.sendRawTransaction(signed.serialize(), { skipPreflight: false });
  const r = await c.confirmTransaction({ signature: sig, blockhash, lastValidBlockHeight }, "confirmed");
  if (r.value.err) throw new Error("Transaction failed: " + JSON.stringify(r.value.err) + " (" + sig + ")");
  return sig;
}

// A program-owned account of `space` bytes, made by the wallet in the same transaction.
export async function createOwned(newKp, space, owner, extraLamports = 0) {
  const lamports = (await conn().getMinimumBalanceForRentExemption(space)) + extraLamports;
  return SystemProgram.createAccount({ fromPubkey: state.pubkey, newAccountPubkey: newKp.publicKey, lamports, space, programId: owner });
}

export async function programStatus(name) {
  const id = programId(name);
  if (!id) return { live: false, why: "no program on this cluster yet" };
  try {
    const info = await conn().getAccountInfo(id);
    if (!info) return { live: false, id, why: "not deployed yet" };
    if (!info.executable) return { live: false, id, why: "account is not a program" };
    return { live: true, id };
  } catch (e) { return { live: false, id, why: "RPC error: " + e.message }; }
}

// ---------- bytes ----------
export function u64le(n) { const b = new Uint8Array(8); new DataView(b.buffer).setBigUint64(0, BigInt(n), true); return b; }
export function readU64(data, off) { return new DataView(data.buffer, data.byteOffset + off, 8).getBigUint64(0, true); }
export function concat(...parts) {
  const n = parts.reduce((a, p) => a + p.length, 0); const out = new Uint8Array(n); let o = 0;
  for (const p of parts) { out.set(p, o); o += p.length; } return out;
}
export function ix(program, keys, data) {
  return new TransactionInstruction({ programId: program, keys: keys.map(([pubkey, isSigner, isWritable]) => ({ pubkey, isSigner, isWritable })), data: Buffer.from(data) });
}
export function hexToBytes(h) { const s = h.replace(/^0x/, ""); const out = new Uint8Array(s.length / 2); for (let i = 0; i < out.length; i++) out[i] = parseInt(s.substr(i * 2, 2), 16); return out; }
export function short(k) { const s = k.toBase58 ? k.toBase58() : String(k); return s.slice(0, 4) + "…" + s.slice(-4); }
export function link(kind, id, text) { return `<a href="${cluster().explorer(kind, id)}" target="_blank" rel="noopener">${text || short(id)}</a>`; }

// ---------- the shared bar: cluster switch + wallet button ----------
export function mountBar(el, programName) {
  el.innerHTML = `
    <div class="row" style="justify-content:space-between">
      <div class="row" style="margin:0">
        <label class="small muted" for="mb-cluster">Cluster</label>
        <select id="mb-cluster" style="background:#0b0b14;color:#e8e8f0;border:1px solid #26263a;border-radius:8px;padding:8px 10px">
          ${Object.entries(CLUSTERS).map(([k, c]) => `<option value="${k}" ${c.enabled ? "" : "disabled"} ${k === state.cluster ? "selected" : ""}>${c.label}</option>`).join("")}
        </select>
        <span id="mb-status" class="small muted">checking program…</span>
      </div>
      <div class="row" style="margin:0">
        <span id="mb-who" class="small mono muted"></span>
        <button id="mb-connect" type="button">Connect wallet</button>
      </div>
    </div>`;
  const sel = el.querySelector("#mb-cluster");
  const status = el.querySelector("#mb-status");
  const who = el.querySelector("#mb-who");
  const btn = el.querySelector("#mb-connect");
  async function refresh() {
    const st = await programStatus(programName);
    status.innerHTML = st.live
      ? `<span class="ok">● live</span> program ${link("address", st.id.toBase58())} · build sha256 <code>${BUILDS[programName].sha256.slice(0, 12)}…</code>`
      : `<span class="fail">●</span> ${st.why}${st.id ? " · " + link("address", st.id.toBase58()) : ""}`;
    status.dataset.live = st.live ? "1" : "";
  }
  sel.addEventListener("change", () => { state.cluster = sel.value; state.conn = null; refresh(); changed(); });
  btn.addEventListener("click", async () => {
    try {
      if (state.pubkey) { await disconnect(); return; }
      const ws = wallets();
      let choice = ws[0];
      if (ws.length > 1) {
        const names = ws.map((w, i) => `${i + 1}. ${w.name}`).join("\n");
        const n = parseInt(prompt("Choose a wallet:\n" + names, "1"), 10);
        choice = ws[(n || 1) - 1];
      }
      await connect(choice);
    } catch (e) { alert(e.message); }
  });
  onChange(() => {
    who.textContent = state.pubkey ? `${state.wallet.name}: ${short(state.pubkey)}` : "";
    btn.textContent = state.pubkey ? "Disconnect" : "Connect wallet";
  });
  refresh();
  return { refresh };
}
