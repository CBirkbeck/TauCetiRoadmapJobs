# Review of ExtractionOfGaussianFlagsPartII (pull request #9329 at e8ca096)
**Verdict:** needs changes

**Summary.** Possibly out of scope: the fourth headline, 4.27 with `MidpointPseudometric` (the only Lean theorem), is the roadmap's own; no refereed source or formal development states it. Changes are needed for one finding: the safe-trails statement 4.14(b) leaves out the hypothesis that the vertex type I is testable. The collection's declarations carry that hypothesis and the README's own route needs it. The 15 sampled sections otherwise agree clause by clause with the collection's declarations, every supplier citation resolves, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and two format notes, none blocking. The human reviewers decide the scope of 4.27, and whether this pull request may wait on six suppliers that exist only as board texts.

## R01 (P2) — Safe trails, 4.14(b), is stated for a trail over any vertex type I, but its route and its locator prove it only for testable I

An implementer of 4.14(b) as written would have to prove the bill bound and produce the predicate ok for every internal type I, and nothing in the README or the collection supports that generality. The route of 4.14(b) (line 367) runs 1.2(c) on f(t, i) = avg_s bill(y(t, i, s), m) and then (a) on [n + 1] × I. 1.2(c) (line 83) and 4.14(a) (line 361) both assume I testable. The declarations named on the locator line, trail_bill and safe in OAI26lib X/DAG/Safe.lean, take `[Testable I]` from the section variables, which Lean includes because I occurs in their statements through the trail. The step from G-tiny errors at each (t, i) to a uniform one is exactly where testability enters: HyperfiniteLengthCategoriesPartII §3.8(d) gives a uniform tiny bound for a legal family with tiny values only over a testable index, and §2.7(b) lifts residue families to internal ones only over testable types. Every other statement of Layer 4 that quantifies over I (4.13(c), 4.14(a), 4.14(c), 4.15(b)) assumes it testable. Filed §14(b) (board issue 42164) has the same omission, so this is a finding on the mathematics, not a departure from the filed text.

The smallest change: in 4.14(b), "For a trail over a testable I from clean lists, …". Its only consumer, 4.14(c), already has I testable, so nothing downstream changes. The filed-text row for §14 would then read corrected: R01.

## C01 — The Summary says VerticalFluxReduction applies the extraction theorem; VerticalFluxReduction's own Summary places that use in VerticalFluxReductionPartIII

A reader following the chain in the Summary's second sentence (line 3), "Their proofs pass through VerticalFluxReduction, which applies the extraction theorem for Gaussian flags stated in ExtractionOfGaussianFlags", will not find the application in VerticalFluxReduction. Its Summary (board design) says the arithmetic proofs reach it through VerticalFluxReductionPartIII. That Part derives the flux theorem of VerticalFluxReductionPartII from two inputs: VerticalFluxReduction's strictification theorem and the extraction theorem of ExtractionOfGaussianFlags. VerticalFluxReduction itself cites only ExtractionOfGaussianFlags §1.1. A wording that holds: "Their proofs pass through VerticalFluxReduction and its Parts II and III, the last of which takes the extraction theorem for Gaussian flags, stated in ExtractionOfGaussianFlags, as one of its inputs".

## C02 — The description says every roadmap the README names that is not on main is a consumer, while six suppliers are on neither main nor the merge order

The description's dependencies paragraph ends: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." ExtractionOfGaussianFlags and HyperfiniteLengthCategories with its Parts II, III, IV and VI are suppliers of every layer. They appear in each layer's Dependencies and in the supplier contracts, yet they are on neither main nor in any open pull request, so the merge-order block cannot list them. A reader of the description would conclude that only GlobalAndLocalRegisters must land first. One sentence would fix it: these six suppliers exist only as board texts and must reach the content repository before this roadmap.

## N01 — "Words with other meanings" (line 38) could add guard and stamp

