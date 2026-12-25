<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42323#issuecomment-8074885779 -->
Review (claude) of 1adb027

Verdict: accepted

**Source independence:** 22 passages compared with 2 sources (10 this round, in 8 files of OAI26lib, and the 12 of the first round), none shared beyond eight words of a statement of hypotheses; largest share OAI26lib, 45 of 47 locators; contents compared with OAI26lib's folders: independent, the order of the layers being forced by the needs lines.

**Research link:** The five statements are inputs of the routes, in the formal library of OpenAI (2026), to the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in positive characteristic; this rests on the README's Summary and on OAI26lib's AR/FrameRatioCriterion.lean and AR/FrameFactorization.lean, which I read. No refereed source states them.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math), the only source of the headlines; the field is algebraic geometry and valuation theory; contact with the pins through p-bases, unitriangular groups, bounded series and product seminorms.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the three findings of the first round that an edit could
settle (the seminormed form of 2.1, the Tate ring of a substitution as a result, the planned
DerivedDeRhamCohomology section) are repaired, the repaired passages and the fifteen sampled
sections agree with the formal library at their locators, and I found no new finding. The first
round's finding on ResolutionInPositiveCharacteristicPartIV was answered "not actionable in this
package"; the reason given holds, so it is not raised again, but the fact stands and is put to the
human reviewers: that roadmap is still neither on main, nor an open roadmap pull request, nor in
the merge order, and sixty needs citations rest on it. There are three small corrections and one
format note, none blocking.

Source independence: 22 passages compared with 2 sources (10 this round, in 8 files of OAI26lib, and the 12 of the first round), none shared beyond eight words of a statement of hypotheses; largest share OAI26lib, 45 of 47 locators; contents compared with OAI26lib's folders: independent, the order of the layers being forced by the needs lines.

Research link: The five statements are inputs of the routes, in the formal library of OpenAI (2026), to the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in positive characteristic; this rests on the README's Summary and on OAI26lib's AR/FrameRatioCriterion.lean and AR/FrameFactorization.lean, which I read. No refereed source states them.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math), the only source of the headlines; the field is algebraic geometry and valuation theory; contact with the pins through p-bases, unitriangular groups, bounded series and product seminorms.

## The findings of the first round

- **F01 (the roadmap rests on ResolutionInPositiveCharacteristicPartIV): answered "not actionable
  in this package"; settled, not raised again.** The reason given is that the point asks for a
  decision of order and that moving the notions of that roadmap here would plan its sections a
  second time. That is right: the filed text (board issue 40830) cites that roadmap in the needs of
  nearly every section, a filed citation is carried and not re-pointed, and what another roadmap
  plans is not planned again. What the repair was asked to do it did: it confirmed the eighteen ids
  at the head of that design. I read that design at the same head: the headings §§1.1, 1.2, 1.3,
  2.1, 2.2, 3.1, 3.2, 3.4, 3.5, 5.1, 5.2, 5.4, 5.5, 5.6, 7.1, 7.3, 8.1 and 8.3 exist, §3.5(c) states
  the perturbation with `a²r < 1` and the map `e`, §3.5(d) the unique lift into `A[[T]]` with its
  bounds, and §7.1(b) the orthonormal p-basis of length `|X|` of a spherically complete `D`, which
  step 2 of 10.1 now uses. The fact itself is unchanged and is the first bullet for the human
  reviewers.
- **F02 (2.1 stated for normed rings, used in 5.3 on a seminormed ring): repaired.** 2.1 now reads
  "Let `R` be an ultrametric seminormed commutative ring (the seminorm submultiplicative) with
  `‖1‖ = 1`; no completeness or separation is asked", its route passes through the separated
  completion, its needs name TropicalAndBerkovichArithmetic §0.12, the Conventions say "the
  spectrum of a seminormed commutative ring", and step 1 of 5.3 says "`M ⊗_K M` is an ultrametric
  seminormed ring with `|1 ⊗ 1| = 1` … not separated in general (2.1, Checks), so 2.1 applies to
  it". On main, §0.12 of that roadmap defines the seminormed category with `|1| ≤ 1` and states
  that restriction from the separated completion is a homeomorphism of spectra, §0.13 is
  seminormed, §0.14 gives the attained spectral maximum on a nonzero complete ring and §0.15 the
  completed residue field of a normed ring: each states what the route uses. The library's
  statement is seminormed (OAI26lib, NA/BerkovichSpectrum/SpectralRadius.lean,
  exists_hom_attaining_spectralRadius). The only other uses of 2.1 are on normed rings (3.2, 3.3).
