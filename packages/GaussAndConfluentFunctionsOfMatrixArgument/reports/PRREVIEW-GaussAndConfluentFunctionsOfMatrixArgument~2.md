# Review of GaussAndConfluentFunctionsOfMatrixArgument (pull request #5742 at e9123c1)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired (the remark on single degree-lowering operators in §4.2 and the growth rate in §2.1), and every stated theorem I recomputed held, in degenerate ranks, against the suppliers' sections at their heads, and numerically in the complex field. There are three small corrections and one format note, none blocking; the first is a missing "for `m ≥ 2`" in the remark that the sum of the degree-lowering operators is not injective. None of the four sources could be read legally, so no locator was checked against a text; that, and the author's two earlier Lean projects, are left to the human reviewers.

## C01 — The sum of the `L₋⁽ⁱ⁾` is not injective only for `m ≥ 2`, and its target is smaller only for even `k` when `m = 2`

In the uniqueness route of §4.2 (line 557) the parenthesis says "The sum of the `L₋⁽ⁱ⁾` is not injective: it maps degree `k` to degree `k − 1`, a smaller space for most `k`", and the existence route (line 490) says the sum "has a kernel". At `m = 1` the sum is the single operator `g ↦ x g″ + c g′`, which sends `x^k` to `k(k − 1 + c) x^(k−1)` and is injective for admissible `c`; the next sentence of the same parenthesis says so, so no result is touched, but the sentence as written is false at rank one. The space of symmetric forms of degree `k` in `m` variables exceeds that of degree `k − 1` by the number of partitions of `k` into parts from `{2, …, m}`: `0` for every `k` at `m = 1`, `1` for even `k` and `0` for odd `k` at `m = 2`, positive for every `k ≥ 2` at `m ≥ 3`. Computed at `m = 2`: on degree 2 the sum sends `x² + y²` to `(2 + 2c + 2θ)(x + y)` and `xy` to `(c − θ)(x + y)`, kernel of dimension one for every `c`; on degree 3 it is a `2 × 2` map with determinant `2(6 + 3c + 3θ)(2 + 2c − θ) − 6θ(c − θ)`, nonzero for generic `c`.

The smallest change: "For `m ≥ 2` the sum of the `L₋⁽ⁱ⁾` is not injective: it maps degree `k` to degree `k − 1`, a smaller space for even `k` at `m = 2` and for every `k ≥ 2` at `m ≥ 3`", and "for `m ≥ 2`" at line 490.

## C02 — Matrix-variate distributions and latent roots are assigned to a companion roadmap that does not exist

*Scope and ownership* (line 970) says they "belong to a companion roadmap", and *Downstream consumers* (line 940) says "A companion roadmap on matrix-variate distributions and latent roots uses" §3.2 and §6.1. No roadmap on main and no open roadmap pull request has that subject: a search of all of them for "latent roots" finds only the six roadmaps of this family, each naming it as outside itself (HypergeometricFunctionsOfMatrixArgument: "a subject outside this roadmap"). Say the same here: "are outside this roadmap; no roadmap states them", and "Work on matrix-variate distributions and latent roots can use …".

## C03 — The description calls the eight prose targets headlines; the README and the module docstring call them corollaries and comparisons

The description says "Eight further headlines are prose targets". Since the last revision the *Coverage* convention and the docstring of `Suggested.lean` list the same eight as "corollaries and comparisons", each with the reason it is prose, and every theorem of the Summary is stated in Lean. A reader of the description counts 32 headlines of which 8 are unstated. The text that would be right: "Eight corollaries and comparisons are prose targets". In the same paragraph, "further sections of SpecialFunctionsConfluent are cited in `m = 1` Checks only" would read "for `m = 1` comparisons only": §3.3, §5.2 and §5.1 are cited in the statements of §5.2, §6.2 and §6.3.

## N01 — One line of the route of §4.1 runs to 156 characters

Line 442, where the link to JackIntegralTransforms was added, is not wrapped like the rest of the file.

