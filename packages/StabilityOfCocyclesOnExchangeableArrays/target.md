Verdict: design
Name: StabilityOfCocyclesOnExchangeableArrays
Base: none
Owner: none

## Scope

A new roadmap in one part. It is general mathematics (probability and finite-dimensional operator
algebra) with no arithmetic hypothesis. It owns one theorem and the two halves of its proof:

- **The vocabulary and the theorem (filed §1).** Let K be a group with a metric and a σ-algebra.
  The roadmap defines:
  - arrays t ∈ K^(ℕ×ℕ) and their reindexing R_(p,q) by two permutations;
  - finitary permutations, and finitary invariance of a measure;
  - the row ratio ρ^k_ij(t) = t(i,k)·t(j,k)⁻¹;
  - the defect D(μ) = ∫ d(ρ^0_01, ρ^1_01) dμ;
  - an ε-approximation of the row ratios by a cocycle, as filed §1(i) (i1)–(i10). It consists of
    measurable good-row indicators g_i and a measurable family z_ij that are equivariant almost
    surely, are almost surely a cocycle on the good rows and 1 off their square, and satisfy
    μ_ℝ{row 0 bad} ≤ ε and ∫ d(z_01, ρ^0_01) dμ ≤ ε;
  - the property of K "stable cocycles on separately exchangeable arrays" (filed §1(j)).

  The section also holds:
  - the equivalence of finitary invariance with the library's `SeparatelyExchangeable` for
    finite measures (filed §1(e));
  - the bi-invariance, diameter and norm bounds for the unitary group of a C*-ring (filed §1(l));
  - the transfer of the two bounds from rows 0, 1 and columns 0, 1 to all rows and columns
    (filed §1(m));
  - the headline theorem (filed §1(k)).
- **The deterministic half (filed §§2–3).**
  - Block averages over the blocks [4^n, 2·4^n), with their limit along Mathlib's
    `Filter.hyperfilter ℕ`, in finite-dimensional normed spaces. Densities, relative averages and
    their rules, and the comparison of the real restriction with `TauCeti.GeneralizedLimit` and
    with contents (AmenableGroups §§2.2–2.3).
  - The stability theorem for Hermitian approximate cocycles with values in the algebra, which is
    a quadratic correction step iterated to a limit, with its equivariance under eventually-identity
    reindexing.
- **Arrays and measures (filed §§4–6).**
  - The first approximation x⁰ (column averages of row ratios) and the mean discrepancies γ.
  - The good rows G_r and the corrected cocycle z, with pointwise equivariance and no
    exceptional set.
  - Almost sure convergence of block averages for bounded sequences that are exchangeable off a
    finite set in a point-map form (filed §5). It is reduced to the library's de Finetti theorem,
    conditional strong law and Cesàro window lemma.
  - The proof of the headline with its constants (filed §6).
- **Record (filed §7).** What the routes apply, the differences from the manuscript's
  construction, and what the consuming roadmap takes from §1. It carries no status.

**Organisation and ids.** The filed layers follow the dependencies: 1 (§1) the statement; 2 (§§2–3)
the deterministic half; 3 (§§4–6) arrays and measures. Keep them, and keep the filed section
numbers as minor ids so that consumers can cite them: §1 → 1.1, §2 → 2.2, §3 → 2.3, §4 → 3.4,
§5 → 3.5, §6 → 3.6. Filed clause letters stay, as in 1.1(k), 1.1(l1), 2.3(d), 3.5(b)(2). §7
becomes a closing record without status. No layer is named after a chapter of the manuscript, and
no route follows the manuscript: its §12.7 construction is different (filed §7(b)).

**Boundaries.** The roadmap does not plan:
- exchangeability, de Finetti's theorem or the strong law (Tau Ceti library, the Exchangeability
  roadmap being completed);
- cochains, holonomy, coboundaries, star gauges or the star bound (CoboundaryExpansion and the
  library), which it uses only as vocabulary and for comparison;
- means and contents (AmenableGroups);
- C*-ring basics (Mathlib).

It uses no representation theorem for exchangeable arrays. The library's Aldous–Hoover form
`TauCeti.Probability.SeparatelyExchangeable.exists_map_separateArray_eq` is not needed. It does not
treat:
- the manuscript's spectral-projection construction for jointly exchangeable arrays with
  independent restrictions;
- infinite-dimensional algebras;
- any application to projection-valued measures, which belongs to the consumer.