- **F03 (the Tate ring of a substitution as a Tate subring at `p` was only a Check): repaired.**
  9.1 now has "(b) *Tate rings of substitutions* … Let `K` be an ultrametric normed field of
  characteristic `p` with a finite orthonormal p-basis … and `A` an integral additive substitution
  over `K` (6.2). Then `T_A` is a Tate subring at `p` of `B(K)`", with a route, and step 2 of 10.1
  says "`P` and `Q` are Tate subrings at `p` by 9.1(b): `D` has an orthonormal p-basis, being
  spherically complete (ResolutionInPositiveCharacteristicPartIV §7.1(b)), and `L` has the axis
  `a`". The library's statement has exactly these hypotheses (OAI26lib, AR/FrameRatioCriterion.lean,
  isTateSubring_of_basis, line 130 of that file's text: a normed ultrametric field, `CharP K p`, a
  finite family with `IsOrthonormalPBasis`; AS/Projection.lean, ball_induction, line 199). I
  followed the route: `c(y_A) = T^q` gives `c_0·y_A = T^q − Σ_(j≥1) c_j·(y_A^p)^(p^(j−1))`, and
  `c_0⁻¹` is integral because `‖c_0‖ = 1`; the projection has the four properties the route names
  (IsProjection, line 36); the unit ball is open in an ultrametric ring, so the last step holds.
- **F04 (three filed citations of the DerivedDeRhamCohomology addition not carried): repaired.**
  The plan has the entry `ddr-pbasis-lifting-prank` (supplier DerivedDeRhamCohomology, Layer 0),
  named as a prerequisite of 4.2, 4.3, 5.4 and 9.2; the README lists the section under that
  supplier as one it adds and cites it by layer and title on those four needs lines. Reviewed as a
  statement below: it is general, its supplier and layer exist on main, and nothing states it.
- **C01–C03, N01, N02 of the first round: applied.** The Summary's headlines carry the hypotheses
  of 4.3, 8.4 and 10.4; the sentence on the unread file is gone; clause (c) of the planned
  SchemeAndStackFoundations section names `AlgebraicGeometry.GeometricallyConnected` (it exists at
  the pin, in `Mathlib/AlgebraicGeometry/Geometrically/Connected.lean`); the expected ids are
  §R0.23 and §0.32. What remains of N01 is N01 below.
- **The two questions of the first round.** In step 4 of 4.1 the transfer of a family "of norm `1`
  and distortion `1`" needs no section beyond those cited: the bound on p-monomial sums holds for
  representatives at every index, and the norm of a class is the limit of the norms
  (MetricUltraproductsOfNormedRings §3.1, with §1.5 for the terms). In 5.2 "all radii" is a
  hypothesis of the library's statement (OAI26lib, FR/AdditiveApproximation.lean, the section
  variables at line 208 of that file's text: `[AllRadii K]`), so the README is right to carry it.

## C01 — The manifest still says that Stacks is cited for "SchemeAndStackFoundations §0.35", and that there are five supplier additions

A reader who follows the manifest from the Stacks entry looks for a section §0.35 that the README
no longer names: since the first round the expected id is §0.32 (Conventions, Layer 2, 2.2, the
supplier contracts and the plan all say so), and there are six planned additions, not five. In
`sources.toml`, the `cited_for` of the Stacks entry would read "the section this roadmap adds to
SchemeAndStackFoundations Layer 0 on idempotents of tensor products over a field and geometric
connectedness" (no number, since the package assigns it), and the last `cited_for` item of
OAI26lib "the six supplier additions".

## C02 — Three of the expected ids are the ids that open pull requests give to other new sections

