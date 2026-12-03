# Review of MultivariateMomentProblemsAndPositivstellensatze (pull request #3501 at 44e634e)

**Verdict:** needs changes

**Summary.** One finding blocks: the restriction of §§5.5–5.6 to `d ≥ 2` rests on the sentence that HankelFormsAndRealMomentProblems contains the one-variable cases, which is false for the flat extension without positivity and leaves `d = 0` and that case owned by nobody. Every statement of `Suggested.lean` was recomputed on degenerate instances and no stated result was found false; the file elaborates with 22 `sorry` warnings only. There are five small corrections and four format notes, none blocking. The two cited books could not be read (paywalled), so their page numbers are unverified; that and one licence fact are left to the human reviewers.

## R01 (P2) — HankelFormsAndRealMomentProblems does not contain the one-variable case of the flat extension theorem of §5.6, so restricting §§5.5–5.6 to `d ≥ 2` leaves part of the cited theorem with no owner

The README justifies the hypothesis `2 ≤ Fintype.card ι` three times (overview, lines 52–56; *Conventions*, lines 109–112; *Scope and ownership*, lines 811–812) by "its Layer 2 and Layer 4 contain the one-variable cases of §§5.5 and 5.6". An implementer who believes this will not prove the one-variable statements, and the library then lacks them.

I read HankelFormsAndRealMomentProblems §§2.1, 4.1 and 4.2 on main. Each assumes a positive semidefinite section (`exists_atomic_of_not_posDef`, `exists_representsUpTo_iff`, `exists_atomic_of_representsUpTo`). The first conjunct of `existsUnique_flat_extension` (`Suggested.lean` line 389) has no positivity hypothesis. Instance: one variable, `L(1) = −1`, `L(x) = L(x²) = 0`, `n = 1`. The Hankel sections are `[−1]` and `[[−1, 0], [0, 0]]`, both of rank `1`, so `L` is flat and not positive; the unique extension with all ranks `1` is `−δ₀` (rank `1` in degree `2` forces `L'(x³) = L'(x⁴) = 0`). Nothing in the Hankel roadmap states this. For `d = 0` (`MvPolynomial` over an empty type is `ℝ`, every rank is `1` or `0`, every `L` is flat) all three theorems hold trivially and neither roadmap states them; the route of §5.7 (lines 719–721), which claims every dimension, also covers only `d ≥ 2` and `d = 1`. The route given for §§5.5–5.6 (the finite-dimensional quotient with commuting symmetric operators, Lemmas 17.40–17.45) nowhere uses `d ≥ 2`.

Smallest change: drop `hι` from `exists_atomic_of_hankelRank_eventually_eq`, `existsUnique_flat_extension` and `existsUnique_atomic_of_flat`, state §§5.5–5.6 for every `d`, and reword the three sentences to say that for `d = 1` the positive cases agree with HankelFormsAndRealMomentProblems §2.1 and §§4.1–4.2 in the language of sequences (a citation, as §5.7 already does). If the restriction is kept for the positive statements, the flat extension without positivity must still be stated for every `d`, the sentence corrected to "the positive one-variable cases", and `d = 0` added to the route of §5.7. The same sentence in the pull request description ("contain the one-variable cases of §§5.5–5.6") changes with it.

## C01 — Two Tau Ceti items are described as formalized that the pinned Tau Ceti does not have

In *Scope and ownership* (lines 821–824) the README says one-variable moment determinacy is formalized in `TauCeti/Probability/Moments/Determinacy.lean` and determinacy with exponential moments on `ℝ^d` in `TauCeti/Probability/Moments/LaplaceDeterminacy/Multivariate.lean`. At the pin (`2fd255d`), `Determinacy.lean` exists but declares no `IsMomentDeterminate` (no occurrence anywhere in the pinned library), and there is no `LaplaceDeterminacy/` directory, only `LaplaceDeterminacy.lean`. The docstring in `Suggested.lean` (line 277) already says "not at the pinned Tau Ceti revision"; the README bullet and §4.1 (line 503) should say the same, and so should the description's "verbatim local copy of Tau Ceti's `IsMomentDeterminate`". I could not confirm that the copy is verbatim.

## C02 — The tent function in the route of §2.4 is not cut off at zero