## Verified sound

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 1.1 Euler integral (`analyticOnNhd_gaussEuler`) | `m = 0`; lower bound of the last factor; supplier instance | `m = 0`: 1 = 1. `I − U^(1/2)XU^(1/2) = (I−U) + U^(1/2)(I−X)U^(1/2) ≥ min(1, μ)I`; `Re c > 2r` so `c` admissible | holds |
| 1.2 Pfaff, Euler of the integral | scalar forms; Euler route exponents | `−X(I−X)⁻¹ = I − (I−X)⁻¹ < I`; `−a + (c−b) = c−a−b`; each exchange keeps both Euler parameters in range | holds |
| 2.1 Gauss sum (`hasSum_gauss_one`) | `a = −2`, `(b, c) = (0.7, 1.9+0.4i)`, ℂ, `m = 2`; README quotients | terminating series `0.0843945065 + 0.1206020850i` = Gamma quotient; `−144.2293217980` (ℝ), `−21.5531794918` (ℂ), `0.9206935455 − 0.0537637083i` | holds |
| 2.1 necessity; remark on the degree parts | one-row terms; `a = b = c = 3`, `m = 2`, `k = 7`; pole case | `C_(k)(I) = (mθ)_k/(θ)_k`, order `k^(a+b−c−1+r)`; degree part `792 = (6)₇/7!`; positivity: `a, b > r`, `c > 2r` | holds |
| 2.2 limit, large negative argument | domination both signs of `Re a`; `(0.7, 3, 5)` ℝ; poles | `Δ(I−U) ≤ Δ(I−U^(1/2)XU^(1/2)) ≤ 1`; quotient `2.7448397`; a pole of `Γ_m(c−a)` forces `Re(c−a−b) < 0`, excluded | holds |
| 3.1 Pfaff, Euler of the series | ℂ, `m = 2`, `(0.7+0.2i, −0.3, 0.8)`, `x = (0.3, −0.2)` | all three `0.9475224712 − 0.0042999756i`; `b` unchanged `1.1723299 + 0.0660257i`; `ρ < 1/2` gives `(−1, 1/3)` | holds |
| 3.1 uniform convergence | factor bounds | `|a − θi + j| ≤ α + 2r − θi + j` iff `2θi ≤ 2r`; `[c′]_κ ≥ ∏κᵢ! ≥ k!/m^k` | holds |
| 3.2 Kummer (`pfq_kummer`) | ℂ, `m = 2`, `(0.6+0.3i, 0.3)`, `X = diag(1.2, −0.7)` | both sides `2.7917935066 + 2.2219317306i`; with `a` unchanged `0.9198 + 0.6254i`; `tr(X − (I−U)X) = tr(UX)` | holds |
| 4.1 analyticity | `m = 0, 1`; `p = q + 1` | scalar series analytic on `(−1, 1)`; domination by the series at `diag(|z|)` | holds |
| 4.2 Gauss system | ℂ, `m = 2`, `(0.7, 1.3, 2.1)`, `x = (0.3, −0.2)`; step 5 by hand; third identity of step 3 | residual `−1.4·10⁻¹⁰` (finite differences); without `+1`: `0.18035`; cone entry minus radial equation = 0; `(∂/∂x)²Δ^s` at `I`: `s(s−h)` both ways | holds |
| 4.2 uniqueness | `m = 1` base; restriction; descent; sum of operators at `m = 1, 2` | `x^k ↦ k(k−1+c)x^(k−1)`; `c − r + θ = c − θ(m−2)`; sum injective at `m = 1`, kernel of dimension 1 on degree 2 at `m = 2` | theorem holds; remark needs `m ≥ 2` (C01) |
| 4.3 confluent system | ℂ, `m = 2`, `(0.6, 1.7)`, `x = (1.2, −0.7)` | residual `−1.3·10⁻⁹`; with `c` for `c − r`: `0.780`; confluence instance `p = q = 1` | holds |
| 5.1 convergence, two values | `c = a + h`; `X = 0`, `m = 2`, `a = 1.7`, `c = 0.2` | `1.3^(−3.4) = 0.4098`; `Γ_m(h−c)/Γ_m(a+h−c)` = `0.3930001906` (ℝ), `0.2454454227` (ℂ) | holds |
| 5.2 transformation | scalar form; exponents | `U(a, c, x) = x^(1−c) U(a−c+1, 2−c, x)`; `Re(a+h−c) > r` is the range of the right side | holds |
| 5.3 confluence, system | `m = 1` substitution; change of variable | `s^(b−1)(1+s)^(a−c)(1+cs/x)^(−a)`, then `c^(−b)`; `y(1−y)∂_y = (x−c)∂_x`; `h − r = 1` | holds |
| 6.1 truncation bound | ℂ, `m = 2`, `X = diag(1.5, 0.5)`, `(1.3, 3.1)`; `m = 0` | tails `1.440698, 0.601988, 0.197245, 0.012494, 0.000468`; bounds `14.778112 … 0.187659`; `m = 0`: 0 ≤ 0 | holds |
| 6.2 rays | constants, `(1.6, 3.9)`; control | `14.538537`, `18.585331` (ℝ); `9.248259`, `7.277649` (ℂ); `13.6109/40^1.6 = 0.0372` | holds |
| 6.3 expansion | `X = I`, `m = 2`, `(1.8, 0.9)`; `m = 1` | degree 1: `−8.64`, `−10.44`, scalar `−6.84`; degree 2: `61.95` (ℝ), `89.4708` (ℂ); degree 3: `−765.3522` (ℂ); `m = 1`: `−0.0648` | holds |
| 7.1 root (`saddleRoot_spec`) | `x = −7, 0, 2.5, 30`; radicand identity | `0.142857`, `0.419355`, `0.611027`, `0.942637`; sum with mirrored root `1.0`; `(c−x)² + 4ax = (x+2a−c)² + 4a(c−a)` | holds |
| 7.2 Butler–Wood (`butlerWood_kummer`) | `m = 0`; `x = (2.5)`, `(1.2, −0.7)`, `(3, 0.5, −2)` | `3.4059442537`, `1.3129975191`, `2.8814725735` on both sides; printed form `1.3129975191`; `L(0)`: `0.139788`, `0.022491` | holds |

