# Design report: PressureLawsAndTaggedPacketsPartIX

## What the design covers

The design is in `packages/PressureLawsAndTaggedPacketsPartIX/design/README.md` and `design/plan.json`. It has 4 layers, 11 sections and 31 Checks, and no gaps. Each section of the filed text is one section of the README. Following the family's scheme (minor id = filed number), §N is section k.N of Layer k:

| Layer | Title | Sections |
| --- | --- | --- |
| 1 | Corrections of a sign against a folio | 1.1 realised triforms, 1.2 allowances and the correction of one patch, 1.3 the correction theorem |
| 2 | Allocations, nets of centres and the width potential | 2.4 allocations, precisions and centres, 2.5 nets of centres and the strong induction, 2.6 the width potential and the reserve |
| 3 | The token lemma and finite vocabularies | 3.7 slots and soundness, 3.8 the token lemma, 3.9 products of games and finite vocabularies |
| 4 | The lane of the perturbation gate | 4.10 supplies, upshots and the pieces of a lane, 4.11 the lane transaction |

All clause letters are kept. The README follows the required shape: a Summary that opens with the end goal (the three statements and their roadmaps, then the chain through Parts V and X), Conventions, the layers with Needs lines, Checks, Examples and Dependencies, then Downstream consumers, Scope and ownership, Exact supplier contracts and References. Every route of the filed text is carried, reworded, with all its inequalities. I recomputed each of them (see the adversarial table).

