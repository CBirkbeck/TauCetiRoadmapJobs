# Review of HausdorffSummability (pull request #4669 at 152ec9e)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or route was found false. All fourteen targets were recomputed from the literal definitions and their routes read as proofs; the product law, the Cesàro identification for real orders, Hausdorff's two theorems, the inclusion theorem without regularity of `μ`, and the three classical consequences hold as written. There is one small correction and one format note, neither blocking. Hardy's *Divergent Series*, the only source of every locator, could not be read from a legal place, so no locator, wording or arrangement comparison was made against it: that, the single-source dependence and the status of the scan are left to the human reviewers.

## C01 — The credit to lean-DLMF points at the wrong Check of 3.4

In the related-work paragraph of Scope (README line 555) the regularity of Cesàro summation of order `α ≥ 0` is said to be what "the third Check of 3.4 states in moment form". The Checks of 3.4 are, in order: the three non-regular sequences; `cesaroSeq k` as the moments of `k (1 − x)^{k−1}`; the Euler sequence. The Cesàro statement is the second, and the third is about Euler methods, so a reader following the pointer lands on the wrong statement. Write "the second Check of 3.4".

## N01 — The Lean file's docstring describes all fourteen targets, while three of them are intermediate

The module docstring of `TauCetiRoadmap/HausdorffSummability/Suggested.lean` says the file states "the targets of the README", and it does: 3.1 (bounded rows), 3.2 (column limits) and 4.2 (the rational sequences) are steps of the routes and not results the roadmap is tested against. None is trivial (none closes by `rfl` or by `simp` with every definition unfolded), so nothing needs to go; the docstring could say which statements are the headlines and which are route steps kept for the implementer.

## Questions for the author

