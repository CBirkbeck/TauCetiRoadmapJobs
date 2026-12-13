# Review of ZonalPolynomialsOfMatrixArgument (pull request #5621 at f3b1f07)

**Verdict:** needs changes

**Summary.** Changes are needed, both small: one sentence of the proof route of 3.4 gives the wrong weight for the off-diagonal directions of the Laplace–Beltrami operator (the definition itself is right), and the irreducibility of the spaces `P_κ`, a headline that can be stated with the definitions already in `Suggested.lean`, is left in prose. Every stated identity that I could recompute holds: the branching coefficients, the Jack eigenvalue, `C_κ(I)`, the trace sum, the binomial coefficients and the numerical Checks were recomputed exactly. There are two small corrections and one format note. Only Koev–Edelman could be read; the locators into Faraut–Korányi, Muirhead, Gross–Richards, Forrester and Takemura are unverified and are flagged to the human reviewers.

## R01 (P2) — The route of 3.4 says each off-diagonal direction enters "with weight 1/4", but the weight is 1/2, and with 1/4 the family would not sum to the basis sum

The sentence is the only place where the README argues that the sum over `i`, `j`, `u` in `lbOp` equals the sum over an orthonormal basis, so a reader who checks the definition against it concludes that the second-order part of `lbOp` is off by a factor of two on the off-diagonal directions.

In the congruence paragraph of the proof route of 3.4 (line 396): "twice with weight `1/4` each for `i ≠ j`, which is the same sum". For `i ≠ j`, `hermSym ((1/2) eᵢⱼ) = (eᵢⱼ + eⱼᵢ)/2 = E/√2` with `E = (eᵢⱼ + eⱼᵢ)/√2` the unit vector for `Re tr(A B)` (`tr E² = 1`). So `D²f(E/√2, E/√2) = (1/2) D²f(E, E)`, and the two index pairs `(i, j)`, `(j, i)` give `1/2 + 1/2 = 1`; the same holds for `u = i` over `ℂ`. With weight `1/4` the total would be `1/2`. The README's own Check agrees with `1/2`: each ordered pair `i ≠ j` and each of the `2θ` values of `u` contributes `(E/√2)² = (eᵢᵢ + eⱼⱼ)/4`, and these sum to `θ(m − 1) I`, which with the diagonal `I` is the stated `(1 + θ(m − 1)) I`; weight `1/4` on `D²f(E, E)` would correspond to `(1 + θ(m − 1)/2) I`. The Lean definition and all three eigenvalue Checks are consistent with weight `1/2` (for `det` at `m = 2`: `−2θ + 2(1 + θ) = 2 = lbEigenvalue θ (1,1)`).

Replace "with weight `1/4` each" by "with weight `1/2` each (the direction is `Eₐ/√2`)".

## R02 (P2) — The irreducibility of `P_κ` is a headline that is statable with the file's own definitions, and it is neither stated in `Suggested.lean` nor named in its docstring

The acceptance test then passes for a development that proves the decomposition `⊕ P_κ` and never proves that the summands are irreducible, which is the content of the theorem cited for it (Faraut–Korányi, Theorem XI.2.4) and what the summary means by "its irreducible summand".

The item is the fourth bullet of 3.1 (line 294), marked "(prose target)". Its carrier `sphericalSpace` and the congruence action are already in the file. This statement elaborates at the pins with `sorry` as the only warning, appended inside the `Haar` section:

```lean
theorem sphericalSpace_irreducible {κ : Fin m → ℕ} (hκ : Antitone κ)
    (W : Submodule ℝ (Herm 𝕜 m → ℝ)) (hW : W ≤ sphericalSpace 𝕜 κ)
    (hinv : ∀ (g : Matrix.GeneralLinearGroup (Fin m) 𝕜), ∀ p ∈ W,
      (fun X : Herm 𝕜 m =>
        p (Matrix.selfAdjointConjugate ℝ (g : Matrix (Fin m) (Fin m) 𝕜) X)) ∈ W) :
    W = ⊥ ∨ W = sphericalSpace 𝕜 κ := by
  sorry
```

(The real span is irreducible because its complexification is.) State it, in this form or another. For the other three prose headlines, the module docstring should say which is not statable and what it lacks: the identification with the Jack basis of MacdonaldPolynomials §3.1 lacks a Lean carrier for `P_κ^(α)`, as the docstring already says of Jack polynomials in general; the vertical-strip Pieri formula and the dual Cauchy expansion can be written through `IsJackPoly` in the manner of `jack_branch`, so either state them or say in the docstring why they are left as inputs of the route of 6.1.

