# Review of GaussAndConfluentFunctionsOfMatrixArgument (pull request #5742 at cb37b77)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review of the 29 lines changed since `e9123c1`; the previous review had no finding, and its three small corrections and its format note are all repaired without a new problem (the remark on the sum of the degree-lowering operators in §4.2 now carries `m ≥ 2` and the right degrees, and the "companion roadmap" is now the open roadmap MatrixVariateDistributionsAndLatentRoots, which cites §3.2 and §6.1 as stated). None of the four sources could be read legally, so no locator was checked against a text; that, and the author's two earlier Lean projects, remain for the human reviewers.

## Previous findings

The previous review, of `e9123c1`, had no finding (R). Its small corrections and format note at this head:

- C01 — repaired: "for `m ≥ 2` the sum of the `L₋⁽ⁱ⁾` has a kernel" (§4.2, line 491); "For `m ≥ 2` the sum … is not injective: … a smaller space for even `k` at `m = 2` and for every `k ≥ 2` at `m ≥ 3`" (line 558).
- C02 — repaired: "MatrixVariateDistributionsAndLatentRoots uses Kummer's transformation (§3.2) … and the truncation bound (§6.1)" (line 942); "latent roots (MatrixVariateDistributionsAndLatentRoots)" (line 972). That roadmap is an open pull request and cites exactly these two sections.
- C03 — repaired: the description now reads "Eight corollaries and comparisons are prose targets" and "cited for `m = 1` comparisons only".
- N01 — repaired: the route of §4.1 is wrapped (lines 441–446); no line of the README exceeds 100 characters.

## Verified sound

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| §4.2, remark on the sum of the `L₋⁽ⁱ⁾` (changed) | dimensions of symmetric forms, `m = 1, 2, 3`, `k ≤ 5`; `m = 1` operator | `m = 1`: 1, 1 for all `k`, `x^k ↦ k(k−1+c)x^(k−1)` injective. `m = 2`: 2/1, 2/2, 3/2, 3/3 at `k = 2..5`. `m = 3`: 2/1, 3/2, 4/3, 5/4 | holds as now written |
| §4.2, existence route, "for `m ≥ 2` … has a kernel" (changed) | `m = 2`, degree 2 | space of dimension 2 mapped to dimension 1: kernel of dimension ≥ 1 for every `c` | holds |
| §4.1 analyticity (route re-wrapped only) | wording against `e9123c1` | same words, same citation of JackIntegralTransforms §1.1a | unchanged |
| §6.1 truncation bound, as used by the new consumer line | consumer's parameters `(h, a + h)`, `a > r` | `h − r = 1 > 0`, `c − a = a > r`: both hypotheses of §6.1 hold; bound `e^(tr X)(tr X)^(N+1)/(N+1)!` at `X = t C⁻¹ ≥ 0` matches the consumer's | consistent |
| §3.2 Kummer, as used by the new consumer line | consumer's `₁F₁(a; a + h; −tC⁻¹)` | becomes `e^(−t tr C⁻¹) ₁F₁(h; a + h; tC⁻¹)` with `c − a = h`; the consumer's `etr` has the opposite sign and it says so | consistent |

The rows for the untouched statements stand as in the previous review, of `e9123c1`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 (route re-wrapped) | JackIntegralTransforms §1.1a | yes, main | yes | nonnegative monomial coefficients |
| 4.1 | ZonalPolynomialsOfMatrixArgument §4.1 | yes, open head | yes | identification with Jack polynomials |
| 4.1 | HypergeometricFunctionsOfMatrixArgument §2.1 | yes, open head | yes | convergence for fixed parameters |
| 4.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 | yes, main | yes | gamma integral of the cone, convergent for `Re a > r`: the factors `Γ_m(a)`, `Γ_m(b)` of the double Laplace representation |
| 4.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes, main | yes | uniqueness: transforms absolutely convergent and equal at every real `S > 0` give equality almost everywhere on the cone; 4.2 supplies the growth bound and continuity |
| 4.2 | HypergeometricFunctionsOfMatrixArgument §2.1 | yes, open head | yes | convergence of the series for admissible lower parameters |
| 4.2 | HypergeometricFunctionsOfMatrixArgument §2.2 | yes, open head | yes | grouping by degree, the homogeneous parts used in the uniqueness route |
| 4.2 | HypergeometricFunctionsOfMatrixArgument §4.1 | yes, open head | yes | Laplace recurrence; the case `A = ∅`, `B = {c}` has `p < q`, so every self-adjoint `Y` is covered |
| Supplier contracts (heading now a link) | GammaBetaAndLaplaceIntegralsOnMatrixCones §§1.2, 2.2, 3.1, 3.2, 3.3, 4.1, 4.3 | yes, now on main | yes | link target exists; §4.1 has the tube logarithm and the uniqueness of the transform |
| Downstream consumers, Scope (changed) | MatrixVariateDistributionsAndLatentRoots | yes, open pull request | yes | a consumer, not a supplier; it cites §3.2 and §6.1 in its largest-root unit and its supplier contracts |

