# Review of ChebyshevSeriesAndRationalApproximation (pull request #3260 at 849dcd4)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 29 lines changed since adb8026, and both small corrections of the previous review are repaired without a new problem. The route of §6.1 now derives the reduction `E_n(g) ≤ π (n + 1)⁻¹ E_n(g′)` from §6.2 as §6.2 is stated, and the three statements of §§1.3 and 1.4 no longer assume a dimension that the Haar condition implies. There are no findings, no small corrections and no format notes. For the human reviewers the three points of the previous review stand: most cited books could not be read, a reported slip in DeVore–Lorentz could not be checked, and the Lean names follow the author's own public formalisation.

## Previous findings

The previous review (of adb8026) had no findings; its two small corrections are accounted for here.

- C01 — repaired: §6.1 now reads "the reduction E_n(g) ≤ π (n + 1)⁻¹ E_n(g′) … is §6.2 with m = 1 and N = n + 1 applied to u = g − T", and its *Needs:* line names §6.2. Each step recomputed below.
- C02 — repaired: `not_isHaarSpace_of_interior_nonempty`, `inf'_abs_le_infDist_of_isHaarSpace` and `norm_sub_eq_infDist_iff_equioscillates` carry no `FiniteDimensional` instance and no `hdim`; §1.1 says why §§1.3–1.4 drop it and §§1.1, 1.5 keep it.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 new sentence: Haar ⇒ dimension N when K has N distinct points (sample) | N = 0; K with fewer than N points; V = all of `C(K, ℝ)`, K infinite | N = 0: unique v for empty data, V = 0; no injective x, vacuous for every V; two functions agree at N points, not Haar | sound; W, DL unread |
| 1.3 Mairhuber–Curtis without `hdim` | S with interior point, d ≥ 2; N = 1; infinite-dimensional V | S infinite, so N distinct points exist and evaluation is a bijection V → ℝᴺ; N = 1 excluded by `hN` (constants); V = ⊤ not Haar | sound |
| 1.4 de la Vallée Poussin without `hdim` (sample) | constants, f = x on [−1, 1], v = 0.5; a = b | values −1.5, 0.5, least 0.5 ≤ distance 1; `hx` needs n + 2 ≥ 2 distinct points, so a < b or vacuous | sound; DL unread |
| 1.4 alternation without `hdim` (sample) | x², degree ≤ 1; f ∈ V | ±½ at −1, 0, 1, error ½; 0 equioscillates since `hab` gives n + 2 points | sound |
| 6.1 route, reduction from §6.2 | g′ = \|sin θ\| − 2/π, n = 0; k = 1, n = 1; general n | t = c = −0.1366, \|c\| ≤ E₀(g′) = 0.5; Lip(u) = 0.6366 ≤ 1; (π/2)·1/1 = 1.571 = π E₀(g′); (π/2)·5.9348 = 9.32 ≤ 35.22; π/(n + 1) ≤ 5.9348/n | sound |
| 6.2 Favard, as used in 6.1 | m = 1, N = n + 1, B = 2 E_n(g′) | (π/2)·2 E_n(g′)/(n + 1), degree N − 1 = n; E_n(g) = E_n(g − T) as deg T ≤ n | sound |

The rows for the untouched statements stand as in the previous review, of adb8026.

- Source locators checked against the text: 0 new; the changed passages cite Wendland and DeVore–Lorentz (unreadable, below) and Han–Atkinson unchanged.
- Library declarations: no new one cited; the 20 `#check` lines elaborate at the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d).
- Cross-roadmap citations: none added or changed; the new *Needs:* entry is this roadmap's own §6.2, which exists and precedes nothing circularly (§6.2 needs only PolynomialInterpolationAndBestApproximation 4.1).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 48 `sorry` warnings, no error, no other warning. One-tactic probe (`rfl`, `simp`, `simp_all`, `infer_instance`, unfolding `IsHaarSpace`) on the three changed theorems in a scratch copy: none closes.
- Elaborated signatures of the three changed theorems compared with §§1.3–1.4 of the README: they agree; "of dimension N" in the prose is covered by the new sentence of §1.1.
- No change outside the folder; no `set_option`, no sorry'd data. The title and description agree with this head (suppliers, 48 theorems, 31 definitions, pins); the two repairs change nothing they state.

Overlap check: read PolynomialInterpolationAndBestApproximation, RungePhenomenonAndLebesgueConstants, ClassicalApproximationSpaces (main), GaussQuadratureErrorsAndExtrapolation, SplinesAndMultiresolution, ParabolicAndSpectralGalerkinMethods, FastAndNonequispacedFourierTransforms, ZerosOfOrthogonalPolynomials (open, by the overlap lists; the change adds no object and no layer, so the comparison of the previous review stands); nothing shared.

Source independence: changed passages only; 2 passages compared (the sentence added to §1.1 and the route of §6.1), both the roadmap's own derivations with no counterpart read in a source, none shared; largest share T, 37 of 70 locators; arrangement not compared again (no layer added, removed or reordered). Trefethen Chapters 7–27, DeVore–Lorentz, Baker–Graves-Morris, Wendland, Han–Atkinson and Canuto et al. could not be read.

Research link: Layers 3–5 are the convergence theory of Chebyshev projections and interpolants in Trefethen (2013, 2019), used for quadrature and spectral methods; Layers 8–10 are the Padé theory of Baker and Graves-Morris (1996): de Montessus de Ballore and Stieltjes series. Rests on the README's sources and its Downstream consumers.

## Not verifiable

- Wendland (Cambridge) and DeVore–Lorentz (Springer), cited at the changed definition of §1.1 and for the sampled §1.4: paywalled, no legal copy and no restatement in the texts held; the changed passages were checked mathematically only.
- Han–Atkinson (Springer), Theorem 3.7.1 at the changed route of §6.1: paywalled; the route is the README's own and was recomputed.
- As in the previous review: Trefethen Chapters 7–27, Baker–Graves-Morris and Canuto–Hussaini–Quarteroni–Zang could not be read.

Automatic checks set aside as false positives: the choice in the body of `pade` is among Padé pairs, all of which give the same quotient by §8.2, and the docstring says so; the closing section of `Suggested.lean` holds only `#check` lines that pin library declarations, which is their permitted use.

## Source issues

- none

## For the human reviewers

- Licence: the README's "Prior formalization" says most Lean names follow `NASC/Approximation.lean` of the public repository lean-NASC (commit 92a6dba, Apache-2.0, by the pull request's author); the repository was not opened in this review.
- Not tested: Trefethen holds 37 of 70 locators; only Chapters 3, 4, 6 and the chapter list were read. DeVore–Lorentz, Baker–Graves-Morris, Wendland, Han–Atkinson and Canuto et al. were unreadable, so wording and arrangement were not compared with them.
- Not tested: README §4.3 and the description report that DeVore–Lorentz, Ch. 9, (5.9) states an equality where only an inequality holds; the mathematics of the README's version was recomputed, the source was not read.