The guard of 5.18 and stamp_n of the Conventions are not the u-guarded matrices and the stamps of RestrictionSpacesOfStations §§1.3 and 1.6, a neighbouring roadmap of the same collection.

## N02 — A sentence of the description ends in a colon with nothing after it

"This roadmap serves three arithmetic results that a machine-written source collection proves from named inputs:" is followed directly by the paragraph on the folder; the list of the three results, or the sentence, is missing.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2(a) | non-legal f = [i nonstandard] with n = ⌈v(G)⌉; G < H, n = ⌈v(H)⌉, f(i) = res_H(min(i, n)/n) | steps 0, yet f(n) − f(0) = 1; steps res_H(1/n), G-tiny by 1.1(g), yet f(n) − f(0) = 1 | legality and G-moderate n both needed; descendNat has Legal f, G.Mod n | none |
| 1.2(c)–(d) | f = res_G(min(t, n))·r, a = 0, r ≥ 0 | f(t + 1) = f(t) + r for t < n; conclusion f(t) ≤ res_G(t)·r holds with equality | descend_max and propagate have the same hypotheses, I testable | none |
| 2.3(c)–(d) | empty I; pair(⊤, ⊥); identity arrow | join(∅) = pair(⊥, ⊥) = (⊥, ⊥), not ≥ south ≠ (⊥, ⊥); pair(⊤, ⊥) = (⊥, ⊥); join(u_i, u_i) = (⋁u, ⋁u) | nonemptiness needed; tight_join has [Nonempty I], [G.Small I], [H.Small I] | none |
| 2.4 | width_mod, focus, Equipped.focus | 0 ≤ D(b.lo, a.hi) ≤ D(north.lo, south.hi); stack → I small at ledgerD and G, sector of O^I | statements equal | none |
| 2.5 | identity arrow; x north to N, (⊥, ⊤) at N + 1 | bill(x, N + 1) = Σ_{0<j≤N} 0 = 0, slack(⊥, ⊤) = dim V not tiny; bill(nil, i) = res_H(min(i, N))·toll(south) | n ≤ N needed; clean_of has size : n ≤ N | none |
| 2.6 | nil at (0, 0); shifted convention; form(1, z) | pass nil(0) = ⊤, pass nil(1) = ⊥ give 0; shifted gives const_(−1); form(1, z)(1) = (z₁ ⊓ north) ⊔ south | Reads = Ready, clean, ZOn, cut; encode needs no G.Mod a | none |
| 2.7 | x north at i ≤ 1, merged with itself | weave_1(k) = x(k) ⊔ x(k − 1) = x(k − 1), north iff k ≤ 2: const_2 | true | none |
| 2.8 | m = 0; bill_merge hypotheses | bill(nil, 0) = 0, bound bill(y, n) ≲ bill(y, n); Lean asks 0 ≤ n, m + n ≤ N, FitsZ m, N | covered by "sizes m, n, N ≥ m + n" | none |
| 3.10 | m = 0; accum | y(t + 1) = merge(nil, y(t)) = y(t), so y(t) = nil for t ≤ len; 0 ≤ n(t) ≤ N, n(0) = 0 | statements equal | none |
| 3.11 (headline) | F = const_r; l = 0; route sizes | X(i, t) = const_(tr), X(i, l) = const_(lr) on [−lr, lr]; n(t) = 2·min(t, l)·r ≤ N = 2lr; a(t + 1) = r + a(t) | (b) = ExtractionOfGaussianFlags §2.7(c) with n ↔ l | none |
| 4.12 | m = 1, x = nil, y = list of const_1, b = 0, 1 | merge = y; y(2k) north iff k ≤ 0 (const_0); y(2k − 1) iff k ≤ 1 (const_1); d = √(dim O)/2; ⌊u + b/2⌋ − u ∈ (−1, 1/2] | true; bill_round has N = 2m | none |
| 4.13 | n = 2; n = 0 | keep_1(1, 1) = (1, 0); flip_0(1, 0) = (0, 0); keep_0 equal; one coin map, constant trail; 2^n ≤ exp(iterCap) | Trail and trail match | none |
| 4.14(a) | S = [2], f = (1, −1) | avg = 0; [not ok] averaging to 0 forces ok at both seeds; f(i, 0) = 1 not ≲ 0 | f ≥ 0 needed; typical has [Testable I] [Testable S] | none |
| 4.14(b) | I not testable | Lean trail_bill, safe carry [Testable I]; route uses 1.2(c) and (a) on [n + 1] × I; §3.8(d) uniform tiny bound only over testable | README omits I testable | R01 |
| 4.14(c) | ensemble | I, Coins(n) testable, n ≤ iterCap G-moderate, o G-moderate, m a size; avg d ≤ √(dim O) | statements equal | none |
| 4.15 (headline) | X = A = B = const_0, Y = const_2; one seed; n = 0 | d(const_1, const_0) = √(dim O) = (0 + 2√(dim O))/2; factor 1; constant family | sharp; Gossip as in X/DAG/Gossip.lean | none |
| 4.27 (headline) | n = 0; I = ∅; n = 1, r = −1; ℝ with S = I = {1, …, 10} | vacuous; vacuous; avg ≥ 0 > −1 so hypothesis fails; r = 1, common seed error 10 > 5, g(1, i, i) = 9, g(1, i, s ≠ i) = 1, σ error 0 | error ≤ (4t + 3)r ≤ (4n − 1)r for t < n | none |
| 4.27 Checks | μ = x + y on ℝ; ℓ¹ on ℝ², a = (1, 0), b = (0, 1); CN ⇒ midpoint | 1 > 1/2; recursion 2r, 6r, 14r = (2^(t+1) − 2)r; CN would give 1 ≤ 0; d(m(x,y), m(x,b))² ≤ d(y,b)²/4 | true; seminormed ℝ-space instance elaborates | none |
| 5.16 | identity arrow, h = (u, u), l = (w, w); arguments exchanged | flow = D(u, w)/dim O ≥ (dim u − dim w)/dim O, equal iff w ≤ u (HyperfiniteLengthCategoriesPartIII §2.7(a)); D(w, u) = 0 for w < u | true | none |
| 5.17 | \|J\| = 1; one token | \|K_0\| = 2, \|K_1\| = 8, \|K_5\| = 2^63·\|J\|^32 = 2^(2^6 − 1)\|J\|^(2^5); depth-1 moves x, t, x ⊓ t, x ⊔ t | move_codes, extend, fit, Forest, forest match | none |
| 5.18–5.19 | d = 4, 5, 8; tariff at 0, 1/1000, 2, 5; node at the cap | 16/1000 < 1, 32/1000 ≤ 1/4, 256/1000 > 1/4; 0, (4999/10^6)·fineRate, 6·fineRate, 0; nodeBill = fineRate | true; Guard and Plateau fields match | none |
| 5.21 | mass bounds; tariff identity | mass h ≥ 0.999, mass l ≤ 0.001, F ≥ 0.998; slope(x)(y − x) − (tariff y − tariff x) = fineRate·(y − x)² | Near, Label, energy, excess, tangent match | none |
| 5.22 | three lines of a plane | masses 0 + 1/2 + 1 = 3/2 = 3·(1/2); protocol's right side B/2 + 6·rent | true | none |
| 5.23 | F = 1/2, 0.998 | coef = 3; 1 + 1/0.998 = 2.002004 < 2.003 | pay, fair, channel, charge_len, len_price match | none |
| 5.24 | x = south, north; variant down((h ⊔ x).lo) | up(image south) = (south.lo ⊓ (h.lo ⊔ l.hi)) ⊔ l.hi = l.hi; up(image north) = h.lo ⊔ l.hi; variant sends south to ⊤ | window L = l, H = h ⊔ l in Lean | none |
| 5.25 | x = 1, y = −1, z = 1; complementary lines; a line with itself | (x + y)/z = 0, x/z = 1; apart = 0 + 2 − 2 = 0; apart = 1 + 1 = 2, first part 1/2 | bad_rule needs tokens incl. south, as stated | none |
| 5.26 (headline) | I = ∅; chart, carry | tiles south, north still give a plateau and a window of positive dimension; carry asks shelf-small I, IDC iterCap, G < H, FitsZ ledgerD n, H.Mod a | (c) = ExtractionOfGaussianFlags §2.7(e) | none |
| Summary, chain | VerticalFluxReduction design | its Needs cite ExtractionOfGaussianFlags §1.1 only; its Summary places the extraction theorem in VerticalFluxReductionPartIII | wrong Part named | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ExtractionOfGaussianFlags §2.5 and Conventions | yes | yes | ledgerD = QS_510000000, iterCap = Slack_680000000, facts (C2), (C4) |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.2, 2.7, 5.14 | yes | yes | 5.14(b)–(d) gaps of Q_i, Slack_i, Cloud_i; 2.7(d) small ⇒ testable |
| 1.2 | HyperfiniteLengthCategoriesPartII §§2.7, 3.8, 4.12, 4.13 | yes | yes | 4.13(b), (e) telescoping; 3.8(f) selections |
| 1.2 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | ZSeg |
| 2.3 | ExtractionOfGaussianFlags §2.3 | yes | yes | bands, tight, (d) closure under ⊓, ⊔ |
| 2.3 | HyperfiniteLengthCategories §§2.5, 4.10 | yes | yes | transfer; 4.10(b) plots = legal over probes |
| 2.3 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | (c) telescoping over internal predicates |
| 2.3 | HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.9, 3.14, 4.16 | yes | yes | 2.8(b) leakage identity; 4.16(d) joins |
| 2.4 | ExtractionOfGaussianFlags §§2.3, 2.4, 2.5 | yes | yes | arrows, stacks over I small at ledgerD and G, equipment |
| 2.4 | GlobalAndLocalRegisters §4.11 | yes (open head e7d3cee) | yes | depth completeness, through equipment |
| 2.4 | HyperfiniteLengthCategoriesPartIII §§2.8, 3.13; HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | isomorphisms keep dim; up(down U) |
| 2.5 | HyperfiniteLengthCategoriesPartII §§4.12, 4.13; HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | residue sums, telescoping up to G |
| 2.6 | ExtractionOfGaussianFlags §2.3; HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | ontoness of pass; step families |
| 2.7 | HyperfiniteLengthCategoriesPartIV §1.4; HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | 1.4(d) cut of X + Y; 4.12(b) join formula |
| 3.9 | GlobalAndLocalRegisters §4.11 | yes | yes | reads, constants, ⊓, ⊔, small joins; reindexing, cases, substitution |
| 3.9 | HyperfiniteLengthCategoriesPartIII §4.16; HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | joins; ZSeg |
| 3.10 | GlobalAndLocalRegisters §4.11; HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | via 3.9 |
| 3.11 | ExtractionOfGaussianFlags §§2.4, 2.5, 2.7 | yes | yes | (c) Writes is 3.11(b) |
| 3.11 | GlobalAndLocalRegisters §4.11 | yes | yes | depth complete at d |
| 3.11 | HyperfiniteLengthCategoriesPartIV §§1.4, 3.11; HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | 3.11(a) X + Y = Y + X, 0 + X = X |
| 4.12 | HyperfiniteLengthCategoriesPartIV §§1.4, 3.8, 3.9 | yes | yes | codes of shifts, joint frame |
| 4.12 | HyperfiniteLengthCategoriesPartVI §§4.12, 4.13 | yes | yes | 4.12(c)–(d) floors, d² ≤ dim V |
| 4.13 | GlobalAndLocalRegisters §4.11; HyperfiniteLengthCategories §2.5 | yes | yes | via 3.9(c); transfer |
| 4.14 | GlobalAndLocalRegisters §4.11 | yes | yes | via 4.13(c) |
| 4.14 | HyperfiniteLengthCategoriesPartII §§3.8, 4.10, 4.11, 4.12 | yes | yes | 3.8(e), (f); 4.12(d) avg and reindexing |
| 4.14 | HyperfiniteLengthCategoriesPartVI §§4.12, 4.13 | yes | yes | decode, d |
| 4.15 | ExtractionOfGaussianFlags §§2.4, 2.5; GlobalAndLocalRegisters §4.11 | yes | yes | stacks, equipment |
| 4.15 | HyperfiniteLengthCategoriesPartII §3.8; HyperfiniteLengthCategoriesPartIV §1.4 | yes | yes | selection of σ; scale |
| 4.15 | HyperfiniteLengthCategoriesPartVI §§4.12, 4.13 | yes | yes | 4.13(a) sums, scale; (b) mid |
| 5.16 | ExtractionOfGaussianFlags §2.3 | yes | yes | bound, width |
| 5.16 | HyperfiniteLengthCategoriesPartII §§2.6, 2.7; HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.9 | yes | yes | res laws, lifts; modular law, leakage |
| 5.17 | GlobalAndLocalRegisters §4.11; HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | via 3.9(b); transfer; small types |
| 5.18 | HyperfiniteLengthCategoriesPartII §§2.6, 2.7, 3.8 | yes | yes | extrema, lifts |
| 5.19 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §§2.6, 2.7 | yes | yes | transfer of log t ≤ t − 1 |
| 5.20 | GlobalAndLocalRegisters §4.11; HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | via 5.17(d); attained minimum |
| 5.24 | ExtractionOfGaussianFlags §2.3 | yes | yes | (c) windows, live cuts |
| 5.24 | HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartIII §2.8; HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | up(down U), dim obj(through) |
| 5.25 | ExtractionOfGaussianFlags §2.7 | yes | yes | (d) apart, bad |
| 5.26 | ExtractionOfGaussianFlags §§2.3, 2.4, 2.5, 2.7 | yes | yes | (e) Carries is 5.26(c) |
| 5.26 | GlobalAndLocalRegisters §4.11; HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | via 5.20; step families |

