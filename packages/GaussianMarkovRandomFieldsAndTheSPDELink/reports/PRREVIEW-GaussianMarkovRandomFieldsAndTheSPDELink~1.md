# Review of GaussianMarkovRandomFieldsAndTheSPDELink (pull request #3387 at ce463f1)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, formula and numerical Check of the README was recomputed and agrees with `Suggested.lean`, which elaborates with `sorry` as its only warning; the suppliers exist where cited and the supply runs one way. There are two small corrections and two format notes, none blocking. Left for a human: none of the seven cited sources could be read legally from here, so no source locator was checked against its text and the wording and arrangement comparisons were not made.

## C01 — The condition `b 0 = 0` inside the negated existential of `not_exists_sar_nearestNeighbourCar` makes the strictness theorem weaker than what the route proves

An implementer who proves the statement as written gets non-existence only among coefficient families with `b_0 = 0`, while 5.3 of the README says that *no* simultaneous autoregression has a spectral density proportional to `σ_e²/P*` (`Suggested.lean`, line 621; README line 554).

The directional-degree route does not use `b_0 = 0`. If `σ_e²/P* = τ²/|P_b|²` at every `u`, then at a point where `P* > 0` (its mean over the cube is `1`) the left side is positive, so `τ² > 0` and `P_b ≠ 0` as a Laurent polynomial; the identity `σ_e² P_b(z) P_b(z⁻¹) = τ² P*(z)` follows as in the README, and the width of the support of `P_b` in each of the four directions is `1` whether or not the support contains `0`, since width is translation invariant. The case `P_b ≡ 0` (`b = δ_0`) gives right side `0` and left side nonzero. So the statement holds for every finitely supported `b`.

The smallest change would be to drop the conjunct `b 0 = 0` from the existential, and in the route to replace "(which contains `0`)" by a translation of the support; or, if the restriction is meant, to say "with `b_0 = 0`" in the README sentence.

## C02 — The last bullet of 2.1 uses MarkovRandomFieldsAndAutoModels 1.2 and 1.3, which neither the *Needs:* line of Layer 2 nor the pull request's description lists

A reader of the dependency lines concludes that Layer 2 is independent of MarkovRandomFieldsAndAutoModels, and the description says that roadmap is consumed in §4.1 only. But 2.1 (README lines 287–292) states that its Markov property (1.2) gives `IsLocalMarkovLaw` through its 1.3; the supplier contracts mention this remark (line 939) but the *Needs:* line at 334–338 does not.

Either add "MarkovRandomFieldsAndAutoModels 1.2–1.3 (for the last bullet of 2.1 only)" to the *Needs:* line and to the description's supplier entry, which would then read "§1.1 (full conditionals …), consumed in §4.1; §§1.2–1.3, used in a remark of §2.1"; or mark the bullet in 2.1 as a remark that is not a target.

## N01 — Two negative controls of 1.1 point at the wrong Check

"With `Q` and `b` as in the second Check" (README line 171) refers to the third Check (`Q = [[2, 0.5], [0.5, 1]]`, `b = (1, −1)`); the second is `S = diag(1, 4)`. Say "the third Check", or name the matrix.

## N02 — The section "Upstream vocabulary consumed by the README" of `Suggested.lean` contains no declaration, only about fifty `#check` lines