The library was read at commit 25d68c0 through the sources cache: GT/Correction.lean (GitHub page extraction), GT/Shares.lean, GT/Sharing.lean, GT/Reserve.lean, GT/Tokens.lean, GT/Vocabulary.lean, GT/Perturb.lean, and also GT/Game.lean, GT/Patch.lean, SH/Layout.lean and SH/Encoder.lean for the supplier notions. None of the seven restated files contains `sorry`, `admit` or `axiom`. So the status "proved in the collection's Lean development" (filed for 4.11(d), and in the filing's status note for every statement with a declaration) matches the text. Nothing was built.

## Citation form and the merge order

**Suppliers that are not yet roadmaps.** Parts V, VI, VII and VIII have triaged targets on the board and no design. None is on main, in an open pull request or in ORDER.txt. Their triages fix their ids as minor id = filed number:
- Part V: §3 → 2.3, §4 → 2.4, §8 → 4.8;
- Part VI: §§1–6 → 1.1–1.6, §§7–8 → 2.7–2.8, §§9–13 → 3.9–3.13;
- Part VII: §5 → 2.5, §8 → 3.8, §10 → 3.10, §11 → 4.11;
- Part VIII: §1 → 1.1, §3 → 2.3, §5 → 2.5, §6 → 3.6, §7 → 3.7, §8 → 3.8.

The README cites these ids.

**Bare form.** On the Needs lines and in the Dependencies paragraphs these four parts are cited in the bare form, with the name repeated before each id (`PressureLawsAndTaggedPacketsPartV 2.4`). The roadmap's own ids come first, and items are separated by `;`. This departs from the brief's sign rule. The evidence: a negative control on a scratch copy signed a single citation (`PressureLawsAndTaggedPacketsPartV §2.4` on the 1.1 Needs line). The section check then gave 15 findings, all `UNRESOLVED: … PressureLawsAndTaggedPacketsPartV §…: no roadmap has that name`, against 0 for the README as written. Part I (PressureLawsAndTaggedPackets, open roadmap pull request at 4300cfd, ORDER.txt line 62) is cited signed (`PressureLawsAndTaggedPackets §2.9`, `§2.10`) and resolves. The signs should be restored once Parts V–VIII reach main or an open pull request.

**Merge order.** The dependency check places this roadmap after its last supplier in ORDER.txt, PressureLawsAndTaggedPackets. It cannot see the edges to Parts V–VIII, because they are not in the order. Those four parts are earlier parts of the same family and are this part's real suppliers. **A maintainer should accept and order Parts V–VIII before this part is ordered**, and then insert Part IX after the last of them. No section of this roadmap names a later part (X, XI, XII) on a Needs line or in a Dependencies paragraph. Part X appears only in the Summary's end-goal chain, in Downstream consumers and in one comparison sentence. Part XII is not named in the README; the brief's G9 suggested naming it, and I left it out to avoid stating what a planned README will contain.

## Dependency-check output

`gate --candidate … --only PressureLawsAndTaggedPacketsPartIX`:

```
candidate: PressureLawsAndTaggedPacketsPartIX is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
depcheck: 86 roadmaps, 342 edges, 0 problem(s)
```

No UPWARD or CYCLE line. (An earlier run the same hour gave 83 roadmaps and 338 edges; the counts drift as the index of open heads refreshes.)

`gate --sections … --name PressureLawsAndTaggedPacketsPartIX`:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 8cbdd84a39c5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README: cross-roadmap citations found nowhere: none; Lean names found nowhere: none. The Mathlib names in backticks (`Real.log_le_sub_one_of_pos`, `Real.add_one_le_exp`, `Nat.floor`, `Nat.floor_le`, `Nat.lt_floor_add_one`, `Real.log`, `Real.exp`, `Real.sqrt`, `Finset`, `Filter.atTop`, `NumberField.RingOfIntegers`, `Module.finrank`) were checked by hand at the pin 9a422c5:
- Analysis/SpecialFunctions/Log/Basic.lean:309;
- Analysis/Complex/Exponential.lean:659 (namespace Real);
- Algebra/Order/Floor/Semiring.lean:47, 63 (namespace Nat);
- Analysis/Real/Sqrt.lean:111;
- NumberTheory/NumberField/Basic.lean:106;
- LinearAlgebra/Dimension/Finrank.lean:61;
- Order/Filter/AtTopBot/Defs.lean:43.

`validate_plan`: `[]`. `design_summary`: "design of PressureLawsAndTaggedPacketsPartIX: 4 layers, 11 targets, 31 tests, 0 gaps". `sources check`: 0 problems.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) width of the realised triform | g = 32, C = 1; general C(g − 2) ≥ 30 | route width S + 3 = Σa + C(g + 2) + 3 = Σa + 37 at (32, 1); bound Σa + 2Cg = Σa + 64 | holds; slack C(g − 2) − 3 ≥ 27 | none |
| 1.1(a) knife condition | g = 32 | e^(−34) ≈ 1.7·10^(−15) ≤ η = 0.01 | holds | none |
| 1.1(b) telescoping width | g = 32, C = 1 | Σa − β + 2Cg + 4C + 2 = Σa − β + 70 ≤ Σa − β + 128 | holds | none |
| 1.1(c) cut word of length 6 | g = 32, C = 1 | Part VI 3.13(b): a + C(g + 7)·6 = a + 234 ≤ a + 320; a + 6Cg = a + 192 would fail | holds; added as a Check | Check added |
| 1.1(c) x = 0 | x = 0 | y = 0 has every width; reads 0 from 0 (linearity) | holds | none |
| 1.2(a) Allows, constant children | x(s)_j = v for all s, j | every difference 0, which has every width; α = 0 and β ≥ 10^29Cρ − c serve, so Allows holds for every c | holds for all c (a first draft wrongly said "iff c ≥ 10^29Cρ") | Check written with the correct value |
| 1.2(a) Spare non-example | s = (1/2, 1/2, 0), x(s)_2 ≠ v, ρ = 32 | s_2 = 0 ≤ e^(−32) so Spare asks x(s)_2 = v; fails for every c | Allows fails | Check added |
| 1.2(c) budgets | ρ = 32, C = 1 | reads: 3 ≤ e^(9·10^13·32 − 1); width Σα − β + 3·10^26·32 + 6·10^14·32 + 6 ≤ c − 10^29·32 + 9.6·10^27 + … ≤ c − 3.2·10^13 | holds (margin about 9.7·10^28·Cρ) | none |
| 1.2(c) Z_j widths | B_j = α_j + 10^26Cρ | X_π,j: 10^25ρ ≤ B_j − 1; f_j: α_j − β + 10^15Cρ ≤ B_j − 1; Z_j − X_π,j: ≤ B_j − β | holds | none |
| 1.2(d) (−2)^(−1) in focus vs wide | K = ℚ, σ = id; wide | focus: −1/2 ∈ ℤ[1/2], abs = 1/2 ≤ e^0; wide: −1/2 ∉ ℤ | holds in focus only, as stated | Check added |
| 1.2(e) page count | ρ = 32 | e^(10^12ρ) ≤ e^(10^13ρ − 2ρ) ⟺ 9·10^12ρ ≥ 2ρ | holds | none |
| 1.3(b) chaining | ρ = 32 | folio at ρ + 1 = 33; pair of 1.2(e) at 2ρ = 64 into 63 ≥ 33 | holds | none |
| 1.3 normalisation | positive x, x² = 1 | tri(x, x, x) = e_o(x) − 3e_o(x) = −2e_o(x); (−2)^(−1)·(−2e_o) = e_o; (1/2)·(−2e_o) = −e_o; a constant sign has e_o(1) = 0, so it cannot tell them apart | (−2)^(−1) is right | Check added (a draft used the constant sign 1, which tests nothing; replaced) |
| 1.3(b) characteristic | K of characteristic p | Arch K = ∅ (a ring map from a field to ℂ is injective), so focus(σ) cannot be formed | char 0 is implied by σ; kept as filed | Conventions sentence |
| 2.4(a) allocation, k = 1 | any s | n_j ≤ 0.99 forces n = 0, total 0 ≠ 1 | no allocation of 1; (b) rightly starts at 2 | Check added |
| 2.4(a) allocation, k = 0 | any s | n = 0: n_j ≤ 0, abs(0 − 0) ≤ 4, 0 ≤ 0 | allocation exists | in Check |
| 2.4(b) route at k = 2 | s = (1/2, 1/2, 0) | i = 0, j = 1, f = (0, 0, 0), ρ′ = 1, n = (1, 1, 0); clauses: 1 ≤ 1.98, abs(1 − 1) = 0, 1 ≤ 50 | holds; unique (n_2 ≤ 0) | Check added |
| 2.4(b) route at k = 2 | s = (0.95, 0.05, 0) | two large coordinates 0 and 1 (0.05 ≥ 1/50); n = (1, 1, 0); n_1 = 1 ≤ 50·0.05·2 = 5; abs(1 − 0.1) = 0.9 | holds | none |
| 2.4(b) two coordinates ≥ 1/50 | s_0 < 1/50 | s_1, s_2 ≥ 1 − 0.95 − 0.02 = 0.03 ≥ 0.02 | holds | none |
| 2.4(b) bounds | k = 101 | n_i > 99/50 = 1.98 ≥ 1.01 = 0.01k; (k − 2)/50 ≥ k/100 ⟺ k ≥ 4 | holds | none |
| 2.4(a) proportionality clause | s = (1/2, 1/2, 0), n = (1, 0, 1) | total 2; 1 ≤ 1.98; abs deviations 0, 1, 1 ≤ 4; but n_2 = 1 > 50·0·2 = 0 | the clause excludes it | Check added (plausible wrong definition) |
| 2.4(d) third law | t = 32, k ≥ 1 | 50·e^(−3200)·k^(−99) < 1 | holds | none |
| 2.4(d) centres pass | n_j/k ≤ 0.99 | need n_j/k ≤ 1 − 200/10^5 = 0.998 | holds | none |
| 2.4(d) window | t = 32 | e^(−100t)k^(−100) ≤ e^(−5t)/(10^5k²) ⟺ 10^5k² ≤ e^(95t)k^100; 1.002·0.99 = 0.99198 < 1 | holds | Check on the 1/k in the radius |
| 2.4 junk values | k = 0 | radius(t, 0) = e^(−5t)/0 = 0; precision(t, 0) = 100(t + log 0) = 100t | as stated in Conventions | Check added |
| 2.4(c) Center(k, log L) | k = 3, L = 6 | log 6 − log 3 = log 2 ≈ 0.693 ≤ 2 + 10^5/3 | holds | none |
| 2.5(a) net size | t = 32, k = 1 | h = 100002, δ = 0.001e^(−160); 2h/δ ≈ 2.0·10^8·e^(160) ≈ e^(179.1) ≤ e^(640) | holds | Check added |
| 2.5(a) general bound | k ≥ 1 | 2000hk·e^(5t) + 1 ≤ 4·10^9k·e^(5t) ≤ e^(15t)·k·e^(5t) ≤ e^(20t)k^20; 4·10^9 ≈ e^(22.1) ≤ e^(480) | holds | none |
| 2.5(c) induction step | t = 32, k = 1 | g = 320; e^(−320) ≤ e^(−32)/2 = e^(−t)(1/1 − 1/2); #S ≤ e^(640) ≤ e^(precision − g) = e^(3200 − 320) | holds | none |
| 2.5(c) base | n = 1 | Through(P, 1, U) has no k with 1 ≤ k < 1: true; cost e^(−t)(1 − 1/1) = 0 | holds | Check added |
| 2.5(c) for non-live games | any game | the route uses only the rules of Win/Get (2.4(c)), which hold for every game | holds; filed "a game" kept | none |
| 2.6(a) shape | k = 0, 1, 4, 100 | 0, 1/2, 3, 95 | as stated | Check added |
| 2.6(b) gap | allocation (34, 33, 33) of 100 to (1/3, 1/3, 1/3) | Σ shape = 100 − (5.831 + 2·5.745)/2 = 91.340; shape(100) − 0.01 = 94.99 | holds | Check added |
| 2.6(b) constant | n_j ≤ 0.99k | 1.003·√0.99 = 0.99797 < 1; k − 0.5015√k ≤ k − 0.501√k | holds | none |
| 2.6(b) linear potential | shape(k) = k | Σ = k; k + √k/1000 ≤ k fails for k ≥ 1 | the plausible wrong potential has no gap | Check added |
| 2.6(c) reserve | C = 1 | 10^40 = e^(92.1) < e^(10^6), so reserve(1) = e^(10^6) ≥ 1 + 10^6 ≥ 1000 | holds | Check added |
| 2.6(c) cost ≤ tokError | k = 1, thin | e^(−t)/2 − t − At²/10 ≤ e^(−t) − t | holds | Check added |
| 2.6(c) allowance + 1 ≤ cost(1) | A = t = 1000, thin and not | thin: −10^9 + 1 ≤ e^(−1000)/2 − 1000 − 10^8; not thin: 100001 ≤ 500000 | holds | Check added in 3.8 |
| 2.6(d) need, not thin | C = 1, A = t = e^(10^6), k = 1 | 10^31(t + 0) ≤ 10^32·t ≤ At/1000 | need = 0 | none |
| 2.6(d) thin, 10t ≤ log k | k = e^(10t) | precision ≤ 110 log k = 1100t; k^(1/4) = e^(2.5t) ≥ 10^35Ce^t since C ≤ 10^(−40)e^t | holds | none |
| 2.6(d) thin, 10t > log k | j ≤ 0.99k | log j ≤ log k + log 0.99 ≤ log k − 0.01; 1.1·10^32C ≤ 10^(−4)A as A ≥ 10^40C | holds | none |
| 2.6(e) payment | allocation (1, 1, 0) of k = 2, not thin | α = (At/2, At/2, 0), β = need = 0 (by (d)); shape(2) = 2 − 0.707 = 1.293; At + 10^31C(t + 0.693) ≤ cost(2) = 1.293At, since 10^31C(t + 0.7) ≤ 0.29At for A ≥ 10^40C | holds | none |
| 2.6(f) leaf centre | Center(1, a) | abs(a) ≤ 100002, e^(100002) ≤ e^(10^6) ≤ A | holds | none |
| 3.7(a) Sound: count 0 | (v, v) | On(T, 0, w.e v) gives every window of order 0 (Part VI 1.6(b)) | holds | Check added |
| 3.7(b) leaf | t = 32 | 1.001·e^(−160) ≤ 2e^(−160) ≤ e^(−128) | holds | Check added |
| 3.7(c) joining, n(s)_j = 0 | child v | On(T, 0, w.e v) gives e_q(w.e v) ∈ T(0, r_q) | holds | none |
| 3.7(d) Spare | t ≥ A ≥ reserve(C) ≥ 32 | 2.4(d) third law applies | holds | none |
| 3.8(a) leaf step | k = 1 | u = e^a ∈ [1/A, A] by 2.6(f); Sound at (1, b) as abs(log u − b) = abs(a − b) | holds | none |
| 3.8(a) inner step | k = 2, s = (1/2, 1/2, 0) | children counts (1, 1, 0); Center(1, a + log(1/2)) asks abs(a − log 2) ≤ 2 + 10^5, and Center(2, a) gives abs(a − log 2) ≤ 2 + 5·10^4 | holds | none |
| 3.8(b) signed form | v ∈ {0, 1} | 1 − 2v ∈ {1, −1}; back(1) = 0, back(−1) = 1; y − v = (−2)^(−1)(y′ − (1 − 2v)) checked by expansion | holds | Check added |
| 3.8(b) wrong back | back′(y) = (y + 1)/2 | back′(1) = 1, back′(−1) = 0 | exchanges the bits | Check added (non-example) |
| 3.8(b) bit vs sign | v = 0 | 0 ∉ {1, −1} | (a) does not apply to a bit directly | Check added |
| 3.9(a) product | empty family; one factor | empty: Ω = ∅, one state, sees = ∅, Live vacuous; one factor: Σ over a point | holds | Check added |
| 3.9(a) push | f = id; composition | push(w, id).e(x) = w.e(x); push(push(w, f), f′).e(x) = w.e(x ∘ f′ ∘ f) | holds | Check added |
| 3.9(a) universes | product indexed by the finite subsets of K | the index type lies in the universe of K, so the product is a game of the same kind (the library: Ω : Type, State : Type 1, K : Type) | holds with the Conventions' universe choice | Conventions sentence |
| 3.9(b) request gives a width | Ω = ℕ, v = 0, x(ω) = 2^(−ω), no pool | values in O_K[1/2], abs ≤ 1, infinite range: no width | the pool is needed | Check added |
| 3.9(d) contradiction | finite F₀ = range of y_i − v | product step restricted to the factor F₀ costs e^(−t_A); push(w, inclusion) seen at s′ | holds | none |
| 3.9(e) characteristic p | Arch K = ∅ | no addresses; the conclusion is trivially true | holds | none |
| 4.10(e) frontWidth, targetWidth | L = 1; L = 2, g = 32, C = 1 | z_l + Bg; v_d + 64 and v_d + 2e^(−32) | match the output clause of validity at special = false and true | Checks added |
| 4.10 design over any field | K a field | Part I 2.10 is stated for number fields; the library's Design K needs only [Field K]; the definitions use only M, I, b_i, center_i, goal_i, v_d | the definitions make sense over any field | README sentence in Layer 4 opening |
| 4.11(a) front bound | C_f = 1, W = 0, L = 2, g = 32 | β = 17, B_f = 17000; 2z_l + 34(32 + 0.693) ≤ 2z_l + 34000(32.693) | holds | Check added |
| 4.11(a) multipliers | m = 1, L = 2 | tint = (1, ϖ); n = (0, 0): ϖ^0·1 = 1 = ϖ^0, ϖ^0·ϖ = ϖ^1 | holds; ϖ on lane 0 would need ϖ^(n+1) = 1 | Check added |
| 4.11(b) window shrink | t_τ ≥ g | e^(−4t_τ) ≤ e^(−4g) | windows pass to the smaller radius | none |
| 4.11(b) radius at o | m ≥ 1 (Scale) | radius(t_τ, m) > 0 ≥ abs(log r_o − log r_o) = 0 | o lies in its own window | none |
| 4.11(c) representation | special ∈ {false, true} | r(msg ω) + Σ_τ c_τ(y_τ − β_τ)(ω) = Σ_τ c_τ y_τ(ω) by Σ c_τ bit_τ = r | holds | none |
| 4.11(d) cost | n_K = L = 1 | e^(−g−1) + e^(−g)/2 = (0.3679 + 0.5)e^(−g) = 0.868e^(−g) ≤ 0.9e^(−g) | holds | Check added |
| Conventions: back and the sign witness | bits 0, 1 | 1 − 2·0 = 1, 1 − 2·1 = −1; back(1) = 0, back(−1) = 1 | as stated | witness in Conventions |
| Conventions: char 0 from σ | σ : K → ℂ ring map | injective, so char K = char ℂ = 0 | redundant hypothesis noted, kept | none |

