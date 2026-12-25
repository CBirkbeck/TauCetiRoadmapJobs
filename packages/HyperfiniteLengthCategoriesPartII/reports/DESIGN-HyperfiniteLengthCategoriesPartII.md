# Design report: HyperfiniteLengthCategoriesPartII

Deliverables: `packages/HyperfiniteLengthCategoriesPartII/design/README.md`,
`packages/HyperfiniteLengthCategoriesPartII/design/plan.json` (5 layers, 13 targets, 42 tests,
0 gaps) and `packages/HyperfiniteLengthCategoriesPartII/sources.toml` (two keys, unchanged except
`cited_for` and the wording of OAI26lib's `locator`).

## What the design covers

All fourteen filed sections, in five layers named by their mathematics, numbered L.N with N the
family's section number (§N of the family is L.N here, clause letters kept):

- Layer 1, orders of magnitude and scales: 1.1 (laws of the four comparison relations in every
  ordered field; the relations themselves are ValuationsOfOrderedFields §2.3, recalled as 1.1(a)),
  1.2 (horizon, scales, value, order, moderate and tiny elements, testability through the horizon,
  plus the general form 1.2(f) for an ordered field and an infinite element), 1.4 (density, mid,
  plus property (S) of ℝˢ as 1.4(c)). The filed §3 is HyperfiniteLengthCategories §13 and has no
  section here (Conventions, Numbering).
- Layer 2, the residue field at a scale: 2.5 (C_G, approximation, intermediate values, plus real
  closedness of ℝˢ as 2.5(d)), 2.6 (R_G, val, res, √, plus the general form 2.6(d) for a convex
  ring of an ordered real closed field), 2.7 (the law of R_G, lifts, legal maps, small types).
- Layer 3, extrema and meshes: 3.8, 3.9.
- Layer 4, internal measures and residue sums: 4.10 (plus 4.10(e), the weights in Mathlib's
  `Finsupp` form), 4.11, 4.12, 4.13.
- Layer 5, fixed scales and internal permutations: 5.14.

Decisions binding the design (triage items G1–G10 checked and applied):

- **G1 (filed numbers).** Kept: §N is L.N, so every id the forty-one citing targets use exists
  (§12(b) is 4.12(b), §14(c) is 5.14(c), and so on); §1(a) is 1.1(a) (a citation of
  ValuationsOfOrderedFields §2.3), §3 is HyperfiniteLengthCategories §13 (Conventions).
- **G2 and G3 (ValuationsOfOrderedFields).** The relations are imported; 1.1(b) keeps its laws with
  the filed route through ValuationsOfOrderedFields §§2.1 and 2.3. 1.4(a) is proved by
  ValuationsOfOrderedFields §4.2(c) with §4.1(c) once 1.4(c) holds; 2.5(a)–(b) by §3.3(a)–(b) once
  2.5(d) holds; 2.6 by §3.3(b) read through its definitions. The library's own routes (saturation
  for legal predicates in 1.4, the Newton steps without henselianity in 2.5) are named as the
  library's in one sentence each, not planned a second time. The general forms 1.2(f) and 2.6(d)
  are added targets beside the filed ℝˢ statements, which are their case K = ℝˢ.
