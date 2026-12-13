# Review of HypergeometricFunctionsOfMatrixArgument (pull request #5654 at c50f06a)

**Verdict:** needs changes

**Summary.** One change is needed, and it is small: the divergence theorem in `Suggested.lean` is stated only at positive semidefinite arguments, while the README (its summary and the prose target of 2.1) states and proves divergence at every nonzero self-adjoint argument; the general form is the same Lean statement with one hypothesis removed. Every identity and every numerical Check that could be recomputed at `m ≤ 2` holds, in both fields, as do two exact values at `m = 3`. There are three small corrections and one format note. Only Koev–Edelman could be read; the locators into Muirhead, Gross–Richards, Faraut–Korányi, Forrester and Constantine are unverified and are flagged to the human reviewers.

## R01 (P2) — `not_summable_pfqTerm` assumes a positive semidefinite argument, but the README states divergence at every nonzero self-adjoint argument, and that form is statable with the same definitions

The README's summary says the series converges "at no nonzero argument when `p > q + 1` unless it terminates", and the paragraph after the bullets of 2.1 (line 205) states, with a proof, that it diverges at indefinite `X` with spectral radius greater than `1` when `p = q + 1` and at every `X ≠ 0` when `p ≥ q + 2`. The acceptance file tests only the semidefinite case (the hypothesis `hX` of `not_summable_pfqTerm`, line 333 of `Suggested.lean`), so a proof of the file would not establish the region of convergence the README claims.

The general statement needs no new definition: for self-adjoint `X`, `¬ SpecBound X 1` is exactly "spectral radius greater than `1`", so it is the present statement without `hX`. I elaborated it at the pins in that form, `sorry` the only warning:

```lean
theorem not_summable_pfqTerm {A B : Multiset ℂ} (hA : ∀ a ∈ A, ∀ n : ℕ, a ≠ -(n : ℂ))
    (hB : Admissible (theta 𝕜) m B) {X : Herm 𝕜 m}
    (h : (Multiset.card B + 2 ≤ Multiset.card A ∧ X ≠ 0) ∨
      (Multiset.card A = Multiset.card B + 1 ∧ ¬ SpecBound X 1)) :
    ¬ Summable fun κ : {κ : Fin m → ℕ // Antitone κ} => pfqTerm 𝕜 A B κ.1 X := by
  sorry
```

The README's argument for it is sound: the one-row weights `(a)_k`, `(b)_k` do not vanish, and `Σ_k (θ)_k C_(k)(X) t^k/k! = ∏ᵢ (1 − xᵢ t)^(−θ)` has radius exactly `1/ρ` (a factor with `|xᵢ| = ρ` blows up at `t = 1/xᵢ`, and the factors with `xⱼ = −xᵢ` stay finite there), so the one-row terms are unbounded along a subsequence. The smallest change is to drop `hX`, fold the prose paragraph into the Divergence bullet, and take "divergence at indefinite arguments" out of the description's list of prose targets (twelve become eleven).

## C01 — Twenty-four Checks and routes point to scripts under `notes/` that are not in the folder

Checks in 1.1–1.3, 2.1–2.3, 3.1, 3.2, 4.1–4.5, 5.1 and 5.2, and the routes of 2.1 and 5.2, end with a file name such as `notes/check_exact.py`, `notes/check_integrals.py` or `notes/check_fk_halfint.out` (nine different files). The folder holds `README.md`, `Suggested.lean` and `metadata.toml` only, so a reader cannot find what the pointers name. Say where the scripts are kept (if in one of the repositories of *Prior formalization*, name it and the commit), or drop the file names and keep the computed values, which stand on their own: I recomputed them without the scripts.

## C02 — The scope gives the Gauss and confluent, Bessel and matrix-variate material to "companion roadmaps" that do not exist

*Scope and ownership* (line 753) says these topics "belong to the companion roadmaps of *Downstream consumers*", and 4.5 (line 568) says the non-terminating Gauss sum and the continuation of `₂F₁` "belong to a companion roadmap". No roadmap on these subjects is on main or among the open pull requests (the family has four: the cone integrals, the Riesz distributions, the zonal polynomials and this one), so a reader looking for the owner finds none. Say that they are outside this roadmap and planned, as *Downstream consumers* already does ("a companion roadmap … uses"), without the word "belong".