- Hardy's Theorems 1 and 2 and Chapter XI are, as far as I recall, stated for complex matrices and complex `μ`; the README restricts to real ones and Scope says only that a real matrix acts on a complex sequence through its real and imaginary parts. The complex-matrix forms also follow in a line (a complex matrix is conservative exactly when its real and imaginary parts are, and `H(μ) = H(Re μ) + i H(Im μ)`). Would a sentence in Scope saying so, or complex statements, be closer to the source? I could not open Hardy to confirm his generality.
- The README names no later roadmap or theory that will use these statements. Is there an intended consumer (for instance Fejér and Cesàro summability of Fourier series, or Hausdorff operators)? Nothing in the folder or in the roadmaps I searched names one.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Kojima–Schur | shift; `(−1)ᵐ` in column 0; `m·I`; full lower triangle of 1s; `H = 0` | shift: norms 1, columns → 0, sums 1. `m·I`: norms `m` unbounded, sends 1 to `m`. Limit `a·l + Σ dₙ(sₙ − l)`; tail bound `2H·ε/(4H) = ε/2`. | holds; Lean matches README | none |
| 1.2 Silverman–Toeplitz | arithmetic mean; `e₀`-projection; `2·I` | mean: norms 1, columns `1/(m+1) → 0`, sums 1. Projection: column 0 → 1, not regular. `2I`: sums 2. | holds | none |
| 2.1 product law | `μ = (n²−3)/(n+2)`, `ν = 2⁻ⁿ`, `s = (−1)ⁿ n`, `m ≤ 8`; `μ = 1` | `δδs = s`, `H(μ)s = δ(μ·δs)`, `H(μ)H(ν)s = H(μν)s`: equal exactly at all 9 rows; `hausdorffMatrix 1 2 1 = 0` in Lean. | holds | none |
| 2.2 commutant | `μ = 1` with unit at `(1,0)`; Euler `2⁻ⁿ` | Unit matrix commutes with identity, diagonal 0, not Hausdorff: injectivity needed. Euler entries `C(m,n)/2ᵐ`. Route: `π m n (μₙ − μₘ) = 0`. | holds; lower-triangular hypothesis used | none |
| 2.3 Cesàro = Hausdorff | `k = −9/10, −1/2, 0, 1/3, 1, 2, 5/2, 5`, `m ≤ 8`; `k = −1`; `k = 2, m = 2` | All entries equal exactly (rationals, `cesaroSeq = 1/C(n+k,n)`). `k=2`: `1/2, 1/3, 1/6` both sides. `k=−1`: row 0 is `s₀` vs 0. | holds for `k > −1`; fails at `−1` as the Check says | none |
| 3.1 bounded rows | `μ = (−1)ⁿ`; `μ = 2ⁿ`; `μ = 1/(n+1)` | Row norms `1, 3, 9, 27, 81` for both of the first two; all entries `1/(m+1)`, norm 1 for the third. Route: `C(N, n+r) ≥ C(m, r)`. | holds | none |
| 3.2 column limits | `δ₀`; Lebesgue; `δ₀ + δ₁` | Column 0: constantly 1 (`= δ₀{0}`); `1/(m+1) → 0`; `(2,1,1,…) → 1`. Entry `(2,0)` of Lebesgue `= 1/3` in Lean. | holds | none |
| 3.3 conservative ⇔ signed moments | `(1,0,0,…)`; `2ⁿ` | First sends `s` to constant `s₀`: conservative. Second: row norms `3ᵐ`, not conservative, not a moment sequence on `[0,1]`. | holds; both directions routed through 1.1, 3.1, 3.2 | none |
| 3.4 regular ⇔ regular moments | `(1,0,…)`, `(2,2,…)`, `(2,1,1,…)`; `cesaroSeq k`; `(q+1)⁻ⁿ` | Mass at 0 is 1; total mass 2; both. `∫xⁿ k(1−x)^{k−1} = Γ(n+1)Γ(k+1)/Γ(n+k+1)`. Row sums `= μ 0`. | holds | none |
| 4.1 inclusion | `μ' = μ`; `μ = μ' = (1,0,…)`; non-regular `μ = 2ⁿ` | Quotient 1 = moments of `δ₁`. Zero case: left true, quotient `(1,0,…)` has mass 1 at 0: hypothesis needed. `H(μ)` bijective for `μₙ ≠ 0`. | holds without regularity of `μ` | none |
| 4.2 rational sequences | `a=1, b=3`; `a=b`; `a>b` | `ρ = a/b + (1−a/b)·a/(n+a)`; `(1, 2/3, 5/9)`; completely monotone for `n,k < 8`; `a>b`: `ν₂ = (a/b−1)λₐ ≥ 0`. | holds | none |
| 4.3 Mercer | `α = 3/7` (identity), `α = −1`, `α = 0`, `α = 1` | Left side `= H(μ)s`, `μₙ = (αn+1)/(n+1)`, exact for `m ≤ 8`; `1/μ` is 4.2 with `a = 1/α, b = 1`. `α=−1, s=−m`: left side 0. | holds; `α > 0` needed | none |
| 4.4 Knopp–Schnee | `k ≤ 5`, `n < 8`; `k = 0, 1` | `(n+1)⁻ᵏ / cesaroSeq k n = Π_{j=2}^{k} (n+j)/(j(n+1))` exactly; triple arithmetic mean `= H((n+1)⁻³)`; `cesaroMean 0 = id = holderMean 0`. | holds | none |
| 4.5 Cesàro orders | `j=0,k=1`; `j=1,k=2`; `j=k` | Quotients `1/(n+1)` and `2/(n+2)`, moments of densities `1` and `2x`; general quotient `B(n+j+1, k−j)/B(j+1, k−j)`. | holds | none |