Earlier findings and corrections at this head:

| earlier remark | passage at this head | status |
| --- | --- | --- |
| R01, single operators in §4.2 | "A single `L₋⁽ⁱ⁾` has, on symmetric polynomials, the same kernel as the stacked map" (line 558) | repaired (see C01 for the sum) |
| R02, growth rate in §2.1 | "the one-row terms … are of order `k^(a + b − c − 1 + r)`"; "`(6)_k/k!` … of order `k⁵`" (lines 224–228) | repaired |
| C01, citation of §1.4 | "SpecialFunctionsConfluent §3.3" (line 694) | repaired |
| C02, pointers to scripts | none left | repaired |
| C03, injectivity of the Laplace transform | "the uniqueness theorem of GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1" (line 503), in the *Needs* line | repaired |
| C04, prose targets | listed with reasons in *Coverage* and the docstring | repaired |
| N01–N03 | trailing section gone; filter form of dominated convergence; paragraph on §3.1 | repaired |

Supplier citations (the roadmap is new, so every section):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2, §4.1 | yes, open head | yes | integrability is part of §3.2; holomorphic logarithm on the tube |
| 1.1 | ZonalPolynomialsOfMatrixArgument §5.3 | yes, open head | yes | `I ± X` in the cone |
| 1.1 | HypergeometricFunctionsOfMatrixArgument §4.2 | yes, open head | yes | `A = {a}`, `B = ∅` |
| 1.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §1.2 | yes, open head | yes | positive semidefinite factors |
| 2.1 | ZonalPolynomialsOfMatrixArgument §5.3, §5.5 | yes, open head | yes | |
| 2.1, 2.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2 | yes, open head | yes | |
| 3.1 | ZonalPolynomialsOfMatrixArgument §3.3, §4.2 | yes, open head | yes | bound on `Φ_κ`; trace normalization |
| 3.1 | HypergeometricFunctionsOfMatrixArgument §1.3, §2.1 | yes, open head | yes | |
| 3.2 | HypergeometricFunctionsOfMatrixArgument §2.2, §4.2 | yes, open head | yes | `₀F₀ = exp(tr ·)` |
| 4.1 | JackIntegralTransforms §1.1a | yes, main | yes | nonnegative monomial coefficients, `α > 0` |
| 4.1 | ZonalPolynomialsOfMatrixArgument §4.1; HypergeometricFunctionsOfMatrixArgument §2.1, §2.3 | yes, open heads | yes | |
| 4.2 | HypergeometricFunctionsOfMatrixArgument §2.1, §2.2, §4.1 | yes, open head | yes | §4.1 at `p < q` and at `p = q` with `0 ≤ Y`, `S − Y > 0` |
| 4.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1, §4.1 | yes, open head | yes | uniqueness of the transform |
| 4.3 | HypergeometricFunctionsOfMatrixArgument §4.4 | yes, open head | yes | upper confluence, `p ≤ q` |
| 5.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1, §3.3, §4.3 | yes, open head | yes | |
| 5.1 | SpecialFunctionsConfluent §2.1 | yes, main | yes | Laplace integral of `U`, `Re a > 0` |
| 5.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2, §4.3; SpecialFunctionsConfluent §3.3 | yes | yes | |
| 5.3 | GammaBetaAndLaplaceIntegralsOnMatrixCones §1.2, §2.2 | yes, open head | yes | |
| 6.1 | ZonalPolynomialsOfMatrixArgument §4.2, §5.5; HypergeometricFunctionsOfMatrixArgument §2.2 | yes, open heads | yes | |
| 6.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3; SpecialFunctionsConfluent §5.2 | yes | yes | |
| 6.3 | GammaBetaAndLaplaceIntegralsOnMatrixCones §1.2, §2.2, §3.1; ZonalPolynomialsOfMatrixArgument §5.3, §5.4; SpecialFunctionsConfluent §5.1 | yes | yes | |
| Checks of 1.1–3.1 | SpecialFunctionsHypergeometric §1.1, §4.2, §5.1 | yes, main | yes | |