AdicSpacesPartII §R0.23, SchemeAndStackFoundations §0.32 and DerivedDeRhamCohomology §0.27 are
the next free ids on main (the layers end at §R0.22, §0.31 and §0.26; I checked each on main, and
that none of the three is mentioned there), but open pull requests add sections of their own under
the same numbers: one revision for §R0.23, five for §0.32, and the pull request of
ResolutionInPositiveCharacteristicPartV for §0.27 (p-bases of local rings and regularity over a
perfect field, another statement). The second to merge renumbers its addition and its citations.
Nothing in the README depends on the numbers on a needs line, which cite each added section by
layer and title; the package should take the ids from main as it is then, and the three places
that print a number in running text (Conventions, the opening of Layer 2, 2.2) follow.

## C03 — 4.2 speaks of "`g·y` of wound reduction" without naming the frame action

In 4.2 the tuple `y ∈ H^ι` and the frame `g` are introduced, and then "`g·y` of wound reduction",
but no action of `U_n` on `ι`-tuples is in scope; 4.3, 5.4 and 8.4 each say "for a frame action
`U`". The library's statement has it (OAI26lib, AR/FrameRatios.lean, norm_frame_ratio_le_one:
`{U : FrameAction n ι}`, `hw : U.WoundReduction (U.act g y)`). Add "`U` a frame action of `U_n`
on `ι`-tuples" to the hypotheses of 4.2.

## N01 — Some route headings and status lines still say how the text was prepared

"Route (along OAI26lib, read in full)", "(read)", "taken by statement", "the top level read in
full" describe a reading, not the mathematics. The Conventions already define the statuses T1 and
T2; a status line can say which steps of the route are complete and which are outlines.

## Adversarial table