- **G3, ids.** The filed "V §k" ids are the board design numbers before ValuationsOfOrderedFields
  was ported; at its open head (#8690 at 9d03372) they are: V §3 → §2.1; V §5(a), (d) → §2.3(a),
  (d); V §8 → §3.3; V §9 → §4.1; V §10 → §4.2; and V §6(a) is RealRootCountingAndIsolation §1.1
  (on main), as that roadmap's own Conventions say. Each was read at that head.
- **G4.** (S) for ℝˢ is 1.4(c); real closedness of ℝˢ is 2.5(d). Both are clauses of the filed
  sections, not new sections.
- **G5.** 4.10(a) keeps the filed functional definition and adds 4.10(e), the bijection with the
  nonnegative elements of `Finsupp` I →₀ ℝ under which E(f) is `Finsupp.linearCombination` ℝ f w
  (`Mathlib/LinearAlgebra/Finsupp/LinearCombination.lean:54`, `linearCombination_apply` :59); no
  second finite-sum calculus is planned.
- **G6 (NonstandardExtensionsAndTransfer).** Part I has no design, so nothing establishes its
  universe as a nonstandard extension in that roadmap's sense; as filed, N stays a comparison. Its
  ids at its open head (#8484 at 5eb3800) follow its own convention (§n is §k.n): the filed N
  §3(c), §4(e), §5(d)–(e), §6, §10(d), §11(e) are §§2.3(c), 3.4(e), 3.5(d)–(e), 3.6, 5.10(d),
  5.11(e), named in Scope and ownership only, never on a *Needs:* line.
- **G7.** Part I is cited by the family's numbers §1–§13 (no design exists to map them).
- **G8.** 5.14(c) uses HyperfiniteLengthCategories §3(c) as filed there: horizonCount(m) =
  ⌈exp(exp((57/100000)·log 2^(2^(m^510000001))))⌉ (Part I's filed §3(c), read in
  `packages/HyperfiniteLengthCategories/filed.md`), so the inner power at m = idx is Q_K.
- **G9.** The smaller scale of 4.13 is F with h = v(F); "small at G" is distinguished from Mathlib's
  universe-smallness in the Conventions; no README Lean name of this roadmap is backticked.
- **G10.** No *Needs:* line names Parts III–VI or any consumer.

## The supplier HyperfiniteLengthCategories (Part I): why the section check reports it

Part I is a board target (triage verdict `design`, claimed) with no design, not on main, not in an
open roadmap pull request and not in `merge-order/ORDER.txt`. The filed text cites it throughout
(its §3 is "cited from Part I §13"; every Needs line names Part I sections), and the citations are
carried as filed. The section check therefore reports every *Needs:* citation of it as
`UNRESOLVED … HyperfiniteLengthCategories §N: no roadmap has that name` (73 lines, below), and the
dependency check does not see the edge.

I did not move Part I's statements down into a Layer 0 of this roadmap. They are the whole
construction of the collection's universe (samples and the plane ultrafilter, fresh coordinates,
worlds and stages, germs of bounded support, internal types at every level, the transfer calculus
with the quotation, hyper arithmetic, the horizon, testable types, legality and its closure rules,
saturation: Part I's thirteen filed sections), which Part I's own filed target owns and whose design
job is under way; restating them here would make a second owner of a whole roadmap. Every statement
here uses Part I only through the facts listed under "From TauCetiRoadmap.HyperfiniteLengthCategories"
in the README. The citations resolve when Part I's design is accepted: the intake places it after
its last supplier (NonstandardExtensionsAndTransfer, ORDER.txt line 520), which is before this
roadmap's place (after ValuationsOfOrderedFields, line 519, or after Part I). An earlier accepted
design of this board in the same situation (SimultaneousFeasibilityOfPricesPartII, citing its
board-only base part) was handled the same way; its package later moved the base part's vocabulary
into a Layer 0 when the base part was still unavailable. **For the worker:** if Part I is still
not in the merge order when this roadmap is packaged, the package must either wait for it or move
down exactly the Part I facts listed in the README's supplier contract for it (§3(c), §§4–13), each
section naming where in HyperfiniteLengthCategories it belongs.

## Adversarial pass

Each row: the statement, the instances tried, the values computed, the result and the change.

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Convention s_g = max(2, \|g\|) | g = 1/2, with and without the cap | with cap s = 2, 2 ≤ 2¹ so 2 ≼_(1/2) 1; with \|g\|: 2 ≤ (1/2)ⁿ for no n | cap needed | witness in Conventions |
| 1.1(b) ≼ laws | sums with common bound s ≥ 2; x ≼ 0 | \|x+y\| ≤ (sᵃ+sᵇ)\|z\| ≤ s^(max+1)\|z\|; \|x\| ≤ sⁿ·0 ⇒ x = 0 | hold | none |
| 1.1(b) ≺ ⇒ \|x\| < \|y\|, y ≠ 0 | n = 0; y = 0 | ¬(\|y\| ≤ \|x\|) gives \|x\| < \|y\|; y = 0 gives 0 ≼ x, so ≺ fails | holds | none |
| 1.1(b) ≤ₐ product law | c = −1, x = 1, y = 2 | max(−1+2, 0) = 1, not ≺_g 1 | c ≥ 0 needed | negative-control Check |
| 1.1(b) =ₐ product law | c ∈ P_g, x − y ∈ m_g | c(x − y) ∈ P_g·m_g ⊆ m_g | holds | none |
| 1.1(b) change of scale | ℝ(t): g = t, h = 2 and g = 2, h = t | t ≼_t 1 (n=1); t ≼_2 1 fails; s_2 = 2 ≼_t 1; s_t = t ≼_2 1 fails | consistent | Check |
| 1.1 in ℝ | archimedean, m_g = {0} | x ≺_g y iff x = 0 ≠ y; =ₐ is equality | consistent | Check |
| 1.2(a) | idx > std n ∀n | H ≥ idx > 2ⁿ for all standard n, so 1 ≺ H and H > 0 | holds | route wording fixed to strict |
| 1.2(b) value at ⊥ | 0 ∼ 2? | 0 ≼_2 1; 2 ≼_0 1 since s_0 = 2 | ⊥ ∋ 0, so \|r_⊥\| may be 0; v(⊥) := 2 needed | non-example Check |
| 1.2(b) v(of x) ∼ x | x = idx³ | of(idx³) = of(idx), v ∼ idx ∼ idx³ | holds | none |
| 1.2(c) order | of(idx) vs of(idx²), of(2^idx) | idx² ≤ idx², idx ≤ idx²: equal; 2^idx > idxⁿ ∀n: strict | holds | Check |
| 1.2(c) < is the strict order | G < G′ := 1 ≺_v(G) v(G′) | = ¬(v(G′) ≼_v(G) 1) = ¬(G′ ≤ G) | consistent | none |
| 1.2(d) of(x) ≤ G iff moderate | x with \|x\| ≤ gⁿ | v(of x) ≤ s_x^m ≤ g^(nm); conversely \|x\| ≤ v(of x)^m ≤ g^(km) | holds | none |
| 1.2(d) monotonicity directions | G > ⊥, x = g, x = 1/g | g moderate at G not at ⊥; 1/g tiny at ⊥; \|1/g\| < g^(−2) fails | directions as stated | Check |
| 1.2(d) std r | r = 0, r = 10⁶, r = 10⁻⁶ | 0 ≼ 1; 10⁶ ≤ 2²⁰; 1 ≤ 2²⁰·10⁻⁶ | hold | none |
| 1.2(e) | I = [horizonN], [2^horizonN] | H ≼_H 1 (n=1); 2^H ≤ Hⁿ fails | consistent with testability | Check in 4.10 |
| 1.2(f) general form | K = ℝ(t), H′ = t² | scales below t²: only [2] ([t] = [t²] not below) | holds, degenerate | Example |
| 1.4(a) density | ⊥ < of(idx) | t = 2^⌊√log₂ idx⌋: tⁿ < idx for standard n, t infinite | a scale strictly between | Check |
| 1.4(a) without (S) | ℝ(t) | classes [2] < [t], nothing between | (S) is what is used | Check |
| 1.4(c) (S) | p_n = X − n | finitely satisfiable; saturation gives an infinite x | holds in ℝˢ | none |
| 1.4(b) mid | G = G′ | mid(G, G) = G, no gap claimed | consistent | none |
| 2.5(a) | G = ⊥ | C_⊥ = std(ℝ) (VOF §3.3(c)) | holds | Check |
| 2.5(a) uniqueness (plausible wrong: unique) | G > ⊥: std(ℝ)(g), std(ℝ)(g + 1/g) | both moderate (p(u)/q(u) ≤ C·(2g)^k); a common one would contain 1/g, tiny ≠ 0 | not unique: a choice | Check |
| 2.5(a) nonzero not tiny | c ∈ C_G, c ≠ 0 | 1/c ∈ C_G moderate ⇒ \|c\| ≥ g^(−n) | holds | none |
| 2.5(b) | x = H | H − z not moderate for z ∈ C_G | moderateness needed | Check |
| 2.5(c) closed form | x = y, p(x) = 0; p ≡ c ≠ 0 | root z = x; hypothesis min ≤ 0 ≤ max fails for c ≠ 0 | closed form right, strict form wrong | Check |
| 2.5(d) real closed | p(a)p(b) < 0 | (c) gives z with p(z) = 0, z ≠ a, b ⇒ z ∈ (a, b): RRCI §1.1 | holds | none |
| 2.6(a) order through values | x, y ∈ C_G | max(x − y, 0) ∈ m and C ∩ m = {0} ⇒ x ≤ y | holds | none |
| 2.6(a) relations in R_G | k ∈ R_G | val(s_k) = s_(val k), val ordered embedding | holds | none |
| 2.6(b) res monotone? (plausible wrong: on all of ℝˢ) | ⊥, x = 1, y = idx | res(idx) = 0 < 1 = res(1) | needs moderate args | Check |
| 2.6(b) quotient law | x tiny ≠ 0, y = x | res(x/x) = 1, res x/res x = 0/0 = 0 | non-tiny denominator needed | Check |
| 2.6(b) inverse law | x tiny ≠ 0; x not moderate; x = 0 | res(1/x) = 0 = 1/res x in each case | holds for all x with 1/0 = 0 (filed hypothesis not needed for inversion alone) | noted in Check; statement kept as filed |
| 2.6(b) res(−x) | x = idx at ⊥ | res(−idx) = 0 = −res(idx) | holds | none |
| 2.6(c) √ | x = −1 | √(−1) = res(√(−1)) = 0; 0² = max(−1, 0) | holds | none |
| 2.6 R_G archimedean? | G > ⊥, res(g) | res(g) − n = res(g − n) > 0 ∀ standard n | not archimedean for G > ⊥ | Check |
| Layer 2 Example at of(idx) | x = 1/idx, x = 2^(−idx) | 1/idx < idx^(−2) fails: not tiny; 2^(−idx) < idx^(−n) ∀n: tiny | first draft wrongly used res(idx + 1/idx) = res(idx) | Example corrected to 2^(−idx) |
| 2.6(d) general form | K = ℝˢ, A = P_g, C = C_G | gives (a)–(c) | consistent | none |
| 2.7(a) every element legal | y ∈ R_G | witness constant val y, moderate, res(val y) = y | holds | none |
| 2.7(c) calculus without equality (plausible wrong: equality legal) | u_i = 2^(i − horizonN), i ∈ [horizonN + 1] | res u_0 = 0, res u_H = 1; least i₀ outside Z gives res u_(i₀) = 2·0 | equality, comparison not legal (via Part I §10(c)) | Check (M2 Ex. 7.9) |
| 2.7(d) small ⇒ testable | I = [std 5], [idx], [horizonN] | 5 ≤ g; idx ≤ v(of idx); H moderate at no scale | small ⇒ testable, not conversely | Check |
| 3.8(a) ε_G | G = ⊥; candidate 1/g | ε_⊥ = 2^(−(idx+1)) infinitesimal; \|1/g\| < g^(−1) false | infinite exponent needed | Check |
| 3.8(b) near-maxima | ℕˢ, f(n) = 1 − 1/(n+1) | sup 1 not attained; near-maxima exist | exactness not claimed in ℝˢ | Check |
| 3.8(c) | I empty | saturation hypothesis fails at n = 0, bound exists | holds | none |
| 3.8(d) | I empty | b = ε_G | holds | Check |
| 3.8(e) | I empty | no maximiser | nonempty needed | Check |
| 3.9(b) mesh | x = 1; x = 1/3 | i = H − 1, \|w − 1\| = 1/H; i = ⌊H/3⌋, \|i/H − 1/3\| < 1/H | holds | Check |
| 3.9(d) cut lemma, route | b finite / b infinite | φ(x*) ≥ r ⇒ min(r, f(x*)) ≥ r/2; x* finite; φ(x*+1) − φ(x*) ≥ d > 0 | route valid | none |
| 3.9(d) hypothesis 1 ≼ r | G > ⊥, δ = 1/res g, f = max(0, δ − δ²x), r = δ/2 | f ≤ δ infinitesimal; f(res g) = 0; finite x: f(x) = δ − δ²x > δ/2 | conclusion fails: 1 ≼ r needed | negative-control Check |
| 3.9(e) cap | ⊥ | cap(t) = 2t/H, residues onto [0, 2] | holds | Check |
| 4.10(a) weights | E = 2δ_a + 3δ_b | w = (2, 3), mass 5 | holds | Check |
| 4.10(a) monotonicity (plausible wrong: drop it) | E(f) = f(a) − f(b) | weight −1 at b | monotonicity gives w ≥ 0 | Check |
| 4.10(a) Cauchy–Schwarz | count{a,b}, f = 1_a, g = 1_b; f = g | 0 ≤ 1; equality | holds | Check |
| 4.10(c) slim | count([H²]), count([2^H]) | H² ≤ H²; 2^H > Hⁿ | slim / not slim | Check |
| 4.10(e) | w ∈ I →₀ ℝ, w ≥ 0 | E_w(f) = Σ w(i)f(i) = linearCombination ℝ f w (`linearCombination_apply`) | matches Mathlib | none |
| 4.11(b) mass condition | count([H]), f = 1/H, g = 0 | f =ₐ_g g pointwise; ∫f = 1, ∫g = 0; mass H not ≼_g 1 | condition needed | negative-control Check |
| 4.11(b) mass 0 | μ = 0 | ∫f = 0 | holds | none |
| 4.11(c) junk | f without legal approximation | ∫ᴿ = 0 | definition, laws assume legal f | Check |
| 4.11(e) expectation | uniform on [H], i ↦ res(i/H) | Σ i/H² = (H − 1)/(2H), res = 1/2 | holds at every scale | Check |
| 4.12(b) | [std 5], f = res(i) | Σ = ofReal 10 | holds | Check |
| 4.12(d) strict monotonicity of avg | testable non-small [H], spike 1 at 0 | avg = res(1/H) = 0 = avg 0 | small needed | negative-control Check |
| 4.12(d) normalisation | s = [H] | res(card s) = res(H) = 0 | light needed | Check |
| 4.12(d) mass tiny positive | μ = ε_G·δ_i | res(mass) = 0, ∫ᴿ f = res(ε_G·f(i)) = 0 | first identity reads 0 = 0 | none |
| 4.13(a) | I = [2], p(0) = ∅, p(1) = {0} | [f({0}) − f(∅)] + [f({0,1}) − f({0})] = f(full) − f(empty) | holds | Check |
| 4.13(b) through F < G | F = ⊥, δ = 1/res g on [std 5] | Σ = 5δ ≤ₐ_2 0, Σ > 0 | ≤ₐ_h weaker than ≤; exact only at F = G | Check |
| 4.13(e) | n = 0; n = idx at of(idx), f = res(min(i, idx)/idx) | 0 = f(0) − f(0); Σ res(1/idx) = res(idx)·res(1/idx) = 1 | holds | Check, Example |
| 5.14(a) | x infinite; log 2 | xⁿ < x^(n+1)/(n+1)! ≤ exp x; 0.5 ≤ 0.6931… ≤ 1 | holds | none |
| 5.14(b) gap | i = 0, j = 1 | Q_1/Q_0ⁿ = 2^(2^(idx²) − n·2^idx) > 2ⁿ | holds | Check |
| 5.14(b) 1 ≺_(log Q_i) Q_0 | (log Q_i)ⁿ ≤ 2^(n·idx^(i+1)) | < 2^(2^idx) = Q_0 as 2^idx > n·idx^(i+1) | holds | none |
| 5.14(c) horizon formula | m = idx in Part I §3(c) | inner power 2^(2^(idx^(K+1))) = Q_K | horizonN = ⌈exp L⌉ | Check |
| 5.14(c) i < K | i = K | L = Q_K^c ≤ Q_K, so 1 ≺_(Q_K) L fails | restriction needed | Check |
| 5.14(c) every Q_i below horizon | i ≥ K | log₂ L = c·2^(idx^(K+1)) > idx^(i+1) + n | holds | none |
| 5.14(d) Cloud below horizon | i = 0, i = 1 | Cloud_0 = exp(Q_K) > exp(L) + 1 ≥ H; Slack_1 ≺ L | i > 0 needed | Check |
| 5.14(d) log Slack bounds | floor | Slackbits ≤ Qbits_K/idx^i < Slackbits + 1; ×log 2 ≤ 1 | holds | none |
| 5.14(e) | Ej_0 | 2^(Qbits_K) = Q_K; Ejbits_j/Ejbits_i = Qbits_K^(j−i) infinite | holds | none |
| 5.14(f) | A = [std 3] | ★Perm(Fin 3), internal cardinality 6 | holds | Example |
| Context | 1.1 over ordered fields | Mathlib `IsStrictOrderedRing` in the Conventions; library uses Field + LinearOrder for the definitions only | in scope | none |
| Vacuity | every headline | each statement mentions scales, R_G, res, legal families or the measures defined here | none vacuous | none |
| Duplication | Mathlib `Hyperreal`, `ArchimedeanClass.*`, `IsRealClosed`, `Finsupp`; Tau Ceti | Mathlib's st and finite elements are the case ⊥ (Check of 2.6); no scale, convex ring at g, residue at a scale or hyperfinite measure at the pins | no duplication; 4.10 routed through Finsupp | 4.10(e) |

Imported lemmas checked at their sources: ValuationsOfOrderedFields §§2.1, 2.3(a), (d), 3.3(a)–(c),
4.1(a), (c), 4.2 and 4.2(c) at #8690 (its README, and its Suggested.lean for `HasPropertyS`,
`GrowthLE`, `exists_growthLT_between`, `maximal_subfield_isFieldOfRepresentatives`);
RealRootCountingAndIsolation §1.1 on main (README and `isRealClosed_iff_forall_exists_isRoot_Ioo`,
Suggested.lean:123). The step of 2.5(b) taken from ValuationsOfOrderedFields §3.3(b) is a stated
theorem there, for every ordered real closed field and every convex ring, which ℝˢ and P_g are
(2.5(d), ValuationsOfOrderedFields §2.3(a)).

## Library declarations checked at the pins

Mathlib 9a422c5: `IsRealClosed` (FieldTheory/IsRealClosed/Basic.lean:51), `intermediate_value_uIcc`
(Topology/Order/IntermediateValue.lean:597), `zorn_le_nonempty₀` (Order/Zorn.lean:126),
`Subfield.mem_iSup_of_directed` (Algebra/Field/Subfield/Basic.lean:473), `exists_lt_of_lt_csSup`
(Order/ConditionallyCompleteLattice/Basic.lean:265), `Finsupp.linearCombination`
(LinearAlgebra/Finsupp/LinearCombination.lean:54), `Finsupp.single` (Data/Finsupp/Single.lean:47),
`Finsupp.mapDomain` (Data/Finsupp/Basic.lean:264), `Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul`
(Algebra/Order/BigOperators/Ring/Finset.lean:138), the additive forms of `Finset.prod_insert`
(Algebra/BigOperators/Group/Finset/Basic.lean:49), `prod_union` (:145), `prod_sdiff` (:198),
`prod_range_div` (:934), `prod_bij` (…/Finset/Defs.lean:457), `prod_product` and `prod_sigma'`
(…/Finset/Sigma.lean:79, 45), `prod_comm` (…/Finset/Sigma.lean:120), all `@[to_additive]`;
`WellOrderingRel` (SetTheory/Cardinal/Order.lean:521), `Real.pow_div_factorial_le_exp`
(Analysis/Complex/Exponential.lean:284, namespace Real), `Real.exp_log`,
`Real.log_le_sub_one_of_pos`, `Real.one_sub_inv_le_log_of_pos`
(Analysis/SpecialFunctions/Log/Basic.lean:61, 309, 314), `Equiv.finite_left` (Basic/Finite/Prod.lean:66),
`Equiv` and `Equiv.Perm` (Logic/Equiv/Defs.lean:65, 93). Tau Ceti f98bd9c: nothing cited.

## Notions moved down from later roadmaps

None. (Part I is not later in the merge order but absent from it; see the section above.)

## Proposed Part IIs

None.

## Gaps

None (plan `gaps` is empty). Every prerequisite is a pinned Mathlib declaration, a section of
ValuationsOfOrderedFields at its open head, RealRootCountingAndIsolation §1.1 on main, a section of
HyperfiniteLengthCategories by the family's number (see above), or an earlier target here.

## Ownership against open work

Searched by object with `roadmaps grep -i --readme-only` (main and every open head): "residue field
at a scale" (only ValuationsOfOrderedFields, line 603, which locates the library's construction as a
comparison), "maximal moderate", "moderate subfield", "finite-support measure", "slim measure"
(no match), "below the horizon" (PlaneTreesAndDissections, homonym), "legal famil" and
"hyperfinite sum|set" and "internal permutation|bijection" (NonstandardExtensionsAndTransfer, its
own ultrapower objects, compared), "growth class" (ValuationsOfOrderedFields; SieveMethodsAndPrimePatterns,
homonym), "ring at a scale" (ValuationsOfOrderedFields §2.3; NonstandardExtensionsAndTransfer §0.13
as an example), "Hyperreal" (MetricUltraproductsOfNormedRings, ResolutionInPositiveCharacteristicPartV,
NonstandardExtensionsAndTransfer: Mathlib's ultrapower, not this universe), "telescop" (homonyms).
No other owner of scales below a horizon, R_G and res, legal residue families, residue integrals or
sums, or the collection's fixed scales. This roadmap owns them as the filed part of the family that
the consumers cite. `roadmaps overlaps HyperfiniteLengthCategoriesPartII`: "no roadmap
HyperfiniteLengthCategoriesPartII on main or in an open roadmap pull request" (no shared roadmap,
second copy or dropped id). The ids cited from ValuationsOfOrderedFields are those of its head
#8690; that pull request adds the roadmap, so they are its defining ids.

