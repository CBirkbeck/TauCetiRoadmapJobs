<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42323#issuecomment-8070867356 -->
Review (claude) of 277ba44

Verdict: needs_changes

**Source independence:** 15 passages compared with 2 sources, none shared beyond seven words of a statement; largest share OAI26lib, 43 of 45 locators; contents compared with OAI26lib's folders: independent, the order of the layers being forced by the needs lines.

**Research link:** The five statements are inputs of the routes, in the formal library of OpenAI (2026), to the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in positive characteristic; this rests on the README's Summary and on OAI26lib's AR/FrameRatioCriterion.lean and AR/FrameFactorization.lean, which I read. No refereed source states them.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math), the only source of the headlines; the field is algebraic geometry and valuation theory; contact with the pins through p-bases, unitriangular groups, bounded series and product seminorms.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Every section of Layers 3 to 10 rests on ResolutionInPositiveCharacteristicPartIV, which is neither on main, nor an open roadmap pull request, nor in the merge order

   A roadmap may consume Mathlib, Tau Ceti, roadmaps on main, roadmaps earlier in the merge order and
   new roadmaps in open pull requests. ResolutionInPositiveCharacteristicPartIV is none of these: on
   the board it has a triage and a design submission that is open and not yet reviewed (head 547044f),
   and `merge-order/ORDER.txt` does not list it. The README cites eighteen of its sections
   (§§1.1–1.3, 2.1, 2.2, 3.1, 3.2, 3.4, 3.5, 5.1, 5.2, 5.4–5.6, 7.1, 7.3, 8.1, 8.3) on 59 `*Needs:*`
   citations, and all five statements the roadmap exists for (4.3, 5.4, 8.4, 10.3, 10.4) are written
   in its objects (frames and their norm, bounded series, motions, distortion, wound reduction, defect
   fields, Cartier data). The section check reports each citation as unresolved, and the dependency
   check, which does not see the supplier, places this roadmap right after
   MetricUltraproductsOfNormedRings; nothing orders it after Part IV. If Part IV's review renumbers or
   changes a section (its §3.5, for instance, says of itself that it belongs with
   MetricUltraproductsOfNormedRings Layer 6), these citations move with no check to show it.

   What I could verify: at the submission's head all eighteen ids exist, and I read §§1.2, 1.3, 3.5,
   5.1, 5.2, 5.4, 5.5, 5.6, 7.3 and 8.3 in full; each states what this design uses (for instance
   §1.2(d) gives `‖x/z‖ ≤ max(‖x/y‖, ‖y/z‖)` and `‖g⁻¹‖ = ‖g‖`, which the route of 3.1(b) uses;
   §3.5(c) gives the perturbation with `a²r < 1` that 4.2 and 4.3 use; §5.6(b) gives the integral ratio
   that step 4 of 5.4 uses; §7.3 has the hypotheses that step 3 of 10.1 checks).

   No edit of this README settles the point by itself: moving the notions down would re-plan Part IV's
   sections here. The smallest change is one of order: this design is held until Part IV's design is
   accepted and placed in the merge order, and then the eighteen ids are resolved again against the
   accepted text (the section check then runs clean, as the design's report indicates). The fix
   round should confirm the ids at that head and say so; see also the first bullet for the human
   reviewers.

2. **F02** (P2) Section 2.1 is stated for normed rings, but 5.3 applies it to `M ⊗_K M` with the product seminorm, which is not a norm when `K` is not complete

   An implementer who proves 2.1 as written cannot use it in step 1 of the route of 5.3. There `K` is a
   subfield of `M` with a common p-basis, with no completeness (in 5.4 it is the relative algebraic
   closure of `H` in `M`), and 2.1(a) is applied to `R = M ⊗_K M` with the product seminorm. That
   seminorm has a nonzero kernel as soon as `K` is dense and proper in `M`: for `a ∈ M ∖ K` and
   `a_m ∈ K` with `a_m → a`, `z = a ⊗ 1 − 1 ⊗ a = (a − a_m) ⊗ 1 − 1 ⊗ (a − a_m)` has
   `|z|_π ≤ ‖a − a_m‖ → 0`, while `z ≠ 0` because `1` and `a` are independent over `K`. This is the
   computation of the README's own Check under the AdicSpacesPartII addition (`ℚ ⊆ ℚ_p`), and it
   occurs in characteristic `p` in the README's own example of Layer 5: the relative algebraic closure
   of `𝔽_p(t)` in a completed algebraic closure of `𝔽_p((t))` is dense and proper (`Σ t^(n!)` is not
   algebraic). So `M ⊗_K M` is a seminormed ring, and 2.1 ("an ultrametric normed commutative ring
   with `‖1‖ = 1`") and the Conventions ("the spectrum of a normed commutative ring") do not cover it.

   The filed text and the source are seminormed: the filed text, section 2(c) (board issue 40830),
   defines the spectrum "of a seminormed commutative ring", and the library states the realisation of
   the spectral radius for a seminormed commutative ring with `‖1‖ = 1` (OAI26lib,
   NA/BerkovichSpectrum/SpectralRadius.lean, exists_hom_attaining_spectralRadius, OAI26lib line 110
   of that file's text; the spectrum is defined for a seminormed ring in Basic.lean, line 30). So this
   is also a narrowing of a filed statement.

   Smallest change: in 2.1 and in the Conventions entry on spectra, replace "normed" by "seminormed"
   (for both (a) and (b)), and add TropicalAndBerkovichArithmetic §0.12 to the `*Needs:*` line of 2.1:
   that section defines the spectrum of a seminormed ring with `‖1‖ ≤ 1` and identifies it with the
   spectrum of the separated completion, and its §0.13 is already stated for seminormed rings. On the
   instance above the statement then applies to `M ⊗_K M` and gives the point that 5.3 needs.

3. **F03** (P2) That the Tate ring `T_A` is a Tate subring at `p` is used by the routes of 10.1 and 10.2 but is stated only as a Check, with a pointer to a section that does not state it

   The Newton step 9.1 and the return 9.3 take as hypotheses two Tate subrings at `p`, `P ⊆ B(D)` and
   `Q ⊆ B(L)`. Step 2 of the route of 10.1 applies them with `P = T_A` over `D` and `Q` the Tate ring
   of `A` over `L = D̂`. The only place the README says that these are Tate subrings at `p` is the
   first Check of 9.1: "For `L` with an orthonormal p-basis and `A` integral, `T_A` is a Tate subring
   at `p` (6.2)". Section 6.2 does not state it: 6.2(a) says that `T_A` is a closed subring containing
   the constants, `T`, `y_A` and `P_A`, which gives three of the four clauses of the definition and not
   the fourth (every closed subring containing `T`, the integral constants and the `p`-th powers of
   the integral elements of `T_A` contains the integral elements of `T_A`). That clause is a theorem
   with a hypothesis: the library proves it for an ultrametric field of characteristic `p` with a
   finite orthonormal p-basis (OAI26lib, AS/Projection.lean, ball_induction, line 199 of that file's
   text; AR/FrameRatioCriterion.lean, isTateSubring_of_basis, line 130, used for the source and the
   target at lines 135 and 139 and in reducedRatio_eq_one_of_fixesReduction at line 403). So an
   implementer of 10.1 meets an input that no target, supplier section or pinned declaration provides,
   and a Check cannot carry it.

   Smallest change: state it as a result, for instance as a last clause of 9.1 (where the notion is
   defined): "Let `K` be an ultrametric normed field of characteristic `p` with a finite orthonormal
   p-basis and `A` an integral additive substitution over `K`. Prove that `T_A` is a Tate subring at
   `p`", with the two locators above, 6.2 and ResolutionInPositiveCharacteristicPartIV §3.1 on its
   needs, and a sentence in step 2 of 10.1 saying where the two p-bases come from (an orthonormal
   p-basis of `D` from the complete coordinate basis, ResolutionInPositiveCharacteristicPartIV §7.1;
   the axis `a` for `L`). The Check then becomes the case of the identity substitution (the Tate
   series), which is a value one can compute.

4. **F04** (P2) Three filed citations of "Part II's addition to DerivedDeRhamCohomology §0.23" are not carried: two are re-pointed to ResolutionInPositiveCharacteristicPartIV §3.5 and one is replaced by an argument inside a route

   The filed text cites that addition in the Needs of its sections 4, 7 and 13 (board issue 40830):
   clause (d), lifting along a p-basis, in the routes of 4(ii) and 13(ii), and clause (f), the p-rank
   in algebraic extensions, in the route of 7(ii). The README cites DerivedDeRhamCohomology only at
   §0.23; 4.2, 4.3 and 9.2 cite ResolutionInPositiveCharacteristicPartIV §3.5 instead, and step 1 of
   the route of 5.4 proves the one case of (f) it needs from the tower law and
   `TauCeti.IsPBasis.finrank_fieldRange_frobenius`. The design's report gives the reason
   (ResolutionInPositiveCharacteristicPartII is not consumable), but that reason applies equally to
   Part IV, which the design does consume, and a filed citation that the checks refuse is to be
   recorded as a planned addition, not re-pointed.

   The mathematics is not in doubt: I checked step 1 of 5.4 (for `H′ = H(u)` finite over `H`,
   `[H′ : H′^p] = [H′ : H]·[H : H^p]/[H′^p : H^p] = p^|x|`, and `x`, p-independent in `M`, stays
   p-independent in `H′` because `H′^p ⊆ M^p`), and its Check (`L = 𝔽_p(t^(1/p))`,
   `L^p(t) = 𝔽_p(t) ≠ L`). Smallest change: plan the cited statement as a `gaps` entry for
   DerivedDeRhamCohomology Layer 0 (the lifting property of a p-basis and the invariance of the p-rank
   under finite extensions, in the generality of that layer), list it under that supplier in the
   supplier contracts as a section the package adds, cite it by layer and description on the needs of
   4.2, 5.4 and 9.2 beside §3.5, and keep step 1 of 5.4 as the route. If Part II's own addition of the
   same statement is written first, the second to merge renumbers its addition and its citations.

**Summary.** The design carries the sixteen filed sections faithfully and its statements agree with
the formal library at every locator I opened (the fifteen sampled sections and the two the author
could not read), and every computed Check I recomputed is true. Changes are needed on four points:
the roadmap rests on ResolutionInPositiveCharacteristicPartIV, which is only an unreviewed
submission on the board; section 2.1 is stated for normed rings and used in 5.3 on a seminormed
ring; the fact that the Tate ring of a substitution is a Tate subring at `p`, which the routes of
Layer 10 use, is no target; and three filed citations of the DerivedDeRhamCohomology addition are
not carried. There are three small corrections and two format notes.

## C01 — Two headline sentences of the Summary state less than the hypotheses of the sections they summarise

A reader of the Summary alone takes the factorisation to hold for every motion with trivial
reduction that translates a p-spanning family by constants. Section 8.4 also asks that `D` have
all radii, an infinite residue field and a finite orthonormal p-basis, that every `r > 0` be the
norm of an element fixed by `τ`, and that every `τ(l_i)` be a polynomial. Likewise the last
headline says "Tate-valued after one integral additive substitution of bounded degree": 10.4(b)
gives the substitution, and the bound `deg c_B ≤ Λ` is 10.4(c), only when `A` is the identity, `v`
is a formal additive homomorphism and the entries of `w′` have degree at most `d`; the hypotheses
on `τ` (trivial reduction, `τ(X_i)` Tate) and on `f` are also left out. Add the missing clauses, or
say "under the hypotheses of 8.4" and "with a degree bound in the case of 10.4(c)".

## C02 — The status line of 1.1 says that UT/Superdiagonal.lean could not be read; the file is readable and its locators are right

The sentence "The service that reads OAI26lib refused UT/Superdiagonal.lean; the locators are as
filed" describes the state of a fetch, not the mathematics, and is out of date. I read the file at
the manifest's commit: EntriesIn and EntriesThrough (the latter with the condition
`j − i < d` in natural-number subtraction, so the diagonal and the entries below it count from
`d = 1` on, which a subring satisfies), EntriesThrough.mul_sub (the range `j − i ≤ d`),
EntriesThrough.mul and .inv, IntegralThrough, and exists_integral_ratio_of_entries, whose
hypothesis and conclusion are those of 1.2 word for word (a family `s : α → Subring R`, a start
`a₀`, the step for `h` over `s a` and `i < j` with `g/h` integral through `j − i`, giving
`s a ≤ s a′` and `x ∈ s a′` with `‖(g/h)_ij − x‖ ≤ 1`). Delete the sentence; the locators of 1.1,
1.2 and of the ProfiniteCohomologyPartII addition stand as verified.

## C03 — The planned SchemeAndStackFoundations section defines "geometrically connected" from Stacks without naming Mathlib's notion

Clause (c) of the planned section concludes that `S` is geometrically connected over `K` in the
sense of Stacks, Definition 10.48.3. The pinned Mathlib has the notion for morphisms of schemes,
`AlgebraicGeometry.GeometricallyConnected` (Mathlib/AlgebraicGeometry/Geometrically/Connected.lean),
and the README's Mathlib contract does not name it. So that the package does not introduce a second
notion, say in the planned section that the conclusion is `GeometricallyConnected` for
`Spec S → Spec K`, and list the declaration under "From Mathlib". (The statement itself I found
nowhere: Mathlib's file has no criterion by separable closedness and no statement on idempotents of
tensor products; Tau Ceti's `IsIdempotentElem.exists_isIdempotentElem_eq_tmul_one` asks for an
algebraically closed field, as the README says.)

## N01 — Process words in the README

The status lines and some routes narrate how the text was made: "read in full by the filer", "as
filed", "the filing states", "The service … refused", "the §R0.23 that an open revision adds",
"the §§0.32–0.34 that open revisions add". A status can be kept as a timeless label ("route
complete", "route an outline"); the rest belongs in the report.

## N02 — Two expected ids are not the next free ids on main

AdicSpacesPartII Layer R0 ends at §R0.22 on main and SchemeAndStackFoundations Layer 0 at §0.31, so
the next free ids there are §R0.23 and §0.32; the design expects §R0.24 and §0.35 on account of open
revisions. The ids are expectations and the package assigns them; the three others (ProfiniteCohomologyPartII
§1.7, TropicalAndBerkovichArithmetic §0.33, DefectOfValuedFields §4.2) are the next free ids on
main, and none of the five is used or mentioned in its supplier today.

## Questions for the author

- In step 4 of the route of 4.1, which section of MetricUltraproductsOfNormedRings gives that a
  family "of norm `1` and distortion `1`" keeps that property in the ultraproduct? Its §6.5(c)
  states the transfer for p-bases; the library (AR/FrameRatios.lean, the limit of the monomial
  bound) transfers a bound on p-monomial sums of a family that need not be a p-basis. I could not
  match this to one of §§1.5, 2.4, 2.5, 3.1, 3.4, 5.5 with certainty, and did not raise it.
- 5.2 asks that `K` have all radii; the library's statement (FR/AdditiveApproximation.lean,
  CommonPBasis.approx_of_additive) shows no such hypothesis in its own signature. Is it used in the
  route, or carried from the filing only?

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 | `S = ℤ ⊆ ℚ`, `d = 1`, `g = h = e₀₁(½)e₁₂(½)` in `U_3` | `g_02 = ¼`; `(gh)_01 = 1`, `(gh)_02 = ¼ + ¼ + ¼ = ¾`; `(gh)_01 − g_01 − h_01 = 0 ∈ ℤ`, `(gh)_02 − g_02 − h_02 = ¼ ∉ ℤ` | range `j − i ≤ d` sharp | none |
| 1.2 | `ℚ_p`, subring `ℤ`, `g = e₀₁(p⁻¹)`; subring `ℤ[1/p]` | `‖p⁻¹ − m‖ = p` for every integer `m`; `‖e₀₁(c − x)‖ = max(1, ‖c − x‖) = 1` | hypothesis needed; statement as in the library | C02 |
| ProfiniteCohomologyPartII addition | `S = 2ℤ`, `d = 2`, `g = h = e₀₁(2)e₁₂(2)`; `S = ½ℤ`; `S = 0` | `(gh)_02 = 4 + 4 + 2·2 = 12`, `12 − 8 = 4 ∈ 2ℤ`; `¼ ∉ ½ℤ`; `G_d(0)` = entries zero for `0 < j − i < d` = `U^(d−1)`, kernel `U^d`, `d = 1` the adjacent quotient | holds; closure under products needed | none |
| 2.1(a) | `ℤ` with the `p`-adic norm, `a = p`; `M ⊗_K M`, `K` dense proper in `M` | points `abs_p^s` (`s ≥ 1`) and the point with kernel `pℤ`; the `ℓ`-adic and trivial values give `1 > p⁻¹` at `p`; `inf ‖pⁿ‖^(1/n) = p⁻¹` at `s = 1`. Second instance: `abs(a ⊗ 1 − 1 ⊗ a)_π = 0`, element nonzero | true for normed rings; its use in 5.3 is on a seminormed ring | R02 |
| 2.2 | `𝔽_(p²) ⊗ 𝔽_(p²)`; `K(t^(1/p)) ⊗ K(t^(1/p))`; `K(t^(1/p)) ⊗ T` | idempotent pure tensor `x ⊗ y`: `x² = λx`, `y² = λ⁻¹y`, so `x ⊗ y = 1 ⊗ 1`; second ring `S[X]/((X − t^(1/p))^p)` local; third: `e^p ∈ T` for every `e`, so `e = e^p ∈ T` | holds | none |
| SchemeAndStackFoundations addition | `ℚ(i) ⊗ ℚ(i)`; `K[x]/(x²)`; `S = K × K`; `S = 0` | `e = (1⊗1 − i⊗i)/2`: `e² = (1⊗1 − 2i⊗i + 1⊗1)/4 = e`; `a + bx` has minimal polynomial `(X − a)²` for `b ≠ 0`, so `S_s = K`; `(a, b)` is a root of `(X − a)(X − b)`, so `S_s = S ≠ K`; `Spec 0 = ∅` | holds; `S ≠ 0` needed | C03 |
| 2.3 | `S = T = K` into `K × K` | diagonal isometric for the max norm, image closed and proper, `(1, 0)` not in it | density needed | none |
| AdicSpacesPartII addition (a), (b), (d) | `E ⊆ V`, vectors `v_i`; `𝔽_p` trivially normed, `‖x‖ = 2`; `ℚ ⊆ ℚ_p` | `T u = u − λ(u)λ(v_j)⁻¹v_j`: `‖T v_i‖ ≤ max(‖v_i‖, abs(λ(v_i))·‖v_j‖/abs(λ(v_j))) ≤ ‖v_i‖` by the choice of `j`; `abs(1 ⊗ 1)_π = 4`; `abs(a⊗1 − 1⊗a)_π ≤ abs(a − a_m)_p → 0` | holds; completeness needed in (d) | none |
| 3.1 | `ℚ_p(√p)/ℚ_p`, `p` odd; `𝔽_p((t))(t^(1/p))` | `‖e₀₁(2/√p)‖ = p^(1/2)`; `‖e₀₁(2√p)‖ = max(1, p^(−1/2)) = 1`; one embedding, agreeing at `t^(1/p) ∉ C`. In (b): `‖σ(l(g))/l(g)‖ ≤ max(d, d) = d < Δ` | holds; separability needed; `M` is ultrametric as soon as a contractive `β` exists (integers have norm ≤ 1) | none |
| 3.3 | `H = C = D`; the last step of the route | `M(C)` one point, `m = 0`; `f′(e) = Σ f(j(t_k))f(j(b_k)) = Σ f(i(t_k))f(j(b_k)) = f(e)`, `f′∘j = f′∘i` on `C`, so `x_f(e) = 1` | holds; agrees with exists_separable_tests | none |
| 4.1, 4.2, 4.3 | `n ≤ 1`; `H = M` | the only frame is `1`, of norm `1 ≠ δ`; ratio `1`; `[D : C_i]` embeddings all equal, so `C_i = D` | consistent | none |
| 5.1 | empty family; `n = 0`; `K` algebraically closed | `u = c` gives `‖y − c‖ ≤ 1`; `G(s·u) = G(u)` gives `G(s) = G(1) = G(0) = 0`; root `s` of `T^(p^n) + Σ G_i(1)T^(r_i) − c`: `c − Σ G_i(s^(p^n)) = s^(p^n)` | holds; agrees with Confined, confined_of_isAlgClosed, confined_of_spanning | none |
| 5.2 | `K = M` | `M` is confined (take `u = y`), and ResolutionInPositiveCharacteristicPartIV §5.6(a) gives closure | consistent | none |
| 5.4 | step 1 with `H′ = H(u)`; `H = 𝔽_p(t)`, `L = 𝔽_p(t^(1/p))`; (b) with `x` empty | `[H′ : H′^p] = p^(abs x)`; `L^p(t) = 𝔽_p(t) ≠ L`; `M` perfect, so the empty family is a p-basis | holds; hypotheses as in exists_algebraic_frame | R04 |
| 6.1 | `A = (0, X + X^p)`; `A = (0, X + tX^p)`, `B = (1, X)`; `A = (0, c)`, `B = (1, X)` | `y_A = Σ(−1)^i T^(p^i)`, `y_A + y_A^p = T`; `A·B = (1, X + t^pX^p)`, `B·A = (1, X + tX^p)`; `c_A^(q_B)(c_B(y_B(y_A))) = c_A^(q_B)(y_A^(q_B)) = (c_A(y_A))^(q_B) = T^(q_Aq_B)` | holds; order of composition as stated | none |
| 6.2 | `c = X + tX^p`; `f = Σ a_mT^m`, `‖a_m‖ = 1 − 1/(m+2)`; `A = (1, X)`, `f = C(t)` | `deg c̄ = 1 ≠ p`; `‖f‖ = 1`, `red f = 0`; `‖α_A f‖ = ‖t‖^p` | holds; agrees with Integral, norm_twistedMap, reduceCoeff_eq_reduceCoeff_iff | none |
| 7.1 | `e₀₁(T²)`, `p` odd; `Σ T^m`; `Λ` at `k = 𝔽_p`, `𝔽_p(s)` | ratio `e₀₁(2TS + S²)`; coefficient of `S` is `Σ mT^(m−1)`, nonzero at every `m ≡ 1` mod `p`; `J = 2·2·2·1 = 8`, `J = 8p²` | holds; `Λ` as degreeBound | none |
| 7.2 | `e₀₁(T + T^p)`, `t = 1, 2`; `e₀₁(T²)` | `dec_1 = e₀₁(T)`, `v = e₀₁(T^p)e₀₁(T)`; `dec_2 = 1`, `H = v` of degree `p ≤ p²`; coefficients at `1` and `p` lie `p^t − 1` and `p^t − p` below a multiple of `p^t`, beyond `N` for large `t` | holds | none |
| 7.3 | `k = 𝔽_p`, `v = e₀₁(T^p)`, `m = 1`, `m = p` | `T² ∣ T^p`; with the identity, `E_01 = T^p − H_01`, `deg H_01 ≤ 1`, so `T^(p+1) ∤ E_01`; `A = (1, X)`: `E = 1`, `H = v`, twist `1 ≤ 4p` | holds | none |
| 7.4, 7.5 | `v = 1`; `z = Σ(−1)^i T^(p^i)`; `z = Σ T^m` | `deg c_B = 1 ≤ Λ`; `z + z^p = T`, `z(T+S) − z(T) = z(S)`; `(1 − T)z = 1` | holds; agree with exists_stabilizer_factor, isPolynomial_of_mul_pow, exists_substitution_of_additive_relation | none |
| 8.1 | `B = 𝔽_p[c]`, `I = (c)`, `y = Σ c^(p^i)X^(p^i)`; `y′ = Σ X^(p^i)` | `y^p = Σ c^(p^(i+1))X^(p^(i+1))`, `y = cX + y^p`; coefficients `1 ∉ I` | hypothesis needed; agrees with mem_polynomialMod_of_generatedOver | none |
| 8.4 | `τ = C`, `c = 0` | `A` the identity, `f = C(g)`, ratio `1`, `red 1 = 1` | consistent; hypotheses as in exists_frame_factorization | C01 |
| 9.1 | `β = ι_*`; the Check on `T_A` | distance `0`; `T_A` has three of the four clauses by 6.2(a), the fourth is the library's ball_induction under an orthonormal p-basis | statement agrees with ImprovesFiltration.dist_lt_one_and_mem; the Check asserts an unstated theorem | R03 |
| 9.3 | identity against `T ↦ T + T²` | agree on constants, differ at `T` | step 2 needs `T` fixed | none |
| 10.1 | `(identity, C, 1)` | `red 1 = 1`, distance `0`, constants in `T_A` | agrees with Motion, FixesReduction, HasReparametrizedReduction, reducedRatio_eq_one_of_fixesReduction | R03 |
| 10.3 | p-degree `0` | no defect field (ResolutionInPositiveCharacteristicPartIV §7.1, Checks, read at the submission's head) | agrees with CartierFrame.woundReduction | R01 |
| 10.4 | `τ = C`, `A` the identity, `f = C(g)` | `v = 1`, `w′ = C∘w̄`, `B` the identity, `1 ≤ Λ` | agrees with CartierFrame.dist_lt_one_and_exists_tate_substitution | C01 |
| TropicalAndBerkovichArithmetic addition | `A = B = C`; `K → K × K`; `B ⊗_A C = 0` | pushout the separated completion of `A`; projections agree after the coprojections and differ; `‖1_P‖ = ‖i(1)‖ ≤ 1` for every cocone | holds | none |
| DefectOfValuedFields addition | `K = ℚ ⊆ ℚ_p`, `p` odd; `M` trivially valued | `√(1 + p) ∈ ℚ_p ∖ ℚ`; `K̄ = K`, nothing to prove | hypothesis needed | none |

## Duplication and overlap audit

- By object, at the pins: nothing in Mathlib or Tau Ceti states frames through a distance, branch
  distances, confinement, additive substitutions, decimation, the Newton step or moving ratios.
  What the library has near the additions is named by the README correctly:
  `TauCeti.Huber.BanachModule.productSeminorm_tmul` and `productSeminorm_eq_zero_iff` ask for a
  complete nontrivially normed field (the variables at
  `TauCeti/RingTheory/Huber/BanachModule/ProductSeminorm.lean`), the contractive projections of
  `TauCeti/Analysis/Normed/Module/HahnBanach/Nonarchimedean.lean` ask for a spherically complete
  field, and `IsIdempotentElem.exists_isIdempotentElem_eq_tmul_one` for an algebraically closed one.
- Every Mathlib and Tau Ceti name of the README exists at the pins (checked:
  `spectralNorm_unique`, `spectralNorm.normedField`, `spectralNorm_extends`, `smoothingSeminorm`,
  `Choose.choose_modEq_prod_range_choose`, `Ideal.exists_pow_inf_eq_pow_smul`,
  `Module.finrank_mul_finrank`, `PowerSeries.IsRestricted`, `MvPowerSeries.IsRestricted`,
  `PowerSeries.expand`, `PowerSeries.trunc`, `Filter.hyperfilter`, `algebraicClosure`,
  `PrimeSpectrum.isOpenMap_comap_algebraMap_tensorProduct_of_field`; and
  `TauCeti.sphericallyCompleteSpace_of_finiteDimensional`,
  `Submodule.exists_infDist_eq_dist_of_sphericallyComplete`,
  `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` (stated over a complete normed field, as
  the README says), `TauCeti.IsPBasis.finrank_fieldRange_frobenius`,
  `TauCeti.UpperUnitriangularGroup.adjacentHom`, `superdiagonalSubgroup`,
  `PowerSeries.HasGaussNorm.subring`).
- Suppliers on main: every cited section exists (ProfiniteCohomologyPartII §§1.1–1.3;
  AdicSpacesPartII §§R0.5, R0.18; TropicalAndBerkovichArithmetic §§0.1, 0.7, 0.8, 0.11, 0.13–0.16,
  0.25; DefectOfValuedFields §§2.3, 4.1; PadicDifferentialEquationsAndRigidCohomology §RD.0.33;
  RestrictedPowerSeries §§0.1, 1.1; AdditivePolynomialsAndWoundUnipotentGroups §§1.1, 1.5, 1.6;
  PadicFunctionalAnalysis §§1.3, 2.2, 2.4; DerivedDeRhamCohomology §0.23;
  ClassicalArithmeticCompletion §2.10; GroupSchemesOverABase §4.7; LocalFieldsRamificationPartII
  §4.1, earlier than DefectOfValuedFields in the merge order). MetricUltraproductsOfNormedRings
  §§1.5, 2.4, 2.5, 3.1, 3.4, 5.5 exist at the head of its open pull request, and its consumer line
  for this roadmap names Layer 3, §2.5 and §5.5.
- The five planned additions: each supplier is on main, each layer named exists, each statement is
  general (no frame, no characteristic `p` beyond what the statement needs) and none is stated in
  its supplier, in Mathlib or in Tau Ceti; the README lists each under its supplier as a section it
  adds. One line: ResolutionInPositiveCharacteristicPartVII is said to make an addition of its own
  to DefectOfValuedFields Layer 4; the second to merge renumbers its addition and its citations.
- No open pull request changes this roadmap, drops an id it cites, or defines an id only in a
  revision.

Overlap check: read MetricUltraproductsOfNormedRings, ResolutionInPositiveCharacteristicPartV, AdditivePolynomialsAndWoundUnipotentGroups; shared objects: the distortion of a finite p-basis, owned by MetricUltraproductsOfNormedRings §6.5 and used here through ResolutionInPositiveCharacteristicPartIV §3.1; additive series `Σ a_iT^(p^i)`, owned by AdditivePolynomialsAndWoundUnipotentGroups §1.6 and cited in 7.1; the "frames" of ResolutionInPositiveCharacteristicPartV are other objects.

## Checks run

Dependency check:

```text
candidate: ResolutionInPositiveCharacteristicPartVI is not in the merge order yet; checked as if placed after MetricUltraproductsOfNormedRings (the intake inserts it when its design is accepted)
depcheck: 134 roadmaps, 642 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Section check: 59 lines, all of one form, and no CYCLE, HELD, NO-NEEDS or
UNSECTIONED line:

```text
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartVI/README.md:1526: ResolutionInPositiveCharacteristicPartIV §7.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartVI/README.md:1527: ResolutionInPositiveCharacteristicPartIV §8.3: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings
sections: 59 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are the subject of R01. This lane does not elaborate Lean, and a design has no
`Suggested.lean`.

## Copyright, licences and scope

Twelve passages of the README were set beside the docstrings and statements of the library at
their locators (the definitions of confinement, separated branches, a step and a Tate subring at
`p`; the statements of 3.3, 5.3, 5.4, 7.4, 8.1, 8.4, 10.1, 10.4) and the planned
SchemeAndStackFoundations section beside Stacks 10.48.2, 10.48.3 and 10.48.6. The source is Lean
code with one-sentence docstrings; the README's prose is its own. The longest shared run is seven
words, in the Summary's sentence on the factorisation ("with `e` integral, `f` based at `g`"),
which is the statement itself. The library has no table of contents; its files are grouped by
folder, and the layers do not follow the folders (Layer 2 draws on three, Layer 8 on four). The
order of the layers is forced: 3 needs 2, 4 needs 3, 5 needs 4, 7 needs 6, 8 needs 1, 5, 6 and 7,
9 needs 6, 10 needs 6, 7 and 9.

Source independence: 15 passages compared with 2 sources, none shared beyond seven words of a statement; largest share OAI26lib, 43 of 45 locators; contents compared with OAI26lib's folders: independent, the order of the layers being forced by the needs lines.

Research link: The five statements are inputs of the routes, in the formal library of OpenAI (2026), to the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in positive characteristic; this rests on the README's Summary and on OAI26lib's AR/FrameRatioCriterion.lean and AR/FrameFactorization.lean, which I read. No refereed source states them.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math), the only source of the headlines; the field is algebraic geometry and valuation theory; contact with the pins through p-bases, unitriangular groups, bounded series and product seminorms.

## Verified sound

- Sources, the seeded sample (15 sections) and the two sections the author flagged as unverified:
  1.1, 1.2 (UT/Superdiagonal.lean), 3.1, 3.3 (AR/BranchDistance.lean), 5.1 (FR/Confinement.lean),
  5.2 (FR/AdditiveApproximation.lean), 5.4 (AR/AlgebraicFrames.lean), 6.2 (AS/Integral.lean,
  AS/Reduction.lean), 7.2 (AR/Decimation.lean), 7.4, 7.5 (AR/PolynomialFactors.lean), 8.1
  (RT/PowerSeries/PolynomialReduction.lean), 8.4 (AR/FrameFactorization.lean), 9.1
  (NA/BoundedSeries/Filtration.lean), 10.1, 10.3 and also 10.4 (AR/FrameRatioCriterion.lean). In
  each the declaration named exists in the file named, and its hypotheses and conclusion are those
  of the README (the points of R02 and R03 aside). Stacks: the three tags and numbers agree
  (10.48.2 is 037S, 10.48.3 is 037T, 10.48.6 is 037W).
- Checks: the 28 rows above recompute the Checks of the sampled sections, of the headline
  sections and of the five additions; all are true and each can fail for a wrong variant.
- The five planned additions, as statements: derivations checked for the ProfiniteCohomologyPartII
  section (product formula), the AdicSpacesPartII section (a), (b) (the projection and the cross
  norm), the SchemeAndStackFoundations section (Galois descent of the algebra generated by the
  conjugates of an idempotent; the finite-product decomposition of a finitely generated algebra)
  and the route of 3.1(b).
- The README has no machine path, no `gap:` token and no "must provide" line; `design/plan.json`
  declares five `gaps` entries, each named as a prerequisite of the targets that use it, and its
  prerequisites agree with the needs lines.
- Downstream use: 10.4 (the frame ratio criterion), 9 clauses: `Z`, the defect field and the
  complete coordinate basis → ResolutionInPositiveCharacteristicPartIV §7.1; Cartier data, `g`,
  `w`, the Plücker action → its §§8.1, 8.3; the motion `τ`, trivial reduction, `dist(τ, C)` → its
  §2.2; Tate series and `red` → its §2.1; the frame norm and ratio → its §1.2; the integral
  substitution `A`, `T_A`, `P_Ā`, `α_Ā` → 6.1, 6.2; polynomial translation ratio, formal additive
  homomorphism, `Λ` → 7.1; the conclusion's `B` → 6.2; the degree of the action → its §5.1. Every
  provider outside this README is Part IV: R01.
- Downstream use: 5.4 (algebraic frames), 7 clauses: spherically complete → Tau Ceti
  `SphericallyCompleteSpace`; all radii, contractive maps → the Conventions of
  ResolutionInPositiveCharacteristicPartIV; p-spanning → DerivedDeRhamCohomology §0.23;
  orthonormal p-basis → ResolutionInPositiveCharacteristicPartIV §3.1; frame action, wound
  reduction → its §§5.1, 5.2; the frame norm → its §1.2; algebraic over `H` → Mathlib
  `IsAlgebraic`.
- Downstream use: 4.3 (frame gaps), 5 clauses: separated branches with a gap → 3.1; distortion and
  orthonormal p-bases → ResolutionInPositiveCharacteristicPartIV §3.1; wound reduction → its §5.2;
  finite separable, complete subfields → Mathlib; "not strictly decreasing" → Mathlib `StrictAnti`.
- Filed text: 16 sections compared, with the scope, conventions, "Owned elsewhere" and "Why it
  matters" paragraphs; departures: R02 (the spectrum narrowed from seminormed to normed rings),
  R04 (three citations). Carried as filed: every other statement, each status, the five additions
  (moved to the ends of their layers, as the rule on additions asks), the end goal in the Summary.
  The clause of the filed section 2(iii) with "`p = 0`" reads `(p : R) = 0`, characteristic `p`, in
  the library (AR/BranchDistance.lean, in the proof of exists_separable_tests); it is carried as
  the citation of TropicalAndBerkovichArithmetic §0.25, which needs no characteristic.
- Beyond the filed text (reviewed as the rest): 7.1 over every commutative ring; 2.1 as a section
  of its own; step 1 of 5.4; the 55 Checks; the comparisons with ClassicalArithmeticCompletion
  §2.10 and AdditivePolynomialsAndWoundUnipotentGroups §1.6.

## Not verifiable

- The sections outside the sample (2.3, 3.2, 4.1–4.3, 5.3, 7.3, 8.2, 8.3, 9.2, 9.3, 10.2) were
  compared with the filed text and their Checks recomputed, and for 4.1, 5.3 and 10.2 the library
  statement was opened; their routes, which the README marks as outlines, were not followed step
  by step in the library.
- ResolutionInPositiveCharacteristicPartIV was read only as a submission that no review has
  accepted; eight of its eighteen cited sections were resolved by their headings alone.
- The design of ResolutionInPositiveCharacteristicPartII (an open submission on the board) was not
  opened; R04 rests on the filed text and on this README.

Automatic checks set aside as false positives: the three "found nowhere" citations of
ProfiniteCohomologyPartII §1.7, AdicSpacesPartII §R0.24 and SchemeAndStackFoundations §0.35 are
planned additions, which a design may cite by the expected id.

## Source issues

- none

## For the human reviewers

- Order of the family: this design cites ResolutionInPositiveCharacteristicPartIV on 59 needs
  citations; that roadmap is an unreviewed design submission on the board and absent from
  `merge-order/ORDER.txt`. R01 cannot be settled by an edit; Part IV must be accepted and placed
  first.
- Licence: OAI26lib is Apache-2.0 with an unfilled copyright placeholder (filed text, licence
  field); the README restates statements in prose and declares no Lean. No `Suggested.lean`
  exists yet to compare with the library's names.
- R04 asks for a planned DerivedDeRhamCohomology section that ResolutionInPositiveCharacteristicPartII
  also plans; which of the two parts adds it is a question of order between two submissions.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "277ba44d504cf7304007f95fe2bcc02ece728562", "job": "REV-DESIGN-ResolutionInPositiveCharacteristicPartVI", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
