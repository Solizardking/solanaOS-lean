// Musebook programs in LiteSVM (Agave's runtime):
//   cargo run --release --manifest-path tests/Cargo.toml -- airdrop build/musebook_airdrop.so
//   cargo run --release --manifest-path tests/Cargo.toml -- ptoken  build/musebook_ptoken.so
use {
    litesvm::LiteSVM,
    solana_account::Account,
    solana_address::Address,
    solana_instruction::{account_meta::AccountMeta, Instruction},
    solana_keypair::Keypair,
    solana_message::Message,
    solana_signer::Signer,
    solana_transaction::Transaction,
};

const SYSTEM: Address = solana_address::address!("11111111111111111111111111111111");

fn send(svm: &mut LiteSVM, payer: &Keypair, ix: Instruction, signers: &[&Keypair]) -> bool {
    let mut all: Vec<&Keypair> = vec![payer];
    all.extend_from_slice(signers);
    let msg = Message::new(&[ix], Some(&payer.pubkey()));
    let tx = Transaction::new(&all, msg, svm.latest_blockhash());
    let r = svm.send_transaction(tx);
    svm.expire_blockhash();
    if let Err(e) = &r { println!("       refused: {:?}", e.err); }
    r.is_ok()
}

fn meta(a: Address, signer: bool, writable: bool) -> AccountMeta { AccountMeta { pubkey: a, is_signer: signer, is_writable: writable } }
fn own(svm: &mut LiteSVM, a: Address, program: Address, lamports: u64, len: usize) {
    svm.set_account(a, Account { lamports, data: vec![0; len], owner: program, executable: false, rent_epoch: 0 }).unwrap();
}
fn bal(svm: &LiteSVM, a: Address) -> u64 { svm.get_account(&a).map(|x| x.lamports).unwrap_or(0) }
fn data(svm: &LiteSVM, a: Address) -> Vec<u8> { svm.get_account(&a).unwrap().data }