## Dependency check

    candidate: HyperfiniteLengthCategoriesPartII is not in the merge order yet; checked as if placed after ValuationsOfOrderedFields (the intake inserts it when its design is accepted)
    depcheck: 124 roadmaps, 562 edges, 0 problem(s)

No UPWARD and no CYCLE line. The edge to HyperfiniteLengthCategories is not seen by this check
(no such roadmap), as explained above.

## Section check

Exit 1, 73 findings against content main f01d4d639f67, every one of the single form
`UNRESOLVED: TauCetiRoadmap/HyperfiniteLengthCategoriesPartII/README.md:<line>:
HyperfiniteLengthCategories §N: no roadmap has that name`, at the *Needs:* lines 202–203, 252–253,
319, 391, 449, 529, 580, 678, 749–750, 829, 894 and 996 (by id: §3 ×1, §4 ×5, §5 ×10, §6 ×10,
§7 ×6, §8 ×9, §9 ×7, §10 ×7, §11 ×7, §12 ×7, §13 ×4). The first and last lines:

    UNRESOLVED: TauCetiRoadmap/HyperfiniteLengthCategoriesPartII/README.md:202: HyperfiniteLengthCategories §5: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/HyperfiniteLengthCategoriesPartII/README.md:996: HyperfiniteLengthCategories §8: no roadmap has that name
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ValuationsOfOrderedFields (#8690 at 9d03372)
    sections: 73 finding(s) against f01d4d639f67 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line and no unresolved citation of
ValuationsOfOrderedFields or RealRootCountingAndIsolation. The cause and its resolution are in the
section on Part I above.

Negative control, on a copy of the README outside the package: 1.1's *Needs:* line changed to
`ValuationsOfOrderedFields §§2.1 and 2.9; 1.7.` gives the 73 lines above and two more,

    UNRESOLVED: TauCetiRoadmap/HyperfiniteLengthCategoriesPartII/README.md:137: HyperfiniteLengthCategoriesPartII §1.7: mentioned in the README, never defined
    UNRESOLVED: TauCetiRoadmap/HyperfiniteLengthCategoriesPartII/README.md:137: ValuationsOfOrderedFields §2.9: not in the README
    sections: 75 finding(s) against f01d4d639f67 (…)

so the check reads both this roadmap's ids and ValuationsOfOrderedFields' ids at #8690.

`roadmaps resolve` on the README: one cross-roadmap lead (line 55, "HyperfiniteLengthCategories §13:
no roadmap … on main or in an open pull request", the same cause); Lean names found nowhere: none
(names outside TauCetiRoadmap not checked by that tool on this host; I checked the Mathlib names by
hand above).

## Sources

- **Read.** OAI26TSF (paper.pdf, the cached text): Definitions 5.21 and 5.22 on printed p. 80
  (OAI26TSF lines 3945–3966, running head line 3946), §7.3.3 on p. 131 (line 6498, the square-root
  sentence lines 6503–6504), Definition 7.8 with the paragraphs after it, Example 7.9 and Definition
  7.10 on p. 132 (lines 6506–6531); printed pages equal page positions. OAI26lib: the 26 restated
  files at commit 25d68c0, from the worker's cache (each a cached extraction of the file at that
  commit), every declaration named in the README's Locator lines found there; a grep of the 26
  files for `sorry`, `axiom` and `native_decide` gives 0 hits.
- `sources.toml`: both keys kept (same keys as the sibling manifests); `cited_for` now lists README
  sections; OAI26lib's `locator` says "files and declarations" (the README cites no line numbers).
  `sources check sources.toml`: 0 problem(s).
- **Could not read.** Nothing. No `needs-references.toml` was written.
- **Classical literature.** The classical facts used (intermediate value theorem, Zorn's lemma, the
  Cauchy–Schwarz inequality for finite sums, bounds for exp and log, well-orderings, finiteness of
  bijections of finite sets) are cited through their Mathlib declarations; real closedness through
  RealRootCountingAndIsolation §1.1 and fields of representatives through ValuationsOfOrderedFields
  §3.3, which cite their classical sources (Basu–Pollack–Roy; Aschenbrenner–van den Dries–van der
  Hoeven). Nothing is cited from memory.
- **New with the source.** References lists only OAI26TSF and OAI26lib. I take the statements of
  1.1(b), 1.2, 1.4(a)–(b), 2.5(a)–(c), 2.6(a)–(c), 2.7, 3.8, 3.9, 4.10(b)–(d), 4.11–4.13 and 5.14 to be
  new with the source collection as statements about its universe; 4.10(a) and 5.14(a) are standard
  facts written out; the added clauses 1.2(f), 1.4(c), 2.5(d), 2.6(d), 4.10(e) are this roadmap's.

## Suspicious text

None. The filed text, the triage and the supplier READMEs contain no instruction addressed to the
worker.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Statement or topic: Scope paragraph (six parts, headlines of the family, this entry's layers, assembly not stated) | Summary; Layer headings; Scope and ownership | reworded. The family's headlines (Part III §17(d), Part VI §9) are not restated: they are the consumers' and appear only as "the arena of views" of Parts III–VI in the Summary |
| Statement or topic: What the statuses mean | Conventions (Reading the library); "Status: T1" in every section | reworded; status carried as filed (T1 everywhere; §3 cited; every restated theorem except §5(c) a closed term in the files named). Line locators converted to file and declaration names |
| Statement or topic: General roadmaps (V and N) | Conventions; 1.1(a); routes of 1.1, 1.2, 1.4, 2.5, 2.6; Scope and ownership | reworded; V's ids followed to their names at ValuationsOfOrderedFields #8690 (V §3 → §2.1, §5 → §2.3, §8 → §3.3, §9 → §4.1, §10 → §4.2) and "V §6(a)" to RealRootCountingAndIsolation §1.1, where ValuationsOfOrderedFields places it; N kept as comparison at its ids (§k.n) |
| Statement or topic: Conventions (from Part I; RC, ER, NSA; M2) | Conventions (The universe; Reading the library) | reworded; carried as filed. Part I citations refused by the section check (UNRESOLVED, no roadmap HyperfiniteLengthCategories), recorded as explained under "The supplier HyperfiniteLengthCategories" |
| §1 Orders of magnitude, (a) | 1.1(a) | cited: ValuationsOfOrderedFields §2.3 (the same four relations with s_g = max(2, \|g\|), stated there for ordered fields; the filed "field with a linear order" level is the library's definitions only and no statement uses it) |
| §1(b) | 1.1(b) | reworded |
| §2(a)–(e) The horizon and the scales | 1.2(a)–(e); added 1.2(f) | reworded; Part I §§1–12 on the Needs line narrowed to its §§5–8 and 13, the ones the route uses (refused by the section check, as above) |
| §3 Countable saturation (cited from Part I) | Conventions (Numbering): §3(a)–(d) are HyperfiniteLengthCategories §13(a), (b) with (d), (c), (e) | cited: HyperfiniteLengthCategories §13 (refused by the section check, as above) |
| §4(a)–(b) Density of scales | 1.4(a)–(b); added 1.4(c) ((S) for ℝˢ) | reworded; the route cites ValuationsOfOrderedFields §4.2(c) with 1.4(c), the filed route named as the library's |
| §5(a)–(c) The coefficient field | 2.5(a)–(c); added 2.5(d) (ℝˢ real closed) | reworded; (c), filed as a remark, stated as a clause with its filed route; (b) routed through ValuationsOfOrderedFields §3.3(b), the filed Newton route named as the library's |
| §6(a)–(c) The residue field and the residue map | 2.6(a)–(c); added 2.6(d) (general form) | reworded |
| §7(a)–(d) Legal residue families; small types | 2.7(a)–(d) | reworded; the filed list of operations not asserted legal is carried as a sentence of (c); a Check adds that equality and comparison cannot be legal (M2 Example 7.9's argument) |
| §8(a)–(f) Extrema | 3.8(a)–(f) | reworded |
| §9(a)–(e) Meshes and maxima on intervals | 3.9(a)–(e) | reworded |
| §10(a)–(d) Internal finitely supported measures | 4.10(a)–(d); added 4.10(e) (Finsupp form) | reworded |
| §11(a)–(e) Residue integrals | 4.11(a)–(e) | reworded; N §11(e) named as a comparison (N §5.11(e)) |
| §12(a)–(d) Residue sums and averages | 4.12(a)–(d) | reworded |
| §13(a)–(e) Telescoping | 4.13(a)–(e) | reworded; the smaller scale g′ written F, h = v(F) |
| §14(a)–(f) Fixed scales; internal permutations | 5.14(a)–(f) | reworded; Part I §§1–7 on the Needs line read as its §§3–8 (§3(c) horizonCount and §8(a) horizonN are what (c) uses) |
| Why it matters (end goal) | Summary, first paragraph | reworded: the three end goals with their roadmaps, reached through Parts III–VI |
| Known sources | References; sources.toml (OAI26TSF, OAI26lib) | carried; TeX line numbers and file line numbers not used in the README |
| Suggested name | the roadmap's name | same |
| Licence class | sources.toml (Apache-2.0, author-page, certified) | carried |

## Beyond the filed text

- Added clauses: 1.2(f) (general form of the scales for an ordered field and an infinite element),
  1.4(c) (ℝˢ has (S)), 2.5(d) (ℝˢ is real closed), 2.6(d) (general form of R_G and res for a convex
  ring of an ordered real closed field), 4.10(e) (weights as nonnegative elements of `Finsupp`).
- Checks: 42 Check bullets in the README, of which the Checks at ⊥ of 1.2, 2.5 and 2.6 are the filed ones; the other 39 are added (listed in the adversarial table), among them
  the non-legality of equality on R_G, the non-uniqueness of C_G, and negative controls for the
  ≤ₐ product law, the cut lemma's 1 ≼ r, the mass condition of 4.11(b), small I in 4.12(d), i < K
  and i > 0 in 5.14.
- Examples at the end of every layer; Downstream consumers; supplier contracts with the exact
  ValuationsOfOrderedFields ids at #8690; the comparison with NonstandardExtensionsAndTransfer at its
  ids.

## Doubts about the filed text

- §6(b) states res(1/x) = 1/res x for moderate non-tiny x; with the field convention 1/0 = 0 it holds
  for every x ∈ ℝˢ (both sides 0 when x is tiny or not moderate). The statement is kept as filed (it
  is true); the Check of 2.6 records the stronger fact and that the quotient law does need the
  hypothesis.
- §7(c) says that comparison, equality, res on all of ℝˢ, total inversion and val are not asserted
  legal and that the file proves no counterexample. Both are true of the file; the argument of M2's
  Example 7.9 (Check of 2.7) shows that equality and comparison on R_G are in fact not legal, given
  HyperfiniteLengthCategories §10(c). Kept as filed; recorded as a Check.
- No filed statement was found false. The filed status (every route T1, the restated declarations
  closed) was checked against the 26 cached files (declarations present, no `sorry`, axiom or
  `native_decide`); the imports of those files were not opened.