`#check` pins are allowed, but this block (lines 177–228) reads as a catalogue of names; it would be lighter to keep the pins of the library declarations the stated theorems actually mention and to move the header into a comment.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 canonical density | `Q=[[2,.5],[.5,1]]`, `b=(1,−1)`; `ι` empty; `Q=0` | `Q⁻¹b=(6/7,−10/7)`; `bᵀQ⁻¹b=16/7`, `e^{8/7}=3.135715`; empty: density `1`; `Q=0`: `√det=0` | agrees | none |
| 1.2 conditioning on a block | 3×3 `Q`, `b=(1,−1,.5)`, `y=(.3,−.7)`; `ι'` empty | `b_ι−Q_{ιι'}y=1.05`, mean `1.05/4=0.2625`, variance `1/4` | agrees | none |
| 1.2 noisy observations | `Q=[[2,.5],[.5,1]]`, `R=diag(1,2)`, `b=(1,0)`, `y=(.5,−1)` | `Q+R=[[3,.5],[.5,3]]`; `b+Ry=(1.5,−2)`; mean `(5.5,−6.75)/8.75=(22/35,−27/35)` | agrees | none |
| 1.3 conditional mean, variance | 4×4 `Q`, `x=(·,1,−1,.5)` | `−(1/3)(−1−0.5+0)=0.5`; variance `1/3` | agrees | none |
| 1.3 precision zero ⇔ conditional independence | path, diag `(2,2.5,2.5,2)`; AR(1) chain `ρ=1/2` | `Cov(x₀,x₃)=1/12`, `Cov(x₀,x₃∣x₁)=0`; chain precision `(4/3)[[1,−½,0],…]`, `Q₀₂=0` | agrees | none |
| 1.3 partial correlation | same 4×4 `Q`, `(0,1)` | `−(−1)/√(3·4)=0.288675` | agrees | none |
| 2.1 definitions and implications | three copies of a fair bit, empty graph; `A=∅`; isolated vertex | pairwise holds (given third, others constant); local fails; walk from `i` enters a neighbour first; elaborated types keep `[StandardBorelSpace α]` | agrees | none |
| 2.1 agreement with finite theory | compared with GraphicalModelsAndConditionalIndependence 1.2 statement | supplier proves `CondIndep` of point masses ⇔ `CondIndepFun` of `Finset.restrict`, overlapping sets allowed; local copies identical to owner's six definitions | agrees | none |
| 2.2 Gaussian TFAE, GMRF graph | `Q=I` every graph; chain precision, path vs triangle | `Q=I`: zeros on all non-edges, GMRF only for empty graph; `G ≤ G'` from `Q_ij≠0 ⇒` adjacent in `G'` | agrees | none |
| 3.1 sampling, future | `Q=[[4,2],[2,5]]` | `L=[[2,0],[1,2]]`; `LᵀQ⁻¹L=I`; `L₀₀⁻²=1/4=1/Q₀₀`; `L₁₁⁻²=1/4=(Q⁻¹)₁₁`; upper factor gives `5/16` | agrees | none |
| 3.2 zeros of the factor | 4-cycle `3I−A`; unit-diagonal `L` control | `L₂₀=0`, `L₃₁=−0.204124`; Schur complement of leading block `=L'L'ᵀ`, entry `L_ii L_ji`; control `Q₂₁=0.7·0.5=0.35` | agrees | none |
| 3.3 bandwidth | pentadiagonal 6×6, `p=2` | max `|L_ji|` for `j>i+2`: `0` | agrees | none |
| 4.1 improper density, full conditional | zero matrix; `diag(2,0)`; `diag(2,0,3)`; triangle weights `(1,1,−0.3)`; non-symmetric `[[0,1],[0,0]]` | `pseudoDet`: `1`, `2`, `6`; triangle eigenvalues `0, 0.4, 3`, weights `1/0.7`, `−0.3/0.7`; quadratic form `0` vs `1` | agrees | none |
| 4.2 first-order random walk | `n=0`, `n=1`, 5 sites | `n=0`: rank `0`, `pseudoDet 1=κ⁰·1`; 5 sites: `0, .381966, 1.381966, 2.618034, 3.618034`; `∏=5`; `(∏2sin(πk/2m))²=m` | agrees | none |
| 5.1 conditional autoregression | `d=1`, `c=.3`, `σ_e²=1.7`; `d=2`, `c=.2`; `d=0`; `σ_e²<0` | `r(0)=1.7/0.8=2.125`; `d=2`: `r(0)=1.270249`, `r(e₁)=0.337812`, residual `1.000000`; `d=0`: variance `σ_e²` | agrees | none |
| 5.2 symbol identity, `sarToCar` | `b` on four lags of `ℤ²`, `u=(.3,−1.1)`; four-neighbour `a,b`; `b₀≠0` | `c_{(1,0)}=0.205/1.075=0.190698`; both sides `0.621024`; without autocorrelation `0.650061`; lag-0 coefficient `1−2b₀+∑b²` | agrees | none |
| 5.3 dimension one | `c=.3`: Fejér–Riesz factor | `q₀²=0.9`, `b₁=1/3`, `τ²=1.7/0.9=1.888889`; AR(1) covariances `2.125, 0.708333` | agrees | none |
| 5.3 strictness for `d ≥ 2` | junk division where `P*=0`; `τ²≤0`; `b=δ₀`; `b₀≠0` | each excluded by positivity of `P*` somewhere; unit-square sets with width 1 in four directions: none | true; also true without `b₀=0` | C01 |
| 6.1 spectral equation, Matérn | `d=0,1,2,3`; `θ=κ` control; `ν≤0` | variances `0.692595`, `0.3846154`, `0.7288630`, `0.0198944`, `0.2652582`, `0.1546695`, `0.0192323`; `φ=0.8681` vs `0.6319`; density ratio to supplier's: `σ²` | agrees | none |
| 6.2 stationary solutions; null solution | no finite `F` (needs mean-square continuity); `‖e‖=0.5` | left side vacuous without Bochner measure, hypothesis present; `Δu=κ²‖e‖²u`, residual `0.75·1.69·0.8336=1.0566` | agrees | none |
| 7.1 precisions, Galerkin laws | 3×3 `C`, `G`, `κ=1`; `M=K`, `M=C`; `α=0` | min eigenvalues `2.633975, 2.661848, 2.665402`; `K⁻¹KK⁻¹=Q₁⁻¹`, `K⁻¹CK⁻¹=Q₂⁻¹` | agrees | none |
| 7.2 lumped approximation | `α=0,1`; singular diagonal `C`; unreachable pair | `Q₀=C` diagonal, `edist>0 ⇔ i≠j`; `C⁻¹=0` gives `Q_{α+2}=0`; `edist=⊤` all powers vanish | agrees | none |
| 7.3 convergence | `α=0`; strong convergence of `P_n` | both sides `⟪f,g⟫`; products of uniformly bounded strongly convergent operators converge strongly | agrees | none |
| 7.4 Neumann interval | `(α,κ,L,u,v)=(1,2,1,.3,.7)`, `(1,2,1,.1,.95)`, `(2,3,1,.3,.7)`, `(1.5,1.7,2,.3,1.1)`, `(2,3,1,.5,.5)` | series and folded sum: `0.19373889`, `0.14133041`, `0.01034745`, `0.07893077`, `0.01329294` on both sides | agrees | none |
| 7.5 lattice variance | `ν=1,2`; `a=4.1, 4.01` | ratios `1.04563, 1.00756`; `1.01356, 1.00127`; limit `(2π)⁻²·π/ν=1/(4πν)`; `c=σ_e²=1/a` | agrees | none |

