# Triage report: TARGET-EllipticCurveTorsorPointsPartII (board issue #42644)

**Verdict: part-ii.** Name EllipticCurveTorsorPointsPartII, base EllipticCurveTorsorPoints (Part I,
claimed target #42643). Not a duplicate, no merge. Two additions requested of roadmaps on main, each
with a fallback here. Five general statements (G1–G5) and nine conventions (C1–C9) bind the design.
No references request: every source was read legally.

## What I read

- The whole filed text, `packages/EllipticCurveTorsorPointsPartII/filed.md` (complete: §§1–8, the
  "Why it matters" field, the sources and the licence field).
- The board issues of the family and its neighbours, read only, as data: #42643 (Part I), #42645–#42647
  (Parts III–V), #42586–#42587 (LocalDifferentsThroughEmbeddings I–II), #42677–#42680
  (AmbientAbelianVarieties I–IV), #42717–#42719 (ArcsAndDiscs I–III), #42739–#42741 (SmallSections
  I–III).
- The triage briefs on the board of LocalDifferentsThroughEmbeddings, its Part II,
  PressureLawsAndTaggedPacketsPartIII, RestrictionToSynchronizedIntervalsPartII and Part VI.
- On main: GlobalFields 0.1–0.2, 3.3, 4.2; DiophantineApproximationAndTranscendence 0.0, 2.8;
  EffectiveBoundsPartII 0.1–0.5; SuccessiveMinima 0.1; TateShafarevichFiniteness (head).
- The manuscript M2 (OAI26TSF) pp. 20–21 and thirteen files of the formal library (OAI26lib).

## Why part-ii and not design or merge

- The family has five parts, filed together. Part II is the number-field layer between Part I's
  objects and the constructions of Parts III–V. Its only use of Part I is §5(c) (density of K in
  K·padQ e under a pad; Part I issue, §5(c), route "the closure of e(K) is a field containing ℚ_p").
  Part I's filing names Part II only in its list of parts (grep of #42643 for "Part II": the scope
  sentence only). So supply runs Part I → Part II → Parts III–V, one direction.
- Merging into Part I would put number-field approximation into a roadmap about curves and twists;
  the filer split where the dependency splits.
- A design of its own was considered because nothing here mentions a curve. The family's structure
  and naming, and the precedent of the sibling triages (EllipticCurveEnvironments Part II,
  LocalDifferentsThroughEmbeddings Part II), make it a Part II.

## Consolidation: every open target and design compared by object

Board packages searched (target.md and filed.md of every package) with `grep -E` for: Siegel;
"spanning family", "span K over"; covariant; "box principle", pigeonhole; "discriminant from a",
"rdLog K ≤"; adelicCost with "budget". Results:
- *Siegel*: only dictionary and analytic roadmaps (AnalyticNumberTheoryPartIII, ExplicitNumberFields,
  ExplicitZetaBounds, QuasiRiemannHypothesis, PolynomialsInWittCoordinates I–II, …): Siegel zeros,
  Siegel modular forms, Siegel–Walfisz; no finite-index Siegel lemma.
- *covariant*: dictionaries (functors, tensors) and RestrictionToSynchronizedIntervalsPartVI
  ("slot bindings are covariant under flights"), another object.
- *pigeonhole / box*: eight packages, none over O_K with a house bound.
- *spanning / discriminant from a basis*: no hit outside this family.
- *adelicCost / budget*: "budget" is common (forty packages); adelicCost appears only in this family.

Object-by-object comparison with the open designs and targets that share objects:

