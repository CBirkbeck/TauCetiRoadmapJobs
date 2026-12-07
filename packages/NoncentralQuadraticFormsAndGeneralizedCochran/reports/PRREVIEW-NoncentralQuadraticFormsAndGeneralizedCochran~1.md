# Review of NoncentralQuadraticFormsAndGeneralizedCochran (pull request #4367 at b806911)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, route and Check was recomputed (the three matrix facts, the moment-generating function, both directions of the criterion, the independence condition, the three forms of the generalized Cochran theorem, and every numerical example), and the Lean file elaborates with `sorry` as its only warning and no statement closing by one tactic. There is one small correction and two format notes, none blocking. Neither cited source could be read through a legal channel, so the Styan and Zhang locators and the wording comparison are unverified; that is left to the human reviewers.

## C01 — The Scope paragraph cites a Tau Ceti declaration that the pinned Tau Ceti does not have

In "Scope and ownership", under "Already in the library" (README lines 511–514), the text says that Tau Ceti "after the revision pinned here, also proves that the ranks of orthogonal idempotent matrices add up (`Matrix.OrthogonalIdempotents.rank_sum`)", and that the implication will be cited "once the pin moves past it". A reader who looks for the name at the pin finds nothing: a search of the pinned Tau Ceti for `rank_sum` returns no declaration, and the sentence describes a future state of the library rather than a fact at the pin. The pull-request description repeats it.

The smallest change: drop the sentence, or keep only its mathematical content ("the additivity of ranks of orthogonal idempotent matrices is one implication of 1.2") without a name the pin lacks. When the pin does contain the declaration, it belongs in the supplier contracts.

## N01 — The last Check of 2.2 cannot be recomputed as written

The Check "Over 4000 integer cases on `ℝ³` … `C = LLᵀ` for four fixed `L` of ranks `1` and `2`" (lines 283–285) does not say which `L`. I reran it with five matrices `L` of my own of ranks 1 and 2, the same entry sets for `A` and `μ`, and exact rational arithmetic: 30000 cases, 488 satisfying the conditions, no mismatch, and in each positive case `k = rank(CAC)`, `l = μᵀAμ`. Naming the four `L` would let a reader repeat the Check.

## N02 — Styan's report has a journal version

The reference search resolved the title of Styan's report to a journal article with DOI 10.2307/2334774. Citing that version beside the technical report, with its own theorem numbers if they differ, would give readers a second place to find the statements.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions (M1)–(M3) | `M = ACA − A`; general `M` | `CMC = K(KMK)K`; `N = KMK` kills `ker K`, `NKu ∈ ker K ∩ range K = 0`; `rank(KNK) = rank N` | hold | none |
| Conventions, `χ²(0; 0)` and non-PSD `C` | pinned definitions | `chiSquaredMeasure 0 = dirac 0`; negative degree gives measure `0`; non-PSD `C` gives `dirac μ` | as README says | none |
| 1.1 Styan's lemma | Khatri `X = AC`; `X = (2)`; `N ⊕ N ⊕ (1)` over `𝔽₂`; `n = 0` | `X² = X³ = diag(0,0,1)`, rank 2, trace 1, rank `X²` 1; `𝔽₂`: rank 3, trace 1, `3 = 1` | holds; controls separate | none |
| 1.2 generalized idempotent theorem | two non-symmetric `B`; `B₁ = B₂ = diag(½, 0)`; three `1×1` identities over `𝔽₂`; empty family | `B₁B₂ = B₂B₁ = 0`, ranks `2 = 1+1`; second: ranks `2 ≠ 1`, product `diag(¼,0)`; `𝔽₂`: `3 ≠ 1` | holds; route via `B₀ = 1 − B` valid | none |
| 1.3 orthogonal symmetric families | `N, −N`; `diag(1,0), diag(0,1)` | `Bⱼ² = Bⱼ³`, `D = Bⱼ² − Bⱼ`, `D² = 0`; `N² = 0 ≠ N` with sum 0 | holds; symmetry needed | none |
| 2.1 mgf with a mean | `n = 1`, `A = C = 1`; `C = diag(1,1,0)` example; `μ = 0` | `E exp(t(λw² + 2cw)) = (1−2tλ)^(−½) exp(2t²c²/(1−2tλ))`; exponent `a²t/(1−2t)`; cumulants `2, 6, 8, 48` | holds; `μ = 0` is the Tau Ceti formula | none |
| 2.2 criterion, "if" | `A = [[1,0,2],[0,0,0],[2,0,4]]`, `μ = (0,0,1)`; `C = 0`; empty `ι` | form `(w₁+2)²`; three quadratic values all 4; `rank(CAC) = 1` | holds | none |
| 2.2 criterion, "only if" | coefficient comparison; four negative controls | coefficient of `tʲ` times `j/2^(j−1)`: `m + jl` against `λᵢʲ + jcᵢ²λᵢ^(j−2)`; controls: cumulants `2, 8, 64` vs 48; `l = −1`; third cumulant 8 vs 32 | holds; each control fails one condition only | none |
| 2.2 random Check | 30000 exact cases, five `L` | 488 positive, 0 mismatches | agrees | N01 |
| 2.3 criterion through `AC` | Khatri with `μ = 0`; `C ≻ 0`; Zhang's example | `X³ = X²`, `rank X² = rank(CAC)`; Khatri: ranks 2, 1, trace 1, form `w₂²`; example: `1 ≠ 0` | holds; hypothesis used only in "only if" | none |
| 2.4 independence | four Checks | `ÃB̃ = 0`, `Ãc_B = 0`, `⟪c_A, c_B⟫ = μᵀACBμ`; controls: covariance 2; joint cumulant `4·2 = 8`; covariance 4 | holds | none |
| 3.1 `IsChiSquaredForm`, (L), (J) | `μᵀAμ < 0`; `A = diag(1,0)`, `μ = (0,5)`; empty family | negative value: `toNNReal = 0` forces `μᵀAμ = 0`, predicate false, as (L); second: `χ²(1; 0)` | determines the object | none |
| 3.2 centred theorem | (b)+(d) control; singular `C` | `rank(A₁+A₂) = 2`, `tr(A₁A₂) = ½`, covariance 1; `CA₂C = diag(0,1,0)` | holds; four cases reduce to orthogonal idempotents | none |
| 3.3 (a)+(d) with a mean | control with indefinite `A₁`; case (III) example | control: `Q = w₁²`, ranks `1 = 1+0`, `μᵀA₁μ = 0 ≠ 1 = μᵀA₁CA₁μ`; (III): `‖Hᵢw‖ ≤ ‖w‖`, `χ²(2; 2)` | holds; hypothesis needed | none |
| 3.4 (a)+(b) with a mean | indefinite `A₁, A₂`, `μ = (−1,−1,0)` | `Q₁ = (w₂−1)²`, `Q₂ = (w₁−1)²`, each `χ²(1; 1)`, ranks `2 = 1+1` | holds | none |
| Scope, "already in the library" | `rank_sum` at the pin | no declaration found | name absent at the pin | C01 |