- Source locators checked against the text: 0 of about 63 (no source readable; see Not verifiable).
- Numerical Checks of the README recomputed independently: about 40 (by hand and by a short numerical script), all agreeing to the digits printed.
- Library declarations opened at the pin: 12 (Tau Ceti `LinearAlgebra/Matrix/Cholesky/Basic.lean` 95, 109; `Probability/Independence/Conditional.lean` 261, 593; `Probability/Distributions/Gaussian/Conditional/Basic.lean` 504, 532; `…/Multivariate.lean` 100, 154; `…/Affine.lean` 73; `…/Density.lean` 82, 265; Mathlib `Probability/Distributions/Gaussian/Multivariate.lean` 166–171). No Tau Ceti or Mathlib declaration states a target of this roadmap.
- Cross-roadmap citations resolved: 24 sections (GraphicalModelsAndConditionalIndependence 1.1, 1.2, 2.1, 2.2, 2.4; SecondOrderRandomFields 1.1, 1.3, 1.4, 1.5, 2.1, 4.1; PositiveDefiniteSequencesAndToeplitzForms 4.1; WienerChaosAndMalliavinCalculus 1.1; MathematicalStatisticsHighDimensional 7.3, 7.4; KalmanFiltering 1.5, 3.1; PDE 1.1, 4.5, 4.6 on main; MarkovRandomFieldsAndAutoModels 1.1, 1.2, 1.3, 4.1, 4.3 at its open head). The ten local copies in `Suggested.lean` are identical to their owners' definitions.
- Elaboration: `lake env lean` on `Suggested.lean`, `sorry` the only warning (36). One-tactic probe on a separate copy of the file (`rfl`, `simp`, `infer_instance`): none of the 36 closes. `#check @name` for every declaration of the layers: no binder lost; types match the README.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing in the pull request changes a file outside the folder.
- Headline theorems: all seven groups of the Summary are stated in `Suggested.lean`; the inclusion of simultaneous in conditional autoregressions is carried by `exists_sar`, `sarSymbol_normSq_eq` and `exists_car`. None is declared not statable.
- Pull request text: pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d), the count of 36 and the supplier sections agree with the head, apart from C02.