- Source locators checked against the text: 0; the changed passages add no locator, and no source is readable (below).
- Library declarations: none touched by the change; `Suggested.lean` is unchanged since `e9123c1`.
- Cross-roadmap citations resolved: the ten rows above; the 16 definitions shared by name with GammaBetaAndLaplaceIntegralsOnMatrixCones are identical to those of its Lean file on main.
- Elaboration: `Suggested.lean` elaborates with 24 `sorry` warnings and no other warning or error.
- Automatic checks: all pass (one note on `import Mathlib`, not a remark). Dependency check: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`, no UPWARD or CYCLE line. Nothing is changed outside the folder against the base.
- Pull request text: read against this head; the supplier lists (GammaBetaAndLaplaceIntegralsOnMatrixCones under "Suppliers on main", the two open suppliers under "Depends on"), the two consumers and the counts of statements agree with the folder.

Overlap check: read BesselFunctionsOfMatrixArgumentAndHankelTransforms, HypergeometricFunctionsOfMatrixArgument, ZonalPolynomialsOfMatrixArgument, MatrixVariateDistributionsAndLatentRoots, RieszDistributionsAndFractionalIntegralsOnMatrixCones, GammaBetaAndLaplaceIntegralsOnMatrixCones, SpecialFunctionsHypergeometric; nothing shared (as in the previous review; MatrixVariateDistributionsAndLatentRoots owns the laws of latent roots and takes Kummer's transformation and the truncation bound from here).

Source independence: changed passages only; 0 passages compared with 0 sources, since the change adds no sourced statement and none of the four sources could be read; largest share Faraut–Korányi and Muirhead, 17 each of about 40 locators; contents not compared; no layer added, removed or reordered.

Research link: the targets are the matrix-argument `₂F₁`, `₁F₁` and `Ψ` of Herz (1955), Muirhead (1982) and Faraut–Korányi (1994), and the Laplace approximation of Butler–Wood (2002), used for laws of latent roots; rests on the README's references and Downstream consumers.

## Not verifiable

- Faraut–Korányi, *Analysis on Symmetric Cones* (Chapter XV locators, pp. 330–340, including the proof on pp. 337–340 named beside the changed sentence of §4.2): no legal copy.
- Muirhead, *Aspects of Multivariate Statistical Theory*; Herz 1955; Butler–Wood 2002: not readable (publisher, JSTOR, Project Euclid).
- The two defects the README reports in Faraut–Korányi (Theorem XV.3.13, Proposition XV.3.5 (ii)): the corrected statements were checked in the previous reviews, the printed text was not.

## Source issues

- none

## For the human reviewers

- Not tested: Faraut–Korányi and Muirhead share the largest part of the locators (17 each of about 40); neither they nor Herz nor Butler–Wood could be read, so wording and arrangement were compared with no source.
- Licence: the README's "Prior formalization" names two public Lean projects of the pull request's author (lean-SFMAT, lean-DLMF, Apache 2.0) that state these targets; their files were not compared with `Suggested.lean`.
- Scope: Layer 7 defines the Butler–Wood approximation and proves calibration and Kummer symmetry only; the README says "No error bound is claimed" (§7.2). Its source is *Annals of Statistics* 30 (2002).