Rows for the passages the repair changed or added, the sampled sections and the headlines. For the
sections no repair touched, the rows of the first round stand; those recomputed here are marked.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1(a), seminormed | `ℤ` with the `p`-adic norm, `a = p`; `ℚ_p ⊗_ℚ ℚ_p`, `z = a ⊗ 1 − 1 ⊗ a`; the zero ring | points bounded by the norm: `x(p) ≤ p⁻¹` excludes the trivial and the `ℓ`-adic values (`1 > p⁻¹`), leaving `abs_p^s`, `s ≥ 1` (`p^(−s) ≤ p⁻¹`) and the point with kernel `pℤ`; `inf ‖pⁿ‖^(1/n) = p⁻¹`, attained at `s = 1`. `abs(z)_π ≤ abs(a − a_m)_p → 0`, so the infimum is `0`, attained by the multiplication map (`μ(z) = 0`). `‖1‖ = 0 ≠ 1` in the zero ring | holds; `‖1‖ = 1` excludes the zero ring | none |
| 2.1(b) | point of `M(ℤ)` with kernel `pℤ` | `ℤ → 𝔽_p ⊆ 𝔽̄_p`, trivially normed: complete, algebraically closed, values `0` at `p` and `1` off `pℤ` | holds | none |
| 2.2 (sample) | `𝔽_(p²) ⊗ 𝔽_(p²)`; `K(t^(1/p)) ⊗ K(t^(1/p))` | pure idempotent `x ⊗ y`: `x² ⊗ y² = x ⊗ y` forces `x ⊗ y ∈ {0, 1 ⊗ 1}`, so the two nontrivial idempotents have `r = 2`; second ring `S[X]/((X − t^(1/p))^p)`, local | holds; agrees with exists_separable_decomposition (`Fin (rank z)`, `IsSeparable K (x i)`) | none |
| 3.1 (sample) | `ℚ_p(√p)/ℚ_p`, `p` odd; no branch; contractive against isometric | `‖e₀₁(2/√p)‖ = p^(1/2)`, `‖e₀₁(2√p)‖ = max(1, p^(−1/2)) = 1`; the infimum over the empty set of branches is `0` in the library (a real infimum), as the README says; `‖β(c)‖ ≤ ‖c‖` and `‖β(c⁻¹)‖ ≤ ‖c⁻¹‖` give `‖β(c)‖ = ‖c‖` | holds; agrees with Lift, minRatioNorm, SeparatedBranches, SeparatedBranches.exists_lift | none |
| 3.2 (sample) | `D = C`, `α = β` | one branch, ratio `1`, `d ≡ 1` | consistent; quantifiers as in exists_continuous_minRatioNorm (`f : R → M`, isometric `i`, every algebraically closed ultrametric `L`) | none |
| 3.3 (sample) | `H = C = D` | `M(C)` one point, `m = 0` | holds; hypotheses as in exists_separable_tests (`H` of characteristic `p`, `R` complete with `‖1‖ ≤ 1`, a pushout) | none |
| 4.2 (sample) | `H = M`; `n ≤ 1`; the agreement on `H` | maps agreeing on `M` are equal, ratio `1`; only frame `1`; `x` p-spans `H` and is p-independent in `M ⊇ H`, hence a p-basis of `H`, so the two perturbations, with equal constant terms and equal values `x_i + tX_i`, agree on `H` | holds; hypotheses as in norm_frame_ratio_le_one | C03 |
| 4.3 (sample, headline) | `n ≤ 1`; step 5 | separated branches with every ratio `1 < Δ` force `[D : C_i] = 1`; for `k ≤ i < j`, `C_j ⊆ C_(i+1)`, so `f_i` fixes the `x ∈ C_j` that `f_j` moves; `b` is a p-basis of `C_k ⊇ H`, so p-independent in `H` and a p-basis of `H` | holds; hypotheses as in not_strictAnti_of_frame_gap | none |
| 5.2 (sample) | `K = M` | `u = y` satisfies the conclusion of confinement outright, so `M` is confined | consistent; `[AllRadii K]` is a hypothesis of approx_of_additive | none |
| 5.3, step 1 | a contractive `h : M ⊗_K M → N` | `f = h(· ⊗ 1)`, `f′ = h(1 ⊗ ·)` agree on `K`, and `(f(g)/f′(g))_ik = h(z_ik)`; so every point has value at most `1` at `z_ik`, `inf_n abs(z_ikⁿ)^(1/n) ≤ 1 < ε` by 2.1(a), and the limit exists | 2.1 applies as repaired | none |
| 5.4 (sample, headline) | step 1 with `H′ = H(u)`; `L = 𝔽_p(t^(1/p))` over `𝔽_p(t)` | `[H′ : H′^p]·[H′^p : H^p] = [H′ : H]·[H : H^p]` with `[H′^p : H^p] = [H′ : H]`, so `[H′ : H′^p] = p^(abs x)`; `L^p(t) = 𝔽_p(t) ≠ L` | holds; hypotheses as in exists_algebraic_frame and exists_algebraic_frame_of_isAlgClosed | none |
| 6.1 (sample) | `A = (0, X + X^p)`; `A = (0, X + tX^p)`, `B = (1, X)`; `A = (1, X)` | `y_A^p = Σ_(i≥1) (−1)^(i−1) T^(p^i)`, `y_A + y_A^p = T`; `A·B = (1, X + t^pX^p)`, `α_B(α_A(T)) = T + t^pT^p`, `B·A = (1, X + tX^p)`; `c_A^(q_B)(c_B(y_B(y_A))) = c_A^(q_B)(y_A^(q_B)) = T^(q_Aq_B)`; `P_A = K[T]` generated by `K`, `T`, `T^p` | holds; the composite is the library's `trans` (the cover of `A` twisted by `e_B`, composed with that of `B`) | none |
| 7.1 (sample) | `e₀₁(T + T^p)`; `e₀₁(T²)`, `p` odd; `Λ` | additive; ratio `e₀₁(2TS + S²)`; `J(p, 2, 𝔽_p, 2) = 2·2·2·(p²)⁰ = 8`, `Λ = p⁸`, and `8p²` for p-rank `1` | holds; `J` and `Λ` as jetCount and degreeBound (an infinite p-rank read as `0`) | none |
| 7.2 (sample) | `e₀₁(T + T^p)`, `t = 1`; `e₀₁(T²)`; `e₀₁(T^p + T^(p²))` | `dec_1 = e₀₁(T)`, `v = e₀₁(T^p)·e₀₁(T)`; the coefficients at `1` and `p` lie `p^t − 1` and `p^t − p` below a multiple of `p^t`; `dec_t = 1`, `H = v`; `dec_1 = e₀₁(T + T^p)`, additive | holds; (a) is CoefficientGap (`0 < s ≤ N`, `q ∣ m + s`) | none |
| 7.5 (sample) | `z = Σ (−1)^i T^(p^i)`; `Σ T^m` | `z + z^p = T`, `z ∈ P_A` for `A = (0, X + X^p)`; `(1 − T)·Σ T^m = 1` with a translation difference that is no polynomial | holds | none |
| 8.4 (sample, headline) | `τ = C`, `c = 0` | `A` the identity, `f = C(g)`, ratio `1`, `red 1 = 1` | consistent with the Summary's headline, which now has the hypotheses on `D`, `τ` and the tuple | none |
| 9.1(b) | `K` perfect, `A = (0, X + X^p)`; `A = (1, X)`; the identity | `y_A` has coefficients of norm `1` at every `p^i`, so it is not Tate, while `α_A(y_A) = T`; a closed subring with `T` and `y_A^p` holds `y_A = T − y_A^p`. `y_A = T^p`, `T_A` the Tate series. Truncations converge | holds; without the `p`-th powers the definition fails on the first instance | none |
| 10.1, step 2 | a complete coordinate basis | `D` spherically complete of characteristic `p` has an orthonormal p-basis of length `abs X` (ResolutionInPositiveCharacteristicPartIV §7.1(b)); `L` has the axis | hypotheses of 9.1(b) met for `P` and `Q`, as isTateSubring_source and isTateSubring_target | none |
| 10.2 (sample) | `A′ = A`, `e = 1` | the hypothesis reads "`red(v)⁻¹` over `P_Ā`"; `(A, τ, v·h)` with `red(vh) = 1` | holds; hypotheses and three conclusions as in changeRatio | none |
| 10.3 (sample, headline) | `(identity, C, h)` | `h⁻¹·C(g)` polynomial, `red h = v`, `y = T`; 10.1 gives `v = 1` | agrees with CartierFrame.woundReduction | none |
| 10.4 (headline) | `τ = C`, `A` the identity, `f = C(g)` | `v = 1`, `w′ = C∘w̄`, `B` the identity, `1 ≤ Λ` | holds; the Summary states the bound only in the case of (c) | none |
| DerivedDeRhamCohomology addition (a) | `K = 𝔽_p(t)`, `S = K[ε]/(ε²)`, `y = t + ε`; `S = K × K`; the tower | `(s + j)^p = s^p + j^p = s^p` for `j^p = 0`; `c ↦ c + c′ε` sends `t^p` to `t^p`; in `K × K` the second component would be a unital ring map of a field killing `t`; `(J^(p^k))^p ⊆ J^(p^(k+1))`, and a `J`-adically complete separated `S` is the limit of the `S/J^(p^k)` | holds; the hypothesis on the kernel is needed | none |
| the same, (b) and (c) | `𝔽_p(t^(1/p))/𝔽_p(t)`; `𝔽_(p²)/𝔽_p`; `y_1, …, y_m` in `L′ = K(y)` | `p = p`; `1 = 1`; `p^m ≤ [L′ : L′^p] = p^r`; `(t)` not p-independent in `𝔽_p(t^(1/p))` | holds; p-independence in `L` needed in (c) | none |
| AdicSpacesPartII addition (a), (b) | the map `T u = u − λ(u)λ(v_j)⁻¹v_j`; `‖v‖ = 0` | `‖T v_i‖ ≤ max(‖v_i‖, abs(λ(v_i))·‖v_j‖/abs(λ(v_j))) ≤ ‖v_i‖`, `T v_j = 0`, `T` fixes `ker λ ⊇ E`; then `w = Σ c_i w_i` with `abs(c_i)·‖v‖ ≤ ‖v_i‖`; for `‖v‖ = 0` both sides are `0` | holds | none |
| TropicalAndBerkovichArithmetic addition | `A = B = C`; a point bounded by the ℓ¹ seminorm | `P` the separated completion of `A`; `x(Σ b_i ⊗ c_i) ≤ max x(b_i ⊗ 1)·x(1 ⊗ c_i) ≤ max ‖b_i‖·‖c_i‖` | holds; on main Layer 0 now ends at §0.32, so §0.33 is the next id | none |