Downstream use: Writes(O) for O equipped for P (ExtractionOfGaussianFlags §2.7(c), used by ExtractionOfGaussianFlagsPartIV and PartVI), 7 clauses: equipped → ExtractionOfGaussianFlags §2.5(b); stack W → ExtractionOfGaussianFlags §2.4; arrow onto W from V depth complete at iterCap → 2.4(c), GlobalAndLocalRegisters §4.11; testable I → HyperfiniteLengthCategories §3.8; n ≤ iterCap and G-moderate → 1.1(a); legal F on [−r, r] → HyperfiniteLengthCategoriesPartVI §4.12; running sums on [−nr, nr] → 3.11(a) (2.6(e), 3.10, 2.7(b)), HyperfiniteLengthCategoriesPartIV §§1.4(d), 3.11(a).

Downstream use: Gossip(W) for every stack W of an equipped O (4.15(c)–(d), used by ExtractionOfGaussianFlagsPartIII and PartIV), 6 clauses: n ≤ iterCap → ExtractionOfGaussianFlags Conventions; testable I, legal a, b → HyperfiniteLengthCategories §§3.8, 4.9–4.11; X within [0, 1] → HyperfiniteLengthCategoriesPartIV §1.2; ε > 0 in R_G → HyperfiniteLengthCategoriesPartII §2.6; d and mid → HyperfiniteLengthCategoriesPartVI §4.13; existence → 4.14(c), whose route needs 4.14(b) over testable I (R01), 4.15(b), 2.4(c).