## C01 — Twenty-six Checks point to scripts under `notes/` that are not in the folder

Checks in 1.2, 2.3, 3.3, 3.4, 4.1, 4.2, 4.3, 5.1–5.5, 6.1 and 6.2 end with a file name such as `notes/check_radial.py` or `notes/check_branch_binom.py`. The folder holds `README.md`, `Suggested.lean` and `metadata.toml` only, so a reader cannot find what the pointer names. Say where the scripts are kept (if they are in one of the repositories of *Prior formalization*, name it once), or drop the file names and keep the computed values, which stand on their own.

## C02 — The route of 3.1 derives the mean value from the uniqueness of the invariant line, and the paragraph before it derives that uniqueness from the mean value

The route (line 308) says the average of `p ∈ P_κ` is "a `K`-invariant element of `P_κ`, hence a multiple of `Φ_κ`" by Schur's lemma; Schur's lemma says nothing about `K`-invariants, and the README obtains "the `K`-invariants of `P_κ` are the line of `Φ_κ`" as "the case `p` invariant of the mean value statement" (line 298). As written each rests on the other. The statement is true and has a direct proof with what 1.2 already uses: for a generator `p(X) = Δ_κ(g X gᴴ)` write `g = t k₀` with `t` lower triangular with positive diagonal and `k₀` unitary; then `∫_K Δ_κ(t k₀ k X kᴴ k₀ᴴ tᴴ) dk = Δ_κ(t tᴴ) Φ_κ(X) = p(I) Φ_κ(X)` by invariance of Haar measure and triangular multiplicativity, first on the cone and then for every `X` since both sides are polynomials. Replace the Schur's lemma sentence by this (and add GammaBetaAndLaplaceIntegralsOnMatrixCones §1.3 to the `*Needs:*` line of 3.1), or cite the theorem that gives the one-dimensionality independently.

## N01 — Two `*Needs:*` lines omit a section their route uses

The route of 5.5 uses the invariance of `dU` and of the interval `0 < U < I` under unitary conjugation, which is GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 and is not on the line; the route of 2.2 names SpecialFunctionsGroupModels §5.2 as an alternative and neither the line nor the supplier contracts list it (mark it "alternative route only" if it is kept).

## Questions for the author

- The route of 2.1 proves inside this target that `GL(m, 𝕜)` is locally compact and unimodular. At the pin Mathlib indeed has no `LocallyCompactSpace (GL (Fin 2) ℝ)` instance (instance search fails). Are these two general facts meant to live here, or does a roadmap on Lie or locally compact groups own them? I did not find an owner, but the search over the open roadmaps was too noisy to be conclusive.

## Verified sound

