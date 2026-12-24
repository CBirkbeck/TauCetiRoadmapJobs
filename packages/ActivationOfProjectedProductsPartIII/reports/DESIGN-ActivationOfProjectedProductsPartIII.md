# Report: DESIGN-ActivationOfProjectedProductsPartIII

Design of ActivationOfProjectedProductsPartIII: 3 layers, 17 sections, 30 Checks, 3 planned supplier additions. Files written: packages/ActivationOfProjectedProductsPartIII/design/README.md, packages/ActivationOfProjectedProductsPartIII/design/plan.json, packages/ActivationOfProjectedProductsPartIII/sources.toml (Sep09 added, cited_for moved to the README ids). `validate_plan` returns `[]`; `design_summary` gives "3 layers, 17 targets, 30 tests, 3 gaps (3 for suppliers)"; `sources check` gives 0 problems.

## What the design covers

- **Ids.** The family's §N is the minor id N: Layer 1 = 1.1–1.5, Layer 2 = 2.6–2.12, Layer 3 = 3.13–3.17, with every clause letter kept. This is the convention of ActivationOfProjectedProductsPartII, PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIII, so Part IV's citations §15, §15(a) and §16 land on 3.15, 3.15(a) and 3.16. Conventions carries the table.
- **Layers, named by their mathematics, in the order the dependencies force.**
  - Layer 1 (leading terms, registers and pivot steps): 1.4 needs 1.1–1.3, 1.5 needs 1.2.
  - Layer 2 (route determinants and a geometric model of route packings): 2.7 needs 1.1 and 2.6; 2.10 needs 2.8 and 2.9; 2.12 needs 1.2, 2.7, 2.8, 2.11.
  - Layer 3 (gas prices, the yield estimate and hydro engines): 3.13 needs 1.1, 1.2, 1.4; 3.14 needs 2.7, 2.12, 3.13; 3.16 needs 1.5, 3.13–3.15.