## Duplication and overlap audit

- By object, at the pins and in the roadmaps: lifting of ring maps along a p-basis with prescribed
  values, the p-rank under finite and algebraic extensions, frames through a distance, branch
  distances, confinement, additive substitutions, decimation and moving ratios are stated in no
  roadmap on main or at an open head, and not in Mathlib or Tau Ceti. DerivedDeRhamCohomology
  §0.23 (main) has p-bases, the dimension of differentials and the finiteness criterion, and
  nothing on lifting or on extensions. The section that the pull request of
  ResolutionInPositiveCharacteristicPartV adds to that layer is formal smoothness of a ring with a
  p-basis over a perfect field: existence of lifts, not their uniqueness for prescribed values, and
  not for fields over `𝔽_p` with an imperfect base.
- Names at the pins, opened this round: `AlgebraicGeometry.GeometricallyConnected`
  (`Mathlib/AlgebraicGeometry/Geometrically/Connected.lean`), `Matrix.cramer`, `IsAdicComplete`,
  `rank_mul_rank`, `IsJacobsonRing`, `Algebra.Etale`, `HenselianLocalRing`, `iterateFrobenius`,
  `MulRingSeminorm`, `smoothingSeminorm`, `spectralNorm_unique`,
  `PrimeSpectrum.isOpenMap_comap_algebraMap_tensorProduct_of_field`, `Filter.hyperfilter`,
  `Choose.choose_modEq_prod_range_choose`, `Ideal.exists_pow_inf_eq_pow_smul`, `algebraicClosure`,
  `Module.finrank_mul_finrank`, `MvPowerSeries.IsRestricted`; Tau Ceti
  `TauCeti.IsPBasis.finrank_fieldRange_frobenius` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`),
  `TauCeti.sphericallyCompleteSpace_of_finiteDimensional` and
  `Submodule.exists_infDist_eq_dist_of_sphericallyComplete`
  (`TauCeti/Analysis/Normed/Module/Bases/Orthogonal.lean`),
  `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq`,
  `TauCeti.Huber.BanachModule.productSeminorm_tmul` and `productSeminorm_eq_zero_iff` (in
  `ProductSeminorm.lean`, over a normed field; the cross norm of the completed product in
  `ProductNorm.lean` asks for a complete nontrivially normed field, as the README says),
  `IsIdempotentElem.exists_isIdempotentElem_eq_tmul_one`, `TauCeti.upperUnitriangularGroup`,
  `TauCeti.UpperUnitriangularGroup.map`, `adjacentHom`, `superdiagonalSubgroup`,
  `PowerSeries.HasGaussNorm.subring`. All exist where the README says.
- The six planned additions, as statements. Each supplier is on main and has the layer named:
  ProfiniteCohomologyPartII Layer 1 (last unit §1.6), AdicSpacesPartII Layer R0 (§R0.22),
  TropicalAndBerkovichArithmetic Layer 0 (§0.32), SchemeAndStackFoundations Layer 0 (§0.31),
  DefectOfValuedFields Layer 4 (§4.1; the "§4.2" and "§§4.3–4.4" in its text follow source keys),
  DerivedDeRhamCohomology Layer 0 (§0.26). Each statement is in the generality of its supplier
  (no frame, characteristic `p` only where the statement needs it), belongs to the layer named,
  is stated nowhere, and is listed under its supplier as a section the package adds. The plan's
  six entries and their ten `gap:` prerequisites agree with the needs lines.
- Overlap facts: no open pull request changes this roadmap or drops an id it cites. The three ids
  that "only an open revision defines" are this design's own expected ids, which other open pull
  requests also give to their additions: C02.
- ResolutionInPositiveCharacteristicPartIV §3.5(d), in its design, states the unique lift into
  power series in one variable with its bounds; the planned DerivedDeRhamCohomology section (a) is
  the algebraic statement in several variables and for general kernels, and the README's scope
  paragraph says which is used where. One owner for the algebraic fact, once both are written, is a
  point for the review of that design.

Overlap check: read MetricUltraproductsOfNormedRings, ResolutionInPositiveCharacteristicPartV, AdditivePolynomialsAndWoundUnipotentGroups; shared objects: the distortion of a finite p-basis and its transfer to ultraproducts, owned by MetricUltraproductsOfNormedRings §6.5 (this roadmap uses its Layer 3, §2.5 and §5.5, as its consumer line says); additive series `Σ a_iT^(p^i)`, owned by AdditivePolynomialsAndWoundUnipotentGroups §1.6 and cited in 7.1; p-bases of local rings, owned by the section ResolutionInPositiveCharacteristicPartV adds to DerivedDeRhamCohomology, another statement than the one planned here.

## Checks run

Dependency check:

```text
candidate: ResolutionInPositiveCharacteristicPartVI is not in the merge order yet; checked as if placed after MetricUltraproductsOfNormedRings (the intake inserts it when its design is accepted)
depcheck: 138 roadmaps, 684 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Section check: 60 lines of one form, and no CYCLE, HELD, NO-NEEDS or
UNSECTIONED line; the planned sections cited by layer resolve.