**Generality.** The filed statements are at the generality of the source development, and the
headline is exactly what the consumer asks for (filed §7(c)). Two notes:

- *G1 (final target T4 below).* The deterministic stability theorem (filed §3(c)–(d)) uses only
  four properties of the averaging functional on the index set: linearity, positivity, the value 1
  on the constant 1, and the extension to the finite-dimensional algebra A that commutes with
  continuous linear maps. The block-average limit along the hyperfilter is one instance. The
  general statement is over any set I with a mean m on its bounded real functions, extended to
  A-valued bounded functions by duality (the unique a with L(a) = m(L∘f) for every continuous
  linear L). It assumes G ⊆ I with m(1_G) > 0 and gives the same constants (72d², d/2, 20d). Its
  equivariance (filed §3(e)) holds for every map π : I → I with m(f∘π) = m(f) for all bounded f.
  The filed theorem 2.3(d) is the instance I = ℕ with m the functional of filed §2. That
  functional is a generalized limit by filed §2(d) and is invariant under eventually-identity maps
  by filed §2(b). The design should state T4 and derive the filed 2.3(c)–(e) from it, or state both
  with the filed form as a corollary.
- *G2 (remark, not a separate target).* Filed §5(c) gives only almost-everywhere measurability of
  ω ↦ M(f(ω)) for values in a finite-dimensional space E. Coordinatewise in a basis, filed §5(b)(2)
  gives the almost sure convergence itself for such E. The design may state 3.5(c) in that
  stronger form at no extra cost.

The headline also covers finite-dimensional complex C*-algebras (matrix algebras over ℂ), through
Mathlib's restriction of scalars (`NormedAlgebra.complexToReal` and its companions for the star
module and finite-dimensionality instances, which the design should confirm). This is a Check, not
a further target.

## Final targets

**T1 (filed §1(k); headline).**
- *Hypotheses.* Let A be a normed ring with an involution making it a star ring, satisfying the
  C*-inequality (Mathlib `CStarRing`). Let it be a normed ℝ-algebra with real-linear involution
  (`NormedAlgebra ℝ A`, `StarModule ℝ A`), finite-dimensional over ℝ, with its Borel σ-algebra.
  Let U = `unitary A`, with d(a, b) = ‖a − b‖ and the subspace σ-algebra.
- *Conclusion.* U has stable cocycles on separately exchangeable arrays, with δ = r² where
  r = min(1/1024, ε/64). Spelled out:
  - Take ε > 0 and a probability measure μ on U^(ℕ×ℕ) under which every R_(p,q) with p, q
    finitary is measure preserving (equivalently, by filed §1(e) and the library's
    `separatelyExchangeable_iff_map_pairReindex_finitary`, the coordinate array is separately
    exchangeable).
  - Suppose E‖t(0,0)t(1,0)⁻¹ − t(0,1)t(1,1)⁻¹‖ ≤ r².
  - Then there are measurable g_i : U^(ℕ×ℕ) → Bool and z_ij : U^(ℕ×ℕ) → U such that:
    - for all finitary p, q, almost surely g_i∘R_(p,q) = g_(p(i)) and
      z_ij∘R_(p,q) = z_(p(i)p(j));
    - almost surely z_ij z_jk = z_ik when rows i, j, k are good, and z_ij = 1 when i, j are not
      both good;
    - μ_ℝ{g_0 false} ≤ ε;
    - ∫ ‖z_01 − t(0,0)t(1,0)⁻¹‖ dμ ≤ ε.
- *Locators.* Source development: OAI26lib, `SyncProof.lean`, `unitary_alignable` (file lines
  255–261), with the property `Alignable` and structure `Alignment` in `Sync.lean` (lines 34–54).
  The manuscript's counterpart is a different construction inside the proof of Lemma 12.7: OAI26BSD
  §12.7, pp. 771–774.

**T2 (filed §3(c)–(e); deterministic stability).**
- *Hypotheses.* Let A be as in T1 (its σ-algebra plays no part) and G ⊆ ℕ. Let x : ℕ × ℕ → A
  satisfy:
  - dens(G) > 0 if G ≠ ∅, and 0 ≤ d ≤ 1/512;
  - x_ij* = x_ji, ‖x_ii − 1‖ ≤ d and ‖x_ik − x_ij x_jk‖ ≤ d for all i, j, k ∈ G.