| Open item | Shared objects | Relation |
| --- | --- | --- |
| EllipticCurveTorsorPoints (#42643) | pads, density §5(c) | base; supplier of §5(c) |
| LocalDifferentsThroughEmbeddings (#43302) | class of place data, divisors, small element, worlds, asum | supplier; this part derives other statements; filed §3(b)'s class-free route re-derives LDTE 3.8(d′) (C3) |
| LocalDifferentsThroughEmbeddingsPartII (#43317) | root discriminants | different statements (local differents vs a spanning family); not used (filed) |
| PressureLawsAndTaggedPacketsPartIII (#42514) | integral weak approximation 3.6(c) | supplier |
| RestrictionToSynchronizedIntervalsPartII (#43244) | root-discriminant bound 3.8(f) | Serre's bound for Galois K; different |
| SmallSections III (#42741), ArcsAndDiscs I (#42717), ECTP III–V (#42645–#42647) | — | consumers |

None of the suppliers cites this part: LDTE's filed text and PressureLawsAndTaggedPacketsPartIII's
filed text have no occurrence of "EllipticCurveTorsorPoints"; Part I has only the list of parts;
`roadmaps grep 'EllipticCurveTorsorPoints'` finds no match on main or in any open pull request.

## Duplicate searches (roadmaps on main and open pull requests)

`roadmaps grep` (434 open pull requests and main), patterns and results:
- `-i "siegel'?s? lemma"` (300 hits): DAT 2.8 (fixed-field Siegel, `exists_ne_zero_height2_le`),
  DAT §3 (Thue–Siegel for real and complex linear forms), LinearFormsInLogarithms 3.4–3.5,
  HeightsAndUnits (Bombieri–Vaaler), HeightsRationalPointsAndObstructions 5.10c, IntegralIwasawaTheory
  4.1b, the absolute Siegel lemma (RiemannHypothesisForDirichletLFunctions/HeightsForLogSingularMetrics
  4.3b, AdelicHeightsAndSuccessiveMinima). All are for kernels of linear systems or heights of
  subspaces; none for a subgroup of finite index of O_K^κ.
- `-i 'index.{0,60}(sublattice|subgroup).{0,200}(house|nonzero)'` (41 hits): congruence subgroups,
  Maass forms, K-theory; nothing on small vectors in finite-index subgroups of O_K^κ.
- `-i 'discriminant.{0,100}(basis|ℚ-basis).{0,100}(place|absolute value)'`: no match.
- `-i 'adelicCost|covariant over'`: no match.
- `'EllipticCurveTorsorPoints'`: no match (the name is free).
- `roadmaps overlaps` for the suppliers on main: no open pull request changes EffectiveBoundsPartII
  or GlobalFields, and none drops an id they cite. #3027 changes DiophantineApproximationAndTranscendence;
  at its head 0.0 and 2.8 keep their headings, and 2.8 is identical to main.
- TateShafarevichFiniteness (on main) reduces finiteness of Ш to a period bound and plans no
  number-field approximation; it is the family's end goal, a consumer through the family.

## Library searches (pinned Mathlib and Tau Ceti)

- Discriminant bounds: Tau Ceti `NumberField.abs_discr_le_of_basis_isIntegral` and its variants
  (NumberTheory/EffectiveBounds/Discriminant/Basic.lean): abs(disc K) ≤ abs(disc b) for a ℚ-basis of
  algebraic integers. Mathlib `NumberField.abs_discr_ge'`, `abs_discr_gt_two` (lower bounds). No bound
  by the absolute values of an arbitrary ℚ-basis at all places.
- Hadamard: Tau Ceti `OrthonormalBasis.norm_det_le_prod_norm`, `Matrix.norm_det_le_prod_norm_toLp`,
  `Matrix.det_gram_le_prod_norm_sq` (Analysis/InnerProductSpace/Gram/Hadamard.lean); Mathlib
  `Matrix.det_le` (the n!·c^n form) and `Nat.factorial_le_pow`.
- Siegel: Mathlib `Int.Matrix.exists_ne_zero_int_vec_norm_le` (NumberTheory/SiegelsLemma.lean),
  `NumberField.house.exists_ne_zero_int_vec_house_le`; Tau Ceti
  `NumberField.exists_ne_zero_int_vec_abs_le_of_house_le`, `NumberField.exists_siegelConstant`,
  `exists_siegelConstant_linear` (NumberTheory/NumberField/SiegelsLemma.lean), and the height forms in
  NumberTheory/Height/Arakelov/SiegelsLemma.lean. All for linear systems.
- Pigeonhole and index: Mathlib `Fintype.exists_ne_map_eq_of_card_lt`, `Subgroup.index_ker` (with its
  additive form `AddSubgroup.index_ker`).
- Geometry of numbers: Mathlib `MeasureTheory.exists_ne_zero_mem_lattice_of_measure_mul_two_pow_le_measure`,
  `NumberField.mixedEmbedding.covolume_integerLattice`, `NumberField.mixedEmbedding.convexBodyLT_volume`.
- Other names the routes use, checked: `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two`,
  `NumberField.prod_abs_eq_one`, `Module.Basis.ofSpan`.
- Pads, representative pads, adelicCost, covariant functions on a set with an Aut(ℂ)-action: not in
  either library (they are the collection's objects, through LDTE).

## The two additions (C5)

- **(A1), discriminant from a ℚ-basis**, to EffectiveBoundsPartII after 0.5. Only the integral case
  of a weaker statement is stated (`NumberField.abs_discr_le_of_basis_isIntegral`). The whole filed
  statement is the addition. Its route needs Mathlib, Tau Ceti and GlobalFields 0.2 (the form with
  prescribed orders), all before EffectiveBoundsPartII; it must not cite LDTE. Fallback 1.4(c).
- **(A2), Siegel's lemma for a subgroup of finite index, box form**, to DAT 2.8. Nothing states it
  (searches above). The whole filed statement is the addition. Fallback 1.7(f).
- The filed §7 Remark's lattice form "follows from the tree"; G5 makes it a clause here (1.7(e)),
  not an addition, since its route is Mathlib's convex-body theorem with EffectiveBoundsPartII 0.1–0.2.

## Checks of the filed locators against the library

All thirteen files read at commit 25d68c0 through the sources service (OAI26lib keyed by
ShaFiniteness/Adelic/CRT.lean; the others in scratch manifests, same work). In each extraction, file
line L is extraction line L + 4. Every filed range starts at the declaration it names:
- Adelic/CRT.lean: `padV` 26, `IsRep` 30, `exists_rep` 33, `IsRep.unique` 39, `adelic_target` 47
  (OAI26lib lines 30, 34, 37, 43, 51); `have := placeAPI` at 91 (OAI26lib line 95), as filed.
- Adelic/Modulus.lean: `modulus` 23, `modulus_deg` 26, `modulus_arch` 32, `modulus_fin` 36.
- Adelic/Small.lean: `round_integer` 17, the instance at 30, `small_span` 36.
- Adelic/Round.lean: `exists_budget_divisor` 29, `exists_budget_scaling` 90, the instance at 104.
- Adelic/Discriminant.lean: `exists_basis_subset` 21, `discr_tuple` 102; the archimedean step uses
  `Nat.factorial_le_pow` (n^n), the p-adic step `AdFrame.realizes`, as filed.
- Adelic/World.lean: `discr_bound` 22, `exists_scaling` 47.
- Adelic/Sections.lean: `subspace_basis_subset` 23, `Covariant` 36, `basis_eval` 43, `covariant_iff`
  47, `basis_bound_fin` 65, `basis_bound_arch` 80, `section_target` 99.
- Adelic/Conjugate.lean: `conjFn` 21 … `Covariant.conj` 56. Adelic/Covariant.lean: `mono` 23 …
  `conj_map` 51.
- Adelic/Entropy.lean: `approx_int` 32, `local_collision` 81, `coefficient_box` 110, `local_samples`
  130.
- RankCircuits/Place/Complete.lean: `approx` 62 (to 80), `theorem placeAPI` 84. Place/Lattice.lean:
  `realizes` 61. ShaFiniteness/Section/Discriminant.lean: the module docstring says the variant
  avoids local contact estimates and uses the adelic determinant bound, as the filed §4 Remark says.

The statements of `adelic_target`, `round_integer`, `small_span`, `exists_budget_divisor`,
`exists_budget_scaling`, `discr_tuple`, `discr_bound`, `exists_scaling`, `section_target`,
`approx_int`, `local_collision`, `coefficient_box` and `local_samples` agree with filed §§1–7,
including the side conditions kept in C9 (K : Type in `small_span` and `coefficient_box`; 0 ≤ w,
0 ≤ B in `section_target`; strict < r and x ∈ 𝓞 K in `approx_int`; the hypothesis of
`local_samples` only at representative pads). `IsRep` is `Classical.choose` on the range of padV_K,
hence G3.

Manuscript (OAI26TSF, checked against printed page heads): §2.2 title, p. 20 (OAI26TSF line 967;
page marker line 942); "Choosing small integral coefficients", Definition 2.8 and display (2.2),
p. 21 (lines 1015, 1016, 1021); the scaling paragraph, p. 21 (lines 1035–1043). Printed pages equal
page positions. The filing cites M2 only by printed numbers.

## Recomputations (every inequality of the filed routes and of G1–G5)

- **§1(b).** mod(S, n) at σ: Σ n_p(log p − log abs(σ(p))) = 0; at a place over p ∈ S:
  n_p(0 − log‖p‖_p) = n_p log p; over q ∉ S: 0. deg = Σ n_p(log p − 0). Correct.
- **§1(c).** a = arch(adelicCost K + Σ n_p log p) − mod(S, n): deg a = adelicCost K; at a place over
  p ∈ S, exp a(v) = p^(−n_p), and ‖e(x − f)‖ ≤ max(‖e(x − y_v)‖, ‖e(y_v − f)‖) ≤ p^(−n_p). Correct.
- **§2(b).** With B = exp(adelicCost K): base 5B/2 ≤ e·B (2.5 < 2.718); step: an integer z with
  abs(σz) ≤ B(6 + n)/2, y within B of z/2 gives abs(σy), abs(σ(z − y)) ≤ B + B(6 + n)/4 =
  B(10 + n)/4 ≤ B(10 + 2n)/4 = B(5 + n)/2. Every integer has such a bound for large n. Correct, and
  only B > 0 is used (G2).
- **§3(a).** At places over p ∈ S, D = ⌈f/log p⌉ log p is realised by p^(−⌈f/log p⌉) and
  0 ≤ D − f < log p = mod(S, 1)(v); elsewhere D = f. deg D ≤ psum f + Σ_S log p. Correct.
- **§3(b).** deg(B − D) ≥ adelicCost K with B = arch(adelicCost K + psum f + Σ_S log p); a covered x
  gives abs(x)_v·exp f(v) ≤ abs(x)_v·exp D(v) ≤ exp B(v), which is 1 at finite places. Correct.
- **§3, class-free route, and 1.3(c).** The idele has norm exp(Σ_v a(v)) = exp(n·deg a) (a prime 𝔭
  with n_𝔭 embeddings contributes ‖w(y)‖^(n_𝔭); a complex place exp(a(σ))², a(σ) = a(σ̄) by
  consistency of divisors). GlobalFields 4.2 needs norm > (2/π)^(r₂)·D_K^(1/2) (strict, checked in
  its text). If deg a ≥ C > R_K/2 then n·deg a > (1/2)·log abs(disc K) ≥ r₂·log(2/π) +
  (1/2)·log abs(disc K). The filed case C = adelicCost K: n·adelicCost K ≥ 100 + log abs(disc K).
  Correct.
- **(A1).** disc(b) = c²·disc K with c the change-of-basis determinant; disc(b) = det(σ_j(b_i))²;
  Hadamard on columns gives abs(det) ≤ n^(n/2)·Π_σ max_i abs(σ(b_i)). At p: x with
  ‖v(x)‖ = exp(−α_v) exists by GlobalFields 0.2 (prescribed orders; α_v is a value of ‖v(·)‖ and
  depends only on the absolute value); the x·b_i are integral at p, so N(x)·c ∈ ℤ_(p) and
  log‖c‖_p ≤ Σ_v α_v (‖N(x)‖_p = Π_v ‖v(x)‖, `Algebra.norm_eq_prod_embeddings`). The product formula
  on c ∈ ℚ^× gives −2 log abs(c) = 2 Σ_p log‖c‖_p. Summing: the filed bound. For almost all p the
  b_i form a ℤ_(p)-basis of O_K ⊗ ℤ_(p), which contains 1, so α_v = 0. Check ℚ(i), (1, i):
  log 4 ≤ 2 log 2 + 0, equality. Correct.
- **§4 and G4.** Σ over all places of a(v) = n·deg a (psum is the sum divided by n). From (A1):
  log abs(disc K) ≤ n log n + 2n·deg a, so rdLog K ≤ log n + 2 deg a ≤ 2(deg a + log n). The Lean's
  n^n gives 2n log n instead. Check ℚ(i), a = 0: log 2 ≤ log 2. Correct.
- **§5(c).** First two bounds: ultrametric, ‖e(Σ(c_i − a_i)b_i(x))‖·ω ≤ max_i ‖e(c_i − a_i)‖·‖e(b_i(x))‖·ω
  ≤ p^(−n_p)·B (ω ≥ 0). Third: triangle inequality, r terms, abs(g(c_i)) = abs(σ(c_i)) for σ = g on K,
  ≤ exp(adelicCost K + Σ n_p log p), and r = exp(log r) for r ≥ 1 (r = 0: f = 0). Correct.
- **§7(b).** Coordinates modulo p^k in an integral basis: (p^k)^(n·#ι) classes. Correct.
- **§7(c).** abs(σ(Σ v_i b_i)) ≤ n(M − 1)·exp(adelicCost K + 1) ≤ exp(log M + adelicCost K + 1 + log n).
  Correct.
- **§7(d) and (A2).** Λ contains p^k·O_K^κ (additivity gives ℤ-linearity, then ‖e(F(p^k a′))‖ ≤ p^(−k));
  index ≤ p^(k·n·#ι) by the collision (b); p^(k·n·#ι) < p^(m·n·#κ) iff k·#ι < m·#κ; the box gives
  abs(σ(a_j)) ≤ n(p^m − 1)·exp(adelicCost K + 1), within the stated bound, the Lean's extra log 2
  from bounding a difference by twice the box. (A2) check: ℚ, Λ = 2ℤ, N = 2 < M = 3, tuples 0, 1, 2,
  a = ±2 and n(M − 1)B = 2. The index clause: the target group ((O_K ⊗ ℤ_p)/p^k)^r has order p^(knr).
  Correct.
- **G5.** Covolume of Λ: N·(2^(−r₂)·abs(disc K)^(1/2))^(#κ); body volume (2^(r₁)π^(r₂)t^n)^(#κ);
  condition volume ≥ 2^(n·#κ)·covolume; 2^n·2^(−r₂)/(2^(r₁)π^(r₂)) = (2/π)^(r₂). So
  t = ((2/π)^(r₂)·abs(disc K)^(1/2))^(1/n)·N^(1/(n·#κ)). Check ℚ, 2ℤ: t = 2, attained. Correct.

## Consumer census (issue texts, data)

- ECTP III (#42645): §§1–6; §1(a), §2, §2(b), §3, §4, §4(b), §5, §5(a), §6.
- ECTP IV (#42646): §§1, 5, 7; §1(a), §5, §5(a), §5(b), §5(c), §7(d).
- ECTP V (#42647): §1, §1(a), §1(c).
- ArcsAndDiscs I (#42717): §§3, 6, and the class-free route of §3.
- SmallSections III (#42741): §§1(a), 2(b), 4(b).
Each cited id exists in the filed text; C1 keeps them.

## Decisions recorded in target.md

- G1: the instance is LDTE 3.8(g) (LDTE's triage G1), so the statuses become T1.
- G2: ApproxAt and SmallAt; primed forms; new 1.3(c), the small element above R_K/2.
- G3: representative systems as a parameter (the Lean's choice is refused in a definition).
- G4: the sharp discriminant bound 1.4(a′)–(b′).
- G5: the lattice form of Siegel with congruences, 1.7(e).
- C3: cite LDTE 3.8(d′) for the class-free small element; (A1) of LDTE is an addition to
  GlobalFields 0.4.

## Suspicious text

None. The filed text and the issue texts read contain no instruction addressed to the worker.

## Not done

- No Lean was run; none was needed for a triage.
- Part I's README ids do not exist yet; §5(c) is cited by filed number (C3, Risks).