Downstream use: Carries(O, P) (ExtractionOfGaussianFlags §2.7(e)), 6 clauses: stack W with val dim W not ledgerD-tiny → ExtractionOfGaussianFlags §2.4; |I|ₕ ≤ Cloud_685000000 → 1.1(b); ledgerD-moderate r → HyperfiniteLengthCategoriesPartII §1.2; object V′ with P(V′, ok) and live cuts → 5.24(a)–(b), ExtractionOfGaussianFlags §2.3(c); flag transfer at locPrice ≤ T ≤ locTier → ExtractionOfGaussianFlags §2.7(d), 5.25; existence → 5.26(b), 5.20, 2.4(c).

Downstream use: 4.27 in Lean, 5 clauses: pseudometric → Mathlib `PseudoMetric`; midpoint map and inequality → `MidpointPseudometric`; finite nonempty seeds → `Fintype`, `Nonempty`; uniform average → `Finset.sum` over `Fintype.card S`; seed choice σ → the conclusion. Probe: a seminormed real space with `midpoint ℝ` is an instance through `dist_midpoint_midpoint_le`; it elaborates at the pin.

- Source locators checked: for 1.1–5.26 every declaration named on a locator line (52 file groups in 42 files of XTR/DAG and XTR/Transport) exists, and no file has sorry, axiom or native_decide; the 15 sampled sections were compared clause by clause with their declarations; all 11 distinct OAI26TSF locators (§13 p. 348, Theorem 13.5 p. 350, Definition 13.6 p. 351, §13.2.3 p. 356, p. 358, §13.2.8 and Definition 13.15 p. 375, the paragraphs on pp. 375–377) match the printed pages and say what the comparisons say.
- Library declarations opened at the pins (Mathlib 9a422c5b432b, Tau Ceti f98bd9c3c208): `PseudoMetric`, `PseudoMetric.nonneg` (Mathlib/Topology/MetricSpace/BundledFun.lean), `Finite.exists_min` (Mathlib/Data/Fintype/Lattice.lean), `Finset.sum_comm` (additive form of `Finset.prod_comm`, Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean), `Real.log_le_sub_one_of_pos`, `dist_midpoint_midpoint_le` (seminormed V over ℝ), `TauCeti.IsSubmodular.isSublattice_minimizers`, `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`; no length category, scale or hyperfinite carrier in either library.
- Cross-roadmap citations resolved: GlobalAndLocalRegisters §4.11 at its open head; ExtractionOfGaussianFlags §§2.3–2.5, 2.7 and Conventions (packages/ExtractionOfGaussianFlags/README.md); HyperfiniteLengthCategories §§2.5, 3.8, 4.10, 4.13 and Parts II §§1.2, 2.6, 2.7, 3.8, 4.10–4.13, 5.14, III §§2.7, 2.8, 2.22, 3.9, 3.13, 3.14, 4.16, IV §§1.2–1.4, 3.8, 3.9, 3.11, VI §§2.6, 4.12–4.15 (board designs); comparisons GraphConnectivityAndFlows §4.1, CATZeroSpaces §2.1, MatroidOptimization Layer 4 (the planned §4.7), MetricPoincareInequalities §§2.4, 2.7, SamplingFromExpandingNets §§2.14, 2.15, SamplingFromExpandingNetsPartII §1.4, ObstructionToMixing §1.5; consumers' citations of §§1.2(d), 3.11, 4.15(c)–(d), 5.26(c) resolve here.
- Automatic checks: every check passed at this head; the dependency check prints `depcheck: 158 roadmaps, 826 edges, 0 problem(s)` with no UPWARD, CYCLE or moved line; the section check prints `sections: 0 finding(s) against 2959c83e5c5b`, reading GlobalAndLocalRegisters at its open head; no gap token or contract wording; no change outside the folder; `core = true` with topic math.CO.
- Elaboration: `lake env lean` on Suggested.lean gives one warning (`sorry`, line 92) and no error; `#check @` of `MidpointPseudometric`, `.mk`, `.d_mid` and `.exists_seeds_consensus` matches README 4.27 binder for binder, with no section variable; the one-tactic probe (simp, rfl, infer_instance, aesop, simp_all, decide, linarith, positivity, a constant seed) fails every time, so the theorem is no padding.
- Filed text: 26 sections compared (board issue 42164); departures: none. R01 concerns filed §14(b), which has the same omission; it is a finding on the mathematics.
- Fingerprints: no unit of the folder changes fingerprint (a new roadmap).