```text
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartVI/README.md:160: ResolutionInPositiveCharacteristicPartIV §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartVI/README.md:192: ResolutionInPositiveCharacteristicPartIV §1.2: no roadmap has that name
… (57 more lines of the same form, all for ResolutionInPositiveCharacteristicPartIV)
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartVI/README.md:1588: ResolutionInPositiveCharacteristicPartIV §8.3: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings
sections: 60 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All sixty are the citations of the first round's F01. This lane does not elaborate Lean, and a
design has no `Suggested.lean`. Maintainer's notes for this roadmap: none.

## Copyright, licences and scope

Ten passages were set beside the library this round: the docstrings and statements of
exists_separable_decomposition and idempotent_descends (2.2, 2.3), Lift, minRatioNorm and
SeparatedBranches (3.1), exists_continuous_minRatioNorm (3.2), exists_separable_tests (3.3),
PerturbationBound (4.1), norm_frame_ratio_le_one and not_strictAnti_of_frame_gap (4.2, 4.3, and
the opening of Layer 4), exists_algebraic_frame (5.4 and the Summary), AdditiveSubstitution and
trans (6.1), ball_induction (9.1(b)). The README's prose is its own; the longest shared run is
eight words in the Summary's sentence on algebraic frames ("over `H` to a point with wound
reduction"), which is the hypothesis in the roadmap's own terms. The library has no table of
contents, and the layers do not follow its folders; their order is forced by the needs lines (3
needs 2, 4 needs 3, 5 needs 4, 7 needs 6, 8 needs 1, 5, 6 and 7, 9 needs 6, 10 needs 6, 7 and 9).
Nothing is taken over as it stands, and no Lean is declared.

## Verified sound

- The seeded sample, each at its locator in the library at the manifest's commit: 2.2
  (NA/Tensor/Idempotent.lean), 3.1, 3.2, 3.3 (AR/BranchDistance.lean), 4.2, 4.3
  (AR/FrameRatios.lean), 5.2 (FR/AdditiveApproximation.lean), 5.4 (AR/AlgebraicFrames.lean), 6.1
  (AS/Basic.lean, AS/FormalSeries.lean), 7.1, 7.2 (AR/Decimation.lean), 10.2
  (AR/FrameRatioCriterion.lean) opened this round; 7.5, 8.4 and 10.3 opened in the first round,
  their statements unchanged since and their Checks recomputed here. In each the declarations
  named exist and their hypotheses and conclusions are the README's (C03 aside). No locator was
  flagged as unverified by the author.
- The repaired passages (2.1, the Conventions on spectra, step 1 of 5.3, 9.1(b), step 2 of 10.1,
  the routes of 4.2, 4.3 and 9.2, the planned DerivedDeRhamCohomology section, the Summary): 14
  rows above, all true.
- Suppliers on main, resolved now: TropicalAndBerkovichArithmetic §§0.1, 0.7, 0.8, 0.11–0.16,
  0.15a, 0.25; DerivedDeRhamCohomology §0.23; ProfiniteCohomologyPartII §§1.1–1.3; AdicSpacesPartII
  §§R0.5, R0.18; DefectOfValuedFields §§2.3, 4.1. At the head of its open pull request,
  MetricUltraproductsOfNormedRings §§1.5, 2.4, 2.5, 3.1, 3.4, 5.5 exist, and §5.5(a) gives the
  completeness that step 4 of 4.1 uses.
- The README and the plan have no machine path, no `gap:` token outside the plan's declared
  entries, no "must provide" line, no pull-request number and no LaTeX delimiter.
- Downstream use: 10.4 (the frame ratio criterion), 9 clauses: `Z`, the defect field and the
  complete coordinate basis → ResolutionInPositiveCharacteristicPartIV §7.1; Cartier data, `g`,
  `w`, the Plücker action → its §§8.1, 8.3; the motion `τ`, trivial reduction, `dist(τ, C)` → its
  §2.2; Tate series and `red` → its §2.1; the frame norm and ratio → its §1.2; the integral
  substitution `A`, `T_A`, `P_Ā`, `α_Ā` → 6.1, 6.2 (and 9.1(b) for `T_A` as a Tate subring at
  `p`); polynomial translation ratio, formal additive homomorphism, `Λ` → 7.1; the conclusion's
  `B` → 6.2; the degree of the action → its §5.1.
- Downstream use: 5.4 (algebraic frames), 7 clauses: spherically complete → Tau Ceti
  `SphericallyCompleteSpace`; all radii, contractive maps → the Conventions of
  ResolutionInPositiveCharacteristicPartIV; p-spanning → DerivedDeRhamCohomology §0.23;
  orthonormal p-basis → ResolutionInPositiveCharacteristicPartIV §3.1; frame action, wound
  reduction → its §§5.1, 5.2; the frame norm → its §1.2; algebraic over `H` → Mathlib
  `IsAlgebraic`.
- Downstream use: 4.3 (frame gaps), 5 clauses: separated branches with a gap → 3.1; distortion and
  orthonormal p-bases → ResolutionInPositiveCharacteristicPartIV §3.1; wound reduction → its §5.2;
  finite separable, complete subfields → Mathlib; "not strictly decreasing" → Mathlib `StrictAnti`.
- Filed text: 16 sections compared (board issue 40830); departures: none. The two departures of
  the first round are repaired: the spectrum is seminormed as filed in section 2(c), and the three
  citations of the addition to DerivedDeRhamCohomology §0.23 (sections 4, 7 and 13) are carried as
  the planned section of that roadmap, recorded as a planned addition because the roadmap the filed
  text names as its author is not consumable. The filed parenthesis of section 13 on `T_A` is now
  the result 9.1(b), stated precisely.
- Beyond the filed text (reviewed as the rest): 9.1(b) with its route; the planned
  DerivedDeRhamCohomology section for fields, with kernels killed by Frobenius, nilpotent or
  complete; the seminormed Check of 2.1 and the Check of 9.1 on `p`-th powers.

## Not verifiable

- ResolutionInPositiveCharacteristicPartIV was read as a design submission at the head the repair
  names; no review has accepted it, and I could not confirm that this is still its head. Of its
  eighteen cited sections I read §§3.5 and 7.1 in full this round and resolved the others by their
  headings; the first round read ten in full.
- The routes marked as outlines in 2.3, 4.1, 5.1(b), 7.3, 8.1–8.3 and 9.2 were compared with the
  statements they use and not followed step by step in the library.
- The design of ResolutionInPositiveCharacteristicPartII, which the scope paragraph says plans the
  ring form of the p-basis facts, was not opened.

Automatic checks set aside as false positives: the citation of ProfiniteCohomologyPartII §1.7
"found nowhere" is a planned addition, which a design may cite by its expected id.

## Source issues

- none

## For the human reviewers

- Order: ResolutionInPositiveCharacteristicPartIV is on the board only as a triage and an
  unreviewed design, is absent from `merge-order/ORDER.txt`, and carries sixty needs citations of
  `packages/ResolutionInPositiveCharacteristicPartVI/design/README.md`. It must be accepted and
  placed before this roadmap's package.
- Licence: OAI26lib is Apache-2.0 with an unfilled copyright placeholder (filed text, licence
  field); the README restates statements in prose and declares no Lean.
- ResolutionInPositiveCharacteristicPartII is said to plan the ring form of the p-basis section
  planned here for DerivedDeRhamCohomology; which of the two writes it is a question of order.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1adb0275fa09696edafbb47868bde9a16b1ea7c1", "job": "REV-DESIGN-ResolutionInPositiveCharacteristicPartVI~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