fn airdrop(so: &str) -> bool {
    let mut svm = LiteSVM::new();
    let program = Address::new_unique();
    svm.add_program_from_file(program, so).unwrap();
    let payer = Keypair::new();
    svm.airdrop(&payer.pubkey(), 10_000_000_000).unwrap();
    let (admin, alice, mallory, dist, t1, t2, fake) = (Keypair::new(), Keypair::new(), Keypair::new(), Keypair::new(), Keypair::new(), Keypair::new(), Keypair::new());
    for k in [&admin, &alice, &mallory] { svm.airdrop(&k.pubkey(), 1_000_000_000).unwrap(); }
    own(&mut svm, dist.pubkey(), program, 5_000_000_000, 64);
    own(&mut svm, t1.pubkey(), program, 10_000_000, 80);
    own(&mut svm, t2.pubkey(), program, 10_000_000, 80);
    // a ticket-shaped account NOT owned by the program, claiming 4 SOL for mallory
    let mut fd = vec![0u8; 80];
    fd[..32].copy_from_slice(dist.pubkey().as_ref()); fd[32..64].copy_from_slice(mallory.pubkey().as_ref());
    fd[64..72].copy_from_slice(&4_000_000_000u64.to_le_bytes());
    svm.set_account(fake.pubkey(), Account { lamports: 10_000_000, data: fd, owner: SYSTEM, executable: false, rent_epoch: 0 }).unwrap();
    let root = [7u8; 32];
    let ix = |d: Vec<u8>, a: Vec<AccountMeta>| Instruction { program_id: program, accounts: a, data: d };
    let init = |r: [u8; 32]| { let mut d = vec![0u8]; d.extend_from_slice(&r); d };
    let add = |who: Address, amt: u64| { let mut d = vec![1u8]; d.extend_from_slice(who.as_ref()); d.extend_from_slice(&amt.to_le_bytes()); d };
    let (d, a, m) = (dist.pubkey(), alice.pubkey(), mallory.pubkey());
    let mut ok = true;
    let mut check = |name: &str, c: bool| { println!("{} airdrop: {}", if c { "ok  " } else { "FAIL" }, name); ok &= c; };

    check("init without the distributor's signature refused", !send(&mut svm, &payer, ix(init(root), vec![meta(d, false, true), meta(admin.pubkey(), true, false), meta(SYSTEM, false, false)]), &[&admin]));
    check("init", send(&mut svm, &payer, ix(init(root), vec![meta(d, true, true), meta(admin.pubkey(), true, false), meta(SYSTEM, false, false)]), &[&dist, &admin]));
    let dd = data(&svm, d);
    check("stores admin then root", dd[..32] == admin.pubkey().to_bytes() && dd[32..] == root);
    check("second init refused", !send(&mut svm, &payer, ix(init([9; 32]), vec![meta(d, true, true), meta(m, true, false), meta(SYSTEM, false, false)]), &[&dist, &mallory]));
    check("ticket added by a non-admin refused", !send(&mut svm, &payer, ix(add(m, 1_000_000_000), vec![meta(d, false, false), meta(t1.pubkey(), true, true), meta(m, true, false)]), &[&t1, &mallory]));
    check("add ticket for alice (1.5 SOL)", send(&mut svm, &payer, ix(add(a, 1_500_000_000), vec![meta(d, false, false), meta(t1.pubkey(), true, true), meta(admin.pubkey(), true, false)]), &[&t1, &admin]));
    let td = data(&svm, t1.pubkey());
    check("ticket stores distributor, recipient, amount, unclaimed", td[..32] == d.to_bytes() && td[32..64] == a.to_bytes() && td[64..72] == 1_500_000_000u64.to_le_bytes() && td[72..] == [0; 8]);
    check("re-adding over a live ticket refused", !send(&mut svm, &payer, ix(add(m, 9), vec![meta(d, false, false), meta(t1.pubkey(), true, true), meta(admin.pubkey(), true, false)]), &[&t1, &admin]));
    check("mallory claiming alice's ticket refused", !send(&mut svm, &payer, ix(vec![2], vec![meta(d, false, true), meta(t1.pubkey(), false, true), meta(m, true, true)]), &[&mallory]));
    check("forged (non-program) ticket refused", !send(&mut svm, &payer, ix(vec![2], vec![meta(d, false, true), meta(fake.pubkey(), false, true), meta(m, true, true)]), &[&mallory]));
    let (d0, a0) = (bal(&svm, d), bal(&svm, a));
    check("alice claims", send(&mut svm, &payer, ix(vec![2], vec![meta(d, false, true), meta(t1.pubkey(), false, true), meta(a, true, true)]), &[&alice]));
    check("exactly 1.5 SOL moved", bal(&svm, d) == d0 - 1_500_000_000 && bal(&svm, a) == a0 + 1_500_000_000);
    check("ticket marked claimed", data(&svm, t1.pubkey())[72..] == 1u64.to_le_bytes());
    check("second claim refused", !send(&mut svm, &payer, ix(vec![2], vec![meta(d, false, true), meta(t1.pubkey(), false, true), meta(a, true, true)]), &[&alice]));
    check("ticket larger than the pool", send(&mut svm, &payer, ix(add(a, 50_000_000_000), vec![meta(d, false, false), meta(t2.pubkey(), true, true), meta(admin.pubkey(), true, false)]), &[&t2, &admin]));
    check("claim past the pool refused", !send(&mut svm, &payer, ix(vec![2], vec![meta(d, false, true), meta(t2.pubkey(), false, true), meta(a, true, true)]), &[&alice]));
    check("unknown instruction refused", !send(&mut svm, &payer, ix(vec![9], vec![meta(d, false, true), meta(t2.pubkey(), false, true), meta(a, true, true)]), &[&alice]));
    check("short add data refused", !send(&mut svm, &payer, ix(vec![1, 1, 2], vec![meta(d, false, false), meta(t2.pubkey(), true, true), meta(admin.pubkey(), true, false)]), &[&t2, &admin]));
    ok
}

fn main() {
    let args: Vec<String> = std::env::args().collect();
    let (which, so) = (args.get(1).expect("usage: <airdrop|ptoken> <program.so>"), args.get(2).expect("so path"));
    let pass = match which.as_str() {
        "airdrop" => airdrop(so),
        "ptoken" => ptoken(so),
        _ => panic!("unknown program {which}"),
    };
    std::process::exit(if pass { 0 } else { 1 });
}