- Downstream use: Hausdorff's theorem on regular methods (Summary; 3.4), 3 clauses: the Hausdorff matrix → `hausdorffMatrix`; regularity with the summability clause → `IsRegularMethod`; signed measure on `[0,1]`, no mass at 0, total mass 1 → `IsRegularMomentSeq` over the copied `Represents` and Mathlib's `Measure ℝ`.
- Downstream use: the inclusion theorem (Summary; 4.1), 4 clauses: `μₙ ≠ 0` → hypothesis in the Lean signature; the two means → `hausdorffMean`; "sums to the same value" → the quantified `Tendsto` implication; the quotient → pointwise `/` and `IsRegularMomentSeq`.
- Downstream use: Knopp–Schnee (Summary; 4.4), 3 clauses: Cesàro mean of natural order → `cesaroMean` at the cast; Hölder mean → `holderMean`; same limits → `Tendsto` iff.
- Source locators checked against the text: 0 of 14 (the only source could not be read; see below).
- Library declarations opened at the pinned Mathlib: 13 (`banach_steinhaus`, `ContinuousLinearMap.opNorm_le_bound`, `tsum_eq_sum`, `Nat.choose_mul`, `Int.alternating_sum_range_choose`, `Real.Gamma_add_one`, `Real.Gamma_pos_of_pos`, `Ring.choose_eq_smul`, `Complex.Gamma_mul_Gamma_eq_betaIntegral`, `MeasureTheory.tendsto_integral_of_dominated_convergence`, `integral_rpow`, `Filter.Tendsto.cesaro`, the instance `BinomialRing ℝ`); each exists with the form the supplier contracts give.
- Cross-roadmap citations resolved on main: 5 (HankelFormsAndRealMomentProblems 1.2, 3.2, 3.3, the two copied definitions identical in body; AnalyticNumberTheoryPartIII Layer 12; BorelSummabilityAndResurgence).
- Duplication: the pinned Mathlib and Tau Ceti have no summability matrices, Hausdorff means or Cesàro means of general order; no other roadmap, open or on main, states the Silverman–Toeplitz or Kojima–Schur theorem or Hausdorff means.
- Overlap check: read HankelFormsAndRealMomentProblems, AnalyticNumberTheoryPartIII, BorelSummabilityAndResurgence; nothing shared (the moment theorem and determinacy are HankelFormsAndRealMomentProblems', cited; Tauberian converses are AnalyticNumberTheoryPartIII's).
- Dependency check output: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`. The automatic checks all passed, including the targeted build.
- Elaboration: a probe copy elaborated; none of the 14 theorems closes by `rfl` or by `simp` with all 15 definitions unfolded; three matrix entries were proved by `norm_num`; all 29 elaborated types agree with the README statements, no binder lost.
- Source independence: 0 passages compared with 1 source, since the text of Hardy1949 could not be read; largest share Hardy1949, 14 of 14 source lines; contents not compared: by the README's own locators, 2.1–4.4 cite Hardy §§11.1–11.11 in increasing order, an order the dependency lines force (2.1 → 2.2, 2.3; 3.1, 3.2 → 3.3 → 3.4 → 4.1 → 4.3, 4.4), while Layer 1 (Chapter III) and 4.5 (Chapter V) are placed by need.
- Research link: the headline targets are Hausdorff's theorems on summation methods and moment sequences (Hausdorff, 1921) with the Silverman–Toeplitz theorem (Toeplitz, 1911), as presented by Hardy (1949); it uses the Hausdorff moment theorem of HankelFormsAndRealMomentProblems. This rests on the README's references; the README names no current research or consumer.

## Not verifiable

- Every source locator (Hardy, Theorems 1, 2, 43, 49, 51, 196–202, 204–209, §§5.4, 11.7, 11.8, 11.11, (11.11.1), and the pages given): the text could not be obtained from a legal place; the scan the README links is on a host with no recognised licence class, and a search by author, title and year found nothing.
- The statement that Hardy assumes both methods regular in Theorem 209, and the terms "moment constants" and "regular moment constants" attributed to him: same reason. The mathematics of 4.1 without regularity was verified independently.
- The historical attributions (Toeplitz 1911, Knopp 1907, Schnee 1909) as cited from Hardy's notes: same reason.
- The credits to outside formalisations in Scope (repositories, commits, files and declaration names): not opened; they are not pinned libraries.

## Source issues

- none

## For the human reviewers

- **Not tested.** Hardy, *Divergent Series* (1949) carries all 14 source lines of the README. Its text and table of contents could not be read legally, so locators, wording and arrangement were not compared with it.
- **Licence.** The README's References link a scan of Hardy's 1949 book on archive.org (`dli.ernet.285939`, README line 598); the host's status for this in-copyright-era book could not be classified.
- **Scope.** One textbook is the only source read by the author; Hausdorff (1921) and Toeplitz (1911) are cited through it. The README names no downstream roadmap or current research using these theorems (README lines 31–38, 518–538).
- **Licence.** 1.1 and 1.2 are proved in outside Lean repositories that the README credits (README lines 539–558); the names and binders here differ from the names it quotes, and the repositories themselves were not opened.
