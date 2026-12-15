# Review of BesselFunctionsOfMatrixArgumentAndHankelTransforms (pull request #6102 at ea877fa)

**Verdict:** accepted

**Summary.** Accepted: this head applies the small correction and both format notes of the previous review, and the changed passages state nothing false. The scalar case of `𝓘_b` is now stated for complex `b` with `Complex.besselI`, and its new Check was recomputed. There is one small correction, on the sentence added to the route of 5.4, and no format note; nothing blocks. As before, none of the four sources could be read legally, which is left to the human reviewers.

## C01 — The sentence added to the route of 5.4 integrates a bound whose constant depends on `X`

The route now says that the left side transforms term by term on `S > I` because "the domination below bounds the sum of the integrals of the norms" (5.4, lines 621–622). The domination below is `|L^b_κ(X)| ≤ C etr(X) [b]_κ (1 − ε)^(−mb−|κ|)` "with `C = C(X, ε)`" at fixed `X`; to bound `Σ_κ ∫ etr(−S X) |L^b_κ(X)| |C_κ(Z)|/|κ|! R_b(dX)` one needs the growth of `C` in `X`, which the route does not give, so an implementer cannot apply `MeasureTheory.integral_tsum_of_summable_integral_norm` from what is written.

From the kernel bound of 4.1, `c √(‖X‖ tr Y) ≤ ε tr Y + c² ‖X‖/(4ε)`, so `C(X, ε) ≤ etr((c²/4ε) X)`, and the integral against `etr(−S X) etr(X)` is finite for `S > (1 + c²/(4ε)) I`, not for every `S > I` (at `m = 1`, `c = 2`: `s > 1 + 1/ε`). The statement is unaffected: the supplier's uniqueness needs the transforms at every `S > 0` after a translation, and any translation serves. The smallest change: give `C(X, ε) = etr(c² X/(4ε))`, take the transforms on `S > c₁ I` with `c₁ = 1 + c²/(4ε)`, and multiply both sides by `etr(−c₁ X)` before the uniqueness step.

## Previous findings

- C01 (scalar `𝓘_b` for real `b` only) — repaired: "for `m = 1`, `x > 0` and complex `b` not in `{0, −1, −2, …}`, `𝒥_b(x) = Γ(b) x^((1−b)/2) J_(b−1)(2√x)` and `𝓘_b(x) = Γ(b) x^((1−b)/2) I_(b−1)(2√x)`"; route, *Needs*, contract and Lean name `Complex.besselI`.
- N01 (three Tau Ceti names without code font) — repaired: `Complex.besselI`, `Complex.positiveAxisBesselK` and `Polynomial.laguerre` are in code font in 1.1, 3.1, 5.1 and the contract, and each is pinned by a `#check` in `Suggested.lean`.
- N02 (Mathlib contract against the *Needs* lines) — repaired: the contract gives term-by-term integration for 5.4 and Fubini for 3.2, 4.1, 5.1, 5.5; each of those *Needs* lines names the lemma, and 5.1 lists `Polynomial.laguerre`.

## Verified sound

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 1.1 scalar case, complex `b` (changed) | `b = 1.7 + 0.6i`, `x = 2.3`: series against `Γ(b) x^((1−b)/2)` times the pinned `Complex.besselI (b − 1) (2√x)`; real `b = 1.7` | `2.744124799498 − 0.787678636207i` both ways; `(√x)^(b−1) x^((1−b)/2) = 1` for `x > 0`; `3.06445482647`, `0.117401510779` | holds |
| 3.1 scalar case (code font only) | pinned kernel of `Complex.positiveAxisBesselK` | `½ ∫₀^∞ e^(−c(u+1/u)/2) u^ν du/u`, as the route says, at `c = 2√x` | holds |
| 5.1 scalar case (`Polynomial.laguerre` now in *Needs*) | coefficient of `x^j` both sides, `α = b − 1` | `(−1)^j k! (b + j)_(k−j)/(j!(k − j)!)` against `k!` times the pinned `(−1)^j (α + j + 1)_(k−j)/((k − j)! j!)` | holds |
| 5.4 route sentence (`hasSum_laguerre_zonal`, changed) | growth of `C(X, ε)`; `m = 1`, `c = 2` | `C ≤ etr(c² X/(4ε))`; summable for `S > (1 + c²/(4ε)) I`; `m = 1`: `s > 1 + 1/ε` | statement holds; C01 |
| 3.2, 4.1, 5.1, 5.5 *Needs* (lemma added) | pinned `MeasureTheory.integral_integral_swap` | needs `Integrable (uncurry f) (μ.prod ν)`, both measures s-finite: the Tonelli bounds of each route supply it | holds |

The rows for the untouched statements stand as in the previous review, of `4c6ec76`.