- Source locators checked against the text: 0 of 17 (Styan 1969: 13, Zhang 2018: 4); neither text was readable.
- Library declarations opened at the pin: 24 (Mathlib 16, Tau Ceti 8), all present with the stated content; `Matrix.OrthogonalIdempotents.rank_sum` absent, as the README itself says.
- Cross-roadmap citations resolved: GaussianLinearModels 3.1, 3.2, 3.3 on main (declarations `tfae_isIdempotentElem_of_sum_eq_one`, `hasLaw_pi_norm_sq_starProjection_add_stdGaussian`, `hasLaw_inner_apply_chiSquared_iff`); QuadraticFormsAndMultivariateTests 2.1, 2.2 and its matrix lemma at its open head; MathematicalStatisticsAsymptotic 1.3 on main.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed. Elaboration: 10 `sorry` warnings, nothing else. `#check` types of the 11 declarations compared with the README statements: no binder lost, generality equal.
- One-tactic probe on a copy (`simp`, `rfl`, unfolding with `simp_all`, `aesop`): none of the 10 theorems closes.
- Downstream use: noncentral criterion (2.2), 6 clauses: Gaussian law → Mathlib `multivariateGaussian`; `C ⪰ 0`, symmetric `A` → Mathlib; quadratic form → `Matrix.toEuclideanLin`; law `χ²(m; l)` → Tau Ceti `noncentralChiSquaredMeasure`; rank → `Matrix.rank`; three quadratic conditions → stated in Lean.
- Downstream use: generalized Cochran theorem (3.2–3.4), 5 clauses: (a), (b) → `IsChiSquaredForm` (3.1); (c) → Mathlib `IndepFun`, `Pairwise`; (d) → `Matrix.rank`; mutual independence → Mathlib `iIndepFun`; case hypothesis of 3.3 → `PosDef`, `PosSemidef`.

Overlap check: read QuadraticFormsAndMultivariateTests, WilksLambdaAndMANOVA, GaussianLinearModels (scope sections), and searched RandomEffectsAndVarianceComponents, TwoWayAnovaAndBalancedDesigns, NestedAndSplitPlotDesigns, RandomProjectionsAndSketching, StandardDistributions by object; nothing shared (QuadraticFormsAndMultivariateTests owns the centred criterion and Craig's theorem and lists noncentral forms as not treated; the matrix lemma is restated here with its proof and attributed).

Source independence: 0 passages compared with 2 sources (neither text could be read); largest share Styan 1969, 13 of 17 locators; contents compared with Styan 1969 only through the README's own section locators (Layer 1 draws on §1 and §4, Layer 2 on §§1–3, Layer 3 on §4, an order the dependencies 2.3 → 1.1 and Layer 3 → 1.2, 2.2 force): not one to one; the table of contents itself was not read.

Research link: The headline targets are the noncentral chi-squared criterion and generalized Cochran theorem for singular normal vectors of Styan (1969, after Khatri 1963), with the criterion in the form of Zhang (2018); they extend GaussianLinearModels and are the distribution theory behind analysis-of-variance decompositions. Rests on the README.

## Not verifiable

- Styan 1969 (all 13 locators: Lemma 1, Theorems 3–6, Corollaries 1–2, display (1), conditions (12)–(14), implications (17)–(20), pages): the repository page refused the request and the journal version is behind a paywall.
- Zhang 2018 (Theorems 2 and 3, the example and formula of §3, pages 317–320): the publisher's host is not one the sources service can classify, so the text was not retrieved.
- The README's remark that Zhang's proof of necessity compares singular points using an identity valid only near `t = 0`: not checked, for the same reason.
- The three outside formalisations named under "Related formal work" (repositories, commits, declaration names, and what each proves) were not opened.
- The description's account of the author's own computer checks, apart from the 2.2 random Check rerun above.

## Source issues

- none

## For the human reviewers

- **Not tested.** Styan 1969 carries 13 of the README's 17 source locators; neither it nor Zhang 2018 could be read, so wording and arrangement were not compared with either text.
- **Licence.** The README names three outside Lean formalisations (PaperLib, lean-hansen-econometrics, atlas-lean) as related work, not used; `Suggested.lean` was not compared with them.
- **Scope.** The main source is a 1969 university technical report; the reference search resolved its title to a journal article (DOI 10.2307/2334774). The second source is a refereed 2018 journal article.
