<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45690#issuecomment-8082144261 -->
Red team round 2 pass a (claude) of 7a8022a

Verdict: needs_changes

**Source independence:** 13 passages compared by hand with 2 sources (the Summary's three bullets on 5.4, 8.4 and 10.4, the routes of 4.1 and 7.2, the definitions of 9.1, the statement of 9.3 and four docstrings of `Suggested.lean` beside OAI26lib; the unit for SchemeAndStackFoundations beside Stacks 10.48.2, 10.48.3 and 10.48.6), and the whole README and `Suggested.lean` compared mechanically with every cited file of OAI26lib; two sentences shared (S01); largest share OAI26lib, 68 of 69 lines carrying a locator; contents compared with OAI26lib's folders: independent (Layers 2, 5, 7, 8 and 9 each draw on several folders; the order of the layers is forced by the needs 3 → 2, 4 → 3, 5 → 4, 7 → 6, 8 → 5 and 7, 9 → 6, 10 → 7 and 9).

**Research link:** 4.3, 5.4, 8.4, 10.3 and 10.4 are the inputs, in the formal library of OpenAI (2026), to the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in characteristic `p`, which the README's Summary names as input for finiteness of Ш over global function fields; rests on the README's Summary and on the library files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI collection's library (openai/math, `lean/OAI`, unrefereed), the only source of the headlines. Field: mathematics (nonarchimedean analysis and algebra in characteristic `p`). The pull request's author matches no author of the source.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Two sentences of the Summary follow docstrings of the formal library clause by clause

   The roadmap is published under the project's licence and says of itself that it restates the
   library in its own words; a reader who opens the library finds two of its Summary sentences there
   with words exchanged.

   *Factorisation* (Summary, lines 35–37): "`τ(g) = e·f` with `e` integral, `f` based at `g` over the
   polynomial ring of an integral additive substitution `A`, and the twisted reduction of `e` of
   polynomial translation ratio". The docstring of `exists_frame_factorization` (OAI26lib,
   `AlgebraicGeometry/Resolution/Arcs/FrameFactorization.lean`, lines 425–427 of the extraction) has
   the same three clauses in the same order, with the same letters `e` and `f` and the same idiom
   "based at `g`"; nine consecutive tokens are shared ("`e`·`f` with `e` integral, `f` based at
   `g`"), and the rest differs by "transformed" for "twisted" and "having" for "of". The statement
   8.4 itself is worded differently (it names no `e` and says "constant term `g`").

   *Algebraic frames* (Summary, lines 25–26): "A frame carrying a tuple over `H` to a point with
   wound reduction has integral ratio with a frame algebraic over `H`." The docstring of
   `exists_algebraic_frame` (OAI26lib, `AlgebraicGeometry/Resolution/Arcs/AlgebraicFrames.lean`,
   lines 333–334) has the two clauses in this order; eight consecutive words are shared ("over `H` to
   a point with wound reduction"), and the second clause is the source's with its two halves
   exchanged. The same eight words recur in the *Frame gaps* bullet (line 28).

   Smallest repair, in the words the sections already use:

   - *Algebraic frames*, second sentence: "If `y` is a tuple with entries in `H` and `g ∈ U_n(M)` is
     such that `g·y` has wound reduction, some `g′ ∈ U_n(M)` with all entries algebraic over `H` has
     `‖g′/g‖ ≤ 1`."
   - *Frame gaps*: "… a frame `g` over `D` such that `g·y` has wound reduction for a tuple `y` with
     entries in `H`, …".
   - *Factorisation*, last sentence: "If `g·l` has wound reduction and every `τ(l_i)` is a polynomial,
     there are an integral additive substitution `A` and a frame `f` with entries in `P_A` and
     constant term `g` such that `‖τ(g)/f‖ ≤ 1` and `α_Ā(red(τ(g)/f))` has polynomial translation
     ratio."

   A mechanical comparison of the whole README and of the docstrings of `Suggested.lean` with every
   cited library file found no other shared run of eight words or more in prose (the remaining long
   runs are formulas and declaration names).

**Summary.** One finding (P2), four small corrections and three format notes. The five findings
of round 1 are repaired and the repairs introduced no error. No stated result was found false.
The finding is about wording: two sentences of the Summary follow docstrings of the formal library
clause by clause. This round could read the cited library files, which round 1 could not: 139
declaration names in 28 files were found where the README cites them, and the hypotheses of the
source statements of Layers 3 to 10 were set beside the README's.

## Round 1 findings at this head

- **Pass a F01, pass b F03 (9.2 used the extension of a motion stated only inside 9.3; 9.3 rested
  on unstated lemmas): repaired.** 9.1 now has "(c) *Extension of coefficient maps* … `φ^` … is the
  only ring map `B(D) → B(L)` with these two properties … `dist(φ^, ψ^) = dist(φ, ψ)` … `τ^` is an
  isometric ring automorphism of `B(D)`" and "(d) *Tate subrings under perturbations of the
  identity* … Then `f(Q) ⊆ Q`". The route of 9.2(a) reads "Invert the extension `τ^` of `τ` to
  `B(D)`, an isometric automorphism (9.1(c))"; steps 1, 2 and 4 of 9.3 cite 9.1(c) and 9.1(d). The
  needs are 9.2 → 9.1 and 9.3 → 9.1, 9.2, with no back edge. Both clauses were recomputed (table
  below); (d) without the scale hypothesis of the source is true, the non-integral elements being
  handled by `f(x) = f(C(d))·f(C(d⁻¹)·x)`.
- **Pass a F02, pass b F02 (the semilinear projection was a target of no section): repaired.**
  6.1(d) states "an additive map `π : K[[T]] → K[[T]]` with `π(1) = 1` and
  `π(α_A(f)·h) = f·π(h)` …" and 6.2(d) the bounded form with `‖π(f)‖^q ≤ ‖f‖`. 6.1(b), step 1 of
  7.4, step 4 of 8.3 and 9.1(b) cite them. The route of 6.1(d) was recomputed line by line
  (`K[T] = K[c(T), T^q]` by descending induction; coefficient identity
  `Σ P(f_i^q·g_(n−i)) = Σ f_i·P(g_(n−i))`), and so was that of 6.2(d).
- **Pass b F01 (false sentence on residues in the route of 8.2(a)): repaired.** The clause is gone;
  the route now bounds the coefficients of a p-sum in `τ(b)` by peeling constant terms ("with
  `c_e = C(c_e(0)) + T·c′_e`, the p-sum minus `Σ_e C(c_e(0))^p·τ(b)^e` … is `T^p` times the p-sum
  with coefficients `c′_e`") and says "the residues of the `j(τ(b_i))` need not be those of the
  `j(C(b_i))` (Checks)". The new Check (`τ(s) = C(s) + T` on `𝔽_p(s)((t^ℝ))`) was recomputed.
- **Small corrections and notes of round 1: applied** (the Tau Ceti declarations for additive
  series and `dec_t`; the comparison with TropicalAndBerkovichArithmetic §0.17a, now in Scope and
  ownership; `D : Type*` in `exists_algebraic_frame`; 4.2 called "the deep statement through which
  5.4 is reached"; status of 3.1; "commutative" in 2.3;
  `TauCeti.Huber.BanachModule.productSeminorm` beside AdicSpacesPartII §R0.5; full roadmap names;
  docstrings of the fields of `FrameAction`; the file of `Subring.unitClosedBall`). The note on ids
  that other open work also takes was settled as not actionable; its reason holds and it is not
  raised again.

No repair introduced a new error. Two loose ends of the repairs are C02 and C03 below.

## C01 — 5.3 uses the common p-basis of 5.1, and its *Needs:* line does not list 5.1

The statement of 5.3 (line 763) takes "a subfield with a common p-basis", a notion defined in 5.1
(line 698), and step 2 of its route uses the orthonormality that definition contains. The *Needs:*
line (lines 785–787) lists 2.1 and the suppliers only. Adding 5.1 creates no cycle (5.1 needs no
section of this roadmap, and 5.4 already needs both).

## C02 — The Dependencies paragraphs do not name every section of ResolutionInPositiveCharacteristicPartIV that the sections use

The Conventions (lines 143–147) say that the Dependencies paragraph of a layer names, for each
section, the sections of that roadmap it uses. Five entries fall short of that: 4.2 (its statement
uses orthonormal p-bases and frame actions, §§3.1 and 5.1, and the entry has §§1.2, 3.5 and 5.2);
4.3 (frame actions, §5.1); 5.4 (frame actions, wound reduction and the frame norm, §§5.1, 5.2 and
1.2; the entry has §§3.1 and 5.6); 8.4 (frame actions, §5.1); and 8.2, whose new Check cites §3.2
(Checks) and §3.5(d) while the entry has §§2.1, 2.2 and 3.1. The edge to that roadmap exists in
every layer, so no supplier edge is lost; add the sections, marking those of 8.2 as used by the
Check only.

## C03 — 9.3 keeps the hypothesis that the extension of `χ` preserves scales, which its route no longer uses, and the route of 10.1 does not say where it comes from

After the repair 9.1(d) has no scale hypothesis, and step 4 of 9.3 applies it to `χ^` using only
`χ(L) ⊆ Q`; so the clause "the extension of `χ` to `B(L)` preserves scales" (line 1569) is used by
no step. It is the filed statement (section 13(iii) of board issue 40830) and stays. A reader of
10.1, step 4 ("9.3 returns to `τ`"), is left to find the hypothesis: it holds because `χ`, a ring
map out of a field of characteristic `p`, sends every element of the perfect `k` to a constant
(`χ(w^(p^m)) = χ(w)^(p^m)` has no coefficients in degrees `1, …, p^m − 1`, for every `m`), and `k`
has all radii (ResolutionInPositiveCharacteristicPartIV §7.1). One sentence in 9.3 saying that the
hypothesis is kept as in the source and is not used by the route, and one in step 4 of 10.1 giving
this reason, would close it.

## C04 — The References call "cited" six library files that no section cites

The entry [OAI26lib] (lines 2047–2059) lists under "Files cited"
`Analysis/Nonarchimedean/Tensor/{Seminorm, Pushout}`, `Analysis/Nonarchimedean/NormedSpace/HahnBanach`,
`Analysis/Nonarchimedean/BerkovichSpectrum/Idempotents`, `RingTheory/Frobenius/NormedLift` and
`LinearAlgebra/Unitriangular/CoefficientReduction`. No locator of the README or of the six units
names them: their statements are the ones the roadmap takes from its suppliers (the product
seminorm, pushouts, the projection lemma, idempotents of clopen sets, perturbation along a p-basis,
reduction of frames). A reader who looks for the place where they are used finds none. Say
"files cited, and files compared for the statements taken from the suppliers:" and keep the six in
the second group, or cite each where its statement is compared.

## N01 — The Summary and the consumers paragraph differ on what the named input is derived from

Line 10 says ResolutionInPositiveCharacteristicPartVII "derives from them" (the two named
statements) the named input; line 1766 says "from the second". The second agrees with
ResolutionInPositiveCharacteristicPartIV; use it in both places.

## N02 — Two library names without their place in the contracts

`Module.Projective.exists_dual_eq_one` is on the *Needs:* line of 6.1 and absent from "From
Mathlib"; in the unit for ProfiniteCohomologyPartII, `UpperUnitriangularGroup.superdiagonalSubgroup`
lacks the `TauCeti.` prefix that the two names beside it carry.

## N03 — In 9.1 the letter `T` is the variable and a ring in the same paragraph

"Subrings `S ⊆ T` of `B(L)` form a step if `T` lies in the unit ball" and, two lines on, "contains
the constants and `T`" (lines 1427–1430). Another letter for the larger ring of a step would spare
the reader.

## Verified sound

Counts: 13 Lean declarations read (9 definitions, 4 theorems), each beside its README statement,
its elaborated type and, for the four theorems and `FrameAction`, `WoundStabilizer`,
`WoundReduction`, `HasSeparatedBranches`, the source's declaration; 33 README sections and 6
supplier units read in full; 140 locators of the README into OAI26lib checked by name against 28
files, 139 found as declarations (the 140th, "the finiteness of lifts", is prose), and the 3 Stacks
locators (Stacks lines 5425, 5440, 5457); the statements of 65 source declarations set beside the
README's for hypotheses; 62 Checks of the README and 18 of the units evaluated; 45 supplier
sections found under their ids (table below); 19 library names opened at the pins.

**Source statements against the README** (files read in the sources cache; none was readable in
round 1 beyond six). No hypothesis of a source statement is missing from the README, and none is
added that changes a statement:

- 4.1, 4.2, 4.3: `PerturbationBound`, `exists_perturbationBound`, `norm_frame_ratio_le_one`,
  `not_strictAnti_of_frame_gap` (FrameRatios.lean lines 67–75, 285–289, 565–574, 589–605). The
  obstruction of step 2 of 4.1 is the source's (line 154).
- 3.1–3.3: `SeparatedBranches`, `SeparatedBranches.exists_lift`, `mem_range_of_agree`,
  `exists_continuous_minRatioNorm`, `exists_separable_tests` (BranchDistance.lean lines 128, 194,
  243, 536, 574); the quantifier over `j : N → L` of 3.2 is the source's `IsMinRatioNorm` (line 509).
- 5.1–5.4: `Confined` (Confinement.lean line 33), `confined_of_isAlgClosed`, `confined_of_spanning`,
  `CommonPBasis`, `CommonPBasis.approx_of_additive`, `exists_approx_frame_of_norm_ratio_le_one`,
  `exists_algebraic_frame`, `exists_algebraic_frame_of_isAlgClosed`.
- 2.2, 2.3: `exists_separable_decomposition`, `idempotent_descends`, `exists_limit_of_bounded_rank`.
- 6.1, 6.2: `AdditiveSubstitution`, `exists_projection` (FormalSeries.lean line 306),
  `IsProjection` with `norm_le : ‖π f‖ ^ p ^ A.twist ≤ ‖f‖`, `exists_projection`
  (Projection.lean line 65), `tateSubring_eq_closure`, `ball_induction`.
- 7.1–7.5: `PolynomialTranslationRatio`, `FormalAdditiveHom`, `jetCount`
  (`m * (n * (n * (p ^ m) ^ (pRank p k).toNat))`), `degreeBound`, `CoefficientGap`,
  `eventually_coefficientGap`, `eventually_splitsAt` (with `v(0) = 1`), `SplitsAt.formal_tail`,
  `SplitsAt.split`, `exists_jet_factorization`, `exists_stabilizer_factor`,
  `isPolynomial_of_mul_pow`, `exists_substitution_of_additive_relation`.
- 8.1–8.4: `mem_polynomialMod_of_generatedOver`, `exists_complete_extension_with_pBasis`,
  `approximateAdditiveRelation_of_algebraic`, `exists_polynomial_approximation_in_extension`,
  `exists_frame_factorization`.
- 9.1–9.3: `FiltrationStep` (with `S ≤ T`), `IsTateSubring`, `PreservesScales`,
  `ImprovesFiltration`, `ImprovesFiltration.dist_lt_one_and_mem`, `IsTateSubring.preserved` (which
  carries the scale hypothesis the README's 9.1(d) drops, rightly), `extend`,
  `extend_comp_C_of_X`, `dist_extend`, `bijective_extend`, `isometry_extend`, `FormalSquare`,
  `nonempty_formalSquare`, `improvesFiltration`, `dist_lt_one_and_mem`.
- 10.1–10.4: `Motion`, `reducedRatio_eq_one_of_fixesReduction`, `changeRatio`,
  `CartierFrame.woundReduction`, `CartierFrame.dist_lt_one_and_exists_tate_substitution`,
  `isTateSubring_of_basis`.

**Suggested.lean.** No `sorry` in a definition, no `set_option`, no `lemma`, no placeholder, five
imports of individual modules. Headlines: 4.3 and 5.4(a), (b) stated, with 4.2; 8.4, 10.3 and 10.4
named in the module docstring with the carriers they lack. No padding. The elaborated types
supplied with the package were compared with the README for all 13 declarations: every binder the
README asks is carried (`[Finite ι]`, completeness of each subfield as `IsComplete`, all radii,
infinite residue ring, `[IsAlgClosed _]`), and `exists_algebraic_frame` has `D : Type u_2`,
`M : Type u_1`. `frameNorm` at `n = 0`: the supremum over the empty type is `0`, the value `1`.
`IsPBasisOfDistortionLE` is equivalent to the source's `IsPBasis ∧ PMonomialBound` (a family of
nonzero members with a finite bound is p-independent; a p-basis has no zero member). I ran no Lean
in this pass.

**Dependency check** (output):

    depcheck: 140 roadmaps, 689 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

**Section check** (output):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (pull request 7675 at bab5dad)
    sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Adversarial pass** (statement; instances; values on each side; result; change).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 product clause | `S = ℤ ⊆ ℚ`, `d = 1`, `g = h = e₀₁(½)e₁₂(½)` | distance 1: `½ + ½ = 1`; distance 2: `g₀₁h₁₂ = ¼ ∉ ℤ` | range `j − i ≤ d` sharp | none |
| 1.2 | `ℤ[1/p] ⊆ ℚ_p`; `ℤ ⊆ ℚ_p`, `g = e₀₁(p⁻¹)` | `‖c − x‖ ≤ 1` solvable; `‖p⁻¹ − m‖ = p` | holds; hypothesis needed | none |
| 2.1 Check on `M(ℤ, ‖·‖_p)` | `‖·‖_p^s`; kernel `pℤ`; `‖·‖_ℓ^s`; kernel `ℓℤ`; trivial | at `p`: `p^(−s) ≤ p⁻¹` for `s ≥ 1`; `0`; `1`; `1`; `1 > p⁻¹` | list of points right | none |
| 2.2 Check | pure idempotent `x ⊗ y` in `𝔽_(p²) ⊗ 𝔽_(p²)` | `x² = λx`, `y² = λ⁻¹y`, so `x ⊗ y = 1 ⊗ 1` | holds | none |
| 3.1 Check | `ℚ_p(√p)`, `e₀₁(1/√p)`, `e₀₁(√p)`; `p = 2` | `‖2/√p‖ = p^(1/2)`; `max(1, p^(−1/2)) = 1`; for `p = 2`, `‖2/√2‖ = 2^(−1/2)` | "`p` odd" needed, as stated | none |
| 3.1(a), (b) | branches over a complete `C`; `Aut(N/M)` | a `C`-algebra map `D → M` pulls the norm of `M` back to an extension of that of `C`, so is isometric; fixed field of `Aut(N/M)` purely inseparable over `M` | holds | none |
| 4.1 route, steps 3 and 5 | `r = 1`; the obstruction at `(k∘α, X, a, f(s))` | `x̄_j = (f(z_j)‾ − ā_j^p)/b̄^p`, so the `f(z_j)‾` are p-independent; `α(z_j) = a_j^p + f(s)^p·X_j` with `‖a_j‖ = 1`, `‖f(s)‖ = r` | matches the source's `Obstruction` | none |
| 4.2 route | `C = D = M` in 3.2 and 3.3 | one branch, `d(x_f) = ‖f_*β(g)/f_*α(g)‖`; at `δ` the ratio `v` has `v·α′(g·y) = f_*β(g·y)` integral, as `α`, `β` agree on `H ∋ y_i`; test elements lie in `H`; constant terms give `‖f(g)/f′(g)‖ < Δ` | route closes | none |
| 5.1(a) | root `s` of `T^(p^n) + Σ G_i(1)T^(r_i) − c`; `n = 0` | `u = s^(p^n)`: `c − Σ G_i(u) = u`; `G_i(u) = G_i(0·u) = 0` | holds | none |
| 5.3 step 1 | point `φ` of `M ⊗_K M` | `φ(z_ik) = (f(g)/f′(g))_ik` for `f = φ(· ⊗ 1)`, `f′ = φ(1 ⊗ ·)` | holds | none |
| 6.1(a), (c) | `y_A`; `A·B` | `(c⁻¹)^(q)(c)^q`: `α_A(y_A) = (c⁻¹(c(T)))^q = T^q`; `c_A^(q_B)(y_A^(q_B)) = T^(q_Aq_B)`; `(0, X + tX^p)·(1, X) = (1, X + t^pX^p)` | holds | none |
| 6.1(d) | `i < e`; `A = (1, X)`, `K = 𝔽_p(t)`, `λ(t^i) = 0` | `T^(p^i) = c_0^(−p^i)(c(T)^(p^i) − Σ_(j≥1) c_j^(p^i)T^(p^(i+j)))`; `P(t) = 0`, `P(t^p) = t` | holds; semilinear, not multiplicative | none |
| 6.2 norm of `α_A` | integral `c` with unit linear coefficient | `‖f∘c‖ ≤ ‖f‖` and `f = (f∘c)∘c⁻¹` with `c⁻¹` integral | `‖α_A(f)‖ = ‖f‖^q` | none |
| 6.2(d) | `C_0` for an orthonormal p-basis; perfect `K` | `‖C_0(a)‖^p·‖x^0‖ ≤ ‖a‖`; `‖π(C(a))‖ = ‖a‖^(1/p)` | bound attained | none |
| 7.1 | `e₀₁(T²)`, `p` odd; `Λ` | `2TS + S²`; `J = 2·2·2·(p²)^0 = 8`, `8p²` for `ρ = 1` | holds | none |
| 7.2 | `n = 2`: `u` with polynomial translation difference of `T`-degree `≤ d` | `binom(m, a)·u_m = 0` for `d < a < m`, so `m − p^(v_p(m)) ≤ d`: beyond degree `2d` only pure powers of `p` occur | (a), (b) hold; `H` is the truncation | none |
| 7.3 Check | `e₀₁(T^p)`, `m = 1`, `m = p` | `T² | T^p`; `T^p − a − bT` not divisible by `T^(p+1)`; twist `1 ≤ 4p` | holds | none |
| 7.4 step 3 | degrees | `m·q = N(d + 1)q` against divisibility by `T^((m+1)q)` | vanishes | none |
| 7.5(a) | tail of `z^(p^m)` | a rational series supported on powers of `p` is a polynomial | holds | none |
| 8.1 | `y = Σ c^(p^i)X^(p^i)`; `y = cy′`; `I = 0` | `y = cX + y^p`; `cy′ = cX + c^(1−p)(cy′)^p`, not over `B`, so `z = y′` is not an instance | hypothesis on `y` needed | none |
| 8.2(a) route | `p = 2`, `τ(s) = C(s) + T`, `c_0 = T`, `c_1 = 1` | p-sum `T² + C(s) + T`, norm `1`; `‖C(c_e(0))^p·τ(b)^e‖ ≤ ‖c_e(0)‖^p` | bounds hold | none |
| 9.1(c) | uniqueness for a ring map `F`; `γ` | `F(f) − φ^(f) = T^n·(F(f_n) − φ^(f_n))`; `‖f_n − τ(b_n)‖ ≤ ‖f_n‖` | no contractivity of `F` needed | none |
| 9.1(d) | tube step; non-integral `x`; trivially normed `L` | `(s^(n+1))^p ≤ s^(n+2)`; `f(x) = f(C(d))·f(C(d⁻¹)x)`; every element of `B(L)` integral | holds without scales | C03 |
| 9.1(b) | `y_A ∈ S′` | `y_A = c_0⁻¹(T^q − Σ_(j≥1) c_j(y_A^p)^(p^(j−1)))` | holds | none |
| 9.3 steps 3–5 | `y + f(x − y)`; `γ(τ(x))` | within `s‖x − y‖` of `x`; `γ(τ^(C(x))) = C(x)` | route closes, no completeness needed | none |
| 10.1 step 3 | `σ = α_A∘χ` in ResolutionInPositiveCharacteristicPartIV §7.3 | `‖σ(x)‖ = ‖χ(x)‖^q ≤ ‖x‖^q`; `‖χ(x) − C(x)‖^q ≤ c‖x‖^q` | `dist(χ, C) ≤ c^(1/q) < 1` | none |
| 10.2 | `red(vh)` | `red(v)·red(v)⁻¹e(y_Ā′) = e(y_Ā′)` | holds | none |
| 10.4 | `(A, τ, τ(g)/f)`; constant motion | constant term `g·g⁻¹ = 1`; `deg c_B = 1 ≤ Λ` | holds | none |
| unit ProfiniteCohomologyPartII §1.7 | `S = ½ℤ`; `S = 2ℤ` | `¼ ∉ S`; `12 ≡ 8 mod 2ℤ` | holds | none |
| unit AdicSpacesPartII §R0.23 | projection step; `‖v_j‖ = 0`; trivially normed `𝔽_p` | `‖ρ(v_i)‖ ≤ max(‖v_i‖, |λ(v_i)|/|λ(v_j)|·‖v_j‖) ≤ ‖v_i‖`; `|1 ⊗ 1|_π = 4` | holds | none |
| unit TropicalAndBerkovichArithmetic §0.33 | `A = B = C = ℤ`; `K → K × K` | `|n|_π = 1` for `n ≠ 0`; `(b, c) ↦ (bc, bc)` isometric, not dense | holds | none |
| unit SchemeAndStackFoundations §0.32 | `ℚ(i) ⊗ ℚ(i)`; `K[x]/(x²)`; `S` with a nontrivial idempotent | `e² = (2 − 2 i ⊗ i)/4 = e`; `a + bx` has minimal polynomial `(X − a)²`; an idempotent is separable, so `S_s ≠ K` | holds | none |
| unit DefectOfValuedFields §4.2 | simple root; trivial valuation; `ℚ ⊆ ℚ_p` | an irreducible polynomial with a simple root is separable; `K̄ = K`; `p² < 1 + p² < (p + 1)²` | holds | none |
| unit DerivedDeRhamCohomology §0.27 | tower `S/J^(p^(k+1)) → S/J^(p^k)`; `K[ε]/(ε²)` | `j ∈ J^(p^k)` gives `j^p ∈ J^(p^(k+1))`; `c ↦ c + c′ε` | holds | none |
| `not_strictAnti_of_frame_gap` | hypothesis on `b` against the source | `IsPBasisOfDistortionLE p (C i) b a` ⟺ `IsPBasis ∧ PMonomialBound` | agree | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ProfiniteCohomologyPartII Layer 1 (its added section, §1.7) | unit in the package; Layer 1 on main ends at 1.6 | yes | product clause for `j − i ≤ d` |
| 2.1 | TropicalAndBerkovichArithmetic §§0.1, 0.12, 0.13, 0.14 and 0.15 | main | yes | §0.14: spectral maximum for a nonzero complete ring with `‖1‖ ≤ 1`; §0.13: seminormed rings with `‖1‖ = 1` |
| 2.1 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | main | yes | the heading is the statement |
| 2.2 | SchemeAndStackFoundations Layer 0 (its added section, §0.32) | unit; Layer 0 on main ends at 0.31 | yes | second statement |
| 2.3 | AdicSpacesPartII §R0.5 | main | in part | Banach modules over complete Tate rings; the README names the Tau Ceti definition for the other bases |
| 2.3 | AdicSpacesPartII Layer R0 (its added section, §R0.23) | unit; Layer R0 on main ends at R0.22 | yes | (d) |
| 2.3 | PadicFunctionalAnalysis §§2.2 and 2.4 | main | for nontrivially normed `K` | the pinned `TauCeti.exists_isTOrthogonalBasis_of_dense_span` has `[NormedField K] [CompleteSpace K]`, as the route says |
| 3.2 | TropicalAndBerkovichArithmetic §§0.7, 0.8, 0.9, 0.11, 0.15, 0.15a and 0.16 | main | yes | §0.15a for complete fields, where the realisations live |
| 3.2 | TropicalAndBerkovichArithmetic Layer 0 (its added section, §0.33) | unit; Layer 0 on main ends at 0.32 | yes | (a), (c) |
| 3.2 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | main | yes | |
| 3.2 | RestrictedPowerSeries §§0.1, 0.2 and 1.1 | main | yes | coefficient maps along bounded ring maps; Gauss norm |
| 3.3 | TropicalAndBerkovichArithmetic §0.25 | main | yes | separated complete ring with `‖1‖ ≤ 1`; convention `x(e) = 1` |
| 3.3 | TropicalAndBerkovichArithmetic Layer 0 (§0.33) | unit | yes | (b) |
| 4.1 | MetricUltraproductsOfNormedRings §§1.5, 2.4, 2.5, 3.1, 3.4 and 5.5 | head of its open pull request | yes | §5.5(a): complete along countably incomplete filters; the other headings read |
| 4.1 | RestrictedPowerSeries §§0.1 and 1.1 | main | yes | |
| 4.2, 4.3 | TropicalAndBerkovichArithmetic Layer 0 (§0.33) | unit | yes | (a) |
| 4.2, 4.3 | DerivedDeRhamCohomology Layer 0 (its added section, §0.27) | unit; Layer 0 on main ends at 0.26 | yes | (a), several variables |
| 5.1 | PadicFunctionalAnalysis §1.3 | main | yes | with the two pinned declarations, both found |
| 5.3 | AdicSpacesPartII §R0.5 | main | in part | as for 2.3 |
| 5.3 | AdicSpacesPartII Layer R0 (§R0.23) | unit | yes | (a), (b) |
| 5.4 | DefectOfValuedFields §4.1 | main | yes | fourth bullet and Krasner's lemma in any height |
| 5.4 | DefectOfValuedFields Layer 4 (its added section, §4.2) | unit; Layer 4 on main has 4.1 only | yes | |
| 5.4 | DerivedDeRhamCohomology Layer 0 (§0.27) | unit | yes | (c) |
| 5.4 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | main | yes | |
| 6.1 | AdditivePolynomialsAndWoundUnipotentGroups §§1.1 and 1.5 | main | yes | |
| 7.1, 7.3 | DerivedDeRhamCohomology §0.23 | main | yes | p-bases, possibly infinite |
| 9.2 | DerivedDeRhamCohomology Layer 0 (§0.27) | unit | yes | (a) |
| Dependencies of Layers 1, 3–10 | ResolutionInPositiveCharacteristicPartIV §§1.1–1.3, 2.1, 2.2, 3.1, 3.2, 3.4, 3.5, 5.1, 5.2, 5.4, 5.5, 5.6, 7.1, 7.3, 8.1 and 8.3 | accepted design on the board | yes | §§1.2, 2.1, 2.2, 3.1, 3.2, 3.5, 5.1, 5.2 (in part), 5.4, 5.5, 5.6, 7.1, 7.3 and 8.3 read this round against each use; incomplete lists in C02 |
| TropicalAndBerkovichArithmetic 0.33 | AdicSpacesPartII §R0.5 | main | in part | the unit writes the formula out and names the Tau Ceti definition |
| DefectOfValuedFields 4.2 | LocalFieldsRamificationPartII §4.1 | main | yes | DefectOfValuedFields §4.1 on main cites it as "stated for every valued field" |

Other points. ResolutionInPositiveCharacteristicPartIV and MetricUltraproductsOfNormedRings
precede this roadmap in the merge order; the other suppliers are on main. The six ids of the units
(1.7, R0.23, 0.33, 0.32, 4.2, 0.27) are free on main. Three of them are taken by other open work as
well (AdicSpacesPartII §R0.23, SchemeAndStackFoundations §0.32, DerivedDeRhamCohomology §0.27, the
last by ResolutionInPositiveCharacteristicPartV for another statement): the second to merge
renumbers its addition and its citations; settled in the last repair. The pinned Tau Ceti has no
lifting along a p-basis and no p-rank of finite extensions (`TauCeti/FieldTheory/Frobenius/` read),
so the unit for DerivedDeRhamCohomology duplicates nothing there.

Filed text: 16 sections compared; departures: none (the scale hypothesis of 9.3 is kept as filed,
C03; 9.1(c), 9.1(d), 6.1(d) and 6.2(d) are additions, each true and with a locator that was opened).

## Not verifiable

- The truth of the statements in source form beyond the instances computed and the agreement with
  the source's declarations (3.2, 4.1–4.3, 5.2–5.4, 7.3–7.5, 8.3, 8.4, 9.1(a), 9.2, Layer 10): they
  are deep statements of a machine-written library, and no Lean was run here.
- The proofs inside the source files were not read, only declarations, docstrings and the comments
  named above.
- ResolutionInPositiveCharacteristicPartIV exists on the board as a design only; its section ids
  may move when its package is written.
- The contents of MetricUltraproductsOfNormedRings §§1.5, 2.4, 2.5 and 3.1 and of
  ClassicalArithmeticCompletion §2.10 beyond their headings and first lines.

## Questions for the author

- 6.2(d) and 9.1(b) ask for an orthonormal p-basis; the source asks only for a finite p-basis with
  monomial bound `1`, whose members need not have norm `1` (Projection.lean line 65). Is the
  narrower form meant because every use has an orthonormal p-basis?

## Source issues

- none

Source independence: 13 passages compared by hand with 2 sources (the Summary's three bullets on 5.4, 8.4 and 10.4, the routes of 4.1 and 7.2, the definitions of 9.1, the statement of 9.3 and four docstrings of `Suggested.lean` beside OAI26lib; the unit for SchemeAndStackFoundations beside Stacks 10.48.2, 10.48.3 and 10.48.6), and the whole README and `Suggested.lean` compared mechanically with every cited file of OAI26lib; two sentences shared (S01); largest share OAI26lib, 68 of 69 lines carrying a locator; contents compared with OAI26lib's folders: independent (Layers 2, 5, 7, 8 and 9 each draw on several folders; the order of the layers is forced by the needs 3 → 2, 4 → 3, 5 → 4, 7 → 6, 8 → 5 and 7, 9 → 6, 10 → 7 and 9).

Research link: 4.3, 5.4, 8.4, 10.3 and 10.4 are the inputs, in the formal library of OpenAI (2026), to the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in characteristic `p`, which the README's Summary names as input for finiteness of Ш over global function fields; rests on the README's Summary and on the library files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI collection's library (openai/math, `lean/OAI`, unrefereed), the only source of the headlines. Field: mathematics (nonarchimedean analysis and algebra in characteristic `p`). The pull request's author matches no author of the source.

## For the human reviewers

- **Licence.** The structure `FrameAction` of `Suggested.lean` (fields `rank`, `act`, `one_act`, `mul_act`, `map_act`, `triangular`) and the names and binders of its four theorems agree with openai/math, `lean/OAI/AlgebraicGeometry/Resolution/Arcs/{FrameAction, FrameRatios, AlgebraicFrames}.lean`; the manifest records Apache-2.0.
- **Licence.** The route of 7.2 keeps the order of the seven steps of a comment of the source (OAI26lib, `Arcs/Decimation.lean`, lines 148–161 of the extraction); no run of more than four words is shared.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7a8022a35129e01479f4e3a60c1a2e41062e21e1", "job": "RT-ResolutionInPositiveCharacteristicPartVI~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
