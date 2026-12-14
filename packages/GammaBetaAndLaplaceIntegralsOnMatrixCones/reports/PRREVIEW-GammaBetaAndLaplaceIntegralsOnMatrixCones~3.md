# Review of GammaBetaAndLaplaceIntegralsOnMatrixCones (pull request #5488 at 96ddb76)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 43 lines changed since `5d4632e`, and the changes are correct. The small correction and the two format notes of the previous review are repaired, the new consumer BesselFunctionsOfMatrixArgumentAndHankelTransforms cites exactly the sections the README and the description name, and the reworded comparison of 4.3 with StandardDistributions §6.3 agrees with that section and with Tau Ceti at the pin. There are no findings, no small corrections and no format notes; one question for the author is carried over, and the three points for the human reviewers stand as before.

## Questions for the author

- 1.1 cites Faraut–Korányi, Proposition III.4.2 (i), for both `det(P(x) y) = det(x)² det(y)` and `Det P(x) = (det x)^(2n/r)`. Are these the two separate items (i) and (ii) of that proposition? I could not read the book, so I could not check which item is which. (Carried from the two previous rounds; the locators are unchanged.)

## Previous findings

The previous review, of `5d4632e`, had no finding (R); its small correction and format notes, at this head:

- C01 — repaired: the route of 4.3 now reads "the scaled gamma integral of StandardDistributions §6.3, against the same measure, whose weight `exp(−tr(R⁻¹ A))` and value `Δ(R)^a Γ_m(a)` are the case `S = R⁻¹`".
- N01 — repaired: 1.1 now reads "extends EuclideanJordanAlgebras Layer 6; that roadmap's §§2.4, 3.1, 6.1 and 6.2 supply every input".
- N02 — repaired: Conventions reads "`integral_vectorBeta` states integrability as a conjunct, and `integrable_vectorPower_iff` characterizes it"; the docstring of `etr` reads "`etr X` is `exp(−tr X)` (Muirhead writes `etr(−X)` for this)".

No repair introduced a new problem.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 4.3 `laplace_detPow` at `T = 0`, `𝕜 = ℝ`, real `a`, against the reworded comparison with StandardDistributions §6.3 | `m = 1`, `R > 0`; `m = 2`, `a = 2`, `R = diag(2, 3)`; exponent of the integrand; the measure | `∫ x^(a−1) e^(−x/R) dx = R^a Γ(a) = Γ(a) S^(−a)` at `S = 1/R`; `Γ_2(2) = π/2`, `Δ(R)² Γ_2(2) = 36·π/2 = 56.549`, `Γ_2(2) Δ(S)^(−2) = 56.549`; `a − (p+1)/2 = a − h`; both `symmetricLebesgue` | holds | none |
| `etr` (docstring changed, body unchanged) | `X = I`, `m = 2`; `X = 0` | body `exp(−Re tr X)`: `e^(−2)`, `1`; docstring and Conventions say `exp(−tr X)` | agree | none |
| Conventions, "Junk values" (reworded) | `integral_vectorBeta`; `integrable_vectorPower_iff` | first is a conjunction `IntegrableOn ∧ integral = …`; second is an `↔` in the elaborated types | agree | none |

The rows of the previous review for the untouched statements stand as in that review, of `5d4632e`: the diff changes no statement and no Lean signature (two docstring lines only).