- *The step.* T(x)_ij = w(y_ii) y_ij w(y_jj) on G × G and 1 elsewhere, where
  y_ij = M_G(p ↦ x_ip x_pj) and w(a) = 1 − (a − 1)/2.
- *One step.* ‖T(x) − x‖ ≤ 10d and ‖T(x)_ik − T(x)_ij T(x)_jk‖ ≤ 72d² on G, and T(x) satisfies
  the hypotheses with d/2.
- *The limit.* The iterates converge to x^∞, which is U-valued, an exact cocycle on G, equal to 1
  off G × G, with ‖x^∞_ij − x_ij‖ ≤ 20d on G × G.
- *Equivariance.* Reindexing by any map π : ℕ → ℕ with π(i) = i for large i commutes with every
  iterate and with the limit.
- *Locators.* OAI26lib, `SyncQuad.lean`: `Near` (lines 52–58), `step`, `next`, `iter_near`,
  `tendsto_iter`, `fixed_close`, `fixed_cocycle`, `fixed_unitary`, `iter_eq` (lines 60–325).

**T3 (filed §5(b); bounded sequences exchangeable off a finite set).**
- *Hypotheses.* Let μ be a probability measure on Ω, S ⊂ ℕ finite and c ∈ ℝ. Let f_i : Ω → ℝ
  satisfy abs(f_i(ω)) ≤ c for all i and ω, each f_i almost everywhere measurable. Suppose that for
  all i, j ∉ S there is a measure-preserving τ : Ω → Ω with f_k∘τ = f_((i j)(k)) for every k.
- *Conclusion.*
  - ∫ f_i = ∫ f_j for i, j ∉ S.
  - For μ-almost every ω the block averages 4^(−n) Σ_(4^n ≤ i < 2·4^n) f_i(ω) converge as
    n → ∞, so their limit along the hyperfilter is M(f(ω)).
  - ω ↦ M(f(ω)) is almost everywhere measurable, and ∫ M(f(ω)) dμ = ∫ f_i dμ for every i ∉ S.
  - For values in a finite-dimensional E, ω ↦ M(f(ω)) is almost everywhere measurable (see G2).
- *Route.* Through the library's `conditionallyIID_of_exchangeable`,
  `ConditionallyIIDWith.tendsto_average_ae` and `TauCeti.tendsto_inv_smul_sum_Ico_of_cesaro`.
- *Locators.* OAI26lib, `SyncMeasure.lean`: `Swaps` and `SymSeq` (lines 18–25), `integral_eq`, `ae_tendsto`
  (lines 189–209), `meas_avg_real`, `integral_avg`, `meas_avg`. The source development proves the
  convergence by second moments instead; filed §5 records that this route is not relied on.

**T4 (generality G1; beside T2).**
- *Hypotheses.* Let I be a set and m a positive linear functional on the bounded real functions on
  I with m(1) = 1. Extend m to bounded functions with values in a finite-dimensional real normed
  space by duality. Let A be as in T1, G ⊆ I with m(1_G) > 0, and let x satisfy the hypotheses of
  T2 with averages taken by m.
- *Conclusion.* All conclusions of T2 hold with the same constants. Equivariance holds for every
  map π : I → I with m(f∘π) = m(f) for all bounded f.
- *Instance.* T2 is the case I = ℕ, m = the block-average limit of filed §2.
- *Locator.* This generalisation is written here. The source development states only the ℕ form.

The definitions of filed §1(a)–(j), the comparison 1.1(e), the lemmas 1.1(l1)–(l4) and the
consequences 1.1(m) are stated items of Layer 1, not separate final targets. The consumer cites
them (see Consumers).

## Suppliers

All suppliers are on main, or are Mathlib or the pinned Tau Ceti. None is a board-only design, so
there is no sequencing risk.

- **CoboundaryExpansion** (main): Conventions (the coboundary convention α u v = β u·(β v)⁻¹,
  matching ρ^k_ij); §1.1 (conjugation-invariant norms ↔ bi-invariant metrics); §2.2 (cochains,
  holonomy, coboundaries); §4.1 (star gauges); §4.2 (the star bound, the neighbouring statement).
  Vocabulary and comparison only, for filed §§1(f), (h), (l) and §3. Library carriers, checked at
  the pin:
  - `TauCeti.Cochain`, `TauCeti.Cochain.holonomy` and `TauCeti.Cochain.IsCoboundary` in
    `Combinatorics/CoboundaryExpansion/Cochain/Basic.lean`;
  - `TauCeti.Cochain.starGauge` and `TauCeti.card_mul_gaugeDist_le` in
    `Combinatorics/CoboundaryExpansion/StarBound.lean`;
  - `GroupSeminorm.IsConjInvariant`, `GroupNorm.ofLeftInvariantMetric` and
    `GroupNorm.isConjInvariant_ofLeftInvariantMetric` in
    `Analysis/Normed/Group/ConjInvariant.lean`.

  Open PR #6810 changes this README. At its head the cited headings are unchanged.