Further notes on the pass:
- *Generality.* §5(c) holds for every game, and the README says so. §§1–2, 4–7, 9(a)–(c) and 10 are over any field. The last three of these use the embedding only to form focus modes.
- *The triform at every knife.* I considered stating 1.1 for every knife d with e^(−g−2) ≤ η_d, beside the corner form. The triage of Part VIII plans a triform at every knife (its G5(b)), but Part VIII has no design, and the consumers (1.2, Part X) use the corner knife only. So 1.1 stays at the corner knife, as in the library (GT/Correction.lean uses corner).
- *The general prime.* Not added, as in the triage (G4). The manuscript's Lemma 3.121 is stated with positive micros and ultrapowers, which no part of the family defines. The README's Scope says "this roadmap does not treat", with no claim about other roadmaps.
- *Duplication by object.* The roadmaps greps found no match on main or at any open head for "token lemma", "response table", "perturbation gate", "product of games", "triform", "width potential" or "live game". "allocation of" matched only row allocations of matrices (EntropyProfilesAndGaussianModels, GaussianModelsFromPlanarPricesPartII, ArakelovDegreesOnArithmeticGaussianGeometries) and balls in boxes (CondensationInRandomTrees), which are other objects. Nothing is used from the pinned Tau Ceti.

## Ownership against open work