Overlap check: read MarkovRandomFieldsAndAutoModels (open), SecondOrderRandomFields (main), SpatialLinearPredictionAndLikelihood (open), GraphicalModelsAndConditionalIndependence, KalmanFiltering and MathematicalStatisticsHighDimensional 7.3 (main); Gaussian full conditionals for positive definite precision: MarkovRandomFieldsAndAutoModels 4.1 (here the singular extension, cited); single-coordinate regression: MathematicalStatisticsHighDimensional 7.3 (here with mean `μ` on `ι → ℝ`, cited); observation update: KalmanFiltering 3.1 (here canonical form, cited); global ⇒ local ⇒ pairwise on finite state spaces: GraphicalModelsAndConditionalIndependence 2.4 (here standard Borel); Matérn family and spectral measures: SecondOrderRandomFields; nothing has two owners.

Source independence: 0 passages compared with 0 sources, because no cited text could be read legally; largest share RH (Rue–Held 2005), about 20 of 63 locators; contents not compared with RH (table of contents not read). Layers 5–7 draw on other sources (GG, Cressie, LRL), and the order of Layers 1–3 is forced by their *Needs:* lines (2 needs 1; 3 needs 1–2).

Research link: Layers 6–7 state the spectral and finite-element results of Lindgren, Rue and Lindström (2011), the SPDE approach to Matérn fields; Layers 1–4 the Gaussian Markov random field theory of Rue and Held (2005). Rests on the README's Summary and References; no source text was read.

## Not verifiable

- RH (Rue–Held 2005), all locators (Theorems 2.2–2.5, 2.7–2.9, Lemmas 2.1–2.2, Corollary 2.2, Definitions 2.1, 2.2, 3.2, 3.3, (3.18)–(3.23), Example 2.5): the publisher's page is the only copy found and is not an open source.
- HB (Rue–Held, Handbook chapter 12), Theorems 12.1–12.6, Corollary 12.1, Definition 12.1: the DOI's host did not resolve; no open copy.
- LRL (Lindgren–Rue–Lindström 2011), equations (2)–(4), (9), (10), (12), (35), Result 2, Theorems 1–3, Appendices C.3–C.5, D.1, pp. 426–453: the journal page refused access; no open copy found.
- GG (Gaetan–Guyon 2010), Definition 1.9, Propositions 1.7–1.8, Examples 1.8–1.9, §1.7.3: paywalled.
- Cressie (1993), (6.3.5)–(6.3.6), (6.3.12), (6.3.15)–(6.3.17): the publisher's page refused access.
- Chilès–Delfiner (2012), pp. 91, 213: the publisher's page refused access.
- Spodarev (LNM 2068, chapter 9), Theorems 9.4, 9.5: paywalled.
- The README's statements that GG, Example 1.9(2), p. 33, and Cressie, p. 409, print wrong coefficients: the README's own values (`c_{2e₁} = −a²κ²`, `c_{e₁+e₂} = −2abκ²`) were recomputed and are right; what the two books print could not be read.
- Of the seeded sample, 2.1 cites no external source; the other fourteen targets rest on the texts above.

## Source issues

- none

## For the human reviewers

- **Not tested.** RH (Rue–Held 2005) has the largest share of locators (about 20 of 63); neither its text nor its table of contents could be read, and no other cited source could either. No locator, wording or arrangement was checked against a source.
- **Licence.** `README.md`, section "Prior formalization", says several statements are proved in the author's own repository lean-MSSS (Apache-2.0, commit 6826ba2, `MSSS/Lattice/GaussianMarkov.lean`, `MSSS/Lattice/SPDE.lean`), with the same declaration names; the repository was not opened.
- **Source errata claimed by the roadmap.** README lines 614–616 say Gaetan–Guyon, Example 1.9(2), p. 33, and Cressie, p. 409, print wrong coefficients; someone holding the books could confirm before these enter the errata register.