- **AmenableGroups** (main): §2.2 (finitely additive probabilities on all subsets) and §2.3 (means
  ↔ contents, `PositiveLinearMap.addContentEquiv`, `LinearMap.toAddContent`), for the comparison of
  filed §2(d). Open PRs #6810 and #8410 keep both headings.
- **Tau Ceti library** (cited by declaration; every name below was found at the pin with the
  filed statement):
  - finitary permutations: `Equiv.Perm.finitary`, `Equiv.Perm.mem_finitary`, its `Countable`
    instance, `TauCeti.finite_compl_fixedBy_iff_eventually_eq_self` and
    `Equiv.Perm.exists_finite_compl_fixedBy_apply_eq`;
  - generalized limits: `TauCeti.GeneralizedLimit` and `TauCeti.GeneralizedLimit.mk₀`;
  - arrays and exchangeability: `TauCeti.Probability.SeparatelyExchangeable`,
    `TauCeti.Probability.pairReindex`, `TauCeti.Probability.measurable_pairReindex` and
    `separatelyExchangeable_iff_map_pairReindex_finitary` (finite law on array space; the
    finitary condition is written as `(MulAction.fixedBy ℕ σ)ᶜ.Finite`);
  - exchangeable sequences and de Finetti: `Exchangeable`, `ConditionallyIID` (∃ ν,
    `ConditionallyIIDWith`), `conditionallyIID_of_exchangeable` (standard Borel values, finite
    measure, a.e.-measurable terms);
  - the conditional strong law `ConditionallyIIDWith.tendsto_average_ae` (bounded measurable
    observable);
  - the Cesàro window lemma `TauCeti.tendsto_inv_smul_sum_Ico_of_cesaro`.
- **Mathlib**:
  - C*-rings: `CStarRing`, `CStarRing.norm_star_mul_self`, `CStarRing.norm_self_mul_star`,
    `CStarRing.norm_coe_unitary`, `CStarRing.norm_coe_unitary_mul`,
    `CStarRing.norm_mul_coe_unitary`, `unitary` and `nonunits.subset_compl_ball`;
  - filters and compactness: `Filter.hyperfilter`, `Filter.limUnder`, `Filter.map_congr`,
    `Filter.Tendsto.limUnder_eq`, `FiniteDimensional.proper`, `ProperSpace` and
    `IsCompact.ultrafilter_le_nhds'`;
  - integration and measurability: `MeasureTheory.MeasurePreserving`, `Measure.real`,
    `AEMeasurable.mk`, `integral_map_equiv`, `tendsto_integral_of_dominated_convergence` and
    `aemeasurable_of_tendsto_metrizable_ae`;
  - permutations: `Equiv.Perm.swap_induction_on`.

  All of these were found at the pin.
- **Additions asked of suppliers**: none. The filed text asks no supplier for a statement. The
  items it argues itself are owned here:
  - the comparison 1.1(e);
  - the dist-form bi-invariance 1.1(l1)–(l2), which is not in Mathlib or Tau Ceti as a statement
    about `unitary A` (searched; Mathlib has only the norm forms used in its route);
  - the point-map exchangeability of 3.5(a) and its reduction to the library's law-level
    `Exchangeable`.

## Consumers