Every construction stated here (corrections, allocations, nets, the width potential, the token predicate, the token lemma, products of games, vocabularies, the lane) was searched by object in the roadmaps on main, at the heads of the open roadmap pull requests (`roadmaps grep`, `roadmaps overlaps`) and in the board's packages: the filed texts and briefs of Parts II–XII of this family. None of them states these objects. Parts VII and VIII name this part as the consumer of their prefix code, prefix fuel, triforms, patches and folios. Part X cites §§6(a), 6(c), 9(c), 9(e), 10(a)–(b), 10(e) and 11(d), and states none of them. `roadmaps overlaps PressureLawsAndTaggedPacketsPartIX` reports "no roadmap … on main or in an open roadmap pull request". For Part I it reports no other pull request changing it, no dropped ids and no close owner by results. No declaration name here is a fully qualified name of another roadmap's declaration (the design writes no `Suggested.lean`).

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None.

## Gaps

None. Every prerequisite is a pinned Mathlib declaration, a section of Part I (PressureLawsAndTaggedPackets 2.9, 2.10), a section of Parts V–VIII at their triaged ids, or an earlier section of this roadmap.

## Sources

- OAI26RHE (manuscript), certified, author-page, already in the manifest. Locators checked in the extraction, where printed pages equal page positions:
  - 3.6.5, OAI26RHE line 12771; Definition 3.120, line 12776; Lemma 3.121, line 12780 (all p. 250);
  - Lemma 3.122, line 12806 (p. 251);
  - the proof of the token lemma, line 12974 (p. 254);
  - 3.6.8, line 13123 (p. 257);
  - Lemma 3.138, line 14097 (p. 276);
  - 3.6.14, line 14181, and Definition 3.139, line 14213 (p. 278);
  - Definition 3.140, line 14235 (p. 279);
  - 3.6.15, line 14304 (p. 280);
  - 3.6.16, line 14374 (p. 282).

  Running heads: page 250 begins "250 The Riemann hypothesis …" (line 12755), and page 278 begins "278 …" (line 14180).