Downstream use: Kummer's transformation of `₁F₁` (consumer BesselFunctionsOfMatrixArgumentAndHankelTransforms §5), 4 clauses: series → HypergeometricFunctionsOfMatrixArgument Conventions (`pfq`); admissible `c` → its §1.1; every self-adjoint `X` → its §2.1; identity → §3.2 (`pfq_kummer`).

Downstream use: the confluent system (consumer BesselFunctionsOfMatrixArgumentAndHankelTransforms §1.2), 4 clauses: eigenvalue function → §4.1 (`eigFun`); operator → Conventions (`kummerOp`, `coordDeriv`, which the consumer's Lean file copies with the same body); admissible `c` → supplier §1.1; equation at injective `x` → §4.3 (`kummer_system`).

Downstream use: Gauss sum at `I` (Summary), 4 clauses: series at `I` → supplier Conventions; threshold `Re(c − a − b) > θ(m − 1)` → §2.1; value → `coneGamma`; divergence below the threshold → §2.1 (`not_summable_gauss_one`).

- Source locators checked against the text: 0 of about 40 (Faraut–Korányi 17, Muirhead 17, Butler–Wood 4, Herz 2); no source is readable.
- Library declarations opened at the pins: `TauCeti.selfAdjointDiagonal` (`TauCeti/Analysis/Matrix/SelfAdjoint.lean`), `TauCeti.haarProb`, `Complex.kummerU`, and the Mathlib lemmas of the *Needs* lines (the 14 `#check` lines elaborate); no matrix-argument hypergeometric object in either library.
- Cross-roadmap citations resolved: the rows above (three suppliers at their open heads, three roadmaps on main); the 35 copied definitions occur verbatim in the suppliers' Lean files at their heads.
- Elaboration: `Suggested.lean` elaborates with 24 `sorry` warnings and nothing else; one-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the Layer 7 definitions) closes none of the 24; `#check @name` for all 68 declarations, no binder lost.
- Automatic checks: all passed; dependency check `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`, no UPWARD or CYCLE line; nothing changed outside the folder.
- Numerics recomputed in pure Python, complex field by Schur functions: §2.1, §3.1, §3.2, §4.2, §4.3, §6.1, and the Gamma quotients and Butler–Wood values of §2.2, §5.1, §6.2, §6.3, §7; all agree with the README to the digits printed.