- The roadmap on splitting cocycles of projection-valued measures in ultrapowers of categories with
  a length. Its source files are the rest of the folder `lean/OAI/NumberTheory/BSD/RADCOM/C08/Split`
  of OAI26lib. It has not been filed on the board yet: no issue in the board repository cites this
  roadmap or that folder, and no roadmap, open pull request or package does. Filed §7(c) says it
  takes:
  - finitary permutations, 1.1(c);
  - the property 1.1(j) with (a)–(i), which it asks as a hypothesis of a compact metrizable group
    with its Borel σ-algebra, one statement also asking for bi-invariance;
  - the theorem 1.1(k), for the algebra of continuous linear endomorphisms of a finite-dimensional
    real inner product space;
  - the lemmas 1.1(l1), (l2) and (l4).

  Its own co-suppliers on the board are the C08/Approx family, ApproximateCommutationInRankedRings
  Parts I–III (#46124, #46269, #46344), and ProjectionValuedMeasuresOnRankedRings Parts I–II
  (#46052, #46053). Those planned the ranked-ring side and do not overlap this roadmap.
- Through it, RankAndOrderOfVanishingForRationalEllipticCurves (the end goal named in the filing's
  motivation, stated there given named inputs).

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition. Repository openai/math at commit
  25d68c0, `paper.pdf`; licence class author-page (Apache-2.0); certified, same key as in
  RankAndOrderOfVanishing. Printed pages equal page positions. It is used only for the record 3.7
  (filed §7(b)):
  - Lemma 12.7 (Realization of a limiting cocycle), p. 759;
  - §12.7 (An exact cocycle by spectral projection), pp. 771–774, with (12.10) on p. 771, (12.11)
    on p. 772 and (12.12) on p. 773;
  - the reference [47], p. 895.

  The filed differences (1)–(5) of §7(b) were checked against these pages: the 1/8 thresholds,
  good vertices with positive definite diagonal block, and Gram normalisation (12.12).
- **OAI26lib.** The formal library in the same repository, folder
  `lean/OAI/NumberTheory/BSD/RADCOM/C08/Split`: `Sync.lean`, `SyncAve.lean`, `SyncQuad.lean`,
  `SyncInit.lean`, `SyncMeasure.lean` and `SyncProof.lean`. Commit 25d68c0, author-page
  (Apache-2.0), certified under one key. The five files other than `Sync.lean` were read through
  the sources service at the same commit. None contains sorry, admit, axiom or native_decide. Every
  file:line locator in the filed text was checked and agrees (SA:12–16, 56; SQ:23–29, 52–58,
  60–67, 69–79, 207–212, 308–325; SI:13–16, 37–48; SM:18–25, 189–212; SP:16–18, 255–261; S:11–54).
- **Sin11.** A. Singer, *Angular synchronization by eigenvectors and semidefinite programming*,
  arXiv:0905.3174v2 (published in Appl. Comput. Harmon. Anal. 30 (2011), 20–36), Section 7.
  Open-repository, certified. Background only, for the manuscript's account in the record; nothing
  rests on it.
- Mathlib and Tau Ceti at the pins, cited by declaration (see Suppliers).

No text is missing, and no `needs-references.toml` request was needed.

## Risks

- **Foundations.** Low. Every input is in Mathlib, the pinned Tau Ceti or a roadmap on main. The
  new objects are:
  - the vector-valued limit along the hyperfilter, which needs compactness of balls in finite
    dimension;
  - the quadratic correction step;
  - the measurable modifications.

  All are elementary, and the source development proves all of them without sorry.
- **Junk values in the property.** The defect and (i10) are Bochner integrals, which are 0 when the
  integrand is not integrable. So for a group K with non-measurable distance or group operations,
  "D(μ) ≤ δ" can hold vacuously, and the property 1.1(j) is then a strong, possibly unsatisfiable,
  requirement. This is faithful to the source development and harmless for U and for the
  consumer's compact metrizable groups with Borel σ-algebra, where the integrand is measurable and
  bounded. The design should state the property as filed and say so in a Check (the filed §1(g)
  already does).
- **Almost-everywhere bookkeeping.** The equivariance of the final g and z holds only almost
  surely, with null sets depending on indices and permutations. Countability of the finitary group
  (library instance) is what makes "for almost every t, for all finitary p, q" available. The
  design should cite that instance where 1.1(i) remarks on it.
- **T4 (G1)** asks the design to define the duality extension of a real mean to finite-dimensional
  spaces, and to show that it satisfies ‖M f‖ ≤ m(‖f‖) and commutes with left and right
  multiplication and the involution. This is routine (Hahn–Banach in finite dimension, or a basis),
  but it is not in the library. If the design finds it disproportionate, T2 alone is the filed
  target and T4 can be stated with the duality extension as part of its hypotheses.
- **Sources.** All legal and certified. The manuscript and formal library are machine-written and
  unrefereed. No status rests on the manuscript, and the routes are written out in full in the
  filing.
- **Consumer not yet filed.** The consumer's exact citations may differ from filed §7(c). The ids
  proposed above keep the filed clause letters so that its citations can be matched.
