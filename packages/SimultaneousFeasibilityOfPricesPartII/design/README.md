# Roadmap: simultaneous feasibility of prices, part II: seals, quotes, doubling schedules and the inventory theorem

**Summary.** The end goals this roadmap serves are three statements, each given the inputs its roadmap names: for an elliptic curve over ℚ, every zero of the completed L-function lies on the central line Re s = 1 (ZerosOfEllipticLFunctions) and the rank equals the order of vanishing of the L-function at s = 1 (RankAndOrderOfVanishing); for an abelian variety over a number field, the Tate–Shafarevich group is finite (TateShafarevichFiniteness). They are reached through the realization theorem of SimultaneousArithmeticRealizationPartV, whose hypothesis is the inventory theorem proved here, applied once, to the wallet bank of a ready expedition that SimultaneousFeasibilityOfPricesPartIV builds.

This second part of SimultaneousFeasibilityOfPrices fixes a palette P, with the working scales T = M^J, F = T^J, R = F^J and H = R^J of its scale, an extra E (a set of tables for each menu), and a wallet bank W for (P, E): a predicate "good" on wallets, every good wallet obeying the twelve wallet laws, with a good start wallet and the operations peel, produce and execute. A state of W is a good wallet with a dormant bill; its potential is the wallet's spending minus the claim of the bill, plus a small charge for ink and coupons. No statement involves a number field.

The headline theorems are these.

- *The inventory theorem.* For every palette P, every extra E for P and every wallet bank W for (P, E), the contract of (P, E) holds: every finite set of at most M tickets has one table p and one height function h with Blanket(p), Cap(h) and every ticket of the set holding for (p, h).
- *Seals.* For every book B, W has a seal: a mask and a base state of potential at most R^30 such that, within radius T^300 of the base, every state is ready for B (its visible tokens realised by plentiful ports of small error, its splits witnessed) and the value of every cold atom of B varies by at most 1/F, while no gap of size 0 from the base wallet leads to a state of potential below that of the base minus 1.
- *Seal against threat.* A seal of W for a book B and a threatening play of B cannot both exist.
- *Doubling schedules.* Every play of a book has a schedule: a route of cargo from a start cargo of at most T^25 tokens and of credit at most mass·burden + tank/G^5, through u slow and u fast units with G^8 ≤ u ≤ G^9 and at most l^2 fast steps, to a cargo covering the dues of all units.

SimultaneousFeasibilityOfPrices supplies the vocabulary (palettes, the contract, wallets, the wallet laws and wallet banks, books, plays and threats, and the price lemmas at a sound wallet), and its theorem that an unsolved book has a threatening play is the statement refuted here. The first fundamental theorem of asset pricing (DiscreteTimeFinance) has a step of the same shape and is compared after 5.17, not applied.

Below, Layer 1 sets up states, their potential and forward balls, the settling of a bounded score (stated for any graded family of relations) and peeling; Layer 2 builds towers of ready states, layer by layer of token depth, and from them seals; Layer 3 constructs quoted tables near a seal by averaging pre-quotes over random warm-ups (with the smoothing lemma in general form); Layer 4 gives every play a doubling schedule (with the catalyst lemma in general form); Layer 5 executes the schedule against a threat and proves the inventory theorem.

## Conventions

- **Numbering.** Section N of this roadmap is the section k.N of Layer k: §§1–4 are 1.1–1.4, §§5–7 are 2.5–2.7, §§8–10 are 3.8–3.10, §§11–12 are 4.11–4.12 and §§13–17 are 5.13–5.17; §17(e), for instance, is 5.17(e). Clause letters (a), (b), … are kept; a clause added for a general form takes the next free letter: 1.2(i), 1.3(b), 3.9(c) and 4.11(f). The comparison with the manuscript, which states no target, stands after Layer 5.
- **The base part.** SimultaneousFeasibilityOfPrices numbers its section N as k.N in the same way: §§1–7 are 1.1–1.7, §§8–10 are 2.8–2.10, §§11–13 are 3.11–3.13, §§14–17 are 4.14–4.17 and §§18–20 are 5.18–5.20, with their clause letters. Every object this roadmap does not define is that roadmap's: shapes, volumes and codes (1.1); tokens, forks, children, depth and Fits (1.2); the laws Invariant and LocalCore on tables (1.3); blocks, bundles, juxtaposition, products, copies, noop, fusion and stubs, and the prices full, diff, proj, rebate, minusK and minusI (1.4); the scale (1.5); rolls with their fair bit, coupons, pads, ask and palettes (1.6); good tokens, menus, extras, Clamp, Blanket, Prices, Cut, the trades reset, split and cash with their payoffs and Honest, Cap, joints, Adds, tickets and the contract (1.7); slot lists, bags and counting (2.8); reindexings, Same blocks, piles, taps, the blocks of bundles and rewiring (2.9); stamps, ports, the wallet catalog, supply, native and hero ports, tolls, bills of lots, masks, wallets, bills, needs and availability, Move, Mint, warm-ups and masked quotes (3.11); blueprints, loss, fines, Production, Execution, the twelve laws of soundness and wallet banks (3.12); cabinets, books, visible tokens, known forks, Quoted, Solved and the reduction to books (4.14); Small, probes and atoms (4.15); excess, plays, pools, bulk, debts, earnings and threats (4.17); and the price lemmas at a sound wallet (5.18–5.20).
- **Standing data.** P is a palette with scale J, l, G, M (natural numbers) and B, L (reals): `10^6 ≤ J ≤ l`, `l^32 ≤ L`, `L^32 ≤ G`, `G^64 ≤ M ≤ 2^J`, `1 ≤ B ≤ l`; `disc = 1/l`, `slack(v) = 1/M + v/G`, `T = M^J`, `F = T^J`, `R = F^J`, `H = R^J = M^(J^4)`, `dust = 1/H` and `fee(v) = dust + v/G^64` (SimultaneousFeasibilityOfPrices §1.5(a)). E is an extra for P and W a wallet bank for (P, E) (SimultaneousFeasibilityOfPrices §3.12(e)); "bank" alone means W. A table is a real function on the queries of the token catalog with the clock of P.
- **Sizes.** Every inequality among the scales used below follows from these: M ≥ 10^6; `M^a ≤ T` for a ≤ 10^6, `T^a ≤ F` and `F^a ≤ R` likewise, and `R^a ≤ H` for a ≤ 10^6; `G ≤ M` and `L ≤ G^(1/32)`. For instance `T^4/F ≤ 1/T^500` (as J ≥ 504), `R^100·T^300 ≤ H/2`, `2·T^20 < F`, `M^7 ≤ T` and `2l ≤ G`. Witness: J = l = 2^30, L = 2^960, G = 2^30720, M = G^64 = 2^1966080 and B = 1 form a scale, since 1966080 ≤ 2^30; there `G^8 = 2^245760`.
- **Wallets.** For a wallet w: shelf_w(k) counts the copies of a port k, and ink, spent, the table q and wire are its fields (SimultaneousFeasibilityOfPrices §3.11(b)); prices at w are those of q. cold_w(A) = cost_q(none, A) is the cold value of a cold block A (a block of the wallet catalog at the cold mode). #l is the number of slots of a lot l (a slot list of the wallet catalog) and bill(l) the sum of their tolls; wrate, werr, wr and we are the rates and errors of slots and their sums over a bundle (SimultaneousFeasibilityOfPrices §3.11(a)). one(s, α) is the bundle with the single port (α, s). For a mask μ and a block A on tokens, μA is A with its key slots carried to wallet ports by μ, and μ(t) is the port of a token t. For a state x, w_x is its wallet and `rebate_x(b) = rebate_q(B, b)` with q the table of w_x.
- **Juxtaposition.** A·B is the juxtaposition of blocks (or of bundles, or of lots) A and B, A^m = copies(A, m) is the juxtaposition of m copies, and Π_i A_i the juxtaposition of a finite family (SimultaneousFeasibilityOfPrices §1.4(a)–(b)). For bundles k on K and i on I, k·i is a bundle on K × I.
- **Words with other meanings.** A *state* (1.2) is a good wallet with a dormant bill, not a state of a stage of an expedition. A *tower* (2.5) is a ready forward ball, not the tower of scales of SimultaneousFeasibilityOfPrices §1.5. A *seal* (2.7) belongs to a wallet bank and a book. A *cargo route* (4.11) is an object; "Route." heads each proof route. The *ray* of a window (3.9) is a multiset of generators. "Bank" is never the bank of an arena of the ActivationOfProjectedProducts family nor the manuscript's bank of multiplier labels (OAI26TSF, Definition 8.3, p. 168). Pre-quotes (3.8) are not the quotes of an expedition.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0; IV is its folder lean/OAI/NumberTheory/EllipticRank/Inv, and every path of a Locator line is under IV. It is machine-written and unrefereed, consulted as text: a Locator line names the files and declarations of a section, in plain type, and every one of them has a closed proof term there, so the statement is proved in that development. "Status: T1" says that the route written in the section is complete from Mathlib, the cited sections and earlier sections, every inequality among the scales being written out. "Status: T2" says that the statement is exact and that the route names the library's steps in order with what each takes, the numerical side conditions being the library's. OAI26TSF, the manuscript, is cited by printed number and page.

## Layer 1: States of a wallet bank and their geometry

This layer measures how far one wallet is from another by gaps of preservation, attaches to a wallet a dormant bill and a potential, and proves the two tools the later layers run on: a bounded score settles inside a forward ball, and the bank's peel operation gives lower bounds for cold values at the centre of a ball.

### 1.1 Plenty ports, preservation and gaps

Let w, w′, w″ be wallets and s, t, d, e reals.

- *Definition.* A port k is *s-plenty in w* if k is not a hero port and, unless k is native, `s ≤ shelf_w(k)`. A lot is *s-rich in w* if every port among its slots is s-plenty in w (auxiliary slots impose nothing). A lot is *special* if every port among its slots is native or a hero port.
- *Definition.* w′ *preserves w from radius s to radius t* if t ≤ s; every port s-plenty in w is t-plenty in w′; `cold_w′(A) ≤ cold_w(A)` for every cold block A whose slots are s-rich in w and number at most t; and `wire_w′(x, i) ≤ wire_w(x, i)` for all bundles x of the wallet catalog on K × I and i on I whose joint slots (those of x followed by those of i) are s-rich in w and number at most t.
- *Definition.* A *gap of size d from w to w′* is a real d ≥ 0 such that w′ preserves w from s to t for all reals s, t with t + d ≤ s.

Statements.

- **(a)** An s-rich lot with at most s slots is available in w.
- **(b)** There is a gap of size 0 from w to w. A gap of size d from w to w′ and a gap of size e from w′ to w″ give a gap of size d + e from w to w″. A gap of size d is a gap of every size e ≥ d.
- **(c)** If a lot l is available in w and Move(w, l, w′) holds, there is a gap of size #l from w to w′, and a gap of size 0 if l is special.
- **(d)** If moreover l is s-rich in w and t + #l ≤ s, then w′ preserves w from t to t.

Route. (a) A non-native port k used by l is s-plenty, so `needs(l, k) ≤ #l ≤ s ≤ shelf_w(k)`; native ports are always available (SimultaneousFeasibilityOfPrices §3.11(d)). (b) w preserves itself from s to t when t ≤ s, since plenty passes to smaller radii. Preservation composes: if w′ preserves w from s to t and w″ preserves w′ from t to u, then w″ preserves w from s to u, because a lot s-rich in w is t-rich in w′ and a block with at most u slots has at most t. For t + d + e ≤ s, preserve from s to t + e by the first gap and from t + e to t by the second. If d ≤ e, then t + e ≤ s implies t + d ≤ s. (c) The move law gives `shelf_w(k) ≤ shelf_w′(k) + needs(l, k)` for every port and lowers cold values and wires of blocks that are available together with l (SimultaneousFeasibilityOfPrices §3.11(c)). Hence w′ preserves w from s to t as soon as t ≤ s and `t + needs(l, k) ≤ shelf_w(k)` for every s-plenty non-native port k: such a k keeps `shelf_w′(k) ≥ t`, and for an s-rich block A with at most t slots, l followed by A is available, since a non-native port it uses needs at most `needs(l, k) + t ≤ shelf_w(k)` copies (SimultaneousFeasibilityOfPrices §§2.8(a) and 3.11(d)); wires likewise. If t + #l ≤ s, this criterion holds because `needs(l, k) ≤ #l`. If l is special, it uses no non-native port that is not a hero port, so `needs(l, k) = 0` for every s-plenty non-native k, and t ≤ s suffices. (d) The criterion with s replaced by t: for a t-plenty non-native port k, either l does not use k and `shelf_w(k) ≥ t`, or k occurs in l, is then s-plenty, and `shelf_w(k) ≥ s ≥ t + #l ≥ t + needs(l, k)`.

Status: definitions; (a)–(d) T1. Locator: OAI26lib, Lock/Plenty.lean (Plenty, Rich, Special, Rich.has) and Lock/Geometry.lean (Preserves, Preserves.trans, Move.preserves, Move.preserves_rich, Gap, gap_refl, Gap.trans, Gap.mono, Move.gap, Move.gap_special).

*Needs:* SimultaneousFeasibilityOfPrices §§2.8 and 3.11.

**Checks.**

- *A move costs its size, and no less.* Let k be a port that is neither native nor a hero port with `shelf_w(k) = 5`, let l be the lot of two copies of k (available, as `needs(l, k) = 2 ≤ 5`), and let w′ agree with w except `shelf_w′(k) = 3`, the least shelf the move law allows; Move(w, l, w′) holds. Then k is 5-plenty in w and only 3-plenty in w′. For d < 2 the radii s = 5 and t = 5 − d satisfy t + d ≤ s, while k is not t-plenty in w′: no gap of size less than #l = 2 leads from w to w′, so the size in (c) is attained. If k is a hero port instead, l is special, k is plenty at no radius, and (c) gives a gap of size 0; a rule giving every move a gap of size 0 is refuted by the first case.

### 1.2 Claims, states and the potential

- *Definition.* For a bill b with target t (SimultaneousFeasibilityOfPrices §3.11(b)) and a wallet w, the *claim* of b at w is `claim_w(b) = (L·(wr t − we t) − 2L·ask_w(b) − S(b) − fee(b))/(1 + disc)`, where ask_w(b) is the ask (SimultaneousFeasibilityOfPrices §1.6(b)) of the product of b's coupons at t, through the supply renaming, under the table of w; S(b) is the sum of the coupons' S; and fee(b) is the sum over the coupons of fee(vol of the source). The *bid* of one accepted coupon d on a bundle x on its source is the same expression for d alone: `(L·(wr x − we x) − 2L·ask_w(d, x) − S_d − fee(vol src_d))/(1 + disc)`.
- *Definition.* A bill is *owned* if every port of its target is a hero port.
- *Definition.* A *state* x of W is a good wallet w_x with `ink(w_x) ≤ H` together with an owned bill b_x, the *dormant bill*, of at most H coupons whose target is available in w_x. Its *potential* is `pot(x) = spent(w_x) − claim_(w_x)(b_x) + (ink(w_x) + #coupons(b_x))/T^300`.
- *Definition.* For a real d, y lies in the *forward ball* of radius d of x, written x ≤_d y, if there is a gap of size d from w_x to w_y and `pot(y) ≤ pot(x) + d`. x is *safe* if `pot(x) ≤ R^100`.
- *Definition.* A *walk* from x on a lot l to y: Move(w_x, l, w_y) holds, l followed by the slots of the dormant target is available in w_x, and b_y = b_x.
- *Definition.* *Filing* a finite family of bills gives the bill whose coupons are theirs, concatenated, and whose target is the product of their targets. For accepted coupons d_i and bundles x_i on their sources, i in a finite type, the *batch* is the bill with these coupons and the product of the x_i as target; the *void bill* is the batch over the empty type.

