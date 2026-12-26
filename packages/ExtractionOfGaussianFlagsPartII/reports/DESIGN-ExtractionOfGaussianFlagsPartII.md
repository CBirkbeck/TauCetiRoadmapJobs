# Design report: DESIGN-ExtractionOfGaussianFlagsPartII

## What the design covers

`packages/ExtractionOfGaussianFlagsPartII/design/README.md` designs Part II of the six-part family ExtractionOfGaussianFlags in five layers and 27 sections (50 Checks), with `design/plan.json` the same plan as data (validator: no problems; summary "5 layers, 27 targets, 50 tests, 0 gaps").

- **Ids.** Section k.N carries the filed number N (triage C1): 1.1–1.2, 2.3–2.8, 3.9–3.11, 4.12–4.15, 5.16–5.26, every clause letter kept, so the consumers' citations (Part III §§2(d), 15(c); Part IV §§11, 15(c), 15(d), 26(c)) are §§1.2(d), 4.15(c), 3.11, 4.15(d), 5.26(c). Two added units: clause 3.11(a) (triage G1) and section 4.27 (triage G2).
- **Layer 1** (1.1–1.2): the comparisons of ledgerD, iterCap, shelf, Q_i, Slack_i, Cloud_i that the routes use, and descent/selection over G-moderate ranges.
- **Layer 2** (2.3–2.8): tolls, joins of tight sectors and legality of pass; focus onto stacks; lists and bills; reading/encoding integral flags; weaves and merges; the bill of a merge.
- **Layer 3** (3.9–3.11): braided maps and execution of list programs; accumulation; exact prefix sums along any vertical arrow from a depth complete object (3.11(a)) and Writes for equipped objects (3.11(b)).
- **Layer 4** (4.12–4.15, 4.27): rounded merges; coins and trails; typical seeds, safe trails and the ensemble; consensus and Gossip; consensus in a pseudometric space with midpoints (statable at the pins).
- **Layer 5** (5.16–5.26): mass and flow; forest; guard; load, tariff and plateaus; existence of a plateau; near pairs and energy; three-cell protocol; drop of capacity; window and image; length and cut-logic rules; carrying flags and Carries.
- **Summary end goal.** The filed "Why it matters" opens with the end goals ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness; the Summary names them first, with the chain through the extraction theorem (ExtractionOfGaussianFlags, applied by VerticalFluxReduction as ExtractionOfGaussianFlags's own Summary says), ExtractionOfGaussianFlagsPartIV, ExtractionOfGaussianFlagsPartIII and ExtractionOfGaussianFlagsPartVI.
- **sources.toml.** The two existing keys OAI26TSF and OAI26lib are kept; their `cited_for` now uses the README ids, and the OAI26lib version note records the 47 library files read. No key added. `sources check`: 0 problems.

## State of the suppliers at writing

| Supplier | Where its text is | Ids cited here | Checked |
| --- | --- | --- | --- |
| ExtractionOfGaussianFlags (Part I) | board design submission, board PR 46346 at 9e7825a (not yet accepted, not in ORDER.txt) | §§2.3(a)–(d), 2.4, 2.5(a)–(b), 2.7(c)–(e), Conventions (constants, (C2), (C4)) | every cited clause read at that head; its numbering table maps the family's §§3, 4, 5, 7 to 2.3, 2.4, 2.5, 2.7 |
| HyperfiniteLengthCategories | accepted board design (ORDER line 529) | §§2.5, 3.8, 4.9, 4.10(b), 4.11 (4.13 in a Check) | read on board main |
| HyperfiniteLengthCategoriesPartII | accepted board design (ORDER 527) | §§1.1, 1.2, 2.6, 2.7, 3.8, 4.10–4.13, 5.14 | read; clauses 1.2(b)–(d), 2.6(a)–(b), 2.7(b), (d), 3.8(a), (e), (f), 4.10(b), (d), 4.11(d), 4.12(a)–(d), 4.13(b), (c), (e), 5.14(b)–(d) checked |
| HyperfiniteLengthCategoriesPartIII | accepted board design (ORDER 530) | §§2.4, 2.7, 2.8, 3.9, 3.13, 3.14, 4.15, 4.16 | read; 2.7(a), (d), 2.8(a)–(b), 3.9(c), 3.14(b), 4.16(d) checked |
| HyperfiniteLengthCategoriesPartIV | accepted board design (ORDER 531) | §§1.2–1.4, 3.8, 3.9, 3.11 | read; 1.4(d), 3.8(d), 3.11(a) checked |
| HyperfiniteLengthCategoriesPartVI | accepted board design (ORDER 533) | §§4.12–4.14 (2.6(d), 4.13(b)–(c) compared) | read; 4.12(a)–(d), 4.13(a), 4.14(a) checked |
| GlobalAndLocalRegisters | open roadmap PR #9167 (head 7c69287 per the section check; ORDER 624) | §4.11 | read at the head; `roadmaps overlaps GlobalAndLocalRegisters`: no open PR drops or changes it |

The merge-order check places this roadmap after GlobalAndLocalRegisters; Part I is not in ORDER.txt yet, and this roadmap must follow it (the triage's merge note: after Part I, the HLC parts and GLR; before Parts III and IV).

## Adversarial mathematics pass

One row per statement (key clauses split). card(I) stands for internal cardinality and abs(x) for the absolute value, to keep the table's columns.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: ≲ in R_G is ≤ | x ≠ y in R_G | HyperfiniteLengthCategoriesPartII §2.6(a): val x − val y is not tiny when x ≠ y, so val max(x − y, 0) G-tiny forces x ≤ y | consistent | none |
| Conventions: two forms of the leakage | two distinct lines ℓ₁, ℓ₂ of a plane | dim ℓ₁ − dim(ℓ₁ ⊓ ℓ₂) = 1 − 0 = 1; dim(ℓ₁ ⊔ ℓ₂) − dim ℓ₂ = 2 − 1 = 1 | equal | none |
| Conventions: through(a, b) | a = l, b = h ⊔ l | (l.hi, h.lo ⊔ l.lo ⊔ l.hi) = (l.hi, h.lo ⊔ l.hi), dim obj = D(h.lo, l.hi) | as 5.24(a) states | none |
| 1.1(a) | i = 680000000 vs 0; Q_0 vs Q_K | Slack_680000000 ≤ Slack_0 = Q_K; Q increasing | holds | none |
| 1.1(b) | n standard | 1 ≺_(Q_K) Cloud_i for every i: Cloud_685000000 > Q_K^(n+1) ≥ Q_K^n + 1 | holds | none |
| 1.1(c) | wrong direction of the index; index 0 | Cloud_680000000 > Cloud_685000000^c (1 ≺_(Cloud_j) Cloud_i for i < j); iterCap·Slack_680000000 = Slack_680000000² ≤ Slack_600000000; Cloud_0 above the horizon | holds for indices > 0; the increasing reading makes (c) false | Checks added (directions, index 0) |
| 1.1(d) | n standard | Slack_680000000 > Q_509999999^m for all m, and Q_0, Q_509999900 ≤ Q_509999999 | holds | none |
| 1.1(e) | n = 0 and n = 21 | log 2 ≤ log Q_(K+1); 2^21 = 2097152 ≥ 2·10^6 is what 5.19(a) needs, and 2^n·log Q_(K+1) < (log Q_(K+1))² < Q_0 | holds | none |
| 1.1(f) | T = QS_100 and T = QS_509999900 | QS_509999900 < QS_K = ledgerD ≤ G; Q_0 ≤ Q_100 ≼ v(QS_100) | holds at both ends | none |
| 1.1(g) | G < H; G = H | v(H) > v(G)^n gives 1/v(H) < v(G)^(−n); at G = H, 1/v(H) is not H-tiny | hypothesis G < H needed | none |
| 1.2(a) | n = 0; family "0 at standard i, 1 otherwise"; n = ⌈v(H)⌉ with f(i) = res_H(min(i, n)/n) | n = 0: f(0) ≲ f(0); illegal family: steps 0, f(n) − f(0) = 1; non-moderate n: steps res_H(1/n) with G-tiny value, f(n) − f(0) = 1 | legality and moderateness both needed | two Checks added |
| 1.2(b) | I empty | no selection into an empty type | nonemptiness needed, stated | none |
| 1.2(c) | n = 0 | conclusion is the hypothesis f(0, ·) ≲ 0 | holds | none |
| 1.2(d) | f(t, j) = res_G(min(t, n))·r, a = 0 | equality in hypotheses and conclusion | sharp | Check added |
| 2.3(a) toll subadditivity | slack(x) = slack(y) = 0, slack(x ⊓ y) = −ε, slack(x ⊔ y) = ε, ε > 0 G-tiny (submodular: −ε + ε ≤ 0) | toll(x ⊓ y) + toll(x ⊔ y) = 0 + ε; toll x + toll y = 0 | exact ≤ fails by ε, ≲ holds: the relation must be ≲ | none (statement has ≲) |
| 2.3(a) tightness by toll | slack x = −ε | toll x = 0, val slack x = −ε G-tiny | both readings agree | none |
| 2.3(b) | identity arrow (pass(u, u) = u) | pass(south) = pass(⊥, ⊥) = ⊥, pass(north) = ⊤ | holds | none |
| 2.3(c) | pair(⊤, ⊥); illegal family | (⊤ ⊓ ⊥, ⊥) = (⊥, ⊥); ⋁ of an illegal family is ⊤ (junk) | universal property needs legality, stated | Check added |
| 2.3(d) | I empty | join = pair(⊥, ⊥) = (⊥, ⊥), not ≥ south when south ≠ (⊥, ⊥) | nonemptiness needed, stated | Check added |
| 2.4(a) | a = south, b = north; a = b = north | the bound axiom itself; D(north.lo, north.hi) = 0 | holds | none |
| 2.4(b) | s = (u, u) (zero object W) | l = u′, u = l: no window (gap 0 is D-tiny), P vacuous | holds | none |
| 2.4(c) | I a point | O is a stack of O (ExtractionOfGaussianFlags §2.4 Checks) | holds | none |
| 2.5(b)–(c) | nil; i ≤ 0; the identity-arrow list with (⊥, ⊤) at N + 1 | bill(nil, i) = res_H(min(i, N))·toll(south); bill(x, i) = 0 for i ≤ 0; bill(x, N + 1) = 0 although x(N + 1) has slack dim V | n ≤ N needed in (c) | two Checks added |
| 2.6 | nil at (0, 0); shifted offset; n = N = 1 | pass nil(0) = ⊤ = 0_0, pass nil(1) = ⊥ = 0_1; offset a + i − 1 would read const_1; form(1, z) = north, (z_1 ⊓ north) ⊔ south, south at 0, 1, 2 | convention pinned | two Checks added |
| 2.6(c) | a not G-moderate | HyperfiniteLengthCategoriesPartVI §4.12(a) needs a ≤ b moderate | hypothesis needed, stated | none |
| 2.7 | x = y north at i ≤ 1 (const_1); m = 0 | merge(x, x)(k) = x(k) ⊔ x(k − 1) = x(k − 1), reads const_2; merge(nil, y) = y | 1 + 1 = 2, 0 + Y = Y | two Checks added |
| 2.8 | m = 0 | both sides bill(y, n) | holds; ≲ needed for the reason of 2.3(a) | Check added |
| 3.9 | d = 0; table (⊤ at off, ⊥ at on) | run is y(0) = x; gath gives (⊥, ⊥) | holds | two Checks added |
| 3.10 | m = 0; len = 0 | y(t, i) = nil; only y(0) = nil | holds | Check added |
| 3.11 | F = const_r; l = 0; r = 0 | X(i, t) = const_(tr), const_(lr) at t = l (box attained for dim O > 0); l = 0: X(i, 0) = 0; r = 0: F = const_0, X = 0 | holds | two Checks added |
| 3.11(a) generality | the route with a general arrow | uses only ontoness of pass (2.6(e)), closure of tight sectors (2.3(d)) and depth completeness; neither bound nor width enters | holds at every control scale | added (triage G1) |
| 4.12(c) | X = const_0 (nil), Y = const_1, m = 1, a = 0, b = 0 and b = 1 | merge = y reads const_1; roundMerge(·, ·, 0) reads const_0, roundMerge(·, ·, 1) reads const_1; d to const_(1/2) is (1/2)·√(dim O) | within √(dim O) | Check added |
| 4.12(b) | b = 0, b = 1 | {2j + 2 − b, 2j + 1 + b} = {2j + 2, 2j + 1} and {2j + 1, 2j + 2} | identity holds | none |
| 4.13(a) | n = 2: keep_1(1, 1); keep_0 ∘ flip_0 at (1, 0); n = 0 | (1, 0); (0, 0) = keep_0(1, 0); one coin, bit ≡ 0; card(Coins(n)) = 2^n ≤ e^n ≤ Cloud_680000000 for n ≤ iterCap | holds | two Checks added |
| 4.14(a) | S = [2], f = (1, −1); f constant in s | avg = 0 but ok must be everywhere on a small S and f(i, 0) = 1; constant f: ok true | f ≥ 0 needed | two Checks added |
| 4.14(c) | avg r = 0 | avg d ≤ √(dim O) + max(M − √(dim O), 0)·0 | bound as stated | none |
| 4.15(a) | X = A = B = const_0, Y = const_2 | left √(dim O), right (0 + 2√(dim O))/2 | equality: sharp | Check added |
| 4.15(b) | S a point; the bound | factor 1; 2res(n)r + r + 2res(n)r = (1 + 4res(n))r | holds | Check added |
| 4.15(c)–(d) | n = 0; the mesh m = ⌈val(1 + (r + s)/ε)⌉ | Y = X; m ≥ (r + s)/ε gives res(1/m)(r + s) ≤ ε; the step at t = 0 is ≤ r + (s + s)/2 = r + s | holds | Check added (n = 0) |
| 4.27 | ℝ with S = {1, …, 10}, Y(1, ·, s) = 10 at s = 1 else 0; S a point; d ≥ 0 | r = 1; g(1, ·, 1) = 9, g(1, ·, s) = 1 otherwise; σ error 0 ≤ 5; common seed error 10 > 5; bound (4t + 3)r ≤ (4n + 1)r for t ≤ n − 1; 0 = d(x, x) ≤ 2d(x, y) | holds; one history is no substitute | added (triage G2), three Checks |
| 5.16 | identity arrow, h = (u, u), l = (w, w); reversed raw; dim O = 0 | flow = D(u, w)/dim O ≥ (dim u − dim w)/dim O, equality iff w ≤ u; D(w, u) = 0 for w < u while the mass gap is positive; every mass 0 | flow bound holds; direction pinned; mass(north) = 1 needs dim O > 0, stated | three Checks added |
| 5.17 | code counts; one token | card(K_d) = 2^(2^(d+1) − 1)·card(J)^(2^d): 2card(J), 8card(J)², 2^63·card(J)^32; depth-1 moves x, t, x ⊓ t, x ⊔ t | K small at shelf; card(Script) ≤ exp(iterCap·Slack_680000000) ≤ Cloud_600000000 | two Checks added |
| 5.18 | depths 4, 5, 8; no clip | 2^4/1000 = 0.016 < 1; 2^5/1000 = 0.032 ≤ 0.25 < 0.256 = 2^8/1000; unclipped κ is 0 on nodes of non-moderate slack/η | depth 5 and threshold 1/4 consistent; clip needed | two Checks added |
| 5.19(a) | tariff at 0, 1/1000, 2, 5; logF(−3); fineRate | 0, 0.004999·fR, 6fR, 0; tariff(x) − fR·x = fR·x(4 − x) ≥ 0 exactly on [0, 4]; logF(−3) = 0; fR = res(Q_0)/100 ≥ 1 | the [0, 2] bound holds (inside [0, 4]) | three Checks added |
| 5.19(c) | time iterCap | nodeBill = res(iterCap)·fR/res(iterCap) = fR | nodeBill < fR excludes exactly the cap | Check added |
| 5.20 | roots n₀, d₀; the minimiser | p = 0, q = 0, bills 0, score = load(flow(north, south)) < fR/10^4; fR·p ≤ tariff(p) ≤ score gives p < 10^(−4) ≤ 1/1000 | holds | Check added |
| 5.21(a), (c) | κ ≥ 0, high, low ≤ 1/1000; tariff identity | mass h ≥ 0.999, mass l ≤ 0.001, F ≥ 0.998; tariff(y) − tariff(x) = fR(y − x)(5 − x − y), slope(x)(y − x) = fR(y − x)(5 − 2x), difference fR(y − x)² | holds exactly | two Checks added |
| 5.22 | three lines of a plane | masses 0 + 1/2 + 1 = 3/2 = 1/2 + 1/2 + 1/2; right side B/2 + 6·rent | identity (iv) holds; protocol informative only for tiny masses | Check added |
| 5.23 | F = 1/2 and F = 0.998 | coef = 3 and 1 + 1/0.998 ≈ 2.002; coef·B ≤ 15fR = 0.15·res(Q_0) | holds | Check added |
| 5.24 | south, north; variant down((h ⊔ x).lo) | image(south) = ⊥, image(north) = ⊤; variant sends south to down(h.lo) = ⊤ | definition pinned | Check added |
| 5.25(c) | x = 1, y = −1, z = 1; lines of a plane | (x + y)/z = 0 tiny, x/z = 1 not; apart(ℓ₁, ℓ₂) = 0, apart(ℓ₁, ℓ₁) = 2 | x, y ≥ 0 needed, stated | two Checks added |
| 5.26 | I empty; a = −r | tiles south, north: plateau and window exist; −r is H-moderate as ledgerD ≤ G ≤ H | holds | Check added |

Context (step 2): every statement that needs D = ledgerD (5.18(c)–5.26), G < H (5.18(b), 5.20, 5.26), dim O not ledgerD-tiny (5.19(b), 5.20, 5.26), depth completeness (3.9–3.11, 4.13–4.15, 5.17, 5.20, 5.26) or nonemptiness (1.2(b), 2.3(d), 4.14, 4.27, 5.17–5.18) has it in its own sentence or in the opening sentence of its section. Generality (step 3): the general forms the sources support are stated (3.11(a) at any control scale; 4.27 over any linearly ordered field and any index type); the filed forms stay targets beside them. Duplication by object (step 9): tight sectors, tolls, lists, merges, braided maps, trails, Gossip, forests, guards, plateaus and the window occur in no roadmap on main and no open roadmap PR (searches below); the closure of tight sectors is ExtractionOfGaussianFlags §2.3(d) and is cited; Busemann convexity and the submodular minimisers are in Tau Ceti and are compared, the flag forms not being instances.

## Notions moved down from later roadmaps

None. Every notion this roadmap needs is in Mathlib, in an earlier family supplier (ExtractionOfGaussianFlags, HyperfiniteLengthCategories and its Parts II, III, IV and VI, GlobalAndLocalRegisters), or is stated here.

## Proposed Part IIs

None. The design stops where the filed text stops (Carries, 5.26(c)).

## Gaps

None: `plan.json` has `"gaps": []`. No supplier addition is requested; the filed text asks for none and the routes found none missing. The closure of tight sectors under ⊓ and ⊔ that the filed §3(a) states is already ExtractionOfGaussianFlags §2.3(d) (a clause Part I's design adds) and is cited there.

## Ownership and overlaps

- **Ownership by object.** `roadmaps grep -i` over main and the open roadmap PRs at their heads for "tight sector", "Writes(O", "seed per": no match; "Gossip": only MetricPoincareInequalities (#8467) and SamplingFromExpandingNetsPartII (#9109), which mention the gossip runs of SamplingFromExpandingNets §2.15(a), a different object (exact midpoint casts along nets), now named apart in the Conventions; "Carries", "plateau", "prefix sum", "vertical arrow", "toll(": other senses only (incompressible flows, Denjoy plateaus, prefix sums of sequences, infinity categories, PressureLawsAndTaggedPackets' toll(A, B; z)); "depth complete": only GlobalAndLocalRegisters §4.11, the supplier; "consensus", "midpoint recursion": MetricPoincareInequalities §2.7(d) and SamplingFromExpandingNets §§2.14(a), 2.15(d), whose statements differ (compared in 4.15). The triage's searches of the board's targets and designs (its report, "Consolidation" and "Searches") found no other owner; the only family part that plans these objects is this one.
- **Open pull requests.** The 155 listed in `scratch/open-pull-requests.md` were covered by the `roadmaps grep` runs above (which read every open roadmap PR at its head). No `scratch/overlaps.md` was provided. `roadmaps overlaps ExtractionOfGaussianFlagsPartII` answers that no roadmap of that name is on main or in an open PR (a design-stage name); `roadmaps overlaps GlobalAndLocalRegisters`, the one cited supplier with an open PR, reports no open PR that changes it or drops an id, and no id only an open revision defines.
- **Second copies.** None: this roadmap is on no branch of the content repository.
- **Fully qualified names.** The README gives no own declaration a backticked name; the only backticked names are Mathlib and Tau Ceti declarations, each read at the pin.
- **Roadmaps never to cite as suppliers.** None of them is cited.

## Sources

- **OAI26TSF** (author-page, certified; same key and sha256 as the family's other packages). The locators were rechecked in the extraction: §13 at line 17357 (p. 348), Theorem 13.5 at line 17455 (p. 350), Definition 13.6 at line 17500 (p. 351), §13.2.3 at line 17761 and the common coin at line 17773 (p. 356), the paragraph on repeated midpoint averages at line 17846 and the zero-score replacement at line 17861 (p. 358), §13.2.8 at line 18703, Definition 13.15 at line 18712, direct decompositions at line 18728 and varying the endpoints at line 18737 (p. 375), the potential at lines 18769 and 18779 (p. 376), comparing costs at line 18800 (p. 377); the page markers 348, 350, 351, 356, 358, 375, 376, 377 begin at lines 17322, 17421, 17480, 17734, 17841, 18687, 18741, 18793, and the printed page numbers equal the page positions (triage's running-head check). It is a comparison only.
- **OAI26lib** (author-page, certified). Every library file a section names was read at commit 25d68c0: 22 were already cached; 25 were fetched through the sources service into scratch manifests (not recorded, same key): DAG/{Step, Coins, List, Bill, Form, Decode, Encode, Braid, Execute, Prefix, Run, Trim, Mean, Time}, Transport/{Paths, Potential, Log, Descent, Spell, Cheap, Orbit, Reading, Tiny, Clean}, Bad, FlagTransfer. DAG/List and Transport/Potential first returned HTTP 503 ("network trouble") and were fetched on retry. Every declaration named on a Locator line exists in its file (the declaration index is in the scratch notes); no file contains `sorry`, an axiom or `native_decide`.
- **Sources not read:** none. No `needs-references.toml` was written.
- **Statements new with the source collection.** The References hold only the collection (OAI26TSF and OAI26lib). The constructions of 2.3–2.8, 3.9–3.11, 4.12–4.15 and 5.16–5.26 (tolls and joins of tight sectors, lists and bills, gates, forms, weaves and merges, braided maps and list programs, rounded merges and coin trails, typical seeds and ensembles, Gossip, forests of shallow moves, guards, plateaus, near pairs, the energy, the three-cell protocol, the window and image of a plateau, and the carrying of flags) are the collection's own and new with it, as the filed text says; 1.1–1.2 are routine consequences of HyperfiniteLengthCategoriesPartII. The background facts the routes use are cited to their owners: submodular minimisers (GraphConnectivityAndFlows §4.1, `TauCeti.IsSubmodular.isSublattice_minimizers`, compared), Busemann convexity (CATZeroSpaces §2.1, which cites Sturm; compared), log t ≤ t − 1 (Mathlib `Real.log_le_sub_one_of_pos`), the triangle inequality and the laws of residue sums (HyperfiniteLengthCategoriesPartII). The step of 4.14(a) that the filing called Markov's inequality is written as the pointwise inequality c·[z > c] ≤ z, which needs no citation. 4.27 is written here; it is the finite-average form of 4.15(b), and no claim about its novelty in the literature is made.

## Checks run

- **Dependency check** (`gate --candidate … --only ExtractionOfGaussianFlagsPartII`), final README:

```
candidate: ExtractionOfGaussianFlagsPartII is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 802 edges, 0 problem(s)
```

  No UPWARD, CYCLE or `moved:` line. The check does not know ExtractionOfGaussianFlags (not in ORDER.txt); this roadmap must come after it when Part I's design is accepted.

- **Section check** (`gate --sections …`), final README: 73 findings, all of the form "UNRESOLVED: … <Supplier> §<id>: no roadmap has that name", for the six family suppliers that are board designs only (ExtractionOfGaussianFlags 16, HyperfiniteLengthCategoriesPartII 25, HyperfiniteLengthCategoriesPartIII 12, HyperfiniteLengthCategoriesPartVI 9, HyperfiniteLengthCategoriesPartIV 6, HyperfiniteLengthCategories 5); GlobalAndLocalRegisters was read at its PR head (#9167 at 7c69287) and resolved. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. These lines are sequencing, not defects of the README: the suppliers have no roadmap folder yet. Proof: a scratch clone of content main ef0d3d9e9 with the six suppliers' design READMEs (board main for the HLC parts; board PR 46346 at 9e7825a for Part I, `cmp`-identical to the copy read) and GlobalAndLocalRegisters at its PR head written into their folders gives `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`; the negative control (the Needs line of 1.2 with §3.8 changed to §3.97) gives exactly `UNRESOLVED: …README.md:87: HyperfiniteLengthCategoriesPartII §3.97: not in the README`. The supplier citations are kept signed on the Needs lines (not moved to the Dependencies paragraphs). The lines, by README line and citation, are listed at the end of this report.
- **Citation resolver** (`roadmaps resolve`): the only leads are the six board-only family names (no roadmap on main or in an open PR); no Lean name found nowhere.
- **Worker checks run locally:** `design.validate_plan` → `[]`, `design_summary` → "5 layers, 27 targets, 50 tests, 0 gaps"; `depgraph.sign_problems` (known names = ORDER.txt, content folders and ExtractionOfGaussianFlags) → 0; the README scans of `gates.scan_*` → all ok (scan_no_imports concerns Lean files only); `gates.manifest_text_problems` on `sources.toml` → `[]`; `sources check` → 0 problems.

## Filed text

The filed text is one target (board issue #42164) with 26 numbered sections. Common to every row: the citations of the family follow the names' own ids (Part I §§3, 4, 5, 7 → ExtractionOfGaussianFlags §§2.3, 2.4, 2.5, 2.7; HLC n §k → the section with minor id k of that Part; GLR §11 → GlobalAndLocalRegisters §4.11), the manuscript is cited by printed page instead of lines of build/main.tex (triage C5), the "Difference", "Manuscript" and "Classification" lines are carried as Comparison paragraphs, the "Source" lines as Locator lines (file and declarations, not line ranges), and the status T1 with "proved in the collection's Lean development" is carried as filed.

| Filed | Here | Status |
| --- | --- | --- |
| §1 Named sizes | 1.1 | reworded; every clause (a)–(g) kept. The route names the first comparison of (a) and the last clause of (c) as the facts (C2) and (C4) of ExtractionOfGaussianFlags's Conventions at these indices (triage C3); the statements stay. |
| §2 Descent | 1.2 | reworded |
| §3 Tolls, tight sectors, joins | 2.3 | reworded; the closure of tight sectors in (a) cited: ExtractionOfGaussianFlags §2.3(d) (Part I states it, with the same route). The Classification is the Comparison; GraphConnectivityAndFlows §4.1, which the filed Needs line lists, is carried in the Comparison and not on the Needs line, since the route does not apply it (triage C6: the quotient of R_H by the G-tiny elements carries no library structure). |
| §4 Focus onto stacks | 2.4 | reworded |
| §5 Lists and their bill | 2.5 | reworded |
| §6 Reading and encoding integral flags | 2.6 | reworded |
| §7 Weaves, merges and flag addition | 2.7 | reworded; the Difference line reworded as triage C4 asks: a merge of clean lists is clean by 2.3(d), and 2.8 is what keeps G-moderately many merges clean. |
| §8 The bill of a merge | 2.8 | same statement; a Comparison with the Lovász extension along chains (by title) added. |
| §9 Braided programs; execution | 3.9 | reworded |
| §10 Accumulation | 3.10 | reworded |
| §11 Exact prefix sums | 3.11(b) | reworded; the general form 3.11(a) stands beside it (triage G1), and 3.11(b) is said to follow from it through 2.4(c). |
| §12 Rounded midpoint merges | 4.12 | reworded |
| §13 Coins and trails | 4.13 | reworded |
| §14 Typical seeds, safe trails, ensemble | 4.14 | reworded; the step the filing calls Markov's inequality is written as the pointwise inequality it uses. |
| §15 Consensus and Gossip | 4.15 | reworded; the Classification is the Comparison; the definition of Gossip (c) as filed. |
| §16 Mass and flow | 5.16 | reworded; mass is called the arrow mass in prose (triage C8). |
| §17 Shallow moves and the forest | 5.17 | reworded |
| §18 The guard | 5.18 | reworded; the guard's map is written κ instead of c (the letter c is the third label of 5.22–5.25). |
| §19 Load, tariff and plateaus | 5.19 | reworded; the charge written κ; the bill of a node written nodeBill (triage C8). |
| §20 Existence of a plateau | 5.20 | reworded |
| §21 Near pairs, labels, energy | 5.21 | reworded; Q written Qfee and excess written pexcess (triage C8). |
| §22 The three-cell protocol | 5.22 | reworded (pexcess for excess) |
| §23 The drop of capacity | 5.23 | reworded |
| §24 The window of a plateau | 5.24 | reworded |
| §25 Length and cut-logic rules | 5.25 | reworded |
| §26 Carrying flags | 5.26 | reworded |

The unnumbered parts: the Scope paragraph is the Summary and "How to read the build" (the end goal of "Why it matters" leads the Summary); "What the statuses mean" is the Conventions bullet on statuses; "Owned elsewhere and not restated" is "Scope and ownership" and the supplier contracts; "Notation and conventions" is the Conventions (the arrow, ≲, x/0 = 0, sizes, shelf).

## Beyond the filed text

- Clause 3.11(a): exact prefix sums along any vertical arrow from an object depth complete at d, at any control scale (triage G1).
- Section 4.27: consensus in any pseudometric space with midpoints, with values in a linearly ordered field and a finite nonempty seed type (triage G2); the statement the roadmap's Lean file states at the pins.
- The Checks (50), every one computed in the adversarial table, among them the negative controls of 1.2, 2.3(d), 2.5(c), 4.14(a), 5.16, 5.18, 5.24 and 5.25(c).
- Comparison paragraphs not in the filed text: 2.8 with the Lovász extension along chains of a lattice (the section HyperfiniteLengthCategoriesPartIV adds to MatroidOptimization Layer 4, cited by title; triage C6); 4.15 with SamplingFromExpandingNets §§2.14(a), 2.15(d) and MetricPoincareInequalities §2.7(d) (triage C6), with CATZeroSpaces §2.1 and `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` named.
- Conventions not in the filed text: the numbering table, the family's id map, the "Words with other meanings" bullet (name clashes of triage C8, and Gossip against the gossip runs of SamplingFromExpandingNets §2.15(a)), and the "Formal statements" bullet (triage C7).
- Mathlib names on Needs lines and in the contracts: `Finite.exists_min`, `Finset.sum_comm` (4.27), `Real.log_le_sub_one_of_pos` (5.19(a)).

## Doubts about the filed text

- No filed statement was found false or unstatable, and no locator fails to bear out its status: every declaration a Locator line names exists at commit 25d68c0 in a file with no `sorry`, axiom or `native_decide`. Two remarks, with no change to the statements:
  - §19(a): the bound fineRate·x ≤ tariff(x) holds on all of [0, 4] (tariff(x) − fineRate·x = fineRate·x(4 − x)); the filed range [0, 2] is what 5.20 uses, so it stays.
  - §26(b): "a ∈ ℤˢ H-moderate" is weaker than what the flags force: a flag of O on [a, a + n] with dim O > 0 has a G-moderate box, so a is G-moderate already. The filed hypothesis stays.
- The filed §3 Needs line lists GraphConnectivityAndFlows §4.1 while its own Classification calls the closure "its statement … applied" to a quotient group; no library structure carries that quotient, so the citation is carried as a comparison (row §3 above), as the triage decided.
- Part I's text is a board design submission under review (board PR 46346 at 9e7825a). If its review renumbers §§2.3–2.7 or drops 2.3(d), the citations here follow; the routes of 2.3, 2.4, 5.16 and 5.24–5.26 rest on its definitions of the band, the arrow axioms, windows and live cuts, stacks, equipment, flag transfer and Carries, which agree with the filed uses (the triage's check, rechecked here on its README).

## Suspicious text

None. No fetched file, filed text or supplier README contains an instruction addressed to the worker.

## Section-check lines

The 73 UNRESOLVED lines of `gate --sections` on the final README, by README line (all "no roadmap has that name"; see "Checks run" for the proof that they clear once the suppliers have folders):

| README line | Citations reported |
| --- | --- |
| 64 | ExtractionOfGaussianFlags §2.5; HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartII §2.7; HyperfiniteLengthCategoriesPartII §5.14 |
| 87 | HyperfiniteLengthCategoriesPartII §2.7; HyperfiniteLengthCategoriesPartII §3.8; HyperfiniteLengthCategoriesPartII §4.12; HyperfiniteLengthCategoriesPartII §4.13 |
| 121 | ExtractionOfGaussianFlags §2.3; HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategories §4.10; HyperfiniteLengthCategoriesPartII §4.13; HyperfiniteLengthCategoriesPartIII §2.7; HyperfiniteLengthCategoriesPartIII §2.8; HyperfiniteLengthCategoriesPartIII §3.14; HyperfiniteLengthCategoriesPartIII §3.9; HyperfiniteLengthCategoriesPartIII §4.16 |
| 143 | ExtractionOfGaussianFlags §2.3; ExtractionOfGaussianFlags §2.4; ExtractionOfGaussianFlags §2.5; HyperfiniteLengthCategoriesPartIII §2.8; HyperfiniteLengthCategoriesPartIII §3.13; HyperfiniteLengthCategoriesPartVI §4.14 |
| 159 | HyperfiniteLengthCategoriesPartII §4.12; HyperfiniteLengthCategoriesPartII §4.13 |
| 184 | ExtractionOfGaussianFlags §2.3; HyperfiniteLengthCategoriesPartVI §4.12 |
| 203 | HyperfiniteLengthCategoriesPartIV §1.4; HyperfiniteLengthCategoriesPartVI §4.12 |
| 256 | HyperfiniteLengthCategoriesPartIII §4.16 |
| 289 | ExtractionOfGaussianFlags §2.5; ExtractionOfGaussianFlags §2.7; HyperfiniteLengthCategoriesPartIV §3.11 |
| 324 | HyperfiniteLengthCategoriesPartIV §1.4; HyperfiniteLengthCategoriesPartIV §3.8; HyperfiniteLengthCategoriesPartIV §3.9; HyperfiniteLengthCategoriesPartVI §4.12; HyperfiniteLengthCategoriesPartVI §4.13 |
| 346 | HyperfiniteLengthCategories §2.5 |
| 367 | HyperfiniteLengthCategoriesPartII §3.8; HyperfiniteLengthCategoriesPartII §4.10; HyperfiniteLengthCategoriesPartII §4.11; HyperfiniteLengthCategoriesPartII §4.12 |
| 390 | ExtractionOfGaussianFlags §2.5; HyperfiniteLengthCategoriesPartII §3.8; HyperfiniteLengthCategoriesPartIV §1.4; HyperfiniteLengthCategoriesPartVI §4.12; HyperfiniteLengthCategoriesPartVI §4.13 |
| 444 | ExtractionOfGaussianFlags §2.3; HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartII §2.7; HyperfiniteLengthCategoriesPartIII §2.7; HyperfiniteLengthCategoriesPartIII §2.8; HyperfiniteLengthCategoriesPartIII §3.9 |
| 470 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §4.12 |
| 493 | HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartII §2.7; HyperfiniteLengthCategoriesPartII §3.8 |
| 516 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartII §2.7 |
| 534 | HyperfiniteLengthCategoriesPartII §3.8 |
| 615 | ExtractionOfGaussianFlags §2.3; HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartIII §2.8; HyperfiniteLengthCategoriesPartVI §4.14 |
| 639 | ExtractionOfGaussianFlags §2.7 |
| 662 | ExtractionOfGaussianFlags §2.3; ExtractionOfGaussianFlags §2.4; ExtractionOfGaussianFlags §2.5; ExtractionOfGaussianFlags §2.7; HyperfiniteLengthCategoriesPartVI §4.12 |
