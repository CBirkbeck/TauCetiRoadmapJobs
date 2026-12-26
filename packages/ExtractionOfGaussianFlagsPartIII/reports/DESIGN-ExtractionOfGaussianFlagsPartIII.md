# Design report: DESIGN-ExtractionOfGaussianFlagsPartIII

## What the design covers

`packages/ExtractionOfGaussianFlagsPartIII/design/README.md` (573 lines) and `design/plan.json` (2 layers, 24 targets, 36 tests, 1 supplier gap; the worker's `validate_plan` returns `[]`). The design carries all seventeen filed sections at the ids k.N, N the filed number, with every clause letter kept (triage C1, the convention of the Part I design and of the HyperfiniteLengthCategories designs):

- **Layer 1, from a failed port to a charge:** 1.1 air, bit matrices, generators, the room (filed §1); 1.2 the non-expanding witness (§2); 1.3 energies of permutations (§3) with the new clause 1.3(f); 1.4 column flips and renamings (§4); 1.5 draws, truncation and the right walk (§5); 1.6 smoothings (§6) with the new clause 1.6(e); 1.7 the power law (§7) with the new clause 1.7(a); 1.8 files, the mixed generator and the charge theorem (§8).
- **Layer 2, from a charge to a raw cube:** 2.9 padding (§9); 2.10 mean squares and padding costs (§10) with the new clause 2.10(c); 2.11 blocks and good runs (§11); 2.12 stability (§12); 2.13 roads and drift (§13); 2.14 the signal (§14); 2.15 moving blocks (§15); 2.16 sampling and the freeze (§16) with the standard form stated as 2.16(c) (triage G3); 2.17 prints and the raw cube theorem (§17).

Headlines: the power law (1.7), the charge theorem (1.8(b)) and the raw cube theorem (2.17(c)), as triage C9 names them. The order of the layers is forced: Layer 2 uses the charge of 1.8 throughout, and 1.8(b) uses 1.1–1.7.

One supplier addition is planned: **CATZeroSpaces, a section at the end of its Layer 1, "The averaged quadrilateral inequality for commuting permutations"** (the filed general addition of §3, triage G1/A1), stated in full under the README's `### From TauCetiRoadmap.CATZeroSpaces` and in the plan's `gaps` entry.

Titles are by mathematics (triage C8). Library words name objects only (air, room, charge); the homonyms of triage C5 got their own prose names (below).

`sources.toml`: the two entries of the triage are kept, with `cited_for` moved to the new ids and the OAI26lib locator rewritten in them; `sources check` reports `0 problem(s)`. No text is missing; `needs-references.toml` is not written.

## Supplier status and citation form

Checked on 2026-12-26 (`roadmaps list`, `gh pr list` on the board repository, `merge-order/ORDER.txt`):

| Supplier | State | How cited |
| --- | --- | --- |
| SamplingFromExpandingNets | content PR #9158 (head 095dbb5), ORDER 620 | signed on *Needs:* lines (§§1.1, 1.2, 1.6, 2.8) |
| HyperfiniteLengthCategories, Parts II, III, IV, VI | accepted board designs, ORDER 527–533, no content PR | signed in `### Dependencies`; *Needs:* lines name them in a closing clause pointing there |
| ExtractionOfGaussianFlags | design submitted on board PR #46346 (head 9e7825a), not in ORDER | same form; ids of that design: §2.4 stacks, §2.5(c) NoPort, Conventions for ledgerD and iterCap |
| ExtractionOfGaussianFlagsPartII | triage only, not in ORDER | same form; ids fixed by its triage C1 (filed §N → k.N): §1.2(d) propagation, §4.15(c) Gossip |
| CATZeroSpaces | on main | the addition by title on *Needs:* ("CATZeroSpaces Layer 1 (its section on …)") |
| ApproximateNashEquilibria | on main | §3.1 signed |
| MetricPoincareInequalities | content PR #8467 | compared only (§§2.5(b), 2.6(b), 2.7(a), 3.9(c)(iv)); not on *Needs:* lines |
| ArithmeticTensorProductFormulaPartV | content PR #8409, ORDER 593 | compared only (§4.1(a) with CATZeroSpaces §1.4 at that head) |

The citation form is the one of the Part I design (ExtractionOfGaussianFlags, board PR #46346). A probe README showed that a single signed citation of a board-only roadmap on a *Needs:* line makes every id of that roadmap UNRESOLVED ("no roadmap has that name"), while signed ids in `### Dependencies` paragraphs are not read by the section check. The HyperfiniteLengthCategories ids were read in the accepted designs on the board (their Conventions tables): HLC-I §§2.5, 3.6, 3.8, 4.9–4.12; HLC-II §§1.1, 1.2, 2.6, 2.7, 3.8, 4.10–4.13, 5.14; HLC-III §§2.4, 3.9, 4.15, 4.17; HLC-IV §§1.2–1.4; HLC-VI §§3.10, 4.11, 4.13. Every clause cited was read there.

Risk: ExtractionOfGaussianFlagsPartII has no design yet. Its triage (C1) fixes its ids as k.N with layers 1.1–1.2, 2.3–2.8, 3.9–3.11, 4.12–4.15, 5.16–5.26, so §2(d) is 1.2(d) and §15(c) is 4.15(c). If its design departs from that, the two citations follow it.

## Gate output

Dependency direction:

```
candidate: ExtractionOfGaussianFlagsPartIII is not in the merge order yet; checked as if placed after SamplingFromExpandingNets (the intake inserts it when its design is accepted)
depcheck: 145 roadmaps, 746 edges, 0 problem(s)
```

Needs of the sections:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against ef0d3d9e98b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`depgraph.supplier_edges` (worker package, run with every consumer added to `known`): ApproximateNashEquilibria, CATZeroSpaces, ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, HyperfiniteLengthCategories and its Parts II, III, IV and VI, SamplingFromExpandingNets. No edge to ExtractionOfGaussianFlagsPartIV, PartVI, VerticalFluxReduction I–III or the end-goal roadmaps, and none to the comparison-only MetricPoincareInequalities or ArithmeticTensorProductFormulaPartV.

`roadmaps resolve`: the only citations found nowhere are the five HyperfiniteLengthCategories parts and ExtractionOfGaussianFlags I and II (board-only, see above). CATZeroSpaces §1.4 resolves at the head of #8409. Lean names found nowhere: none. The Mathlib names were checked at the pin by hand: `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean:156, finite domain, arbitrary codomain), `Nat.card_perm` (Mathlib/Data/Finite/Perm.lean:36), `Nat.factorial_le_pow` (Mathlib/Data/Nat/Factorial/Basic.lean:183, n! ≤ nⁿ), `Nat.card_prod` and `Nat.card_fun` (Mathlib/SetTheory/Cardinal/Finite.lean:230, 249), `Fintype.card_finset` (Mathlib/Data/Fintype/Powerset.lean:29), `Equiv.sum_comp` (the additive form of `Equiv.prod_comp`, Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean:743) and `Finset.expect`.

The worker's README scans (latex, tex residue, process residue, PR numbers, private paths, target ids, layer ids, long fences): all 0.

## Ownership and overlap checks

- `roadmaps overlaps ExtractionOfGaussianFlagsPartIII`: no such roadmap on main or in an open pull request.
- `roadmaps grep` (main and open heads) by object: "averaged quadrilateral" (only CATZeroSpaces §1.4 at #8409 and its use in ArithmeticTensorProductFormulaPartV §4.1(a)); "commuting involutions" (unrelated topology and Hopf-algebra hits); "Enflo" (BanachSpaceTheory's approximation-property counterexample; ArithmeticTensorProductFormulaPartV's cube remark); "raw cube" (KhovanovHomology, unrelated; MetricPoincareInequalities' consumer line for this roadmap); "midpoint errors" (MetricPoincareInequalities and SamplingFromExpandingNets consumer lines naming this roadmap; PeriodsAndSpecialValues, numerical); "two-sided sampl", "slot permutation|pad … by a dummy": no hit. Board designs: only MetricPoincareInequalities and SamplingFromExpandingNets mention midpoint errors, as comparisons with this roadmap.
- MetricPoincareInequalities (#8467) lists this roadmap as comparing exactly its 1.1(a), 2.5(b), 2.6(b), 2.7(a) and 3.9(c)(iv); SamplingFromExpandingNets (#9158) lists it as using 1.1, 1.2, 1.6 and 2.8 and comparing 2.9(b)(i)–(ii). Both agree with the design.
- The general addition: CATZeroSpaces on main has §§1.1–1.3 in Layer 1; #8409 adds §1.4 (translations of a finite abelian group, real D); #8408 (ArithmeticTensorProductFormulaPartX) changes CATZeroSpaces elsewhere; the HyperfiniteLengthCategoriesPartVI design plans a Layer 1 section on metrics with values in an ordered field. None states the permutation form or the ordered-field form of the averaged inequality, so the whole statement is the addition, with §1.4 as its case (iv). The id is left to the package (the next free id after §1.4); the *Needs:* line names the section by title.
- No declaration of a future `Suggested.lean` is named in the README; the proposed names in `plan.json` are in this roadmap's namespace.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Convention: ren direction | 3 columns, p = (0 1 2), x with one 1 in column 0 | ren(p)x has it in column 1 = p(0); the other reading gives column 2 = p⁻¹(0); cflip(p i, u) = ren(p)∘cflip(i, u)∘ren(p)⁻¹ consistent with it | pinned | witness in Conventions |
| Convention: Γ order | constant families x = const_0, y = const_1, dim V = 1 | Γ(x, y, y, x) = 1 + 0 + 1 + 0 − 1 − 1 = 0; Γ(x, y, x, y) = 4 | order matters | witness in Conventions |
| Sizes (S1)–(S3) | β infinite; Q_510000000 vs β^k; Slack_680000000 vs β^k | Slack_0 = Q_510000000 and 1 ≺_(Slack_700000000) Slack_i for i < 700000000 (HLC-II 5.14(d)); cols·chunks = 2^60·β^1100 = 2^60·ℓ | holds | table and (S1)–(S3) |
| 1.1(a) air | ρ-small I; 2^(Slack_1) | ρ-moderate n ≤ β^k < Slack_1, 2^n ≤ e^n ≤ Cloud_1 below horizon; 2^(Slack_1) testable, no air | air strictly stronger than testable | Check added |
| 1.1(b) sizes | the size of Gen | 2·cols!·2·cols·chunks·2^height ≤ 2^(2 + cols² + cols + 2·height) ≤ 2^(3·height) (2 + β^200 + β^100 ≤ β^500) | holds | none |
| 1.1(c) room | h = 2^60·β^1600, s = (3β^500 + 1)·β^1100; n = 2^20·ℓ | 2^40·s ≤ 2^42·β^1600 ≤ h; h^(km) < Q_510000000 ≤ q^(km) gives h < q; at n = 2^20·ℓ, s > 2^20·β^1600, 2^40·s > h | holds; walk length bounded | Check added |
| 1.2 witness | card J = 3, card K = 4, π hitting a twice; card J = 1 | f = 1_b: 1/3 ≤ 2·(1/4) = 1/2, fails without 2; card J = 1, s = 0: t = 0, card K = 1 | factor 2 needed | Check added |
| 1.3(a) perturbation | a − b ≤ 0 and 0 ≤ a − b ≤ ε | a² − b² = 2a(a − b) − (a − b)² ≤ 2a·max(a − b, 0) ≤ 2ε (a ≤ 1) | holds | none |
| 1.3(a) at dim V = 4 | x = z = const_0, y = const_1, w = const_(1−t) | e(x, y) − e(z, w) = 8t − 4t² > 4t = 2ε; (1 + 4)·2t = 10t ≥ 8t − 4t² | dim V = 1 needed for 2ε; general constant 1 + dim V | Check; 1.3(f) added (triage G2) |
| 1.3(b) first claim | expand | e(X_i, X_j) ≤ 2e(X_i, Y_i) + 4e(Y_i, Y_j) + 4e(Y_j, X_j), averaged: 2 + 4 = 6 on the cross terms | holds | none |
| 1.3(b) step | I = {0, 1}, X = (const_0, const_1), g swap, exact midpoints | variance(X) = 1/2, E_X(g) = 1, variance(Y) = 0 = 1/2 − 1/2 + 0 | equality | Check added |
| 1.3(c) cube form | X = (const_0, const_1, const_2), g = (0 1), h = (1 2) | E(g) = E(h) = 2/3, gh = (0 1 2), E(gh) = 2 > 4/3; 2 ≤ 8/3 = 2E(g) + 2E(h) | commutation needed | Check added |
| 1.3(c) degenerate | g = 1; h = 1 | E(1) = 0; E(g·1) = E(g) ≤ E(g) + 0 | holds | none |
| 1.3(d) | J empty; one j | γ(J) = 1, 0 ≤ 0; γ({j}) = η_j, E ≤ E | holds | Check added (empty) |
| 1.3(e) | J one point, π = 1 | γ(j) = g∘γ(j) forces g = 1, E(1) = 0 ≤ 4E(γ(j)) | holds | none |
| 1.3(f) | dim V = 4 instance above; dim V = 0 | 2a·ε ≤ 2√(dim V)·ε ≤ (1 + dim V)·ε by (1 − √dim V)² ≥ 0; dim V = 0: all e = 0 | holds | added |
| 1.4(a) | E(ABA⁻¹) | ≤ 2E(AB) + 2E(A⁻¹) ≤ 2(2E(A) + 2E(B)) + 2E(A) = 6E(A) + 4E(B) | holds | none |
| 1.4(b) | S = ∅ | flip_∅(a) = 1, bound res(0)·b = 0 | holds | Check (filed) |
| 1.4(c) | card U = card R = 1 | variance = e(X_0, X_1)/2 = (E(1) + E(swap))/2 | equality | Check added |
| 1.4(d) | single = product of pflip over pieces | Σ_j 4·avg_u′ = 4·res(chunks)·avg_j avg_u′ | holds | none |
| 1.5(a) | f(x, j) = [x_0 = j], n = 1 | avg f(x, x_0) = 1 ≠ 1/2 = avg avg | truncation hypothesis needed | Check added |
| 1.5(c) right walk | I = {0, 1, 2}, (0 1) then (1 2), both bits true | rw(2): 2 ↦ 1 ↦ 0; SEN 2.9 walk: 2 ↦ 2 ↦ 1; the mean recursion needs right composition | pinned | Check added |
| 1.6(b)–(d) | n = 0; identity seeds | (c) at n = 0: e(w, X_i) ≤ e(w, X_i); (d) at n = 0: var ≤ 4var; identity net: edge 0 | holds | Check added |
| 1.6(c) route | one step | f(t + 1, j) ≤ (f(t, j) + f(t, g(x_t) j))/2 + 2ε from step_one and the mean recursion; propagation a = 0, r = 2ε | holds | none |
| 1.7 power law | general t < n; n = 1 | u(t+1)T(t+1) ≤ u(t)T(t) + NE/5 + W/50 − NE/2 + 84W/10000 ≤ u(t)T(t) + W; 21N·T(n) ≤ 2NW; W ≤ (8/21 + 6/50 + 12/10000)W = 0.502152W | contradiction as written | Checks added |
| 1.7 weight | u ≡ N | gives W ≤ 4W + 0.12W + 0.0012W only | weight N + 20t needed | Check added |
| 1.7(a) general V | ε = W/(5000(1 + dim V)N) | 2(1 + dim V)·ε·21N = 42W/5000 = 84W/10000; 6·res(n)(1 + dim V)ε = 12W/10000 | same constants | added (triage G2) |
| 1.8(a) split | toss averages | (A_ren + (A_gate + A_flip)/2)/2 ≤ p ⇒ A_ren ≤ 2p, A_gate, A_flip ≤ 4p; 48p + 64·res(chunks)p ≤ 112·res(chunks)p ≤ 200·res(chunks)p | holds | Check (weights 1/2, 1/4, 1/4) |
| 1.8(b) bills | p = 100r/res(cols)^10 | 800 ≤ res(cols)²; 400r/res(cols)^9 ≤ r/res(cols)^8; 20000·2^60 ≤ 2^80 (20000 ≤ 1048576); walk cols^10 would give 400r/res(cols)^8 | holds; ℓ = cols^11 needed | Check added |
| 1.8(b) price | variance(X) ≥ d^(−k), q, cols ledgerD-moderate | val r ≥ (q^k·cols)^(−1)/2 not ledgerD-tiny | holds | none |
| 2.9(b) relabel | S = {0}, T = {1}, p = (0 1), 4 columns; σ_T = 1 | q = p works with slot σ_T = (0 1); with σ_T = 1, y_0 appears only on the right | slot property needed | Check added |
| 2.9(b) degenerate | S = T = ∅, p = 1 | q = 1 (σ_S = σ_T) | holds | Check (extreme masks) |
| 2.10 midpoint bound | x = z = const_0, y = w = const_1; x = y = const_0, z = w = const_1 | 0 = 1 − 4/4; 0 = 0 − 0 | sharp | Check added |
| 2.10 soft comparison | x = z = const_0, y = const_1, w = const_(1+s) | difference 2s + s²; t·s² < it for t ≤ 1; (2 + 2s + s²)/t < it for large t; t = 1/s: 3s + 2s² + s³ | both terms needed | Check added |
| 2.10(a) | S = T, p = 1 | 0 ≤ 2δ; general: 2δ + 2·4·res(card Δ)·2^80·r | holds | none |
| 2.11 blocks | k = (0, 0); t = rounds − 1 | empty blocks; off(rounds) = β³ + 2β^53 ≤ β^100 | holds | Checks added |
| 2.11(a) run | m_t idempotent; blank identities | blank_(S∪L) = blank_S (L misses deck); pad_S∘blank_S = pad_S | holds | none |
| 2.12(a) | error accumulation | res(rounds)·4φ = 4r/res(β)^950 ≤ r/res(β)^800; with φ = δ the total would be 4res(β)^50δ | holds; φ must be ≪ δ/rounds | Check added |
| 2.12(b)–(d) | S = T | 0 ≤ 3δ | holds | none |
| 2.13(a) | step at C = road(j + 1) | midpoint bound with x = Y_j(S∪C∪L), w = Y_j(S∪C∪R), y, z for T: Γ(x, y, z, w) = bill_j | holds | none |
| 2.13(b) | Δ = ∅; Δ = Col | 0 ≤ 12δ; 12δ + 2^85·res(cols)r ≤ res(cols)²r | holds | none |
| 2.13(c) | budget | pot(0) ≤ 12δ + 2^85res(β)³r ≤ res(β)⁴r; 4r/res(β)^46 + 16r/res(β)^1000 ≤ r/res(β)^45 | holds | Check added |
| 2.13 roads | t = rounds | road = bulk | holds | Check added |
| 2.14(b) | rounds of mid(Y, Y) | +2φ per round; ≤ 2r/res(β)^950 ≤ δ; 2δ + 2(3δ + 8·2^80·res(β³ + 2β^53)r) = 8δ + 2^84·res(…)r | holds | none |
| 2.14(c) | contradiction | 2(4/100 + 6/1000) = 0.092; flips off the bulk ≤ 2^81(β³ + 2β^53)r ≤ 0.02·cols·r; 0.112 < 1 | holds | Check added |
| 2.14(d) | constants; T = S | (0.01 − 0.0006)/24 = 0.000391 ≥ 0.00001; T = S gives D = 0 | i ∉ T needed | Checks added |
| 2.15(a) | A = {1}, L = {2} in {1, 2, 3}; A ∩ L ≠ ∅ | (1 2) fixes 3; counting card(M∖(A∪B)) = card(M∖(L∪R)) | holds | Check added |
| 2.15(b) | t = res(cols)⁴ | 2r/res(cols)² + 6r/res(cols)⁴ ≤ r/res(cols) | holds | Check added |
| 2.15(c) | A = B = ∅ | bill with empty blocks is Γ(x, y, y, x) = 0 | holds | none |
| 2.16(c) standard | b = 10; I empty; one-sided only | 2nε² ≥ 5000 > 10.693; I empty: vacuous, supp P nonempty; P uniform {0, 1}, f = j, all x_k = 1: one-sided holds, two-sided fails | both signs needed | Checks added |
| 2.16(a) residue | uniform bound | a =ₐ_G val f, a g-moderate (G-tiny < 1), b g-moderate, [⌈b⁸⌉] small at g ⊆ small at G | holds | none |
| 2.16(b) freeze | dim W | dim W = res(card K)·dim V = res(card K) ≥ 1; e(Y_i, Y_i′)/dim W = avg_k | holds | none |
| 2.17 Rect ↔ shape | all 4 membership patterns per column | S = a∩d, T = b∖A, A = a∖d, B = d∖a recover a, b, c, d in each case; ({u, v}, {v}, ∅, {u}) ↦ S = {u}, A = {v} | holds | Check added |
| 2.17 orthonormal model | Z(S) = Σ e_i | rectangle gap 1+1+1+1−2−2 = 0; non-rectangle ({u},{v},{u},{v}) gap 8; general shape: 2‖s − t‖² + 2‖α − β‖² − same = 0 | consistent | Check added |
| 2.17(b) constants | signal, growth, μ | r/100000 − r/res(β)^800 ≥ r/10⁶; 13δ + 2^85·res(card S)·r ≤ 2^100·r·(res(card S) + 1); 3δ, 4δ, r/res(β)^38 + 6δ ≤ r/res(β)^37 | holds | Check added |
| 2.17(a) reads | road misses deck | Y_j(S ∪ road) reads deck columns only in S; splice puts x on the deck only | holds | none |
| CATZeroSpaces addition (ii) | sum at (x, gx, ghx, hx) | sides: E(g), E(h) (via gh = hg), E(g), E(h); diagonals E(gh), E(hg⁻¹) = E(gh⁻¹) | holds | addition |
| addition (iii) | non-commuting transpositions on {0, 1, 2} ⊂ ℝ; unit square flips; D ≡ 1 | E(gh) = 2 > 4/3; E(gh) = 2 = 1 + 1; D ≡ 1: quadrilateral 2 ≤ 4, E(1) = 1 > 0 | commutation and D(x, x) = 0 (k = 0) needed | Checks in addition |
| addition (iv) | translations of ℤ/8 (#8409 §1.4 Checks) | translations commute, E(a − b) = E(b − a) by (i) | agrees with §1.4 | none |

Context check: every statement that needs dim V = 1 says so in its hypotheses (1.3(a)–(b), the smoothing definition, 1.7, the charge, 2.10's midpoint bound, 2.16(b)); every statement over residue averages assumes testable nonempty index types (Conventions, Standing data); 1.4(b), 1.4(d) and 2.14(a) assume the column or piece type small at G, which breezy G gives (the charge has ledgerD ≤ G and ρ ≤ ledgerD).

## Notions moved down from later roadmaps

None. ArithmeticTensorProductFormulaPartV, which the triage (C3) called a later roadmap, is now at ORDER.txt line 593, earlier than this roadmap's placement after SamplingFromExpandingNets (620); its §4.1(a) is cited as a comparison, as filed.

## Proposed Part IIs

None.

## Gaps

One supplier addition, to a roadmap on main (plan.json `gaps`, slug `catzero-averaged-quadrilateral-commuting-permutations`):

- **CATZeroSpaces, Layer 1: three definitions of CAT(0)**, a new section after §1.4: the averaged quadrilateral inequality for commuting permutations of a finite set with values in a linearly ordered field, with the involution and iterated forms, the translation form (§1.4) as a case and the CAT(0) instance. Needed by 1.3 as filed (its *Needs:* line); 1.3(c)–(d) are its residue-average forms over testable types, and their routes repeat its argument with quadGap ≥ 0 in place of the quadrilateral inequality, residue averages over hyperfinite types not being finite averages. The README states the section in full under `### From TauCetiRoadmap.CATZeroSpaces`.

## Sources

- OAI26TSF and OAI26lib, both cached and certified (keys unchanged). The 37 library files of the locators were read from the sources cache at commit 25d68c0 (found by URL in the cache; nothing fetched). Every filed declaration name was checked against its file: e.g. Current/Room.lean `Room` (file line 51) and `Room.witness` (76), Current/Power.lean `power_law` (23), Current/Charge.lean `Charge` (16) and `charge` (46), Kayak/Run.lean `Good` (26) and `play` (52), Kayak/Mix.lean `Print` (44) and `render` (80), Kayak/Raw.lean `Raw` (23), `printed` (162) and `raw` (171), Empirical.lean `empirical` (63, standard form; 116, residue form), Kayak/Freeze.lean `freeze` (20) (OAI26lib extractions, file line = extraction line − 4). The statements at those declarations agree with the filed statements; Current/Energy.lean's perturb and step_one sit under the variable `dim : V.dim = 1`, as the filed hypotheses say.
- OAI26TSF §§13.2.2–13.2.4 were read at pp. 354–358 (OAI26TSF lines 17673–17888) for the comparison lines.
- Sources I could not read: none.
- The References list holds only OAI26TSF and OAI26lib. The statements taken to be new with the collection (its own objects and proofs): all of 1.1–2.17 except what is cited to the named roadmaps (the CN, quadrilateral and two-pair inequalities, the gap inequalities, balanced maps and decks, ports, stacks, Gossip and propagation) and the standard sampling lemma 2.16(c), which is routed through ApproximateNashEquilibria §3.1 (Lipton–Young, as that roadmap cites). The clauses 1.3(f), 1.6(e), 1.7(a) and 2.10(c) are written here.

## Triage bindings

- C1 ids: kept (k.N). C2 citations of the sources: by printed number and page, library by file and declaration in plain type. C3: no line cites Parts IV–VI as a supplier (they appear in the Summary and Downstream consumers only, on lines without supply words; the edge check confirms); ArithmeticTensorProductFormulaPartV is now earlier in the order and is cited as filed, as a comparison. C4: the recalled clauses of SamplingFromExpandingNets §2.8 and HyperfiniteLengthCategoriesPartVI §4.13 are cited with their ids, not reproved. C5: homonyms renamed in prose (Conventions, "Words with two meanings"): draws (SEN decks), the deck (columns), right walk, smoothing (trail), Seeds_n (Route), column flip cflip (single), piece flip pflip (grain), Col[a, b) (span), Lengths (Pair), pot (weight), fare (toll), road reading (shortRead), ℓ (steps); the library's names stay in the locators. C6 statuses: T1 throughout, definitions marked; Gossip(V) is never called proved here. C7 constants: each written out with (S1)–(S3). C8 titles by mathematics. C9: the README's Formal statements bullet records what the Lean file can state at the pins (2.9(b), 2.15(a) finite forms, 2.16(c)) and names the three headlines as not statable there.
- G1: the CATZeroSpaces addition (Gaps). G2: the clauses 1.3(f), 1.6(e), 1.7(a), 2.10(c). G3: 2.16(c).

## Beyond the filed text

- The clauses 1.3(f), 1.6(e), 1.7(a) and 2.10(c): the dim V = 1 statements for every object, with 1 + dim V in place of 2 (triage G2).
- 2.16(c) stated as a clause (the filed route's standard form, triage G3).
- The Conventions: numbering table, sizes table with (S1)–(S3), the ren and right-walk direction witnesses, the homonym renames.
- All Checks (none was filed except 1.4's S = ∅).
- The comparison of 1.2 with SamplingFromExpandingNets §1.6(c) (filed as its Classification), and of 1.5's walk with SamplingFromExpandingNets §2.9 (triage).
- The addition's corollaries (iv)–(v) linking CATZeroSpaces §1.4 and §1.3, and its Checks.

## Doubts about the filed text

- **§3 Needs and the general addition.** The filed *Needs* of §3 lists CATZeroSpaces §1.3 with the general addition, while the filed routes of §3(c)–(d) prove the flag forms directly (residue averages over hyperfinite types are not finite averages, so the addition does not apply as stated). The citation is carried as filed on 1.3's *Needs:* line, in title form; the Comparison line says that the route repeats the argument. The status stays.
- **Plain slips and renumberings corrected (no change of content):** the filed "HLC-III §§15–17" for length categories, objects, Sub and dim is HyperfiniteLengthCategoriesPartIII §§2.4, 3.9 and 4.15–4.17 (triage C4); the filed "written there as an addition to CATZeroSpaces §1.3" is, at the head of #8409, CATZeroSpaces §1.4, used by ArithmeticTensorProductFormulaPartV §4.1(a) (filed "§4"); MetricPoincareInequalities §§5(b), 6(b), 7(a), 9(c)(iv) are its §§2.5(b), 2.6(b), 2.7(a), 3.9(c)(iv); SamplingFromExpandingNets §§1, 2, 6, 8, 9 are its §§1.1, 1.2, 1.6, 2.8, 2.9; the other suppliers' filed §N are their k.N.
- **The smoothing's clause dim V = 1.** The filed trail includes "dim V = 1" as a clause of the definition, which makes (b)–(d) carry it implicitly; carried as filed, and 1.6(e) removes it.
- No filed statement was found false; every filed constant was recomputed (Adversarial pass).

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope paragraph | Summary, Scope and ownership | reworded |
| What the statuses mean | Conventions, Statuses and sources; Status lines | reworded |
| Owned elsewhere; notation | Conventions, The suppliers' sections and Notation; Exact supplier contracts | reworded; supplier ids moved to the ids of their layers (see Doubts) |
| Conventions (e, E_X, D, Γ, sizes) | Conventions, Energies and Sizes | same; steps renamed ℓ |
| §1 Sizes and the room of a clock | 1.1 | same, reworded (Route_n renamed Seeds_n) |
| §2 The witness of a failed port | 1.2 | same |
| §3 Energies along permutations | 1.3, with 1.3(f) added; the general addition as the CATZeroSpaces section (Exact supplier contracts) | (a), (b): first claims cited: SamplingFromExpandingNets §2.8; rest same; addition moved to CATZeroSpaces |
| §4 Flips and grains | 1.4 | same (single, grain renamed cflip, pflip) |
| §5 Draws and the lazy walk | 1.5 | same (walk renamed right walk rw; Route renamed Seeds) |
| §6 Trails | 1.6, with 1.6(e) added | same (trail renamed smoothing) |
| §7 The power law | 1.7, with 1.7(a) added | same |
| §8 Files and the charge | 1.8 | same (Difference as Comparison) |
| Layer 2 preamble (φ, δ, μ) | Conventions, Sizes | same |
| §9 Padding | 2.9 | same (slot permutation named) |
| §10 Mean squares and padding costs | 2.10, with 2.10(c) added | the two opening inequalities cited: SamplingFromExpandingNets §2.8(a); rest same |
| §11 The board and good runs | 2.11 | same (span, Pair renamed Col[a, b), Lengths) |
| §12 Stability | 2.12 | same |
| §13 Roads and drift | 2.13 | same (weight, toll renamed pot, fare) |
| §14 The signal | 2.14 | same |
| §15 Moving blocks | 2.15 | same |
| §16 Freezing on a stack | 2.16, with the standard form as 2.16(c) | same; standard form moved from the route to a clause |
| §17 Prints and the raw cube | 2.17 | same (reading named road reading) |
| Why it matters (end goal) | Summary, first paragraph; Downstream consumers | reworded |
| Known sources | References, sources.toml | same (build/main.tex lines dropped for printed pages) |