Statements.

- **(a)** If `ask_w′(b) ≤ ask_w(b)`, then `claim_w(b) ≤ claim_w′(b)`.
- **(b)** `claim_(w_x)(b_x) ≤ spent(w_x)` for every state x; hence `ink(w_x) + #coupons(b_x) ≤ pot(x)·T^300` and pot(x) ≥ 0.
- **(c)** If x is safe, then `ink(w_x) ≤ H/2` and `#coupons(b_x) ≤ H/2`, and every good wallet w′ with Move(w_x, l, w′), for a lot l of at most H/2 slots such that l followed by the dormant target is available in w_x, is w_y for a walk from x on l to some state y.
- **(d)** Along a walk from x on l to y the claim of the dormant bill does not decrease, `pot(y) ≤ pot(x) + bill(l) + #l/T^300`, and x ≤_d y whenever `#l·M^5 ≤ d`.
- **(e)** For every state x there is a state y with x ≤_0 y and `pot(y) ≤ pot(z) + 1` for every state z such that a gap of size 0 leads from w_y to w_z.
- **(f)** Let w be a sound wallet. If the target of a batch is available in w, its claim at w is at least the sum of the bids of its coupons on their bundles. If the target of a filed family is available in w, the claim of the filed bill is at least the sum of their claims. The void bill is owned, its target is available in every wallet, and its claim at w is ≥ 0.
- **(g)** W has a state of potential at most 0.
- **(h)** Let x be safe and c an owned bill of at most H/2 coupons such that c's target followed by the dormant target is available in w_x. Then some state y with w_y = w_x, whose dormant bill is c filed with b_x, has `pot(y) ≤ pot(x) − claim_(w_x)(c) + #coupons(c)/T^300`.
- **(i)** x ≤_0 x; x ≤_d y implies d ≥ 0; x ≤_d y and y ≤_e z give x ≤_(d+e) z; and x ≤_d y with d ≤ e gives x ≤_e y.

Route. (a) L > 0 and 1 + disc > 0. (b) The cash law of the sound wallet w_x (SimultaneousFeasibilityOfPrices §3.12(d)) applies to b_x, which has at most H coupons, ink at most H, and an available target without native port (a hero port is not native, SimultaneousFeasibilityOfPrices §3.11(d)): `N = L·full(t) − 2L·ask − S − fee ≤ spent`. As `full(t) ≥ wr t − we t` (SimultaneousFeasibilityOfPrices §5.18(d)), the numerator of the claim is at most N, and `N/(1 + disc) ≤ spent` both when N ≥ 0 and when N < 0, as spent ≥ 0. Then `pot(x)·T^300 ≥ ink + #coupons ≥ 0`, as ink ≥ 0 at a sound wallet. (c) By (b), `ink + #coupons ≤ R^100·T^300 ≤ H/2`. After the move the ink is at most `H/2 + #l ≤ H`, the dormant bill is unchanged, and its target stays available, having been available together with l (SimultaneousFeasibilityOfPrices §3.11(d)). (d) The ask is an average over the roll of cold values of blocks on the target and the supplied noise (SimultaneousFeasibilityOfPrices §1.6(b)); these blocks are available together with l, so the move law does not raise them, and (a) applies. Spent rises by at most bill(l) and ink by at most #l, and the coupons are unchanged. As `bill(l) ≤ #l·M^4` (SimultaneousFeasibilityOfPrices §5.18(f)) and `#l·M^4 + #l/T^300 ≤ #l·M^5 ≤ d`, and §1.1(c) with §1.1(b) gives a gap of size d, x ≤_d y. (e) The potentials of the states y with x ≤_0 y form a nonempty set (it contains pot(x), by (i)) bounded below by 0 (b); choose y with pot(y) below its infimum plus 1 (Mathlib `exists_lt_of_csInf_lt`). If `pot(z) + 1 < pot(y)` for a state z with a gap of size 0 from w_y to w_z, then gaps compose (§1.1(b)) and `pot(z) < pot(y) ≤ pot(x)`, so x ≤_0 z and pot(z) lies below the infimum, against Mathlib `csInf_le`. (f) Asks are subadditive over products of coupons (SimultaneousFeasibilityOfPrices §5.19(d)); wr, we, S and the fees add over products (SimultaneousFeasibilityOfPrices §5.18(f)); the block of a filed bill is a reindexing of the product block, which keeps its cost (SimultaneousFeasibilityOfPrices §5.18(a)). The void bill has no port at all; its claim is at least the empty sum of bids. (g) The start wallet of W is good with ink = spent = 0 (SimultaneousFeasibilityOfPrices §3.12(e)); with the void bill it is a state of potential `−claim ≤ 0` by (f). (h) The filed bill of c and b_x is owned, has at most `H/2 + H/2` coupons by (c), and has an available target; by (f) its claim is at least `claim(c) + claim(b_x)`. (i) From §1.1(b), adding the bounds on the potential.

Status: definitions; (a)–(i) T1. Locator: OAI26lib, Lock/State.lean (Bill.claim, Bill.claim_mono, Bill.Owned, State, State.pot, State.Below, below_refl, Below.nn, Below.trans, Below.mono, covered, pot_low, Safe, Safe.walk, Walk, Walk.claim, Walk.pot_bill, Walk.below, mini), Lock/ClaimBatch.lean (Wallet.bid, Bill.batch, bid_batch, Bill.void, void_claim, Bank.begin) and Execute/File.lean (Bill.file, file_claim, Bill.fuse, State.Safe.file).

*Needs:* §1.1; SimultaneousFeasibilityOfPrices §§1.4, 1.5, 1.6, 3.11, 3.12, 5.18 and 5.19; Mathlib `exists_lt_of_csInf_lt`, `csInf_le`.

**Checks.**

- *The start state.* At the state of (g), (b) gives pot ≥ 0, so its potential is exactly 0; since ink = spent = 0 there and the void bill has no coupon, (b) and (f) pin the void bill's claim at the start wallet to exactly 0.

### 1.3 Settling a bounded score

- **(a)** Let x be a state, d ≥ 0 and f a real function on states with `|f(y)| ≤ T^20` whenever x ≤_d y. Then some y with x ≤_(d/4) y has `f(y) ≤ f(z) + 1/F` for every z with y ≤_(d/F^3) z.
- **(b)** *General form.* Let S be a set and, for each real r, ≼_r a relation on S such that a ≼_0 a for every a; a ≼_r b and b ≼_s c give a ≼_(r+s) c; and a ≼_r b with r ≤ s gives a ≼_s b. Let x ∈ S, D ≥ 0, δ ≥ 0 and ε, C reals, N a natural number with `N·δ ≤ D` and `N·ε > 2C`, and f : S → ℝ with `|f(y)| ≤ C` whenever x ≼_D y. Then some y with x ≼_D y has `f(y) ≤ f(z) + ε` for every z with y ≼_δ z.

(a) is the case of (b) where ≼_r is the forward ball of radius r, which has the three properties by §1.2(i), with D = d/4, δ = d/F^3, N = F^2, ε = 1/F and C = T^20: the bound on the ball of radius d holds on the smaller ball of radius d/4, `N·δ = d/F ≤ d/4` as F ≥ 4, and `N·ε = F > 2T^20`.

Route of (b). Suppose that every y with x ≼_D y has some z with y ≼_δ z and `f(z) < f(y) − ε`. Put y_0 = x. While n < N and x ≼_(nδ) y_n, also x ≼_D y_n (as nδ ≤ Nδ ≤ D), so there is y_(n+1) with y_n ≼_δ y_(n+1) and `f(y_(n+1)) < f(y_n) − ε`, and then x ≼_((n+1)δ) y_(n+1). After N steps `f(y_N) ≤ f(x) − N·ε`, while x ≼_D x and x ≼_D y_N give `|f(x)|, |f(y_N)| ≤ C`; so `N·ε ≤ 2C`, a contradiction. This is the elementary fact that a function bounded by C cannot fall by more than ε at N successive steps once N·ε > 2C. §1.2(e) is the same principle at radius 0, with an infimum in place of the descent.

Status: (a), (b) T1. Locator: OAI26lib, Lock/Score.lean (State.settle), which proves (a) by the route of (b).

*Needs:* §1.2; SimultaneousFeasibilityOfPrices §1.5.

**Checks.**

- *A function that never settles.* On S = ℕ with m ≼_r n iff `m ≤ n ≤ m + r`, the function f(n) = −n and the point x = 0, every y has z = y + 1 with y ≼_1 z and f(z) = f(y) − 1, so with δ = 1 the conclusion of (b) fails for every ε < 1. The hypotheses fail as they must: `N·δ ≤ D` forces N ≤ D; if D < 1 then N = 0 and `0 > 2C` contradicts `|f(0)| ≤ C`; if D ≥ 1, the bound at y = ⌊D⌋ forces `C ≥ ⌊D⌋ ≥ D/2`, so `N·ε > 2C` would force N ≥ 1 and `ε > 2C/N ≥ D/N ≥ 1`.

Tau Ceti's Ekeland principle `LowerSemicontinuous.exists_add_mul_dist_le_and_lt_add_mul_dist` is the metric form of a near-minimiser principle, for a lower semicontinuous function bounded below on a complete metric space. (b) asks for no topology, is approximate, and runs on asymmetric relations; it is compared, not applied.

### 1.4 Peeling inside a ball

Let x be a safe state and d, r reals with `d·M^5 ≤ r ≤ H`.

- **(a)** For cold blocks A, B whose juxtaposition A·B is d-rich in w_x with at most d slots, some y with x ≤_r y has `cold_(w_x)(A) + cold_(w_y)(B) ≤ cold_(w_x)(A·B)`.
- **(b)** For cold blocks A_i, i in a finite type, whose product Π A_i is d-rich in w_x with at most d slots, and reals f_i with `f_i ≤ cold_(w_y)(A_i)` whenever x ≤_r y: `Σ_i f_i ≤ cold_(w_x)(Π A_i)`.
- **(c)** Let A be a cold block whose slots are d-rich in w_x and n ≥ 2 with `n·#A ≤ d`. If `cold_(w_x)(A) ≤ cold_(w_y)(A) + 1/F` whenever x ≤_r y, then `loss_(w_x)(A, n) ≤ 2/F`, where `loss_w(A, n) = max(0, cold_w(A^(n−2)) + 2·cold_w(A) − cold_w(A^n))` (SimultaneousFeasibilityOfPrices §3.12(a)).

Route. (a) A·B is available (§1.1(a)), so the peel operation of W at the good wallet w_x (SimultaneousFeasibilityOfPrices §3.12(e)) gives a good w′ with Move(w_x, slots of A, w′) and `cold_(w_x)(A) + cold_(w′)(B) ≤ cold_(w_x)(A·B)`. The slots of A followed by the dormant target are available: each is, and no non-native port is needed by both, since the target's ports are hero ports and d-plenty ports are not (SimultaneousFeasibilityOfPrices §3.11(d)). As `#A ≤ d ≤ H/M^5 ≤ H/2`, §1.2(c) lifts the move to a walk to y with w_y = w′, and §1.2(d) gives x ≤_r y, as `#A·M^5 ≤ d·M^5 ≤ r`. (b) For each i and each juxtaposition X of the other blocks whose bag with that of A_i lies in the bag of Π A_i, (a) with X and A_i gives `cold_(w_x)(X) + f_i ≤ cold_(w_x)(X·A_i)`. The comparison principle of SimultaneousFeasibilityOfPrices §5.18(b), in its lower form, sums these increments from the empty block, whose cold value is 0, using that Same blocks have equal cold values (SimultaneousFeasibilityOfPrices §5.18(a)). (c) For m + 1 ≤ n, A^m·A is d-rich with `(m + 1)·#A ≤ d` slots and is Same as A^(m+1); (a) and the hypothesis give `cold(A^m) + cold(A) ≤ cold(A^(m+1)) + 1/F` at w_x. Add the cases m = n − 2 and m = n − 1.

Status: (a)–(c) T1. Locator: OAI26lib, Lock/Peel.lean (State.Safe.peel, State.Safe.peel_pi, State.Safe.loss).

*Needs:* §§1.1 and 1.2; SimultaneousFeasibilityOfPrices §§1.4, 1.5, 3.11, 3.12 and 5.18.

**Checks.**

- *Two copies.* For n = 2, A^0 is the empty block, of cold value 0 (SimultaneousFeasibilityOfPrices §5.18(a)), so `loss(A, 2) = max(0, 2·cold(A) − cold(A·A))`, and cold subadditivity (SimultaneousFeasibilityOfPrices §5.18(b)) makes the inner term nonnegative: the loss is exactly the failure of additivity on two copies, and (c) bounds it by 2/F when the value of A is calm.

### Examples

A move of two copies of a plentiful port, which costs a gap of exactly 2; the start state, of potential 0, whose void bill has claim exactly 0; a strictly decreasing function on ℕ, which never settles and violates the hypotheses of 1.3(b); the loss on two copies.

### Dependencies

1.1 uses SimultaneousFeasibilityOfPrices §§2.8 and 3.11. 1.2 uses §1.1 and SimultaneousFeasibilityOfPrices §§1.4, 1.5, 1.6, 3.11, 3.12, 5.18 and 5.19. 1.3 uses §1.2 and SimultaneousFeasibilityOfPrices §1.5; its clause (b) uses nothing beyond the definitions it states. 1.4 uses §§1.1 and 1.2 and SimultaneousFeasibilityOfPrices §§1.4, 1.5, 3.11, 3.12 and 5.18.

## Layer 2: Readiness, towers and the seal

This layer realises the tokens of a cabinet by ports of the wallet, one layer of token depth at a time: the production operation of the bank mints a stamp for each child of a known fork, the settling of 1.3 keeps the cold values of the probes steady while it does so, and the result, stabilised once more and pushed to near-minimal potential, is a seal. Throughout, C is a cabinet and μ a mask (SimultaneousFeasibilityOfPrices §§3.11(a) and 4.14(a)); visible tokens, known forks, small slot lists and probes are those of C (SimultaneousFeasibilityOfPrices §§4.14(a) and 4.15(a)).

### 2.5 Witnesses, readiness, calm probes and towers