- OAI26lib (library), certified, already in the manifest. Witnesses are extraction lines of the cached files at 25d68c0:
  - GT/Shares.lean: Allocation line 20, allocate 54, precision 94, radius 97, Center 100, window 148.
  - GT/Sharing.lean: centers 21, Through 54, share 60.
  - GT/Reserve.lean: shape 23, reserve 38, speed 44, bonus 48, cost 51, cost_le 63, one 68, needed 73, fat 83, large_k 90, covered 98, pay 121, Center.leaf 135, reserve1000 140.
  - GT/Tokens.lean: Slot 23, Sound 31, leaf 44, zero 52, join 55, allow 77, grow_sign 103, Bit 151, signed 157, back 165, scale 184, allowance 201, cost_forward 204, cost_back 210, grow 221.
  - GT/Vocabulary.lean: push 17, product 35, Live instance 61, Request 90, Request.width 96, Vocabulary 104, vocabulary 116, responses 150.
  - GT/Perturb.lean: Supply 25, Upshot 34, Front 50, Input 63, Boost 80, frontWidth 98, front 102, Sized 137, boost 153, targetWidth 214, assemble 217, combine 237, perturb 265.
  - GT/Correction.lean (GitHub page extraction): triform 708, triform_diff 754, read6 796, Allows 832, Reads.fix 846, correct_one 864, Width.half 950, correct_folio 964, Correct 1006, correct 1028.
  - SH/Layout.lean: tokError 30, tint 34, Address 39, Layout 48, Feed 77, Valid 97 (Valid and Feed are under `[NumberField K]`).
  - GT/Game.lean: Game 25 (Ω : Type, State : Type 1), Win 49, Live 237.