Line 329 defines `h(t) = 2ρ − ‖t − t₀‖` on the whole space and then uses `∫ gⱼ h² dμ ≤ −δρ² μ(U)`. That bound needs `h = 0` outside the ball `2U`, where the sign of `gⱼ` is unknown. Write `h(t) = max(2ρ − ‖t − t₀‖, 0)`.

## C03 — Tchakaloff's cubature theorem in §5.1 needs a finite measure

Line 591 says "for a compactly supported measure on `ℝ^d`". The measure `∞ · δ₀` has compact support and no integrable polynomial, so no cubature rule. Add "finite"; the same README uses "finite measure carried by a compact set" in §2.4.

## C04 — §3.4 does not say how `m` and `k` are related

The statement (lines 426–428) speaks of generators `g₁, …, g_m` of degree at most one and then of `L(g₁^{n₁} ⋯ g_k^{n_k})`, so `m` reads as a slip for `k`. The Lean statement is the stronger one: `k` generators of which the first `m` are of degree at most one and cut out a nonempty compact polyhedron, the others arbitrary. Say so in §3.4 and in the overview (lines 26–28), where "the linear `gⱼ`" suggests all generators are linear.

## C05 — Two items are attributed to the roadmap on nonnegative polynomials and sums of squares that it places outside its scope

Lines 46–49 and 802–805 say it owns "Hilbert's theorem on nonnegative forms" and "Reznick's uniform denominators". At its head it owns the negative half of Hilbert's 1888 theorem (its §3.4) and the consequence of Pólya's theorem for even positive definite forms (its §4.2), and it lists "Habicht's and Reznick's uniform denominators" and the ternary quartic theorem as outside its scope. Nothing here consumes either; name what it owns.

## N01 — The section comment `## Supplier contracts` in `Suggested.lean` (line 439) heads only `#check` lines

A section comment is expected to head declarations; the twenty `#check` lines can stand without it, or after the last layer under a plain comment.

## N02 — `IsPreprime` and the cone hypotheses of §3.1 have Mathlib carriers that the README does not name

`IsPreprime S` holds exactly when `S` is the carrier of a `Subalgebra ℝ≥0 A`, and `preprimeOf g` is then the carrier of `Algebra.adjoin ℝ≥0 (Set.range g)`; the three hypotheses `h1`, `hadd`, `hsmul` of `exists_mem_extremePoints_states_nonpos` describe a `ConvexCone ℝ A` containing `1`. A Check stating these agreements would tell an implementer which carrier the API should be built on.

## N03 — The README calls the prose-only corollaries "headlines"

Line 68 says "the other headlines of this README are targets of the same standing". The eight items the module docstring lists (separation by a state, compactness of `K(g)`, the unit ball, the Hausdorff problem on the cube, the Carleman criterion, Tchakaloff's cubature, Stochel's theorem, compact determinacy) are each one step from a stated theorem; "corollaries" would match what `Suggested.lean` does.

## N04 — Two *Dependencies* paragraphs list inputs that no *Needs:* line uses

Layer 3 (line 497) lists the separation of a point from a closed cone, which is used in §4.2 only; Layer 4 (line 581) lists §1.2 of the roadmap on sums of squares, while §4.2 needs its §§1.1 and 3.1.

## Questions for the author