- *Definition.* `precision(n) = M^(4n)/F` for n ∈ ℕ.
- *Definition.* Let w be a wallet, x a bundle of the wallet catalog on K × I, s a stamp and side ∈ {kernel, image}. s is a *witness* for x on that side at w if `|rate(s) − ρ| ≤ 1/T^400`, where ρ = proj_w(x) for the image and ρ = wr(x) − proj_w(x) for the kernel, and moreover, for the kernel, `minusK_w(x, one(s, K)) ≤ wr(x) + vol(K × I)/G^60 + 1/T^400`, and, for the image, both `minusI_w(one(s, I), x)` and `wire_w(x, one(s, I))` are at most `rate(s) + vol(K × I)/G^60 + 1/T^400`.
- *Definition.* For a state x and a real d, x is *d-ready* for (C, μ) if `T^300 ≤ d`; for every visible token t the port μ(t) is d-plenty in w_x and the error of μ's stamp at t is at most precision(depth t); and for every fork f known to C and each side, μ's stamp at the child of f on that side is a witness for μ(input f) on that side at w_x.
- *Definition.* For a cold block A on tokens, `value_x(A) = cold_(w_x)(μA)`. A is *calm* at (μ, x, d) if `value_y(A) ≤ value_z(A) + 1/F` whenever x ≤_d y and x ≤_d z.
- *Definition.* (C, μ, x, d) is a *tower* if d ≥ 0 and every y with x ≤_d y is d-ready for (C, μ).

Statements. Let x be d-ready for (C, μ).

- **(a)** For every visible token t: μ(t) is available in w_x; the error of μ's stamp at t is at most 1/T^500; the rate of the table of w_x at μ(t) is within 1/T^500 of the stamp's rate; `−1/T^500 ≤ rate(μ t) ≤ vol(t) + 1/T^500` for the stamp's rate; and `diff_(w_x)(μ t, μ t) ≤ rate(μ t) + vol(t)/G^60 + 1/T^400` for two single-port bundles of μ(t). For a C-small slot list l, the masked slots are d-rich and available in w_x, and the sum of wrate + werr over them is at most `#l·M^5`.
- **(b)** `|value_x(A)| ≤ M^12` for every probe A of C, and `value_y(A) ≤ value_x(A)` for every cold block A on tokens with C-small slots and every y with x ≤_e y, `e ≤ d/2`.
- **(c)** If (C, μ, x, d) is a tower and S is a set of at most T^10 probes of C, some y with x ≤_(d/4) y makes every A ∈ S calm at (μ, y, d/F^3).
- **(d)** For any state x: if A is calm at (μ, x, d) and x ≤_e y with `e + r ≤ d`, then A is calm at (μ, y, r).
- **(e)** A d-ready state is e-ready for (C, μ) for every e with `T^300 ≤ e ≤ d`.

Route. (a) The laws rate, cap and diag of soundness and the rate range of SimultaneousFeasibilityOfPrices §§3.12(d) and 5.18(d). Good tokens have depth at most J, so `precision(depth t) ≤ precision(J) = T^4/F ≤ 1/T^500`. μ(t) is available by §1.1(a), as d ≥ 1. For diag, three copies of μ(t) are available (3 ≤ d), vol(t) ≤ M, and `G·(err + fee(vol t)) ≤ G/T^500 + G/H + vol(t)/G^63 ≤ vol(t)/G^60 + 1/T^400`. A visible token has vol ≤ M and the palette's rates are at most M^4, so a masked slot has `wrate + werr ≤ M + 2/T^500` (a key) or `≤ M^4 + dust` (an auxiliary slot), in both cases at most M^5; a small list has at most `M^5 ≤ d` slots. (b) The bound law of SimultaneousFeasibilityOfPrices §5.18(e) for a block clamped by M gives `|value| ≤ M·(M^5·M^5) ≤ M^12`. A gap of size e ≤ d/2 preserves from d to d/2 (§1.1), and a small block has at most `M^5 ≤ d/2` slots, d-rich by (a), so its cold value does not increase. (c) Apply §1.3(a) to `f = Σ_(A∈S) value`: every state of the ball of radius d is d-ready, so `|f| ≤ T^10·M^12 ≤ T^20` there. It gives y with x ≤_(d/4) y, which is d-ready; as `d/F^3 ≤ d/2`, by (b) each value only decreases from y to any y′ with y ≤_(d/F^3) y′. The decreases `value_y(A) − value_y′(A)` are therefore nonnegative with sum `f(y) − f(y′) ≤ 1/F`, so each is at most 1/F, and for y′, y″ in the ball `value_y′(A) ≤ value_y(A) ≤ value_y″(A) + 1/F`. (d) Forward balls compose (§1.2(i)): x ≤_(e+r) y′ and x ≤_(e+r) y″ for y′, y″ in the ball of radius r around y, and `e + r ≤ d`. (e) Plenty passes to smaller radii; the other clauses of readiness do not involve d.

Status: definitions; (a)–(e) T1. Locator: OAI26lib, Lock/Ready.lean (precision, prec_high, Witness, Ready, Ready.mono, Ready.rich, Ready.has, Ready.err, Ready.rate, Ready.rate_low, Ready.rate_high, Ready.total_le, Ready.diag) and Lock/Score.lean (State.value, Ready.bound, Ready.decreases, Tower, Calm, Calm.sub, Tower.stabilize).

*Needs:* §§1.1, 1.2 and 1.3; SimultaneousFeasibilityOfPrices §§1.4, 1.5, 3.11, 3.12, 4.14, 4.15 and 5.18; Mathlib `Finset.abs_sum_le_sum_abs`, `Finset.sum_le_card_nsmul`.

**Checks.**

- *Precision across depths.* precision(0) = 1/F and `precision(n + 1) = M^4·precision(n)`; at the largest depth of a good token, `precision(J) = T^4/F ≤ 1/T^500`. Without the factor 1/F the precision at depth J would be T^4, and no witness bound of size 1/T^400 could follow from it.

### 2.6 Minting one layer

- *Definition.* A *task* is a fork with a side. A fork f is *fed* by C if f is good and its input fits C.
- *Definition.* The *print block* of (f, side) is the block on tokens that reads the image component of f's input exactly: proj(input f, −1, 0), with all starts −1 and depth 0, for the image side, and proj(input f, 0, 1), with starts 0 and depth 1, for the kernel side. Carried by μ it is the blueprint of μ(input f) on that side (SimultaneousFeasibilityOfPrices §3.12(a)), and the value of the kernel print block at x is `proj_(w_x)(μ(input f))`.
- *Definition.* A stamp s is *certified* (μ, f, side, x, d) if the port (shape of that child of f, s) is d-plenty in w_x, `err(s) ≤ precision(depth f)`, and s is a witness for μ(input f) on that side at w_x.

Statements.

- **(a)** Let x be safe and d-ready for (C, μ), f fed by C, u ∈ ℕ with `T ≤ u`, `u·T ≤ d` and `u·T ≤ H`, and let the print block of (f, side) be calm at (μ, x, u·T). Then there are a state y with x ≤_(uT) y such that w_y preserves w_x from 2u to 2u, and a stamp s, such that s is certified (μ, f, side, z, u) for every state z for which w_z preserves w_y from 2u to u and the value of the kernel print block of f at z is within 1/F of its value at x.
- **(b)** Let (C, μ, x, d) be a tower, S a set of at most T^4 tasks fed by C that contains the kernel task of each of its forks, `pot(x) + d ≤ R^100`, and u ∈ ℕ with `u ≥ T^300` and `u·F^5 ≤ d`. Then some z with x ≤_(d/2) z has, for every task (f, side) ∈ S, a stamp certified (μ, f, side, v, u) for every v with z ≤_u v.

Route. (a) Let A be the masked print block, the blueprint of μ(input f): it is d-rich in w_x by §2.5(a), with at most M slots, as a good fork has at most M arguments (SimultaneousFeasibilityOfPrices §2.8(d)). §1.4(c) with radius `d′ = u·M^2`, n = 2u and r = u·T applies: `2u·M ≤ u·M^2 ≤ d`, `u·M^2·M^5 ≤ u·T ≤ H`, and the calmness gives its hypothesis, as x ≤_(uT) x. So `loss_(w_x)(A, 2u) ≤ 2/F`. The arguments of f are visible and of smaller depth, so `we(μ(input f)) ≤ M·π` with `π = precision(depth f − 1) ≥ 1/F ≥ dust`, and the fines of SimultaneousFeasibilityOfPrices §3.12(a) are `G·(loss + we + dust) ≤ G·(M + 3)·π ≤ M^4·π = precision(depth f)`. The produce operation of W at n = 2u (SimultaneousFeasibilityOfPrices §3.12(e)) applies, since vol(K × I) ≤ M, rich ports are not hero ports, and 2u + 2 copies of A have at most `(2u + 2)·M ≤ u·M^2 ≤ d` slots and so are available (§1.1(a)); it gives a good w′ and a stamp s with Production. Its move is on 2u copies of A, at most `u·M^2 ≤ H/2` slots, available together with the dormant target as in §1.4(a); §1.2(c) gives y with w_y = w′, §1.2(d) gives x ≤_(uT) y (as `u·M^2·M^5 ≤ u·T`), and §1.1(d) gives the preservation from 2u to 2u (the lot is d-rich and `2u + u·M^2 ≤ u·T ≤ d`). Let z be as stated. The port (shape of the child, s) is minted, not hero, with shelf at least 2u in w_y: it is 2u-plenty there and u-plenty in w_z; and `err(s) ≤ fines ≤ precision(depth f)`. Production gives `rate(s) = proj` (image) or `wr − proj` (kernel) of μ(input f) at w_x, and that proj is the value of the kernel print block at x; this is within 1/F ≤ 1/T^400 of its value at z, which gives the rate clause of the witness at w_z. The blocks of minusK and minusI and the slots of the wire consist of μ(input f) and the new port, 2u-rich in w_y (plenty is preserved, and 2u ≤ d) with at most `M + 1 ≤ T ≤ u` slots: their values at w_z are at most those at w_y, which Production bounds by wr or rate(s) plus `fines + G·fee(vol) ≤ precision(depth f) + G/H + vol/G^63 ≤ vol/G^60 + 1/T^400`, as precision(depth f) ≤ 1/T^500 (§2.5(a)). (b) The print blocks of S are probes of C (at most M visible slots, starts and depths among −1, 0, 1), at most `T^4 ≤ T^10` of them, so §2.5(c) gives y with x ≤_(d/4) y at which all are calm with radius `r = d/F^3`. From `u·F^5 ≤ d`: `T^4·u·T ≤ r/2` and `r ≤ d/8`. Mint the tasks one by one from z_0 = y, keeping after n tasks: y ≤_(n·uT) z_n, and each task already minted has a stamp certified at every v with y ≤_r v such that w_v preserves w_(z_n) from 2u to u. Then x ≤_d z_n (as `d/4 + r/2 ≤ d`), so z_n is d-ready (the tower) and safe (`pot(z_n) ≤ pot(x) + d ≤ R^100`), and (a) applies at z_n: `T ≤ u`; `u·T ≤ r/2 ≤ d ≤ R^100 ≤ H`, as pot(x) ≥ 0; and the print block is calm at (μ, z_n, uT) by §2.5(d), since `r/2 + u·T ≤ r`. It gives z_(n+1) with z_n ≤_(uT) z_(n+1) and a stamp. For v with y ≤_r v such that w_v preserves w_(z_(n+1)) from 2u to u, the kernel print values at z_n and at v are within 1/F, both states lying in the ball of radius r around y and S containing the kernel task; so the new stamp is certified at v. Earlier stamps stay certified, since w_(z_(n+1)) preserves w_(z_n) from 2u to 2u and preservations compose (§1.1(b)). Take z = z_N with N = #S: x ≤_(d/4 + r/2) z, within d/2; and for z ≤_u v, y ≤_(r/2 + u) v, within r, while a gap of size u preserves from 2u to u.

Status: definitions; (a), (b) T1. Locator: OAI26lib, Lock/Mint.lean (Task, Feed, printBlock, Certified, Ready.batch_fines, Wallet.Production.certify, Ready.mint) and Lock/Round.lean (Tower.round).

*Needs:* §§1.1, 1.2, 1.4 and 2.5; SimultaneousFeasibilityOfPrices §§1.2, 1.4, 1.5, 2.8, 3.11, 3.12, 4.14 and 4.15.

### 2.7 The tower of a cabinet and the seal

- *Definition.* trim(C, n) is the cabinet of the tokens of C of depth at most n. The *tasks* of C are the two sides of every fork known to C; there are at most T^3 of them, as the children of distinct known forks are distinct tokens of C.
- *Definition.* The *basic mask* puts on each seed the stamp of its key (SimultaneousFeasibilityOfPrices §3.11(a)) and on every other token the stamp with identifier 0, no source, not hero, rate 0 and error 0. For masks μ, ν and n ∈ ℕ, splice(μ, ν, n) is μ on tokens of depth at most n and ν on the others.
- *Definition.* A *seal* of W for a book B is a mask μ with a *base state* x_0 such that (B, μ, x_0, T^300) is a tower (for the cabinet of B), `pot(x_0) ≤ R^30`, every cold atom of B (SimultaneousFeasibilityOfPrices §4.15(b)) is calm at (μ, x_0, T^300), and `pot(x_0) ≤ pot(x) + 1` for every state x with a gap of size 0 from w_(x_0) to w_x. A state x is *near* the seal if x_0 ≤_(T^200) x.

Statements.

- **(a)** If C has no token of positive depth, (C, basic mask, x, d) is a tower for every state x and every d ≥ T^300.
- **(b)** Let (trim(C, n), μ, x, d) be a tower, every token of C of depth at most n + 1, `pot(x) + d ≤ R^100`, and u ∈ ℕ with `u ≥ T^300` and `u·F^5 ≤ d`. Then some z with x ≤_(d/2) z and some mask ν make (C, ν, z, u) a tower.
- **(c)** For every cabinet C, some state x of potential at most R^20 and some mask μ make (C, μ, x, F^5) a tower.
- **(d)** For every cabinet C and every set S of at most T^10 probes of C, some mask μ and state x satisfy: (C, μ, x, T^300) is a tower, `pot(x) ≤ R^30`, every A ∈ S is calm at (μ, x, T^300), and `pot(x) ≤ pot(z) + 1` for every state z with a gap of size 0 from w_x to w_z.
- **(e)** Every wallet bank has a seal for every book.
- **(f)** Let (μ, x_0) be a seal of W for B and x a state near it. Then x is safe and T^300-ready for (B, μ); `value_x(A) ≤ value_y(A) + 1/F` for every cold atom A of B and every state y near the seal; for cold blocks A_i, i in a finite type, whose product is T^300-rich in w_x with at most T^170 slots, and reals f_i with `f_i ≤ cold_(w_y)(A_i)` whenever x_0 ≤_(T^300) y, `Σ_i f_i ≤ cold_(w_x)(Π A_i)`; and for at most T^150 cold atoms A_i of B, `|value_x(Π A_i) − Σ_i value_x(A_i)| ≤ 1/T^400`.