fn ptoken(so: &str) -> bool {
    let mut svm = LiteSVM::new();
    let program = Address::new_unique();
    svm.add_program_from_file(program, so).unwrap();
    let payer = Keypair::new();
    svm.airdrop(&payer.pubkey(), 10_000_000_000).unwrap();
    let (auth, alice, bob, mint, mint2, aa, ba, ma, xa) = (Keypair::new(), Keypair::new(), Keypair::new(), Keypair::new(), Keypair::new(), Keypair::new(), Keypair::new(), Keypair::new(), Keypair::new());
    own(&mut svm, mint.pubkey(), program, 10_000_000, 48);
    own(&mut svm, mint2.pubkey(), program, 10_000_000, 48);
    for k in [&aa, &ba, &ma, &xa] { own(&mut svm, k.pubkey(), program, 10_000_000, 72); }
    let ix = |d: Vec<u8>, a: Vec<AccountMeta>| Instruction { program_id: program, accounts: a, data: d };
    let op = |o: u8, amt: u64| { let mut d = vec![o]; d.extend_from_slice(&amt.to_le_bytes()); d };
    let amount = |svm: &LiteSVM, a: Address| u64::from_le_bytes(data(svm, a)[64..72].try_into().unwrap());
    let supply = |svm: &LiteSVM, m: Address| u64::from_le_bytes(data(svm, m)[32..40].try_into().unwrap());
    let (m, a, b) = (mint.pubkey(), alice.pubkey(), bob.pubkey());
    let mut ok = true;
    let mut check = |name: &str, c: bool| { println!("{} ptoken: {}", if c { "ok  " } else { "FAIL" }, name); ok &= c; };
    check("init mint (6 decimals)", send(&mut svm, &payer, ix(vec![0, 6], vec![meta(m, true, true), meta(auth.pubkey(), true, false), meta(SYSTEM, false, false)]), &[&mint, &auth]));
    check("mint stores authority, supply 0, decimals 6", data(&svm, m)[..32] == auth.pubkey().to_bytes() && supply(&svm, m) == 0 && data(&svm, m)[40] == 6);
    check("re-init mint refused", !send(&mut svm, &payer, ix(vec![0, 9], vec![meta(m, true, true), meta(b, true, false), meta(SYSTEM, false, false)]), &[&mint, &bob]));
    check("init alice's account", send(&mut svm, &payer, ix(vec![1], vec![meta(aa.pubkey(), true, true), meta(m, false, false), meta(a, false, false)]), &[&aa]));
    check("init bob's account", send(&mut svm, &payer, ix(vec![1], vec![meta(ba.pubkey(), true, true), meta(m, false, false), meta(b, false, false)]), &[&ba]));
    check("account on an uninitialised mint refused", !send(&mut svm, &payer, ix(vec![1], vec![meta(xa.pubkey(), true, true), meta(mint2.pubkey(), false, false), meta(b, false, false)]), &[&xa]));
    check("mint by a non-authority refused", !send(&mut svm, &payer, ix(op(2, 1000), vec![meta(m, false, true), meta(aa.pubkey(), false, true), meta(b, true, false)]), &[&bob]));
    check("mint 1000 to alice", send(&mut svm, &payer, ix(op(2, 1000), vec![meta(m, false, true), meta(aa.pubkey(), false, true), meta(auth.pubkey(), true, false)]), &[&auth]));
    check("supply 1000, alice 1000", supply(&svm, m) == 1000 && amount(&svm, aa.pubkey()) == 1000);
    check("bob moving alice's tokens refused", !send(&mut svm, &payer, ix(op(3, 10), vec![meta(aa.pubkey(), false, true), meta(ba.pubkey(), false, true), meta(b, true, false)]), &[&bob]));
    check("alice sends bob 400", send(&mut svm, &payer, ix(op(3, 400), vec![meta(aa.pubkey(), false, true), meta(ba.pubkey(), false, true), meta(a, true, false)]), &[&alice]));
    check("600 / 400, supply unchanged", amount(&svm, aa.pubkey()) == 600 && amount(&svm, ba.pubkey()) == 400 && supply(&svm, m) == 1000);
    check("overdraft refused", !send(&mut svm, &payer, ix(op(3, 601), vec![meta(aa.pubkey(), false, true), meta(ba.pubkey(), false, true), meta(a, true, false)]), &[&alice]));
    check("bob burns 150", send(&mut svm, &payer, ix(op(4, 150), vec![meta(m, false, true), meta(ba.pubkey(), false, true), meta(b, true, false)]), &[&bob]));
    check("bob 250, supply 850", amount(&svm, ba.pubkey()) == 250 && supply(&svm, m) == 850);
    check("burn past balance refused", !send(&mut svm, &payer, ix(op(4, 251), vec![meta(m, false, true), meta(ba.pubkey(), false, true), meta(b, true, false)]), &[&bob]));
    check("supply overflow refused", !send(&mut svm, &payer, ix(op(2, u64::MAX), vec![meta(m, false, true), meta(aa.pubkey(), false, true), meta(auth.pubkey(), true, false)]), &[&auth]));
    check("unknown instruction refused", !send(&mut svm, &payer, ix(op(9, 1), vec![meta(m, false, true), meta(ba.pubkey(), false, true), meta(b, true, false)]), &[&bob]));
    ok
}