Supplier citations of the sections (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions* | yes (open pull request, new roadmap) | yes | 19 copied declarations are byte-identical to that head |
| 1.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §1.3 | yes | yes | triangular decomposition and `Δ_s(T Y Tᴴ) = Δ_s(T Tᴴ) Δ_s(Y)`, `Y` positive definite |
| 2.1 | SpecialFunctionsGroupModels §5.1 | yes (main) | yes | symmetric pairs: unimodular locally compact `G`, compact `K`, `G = K P`; route supplies each |
| 2.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 | yes | yes | invariance of `d_*X` under congruence and inversion |
| 2.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 | yes | yes | same |
| 2.3 | GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.1 | yes | yes | region `Re sⱼ > θ(j − 1)` and value agree with `coneGammaVec` |
| 3.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 | yes | yes | vector gamma integral |
| 3.4 | GammaBetaAndLaplaceIntegralsOnMatrixCones §1.3 | yes | yes | as 1.2 |
| 4.1 | JackIntegralTransforms §1.1a | yes (main) | yes | `c_λ`, `c′_λ`, `P_λ(1^n)`, nonnegative coefficients |
| 4.1 | JackIntegralTransforms §1.2 | yes | yes | `C_λ = u_λ P_λ`, `u_λ = α^m m!/c′_λ`, trace sum |
| 4.1 | MacdonaldPolynomials §3.1 | yes (main) | yes | monic triangular orthogonal `P_λ^(α)`, `J = c P`, positive definite α-Hall form |
| 4.1 | MacdonaldPolynomials §3.2 | yes | yes | `α = 1` Schur comparison (remark) |
| 4.1 | FiniteGelfandPairsAndZonalPolynomials §3.2 | yes (main) | yes | `Z_λ = J_λ^(2)` (remark) |
| 4.2 | JackIntegralTransforms §§1.1a, 1.2 | yes | yes | trace sum, nonnegativity |
| 4.3 | MacdonaldPolynomials §3.1 and *Examples* | yes | yes | `J_(2) = p₁² + α p₂`, `J_(1,1) = p₁² − p₂` |
| 4.4 | GammaBetaAndLaplaceIntegralsOnMatrixCones §1.2 | yes | yes | equal characteristic polynomials, semidefinite `X`, `Y` |
| 5.3 | JackIntegralTransforms §1.2 | yes | yes | `₁F₀` identity, absolute on `Σ|wᵢ| < 1` |
| 5.4 | GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.1 | yes | yes | |
| 5.5 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2 | yes | yes | vector beta with integrability |
| 6.1 | MacdonaldPolynomials §3.1; JackIntegralTransforms §1.1a | yes | yes | one-box Pieri used for comparison only |
| contracts | SymmetricFunctions §3.2 | yes (main) | yes | hook-content formula, Check values `3`, `1` over `ℂ` |

Adversarial table (values computed by hand or with exact rational arithmetic on Jack polynomials built from the README's own branching coefficients, 102 partitions, `α ∈ {2, 1, 3/2}`, `m ≤ 3`, `|κ| ≤ 5`):

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 `vectorPower_natCast_eq_minorPower` | `m = 1`; `X = [[4,2],[2,3]]`, `κ = (2,1)`; non-antitone `κ` | `x^κ₁` both; `4·8 = 32` both; ℕ-subtraction truncates, so `hκ` needed | holds | none |
| 1.2 `sphericalMean_product` | `m = 1`; `s = (1,0)`, `X = diag(1,3)`, `Y = diag(3,1)` | `(xy)^s`; averaged side `2·2 = 4`, unaveraged `3` | holds | none |
| 2.1–2.2 convolution, transform | `m = 1`, `f = 1_[1,2]`, `g = 1_[1,3]`, `x = 5/2`; sign of `s` | `log 2` both orders; `∫ y^s f(x/y) dy/y = x^s f̂(s)` with `f̂(s) = ∫ f(u) u^(−s) du/u` | holds | none |
| 2.3 `sphericalTransform_etr_hermInv` | `m = 0, 1, 2`; boundary `s = 0` | `1 = 1`; `Γ(s)`; region `Re s₂ > θ`; Lean bound `θ·j` zero-based equals `θ(j − 1)` | holds | none |
| 3.1 `P_κ`, mean value | `m = 2`, degree 2, both fields; `κ = (1)`, `(1,1)` | dimensions `6 = 5 + 1`, `10 = 9 + 1`; `Φ_(1) = tr/m`, `Φ_(1,1) = det` | holds | C02, R02 |
| 3.2 `sphericalPoly_basis` | `m = 2, k = 2`; `m = 3, k = 3`; `shapes 2 2` by `decide` | 2 invariants, 2 shapes; 3 and 3; `{(2,0),(1,1)}` | holds | none |
| 3.3 `abs_sphericalPoly_le` | `X = diag(1, −1/2, 1/4)`, `κ = (3)`; `X = cI`; non-antitone `κ`, `c < 1` | `41/320` (ℝ), `11/128` (ℂ), both `≤ 1`; equality; bound can fail, `hκ` needed | holds | none |
| 3.4 `lbOp` and its four theorems | `κ = (1)`; `det`, `m = 2`; `(2)`, `(1,1)` over ℝ; family weights | `h`; `−2θ + 2(1+θ) = 2`; `5`, `2`; off-diagonal weight `1/2 + 1/2 = 1` | holds; route sentence wrong | R01 |
| 3.4 radial part | `f = tr X²`; cross-term algebra | `D²f(E,E) = 2 = (2xᵢ − 2xⱼ)/(xᵢ − xⱼ)`; Euler coefficient `(1 + θ(m−1)) − 2θ(m−1)` | holds | none |
| 4.1 `IsJackPoly`, uniqueness, diagonal values | 102 partitions; `m = 0`; `e_κ − e_μ` for `μ < κ` | monic, dominated, eigen-equation exact; `p = 1`; `2Δn(κ′) − 2θΔn(κ) > 0` | holds | none |
| 4.1 power-sum form of `D_α` | derivation | `D_α − 2θ(m−1)E = A + Q + θB − θQ`; adjoint of `(α/2)A` is `(1/2)B` | holds | none |
| 4.2 `sum_zonal`, sign and rank | all `m ≤ 3`, `k ≤ 5`; `m = 0`; `diag(1,−2,0)` | `Σ C_κ − p₁^k = 0`; `0^k`; `C_(1,1) = −8/3`, `−2` | holds | none |
| 4.3 `zonal_two`, `zonal_one_one` | `m = 1`; `I₂`, `α = 2` | `(1+α)x²` both; `3·8/3 = 8 = 4 + 4`; `4/3`, sum `4` | holds | none |
| 4.4 `zonal_sqrtConj_comm` | `X = diag(1,0)`, `Y` all ones; non-antitone `κ` | spectra `{1, 0}` both; still true (`K`-invariance only) | holds | none |
| 5.1 `integral_zonal_sqrtConj` | `X₁`, `Y₀` of the Checks, both fields | `12·(11/3)/(8/3) = 33/2`; `21·4/3 = 28`; `−8`, `−12` | holds | none |
| 5.2 binomial coefficients | `κ = (3,1)`, `m = 4`, ℝ; `(2)`, `(1,1)`, `m = 2` | `11/3`, `14/5`; degree sums `1,4,6,4,1`; `1,2,1,0` and `1,2,0,1` | holds | none |
| 5.3 `hasSum_binomial`, finite form | `X = diag(0.6, −0.5)`, `a = 7/3`; `N = 2`, `m = 2`; `x = −2`, `m = 1` | partial sum `3.2652425` both fields, limit `0.6^(−7/3) = 3.2934`; exact polynomial identity; diverges without `I + X > 0` | holds | none |
| 5.4 `laplace_zonal` | `m = 0, 1`; `a = 3`, `Y₀` | `1 = 1`; `Γ(a+k)s^(−a−k)y^k`; `12·11/3 = 44`, `7.5·(−8/3) = −20`, `48`, `−18` | holds | none |
| 5.5 `beta_zonal` | `m = 0, 1`; `a = 2`, `b = 3`, `Y₀` | `1 = 1`; `B(a,b)(a)_k/(a+b)_k`; `11/15`, `−16/45`, `4/5`, `−3/10`; `[a+b]_κ ≠ 0` | holds | none |
| 6.1 `jack_branch`, `branchCoeff` | `(2)`, `(1,1)` in 2 variables; `m = 0`; all `|κ| ≤ 5`, `m ≤ 3` | `β = 1+α, 2, 1`; `2`; `β = c_κ`; recursion reproduces the eigen-equation solution | holds | none |
| 6.2 `zonal_branch` | `(2)`, `(1,1)` | `1, 2/(1+α), 1`; `2α/(1+α)`; `C_κ(1^m) = zonalAtOne` for all 102 | holds | none |

- Downstream use: `exp(tr X) = Σ_κ C_κ(X)/|κ|!` (consumed as `₀F₀` by HypergeometricFunctionsOfMatrixArgument §2.2), 4 clauses: self-adjoint `X` → `Herm` (supplier *Conventions*); partitions with at most `m` parts → antitone vectors (Conventions); `C_κ` → `zonal`; value and convergence → 4.2 (`sum_zonal`, prose corollary). A scratch `HasSum` statement over `{κ // Antitone κ}` elaborates with no further hypothesis.
- Downstream use: the Laplace integral with a free argument (consumed by the Laplace recurrence of HypergeometricFunctionsOfMatrixArgument §4.1), 7 clauses: `S` in the cone → `posCone`; `Re a > θ(m − 1)` → 5.4; `Y` self-adjoint → `Herm`; `d_*X` → `invMeasure` (supplier §2.1); `[a]_κ` → `shiftedFactorial`; `Γ_m(a)` → `coneGamma` (supplier §3.1); `C_κ(S^(−1/2) Y S^(−1/2))` → `sqrtConj (hermInv S) Y`; integrability is a conjunct.
- Source locators checked against the text: 5, all in Koev–Edelman (arXiv:math/0505344v1, KE06 lines 284–291, 383–394, 403, 516, 565): (3.1)–(3.2), (3.8), (3.9), Lemma 3.2, Algorithms 4.1 and 4.2; equation numbers agree with the README.
- Library declarations opened at the pin: `Matrix.selfAdjointConjugate` (`C * Y * Cᴴ`, `TauCeti/LinearAlgebra/Matrix/Hermitian/Congruence.lean`), `Matrix.UnitaryGroup.selfAdjointConj` and `TauCeti.selfAdjointDiagonal` (`TauCeti/Analysis/Matrix/SelfAdjoint.lean`), `TauCeti.haarProb` (`TauCeti/RepresentationTheory/Compact/Haar.lean`), `TauCeti.diagramSchurPoly_eq_sum_interlacingShapes` (`TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/Branching.lean`), the `SO(n)` zonal polynomials (`TauCeti/Analysis/SpecialFunctions/Zonal/Polynomial.lean`); the 26 `#check`ed Mathlib declarations elaborate. No Jack polynomial carrier in Tau Ceti. No `LocallyCompactSpace (GL (Fin 2) ℝ)` instance in Mathlib.
- Cross-roadmap citations resolved: 21 rows above, all found; RandomMatrices §5.2 and EuclideanJordanAlgebras (named in scope as not used) exist on main.
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. The one open supplier is a new roadmap in an open pull request, named in the description.
- Elaboration: `Suggested.lean` elaborates with 31 `sorry` warnings and nothing else; 31 theorems, 33 owned and 18 copied definitions, one instance, no `set_option`, no sorry'd data. `#check @name` types compared with the README: `RadialCompact` does not carry the measurability instances and does not need them; nothing lost.
- One-tactic probe: `simp` (with unfolding where it applies) closes none of `zonal_sqrtConj_comm`, `vectorPower_natCast_eq_minorPower`, `sum_zonal`, `zonal_two`, `existsUnique_isJackPoly`; no padding found.
- The pull request's title and description agree with the head: 31 statements, 33 owned definitions, suppliers and pins as stated (Lean 4.37.0-rc1, Mathlib 9a422c5, Tau Ceti f98bd9c).
- Overlap check: read HypergeometricFunctionsOfMatrixArgument, GammaBetaAndLaplaceIntegralsOnMatrixCones, RieszDistributionsAndFractionalIntegralsOnMatrixCones, FiniteGelfandPairsAndZonalPolynomials, JackIntegralTransforms, MacdonaldPolynomials; nothing shared: the first consumes this roadmap's §§3.3–6.2 and owns only the series; the second owns the copied carriers; Jack polynomials in eigenvalue variables stay with JackIntegralTransforms and MacdonaldPolynomials; `Z_λ` of `(S_2n, H_n)` stays with FiniteGelfandPairsAndZonalPolynomials.

Source independence: 5 passages compared with 1 source (Koev–Edelman: the normalization (3.1)–(3.2), the rule (3.8), the coefficient (3.9), the remark on Lemma 3.2, the docstring of `branchCoeff`), none shared beyond the formulas; largest share Faraut–Korányi, about 24 of about 53 locators; its text and contents page could not be read; by the README's own locators the layers draw on its chapters XIV, XIV, XI/XII/VI, none, XI/XV/XII, none, which is not the book's order: independent as far as that shows.

Research link: The targets are the zonal-polynomial theory of Gross–Richards (1987) and Faraut–Korányi (1994) and the branching formula of Koev–Edelman (2006) and Forrester (2010), used for hypergeometric functions of matrix argument and noncentral Wishart and latent-root laws (Muirhead 1982); rests on the README's sources and downstream consumers, and on Koev–Edelman as read.

## Not verifiable

- Faraut–Korányi, *Analysis on Symmetric Cones* (1.2, 2.2, 2.3, 3.1–3.4, 4.2, 4.3, 5.1–5.3 and the route of 3.1): no legal copy (publisher page refuses access).
- Muirhead, *Aspects of Multivariate Statistical Theory* (3.4, 4.1–4.3, 5.1, 5.2, 5.4, 5.5, Table 2): no legal copy; the two table values quoted (`11/3`, `14/5`) were recomputed.
- Gross–Richards 1987 (3.1, 3.2, 4.2, 4.4, 5.1, 5.4, 5.5): the journal's page refuses automated access, by DOI and by direct address.
- Forrester, *Log-Gases and Random Matrices* (6.1): no legal copy; the identity of the coefficients with Koev–Edelman's was recomputed, the proposition and equation numbers were not checked.
- Takemura, *Zonal Polynomials* (4.1): the series page gives no file.
- Koev–Edelman: read in the arXiv version; the printed pages 837–838 were not seen (they are consistent with the article starting on p. 833).
- The Monte Carlo and quadrature Checks (1.2, 2.3, 3.3, 3.4, 4.1, 5.1, 5.4, 5.5) were checked only against the exact values they are compared with, which were recomputed; the samples were not rerun.

## Source issues

- none

## For the human reviewers

- Not tested: Faraut–Korányi has the largest share of the locators (about 24 of 53) and could not be read, nor could Muirhead, Gross–Richards, Forrester or Takemura; wording and arrangement were compared with Koev–Edelman only.
- Licence: the README (*Prior formalization*) says the author's lean-SFMAT (Apache 2.0, commit `2e824fb`) states these targets for real symmetric matrices; `Suggested.lean` was not compared with that repository.