- Schmüdgen's arXiv lectures give "[MP, Theorem 17.3]" as the reference both for the closed-set theorem with a measure at infinity and for Stochel's theorem (SchmudgenTenLectures lines 2207 and 2243). The README cites Theorems 17.3 and 17.6 for the compact case of §5.2 and Theorem 17.7 for Stochel. Could you confirm on the printed pages 418–419 which number carries which statement? The book is not readable here.
- Lasserre's Theorem 3.12 (b) is cited in §3.5 as "proved only in case (a)". Is the two-sided condition `0 ≤ L_ν(f² gⱼ)` there a hypothesis that the README's statement replaces by "`ν` carried by `K(g)`"? The book is not readable here; the statement itself was checked independently (below).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `exists_subalgebra_eq_boundedElements` | identities of the route; `−1 ∈ Q`; zero ring | `(λ+a)²(λ−a)+(λ−a)²(λ+a) = 2λ(λ²−a²)`; `(λ±a)²+(λ²−a²) = 2λ(λ±a)`; four-product identities sum to `λ₁λ₂ ± ab` | holds; agrees with SchmudgenTenLectures lines 949–962 | none |
| 1.2 `isArchimedeanCone_iff` | `ι = ∅`; `Q(1−x²)`; sums of squares | empty: all three sides true; `N = 1`; `N − x²` negative at `x² > N` | holds; lectures lines 963–970 | none |
| 1.3 states and separation (prose) | gauge `q`; `−1 ∈ Q` | `q(±1) = ±1`; `q(−a) ≥ 0` for `a ∉ Q`; `−q(−a) ≤ q(a)`; `−1 ∈ Q ⇒ Q = A` | route sound | none |
| 1.4 `localizingMatrix`, `nonneg_on_quadraticModuleOf_iff` | `k = 0`; `δ_{1/2}`, `δ₂` with `g = 1−x²`; Hilbert block | `g(1/2) = 3/4`; entry `(0,0) = −3`; least eigenvalue `0.002687`; `Matrix.PosSemidef` at pin uses finitely supported vectors | holds | none |
| 2.1 `IsAdapted`, `nonneg_iff_exists_measure_of_isAdapted` | `X = ∅`; polynomials on `ℝ`; bounded functions | `x²/(1+x²)² ≤ 1/(1+x²)`; constant `1` not dominated by bounded `g` | definition equals lectures lines 208–213 | none |
| 2.2 `haviland` | `K = ∅`; `ι = ∅`; `δ₂` on `[−1,1]` | `K = ∅`: both sides say `L = 0`; `δ₂(1−x²) = −3` | holds; lectures lines 321–326 | none |
| 2.3 `measure_compl_eq_zero_iff_integral_pow_le` | `m = 0`; `cⱼ = 0`; uniform on `[−1,1]`; Gaussian | `c = 0`: `n ≥ 1` forces `gⱼ = 0` a.e., `n = 0` gives `μ(univ) ≤ M`; `(2n−1)!!/10^{2n}` = `6.9e−22`, `6.6e−14` | holds | none |
| 2.4 two support theorems | `I = ⊤`; tent function | `I = ⊤`: `∫1 = 0`, `μ = 0`, zero set empty; bound needs `h = 0` off `2U` | statements hold | C02 |
| 3.1 `exists_mem_extremePoints_states_nonpos` | zero ring; `Q = A`; `0 ∈ Q` | `1 = 0 ∈ Q` vacuous; `Q = A` vacuous; `0 = 0 • 1 ∈ Q` | holds | none |
| 3.2 `mem_of_forall_charactersOn_pos` | no characters; `Q(−x²)`, `a = x` | no characters: conclusion `Q = A`, consistent with `−1 ∈ Q`; `x ≥ 0` on `{0}`, `x ∉ Q(−x²)` (no degree-1 term) | holds; strictness needed | none |
| 3.3 `putinar` | `g = (−1)`; `ι = ∅`; `3/2 + x` | `Q(−1)` all polynomials, `K = ∅`, both sides `L = 0`; `(x+1)²/2 + 1/2 + (1−x²)/2 = x + 3/2` | holds; lectures lines 1023–1025 | none |
| 3.4 `handelman` | `g = (−1)` in `ℝ[x]`; `m = 0`; extra nonlinear generators | `P(−1) = ℝ`, `x ∉ P`, `K = ∅`: `hne` needed; `m = 0` forces `ι = ∅`; `P(g) ⊇ P(g₁..g_m)` Archimedean | holds; lectures lines 1088–1096 give the book's Theorem 12.45 in this form | C04 |
| 3.5 `exists_bounded_density_iff` | `μ = 0`; `c < 0`; `ν = 2x dx`; `ν = δ_{1/2}` | `μ = 0 ⇒ ν = 0` both sides; `∫pₙ²/pₙ(1/2)² = 0.2703` at `n = 5` (`√π Γ(11)/(2Γ(11.5))`) | holds by Putinar plus compact determinacy | none |
| 4.1 `isMvMomentDeterminate_of_marginals` | `ι = ∅` with `∞·δ`; Carleman sums | empty: hypothesis vacuous, conclusion false, `Nonempty ι` needed; partial sum at `N = 10` is `5.4994` | holds; number 14.6 confirmed by lectures line 1561 | none |
| 4.2 `exists_pos_sq_not_isMomentFunctional` | `d = 0, 1`; Motzkin; Gaussian | `M(1,1) = 0`; `G(M) = 3+3−3+1 = 4`; `L₆(M) = ℓ(M) + 4δ < 0`; Schur complement `tG − BᵀH⁻¹B` | route sound for every `d ≥ 2` | none |
| 5.1 `exists_finset_integral_eq_sum` | `μ = 0`; `V = ⊥`; a.e.-measurable `f`; Gauss–Legendre | `s = ∅` in both; reduce to a measurable null set; `x⁴`: `7/36 = 0.19444 ≠ 0.2` | holds, also for `Integrable` (a.e. measurable) functions | C03 for the corollary |
| 5.2 `truncated_compact_iff` | `K = ∅`; `n = 0`; `d = 2` | `K = ∅`: `L = 0`, `s = ∅`; `n = 0`: one atom of weight `L(1)`; `C(2n+2,2) = 1, 6, 15, 28` | holds | none |
| 5.3 Stochel (prose) | route through 2.2 | `p ≥ 0` on `K`, `deg p ≤ 2n`: `L(p) = ∫p dμₙ ≥ 0` | holds; lectures lines 2234–2243 | none |
| 5.4 `hankelRank_le_card_and_eq_iff` | `s = ∅`; triangle; collinear, weights `1,−1,1`; `δ₀+δ₁` | ranks `1,3,3,3`; `1,2,3,3` (both sign patterns); `1,2,2` | holds for nonzero weights; lectures lines 2422–2453 (positive weights) | none |
| 5.5 `exists_atomic_of_hankelRank_eventually_eq` | `r = 0`; `d = 1` with `δ₀+δ₁` | `r = 0`: `L = 0`, `s = ∅`, zero set of `{1}` empty; `d = 1`: conclusion holds | holds without `d ≥ 2`; number 17.29 confirmed by lectures line 2341 | R01 |
| 5.6 `existsUnique_flat_extension`, `existsUnique_atomic_of_flat` | `d = 1`, `L = (−1,0,0)`, `n = 1`; `d = 0`; triangle `n = 2`; collinear | ranks `1,1`, extension `−δ₀` unique; flat `⇒` `L(p²) = L(q²)` with `q` one degree lower; collinear flat first at `n = 3` | holds without `d ≥ 2`; 17.34, 17.37 confirmed by lectures lines 2365, 2383 | R01 |
| 5.7 `exists_atomic_basicClosedSet_iff` | `n = 0` with `L(1) <, =, > 0`; `k = 0`; `deg gⱼ > 2` | all three signs agree on both sides; `m = 1`; uniqueness of the flat extension carries `L'` to degree `2(n+m)`, so `L'(gⱼpᵢ²) = wᵢgⱼ(xᵢ)` | holds in every `d`; equals lectures lines 2391–2399 (book's 17.38) | route lacks `d = 0` (R01) |
| Hausdorff on the cube (prose, 3.4) | uniform on `[0,1]²`; `δ_(2,0)` | `B(2,3)B(1,2) = 1/24`; minimum `(2!3!/6!)² = 1/3600`; `1 − 2 = −1` | holds | none |
| Check `xy ∉ Q(x, y)` | set `y = 0`, then `x = 0` | `y² ∣ σ₀, σ₁`, `x² ∣ σ₀, σ₂`; right side has no term of degree `2` | true | none |

- Source locators checked against the text: 0 of the two cited books (both unreadable here); 10 statements compared with SchmudgenTenLectures, which confirms the book's numbers 12.45, 14.6, 17.29, 17.34, 17.37, 17.38.
- Library declarations opened at the pin: 16 (`Matrix.PosSemidef` at `Mathlib/LinearAlgebra/Matrix/PosDef.lean:62`, `riesz_extension` at `Mathlib/Analysis/Convex/Cone/Extension.lean:145`, `MvPolynomial.restrictTotalDegree` at `Mathlib/RingTheory/MvPolynomial/Basic.lean:164`, `Matrix.PosDef.fromBlocks₁₁` at `Mathlib/LinearAlgebra/Matrix/PosDef.lean:649`, `TauCeti.Measure.ext_of_forall_integral_monomial_eq_of_support` at `TauCeti/Probability/Moments/CompactDeterminacy.lean:121`, and eleven further contract names).
- Cross-roadmap citations resolved: 13 (HankelFormsAndRealMomentProblems §§1.2, 2.1, 2.2, 3.1, 3.3, 4.1, 4.2; ConvexAnalysisAndDuality §§1.4, 6.1; the roadmap on Jacobi operators §§3.3, 3.5; the roadmap on sums of squares §§1.1, 3.1), all present where cited.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` against the pins: 22 `declaration uses 'sorry'` warnings, no error, no other warning. Elaborated types compared with the README: one structure (`IsQuadraticModule`) does not carry `[Algebra ℝ A]`, which its fields do not use; nothing else changed.
- One-tactic probe by reading: none of the 22 theorems restates a definition or follows from one library lemma; no padding found.
- No change outside the roadmap folder; no `set_option`, no sorried data, single `import Mathlib` plus one existing Tau Ceti module.
- Overlap check: read JacobiOperatorsAndIndeterminateMomentProblems, NonnegativePolynomialsAndSumsOfSquares, HankelFormsAndRealMomentProblems, ConvexAnalysisAndDuality; SpecialFunctionsOrthogonalPolynomialsGeneral searched for the objects only. Shared: the positive one-variable finite-rank and flat cases, owner HankelFormsAndRealMomentProblems (R01); one-variable determinacy, owner the roadmap on Jacobi operators; Farkas' lemma, owner ConvexAnalysisAndDuality. No other roadmap, open or on main, states Haviland's, Putinar's, Handelman's, Petersen's, the Richter–Tchakaloff or the flat extension theorem.

Source independence: 7 passages compared with 1 source (SchmudgenTenLectures, the same author's open lectures), none shared beyond forced formulas; largest share Schmüdgen 2017, about 56 of 63 locators; its text and contents could not be read, so contents were compared with the lectures' contents only: independent (Layers 1 and 3 both draw on its Lecture 4, Layer 5 on Lectures 1, 8 and 9).

Research link: Layer 3 is Putinar's Positivstellensatz (Putinar 1993) and Layer 5 the flat extension theorem of Curto and Fialkow (1996), on which Lasserre's semidefinite relaxations for polynomial optimization (Lasserre 2010) rest; README *Downstream consumers* and SchmudgenTenLectures, Lectures 7 and 9.

## Not verifiable

- Schmüdgen, *The Moment Problem* (2017): the publisher's page is paywalled and no legal copy was found, so every page number, the statements of 12.15, 12.18, 12.19, 12.32–12.35, 13.5, 17.3, 17.6, 17.7, 17.35, 17.36 and the two errata the README records were not checked on the page.
- Lasserre, *Moments, Positive Polynomials and Their Applications* (2010): the publisher's page refused access; Theorems 2.14, 3.1, 3.7, 3.8, 3.10, 3.11, 3.12 and Assumption 2.1 were not checked.
- That `IsMomentDeterminate` in `Suggested.lean` is a verbatim copy of a Tau Ceti declaration: the declaration is not in the pinned library.
- Ownership against open pull requests was checked through the roadmap search of the open heads, not by reading each of the 327 folders.

## Source issues

- **Misprint** in SchmudgenTenLectures at Definition 9.1, p. 67: the source says the definition's heading is followed by a stray fragment about a product lying in polynomials of degree `n − 1`; it should be the definition of the Hankel matrix alone; affects nothing.
- **Misprint** in SchmudgenTenLectures at Example 4.13, p. 32: the source says the cube's quadratic module is Archimedean by part (ii) of Lemma 4.6, which has a single part there; it should be Corollary 4.7 with Lemma 4.6; affects nothing.

## For the human reviewers

- **Not tested.** Schmüdgen 2017 carries about 56 of 63 locators and could not be read; wording and arrangement were compared only with the same author's arXiv lectures (arXiv:2008.12698).
- **Licence.** The README's *Prior formalization* names lean-CKMA (the author's project, Apache 2.0, commit f2c08ab) as listing these statements without proofs; `Suggested.lean` was not compared with that repository.