Route. (a) A fork has depth at least 1, so no fork is known to C and every visible token is a seed. The basic mask carries seed k to the supplier port of k, which is native, hence d-plenty for every d, with error dust ≤ 1/F = precision(0). (b) §2.6(b) with S the tasks of C: at most `T^3 ≤ T^4` of them, both sides of each known fork, fed by trim(C, n), since the arguments of a fork whose children have depth at most n + 1 have depth at most n. It gives z and stamps; let ν = splice(μ, the chosen stamps, n). For z ≤_u v: x ≤_(d/2 + u) v, within d, so v is d-ready for (trim(C, n), μ) and hence u-ready by §2.5(e) (`T^300 ≤ u ≤ d`). For (C, ν) at v: seed ports are native with error dust ≤ precision(0); a child of depth at most n keeps μ's stamp and its readiness; a child of depth n + 1 carries the chosen stamp, certified at v; and ν(input f) = μ(input f) for every known fork f. (c) Induction over the J layers of depth (every token of a cabinet has depth at most J) from the state of §1.2(g), with radius `d_n = F^5·(F^5)^(J−n)` at stage n, keeping `pot + d_n ≤ R^20`: a stage moves within d_n/2 and `d_(n+1) = d_n/F^5 ≤ d_n/2`; at the start `(F^5)^J = R^5` and `F^5·R^5 ≤ R^20`. Stage 0 is (a) for trim(C, 0); each step is (b) with d = d_n and u = d_(n+1). (d) (c), then §2.5(c) at radius F^5, which makes the probes calm at radius `F^5/F^3 = F^2`, then §1.2(e); here `T^300 + F^5/4 ≤ F^5`, `T^300 ≤ F^2` and `R^20 + F^5/4 ≤ R^30`. (e) (d) for the cabinet of B with S its cold atoms, at most `M^3 ≤ T^10` probes (SimultaneousFeasibilityOfPrices §4.15(b)). (f) `R^30 + T^200 ≤ R^100` gives safety; the tower gives readiness; calmness at x_0 gives the comparison of values. The peel bound is §1.4(b) at x with d = T^170 and r = T^180 (`T^170·M^5 ≤ T^180 ≤ H`; a y with x ≤_(T^180) y has x_0 ≤_(T^300) y, as `T^200 + T^180 ≤ T^300`). For the atoms, the masked product of at most T^150 atoms has at most `T^150·M^5 ≤ T^170` slots and is T^300-rich by §2.5(a), its atoms fitting the cabinet (SimultaneousFeasibilityOfPrices §4.15(b)); the peel bound with `f_i = value_x(A_i) − 1/F`, valid by calmness, and cold subadditivity (SimultaneousFeasibilityOfPrices §5.18(b)) give `Σ value − n/F ≤ value(Π) ≤ Σ value`, and `T^150/F ≤ 1/T^400`.

Status: definitions; (a)–(f) T1. Locator: OAI26lib, Lock/Layer.lean (Cabinet.trim, Cabinet.tasks, Cabinet.task_card, Mask.basic, Mask.splice, Tower.zero, Tower.layer), Lock/Tower.lean (Bank.build, Bank.stabilize), Lock/Seal.lean (Seal, Seal.Near, Near.safe, Near.ready, Near.value_le, Near.peel, Near.atoms) and Lock.lean (Bank.seal).

*Needs:* §§1.1, 1.2, 1.4, 2.5 and 2.6; SimultaneousFeasibilityOfPrices §§1.2, 1.5, 3.11, 4.14, 4.15 and 5.18.

**Checks.**

- *A cabinet of seeds.* For C = {seed(k)}, no fork is known, and the basic mask carries seed(k) to the supplier port of k, which is native and so plenty at every radius, with error dust = 1/H below precision(0) = 1/F: (a) holds at every state. Native supplier ports are what makes the depth-0 tower free of any shelf condition; the zero stamp, used by the basic mask off the seeds, has no source and is therefore not native.
- *The radii of (c).* At the last stage `d_J = F^5 = T^(5J) ≥ T^300`, as J ≥ 60, and at the first `d_0 = F^5·R^5 = F^(5 + 5J) ≤ F^(20J) = R^20`. One radius for all stages is impossible: (b) asks the next radius u to satisfy `u·F^5 ≤ d`, so the radii shrink by a factor of at least F^5 per stage, and J stages ending at radius F^5 (which (d) needs, to keep calmness on radius `F^2 ≥ T^300`) start from radius `F^5·R^5`; this is why the potential bound of (c) is R^20 and not smaller.

### Examples

The depth-0 tower of a cabinet of seeds under the basic mask; the precision at depths 0 and J; the radii F^5·(F^5)^(J−n) of the layered construction.

### Dependencies

2.5 uses §§1.1, 1.2 and 1.3 and SimultaneousFeasibilityOfPrices §§1.4, 1.5, 3.11, 3.12, 4.14, 4.15 and 5.18. 2.6 uses §§1.1, 1.2, 1.4 and 2.5 and SimultaneousFeasibilityOfPrices §§1.2, 1.4, 1.5, 2.8, 3.11, 3.12, 4.14 and 4.15. 2.7 uses §§1.1, 1.2, 1.4, 2.5 and 2.6 and SimultaneousFeasibilityOfPrices §§1.2, 1.5, 3.11, 4.14, 4.15 and 5.18.

## Layer 3: Quoted tables near a seal

At a state near a seal, the wallet's own marginal quotes, read through the mask on small blocks, give tables that satisfy every clause of being quoted for the book except additivity on hot joints. Averaging them over random warm-ups of box-uniform multiplicities restores that additivity. Throughout, (μ, x_0) is a seal of W for a book B (2.7); small, probes, atoms and joints are those of B, and "near" refers to the seal.

### 3.8 Alignment and pre-quotes

- *Definition.* A table p is *aligned* with a state x if `cost_p(none, A) = value_x(A)` for every cold block A on tokens whose slots are B-small.
- *Definition.* A *warm-up family* ws is a block ws_v of wallet slots at each hot place v, with the empty block at the cold mode. For a state x, the *pre-table* pre_(x,ws) is the table whose value at a query with B-small slot list, at a mode v, is the masked marginal quote `cost_v(ws_v·μA) − cost_v(ws_v)` under the table of w_x (SimultaneousFeasibilityOfPrices §3.11(c)), A being the block of the query, and whose value at every other query is 0.
- *Definition.* A table p is a *pre-quote* at x if it is aligned with x, satisfies Blanket (SimultaneousFeasibilityOfPrices §1.7(b)), and satisfies Prices(E, m) for every menu m whose keys lie among the tokens of B (SimultaneousFeasibilityOfPrices §1.7(c)).
- *Definition.* A block of wallet slots is a *warm-up at x* if it has at most T^100 slots and they are T^300-rich in w_x.

Statements. Let x be near the seal.

- **(a)** Let p be aligned with x. Then:
  - p's diff, proj, minusK and minusI and the asks of coupons equal those of w_x on the masked bundles whenever the slots involved form a B-small list (for diff, minusK and minusI, the slots of both bundles together; for an ask, those of the bundle and the coupon's offered noise slots);
  - `|rate_p(u) − wrate(μu)| ≤ 1/T^500` for every visible slot u, and `|Σ_(t∈a) rkey_p(t) − wr(μa)| ≤ 1/T^400` for every bundle a of tokens with B-small slots;
  - p satisfies the clause of Blanket on offered slots, `|rate_p(offer a) − rate(a)| ≤ 1/M` for every slot a of the catalog of P;
  - at every visible token t, `rkey_p(t) ≤ vol(t)` and `diff_p(t, t) ≤ rkey_p(t) + slack(vol t)`;
  - Cut(p, f) for every fork f known to B, and Adds(p, j) for every cold joint j of B;
  - `p(c, none, r, 0) ≤ Σ_i r_i·rate_p(c_i) + 1/M` for every context c with B-small slots and all starts r with `|r_i| ≤ 1`.
- **(b)** The pre-quotes at x form a convex set.
- **(c)** If every ws_v is a warm-up at x, pre_(x,ws) is a pre-quote at x.
- **(d)** A pre-quote at x under which every hot joint of B adds is quoted for B (SimultaneousFeasibilityOfPrices §4.14(b)).

Route, in the library's steps. (a) Alignment, the compatibility of masks with products and reindexings, and equal values of reindexed blocks turn each price of p on a small block into the cold value of the masked block. The rate bounds come from §§2.5(a) and 2.7(f). Cut comes from the witnesses of the known forks at x (§2.5), whose errors `1/T^300 + vol/G^60` lie below 1/M and below the slack. Adds on cold joints comes from the bound on atoms of §2.7(f). The last bound is the blank law of SimultaneousFeasibilityOfPrices §5.18(c). (b) Each clause is kept by blends of tables (SimultaneousFeasibilityOfPrices §4.17(b)). (c) The soundness laws noop, core and invariant of w_x, with the warm-up kept idle, give the laws of a table on small contexts; Blanket's bound comes from the marginal law (SimultaneousFeasibilityOfPrices §5.18(e)) with §2.5(a); Prices comes from (a), and its convex-hull clause from the law honors of w_x (SimultaneousFeasibilityOfPrices §3.12(d)): ink ≤ H, warm-ups of at most H slots, and agreement of p with the masked quotes on blocks fitting the menu. (d) (a) supplies Cut and Adds on cold joints; the remaining clauses of Quoted are those of a pre-quote.

Status: definitions; (a)–(d) T2: the statements are exact, the routes give the library's steps in order, and the numerical side conditions are the library's. Locator: OAI26lib, Quote/Aligned.lean (Seal.Aligned, Aligned.rate, Aligned.rkey, Aligned.cut, Aligned.joint, Aligned.upper), Quote/Masking.lean (Wallet.spread, Sound.spread_cold, Sound.spread_core), Quote/Mapped.lean (map_diff, map_minusK, map_minusI, map_proj) and Quote/Pre.lean (Seal.Pre, pre_convex, Pre.quote, Seal.pre, Warming, Near.blanket, Near.prices, Near.pre).

*Needs:* §§2.5 and 2.7; SimultaneousFeasibilityOfPrices §§1.4, 1.7, 2.9, 3.11, 3.12, 4.14, 4.15, 4.17 and 5.18.

**Checks.**

- *Why the cold warm-up is empty.* At the cold mode the warm-up of every family is the empty block, so the value of pre_(x,ws) at a B-small cold block A is `cold(nil·μA) − cold(nil) = value_x(A)` (SimultaneousFeasibilityOfPrices §5.18(a)), whatever the hot warm-ups: pre_(x,ws) is aligned with x. A nonempty cold warm-up would shift cold values by a marginal and break alignment, and with it the transfer of Cut from the witnesses.

### 3.9 Smoothing windows

- *Definition.* A *window* over a finite type ι with `#ι ≤ M^3` consists of a real function c on finite multisets of ι with c(0) = 0 and `|c(s + {i}) − c(s)| ≤ M^24` whenever `#s ≤ T^60`, a multiset ρ of ι (the *ray*) with `#ρ ≤ 2T`, and an integer k with `T^12 ≤ k ≤ T^30`.
- *Definition.* A *spin* is a pair (m, β) with m ∈ {0, …, k − 1} and β : ι → {0, …, T^7 − 1}. Put `back(m, β) = Σ_i β(i)·{i} + m·ρ` and `marg(s) = 𝔼_(m,β) [c(back(m, β) + s) − c(back(m, β))]`, the uniform average over spins (Mathlib `Finset.expect`).

Statements. Sums over a multiset count multiplicity.

- **(a)** `|marg(s) − Σ_(i∈s) marg({i})| ≤ 2/T^3` whenever `#s ≤ 2T`.
- **(b)** `|k·Σ_(i∈ρ) marg({i}) − c(k·ρ)| ≤ k/T^2`.
- **(c)** *General form.* Let ι be a finite type, K ≥ 0 a real, N ≥ 1, k ≥ 1 and R natural numbers, ρ a multiset of ι and c a real function on multisets of ι with c(0) = 0 and `|c(s + {i}) − c(s)| ≤ K` whenever `#s ≤ R`. Define spins (m, β) with m < k and β : ι → {0, …, N − 1}, back and marg as above, and put `D = #ι·(N − 1) + (k − 1)·#ρ`, which bounds #back.
  - (i) If `D + #s ≤ R + 1`, then `|marg(s) − Σ_(i∈s) marg({i})| ≤ K·#s·(#s − 1)/N`.
  - (ii) If moreover `D + #ρ ≤ R + 1` and `#ι·(N − 1) + k·#ρ ≤ R`, then `|k·Σ_(i∈ρ) marg({i}) − c(k·ρ)| ≤ k·K·#ρ·(#ρ − 1)/N + 2·#ι·(N − 1)·K`.

(a) and (b) are the case K = M^24, N = T^7, R = T^60 of (c): there `D ≤ M^3·T^7 + T^30·2T ≤ T^34`; for #s ≤ 2T, (i) applies and gives at most `4M^24/T^5 ≤ 2/T^3`; (ii) applies, as `M^3·T^7 + 2T^31 ≤ T^60`, and gives at most `4k·M^24/T^5 + 2M^27·T^7 ≤ k/(2T^2) + k/(2T^2)`, using `8M^24 ≤ T^3` and `4M^27·T^9 ≤ T^12 ≤ k`.

Route of (c). *Shift.* Let g be a function on multisets with `|g(r)| ≤ K` whenever `#r ≤ D + 1`, and j ∈ ι. Fix m and β off j; with s the background at β(j) = 0 (so `#s ≤ D − (N − 1)`), the average over β(j) of `g(s + (β(j) + 1)·{j}) − g(s + β(j)·{j})` telescopes to `(g(s + N·{j}) − g(s))/N` (Mathlib `Finset.sum_range_sub`). Hence `|𝔼 [g(back + {j}) − g(back)]| ≤ 2K/N`. *Step.* For #s = n with `D + n ≤ R`, `|marg(s + {i}) − marg(s) − marg({i})| ≤ n·2K/N`, by induction on s (Mathlib `Multiset.induction`): adding j to s changes the left side by the shift of `g(r) = c(r + s + {i}) − c(r + s)`, which is bounded by K when `#r ≤ D + 1`. *Linearise.* Summing the steps along s, `|marg(s) − Σ_(i∈s) marg({i})| ≤ Σ_(m<#s) m·2K/N = K·#s·(#s − 1)/N`, the largest step taken at size #s − 1; this is (i). *Telescope.* `k·marg(ρ) = 𝔼_β [c(noise(β) + k·ρ) − c(noise(β))]`, with `noise(β) = Σ_i β(i)·{i}`, since the sum over m telescopes; and `|c(r + t) − c(t)| ≤ #r·K` whenever `#r + #t ≤ R + 1`, so both `|c(noise + k·ρ) − c(k·ρ)|` and `|c(noise) − c(0)|` are at most `#ι·(N − 1)·K`. With (i) at s = ρ this gives (ii).

This is the elementary fact that averaging a function with bounded increments over backgrounds of independent, box-uniform multiplicities makes its marginal nearly additive and its marginal along a ray nearly linear; it is stated here, with its proof, in the generality its uses need.

Status: definitions; (a)–(c) T1. Locator: OAI26lib, Quote/Smooth.lean (Window, Window.back, Window.shift, Window.marg, Window.step, Window.linearize, Window.additive, Window.lip_many, Window.telescope, Window.batch), which proves (a) and (b) by the route of (c) with the constants of the instance.

*Needs:* Mathlib `Finset.expect`, `Finset.expect_product`, `Finset.abs_expect_le`, `Finset.expect_sub_distrib`, `Finset.sum_range_sub`, `Multiset.induction`, `Multiset.card_nsmul`.

**Checks.**