- **Headline.** 3.16(a), the hydro theorem, in both forms (nominal datum over (K, L), L of characteristic 0; and fin(v) at every v : K → ℂ_p, every field K and prime p). The Summary opens with the filed end goal (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness through the activation inequality of Part II and Parts IV, V).
- **Suppliers, as cited.**
  - Signed § on Needs lines: PressureLawsAndTaggedPackets §§1.1, 1.2 (#7656), PressureLawsAndTaggedPacketsPartII §§1.1, 1.2, 1.5, 2.6, 3.10 (#8410), PressureLawsAndTaggedPacketsPartIII §§1.2, 1.3 (#8415), ArithmeticTensorProductFormulaPartII §§3.2, 5.1–5.3, 6.1–6.3, 6.7 (#7877), StochasticOrders §§2.1, 2.3 (main).
  - ActivationOfProjectedProductsPartII §4.14(d) (the family's §14(d)): a submitted board design only (board commit 4f9344ddf; no content pull request; not in ORDER.txt). The section check refuses such a supplier on Needs lines in every form (tested on 2026-12-23 and 2026-12-24 for board-only suppliers of this family: UNRESOLVED in signed and bare form, 0 findings in prose and Dependencies), so it is cited in the Conventions (where its definitions are recalled), in a sentence after the Needs lines of 2.7, 2.11, 2.12, 3.14 and 3.15, in the Dependencies paragraphs, Scope and contracts. **The maintainer should add `ActivationOfProjectedProductsPartII §4.14(d)` to the Needs lines of 2.7, 2.11, 2.12, 3.14 and 3.15 once that roadmap has a content pull request.**
  - The three additions: on Needs lines in the layer form `<Supplier> Layer N (<title>, with the section … that this roadmap adds at its end)`; exact ids PadicFunctionalAnalysis §1.6, CompactOperators §1.8 and QueueingNetworksAndReversibility §3.5 in routes, Dependencies, Scope and contracts.
- **Moved down from later roadmaps:** none.
- **Proposed Part IIs:** none. One recommendation to a supplier still in a pull request: PressureLawsAndTaggedPacketsPartII §3.10(a) states the existence of E_r and gives its construction (the board limit) only in its route. A clause naming that construction as a definition would make "the engine E_r of §3.10(a)" a definite object for 3.16(a); 3.16(b) is stated in existence form so that nothing here depends on it.

## Gaps (planned additions)

| Slug | Supplier, place | Needed by | Statement |
| --- | --- | --- | --- |
| weighted-max-norm-distance-attainment | PadicFunctionalAnalysis, end of Layer 1, §1.6 | 1.3(a) | the filed addition: weighted max-norms attain their infimum on affine subspaces over any nonarchimedean valued field, at a K-point for F-points of a K-subspace |
| weighted-determinant-bound | CompactOperators, end of Layer 1, §1.8 | 1.3(b) | the filed addition: ‖det M‖ ≤ Π a_i b_i when ‖M_ij‖ ≤ a_i b_j, ultrametric, ‖1‖ = 1 |
| geometric-exchanges-and-sweeps | QueueingNetworksAndReversibility, end of Layer 3, §3.5 | 2.8 (and 2.10 through it) | the filed addition (i)–(iv) |

- **Next free ids.** I checked them with `roadmaps overlaps`. No open pull request changes CompactOperators (Layer 1 is 1.1–1.7) or QueueingNetworksAndReversibility (Layer 3 is 3.1–3.4).
- **PadicFunctionalAnalysis.** Main has Layer 1 = 1.1–1.4. ArithmeticTensorProductFormulaPartIII (#7833, merge order line 532) adds §1.5, the descent of max-norm distances. So this addition is §1.6, after it. The README names that section by subject, not by id; if #7833 does not land first, the addition becomes §1.5.
- **No gap for 3.13(f).** 3.13(f) (trials with equal histograms suffice) is stated here as the filed clause, with a sentence that it belongs to ArithmeticTensorProductFormulaPartII Layer 5. That roadmap is an open pull request and states it only as a route step of its §5.2, so a gap entry could not name it as supplier.

## Ownership and duplication

- **Searches.** `roadmaps grep` over main and the 476 open heads, by object: "last passage", "corner growth", "Burke property", geometric exchanges, "Legendre's formula", "weighted max-norm", leading terms with weights, "hydro engine", "route determinant", "tail domination" (scratch/ownership-greps.txt). The objects of this roadmap occur nowhere else. The near hits:
  - KPZUniversalityClassDictionary §3.2: Brownian last passage values, compared only.
  - GroebnerGeometry §1.9: weight-initial forms, maximal-weight convention, compared in 1.1.
  - PadicExtensionFamilies: "leading term of minimal weight" in p-adic expansions, unrelated.
  - Legendre's formula: cited from Mathlib, as in AnalyticNumberTheoryPartIII and ClassicalArithmeticCompletion.
- **Board packages and open heads read, scope by scope.**
  - ActivationOfProjectedProductsPartII (design): owns chunks, fleets and Wet in 4.14(d); its 1.5 pivot is another object.
  - PressureLawsAndTaggedPacketsPartII (#8410): owns engines, inner data, assets and E_r. Its Downstream consumers list "Part III 1.1, 1.2, 1.5, 2.6, 3.10 and 3.10(a) … with the assets of 3.10", exactly what is cited here.
  - PressureLawsAndTaggedPacketsPartIII (#8415): owns windows (1.2(a)) and the row names (1.3). Its consumers list "ActivationOfProjectedProductsPartIII is to use the windows of 1.2(a)".
  - ArithmeticTensorProductFormulaPartII (#7877): owns prices, sector prices, devices and thermal values.
- **Library.** The pinned Tau Ceti has none of these objects beyond Mathlib's (grep of the pin for weight-initial, last passage and weighted determinant bounds: no hit). The Mathlib names were each checked at the pin ; among them `MonomialOrder.degree_mul` (RingTheory/MvPolynomial/MonomialOrder.lean:529, needs `NoZeroDivisors`), `Sym.card_sym_eq_choose` (Data/Sym/Card.lean:112), `Finset.sum_pow_eq_sum_piAntidiag` (Data/Nat/Choose/Multinomial.lean:350), `Nat.Prime.sub_one_mul_multiplicity_factorial` (Data/Nat/Multiplicity.lean:115), `ProbabilityTheory.geometricMeasure` (Probability/Distributions/Geometric.lean:52), `hasSum_coe_mul_geometric_of_norm_lt_one` (Analysis/SpecificLimits/Normed.lean:720), `hasSum_choose_mul_geometric_of_norm_lt_one` (:609), `one_add_mul_le_pow` (Algebra/Order/Ring/Pow.lean:99), `padicValNat` (Data/Nat/PadicValNat.lean:24) and `MeasureTheory.tendsto_integral_of_dominated_convergence` (MeasureTheory/Integral/DominatedConvergence.lean:58). No Suggested.lean declaration name is planned with the name of another roadmap's declaration.
- **Only an open revision defines.** No id of an open revision is cited. ArithmeticTensorProductFormulaPartIII's §1.5 of PadicFunctionalAnalysis is named by subject only.

## Adversarial pass

Each row gives the statement, the instances tried, the values computed and the result. "Lean" means that I read the library declaration at commit 25d68c0 and it has the same hypotheses.

| Statement | Instances tried | Values computed | Result / change |
| --- | --- | --- | --- |
| 1.1(a)–(c) | ℤ/4, w(a) = a, p = 1 + 2x | p² = 1 + 4x + 4x² = 1, leads with 0; top coefficients 2·2 = 0 | holds without a domain; Check added |
| 1.1 definition | zero weight on {x, y}, strict variant | (x + y)² has coefficient 2 at xy | strict variant breaks (c); Check added |
| 1.1(d) | M a linearly ordered cancellative commutative monoid | the route uses only strict monotonicity and totality | added (generality) |
| 1.2(a) | I = {0,1}, D = 2; I = ∅, n = 0, 1 | 3 = C(3, 2); 1 = C(0, 0); 0 = C(0, 1) with truncated subtraction | holds |
| 1.2(b) | expanding tilt at 0, two copies | t(X_0X_1) = −X_0X_1 − X_1², coefficients −1, −1; t∘t(X_0) = X_0 | holds |
| 1.2(d) | D = 2, two copies | folding: coefficient of X_0² in X_0^(m0)(X_0 − X_1)^(m1) is 1, 1, 1; expanding: 1, 2, 1 = mult | holds |
| 1.3(a), (b) | A = [[1,1],[0,1]], wt(0) < wt(1), p = (0, 2 log 2) | step to (2 log 2, 0); C = [[0, −1], [1, 1]], det C = 1, Σq = Σp = 2 log 2; truncations equal | holds; Check added |
| 1.3(b) | ι empty | empty matrix, det 1, sums 0 | holds |
| 1.3(c) | u = segment from (0, 2 log 2) to (2 log 2, 0) | midpoint (log 2, log 2) and (2 log 2, 0) are fixed; Σ preserved | consistent |
| 1.3(d) | Lean `two` | first/ones/last/coeff hypotheses as filed | holds |
| 1.4 | I = {o} | mult = 1 forces e ≥ 0, q = p | holds; Check added |
| 1.5(a) | p = 2, j = 4, 7; p = 3, j = 9 | defects 1, 3, 1/2 (digit sums over p − 1); with ε = 1/2, j = 7: 3 ≤ 3.5 + 4 | holds |
| 1.5(b) | ℚ, 2-adic, k = 1, one slot, M = 1, ε = 1 | route threshold t ≥ 4c#σ/(εδ) = 3.84 (c = log 2, δ = 1/(2 log 2)); at t = 4, #I = 2, D = 8: max v_2 C(8, m) = 3, −log w = 0.520 ≤ 2 | holds |
| 1.5(b) | 𝔽_p(T), T-adic | mult(1, p − 1) = p = 0, w = 0 | characteristic 0 needed; negative-control Check |
| 2.6(a), (b) | l = m = 1, x = (1, 2), y = 3 and y = 1 | bonus 3 and 1 = min(Σx, y) | holds; Check |
| 2.6 | n = 0 | bonus 0 | holds |
| 2.7(a) | chunk (2, 2, 1), nodes (0,0), (1,1), mark (1,0), β = 10 | det = X_y00 X_x10 X_y11 − X_y10 X_x10 X_y01; weights 11 and 101 | path term least; Check added |
| 2.7(b) | same route | |path| = 3, marks = 1: the term X_y00·quad is at level s + (2s + e) = 3s + e | holds |
| 2.7(b) | empty route | det = 1, ok(0, 1) | holds |
| 2.8(a) | a = 1, a = 0, a = −1 | mean 1, variance 2; δ_0 with variance 0 = 0·1; tails 1, 0 | holds |
| 2.8(b) | ρ = (1/2, 1/2, 1/4) at (2, 0, 1) | ↦ (3, 1, 0), both masses 3/256; involution: μ′ = z gives back (2, 0, 1) | holds |
| 2.8(b) | ρ = (1/2, 1/2, 1/2) | 1/64 against 1/128 | rate condition needed; Check |
| 2.8(d) | l = m = 1 rain and drain | rain L(1,1) = P − z_v + min(z_v, z_b); drain L(1,1) = P − max(z_v, z_h) − z_b | both recursions hold |
| 2.9 | l = m = n = 1, x = y = 1, before ≡ 0, after(1,1) = −1 | 1 ≤ 1 + 1 | holds |
| 2.9 | before(0,1) = −5 variant | before(1,1) = −4, after(1,1) = −5; 1 ≤ bonus + 5 | holds |
| 2.10(a) | q = 1/10, a = 10, b = 1 | C = 11, D = 11/13, U = 120; 11/24 = 11/24; 10/11 = 10/11 | holds; Check |
| 2.10(b) route | q = 1/10, a = 10, b = 1 | 1 + C + b = 13 ≤ 1.2·11 = 13.2; (1+q)(2+q)/(1+2q) = 1.925 ≤ 4; C + 1 = 12 ≤ 2a = 20 ((1 − q)a = 9); (C + 1)/q ≤ 2qla ⟺ q²l ≥ 1, given by 1 ≤ n ≤ q²l; bracket ≤ 14qla ≤ 20qla | route closes |
| 2.11(a) | J = {0}, A(x) = 1, A(y) = 2, 5, 20, 100 | means 0.375, 0.612, 0.8678, 0.9708 against bounds 0, 0.5, 0.8571, 0.9703 | holds (tight as A(y) grows); Check |
| 2.11(b) scalar | M ≤ 4qA(y), qA(y) ≥ 1 | (2M + 1)/(A(y) + 1) ≤ 9q ≤ 20q | holds |
| 2.11(b) | n = 0 | payoff 0, win 0 | holds |
| 2.12(b) | I = {0,1}, a = 1, k = 1, d = 3 | 1/2 ≤ 3/4; ratio step ρ ≤ (d − j)/(#I + d − j − 1) ⟸ #I·a ≤ d − j | holds; Check |
| 2.12(a) | one index, q = 1/2 at v = 5, p = (1/2)δ_5 | both sides f(5)/2 | holds at mass < 1 |
| 2.12(c), (d) | Lean `survey`, `Wet.survey` | J any finite type with i ∈ J; h ≥ 0 | as filed |
| 3.13(a) | p_i = X^(a_i) | equality | consistent with 1.1(a) |
| 3.13(e) | I = {o} | b ≤ p(pure) − e, e ≥ 0, monotone by (d) | consistent |
| 3.13(f) | Lean `sector_le_of_hist` | holds for any real w, the hypothesis over all trials with equal histograms | as filed (not only scores) |
| 3.14(c) | signs of η | η > 0: D < #I·z; η < 0: D > #I·z | consistent with (f) |
| 3.14(f) | fleet with n = 0 in every chunk | income 0, payoff 0; e ≥ 0 from mult(pure) = 1; x − e ≤ gross by (e) | consistent; Check |
| 3.15 definitions | west(1), k = (2, 0), (1/2, 0) | −2 < −1 in side; −1/2 not | Conventions witness |
| 3.15(b) | E = 0, D = (1, 2), a | profile max(0, n(k − 2), n(1 − k), A_n(1 − k)); bill = a/2 + O(1/n) + O(1/A_n) → a·Λ((1, 2)) = a/2 | holds; Check |
| 3.15(a) | {k₁ > 0} | cut with c = 0 of a set containing 0 inadmissible; Λ infinite | excluded correctly; Check |
| 3.16(a) | Lean `hydro`: [CharZero L], d.Nominal, rows Row S L | fin v is nominal (Chipped.lean: ⟨rfl, fun _ => rfl⟩); ℂ_p has characteristic 0 | as filed |
| 3.16 loss | fin(v), p = 3, t_i = 2, register (1, 2) | w(3) = 3^(−1/2) ≈ 0.577350; needs 2e ≥ (1/2)log 3 ≈ 0.549306 | consistent with 1.5(b) as t → ∞ |
| 3.16 | cold(σ) | charge 0, trivial absolute value: not nominal | hypothesis needed; Check |
| A1 | ℚ trivial value, x_0 + x_1 = 1, c = (1, 2) | norms 1, 2, 2; minimum at (1, 0) | holds |
| A1 | ℝ ⊇ ℚ usual value, c = (1, √2) | minimiser x_0 = 2 − √2 ≈ 0.585786, irrational | ultrametric needed for descent; Check |
| A2 | ℚ_p, [[1, 1], [p, 2p]], a = (1, 1/p) | det = p, ‖det‖_p = 1/p = bound | attained |
| A2 | ℝ, [[1, 1], [−1, 1]] | det = 2 > 1 | ultrametric needed; Check |
| A2 | empty matrix | det 1 ≤ ‖1‖ = 1 | needs ‖1‖ = 1 |
| A3(i) | ρ = (1/2, 1/2, 1/4) | masses 3/256 = 3/256; compared with Sep09 Lemma 2.3 (parameters q/(1 − r), 1 − r, q with product q) | holds |

**Context and generality.**
- 1.3 is stated at every field with a nonarchimedean absolute value: no completeness and any value group. That is why A1 is stated without completeness.
- 1.5(b) needs characteristic 0 (negative control above).
- 3.16 is at every field K. No number field enters; the library's `Inner` and `fin` (RC/Aero/Inner.lean) and PressureLawsAndTaggedPacketsPartII §3.10(a) are at every field.
- The hydro theorem is stated, as filed, for the rows R(S, L). The library's `engine` is defined for every row set, but `hydro` is proved for `Row S L` only, so no wider claim is made.

**Vacuity.** The class of hydro engines is not vacuous: 3.16 gives members. earn quantifies over cages on D; by 3.15(a) these exist for windows.

## Sources

- **OAI26TSF** and **OAI26lib** as recorded by the triage (both certified, author-page, Apache-2.0).
  - I checked the §17 page locators in the extraction: Definition 8.44 (OAI26TSF line 10134, page 204), Theorem 8.45 (10139, p. 204), the Wishart estimate (10160, p. 204), §8.6.2 (10306, p. 207), Definitions 8.46–8.50 (10312–10431, pp. 207–210), §8.6.3 and Definitions 8.51–8.52 (10610–10631, p. 213), Definition 8.53 (10695, p. 215).
  - The library files read for this design, all in the sources cache at 25d68c0: AX/Lead, Register, Twist, Pivot, Rotate, Loss; AX/Burke/Route, Flag, Coupon, Turn, Strip, Paint, Sky, Storm, Income, Draw, Survey; AX/Gas/Vapor, Yield, Flash, Winder; AX/Burn/Cage, Hydro, Hot, Vent, Board; RC/Aero/Chipped, Inner, Asset; RC/Virtual/Names; RC/ScoreSector/Slice; VAL/Valuation.
- **Sep09**, T. Seppäläinen, *Lecture notes on the corner growth model* (version of February 8, 2009), from the author's page; fetched through the service and recorded.
  - Lemma 2.3 (p. 11; Sep09 line 555) is the law-preserving exchange (I, J, Y) ↦ ((I − J)⁺ + Y, (J − I)⁺ + Y, I ∧ J). Its parameters are q/(1 − r), 1 − r and q, whose product condition is ρ_Y = ρ_I·ρ_J. This is A3(i) apart from the involution, which is immediate.
  - (2.19)–(2.21) (pp. 10–11; Sep09 lines 530–551) are the last-passage times with boundary weights and their increments. Printed pages were read from the running heads ("2.2. EXPLICIT LIMIT FOR GEOMETRIC WEIGHTS 11").
- Draief–Mairesse–O'Connell, *Queues, stores, and tableaux* (arXiv:0707.4104) was read through the service. It was not recorded in the manifest: its Theorem 4.4 is the output theorem of the geometric queue, not the local exchange, so it is not cited.
- **Not read** (cited by path as the filing gives them; their statuses stay):
  - AX/Burke/Badge, Witness, Mean, Geom, Run, Single;
  - AX/Gas/Element, Furnace, Batch, Long, Cylinder;
  - RC/Aero/Laurent, Spool, Board, Rent, Rise, Spin, Issue, Sector;
  - RC/Virtual/Fence.
- **No needs-references.toml.** Every source cited is legally readable.
- **Classical facts and their citations.**
  - Stars and bars, the multinomial theorem, Legendre's formula, the geometric law and Bernoulli's inequality are cited by their Mathlib declarations.
  - Increasing functions of independent variables are cited by StochasticOrders §2.3.
  - The geometric exchange and the last-passage recursion are cited by Sep09.
  - A1 and A2 are elementary and their routes are complete as written; neither the filing nor the library cites a text for them, and I cite none.

## Dependency checks

```
$ tauceti-roadmap … gate --candidate packages/ActivationOfProjectedProductsPartIII/design/README.md --only ActivationOfProjectedProductsPartIII --order merge-order/ORDER.txt --content <content>
candidate: ActivationOfProjectedProductsPartIII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 108 roadmaps, 495 edges, 0 problem(s)

$ tauceti-roadmap … gate --sections packages/ActivationOfProjectedProductsPartIII/design/README.md --name ActivationOfProjectedProductsPartIII --content <content>
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 16cd648)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**The merge position.**
- The intake should place this roadmap after ActivationOfProjectedProductsPartII as well. That roadmap is not in ORDER.txt yet, so the check places this one after PressureLawsAndTaggedPacketsPartIII (line 536).
- Its consumer ActivationOfProjectedProductsPartIV comes after it.

**`roadmaps resolve`** lists four citations found nowhere, all expected:
- ActivationOfProjectedProductsPartII §4.14: a board design only.
- PadicFunctionalAnalysis §1.6, CompactOperators §1.8 and QueueingNetworksAndReversibility §3.5: the planned additions.

It lists no Lean name found nowhere.

## Filed text

| Filed | Here | Row |
| --- | --- | --- |
| Scope, statuses, "Owned elsewhere", notation | Summary, Conventions, Scope and ownership | reworded. Part II §14(d) is ActivationOfProjectedProductsPartII §4.14(d) (its design's numbering); PressureLawsAndTaggedPacketsPartII §§1, 2, 5, 6, 10 are its §§1.1, 1.2, 1.5, 2.6, 3.10; PressureLawsAndTaggedPacketsPartIII §2(a) is its §1.2(a); PressureLawsAndTaggedPackets §1(a) is its §§1.1–1.2 and §4 (WAPI) its §2.1; ArithmeticTensorProductFormulaPartII §§3(b), 5, 6 are its §3.2(b), §§5.1–5.4, §§6.1–6.3 |
| §1 | 1.1(a)–(c) | same |
| §2 | 1.2 | same |
| §3 | 1.3 | reworded ("step" is "pivot step"). Its two filed additions are carried as planned sections at the ends of PadicFunctionalAnalysis Layer 1 (§1.6) and CompactOperators Layer 1 (§1.8), with the comparisons to PadicFunctionalAnalysis §1.3, CompactOperators §§1.1, 4.4 and SubspaceTheorem §9.2 kept |
| §4 | 1.4 | same |
| §5 | 1.5 | same |
| §6 | 2.6 | same |
| §7 | 2.7 | same; Part II §14(d) cited in prose and Dependencies only (the section check refuses that supplier on Needs lines while it has no content pull request) |
| §8 | 2.8 | same. Its filed addition is carried as the planned QueueingNetworksAndReversibility §3.5 (clauses (i)–(iv) as filed, with the Scope sentence), and (b)–(d) are routed through it |
| §9 | 2.9 | same |
| §10 | 2.10 | reworded: Wet(l, m, n, a, b, q) is the storm condition, to keep it apart from Part II's Wet(R, q) |
| §11 | 2.11 | same |
| §12 | 2.12 | same; StochasticOrders §§2.1, 2.3 kept on the Needs line |
| §13 | 3.13 | reworded: scene(p, b) is the gas bill gbill(p, b), "bank" is the bundle asset, a trial's payoff is its value. Slip corrected: the filed "ArithmeticTensorProductFormulaPartII §6(c) (the order ≤, ≡)" is §6.2 there, where ≤ and ≡ are defined; under that roadmap's clause convention §6(c) is the tap rules of §6.3(c). Assets are cited from PressureLawsAndTaggedPacketsPartII §3.10 |
| §14 | 3.14 | reworded: shift(β, s, η) is written β + η·1_s, since shift_r is a different operation of PressureLawsAndTaggedPacketsPartII §1.1 |
| §15 | 3.15 | same; R(S, L) recalled with PressureLawsAndTaggedPacketsPartIII §1.3 |
| §16 | 3.16(a) | same (both forms of the theorem), with the board recalled as the construction in the route of PressureLawsAndTaggedPacketsPartII §3.10(a) |
| §17 | 3.17 | reworded: build/main.tex line numbers replaced by printed pages; difference (1) names Definition 8.44 |
| Why it matters (end goal) | Summary, first paragraph | reworded |

## Beyond the filed text

- 1.1(d), leading terms for weights in any linearly ordered cancellative commutative monoid; (a)–(c) are its case M = ℤ.
- 3.16(b), the existence form of the hydro theorem: a hydro engine with the values of PressureLawsAndTaggedPacketsPartII §3.10(a) at the empty tape.
- The Checks of every section and the computed witnesses of the Conventions.
- The comparison of 1.1 with `MonomialOrder.degree_mul` and GroebnerGeometry §1.9.
- The sentence that 3.13(f) belongs to ArithmeticTensorProductFormulaPartII Layer 5.
- The Downstream consumers and the Formal statements plan for the Lean file.
- The citation of Sep09 for A3(i) and (iv).
- The Checks inside the three additions.

## Doubts about the filed text

1. **E_r as an object.** PressureLawsAndTaggedPacketsPartII §3.10(a) (at #8410) states that an engine E_r exists; the construction §16 names ("the engine E_r of §10(a) there") is in that section's route.
   - 3.16(a) carries the filed statement about that constructed engine and recalls the construction.
   - 3.16(b) gives a form that rests only on what §3.10(a) states.
2. **QueueingNetworksAndReversibility's scope** excludes "the duality between queues and random walks (Lindley's recursion …)".
   - The planned §3.5(iv) is a min-plus last-passage recursion of heights, not Lindley's recursion, and the unit says so in one sentence.
   - The placement is the filer's; a maintainer may still judge it outside that roadmap's subject.
3. **Status of the T2 sections** (3.13, 3.14, 3.16) rests on library files I could not read (listed under Sources). The statements and statuses stay as filed.
4. **The storm condition at q = 1/10** makes the factor 1 − 20q equal to −1, so 2.10(b) has content only for q < 1/20. Its use in 2.11(b) is at q ≤ 1/100, where the factor is at least 4/5. Not a defect; stated as a Check.
5. **ActivationOfProjectedProductsPartII's numbering** (4.14(d)) is its submitted design's. If its review renumbers 4.14, every citation here follows.

## Suspicious text

None. The filed text, the triage and the supplier READMEs contain no instruction addressed to an agent.