- `sources.toml`: cited_for now names the README ids. The version notes are shortened to 221 and 250 characters. `sources check`: 0 problems.
- Sources I could not read: none. No `needs-references.toml` was written.
- The References list only the manuscript and its library, so every statement of this roadmap is new with that collection: the corrections, allocations, the sharing induction, the width potential and payment, the token predicate and token lemma in this form, vocabularies through products of games, and the lane. The elementary facts the routes use (log u ≤ u − 1, x + 1 ≤ e^x, integer parts, square roots) are cited to Mathlib. No classical theorem is quoted that would need a classical citation.

## Untrusted text

Nothing suspicious was found in the filed text, the briefs or the library files.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope paragraph (twelve parts, standing hypotheses, consumers, layers) | Summary; Conventions (numbering, fields, games); Downstream consumers; Scope and ownership | reworded. The list of the twelve subjects is not reproduced; the Summary names the parts that matter. "No section uses a zero of a zeta function …" is in Scope. |
| Classification and "What the statuses mean" | Conventions ("Reading the library": T1, proved in the collection's Lean development) | reworded |
| Owned elsewhere | Conventions ("The other parts"), Scope and ownership, Exact supplier contracts | reworded. Part I §8 → PressureLawsAndTaggedPackets 2.9 (Scale, Cube) and 2.10 (designs, filed "§8(b)"). Part V §§3, 4, 8(b)–(c) → 2.3, 2.4, 4.8(b)–(c). Part VI §§3(d), 6, 11, 12, 13 → 1.3(d), 1.6, 3.11, 3.12, 3.13. Part VII §§5(b), 8(a), 10, 11(b)–(d) → 2.5(b), 3.8(a), 3.10 (β written out), 4.11(b)–(d). Part VIII Notation, §§1, 3(a), 5, 6(a), 7(a), 8 → Conventions, 1.1, 2.3(a), 2.5, 3.6(a), 3.7(a), 3.8. Library identifiers stay on Locator lines. |
| Notation and conventions | Conventions | reworded. "Bound(z, a, c) of Part VII (R5)" becomes "z-bounded by a", pointed at its owner PressureLawsAndTaggedPacketsPartVI 3.11(a), as the filed sentence itself says (triage G2(b)). Letters renamed per triage G5: the resolution p → ρ; the third signal t → x_2; the patch a → π; the saving s → β; the Boolean index a → i; elements of Ω j, s → ω; tokens j → τ; "for both h" → for both i; the flag t → special; the triform's index n → N. |
| §1 | 1.1 | reworded (letters only) |
| §2 | 1.2 | reworded (ρ, π, budget c); the Needs line adds PressureLawsAndTaggedPacketsPartV 4.8 (focus mode for (d)) |
| §3 | 1.3 | reworded; the manuscript paragraph is the comparison paragraph of 1.3 |
| §4 | 2.4 | reworded (route variables renamed ρ′ and ρ_k, freeing ρ for resolutions) |
| §5 | 2.5 | reworded |
| §6 | 2.6 | reworded; tokError is cited from PressureLawsAndTaggedPacketsPartV 4.8(c) (cited: PressureLawsAndTaggedPacketsPartV 4.8(c); identical to the filed formula), not defined again |
| §7 | 3.7 | reworded (i, i′ for the branches) |
| §8 | 3.8 | reworded; "Manuscript and differences" is the comparison paragraph of 3.8 |
| §9 | 3.9 | reworded (ι indexes the factors of a product, ω the elements of Ω); the comparison paragraph kept |
| §10 | 4.10 | reworded (τ, ω, "for both i", special). The design of Part I §8(b) is PressureLawsAndTaggedPackets 2.10, whose data are read over any field (see Doubts) |
| §11 | 4.11 | reworded. In the comparison paragraph "(Part V §9)" for tint is corrected to PressureLawsAndTaggedPacketsPartV 4.8(c) (plain slip, see Doubts). The term of the layout supply (SH/Payload/Complete.lean) is attributed to PressureLawsAndTaggedPacketsPartX without a section id |
| Why it matters (end goal) | Summary, first paragraph | reworded: the three end goals with their roadmaps, then the chain through Parts I, V and X |
| Known sources | References; Conventions ("Reading the library") | reworded; locators by printed number and by file and declaration, no lines of build/main.tex |

## Beyond the filed text

- Conventions sentences:
  - a field with an embedding into ℂ has characteristic 0;
  - the universe convention for games (needed by 3.9);
  - "words with other meanings";
  - the sign witness for back.
- The Layer 4 opening sentence: Part I's designs are stated for number fields, and 4.10 uses only their data.
- 31 Checks: the computed values and non-examples in the table above.
- One added Needs item: PressureLawsAndTaggedPacketsPartV 4.8 on the 1.2 line, for the focus mode used in 1.2(d). Other Needs items carry the filed ones at their README ids, plus the sections of the cited parts that the routes name: Part VI 2.7 (Cuts) on 1.1; Part VIII 3.8 (signs) on 3.8; Part VI 3.11 on 3.9 and 4.10; Part V 2.3 and 2.4 on 4.10.
- The "Formal statements" bullet of the Conventions: what the companion Lean file will state, following the triage's priority list.
- Downstream consumers and Scope and ownership name Part X and what it takes, without Part X section ids.

## Doubts about the filed text

- *Plain slip, corrected.* §11's comparison paragraph says tint is ϖ on the lanes j ≥ m "(Part V §9)". tint is defined in Part V §8(c) (its 4.8(c); SH/Layout.lean, tint, line 34), and the factor lemma is Part VII §11(d). The README cites PressureLawsAndTaggedPacketsPartV 4.8(c).
- *Supplier generality, not a doubt about truth.* The filed text states §10's definitions over any field, "the Lean states the definitions of §10(a)–(d) over any field". This is true of the library: `Design (K : Type) [Field K]` in SH/Encoder.lean, Layout, Supply, Upshot, Front, Input and Boost need only `[Field K]`. But PressureLawsAndTaggedPackets 2.10 states designs under its Conventions, where K, F are number fields. The README keeps the filed generality and says once, in the Layer 4 opening, that only the data of a design are used and that they make sense over every field. If a reviewer wants the citation exact, the alternatives are to state §10 over number fields (a narrowing of the filed text) or to add a sentence to Part I's design. I chose neither.
- *Redundant hypothesis.* "K has characteristic 0" in §§3(b), 8, 9(d)–(e) follows from the existence of the embedding σ (or, in 9(e), makes the statement vacuous when Arch K = ∅). It is kept as filed and noted in the Conventions.
- *Status.* The filed status "proved in the collection's Lean development" for 11(d) (and, through the status note, for every statement with a declaration) was checked as far as reading allows. The declarations exist with proof terms, and the seven files contain no `sorry`, `admit` or `axiom`. Nothing was built, so I cannot confirm that they compile at the collection's pin.
- *Triage G9.* The triage asked the design to name PressureLawsAndTaggedPacketsPartXII in §11's comparison. Part XII is only a filed target. I did not name it, to avoid a statement about a README that does not exist. The comparison says only that 3.6.15–3.6.16 are not treated in this part and that Part X derives Works from 4.11(d).