- *The empty type.* If ι is empty, the only multiset is 0, so ρ = 0, back = 0 and marg = 0, while c(0) = 0: both sides of (a) and of (b) are 0.
- *Additive functions.* If `c(s) = Σ_(i∈s) γ_i` with `|γ_i| ≤ K`, then `marg(s) = Σ_(i∈s) γ_i` for every s, and both bounds of (c) hold with error 0. One-element bags are exact in general: for #s = 1 the bound of (i) is 0.
- *Smoothing is needed.* Let ι = {i}, ρ = {i} and `c(s) = K·min(#s, 1)`, which has c(0) = 0 and increments at most K. The raw increment `c(s) − c(0)` is not nearly additive: for s = {i, i}, `c(s) − 2·c({i}) = −K`, far above the bound 2K/N of (i) once N > 2. The smoothed marginal is: the background is empty with probability 1/(N·k) and nonempty otherwise, so `marg({i}) = marg({i, i}) = K/(N·k)` and `marg(s) − 2·marg({i}) = −K/(N·k)`, within 2K/N.

### 3.10 The heated quote

- *Definition.* For a mode v, the *generators* at v are the atoms of B at v; there are at most M^3 of them (SimultaneousFeasibilityOfPrices §4.15(b)). For a multiset b of generators at v, its *scene* is the juxtaposition of its members, a block on tokens; `fare_x(b)` is the cost at mode v, under the table of w_x, of the masked scene; and heat(b) is the masked scene as a block of wallet slots.
- *Definition.* A *ray* is a list row_v of at most 2T generators at each mode v, together with one integer k with `T^12 ≤ k ≤ T^30`.
- *Definition.* At a state x near the seal, (fare_x, the multiset of row_v, k) is a window over the generators at v (3.9): fare_x(0) = 0; a bag of at most T^60 generators has a scene of at most `T^60·M^5 ≤ T^100` slots, T^300-rich in w_x, so heat(b) is a warm-up at x; and the marginal law (SimultaneousFeasibilityOfPrices §5.18(e)) with §2.5(a) bounds each increment of fare_x by `M·(M^5·M^5) ≤ M^24`. For a spin t_v of the window at each hot place v, ws(t) is the warm-up family (heat(back(t_v)))_v, and the *heated table* is `hot = 𝔼_t pre_(x, ws(t))`, the average over the spins of all hot places.

Statements. Let x be near the seal and fix a ray.

- **(a)** hot is a pre-quote at x.
- **(b)** For a hot place v and a block A on tokens at v with B-small slots whose juxtaposition class (SimultaneousFeasibilityOfPrices §2.9(c)) is that of the scene of a bag b of generators at v, `cost_hot(v, A) = marg_v(b)`, the marginal of the window at v.
- **(c)** Every hot joint of B adds under hot; hence hot is quoted for B.
- **(d)** For every mode v, `|k·Σ_(i∈row_v) cost_hot(v, i) − fare_x(k·row_v)| ≤ k/T^2`.
- **(e)** For a table p aligned with x and a bag b of at most T^150 generators at the cold mode, `|fare_x(b) − Σ_(i∈b) cost_p(none, i)| ≤ 1/T^400`.

Route. (a) §3.8(b) and (c): back(t_v) has at most T^34 generators, so its heat has at most `T^34·M^5 ≤ T^100` slots and is a warm-up at x; an average of points of a convex set lies in it. (b) Linearity of the average, the summand depending on the spin at v alone; at a small A the pre-table's cost is the quote `fare_x(back + b) − fare_x(back)`, as juxtaposition classes add and Same blocks have equal costs. (c) A joint has at most `M ≤ 2T` blocks, and its blocks are generators at its mode; (b) and §3.9(a) bound the failure of additivity by `2/T^3 ≤ 1/M`; then §3.8(d). (d) At the cold mode, (e) applies to hot, which is aligned by (a), and to the bag k·row (at most `2T·T^30 ≤ T^150` generators), with error `1/T^400 ≤ k/T^2`; at a hot place, (b) and §3.9(b). (e) Alignment, and the bound on atoms of §2.7(f).

Status: definitions; (a)–(e) T1. Locator: OAI26lib, Quote/Window.lean (Book.Gen, Book.scene, Seal.heat, Seal.fare, Ray, Near.window) and Quote/Heat.lean (Near.ws, Near.hot, hot_pre, hot_marg, hot_quote, Aligned.fare, hot_batch).

*Needs:* §§2.5, 2.7, 3.8 and 3.9; SimultaneousFeasibilityOfPrices §§2.9, 3.11, 4.14, 4.15 and 5.18; Mathlib `Finset.expect`.

**Checks.**

- *Averaging does not move cold values.* Every warm-up family has the empty block at the cold mode, so each pre_(x, ws(t)) has the cold values value_x on small blocks (3.8), and so has their average: hot is aligned with x for every ray, which is what lets (d) use (e) at the cold mode.

### Examples