Supplier citations of the changed sections, resolved at the suppliers' present heads and on main:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HypergeometricFunctionsOfMatrixArgument §2.1 | yes | yes | absolute convergence for admissible `B` in the region |
| 1.1 | HypergeometricFunctionsOfMatrixArgument §2.3 | yes | yes | rank one, no lower parameter a nonpositive integer, `p ≤ q` |
| 1.1 | GaussAndConfluentFunctionsOfMatrixArgument §4.1 | yes | yes | real-analytic on `ℝ^m` for `p ≤ q` |
| 3.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 | yes (main) | yes | congruence and inversion of `d_*X` |
| 3.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 | yes (main) | yes | integrability exactly for `Re sⱼ > θ(j − 1)` |
| 4.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes (main) | yes | uniqueness from transforms at every `S > 0` |
| 4.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3 | yes (main) | yes | `Γ_m(s) Δ_s(S⁻¹)` at real points |
| 4.1 | HypergeometricFunctionsOfMatrixArgument §2.1 | yes | yes | |
| 4.1 | ZonalPolynomialsOfMatrixArgument §3.3 | yes | yes | `\|Φ_κ(X)\| ≤ c^\|κ\|` |
| 4.1 | ZonalPolynomialsOfMatrixArgument §4.4 | yes | yes | positive semidefinite `X`, `Y` |
| 5.1 | ZonalPolynomialsOfMatrixArgument §5.2 | yes | yes | uniqueness, `c₀ = 1`, top degree |
| 5.1 | ZonalPolynomialsOfMatrixArgument §5.4 | yes | yes | every self-adjoint free argument |
| 5.1 | HypergeometricFunctionsOfMatrixArgument §4.1 | yes | yes | case `p < q` |
| 5.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes (main) | yes | |
| 5.4 | ZonalPolynomialsOfMatrixArgument §3.3 | yes | yes | |
| 5.4 | ZonalPolynomialsOfMatrixArgument §4.2 | yes | yes | `C_κ ≥ 0` on positive semidefinite matrices |
| 5.4 | ZonalPolynomialsOfMatrixArgument §5.1 | yes | yes | semidefinite `X`, self-adjoint `Y` |
| 5.4 | ZonalPolynomialsOfMatrixArgument §5.3 | yes | yes | `I ± X` in the cone, absolute convergence |
| 5.4 | ZonalPolynomialsOfMatrixArgument §5.4 | yes | yes | |
| 5.4 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes (main) | yes | every `S > 0`: see C01 for the translation |
| 5.4 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3 | yes (main) | yes | |
| 5.5 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes (main) | yes | |

- Source locators checked against the text: 0; the change adds or alters no locator, and none of the four texts can be read.
- Library declarations opened at the pins: 6 (`Complex.besselI` in `TauCeti/Analysis/SpecialFunctions/Bessel/ComplexI.lean`; `Complex.positiveAxisBesselK` in `TauCeti/Analysis/SpecialFunctions/Bessel/PositiveAxisK.lean`; `Polynomial.laguerre` in `TauCeti/RingTheory/Polynomial/Laguerre/Basic.lean`; `Complex.besselJ` in `Mathlib/Analysis/SpecialFunctions/Bessel.lean`; `MeasureTheory.integral_integral_swap` in `Mathlib/MeasureTheory/Integral/Prod.lean`; `MeasureTheory.integral_tsum_of_summable_integral_norm` by its elaborated type).
- Cross-roadmap citations resolved: 22 rows above, all found. GammaBetaAndLaplaceIntegralsOnMatrixCones is now on main, and the branch's copy of its README equals main's; the new link in the contract heading resolves to it.
- Automatic checks: all passed. Nothing changes outside the folder against the merge base (the branch merged main). Dependency check: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with 18 `sorry` warnings and no other message; the three new imports resolve and the four added `#check` lines print their types. No statement changed, so the padding probe of the previous review stands.
- Pull request text: read against this head. It names the complex-order modified Bessel function, the second kind and the Laguerre polynomials as checked by name in `Suggested.lean`, lists GammaBetaAndLaplaceIntegralsOnMatrixCones under the suppliers on main, and gives the pins of the manifest; no sentence is contradicted.

Overlap check: read GammaBetaAndLaplaceIntegralsOnMatrixCones, GaussAndConfluentFunctionsOfMatrixArgument, ZonalPolynomialsOfMatrixArgument, HypergeometricFunctionsOfMatrixArgument, MatrixVariateDistributionsAndLatentRoots, RieszDistributionsAndFractionalIntegralsOnMatrixCones, SpecialFunctionsBessel, SpecialFunctionsConfluent; nothing shared (the change moves no ownership; no open pull request changes this folder or drops an id it cites).

Source independence: changed passages only; 0 passages compared with 0 sources, since none of the four texts could be read and the change adds no locator and no passage drawn from a source; largest share Faraut–Korányi, 21 of 43 locators; contents not compared again (the diff adds, removes and reorders no layer).

Research link: the layers state, for both fields, the Bessel functions, Hankel transform and Laguerre polynomials of Herz (1955) and Faraut–Korányi (1994), which Muirhead (1982) uses for noncentral Wishart laws and which Rösler's product formula builds on; this rests on the README's Summary, *Downstream consumers* and *Beyond this roadmap*, not on a text I read.

## Not verifiable

- All 43 locators into Herz (1955), Faraut–Korányi (1994), Muirhead (1982) and Terras (2016): no legal copy was found in the earlier rounds and the sources cache holds none; this round changed none of them.
- The Bessel form of the new complex Check in 1.1 was evaluated through the pinned definition of `Complex.besselI`, not by an independent implementation of `I_ν`.

## Source issues

- none

## For the human reviewers

- **Not tested.** Faraut–Korányi has the largest share of the locators (21 of 43) and could not be read, nor could Herz, Muirhead or Terras: wording and arrangement were not compared with any source.
- **Licence.** *Prior formalization* in the README says the author's projects lean-SFMAT and lean-DLMF (Apache 2.0) state these targets for real symmetric matrices; whether `Suggested.lean` adapts them was not checked.