## C03 — The rank-one statement of 2.3 evaluates `pfq` without admissibility, against the Conventions, and is true there only through `x/0 = 0`

Conventions (line 86) say that every theorem that evaluates `pfq` assumes admissible lower parameters, with the terminating and padding statements as the exceptions. `pfq_rankOne` assumes only that no lower parameter is a nonpositive integer, at size `m + 1`. That is weaker: at `θ = 1/2`, size `2`, `b = 1/2` satisfies it and `[b]_(1,1) = (1/2)·0 = 0` (the README's own Check of 1.1). The statement still holds, because every term with two or more rows has `C_κ(diag(x, 0, …)) = 0` and Lean's division by zero gives `0` for its weight, but the README does not say so, as it does for 2.4 ("`0/x = 0` in Lean"). Add rank one to the exceptions in Conventions with that reason, or assume `Admissible θ (m + 1) B`.

## N01 — `sum_shiftedFactorial_zonalAtOne` carries measurable-space binders it does not use

The statement of 1.3 is about shifted factorials and the constants `C_κ(I)` only, but it stands in the section with `[MeasurableSpace 𝕜] [BorelSpace 𝕜]`, and its elaborated type has both; `𝕜` is also implicit with no explicit argument that determines it. Moving it above that section, with `𝕜` explicit, would give the statement the README makes.

## Questions for the author

- Is the determinant formula of 5.2 taken from a source? It carries no locator, and neither do the headlines of 1.3 and 4.5. I recall, but could not open, statements of this formula in Khatri (1970) and in Gross–Richards, "Total positivity, spherical series, and hypergeometric functions of matrix argument" (J. Approx. Theory, 1989); if one of them is the origin, a locator there would complete 5.2.
- 2.1 says that Gross–Richards, Theorem 6.3 and 6.9, print the case `p ≥ q + 2` as `p > q`, and 2.4 says that Faraut–Korányi, §XV.1, p. 318, claim finiteness for every upper parameter in a zero set of some `(a)_κ`. The mathematics the README states in their place is right (the half-integer case of 2.1 was recomputed: `1.2403473 = 0.65^(−1/2)`), but neither text could be read, so neither claim about the sources is confirmed. Could you confirm both from the printed texts?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 admissibility (`admissible_iff_shiftedFactorial_ne_zero`) | `θ=1/2, m=2, b=1/2`; `θ=1, m=2, b=1, 1/2, −1/2`; `m=0` | `[1/2]_(1,1) = (1/2)(0) = 0`; `[1]_(1,1) = 1·0 = 0`; `b=±1/2`: `b−1 ∉ −ℕ`; `m=0`: both sides true | holds | none |
| 1.2 box update (`hgWeight_addBox`) | `θ=1/2, A={7/3,−2}, B={5/2}, κ=(2,1,0)`, rows 1, 2; vanishing denominator | weight `−110/27`; ratios `−17/12`, `−8/3` give `935/162`, `880/81`; `(PA/PB·a)/b = PA·a/(PB·b)` with `x/0=0` | holds | none |
| 1.2 against Koev–Edelman (3.5) | first factor of (3.5), `c = −(i−1)/α + κᵢ − 1` | one-based `c` equals zero-based `κᵢ − θ i` before the box is added | README states the Pochhammer factor of (3.5) only; supported by its proof | none |
| 1.3 degree sums | `m=2`, `a=7/3`, `k ≤ 6`, both fields, exact; `m=0` | `Σ [a]_κ C_κ(I) = (2a)_k` exactly, all 14 cases; `Σ C_κ(I) = 2^k`; `m=0`: `1=(0)_0`, `0=(0)_k` | holds | N01 |
| 1.3 counts and control | `m=2,3`, `k ≤ 12`; control at `k=3` | `m=3`: `1,1,2,3,4,5,7,8,10,12,14,16,19`; control `1295/162` against `2380/81` | holds | none |
| 2.1 convergence (`summable_norm_pfqTerm`, partial sums) | `₂F₁(0.7,1.3;2.1;diag(0.8,−0.6))`, `|κ| ≤ 20…60` | ℝ `1.4505510 … 1.4513885`; ℂ `1.4050203 … 1.4057328`, as printed | holds | none |
| 2.1 route bounds | `|a−θi+j| ≤ c−θi+j`, `c=|a|+2θ(m−1)` | reduces to `2θi ≤ 2θ(m−1)` | holds | none |
| 2.1 divergence (`not_summable_pfqTerm`) | PSD and indefinite `X`; `p=q+1`, `p ≥ q+2`; `m=0` | one-row term `∏(a)_k/∏(b)_k·C_(k)(X)/k!`, `C_(k) = P_(k) ≥ λ^k`; radius of `∏(1−xᵢt)^(−θ)` is `1/ρ` | holds without `hX` | R01 |
| 2.1 half-integer control | `₁F₀(1/2; diag(0.5,−0.3))`, `θ=1/2` | series `1.2403473459`; `0.65^(−1/2) = 1.2403473459` | holds | none |
| 2.2 degree expansion (`hasSum_degree`) | degree 0, 1; `m=0`; `₀F₀`, `₁F₀(0.7; 0.45I)`; product control | `1`; `0.7·1.3/2.1·0.2 = 0.0866667`; `m=0`: `0 = 0`; `1.2214028 = e^0.2`; `2.3093632 = 0.55^(−1.4)`; `1.64848`, `1.67546` against `1.63453` | holds | none |
| 2.3 bordering (`zonal_padZero`, `pfq_padZero`) | `m=0`; `C_(2)(I₃)`, `C_(2)(I₂)` at `α=2` | `C_(k)(0)=0^k` both sides; `5` and `8/3` from the `zonalAtOne` formula | holds | none |
| 2.3 rank one (`pfq_rankOne`) | `₁F₁(0.7;2.3;2.5)`, `₂F₁(0.7,1.3;2.1;−0.8)`, `₀F₁(;1.6;−3)`; rank-two control; `b=1/2` | `2.6795826`, `0.7653354`, `−0.0496315`; `2.97785` against `3.28088`; `[1/2]_(1,1)=0` with `C_κ=0` | holds | C03 |
| 2.4 termination (`pfq_eq_sum_of_neg_nat`) | `κ₀ > N`; `[−2]_(2,2)` at `θ=1/2`; `m=0` | factor `−N+N=0`; `(−2)(−1)(−2.5)(−1.5) = 7.5 ≠ 0`; bound `mN` | holds | none |
| 3.1 two-argument series and averaging | `₁F₁(0.7;2.3)`, spectra `(3,1),(1,−2)` and `(4,1),((−1±√13)/2)`; `₂F₁` pairs | `pfqTwo = 1.1471820` (ℝ), `2.6942283` (ℂ); `1.1284828`, `1.0129709`; `ρρ = 0.656`, `0.503`; control `2.32876` | series values hold; quadrature of the average not rerun | none |
| 3.2 orbital integral (`integral_exp_pairing_conj`) | README pairs; HCIZ at `m=2`; `m=0` | series `1.2693376` (ℝ), `8.0886813` (ℂ); determinant `8.0886813`; at the real pair `0.9735267`; `m=0`: `1=1` | holds | none |
| 4.1 Laplace (`laplace_pfq`) | spectra of `S⁻¹Y` for the README's `S`, `Y`; `p=q=0`; `−Y` case | `0.2106458` (ℝ), `−0.1012152` (ℂ); `8.82913`, `18.82911`; `0.6496299`; `0.1030096`; controls `0.5467`, `0.5129` | right sides hold; Monte Carlo not rerun | none |
| 4.1 route, `p < q` | `∫ e^(−tr SX) Δ^(Re a) (tr X)^k` | `Σ_λ [Re a]_λ C_λ(S⁻¹) ≤ (m Re a)_k ‖S⁻¹‖^k` by 1.3, `[Re a]_λ ≥ 0` | holds | none |
| 4.2 beta (`beta_pfq`) | `₂F₂(0.7,2;1.9,5;Y)`, spectrum of `[[1.5,0.4],[0.4,−2]]`; `m=0` | `1.0021205` (ℝ), `1.0131881` (ℂ); control `1.0580694`, `1.1094802`; `m=0`: `1=1` | right sides hold; Monte Carlo not rerun | none |
| 4.3 two-argument Laplace (`laplace_pfqTwo`) | `₁F₁(a;1.7;S⁻¹,Y)`; `S` for `S⁻¹` | `0.5740202` (ℝ), `0.0841513` (ℂ); control `0.3670450`, `−0.4841724` | holds | none |
| 4.4 confluence (both) | `c=10, 100`; limits; factor bounds | upper `1.7302, 1.6429 → 1.6344471` (ℝ), `1.8654, 1.7902 → 1.7830484` (ℂ); lower `1.3341, 1.4140, 1.4281 → 1.4298620`; `|1+(j−θi)/c| ≤ 1+j/c₀` | holds | none |
| 4.5 Gauss sum (`pfq_neg_nat_at_one`) | `m=2`, `N ≤ 3`, `b=7/3`, `c=17/5`, `−3/4`; `m=0`, `N=0` | `16/261`, `4/459`; `−246605/243`, `−239575/729`; `N=2,3` equal to `[c−b]/[c]`; `1=1`; control `256/2601` | holds | none |
| 4.5 gamma recurrence | `θ=1/2, m=2, s=7/3, N=2` | `∏ⱼ(s−θj)_N = [7/3]_(2,2) = 6545/162` | holds | none |
| 5.1 alternant form (`zonal_complex_mul_alternant`) | `κ=(2,1)`, `m=3`; real control at `κ=(2)`, `x=(3/7,−2,5/3)` | `H=3`, `3!·8/3 = 16`; `19914752/194481` against `14945788/194481` | holds | none |
| 5.2 determinant (`pfq_complex_mul_det`) | `m=2`, `x=(0.3,−0.45)`, five parameter sets; route steps (a)–(d) | `0.7279414` both sides for `(0.7;2.3)`; `0.7313307`, `0.7593246`, `0.6455310`, `0.7402150`; controls `0.72319`, `0.72491` | holds | none |
| scalar function in 2.3, 5.2 | `Complex.generalizedHypergeometric` at `p ≤ q` and `p=q+1`, real `|x|<1` | `∏Γ(b)·regularizedHGFun`; principal continuation equals the series on the unit ball | conversion as stated | none |

- Source locators checked against the text: 7, all in Koev–Edelman (arXiv:math/0505344v1): (1.2) line 65, (1.4) line 116, the convergence sentence lines 132–133, Lemma 3.1 and (3.5) lines 319–341, (4.2) line 558, Algorithms 4.1 and 4.2 lines 516, 565.
- Library declarations opened at the pin: `Complex.generalizedHypergeometric` and `regularizedGeneralizedHypergeometric` (`TauCeti/Analysis/SpecialFunctions/GeneralizedHypergeometric/Basic.lean`, lines 152, 142), `TauCeti.alternant` (`Symmetric/Alternant.lean`, 106), `schurPoly_mul_alternant` (`Schur/Bialternant.lean`, 305), `det_mul_transpose_eq_sum_plucker_mul` (`ExteriorPower/Plucker.lean`, 240), `selfAdjointConjugate` (`Hermitian/Congruence.lean`, 62), `selfAdjointConj` and `selfAdjointDiagonal` (`Analysis/Matrix/SelfAdjoint.lean`, 168, 319), Mathlib `Complex.regularizedHGFunCoeff` (`RegularizedHypergeometric.lean`, 67); the 27 `#check` lines elaborate.
- Cross-roadmap citations resolved: 19 (table below); the 30 copied declarations were compared with the two siblings' `Suggested.lean` at their heads and are verbatim.
- Automatic checks: the targeted build passes; the dependency check prints `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: a scratch copy with the statement of R01 added elaborates with `sorry` as the only warning; the elaborated types of six theorems (1.3, 2.1 divergence, 2.3 rank one, 4.1, 4.2, 5.1) were read against the README (one remark, N01); the worker's listing reports no lost binder for the rest.
- One-tactic probe: `simp` with the definitions unfolded leaves goals on `hgWeight_addBox`, the first half of 1.1, `pfq_eq_sum_of_neg_nat` and `pfq_padZero`; `rfl` fails on `pfq_padZero`. Nothing is padding.
- Headlines: 22 in the README with a Lean name, 22 in the file; none declared not statable.
- Duplication by object: the pinned Tau Ceti has no zonal polynomial of matrix argument and no matrix-argument hypergeometric series (its `Zonal` modules are spherical harmonics); no other roadmap, on main or open, states `pFq` of matrix argument.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1, 1.2 | ZonalPolynomialsOfMatrixArgument *Conventions* | yes (open, new folder) | yes | definitions verbatim |
| 1.3, 4.5 | ZonalPolynomialsOfMatrixArgument §5.3 | yes | yes | binomial series for `−I < X < I`; finite form for every `X` |
| 2.1, 3.1, 4.1, 4.3 | ZonalPolynomialsOfMatrixArgument §3.3 | yes | yes | `|Φ_κ(X)| ≤ c^|κ|` on `−cI ≤ X ≤ cI` |
| 2.1, 2.3, 5.1 | ZonalPolynomialsOfMatrixArgument §4.1 | yes | yes | diagonal values `(α^k k!/c′_κ) P_κ`; Schur remark in prose |
| 2.1, 2.2, 4.1, 4.3 | ZonalPolynomialsOfMatrixArgument §4.2 | yes | yes | trace sum, sign on semidefinite matrices, exponential expansion |
| 3.1 | ZonalPolynomialsOfMatrixArgument §5.1 | yes | yes | `X` semidefinite, `Y` self-adjoint |
| 4.1, 4.3 | ZonalPolynomialsOfMatrixArgument §5.4 | yes | yes | `S` in the cone, `Re a > θ(m−1)`, every `Y` |
| 4.2 | ZonalPolynomialsOfMatrixArgument §5.5 | yes | yes | `Re a, Re b > θ(m−1)`, every `Y` |
| 2.3 | ZonalPolynomialsOfMatrixArgument §6.2 | yes | yes | branching over `interlacing κ` |
| Conventions | GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions* | yes (open, new folder) | yes | definitions verbatim |
| 4.5 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 | yes | yes | `coneGamma_add_one`, off the points `θ(j−1)` |
| 4.2, 4.5 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2 | yes | yes | vector beta integral; scalar case used |
| 2.1 | JackIntegralTransforms §1.1a | yes (main) | yes | nonnegative monomial coefficients of `P_λ` |
| 2.2, 3.2 (prose), Scope | JackIntegralTransforms §1.2 | yes (main) | yes | kernel `J_k` expansion; `₁F₀` on `Σ|wᵢ| < 1` |
| 3.2 (prose) | RandomMatrices §5.4 | yes (main) | yes | HCIZ with `c_n = 1!⋯(n−1)!`; at `t = 1` |
| 5.1 (prose), 5.2 | SymmetricFunctions §3.2 | yes (main) | yes | hook-content formula, at `q = 1` |
| 2.1, 2.4 (Checks) | SpecialFunctionsGeneralizedHypergeometric §1.1 | yes (main) | yes | used by Checks only |
| 4.4 (Check) | SpecialFunctionsGeneralizedHypergeometric §2.1 | yes (main) | yes | used by a Check only |
| Scope | EuclideanJordanAlgebras | yes (main) | yes | named as owner of the abstract cones, not consumed |

Downstream use: the series `pFq(A; B; X)` with its region (taken from the summary and *Downstream consumers*), 5 clauses: carrier `Herm 𝕜 m` → GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*; `C_κ` → ZonalPolynomialsOfMatrixArgument *Conventions*; coefficients → `hgWeight` (Conventions, 1.2); admissibility → 1.1; region and absolute convergence → `PFQRegion`, 2.1.

Downstream use: the Laplace recurrence (4.1; the Bessel and matrix-variate consumers), 6 clauses: `d_*X`, `Δ(X)^a`, `Γ_m` → GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*; `X^(1/2) Y X^(1/2)` → `sqrtConj`; `Re a > θ(m−1)` → stated; cases on `(p, q)` and `Y` → stated in 4.1; integrability → conjunct; term-by-term value → ZonalPolynomialsOfMatrixArgument §5.4.

Downstream use: the determinant formula (5.2; the latent-root consumer), 4 clauses: `diag(x)` → `TauCeti.selfAdjointDiagonal`; scalar `F` → `Complex.generalizedHypergeometric`; admissibility at `θ = 1` → 1.1; region → stated; no clause without a provider.

Overlap check: read ZonalPolynomialsOfMatrixArgument, GammaBetaAndLaplaceIntegralsOnMatrixCones, RieszDistributionsAndFractionalIntegralsOnMatrixCones, SpecialFunctionsGeneralizedHypergeometric; `₀F₀ = exp tr` and the binomial series `₁F₀`: ZonalPolynomialsOfMatrixArgument §§4.2, 5.3 (consumed in prose here); the scalar `pFq`: SpecialFunctionsGeneralizedHypergeometric and Tau Ceti; the eigenvalue kernel `J_k`: JackIntegralTransforms §1.2; nothing else shared.

Source independence: 5 passages compared with 1 source (Koev–Edelman: the statement and route of 1.2, the count remark of 1.3, the convergence sentence of 2.1, the truncation of 2.2, the docstring of `hgWeight_addBox`), none shared beyond the formulas; largest share Muirhead, 15 of 38 locators; its text and contents page could not be read; contents compared by the README's own locators: Layers 1 and 5 cite nothing in Muirhead, so the layers do not map onto its sections.

Research link: The targets are the hypergeometric functions of matrix argument of Constantine (1963), Muirhead (1982), Gross–Richards (1987) and Faraut–Korányi (1994), with the coefficient update of Koev–Edelman (2006), used for noncentral Wishart and latent-root distributions and the Harish-Chandra–Itzykson–Zuber integral (Forrester 2010); rests on the README's sources and on Koev–Edelman as read.

## Not verifiable

- Muirhead, *Aspects of Multivariate Statistical Theory* (1.1, 2.1–2.4, 3.1, 3.2, 4.1–4.5): no legal copy.
- Gross–Richards 1987 (1.1, 2.1, 2.2, 4.1, 4.2, *Beyond*), including the README's remark that Theorem 6.3 and 6.9 print `p > q`: the journal's page refuses automated access.
- Faraut–Korányi, *Analysis on Symmetric Cones* (1.1, 2.1, 2.4, 4.1, 4.2), including the README's remark on §XV.1, p. 318: no legal copy.
- Forrester, *Log-Gases and Random Matrices* (2.2, 2.3, 3.2, 4.4, 5.1): no legal copy.
- Constantine 1963 (2.4): the open repository answers automated requests with a block page.
- Koev–Edelman: read in the arXiv version; the printed pages 834, 837, 839 and 840 were not seen (they are consistent with the article starting on p. 833).
- The quadratures over `K` of 3.1 and 3.2 and the Monte Carlo means of 4.1–4.3 were not rerun; the series values they are compared with were recomputed.

Automatic checks set aside as false positives: a section comment in `Suggested.lean` was reported as having no declaration under it; it heads the block of `#check` lines that pin the library declarations the README names, which is what it announces.

## Source issues

- **Misprint** in Koev–Edelman at §1, the sentence after (1.4), printed p. 834 (read in arXiv:math/0505344v1, p. 2): the source says the series converges for every argument when `p ≥ q`; it should be `p ≤ q`; affects nothing.

## For the human reviewers

- Not tested: Muirhead has the largest share of the locators (15 of 38) and could not be read, nor could Gross–Richards, Faraut–Korányi, Forrester or Constantine; wording and arrangement were compared with Koev–Edelman only.
- Licence: `pfq` and `pfqTerm` in `Suggested.lean` share their names with `SFMAT/Hypergeometric/Basic.lean` of lean-SFMAT (Apache 2.0, the pull request author's repository, README line 861); the signatures differ (lists and degree-indexed terms there).