The empty and the additive window; the concave increment K·min(#s, 1), where smoothing turns an additivity defect K into one of size K/(N·k); the empty cold warm-up, which keeps every pre-table and the heated table aligned.

### Dependencies

3.8 uses §§2.5 and 2.7 and SimultaneousFeasibilityOfPrices §§1.4, 1.7, 2.9, 3.11, 3.12, 4.14, 4.15, 4.17 and 5.18. 3.9 uses Mathlib alone. 3.10 uses §§2.5, 2.7, 3.8 and 3.9 and SimultaneousFeasibilityOfPrices §§2.9, 3.11, 4.14, 4.15 and 5.18.

## Layer 4: Cargo routes and doubling schedules

This layer is pure bookkeeping of multisets of tokens: a play is run as a sequence of batched steps on a cargo, slow steps one unit at a time and fast steps many units at once, and a doubling argument reaches G^8 units of each kind with at most l^2 fast steps. Nothing here uses the bank. Throughout, B is a book and r a play of B (SimultaneousFeasibilityOfPrices §4.17(c)).

### 4.11 Cargo, cargo routes and the deficit

- *Definition.* A *cargo* is a finite multiset of tokens; `volume(a) = Σ_(t∈a) vol(t)`; a cargo is *on* B if all its tokens lie in the cabinet of B.
- *Definition.* The jobs of r form two *pools*: the slow pool (its resets and its splits without rebate) and the fast pool (its splits with rebate); its sales are its cash trades. For a pool p, load_p and unload_p are the multiset sums of the inputs and of the outputs of its jobs; lots is the multiset sum of the inputs of the sales; `demand = load_slow + load_fast + lots`; and `stride = T^12·l`.
- *Definition.* *Cargo routes* a → c with *counters* (s, f, i) ∈ ℕ³ are generated by two rules: the empty route a → a has counters (0, 0, 0); and a route a → c′ + (k·stride)·load_p with counters (s, f, i), for a pool p and k > 0 with k = 1 if p is slow, is followed by a *step* of p to c′ + (k·stride)·unload_p, which adds (1, 0, 0) to the counters if p is slow and (0, k, 1) if p is fast. A cargo a *delivers* b with (s, f, i) if some cargo route a → c with these counters has b ≤ c.
- *Definition.* `credit(t) = G^3·vol(t)` for a token t that is not a seed, and `credit(seed k) = min(G^3·vol(seed k), cost(key k))`.
- *Definition.* `out = l·unload_slow + (l − 1)·unload_fast`, `deficit = l·demand ∸ out` (truncated subtraction of multisets), and `burden = (Σ_(t∈deficit) credit(t))/l`.

Statements.

- **(a)** Cargo routes compose, adding their counters, and adding one cargo to both ends of a route gives a route with the same counters. Delivery is reflexive with (0, 0, 0), monotone (a larger source, a smaller target), and transitive, adding counters. *Catalyst:* if c + a delivers c + b with (s, f, i), then c + n·a delivers c + n·b with (n·s, n·f, n·i), for every n ∈ ℕ.
- **(b)** Cargo routes preserve volume and the property of being on B, and the end of a route from a with counters (s, f, i) has at most `#a + (s + f)·stride·T^2` tokens.
- **(c)** credit satisfies Cap (SimultaneousFeasibilityOfPrices §1.7(f)).
- **(d)** Some height function h satisfying Cap has `debts_r(h) = burden`.
- **(e)** `l·demand ≤ deficit + out` and `deficit ≤ l·demand`; burden ≥ 0; `volume(demand) ≤ bulk`; `volume(unload_p) = volume(load_p)` for each pool; load_p, unload_p, lots and demand are on B; load_p, unload_p and lots have at most T^2 tokens, and demand at most T^3.
- **(f)** *General form of the catalyst.* Let A and Λ be commutative monoids, written additively, and for each κ ∈ Λ let ⇒_κ be a relation on A such that c ⇒_0 c for every c; c ⇒_κ d gives c + e ⇒_κ d + e; and c ⇒_κ d and d ⇒_λ e give c ⇒_(κ+λ) e. If c + a ⇒_κ c + b, then c + n·a ⇒_(n·κ) c + n·b for every n ∈ ℕ.

The catalyst of (a) is the case of (f) where A is the monoid of cargos, Λ = ℕ³, and ⇒ is delivery, which has the three properties by the first part of (a).

Route. (a), (b) Induction on the generation of routes. Delivery is monotone in the target by definition and in the source because a route from a carries over to a + e with the same counters. The tokens of a step's outputs: a split's kernel and image have together the volume of its input, through the isomorphism of its fork (SimultaneousFeasibilityOfPrices §1.2), and a reset's two bundles share a shape; a pool has at most 2T jobs of at most M tokens each (SimultaneousFeasibilityOfPrices §§2.8(d) and 4.17(c)), so a step adds at most `k·stride·2T·M ≤ k·stride·T^2` tokens. (c) `0 ≤ credit ≤ G^3·vol`, as cost ≥ 0 (SimultaneousFeasibilityOfPrices §1.6(c)), and `credit(seed k) ≤ cost(key k)`. (d) With a = l·demand, b = out and h(t) = credit(t) for t in a ∸ b and 0 otherwise, h satisfies Cap by (c). As `a ∸ b + b = b ∸ a + a` (Mathlib `Multiset.count_sub`) and no member of b ∸ a lies in a ∸ b, `Σ_a h − Σ_b h = Σ_(a∸b) credit = l·burden`. And `l·debts(h) = Σ_a h − Σ_b h`, since `debts(h) = Σ_demand h − Σ_(unload_slow) h − (1 − 1/l)·Σ_(unload_fast) h`: sales have no outputs, and only fast splits pay out `1 − disc` (SimultaneousFeasibilityOfPrices §§1.7(e) and 4.17(a)). (e) Truncated subtraction (Mathlib `le_tsub_add`, `tsub_le_self`); credit ≥ 0; volume(demand) is the total input volume of the play, at most bulk (SimultaneousFeasibilityOfPrices §4.17(c)); a book's trades have their inputs and outputs in its cabinet (SimultaneousFeasibilityOfPrices §4.14(a)); the counts as in (b), with `3T^2 ≤ T^3`. (f) Induction on n: n = 0 is reflexivity; c + (n + 1)·a = (c + n·a) + a ⇒_(n·κ) (c + n·b) + a by the induction hypothesis translated by a, and (c + a) + n·b ⇒_κ (c + b) + n·b by the hypothesis translated by n·b; compose, using commutativity of A.

Status: definitions; (a)–(f) T1. Locator: OAI26lib, Route/Cargo.lean (volume, On, Play.load, Play.unload, Play.lots, Play.demand, demand_vol, unload_eq, debts_eq), Route/Route.lean (stride, Play.Route, Play.Can, Route.trans, Route.carry, Can.up, Can.down, Can.trans, Can.repeat_catalyst, Route.vol, Route.on, Route.card) and Route/Deficit.lean (credit, cap, Play.out, Play.deficit, covered, deficit_le, Play.burden, priced, burden_nn); (f) is the general form of Can.repeat_catalyst, proved by the same induction.

*Needs:* SimultaneousFeasibilityOfPrices §§1.2, 1.6, 1.7, 2.8, 4.14 and 4.17; Mathlib `Multiset.count_sub`, `le_tsub_add`, `tsub_le_self`.

**Checks.**

- *The deficit is truncated.* Suppose the slow pool consists of the reset from s to t twice and the reset from t to u once, on one-token bundles of one shape, and there are no other jobs and no sales. Then `demand = 2·{s} + {t}` and `out = l·(2·{t} + {u})`, so `deficit = 2l·{s}` and `burden = 2·credit(s)`: the surplus of t and the outputs u earn nothing. A signed difference would give `2·credit(s) − credit(t) − credit(u)`, which is negative when credit(s) is small, against (e); and the height function of (d), which is credit on the deficit and 0 elsewhere, vanishes at t and u.
- *The seed clause of credit binds.* Every palette has, for each shape of volume at most M, a key of rate 0 and cost 0 (SimultaneousFeasibilityOfPrices §1.6(c)); for such a key k, `credit(seed k) = 0`, while `G^3·vol(seed k)` may be positive. A credit of G^3·vol on seeds as well would violate the seed clause of Cap.
- *The catalyst at n = 2.* From c + a ⇒_κ c + b: c + 2a = (c + a) + a ⇒_κ (c + b) + a = (c + a) + b ⇒_κ (c + b) + b = c + 2b, with label 2κ; one copy of c serves both steps.

### 4.12 Doubling and the schedule

- *Definition.* `seed_p = stride·unload_p` for each pool p, `gain = T^12·unload_fast`, `injection = T^12·deficit`, `due = stride·lots`, and `start(u) = seed_slow + seed_fast + u·injection` for u ∈ ℕ.
- *Definition.* A *schedule* of r consists of a natural number u (the units) with `G^8 ≤ u ≤ G^9`, a natural number runs ≤ l^2, a cargo last, and a cargo route start(u) → last with counters (u, u, runs) such that `u·due ≤ last`. Its *mass* is u·stride and its *tank* is mass·bulk.

Statements.

- **(a)** `gain + stride·demand ≤ seed_slow + injection + seed_fast`.
- **(b)** `seed_slow + injection + seed_fast` delivers `seed_slow + due + gain + stride·load_fast` with (1, 0, 0).
- **(c)** For q ≥ 1, `seed_slow + q·seed_fast + q·injection` delivers `seed_slow + q·seed_fast + q·(due + gain)` with (q, q, 1).
- **(d)** For q ≥ 1, `seed_slow + q·seed_fast + l·q·injection` delivers `seed_slow + 2q·seed_fast + l·q·due` with (l·q, l·q, l).
- **(e)** For every n ∈ ℕ, some u with `u + l = l·2^n` has start(u) deliver `seed_slow + 2^n·seed_fast + u·due` with (u, u, n·l).
- **(f)** Every play has a schedule. For every schedule: `T^12 ≤ mass ≤ T^15`; `T^12 ≤ tank ≤ T^20`; `mass·lots ≤ last`; start(u) is on B; `#start(u) ≤ T^25`; the end of a cargo route from start(u) with at most u slow and u fast units has at most T^30 tokens; `volume(seed_slow + seed_fast) ≤ tank/G^8`; `volume(start(u)) ≤ 2·tank`; and `Σ_(t∈start(u)) credit(t) ≤ mass·burden + tank/G^5`.

Route. (a) Divided by T^12 it reads `unload_fast + l·demand ≤ deficit + l·unload_slow + l·unload_fast`, which is §4.11(e) plus unload_fast. (b) One slow step from `a + stride·load_slow` with `a = due + gain + stride·load_fast`: as `a + stride·load_slow = gain + stride·demand`, (a) and monotonicity of delivery apply, and the step returns `a + seed_slow`. (c) The catalyst (§4.11(a)) with c = seed_slow over q copies of (b), then one fast step with k = q, which turns `q·stride·load_fast` into `q·seed_fast`. (d) The catalyst with `c = seed_slow + q·seed_fast` over l copies of (c), and `l·q·gain = q·seed_fast`, as `l·gain = seed_fast`. (e) Induction on n from u = 0 (the empty route): put `u′ = u + l·2^n`, carry `l·2^n` injections through stage n, then apply (d) with q = 2^n, carrying u·due. (f) Some n ≤ J has `G^8 ≤ 2^n ≤ 2G^8`, since `G^8 ≤ M ≤ 2^J` (take the least n with G^8 ≤ 2^n); then n ≥ 1, the u of (e) is `l·(2^n − 1) ≥ 2^n ≥ G^8` (as l ≥ 2), `u ≤ 2l·G^8 ≤ G^9`, and `runs = n·l ≤ J·l ≤ l^2`. `mass ≤ G^9·l·T^12 ≤ T^15` and `mass ≥ T^12`; `1 ≤ bulk ≤ T^2` (SimultaneousFeasibilityOfPrices §4.17(c)). `u·injection ≤ mass·demand` by §4.11(e), so `#start(u) ≤ 2·stride·T^2 + mass·T^3 ≤ T^25`, and a route end has at most `T^25 + 2u·stride·T^2 ≤ T^30` tokens (§4.11(b)). `volume(seeds) = stride·volume(load_slow + load_fast) ≤ stride·bulk ≤ tank/G^8`, as u ≥ G^8; `volume(start(u)) ≤ tank/G^8 + mass·volume(demand) ≤ 2·tank`. The credit of u·injection is `u·T^12·l·burden = mass·burden`, and that of the seeds is at most `G^3·tank/G^8`.

Status: definitions; (a)–(f) T1. Locator: OAI26lib, Route/Grow.lean (Play.seed, Play.gain, Play.injection, Play.due, gain_full, liquid, line, period, doubling, Play.start, stages) and Route/Schedule.lean (Play.Schedule, schedule, Schedule.mass, Schedule.tank, mass_le, mass_ge, tank_ge, tank_le, dues, on, card, route_card, seed_vol, vol, budget).

*Needs:* §4.11; SimultaneousFeasibilityOfPrices §§1.5 and 4.17.

**Checks.**

- *A schedule at the witness scale.* For J = l = 2^30, L = 2^960, G = 2^30720 and M = 2^1966080, `G^8 = 2^245760`, so n = 245760 ≤ J; `u = 2^30·(2^245760 − 1)` lies between `G^8 = 2^245760` and `G^9 = 2^276480`; and `runs = 245760·2^30 < 2^48 ≤ l^2 = 2^60`.
- *Stage zero.* For n = 0, (e) holds with u = 0: `start(0) = seed_slow + seed_fast` delivers itself with (0, 0, 0), and `0 + l = l·2^0`.

### Examples

The truncated deficit of three resets; seeds of cost 0; the catalyst at n = 2; the schedule at the witness scale.

### Dependencies

4.11 uses SimultaneousFeasibilityOfPrices §§1.2, 1.6, 1.7, 2.8, 4.14 and 4.17; its clause (f) uses nothing beyond the definitions it states. 4.12 uses §4.11 and SimultaneousFeasibilityOfPrices §§1.5 and 4.17.

## Layer 5: Execution and the inventory theorem

The schedule of a threatening play is executed from the seal: each step of the cargo route becomes one execution of the bank on a fused instruction, the holdings are tracked by an equity that may grow only by an allowance, and at the end the redemption of the final cargo would push the potential of the wallet more than 1 below that of the seal, which its near-minimality forbids. Throughout, (μ, x_0) is a seal of W for a book B, "near" refers to it, and r is a play of B.

### 5.13 Instructions and net risk

- *Definition.* An *instruction* is a pair of shapes K, I with bundles of wallet ports b on K × I (its *input*), k on K and i on I; its *result* is k·i. For bundles a and b′ on one shape α, stub(a, b′) is the instruction with input a, read on α × (empty shape), kernel b′ and empty image. A finite family of instructions is *fused* into one, with the fused input (SimultaneousFeasibilityOfPrices §1.4(b)), the product of the kernels and the product of the images.
- *Definition.* An instruction *acts* on the cargos (a, c) through μ if the ports of its input are the μ-image of a and those of its result the μ-image of c, as multisets. Its input and result are *in frame* if each has at most T^40 ports, each the port μ(t) of a visible token t.
- *Definition.* With risk as in SimultaneousFeasibilityOfPrices §5.20(a), `risk_x(b, k, i) = 2·minusK(b, k) + 2·wire(b, i) − wr b − wr k − wr i` at w_x. An instruction (b, k, i) is *f-priced* if `risk_x(b, k, i) − 2·proj_z(b) ≤ f + vol(K × I)/G^58 + 1/T^300` for every state x near the seal and every state z that is T^300-ready for (B, μ). It is *f-covered* if, whenever its input and result are in frame, `risk_x(b, k, i) − 2·proj_y(b) ≤ f + vol(K × I)/G^58 + 1/T^200` for all states x, y near the seal.
- *Definition.* port(t) is the one-port bundle on μ(t), and carry(t) = stub(port t, port t). The instruction of a fork f is (μ(input f), port(f.k), port(f.i)). A reset job of r with input a and output b′ gives stub(μa, μb′), and a split job gives the instruction of its fork. `charge(a, b′) = delta_(w_(x_0))(μa, μb′)` (SimultaneousFeasibilityOfPrices §5.20(a)); a reset job costs its charge and a split costs 0; resets(r) is the sum of the costs of the slow pool.
- *Definition.* For a pool p, N ∈ ℕ and a cargo pad, batch(r, p, N, pad) is the fusion of the instructions of N copies of the jobs of p and of the carries of the tokens of pad.

Statements.

- **(a)** A family of at most T^50 instructions, the j-th f_j-priced, fuses to a (Σ_j f_j)-covered instruction.
- **(b)** carry(t) is 0-priced for every visible token t; the instruction of a fork known to B is 0-priced; and the instruction of a job of r is priced by its cost.
- **(c)** At every state x near the seal, `|delta_(w_x)(μa, μb′) − charge(a, b′)| ≤ 1/T^400` for every reset trade of B with input a and output b′, and charge ≥ 0.
- **(d)** batch(r, p, N, pad) acts on (N·load_p + pad, N·unload_p + pad). If N ≤ T^30 and pad is a cargo on B with at most T^40 tokens, it is f-covered with f = N·resets(r) for the slow pool and f = 0 for the fast pool.

Route. (a) risk is subadditive over fusion (SimultaneousFeasibilityOfPrices §5.20(c)); in frame, input and result are T^300-rich at a near state with at most 2T^40 slots, hence available (§§1.1(a), 2.7(f)). Each `(risk_j − f_j − vol_j/G^58 − 1/T^300)/2` is at most `proj_z(b_j)` for every T^300-ready z; the frame makes the fused input T^300-rich with at most T^170 slots, so the peel bound of §2.7(f), applied to the projection blocks of the b_j (whose product is Same as the projection block of the fused input, SimultaneousFeasibilityOfPrices §2.9(e)), bounds the sum of these terms by proj_y of the fused input. Finally `T^50/T^300 ≤ 1/T^200`. (b) *Fork:* the witnesses at x (§2.5) give `minusK ≤ wr b + vol/G^60 + 1/T^400` and `wire ≤ rate_i + vol/G^60 + 1/T^400`, and those at z give `rate_k ≥ wr b − proj_z(b) − 1/T^400` and `rate_i ≤ proj_z(b) + 1/T^400`, where rate_k and rate_i are the rates of the stamps at f.k and f.i, which are wr of their ports; so `risk − 2·proj_z ≤ 4·vol/G^60 + 6/T^400`. *Stub:* proj of an empty image is 0 and the wire to an empty image is at most 0, so `risk(stub(a, b′)) ≤ delta(a, b′)` (SimultaneousFeasibilityOfPrices §5.20(c)). For a carry, `delta(port t, port t) ≤ 2·vol(t)/G^60 + 2/T^400 + 20/T^500 ≤ vol(t)/G^59 + 1/T^350` by §2.5(a). For a reset, (c). (c) The difference block of a reset is a cold atom of B (SimultaneousFeasibilityOfPrices §4.15(b)), calm at x_0, and wr and we do not depend on the wallet, so `|delta_x − delta_(x_0)| ≤ 2/F ≤ 1/T^400`; delta ≥ 0 (SimultaneousFeasibilityOfPrices §5.20(b)). (d) Actions add over fusion; then (a) and (b), the family having at most `N·2T + T^40 ≤ T^50` instructions, as a pool has at most 2T jobs.

Status: definitions; (a)–(d) T1. Locator: OAI26lib, Execute/Represents.lean (Represents, Frame), Execute/Split.lean (Op, Action, Priced, Covered, fusion), Execute/Piece.lean (priced_stub, priced_carry, priced_fork, priced_job), Execute/Resets.lean (charge, resets, Near.charge, charge_nn), Execute/Batch.lean (batch, batch_act, batch_cover) and Execute/Deck.lean (SlotList.deck).

*Needs:* §§1.1, 2.5, 2.7 and 4.11; SimultaneousFeasibilityOfPrices §§1.4, 2.9, 3.11, 4.14, 4.15 and 5.20.

**Checks.**

- *Carrying a token costs nothing.* For a visible t, the port μ(t) has wr = rate(μ t) and we ≤ 1/T^500, and §2.5(a) gives `diff(port t, port t) ≤ rate(μ t) + vol(t)/G^60 + 1/T^400`; so `delta(port t, port t) = 2·diff − 2·wr + 20·we ≤ 2·vol(t)/G^60 + 2/T^400 + 20/T^500`, well inside `vol(t)/G^58 + 1/T^300`. Pricing a carry by 2·diff alone, without the terms −wr of delta, would leave about 2·rate(μ t), of the size of 2·vol(t), and carries would not be 0-priced.

### 5.14 Sales, targets and rebates

- *Definition.* The *face* of an accepted coupon d on a bundle a of W at a wallet w is `(L·(wr a − we a) − 2L·ask_w(d, a) − S_d)/(1 + disc)`, the bid of 1.2 without its fee. For a sale j of r, a cash trade with coupon d on a bundle x_j of tokens, `sale_x(j)` is the face of d on μ(x_j) at w_x, and `proceeds_x(r)` is the sum of sale_x(j) over the sales of r.
- *Definition.* `target_x(r) = burden + bulk/(2G^2) + L·resets(r) − proceeds_x(r)`.
- *Definition.* For a mode v, row_v lists the rebate atoms of the fast jobs at v: for each fast job, a split of a fork f with rebate, the block proj(input f, 0, B) at mode v. For a table p, fast_r(p) is the total payoff under p of the fast jobs of r.

Statements. Let x be near the seal.

- **(a)** Let p be aligned with x. The payoff under p of a slow job is at most `−L·cost + 1/T^300`, and the total over the slow pool at most `−L·resets(r) + 1/T^200`; the payoff under p of a sale j is at most `sale_x(j) + 1/T^300`, and the total over the sales at most `proceeds_x(r) + 1/T^200`.
- **(b)** If a gap of size 0 leads from w_x to w_y, then `proceeds_x(r) ≤ proceeds_y(r)` and `target_y(r) ≤ target_x(r)`.
- **(c)** If p is aligned with x and quoted for B and r is a threat, then `target_x(r) + 1/T ≤ fast_r(p)`.
- **(d)** Let r be a threat, `T^12 ≤ k ≤ T^30`, and b a bundle of W on K × I whose rebate read at each mode v, the block proj(b, 0, B) at v, has cost `fare_x(k·row_v)` under the table of w_x. Then `k·target_x(r) ≤ rebate_x(b)`.
- **(e)** Let r be a threat, `T^12 ≤ N ≤ T^30`, pad a cargo, and the input of batch(r, p, N, pad) in frame. Then `N·target_x(r) ≤ rebate_x(input)` if p is the fast pool, and `0 ≤ rebate_x(input)` if p is the slow pool.

Route. (a) Alignment turns the payoffs into wallet values, with sums of rkey within 1/T^400 of wr and errors we at most 1/T^400 (§3.8(a)), and §5.13(c): a reset's payoff exceeds `−L·charge` by at most `23L/T^400 ≤ 1/T^300`; a sale's payoff exceeds its face by at most `2L/T^400 ≤ 1/T^300`; a pool or the sales number at most 2T trades, and `2T/T^300 ≤ 1/T^200`. Asks decrease along a gap of size 0, their blocks being T^300-rich with at most M^5 slots (§1.1); hence (b). (c) §4.11(d) gives a capped h with debts(h) = burden; the threat gives `burden + bulk/G^2 ≤` the total payoff of the slow pool, the fast pool and the sales; by (a), `fast_r(p) ≥ target_x(r) + bulk/(2G^2) − 2/T^200 ≥ target_x(r) + 1/T`, as bulk ≥ 1 (SimultaneousFeasibilityOfPrices §4.17(c)). (d) Let p be the heated table of §3.10 for the ray (row, k): it is aligned and quoted (§3.10(a), (c)). `fast_r(p) = Σ_v wt(v)·(Q_none − Q_v)`, where Q_v is the sum of p's costs over row_v, and §3.10(d) gives `|k·Q_v − cost_v(b's read)| ≤ k/T^2` at every mode, so `|k·fast_r(p) − rebate_x(b)| ≤ 2l·k/T^2 ≤ k/T`, as Σ wt ≤ l. With (c), `k·target + k/T ≤ k·fast_r(p) ≤ rebate_x(b) + k/T`. (e) For the fast pool, the rebate read of the batch input is Same as heat(N·row_v) followed by idle padding, whose cost is that of the heat by the noop law (SimultaneousFeasibilityOfPrices §3.12(d)), so (d) applies with k = N; for the slow pool, rebates are nonnegative (SimultaneousFeasibilityOfPrices §5.20(b)).

Status: definitions; (a)–(e) T1. Locator: OAI26lib, Execute/Proceeds.lean (Wallet.face, sale, proceeds, Aligned.sale, Aligned.proceeds, Near.proceeds_mono), Execute/Resets.lean (Aligned.slow, Aligned.resets), Execute/Target.lean (row, fast, target, Near.target_anti, Aligned.target, Near.target_batch) and Execute/Rebate.lean (Near.rebate).

*Needs:* §§1.1, 2.7, 3.8, 3.10, 4.11 and 5.13; SimultaneousFeasibilityOfPrices §§1.7, 3.12, 4.17, 5.18 and 5.20.

### 5.15 Holdings, equity and one act

- *Definition.* A bundle a of W is *free* at a state x if its slots are special, number at most T^40, and a followed by the dormant target is available in w_x.
- *Definition.* `weight(n) = L − n·l^2` for n ∈ ℕ. For bundles a, b of W on one shape, `equity_x(n, a, b) = pot(x) + bill(a) + weight(n)·delta_(w_x)(a, b)`, bill(a) being the sum of the tolls of a's slots.
- *Definition.* For n ∈ ℕ, reals q and e and a proposition h, x *holds* the cargo c at (n, q, e, h) if for every bundle b whose ports are the μ-image of c, some bundle a free at x, on b's shape, has `equity_x(n, a, b) ≤ q`, `we(a) ≤ e`, and, if h holds, only hero ports.
- *Definition.* An *act* of an instruction (b, k, i) on an actual input a from x consists of a walk from x on the slots of a to a state y, with a free at x, a state z near the seal and a stamp t such that Execution(w_x, a, b, k, i, w_y, w_z, t) holds (SimultaneousFeasibilityOfPrices §3.12(c)).

Statements.

- **(a)** *One presentation suffices.* If g is a bundle whose ports are the μ-image of c and some a free at x satisfies the three clauses against g, then x holds c.
- **(b)** `weight(n) ≤ L` for every n, and `weight(n) ≥ L/(1 + disc)` for n ≤ l^2.
- **(c)** If x_0 ≤_(T^100) x, a is free at x, the input and result of an instruction (b, k, i) are in frame and `vol(K × I) ≤ H/4`, then an act of (b, k, i) on a from x exists.
- **(d)** Consider an act from x to y with z and the stamp t, and let one(t) = one(t, K × I). There is a gap of size 0 from w_x to w_y; x ≤_(T^45) y; and one(t) is free at y, has only hero ports, and has bill 0. For a real tank ≥ T^12 with `vol(K × I) ≤ 2·tank`: `we(one t) ≤ we(a) + tank/G^60` and `pot(y) ≤ pot(x) + bill(a) − rebate_x(a) + tank/G^60`. If moreover x is near the seal, input and result are in frame, `we(a) ≤ tank/G^48` and the instruction is f-covered, then `delta_(w_y)(one t, k·i) ≤ delta_(w_x)(a, b) + f + tank/G^44`; and for n′ ≤ l^2, f ≥ 0, and either n′ = n with earned = 0 or n′ = n + 1 with `earned ≤ rebate_x(b)`: `equity_y(n′, one t, k·i) ≤ equity_x(n, a, b) + L·f − earned + tank/G^40`.

Route. (a) g and any presentation b of c have the same ports up to order; rewiring (SimultaneousFeasibilityOfPrices §2.9(f)) gives a′ on the shape of b with the slots of a and `diff(a′, b) = diff(a, g)` at w_x; wr, we, tolls, freeness and the hero clause depend only on the slots, so the equity is unchanged. (b) `weight(n) ≥ L − l^4 ≥ L − L/(l + 1) = L/(1 + disc)`, as `l^4·(l + 1) ≤ l^32 ≤ L`. (c) x is near the seal, as `T^100 ≤ T^200`. Result and input are T^300-rich in w_x (in frame, §2.7(f)) with at most `2T^40 ≤ T^300` slots, so available (§1.1(a)), also together with a and the dormant target: special and rich slots need no common non-native port (SimultaneousFeasibilityOfPrices §3.11(d)). The execute operation of W (SimultaneousFeasibilityOfPrices §3.12(e)) gives good wallets w′, alt and a stamp t with Execution. §1.2(c) lifts the move on a (at most `T^40 ≤ H/2` slots) to a walk to y, and the move on a with the result (at most `T^41 ≤ H/2` slots) to a walk to z; by §1.2(d), x ≤_(T^45) z, as `T^41·M^5 ≤ T^45`, so z is near (`T^100 + T^45 ≤ T^200`). (d) The slots of a are special, so §1.1(c) gives the gap of size 0, and §1.2(d) gives x ≤_(T^45) y. The minted port is a hero port without source (toll 0, not native) with shelf 0 in w_x, so the dormant target, available in w_x, does not use it, and one(t) with the target is available in w_y. Put `φ = G·fee(vol) ≤ G/H + 2·tank/G^63`. Execution gives `we(one t) = err(t) ≤ we(a) + φ` and `spent(w_y) − spent(w_x) ≤ bill(a) − rebate_x(a) + φ`; along the walk the claim does not decrease and the ink rises by at most T^40, so `pot(y) − pot(x) ≤ spent(w_y) − spent(w_x) + T^40/T^300`; the two bounds follow, as `φ + 1/T^260 ≤ tank/G^60`. The bound on delta of an execution (SimultaneousFeasibilityOfPrices §5.20(d)), the covered risk at x and the near state z, and `we ≤ T^40/T^500 ≤ 1/T^400` in frame (§2.5(a)) give `delta_(w_y)(one t, k·i) ≤ delta_(w_x)(a, b) + f + 2·tank/G^58 + 1/T^200 + G^2·(tank/G^48 + 2/T^400 + 1/H + 2·tank/G^64) ≤ delta_(w_x)(a, b) + f + tank/G^44`. Next, `earned ≤ rebate_x(a) + (weight(n) − weight(n′))·delta_(w_x)(a, b)`: for n′ = n because rebates are nonnegative, and for n′ = n + 1 by rebate exchange (SimultaneousFeasibilityOfPrices §5.20(b)), `weight(n) − weight(n + 1)` being l^2. As `0 ≤ weight(n′) ≤ L ≤ G^2` and f ≥ 0, `weight(n′)·delta_(w_y)(one t, k·i) ≤ weight(n′)·delta_(w_x)(a, b) + L·f + tank/G^42`. Add the bound on pot(y), bill(one t) = 0, and `tank/G^60 + tank/G^42 ≤ tank/G^40`.

Status: definitions; (a)–(d) T1. Locator: OAI26lib, Execute/Represents.lean (Represents, Frame), Execute/Hold.lean (State.Free, Free.available, weight, weight_le, weight_low, State.equity, Seal.Holds, Seal.holds), Execute/Move.lean (Act, act) and Execute/Equity.lean (we_step, post_pot, delta_step, Act.equity).

*Needs:* §§1.1, 1.2, 2.5, 2.7 and 5.13; SimultaneousFeasibilityOfPrices §§1.5, 2.9, 3.11, 3.12 and 5.20.

**Checks.**

- *The decrement of the weight.* weight(0) = L and `weight(l^2) = L − l^4 ≥ L·l/(l + 1)`. The decrement l^2 per fast step is exactly the constant of rebate exchange, `rebate(B, y) ≤ rebate(B, x) + l^2·delta(x, y)`: with a decrement of l instead, the step n′ = n + 1 of (d) would need `rebate_x(b) ≤ rebate_x(a) + l·delta_(w_x)(a, b)`, which rebate exchange does not give when delta > 0. Beyond l^2 steps the weight is no longer bounded below by L/(1 + disc): weight(l^30) = L − l^32 ≤ 0 at the smallest L.

### 5.16 Waypoints and the run

Fix a schedule of r (4.12) with units u, runs, last cargo last, mass and tank.

- *Definition.* `capital = pot(x_0) + mass·burden + tank/G^4`. For naturals i, j, k and a state x, `allowance_x(i, j, k) = capital + i·stride·L·resets(r) − j·stride·target_x(r) + (i + k)·tank/G^40`, and `haze(i, k) = (1 + i + k)·tank/G^60`.
- *Definition.* A *waypoint* (i, j, k, x, c), for naturals i, j, k, a state x and a cargo c: x_0 ≤_((i+k)·T^45) x, a gap of size 0 leads from w_(x_0) to w_x, and x holds c at (k, allowance_x(i, j, k), haze(i, k), i > 0). Here i counts slow units, j fast units and k fast steps.

Statements.

- **(a)** For a cargo c on B with at most T^40 tokens there are a bundle b presenting c through μ (its ports the μ-image of c) and a bundle a free at x_0, of native ports, with `we(a) ≤ 1/T^400` and `equity_(x_0)(0, a, b) ≤ pot(x_0) + Σ_(t∈c) credit(t) + volume(c)/G^57 + 1/T^200`.
- **(b)** (0, 0, 0, x_0, start(u)) is a waypoint.
- **(c)** Let r be a threat. Let (i, j, k, x, c′ + (m·stride)·load_p) be a waypoint with i ≤ u, 0 < m ≤ u (m = 1 if p is slow) and k + (1 if p is fast, 0 if slow) ≤ l^2, and let the cargos before and after the step of p be on B with at most T^40 tokens and volume at most 2·tank. Then some state y gives a waypoint at c′ + (m·stride)·unload_p with the counters after the step: (i + 1, j, k) if p is slow and (i, j + m, k + 1) if p is fast.
- **(d)** If r is a threat, every cargo route start(u) → c with counters (i, j, k), i, j ≤ u and k ≤ l^2, ends at a waypoint (i, j, k, x, c) for some state x.
- **(e)** `allowance_x(u, u, runs) ≤ pot(x_0) + mass·proceeds_x(r) − tank/G^3` for every state x.

Route. (a) Token by token, then subadditivity of delta (SimultaneousFeasibilityOfPrices §5.20(c)). If `credit(t) = G^3·vol(t)`, use the palette's key of rate 0 and cost 0 for t's shape (SimultaneousFeasibilityOfPrices §1.6(c)) through its native supplier port: toll 0, wr 0 and we = dust, and `delta ≤ wr + wr′ + 12·(we + we′)` (as `diff(a, b) ≤ wr a + wr b + we a + we b` for a and b jointly available, the entropy bound of SimultaneousFeasibilityOfPrices §5.18(d)), at most `vol(t) + 13/T^500 + 12·dust` by §2.5(a), times L ≤ G^3. If t = seed(k) with credit cost(key k), use port(t), native with toll cost(key k), and `L·delta(port, port) ≤ L·(vol/G^59 + 1/T^350) ≤ vol/G^57 + 1/T^300`. At most T^40 tokens: `T^40/T^300 ≤ 1/T^200`. (b) (a) at start(u) with §4.12(f) and §5.15(a): the equity is at most `pot(x_0) + mass·burden + tank/G^5 + 2·tank/G^57 + 1/T^200 ≤ capital`, and `1/T^400 ≤ haze(0, 0)`. (c) x is near, as `(i + k)·T^45 ≤ (G^9 + l^2)·T^45 ≤ T^100`. Batch `N = m·stride` copies of the pool p with c′ as padding, where `T^12 ≤ N ≤ G^9·T^12·l ≤ T^30`: by §5.13(d) it acts on the cargos before and after the step, so input and result are in frame, its volume is that of the cargo, at most `2·tank ≤ H/4`, and it is f-covered with `f = N·resets(r) ≥ 0` (slow) or f = 0 (fast). The waypoint gives a free a for the input with `equity_x(k, a, input) ≤ allowance_x(i, j, k)` and `we(a) ≤ haze(i, k) ≤ (1 + G^9 + l^2)·tank/G^60 ≤ tank/G^48`. Act (§5.15(c)) to y, minting t. By §5.15(d): x_0 ≤_((i+k+1)·T^45) y, with a gap of size 0 from w_(x_0) to w_y; one(t) is free at y, of hero ports, with `we(one t) ≤ haze(i, k) + tank/G^60`, the new haze; and with earned = 0 at index k (slow) or `earned = N·target_x(r) ≤ rebate_x(input)` at index k + 1 ≤ l^2 (fast, §5.14(e)), the equity of (one t, result) at y is at most `allowance_x(i, j, k) + L·f − earned + tank/G^40`, which is the allowance at x with the counters after the step (N = stride if p is slow), and that is at most the allowance at y, as `target_y ≤ target_x` (§5.14(b)). §5.15(a) gives the waypoint. (d) Induction on the route, from (b), with (c): a prefix has no larger counters, a fast step has m ≤ u, and every cargo on the way is on B with at most T^30 tokens and volume at most 2·tank (§§4.11(b) and 4.12(f)). (e) Expanding target: `allowance = pot(x_0) + mass·proceeds + tank·(1/G^4 − 1/(2G^2)) + (u + runs)·tank/G^40`, with `u + runs ≤ G^9 + l^2 ≤ G^10` and `1/G^4 + 1/G^30 + 1/G^3 ≤ 1/(2G^2)`.

Status: definitions; (a)–(e) T1. Locator: OAI26lib, Execute/Stock.lean (Wallet.Sound.delta_le, Seal.stock); in Execute, the file of the structure of waypoints (Seal.capital, Seal.allowance, Seal.haze, Seal.allowance_zero, Seal.allowance_mono, Seal.allowance_step, Seal.haze_step, Seal.shortfall, Seal.haze_le); Execute/Run.lean (Seal.run, with its one-step lemma) and Execute/Close.lean (Seal.seed).

*Needs:* §§1.2, 2.5, 2.7, 4.11, 4.12, 5.13, 5.14 and 5.15; SimultaneousFeasibilityOfPrices §§1.6, 3.11, 5.18 and 5.20.

**Checks.**

- *One fast step on the counters.* `allowance_x(i, j + m, k + 1) = allowance_x(i, j, k) − m·stride·target_x(r) + tank/G^40` and `haze(i, k + 1) = haze(i, k) + tank/G^60`: the allowance pays exactly the earned amount `N·target_x(r)` of §5.15(d), with N = m·stride, plus the fee tank/G^40, and a slow step adds `stride·L·resets(r) + tank/G^40`, which is L·f with f = stride·resets(r) plus the same fee.
- *The start.* `allowance_x(0, 0, 0) = capital` for every x, and `haze(0, 0) = tank/G^60 ≥ T^12/G^60 ≥ 1/T^400`, so the stocked bundle of (a) fits the haze of (b).

### 5.17 Redemption, the contradiction and the inventory theorem

Statements.

- **(a)** Let w be a sound wallet, b a bill, a a bundle of W on the source of the product of b's coupons such that a followed by b's target is available in w, and n ≤ l^2. Then `claim_w(b) ≤ claim_w(b retargeted at a) + weight(n)·delta_w(a, target b)`.
- **(b)** Let x be near the seal, with a gap of size 0 from w_(x_0) to w_x, holding c at (n, q, e, true) with n ≤ l^2, and let b be a bill of at most T^50 coupons whose target is in frame with ports the μ-image of c. Then `pot(x_0) + claim_(w_x)(b) − 2 ≤ q`.
- **(c)** Let x be near the seal, N ≤ T^30, and c a cargo on B with at most T^40 tokens and `N·lots ≤ c`. Some bill b of at most T^50 coupons whose target presents c has `N·proceeds_x(r) ≤ claim_(w_x)(b) + volume(c)/G^64 + 1`.
- **(d)** A seal of W for a book B and a threatening play of B cannot both exist.
- **(e)** *The inventory theorem.* For every palette P, every extra E for P and every wallet bank W for (P, E), the contract of (P, E) holds (SimultaneousFeasibilityOfPrices §1.7(h)): for every finite set s of at most M tickets there are a table p and a height function h with Blanket(p), Cap(h) and Holds(E, p, h, q) for every ticket q ∈ s.

Route. (a) Ask substitution (SimultaneousFeasibilityOfPrices §5.19(d)): `ask(a) ≤ ask(t) + diff(a, t) − wr(t) + we(t)` for the target t; so the numerators of the two claims differ by at most `L·(2·diff(a, t) − wr a − wr t + we a + we t) ≤ L·delta(a, t)`, and `L/(1 + disc) ≤ weight(n)` (§5.15(b)), delta ≥ 0. (b) As c is held with the hero clause, the target g of b has a free hero bundle a with `equity_x(n, a, g) ≤ q`. §1.2(h) files b retargeted at a (owned, at most `T^50 ≤ H/2` coupons, available with the dormant target): a state y with w_y = w_x and `pot(y) ≤ pot(x) − claim(b at a) + T^50/T^300`. The seal gives `pot(x_0) ≤ pot(y) + 1`. With (a) and bill(a) ≥ 0, `pot(x_0) + claim(b) ≤ equity_x(n, a, g) + 1 + T^50/T^300 ≤ q + 2`. (c) The batch bill of N copies of the sales of r and of the pad coupon of each token of `c ∸ N·lots` at its masked port (the palette accepts pads of volume at most M, SimultaneousFeasibilityOfPrices §1.6(c)), with at most `N·2T + T^40 ≤ T^50` coupons. §1.2(f), with the fees: `claim ≥ Σ faces − (#coupons·dust + volume(c)/G^64)`. A pad coupon's ask is half the full value, its test reading the whole label or nothing according to the fair bit of the roll (SimultaneousFeasibilityOfPrices §1.6(a)–(b)), so its face is at least `−2L·we ≥ −1/T^400` (SimultaneousFeasibilityOfPrices §5.18(d)); and `T^50·dust + T^40/T^400 ≤ 1`. (d) Take a schedule (§4.12(f)) and run it to a waypoint (u, u, runs, x, last) (§5.16(b), (d)). x is near, as `(u + runs)·T^45 ≤ (G^9 + l^2)·T^45 ≤ T^200`, and holds last with the hero clause in force, as u > 0. (c) with N = mass ≤ T^15 and c = last (on B by §4.11(b), with at most T^30 tokens and `mass·lots ≤ last` by §4.12(f)), and (b) at the index runs ≤ l^2, give `pot(x_0) + mass·proceeds − volume(last)/G^64 − 3 ≤ allowance_x(u, u, runs) ≤ pot(x_0) + mass·proceeds − tank/G^3` (§5.16(e)). As `volume(last) = volume(start(u)) ≤ 2·tank`, this says `tank/G^3 ≤ 3 + 2·tank/G^64`, which is false for tank ≥ T^12. (e) By the reduction to books (SimultaneousFeasibilityOfPrices §4.14(d)) it suffices that every book B is solved. If B is not, SimultaneousFeasibilityOfPrices §4.17(d) gives a threatening play of B, and §2.7(e) a seal of W for B; (d) excludes both.

Status: (a)–(e) T1. Locator: OAI26lib, Execute/Face.lean (ask_pad, face_pad, Bill.recover, Wallet.Sound.batch, Near.collect), Execute/Redeem.lean (Near.redeem), Execute/Close.lean (Seal.deny) and Theorem.lean (Palette.inventory).

*Needs:* §§1.2, 2.5, 2.7, 4.11, 4.12, 5.14, 5.15 and 5.16; SimultaneousFeasibilityOfPrices §§1.6, 1.7, 3.12, 4.14, 4.17, 5.18, 5.19 and 5.20.

**Checks.**

- *An empty extra.* If E(m) is empty for some menu m, the one-ticket set {menu(m)} has no table, since Prices(E, m, p) asks `p ∈ convexHull(E(m)) = ∅`; so the contract of (P, E) fails, and (e) says that no wallet bank for (P, E) exists. The hypothesis of (e) is therefore not automatic; wallet banks are built in SimultaneousFeasibilityOfPricesPartIV from ready expeditions.
- *The final inequality.* At the witness scale, `tank ≥ T^12` with `T = M^J` and `G^3 = 2^92160`, so `tank/G^3 − 2·tank/G^64 ≥ tank/(2G^3)` exceeds 3 by an enormous margin; the contradiction of (d) needs only `tank > 6·G^3`.

**Comparison.** The first fundamental theorem of asset pricing (DiscreteTimeFinance §1.4: on a finite probability space, no arbitrage holds iff an equivalent martingale measure exists, through Stiemke's lemma) has a step of the same shape as the threat of an unsolved book (SimultaneousFeasibilityOfPrices §4.17(d)), which (e) refutes, but (e) is not an instance of it: there is no probability space, filtration or martingale measure; the prices are tables on formal queries; the separation is that of SimultaneousFeasibilityOfPrices §4.16, from the open negative orthant; and the absence of a profitable play is derived from the bank through 1.1–5.16, not assumed. It is compared, not applied.

### Examples

A carry, which costs nothing; the decrement l^2 of the weight against rebate exchange; one fast step on the allowance; an empty extra, which admits no wallet bank.

### Dependencies

5.13 uses §§1.1, 2.5, 2.7 and 4.11 and SimultaneousFeasibilityOfPrices §§1.4, 2.9, 3.11, 4.14, 4.15 and 5.20. 5.14 uses §§1.1, 2.7, 3.8, 3.10, 4.11 and 5.13 and SimultaneousFeasibilityOfPrices §§1.7, 3.12, 4.17, 5.18 and 5.20. 5.15 uses §§1.1, 1.2, 2.5, 2.7 and 5.13 and SimultaneousFeasibilityOfPrices §§1.5, 2.9, 3.11, 3.12 and 5.20. 5.16 uses §§1.2, 2.5, 2.7, 4.11, 4.12, 5.13, 5.14 and 5.15 and SimultaneousFeasibilityOfPrices §§1.6, 3.11, 5.18 and 5.20. 5.17 uses §§1.2, 2.5, 2.7, 4.11, 4.12, 5.14, 5.15 and 5.16 and SimultaneousFeasibilityOfPrices §§1.6, 1.7, 3.12, 4.14, 4.17, 5.18, 5.19 and 5.20.

## Comparison with the manuscript

OAI26TSF states Theorem 9.9 "Simultaneous feasibility" (p. 238, in Section 9.2) and proves it in Section 9.3 (pp. 242–260). The route above differs from that proof in these respects.

1. Theorem 9.9 holds once d is large enough, under hypotheses stated in prose; 5.17(e) holds for every scale and has one hypothesis, a wallet bank, which SimultaneousFeasibilityOfPricesPartIV builds from a ready expedition. The two statements are compared in SimultaneousFeasibilityOfPrices §3.13.
2. The manuscript eliminates the heights by a minimax theorem over balanced weights (Definitions 9.17 and 9.18, pp. 242–243) and Farkas' lemma; here the argument starts from one threatening play (SimultaneousFeasibilityOfPrices §4.17(d)).
3. The manuscript runs periods of geometrically increasing sizes, with ratio 1/(1 − δ); here the fast seed doubles, in at most J stages and at most l^2 fast batches (4.12).
4. Scores (Definition 9.25, p. 249) are kept stable there by a stack of levels and repeated successful openings; here bounded scores settle layer by layer (1.3, 2.5–2.7) into one seal of nearly minimal potential.
5. Marginal values (Definition 9.26, p. 257) are there increments over a random preliminary list (uniform multiplicities of the query types and a random sublist of the rebate batch), averaged over tiers and periods; here pre-quotes are averaged over random warm-ups (3.9, 3.10), with no tier or period.
6. The manuscript closes by its bound for several demands on one input (a hypothesis of Theorem 9.9, p. 241) and by one application of Theorem 8.40 "Successive tests" (p. 196) to the whole history (the conclusion of the proof, pp. 259–260); here the cash law of the bank (SimultaneousFeasibilityOfPrices §3.12(d)) enters only in 1.2(b), and the proof closes by the near-minimality of the seal (5.17(b), (d)).
7. The loss on replacing actual tuples by targets (the discrepancy of Definition 9.23, p. 248) is 5.17(a); the manuscript's count of the coefficient against the discount δ becomes the weight `L − n·l^2 ≥ L/(1 + 1/l)` for n ≤ l^2 (5.15(b)).
8. Tiers and systems are averaged there; here a state has one wallet, and no tier or system occurs in Layers 1–5.
9. Missing copies are zero vectors charged by entropy there; here the start cargo, the deficit included, is stocked at credit G^3·vol, or at the primitive cost of a seed when that is smaller (4.11, 5.16(a)).

## Downstream consumers

- SimultaneousArithmeticRealizationPartV composes the inventory theorem (5.17(e)) with the wallet bank of a ready expedition built by SimultaneousFeasibilityOfPricesPartIV; the result is the realization theorem through which the end goals named in the Summary are reached. In the source collection this is the one application of the inventory theorem (OAI26lib, lean/OAI/NumberTheory/EllipticRank/Gate/Curtain.lean and Gate/Audience.lean).

## Scope and ownership

This roadmap owns: plenty ports, preservation and gaps between wallets (1.1); claims, bids, owned bills, states of a wallet bank, their potential, forward balls, walks, filing, batches and the void bill (1.2); settling of a bounded score, with its general form on graded relations (1.3); peeling inside a ball (1.4); witnesses, readiness, values, calm probes and towers (2.5); tasks, feeding, print blocks, certified stamps and the minting of one layer (2.6); trimmed cabinets, the basic mask, splicing, seals and near states, with the theorem that every wallet bank has a seal for every book (2.7); alignment, pre-tables, pre-quotes and warm-ups (3.8); smoothing windows, with their general form (3.9); generators, scenes, fares, rays and the heated table (3.10); cargos, cargo routes, delivery, credit, the deficit and the burden, with the catalyst in its general form (4.11); seeds, gains, injections, dues and schedules (4.12); instructions, fusion, priced and covered instructions, carries, charges and batches (5.13); faces, proceeds, targets, rows and fast payoffs (5.14); free bundles, weights, equity, holdings and acts (5.15); waypoints and the run of a schedule (5.16); and redemption, the theorem that a seal and a threat exclude each other, and the inventory theorem (5.17).

It leaves to named roadmaps:

- to SimultaneousFeasibilityOfPrices the vocabulary listed in the Conventions, the threat of an unsolved book (its 4.17(d)), the reduction to books (its 4.14(d)) and the price lemmas at a sound wallet (its 5.18–5.20); its 3.13 recalls the inventory theorem, which is stated and proved here;
- to SimultaneousFeasibilityOfPricesPartIII the expeditions, their stages and laws, and readiness of an expedition; to SimultaneousFeasibilityOfPricesPartIV the construction of the wallet bank of a ready expedition;
- to SimultaneousArithmeticRealizationPartV the composition of the inventory theorem with that construction.

The bank of a ready expedition is stated for an expedition in an environment, and an environment, in the sense of the ActivationOfProjectedProducts family, carries a number field; no statement of this roadmap involves one, and the inventory theorem holds for every palette, extra and wallet bank, whatever their origin.

The manuscript's own route to Theorem 9.9 (minimax over balanced weights with Farkas' lemma, periods of geometric sizes, scores kept by stacks of levels, averages over tiers) is compared above and not treated. The first fundamental theorem of asset pricing is DiscreteTimeFinance's, compared after 5.17 and not used.

## Exact supplier contracts

### From Mathlib

- `Finset.expect` (the uniform average 𝔼 over a finite type), with `Finset.expect_product`, `Finset.abs_expect_le` and `Finset.expect_sub_distrib`, in 3.9 and 3.10.
- `Finset.sum_range_sub` (telescoping sums), in the shift and telescope steps of 3.9.
- `Finset.sum_le_card_nsmul` and `Finset.abs_sum_le_sum_abs`, in 2.5(c).
- `exists_lt_of_csInf_lt` and `csInf_le` (infima of sets of reals bounded below), in 1.2(e).
- Multisets with their truncated subtraction: `Multiset.count_sub`, `Multiset.card_nsmul`, `Multiset.induction`, `le_tsub_add` and `tsub_le_self`, in 3.9, 4.11 and 4.12.
- `convexHull`, through the clause of Prices used in the Check of 5.17.

### From Tau Ceti

Nothing is used from the pinned Tau Ceti. `LowerSemicontinuous.exists_add_mul_dist_le_and_lt_add_mul_dist` (TauCeti/Topology/MetricSpace/Ekeland.lean, Ekeland's variational principle) is compared with 1.3(b).

### From TauCetiRoadmap.SimultaneousFeasibilityOfPrices

- 1.2: tokens, forks, their children and depth; a split's kernel and image together carry the volume of its input.
- 1.4: blocks, juxtaposition, products and copies; bundles, fusion and stubs; full, diff, proj, rebate, minusK and minusI.
- 1.5: the scale and its consequences.
- 1.6: rolls with their fair bit (a); coupons, pads and ask (b); palettes, with accepted pads of volume at most M, keys of rate and cost 0 for every shape of volume at most M, rates and costs in [0, M^4] and Σ wt ≤ l (c).
- 1.7: good tokens, menus and extras (a); Blanket (b); Prices, with its convex-hull clause (c); Cut (d); trades, payoffs and payouts (e); Cap (f); joints and Adds (g); tickets and the contract (h).
- 2.8: counting slots and bags (a); bounds on good forks, lots and trades (d).
- 2.9: Same blocks (b), piles (c), the blocks of bundles (e) and rewiring (f).
- 3.11: stamps, ports, supply, native and hero ports, tolls and bills of lots, masks (a); wallets, bills, needs and availability, cold values (b); Move, Mint, warm-ups and masked quotes (c); the calculus of availability (d).
- 3.12: blueprints, loss and fines (a); Production (b); Execution (c); the twelve laws of soundness, among them spent, ink, invariant, core, noop, rate, cap, diag, cash and honors (d); wallet banks with start, sound, peel, produce and execute (e).
- 4.14: cabinets, books, visible tokens and known forks (a); Quoted and Solved (b); the reduction to books (d).
- 4.15: Small and probes (a); atoms, at most M^3 at each mode, every one a probe, with small products (b).
- 4.17: debts and excess (a); blending and averages of points of a convex set (b); baskets, pools, bulk with 1 ≤ bulk ≤ T^2, plays and threats (c); the threat of an unsolved book (d).
- 5.18: zero cost of nil and equal costs of Same blocks (a); cold subadditivity and the comparison principle (b); the blank law (c); taps, the bound of full by wr and we and the rate range (d); the marginal law (e); nonnegativity and additivity of werr, toll, bill, wr and we, with bill(l) ≤ size(l)·M^4 (f).
- 5.19: asks: substitution and subadditivity over products (d).
- 5.20: delta and risk (a); delta ≥ 0, nonnegative rebates and rebate exchange (b); subadditivity over fusion and the bound for stubs (c); the bound on delta of an execution (d).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math, commit 25d68c0; machine-written, not refereed). Cited: Theorem 8.40 (p. 196); Section 9.2 with Theorem 9.9 (pp. 237–238) and the hypothesis on several demands on one input (p. 241); Section 9.3 (pp. 242–260) with Definitions 9.17 (p. 242), 9.18 (p. 243), 9.23 (p. 248), 9.25 (p. 249) and 9.26 (p. 257); Definition 8.3 (p. 168), in the Conventions.
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints (repository openai/math, commit 25d68c0, folder lean/OAI/NumberTheory/EllipticRank/Inv; machine-written, not refereed). Restated: Lock.lean and the files of Lock (Layers 1–2), Quote/Aligned, Masking, Mapped, Pre, Smooth, Window and Heat (Layer 3), the files of Route (Layer 4), the files of Execute (1.2 and Layer 5) and Theorem.lean (5.17(e)).