Overlap check: read SamplingFromExpandingNetsPartII, SamplingFromExpandingNets, RestrictionSpacesOfStations, GlobalAndLocalRegisters and ObstructionToMixing (the list of open roadmaps by vocabulary; the other two lists are empty); nothing shared. GlobalAndLocalRegisters §4.11 is a supplier and is cited. Consensus (SamplingFromExpandingNets §2.15(d)), tolls (SamplingFromExpandingNetsPartII §1.4(c), ObstructionToMixing §1.5), guards and stamps (RestrictionSpacesOfStations §§1.3, 1.6) are other objects under the same words. No other roadmap or library declares a midpoint-map structure (ArithmeticTensorPricesPartII's `IsBusemannConvex` has no midpoint map).

Source independence: 30 passages compared with 2 sources (15 sampled statements against their OAI26lib declarations and doc-comments, 15 comparison sentences against OAI26TSF at their pages), plus a scan of the whole README for shared runs of five or more words against OAI26TSF §13 (pp. 348–377) and the 42 XTR files: none shared beyond formulas and the manuscript's paragraph titles used as locators; largest share OAI26lib, 54 of 80 locators; contents compared with the file lists of XTR/DAG (24 files) and XTR/Transport (18 files): independent. Sections gather one to seven files, ten files are split over two or three sections, and the order is forced by the Needs chains 1.2 → 2.3 → 2.5 → … → 3.11, 4.12 → … → 4.15 and 5.16 → … → 5.26.

Research link: Layers 3–5 prove the three properties (exact prefix sums, midpoint iteration, carrying of flags) from which the collection derives the first half of its extraction theorem for Gaussian flags (OpenAI 2026, OAI26TSF Theorem 13.5, p. 350), used there toward finiteness of Tate–Shafarevich groups (OAI26TSF Theorem 1.1); rests on the README Summary and on OAI26TSF §13, which I read.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics (lattice and order theory in hyperfinite length categories). Headlines 3.11, 4.15(c)–(d) and 5.26(c) are declarations of the OpenAI collection (openai/math at 25d68c0: Equipped.writes, Vertical.gossip, Equipped.carries; OAI26TSF an unrefereed preprint), covered by maintainers' decision 1. The fourth headline, 4.27 with `MidpointPseudometric`, is the roadmap's own ("written here"): neither development states it and I found no refereed source, so published and personal mathematics fail there, and no decision covers it. No cited author matches the pull request's author.

## Not verifiable

- The six board-only suppliers were read in the board's own checkout (packages/ExtractionOfGaussianFlags/README.md and packages/HyperfiniteLengthCategories*/design/README.md); none of them has a board pull request in the index, so no other head exists to compare.

## Source issues

- none

## For the human reviewers

- **Scope.** 4.27 and `MidpointPseudometric.exists_seeds_consensus` (README lines 404–424; the only theorem of `Suggested.lean`) are the roadmap's own, by its status line "written here"; no refereed source or formal development states them; decision 1 covers the other three headlines.
- **Merge order.** ExtractionOfGaussianFlags and HyperfiniteLengthCategories with Parts II, III, IV and VI, suppliers of every layer, exist only as board texts (the five HyperfiniteLengthCategories texts as designs). The *Needs:* lines name them through a pointer to the Dependencies paragraphs (Conventions, line 32), so the section check resolves only GlobalAndLocalRegisters. This pull request cannot merge before them.