Overlap check: read BesselFunctionsOfMatrixArgumentAndHankelTransforms, HypergeometricFunctionsOfMatrixArgument, ZonalPolynomialsOfMatrixArgument, GammaBetaAndLaplaceIntegralsOnMatrixCones, RieszDistributionsAndFractionalIntegralsOnMatrixCones, SpecialFunctionsHypergeometric, SpecialFunctionsConfluent; nothing shared (HypergeometricFunctionsOfMatrixArgument hands the transformations, the Gauss sum at `I`, the second kind and the radial systems to this roadmap and keeps the terminating Gauss sum; the Bessel roadmap owns the radial Bessel system and derives it from §4.3 here, while the Bessel system on the whole carrier is an unnamed step of the route of §4.2 and a target of neither). Ownership was checked against the open roadmaps through the search of their heads.

Source independence: 0 passages compared with 0 sources, since none of the four could be read; largest share Faraut–Korányi and Muirhead, 17 each of about 40 locators; contents not compared with either text. By the README's own locators no layer sequence follows one source: Layers 1–2 use Faraut–Korányi §XV.3, Layer 3 Muirhead §7.4, Layer 4 both, Layer 5 Muirhead §10.6, Layer 7 Butler–Wood.

Research link: the targets are the matrix-argument `₂F₁`, `₁F₁` and `Ψ` of Herz (1955), Muirhead (1982) and Faraut–Korányi (1994), and the Laplace approximation of Butler–Wood (2002), used for laws of latent roots; rests on the README's references and Downstream consumers.

## Not verifiable

- Faraut–Korányi, *Analysis on Symmetric Cones* (Propositions XV.3.2–XV.3.5, Theorems XV.2.6, XV.3.9, XV.3.13, Lemmas XV.3.10–XV.3.12, pp. 330–340): the publisher's page refuses access; no legal copy found.
- The two defects the README reports in Faraut–Korányi (the missing `+1` in Theorem XV.3.13; `‖z‖ → ∞` in Proposition XV.3.5 (ii)): the README's corrected statements were checked, the printed text was not.
- Muirhead, *Aspects of Multivariate Statistical Theory* (Theorems 7.4.2, 7.4.3, 7.5.5, 7.5.6, Lemma 10.6.4, Theorem 10.6.5, pp. 264–277, 472–473): the publisher's page refuses access.
- Herz 1955, (2.8)–(2.9), p. 488: JSTOR, not readable.
- Butler–Wood 2002, §4.1 (7)–(8), §4.2 (9)–(10), (15)–(18), pp. 1162–1163: the Project Euclid page gives no text.
- The Checks that need quadrature over the cone or the interval (§1.1, §5.1–§5.3 at `m = 2`, §6.2 at finite `t`) and the real-field series values were not recomputed.

## Source issues

- none

## For the human reviewers

- Not tested: Faraut–Korányi and Muirhead share the largest part of the locators (17 each of about 40); neither they nor Herz nor Butler–Wood could be read, so wording and arrangement were compared with no source.
- Licence: the README's "Prior formalization" names two public Lean projects of the pull request's author (lean-SFMAT, lean-DLMF, Apache 2.0) that state these targets; their files were not compared with `Suggested.lean`.
- Scope: Layer 7 defines the Butler–Wood approximation and proves calibration and Kummer symmetry only; the README says "No error bound is claimed" (§7.2). Its source is *Annals of Statistics* 30 (2002).