- Changed passages read in full: Summary (the consumer sentence), Conventions (Junk values, Coverage), 1.1 (placement paragraph), 4.3 (last sentence of the route), Downstream consumers (two bullets), Scope and ownership (one bullet), the module docstring and the docstring of `etr` in `Suggested.lean`.
- Library declarations opened at the pin: Tau Ceti `Matrix.PosDef.integral_det_rpow_mul_exp_neg_trace_inv_mul` (`TauCeti/Analysis/SpecialFunctions/MultivariateGamma/Integral.lean`): integrand `det A ^ (a − (p+1)/2) · exp(−tr(T⁻¹ A))` against `symmetricLebesgue p`, value `(det T)^a` times the unscaled integral, as the new sentence of 4.3 says.
- Cross-roadmap citations resolved: StandardDistributions §6.3 on main (names that declaration as the companion with a positive-definite scale); EuclideanJordanAlgebras §§2.4, 3.1, 6.1, 6.2 on main (3.1 in Layer 3, 6.1 and 6.2 in Layer 6); BesselFunctionsOfMatrixArgumentAndHankelTransforms at its open head: its `*Needs:*` lines and its supplier contract cite §§2.2, 3.1, 3.5, 4.1, 4.3 of this roadmap and no other section, as the new bullet of Downstream consumers and the description say. Its scope section disclaims the gamma integral, polar coordinates and Laplace transforms of the cone.
- Source locators: the changed passages add or change none. The seeded sample falls in the changed text only at 4.3, whose changed sentence cites a supplier, not a source.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder against its merge base.
- Elaboration: `Suggested.lean` gives 27 `sorry` warnings and no error, as before.
- Pull request text against the head: the description names the fifth consumer with its sections; 29 headlines, 30 Lean statements, 27 `sorry`, three proved targets and two sanity checks, the pins and the supplier sections agree with the files.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EuclideanJordanAlgebras §2.4 | yes | yes | `det` as product of eigenvalues |
| 1.1 | EuclideanJordanAlgebras §3.1 | yes | yes | quadratic representation, fundamental formula |
| 1.1 | EuclideanJordanAlgebras §6.1 | yes | yes | simple decomposition |
| 1.1 | EuclideanJordanAlgebras §6.2 | yes | yes | Peirce constant |
| 4.3 | StandardDistributions §6.3 | yes | yes | scaled gamma integral, weight `exp(−tr(S⁻¹ A))`, same measure |
| Summary, Downstream consumers, Scope and ownership | BesselFunctionsOfMatrixArgumentAndHankelTransforms | yes (open pull request adding it) | yes | a consumer, not a supplier; cites §§2.2, 3.1, 3.5, 4.1, 4.3 |

Overlap check: read BesselFunctionsOfMatrixArgumentAndHankelTransforms (open; new since the previous review) and, as in the previous review, RieszDistributionsAndFractionalIntegralsOnMatrixCones, ZonalPolynomialsOfMatrixArgument, GaussAndConfluentFunctionsOfMatrixArgument, HypergeometricFunctionsOfMatrixArgument (open) and EuclideanJordanAlgebras (main); nothing shared. The Bessel roadmap copies this roadmap's definitions into its own namespace and cites its sections as a supplier.

Source independence: changed passages only; 3 passages compared with 0 sources (the changed text cites no source at a locator and none of the cited books is readable), none shared; largest share Faraut–Korányi, 10 of 52 locators; contents not compared again (the diff adds, removes and reorders no layer), and neither its text nor its table of contents could be read.

Research link: The gamma, beta and Laplace integrals of Layers 3 and 4 are those of Gindikin (1964) and Faraut–Korányi (1994) on homogeneous and symmetric cones and of Herz (1955) for Bessel functions of matrix argument; README sources and Gindikin, Theorems 2.1 and 2.2.

## Not verifiable

- Faraut–Korányi, Muirhead, Gupta–Nagar, Chikuse, Terras, Herz and Mathai–Provost–Haubold: as in the previous review, no legal copy could be read; the change touches none of their locators.
- That Muirhead writes `etr(−X)` for `exp(−tr X)` (Conventions and the docstring of `etr`): the book could not be read.

## Source issues

- none

## For the human reviewers

- **Licence.** `README.md` ("Prior formalization") credits lean-SFMAT and lean-DLMF (Apache 2.0, under the pull request author's account). `charpoly_sqrtConj_swap` has the same name and statement shape as in `SFMAT/Cone/Products.lean` at `2e824fb`.
- **Not tested.** Faraut–Korányi has the largest share of locators (10 of 52); its text and table of contents could not be read, so wording and arrangement were not checked against it.
- **Not tested.** Of 52 source locators, only the 4 into Gindikin's article were read (in the previous rounds); the other seven sources are paywalled or were not fetched.
