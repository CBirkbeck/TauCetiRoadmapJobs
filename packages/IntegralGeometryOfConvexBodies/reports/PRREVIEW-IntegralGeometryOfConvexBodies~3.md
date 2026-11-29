# Review of IntegralGeometryOfConvexBodies (pull request #3227 at c9b855f)

**Verdict:** accepted

**Summary.** Accepted: the four findings of the previous review (the constant of Cauchy's surface area formula, the two false Checks, the second owner of the mean width) are repaired, and a fresh recomputation of every statement on degenerate cases found no false one; `Suggested.lean` elaborates with `sorry` as its only warning and the dependency check is clean. There are two small corrections and two format notes, none blocking. None of the four cited books could be read legally, so the locators, the wording and the arrangement are unchecked against them; the statements of Hadwiger's theorem, Crofton's, Kubota's and the principal kinematic formula and the Steiner normalization were compared instead with two independent texts. That, and the reuse of the author's own public formalization, are left to the human reviewers.

## C01 — The Summary's monotone form of Hadwiger's theorem omits `φ(∅) = 0`, which the README's own negative control shows is needed

The Summary (lines 8–10) says that a continuous, motion-invariant, additive functional is a combination of the intrinsic volumes "with nonnegative coefficients when it is increasing". With additivity as 2.1 defines it (no condition at `∅`), the third Check of 3.3 is a counterexample: the functional `-1` on nonempty sets and `-2` on `∅` is increasing, motion invariant and additive, and is `-V_0` on nonempty bodies. The target `hadwiger_monotone` carries the hypothesis `φ(∅) = 0`; the Summary reads correctly only for a reader who takes "additive" to include it, as some of the literature does. Adding "and vanishes on the empty set" after "increasing" makes the sentence agree with 3.3.

## C02 — The description lists SpecialFunctionsHigherSpheres and MeanWidthAndCauchyFormulas as suppliers in open pull requests; both are on main

The description has "Suppliers, open PRs: #2931 SpecialFunctionsHigherSpheres §4.3 … #3189 MeanWidthAndCauchyFormulas §1.1 …". Both roadmaps are now on the main branch, with the cited sections in place (SpecialFunctionsHigherSpheres §4.3 Funk–Hecke, §2.2 the Hilbert sum, §1.2 the sphere measure; MeanWidthAndCauchyFormulas §1.1, §1.2, §3.1, whose three definitions the local copies match word for word). The text that would be right: move the two bullets under "Suppliers, on main" and drop the heading "Suppliers, open PRs".

## N01 — `convexRingIndex` is declared in `Suggested.lean` and no statement there uses it

The definition (line 269) serves only the second Check of 2.3. It could stay in the README as prose, or `eulerChar_spec` could say something about it.

## N02 — "No roadmap on main or in an open pull request consumes this one" dates the text

The first sentence of "Downstream consumers" (line 674) describes the state of the repository on one day. The list of intended consumers that follows says what is needed without it.

## Earlier findings

- R01 (Cauchy's constant): repaired. 5.3 now has `V_{d-1}(K) = (1/(2 κ_{d-1})) ∫ λ_{d-1}(K | u^⊥) σ(du)`; on `B³` it gives `(1/(2π)) · 4π · π = 2π = V_2`, on the cube `3 = V_2`.
- R02 (Check of 1.1): repaired. The Check now uses `c^1_0 c^1_2 = 2/π` and keeps `c^1_1 c^1_2 = 1/π` as a negative control.
- R03 (eight squares): repaired. The Check now reads `8 - 12 + 4 = 0` with the four point contacts and four triples.
- R04 (two owners of the mean width): repaired. 5.3 takes `meanWidth` from MeanWidthAndCauchyFormulas §3.1 with a local copy; the Scope section states the boundary; that roadmap lists Kubota and Cauchy for `d ≥ 3` as not treated.
- C01–C04, N01, N02: all addressed (the volume clause is proved for every set and marked a sanity check; `uniformSphere` is the image of Tau Ceti's uniform law; the three unfiled roadmaps are no longer named; evenness is dropped with the reason; the Checks of 5.4 are exact instances; the docstrings spell the constant as a product).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 constants | `j ≤ 4`; `(r,s) = (1,0), (2,1), (2,3), (1,2)` | `κ = 1, 2, π, 4π/3, π²/2`; `r! κ_r = 2^r π^{(r-1)/2} Γ((r+1)/2)` by duplication; `c^2_1 c^2_3 = π · 1/4`; `c^1_0 c^1_2 = 2/π` | true | none |
| 1.2 Steiner formula, `intrinsicVolume_top` | `K = ∅`; `d = 0`; unit square; L-shape | `0 = 0`; `V_0({0}) = 1`; `1 + 4ε + πε²`; `ε²` coefficient `5π/4 − 1` | true; volume clause proved in the file | none |
| 1.3 homogeneity, ball, `V_0`, isometries | `t = 0`; `j > d`; two squares | `V_0({0}) = 1 = 0⁰ · 1`; `0 = 0`; `9 + 1 ≠ 8` | true | none |
| 1.4 lower-dimensional, surface area, products, generalized Steiner | `A = ⊥`; `k = 0, d`; `d = 1`; cube `k = 2`; `K = ∅` | `0 = 0`; `V_0 = 1 =` counting measure; `2 V_0 = 2` endpoints; `3 + 3πr + 2πr²` term by term; `0 = 0` | true | none |
| 2.1 valuation, continuity | `K = ∅`; adjacent squares; rotated square plus segment | identity; `2 + 2 = 3 + 1`; `2, 2.36603, 2.41421` | true | none |
| 2.2 Groemer | `m = 0`; frame as 4 and as 8 pieces | `0 = 0`; `4 − 4 + 0`; `8 − 12 + 4` | true | none |
| 2.3 `eulerChar_spec` | `m = 0`; disjoint union; same chosen representation for both functionals | `0`; `m`; indicator `= V_0` on every intersection, `V_0(∅) = 0` | true | N01 |
| 3.1 zonoids, smooth symmetric bodies | `d = 0, 1, 2`; `l = 0, 2, 4`; slope at `d = 3` | `K = {0}`; centred segment; `4, 4/3, −4/15`; `−2.5 + 0.0078/ln 2 = −2.489` | true | none |
| 3.2 simple valuations | `d = 0, 1`; simplex step in `d = 2` | cube `=` whole space, `φ = 0`; `f` additive with `f(1) = 0`; `P = Δ ∪ Δ'` | true | none |
| 3.3 Hadwiger and monotone form | `d = 0, 1`; `φ = −1/−2`; stadium; step bound | `c_0 V_0`; `c_0 + c_1 · length`; control has `c_0 = −1`; `π + 2t`, `π + t`; `N + [−e_i, e_i] ⊆ (R + d) C` | true | C01 (Summary only) |
| 3.3 segments act linearly, continuity of increasing valuations | `K = ∅`; `t = 0`; Cauchy equation | `a = 0`; `K + {0} = K`; `g(s+t) + g(0) = g(s) + g(t)`; Lipschitz constant `d (φ((R+d)C) − φ({0}))` | true | none |
| 4.1 rotations, sphere | `d = 0, 1` | no unit vector (vacuous); masses `1/2, 1/2` | true | none |
| 4.2 Grassmannians | `k = 0, d`; `d = 2, k = 1` | Dirac masses; `P_{ϑL} = ϑ P_L ϑ⁻¹`, `dim L = tr P_L`; complement of `ϑ L_k` is `ϑ L_k^⊥` | true | none |
| 4.3–4.4 flats, motions | unit ball; `k = d`; composition laws | `κ_{d−k} = 2, 2, π`; one flat; `(hϑ, ht + s)`, `(ϑh, ϑs + t)`, `(ϑ⁻¹, −ϑ⁻¹t)` | true | none |
| 5.1 Crofton | `d = 2, k = 1, j = 0`; `k = d`; `k = 0`; `K = ∅` | `(2/π) V_1`: square `4/π`, disc `2`; `V_d = V_d`; volume; `0 = 0`; `c^k_0 c^{d−k}_d` is the inverse flag coefficient | true | none |
| 5.2 nonnegativity, monotonicity | `j > d`; `K = ∅`; square in disc; two discs | `0 ≤ 0`; `2 ≤ 2.22144`; extended `V_0 = 2 > 1` off convex bodies | true | none |
| 5.3 Kubota, mean width, Cauchy | `m = 0, 1, d−1`; `d = 1, 2, 3`; `B³`; cube; zonotope against MeanWidthAndCauchyFormulas §3.2 | constant `(d choose m) κ_d/(κ_m κ_{d−m})`; `1, π/2, 2`; `2π`; `3`; `2κ_{d−1}/(dκ_d) = 1, 2/π, 1/2 = m_d` | true | none |
| 5.4 zonotopes and zonoids | `j = 0`, `j > m`, `j > d`; planar and spatial examples; `ρ = δ_{e_1}`; `d = 0` | `1`; `0`; Gram determinant `0`; `3`, `2 + √2`; `4`, `3 + 3√2`; `12`, `4 + 2√2`; `2 = 2`; `ρ = 0`, `Z = {0}` | true | none |
| 6.1 general kinematic theorem | `φ = V_d`; `φ = V_0`, square against segment; `M = ∅` | only `k = d`; `1 + (4/π) · 1 + 0`; `0 = 0` | true | none |
| 6.2 principal kinematic formula | discs `0.7`, `1.3`, `j = 0, 1` | `π r² + π s² + 2π r s = 12.56637`; `π² r s (r + s) = 17.96268` | true | none |
| 6.3 iterated formula | `n = 1`; `n = 0` | `c^d_j c^{m_0}_d = c^{m_0}_j`; `c^d_j c^j_d = 1` | true | none |
| 6.4 translative formulas | two unit squares; `d = 1`; `K = ∅`; `M = ∅` | `2 · 1 + 1 · 2 = 4`; sum of lengths; `0 = 0` both | true | none |
| 7.1 convex ring | frame against disc `ρ < 1/2` | `0 + 16ρ + 8`; parallel area `8 + 16ρ + (π − 4)ρ²`; corners `4(ρ² − πρ²/4)` | true | none |
| 7.2 bound | `m = 0, 1`; `W = ∅`; frame | `0 ≤ 0`; monotonicity; `0 ≤ 0`; `0 ≤ 15` | true | none |

- Source locators checked against the cited texts: 0 of the 15 sampled targets (see Not verifiable). Statements compared with two other legally cached texts: Tropp, *Lectures on Convex Geometry* (2018), Theorem 11.3.3 and Corollary 11.3.4 (its text, lines 4355 and 4372, proper rigid motions), Theorem 11.5.1 (line 4446), Theorem 11.6.1 (line 4599), Kubota (line 7618); Last–Penrose, *Lectures on the Poisson Process*, (A.22)–(A.30) (its text, lines 11446–11531). Constants and hypotheses agree with 1.2, 1.4, 3.3, 5.1, 5.3, 6.2.
- Library declarations opened at the pins: `TauCeti.tendsto_volume_real_add_smul_closedBall_div` (`TauCeti/Geometry/Euclidean/Volume/Parallel.lean:154`, compact `K ⊆ A`, limit `μHE[finrank A.direction]`), `TauCeti.orthogonalGroupToLinearIsometryEquiv` (`TauCeti/LinearAlgebra/OrthogonalGroup.lean:44`, a monoid homomorphism); the 17 declarations pinned at the end of the Lean file all resolve, with the signatures the routes use.
- Cross-roadmap citations resolved on main: 9 of 9 (Isoperimetry §2.3; GeometricMeasureTheory Conventions; ConvexAnalysisAndDuality §2.1; MeanWidthAndCauchyFormulas §§1.1, 1.2, 3.1; SpecialFunctionsHigherSpheres §§1.2, 2.2, 4.3).
- Duplication by object: no intrinsic volumes, Steiner polynomial, zonoids, convex ring, Hadwiger theorem or kinematic formulas in the pinned Mathlib or Tau Ceti, on main, or in another open roadmap.
- Overlap check: read MeanWidthAndCauchyFormulas, Isoperimetry, IlluminationAndCoveringByHomothets, SpatialPointProcessFoundations; the mean width, the real support function and the width are owned by MeanWidthAndCauchyFormulas and cited with local copies; the boundary area by Isoperimetry §2.3 and cited; nothing else shared.
- Dependency check: `depcheck: 47 roadmaps, 415 edges, 0 problem(s)`; no upward or cyclic line. No change outside the roadmap folder.
- Elaboration of `TauCetiRoadmap/IntegralGeometryOfConvexBodies/Suggested.lean` at the pins: 43 `sorry` warnings, no error, no `set_option`, no sorried definition; elaborated signatures compared with the README and none has lost a binder. Padding probe: each of the 43 sorried theorems tried with `rfl`, `simp`, `simp` with the definitions unfolded and `infer_instance`; none closed.
- The description's counts (43 sorried headlines, one proved sanity check, the five Tau Ceti modules, the pins) agree with the head.

Source independence: 0 passages compared with the 4 cited sources, none of which could be read; 6 statements compared with 2 other texts, no shared wording; largest share Schneider–Weil, 34 of 67 source mentions in the layers; its contents known only through the page ranges the README gives (Layers 1–3 ↔ Ch. 14, Layer 4 ↔ §13.2, Layers 5–7 ↔ Ch. 5, the reverse of the book's order, forced by Crofton's formula being proved through Hadwiger's theorem): independent as far as that shows.

Research link: The headline targets are the integral-geometric tools of stochastic geometry: Schneider and Weil (2008) use the Crofton and kinematic formulas for mean values of Boolean models and tessellations, and Adler and Taylor (2007) use intrinsic volumes and the kinematic formula for excursion sets of random fields; this rests on the README's summary and references.

## Not verifiable

- Schneider–Weil, *Stochastic and Integral Geometry* (2008): paywalled; every locator of the sample (1.1, 1.2, 1.4, 2.1, 3.1, 3.3, 4.2, 5.1–5.4, 6.2, 6.4, 7.1) is unverified.
- The sentence of 1.1 that Schneider and Weil print the Gamma form on p. 172 for a single `c^r_s` without the factor `(2√π)^{r−s}`, and the second Check built on it: the page could not be read, so it is not entered under Source issues.
- Kiderlen, Lecture Notes in Mathematics 2068, Chapter 2 (2013): paywalled; its locators in 1.2, 1.4, 2.1, 3.3, 4.2, 5.1, 6.2, 6.4, 7.1 are unverified.
- Adler–Taylor, *Random Fields and Geometry* (2007): paywalled; its locators in 1.2, 2.1, 3.3, 7.1 are unverified.
- Chiu–Stoyan–Kendall–Mecke, 3rd ed. (2013): the publisher's page refused access and no legal copy was found; its locators in 1.1, 1.2, 1.4, 3.3, 5.1, 5.3, 6.2 are unverified.
- 7.2 has no source locator; its statement follows from 2.2 and 5.2 and was checked directly.
- The Monte Carlo value of the second Check of 6.2 for `j = 1` was checked only against the closed form.

Automatic checks set aside as false positives: the section comment that closes the Lean file was reported as a header with no declaration under it, but it introduces the `#check` lines that pin the library declarations named in the README, which is what such lines are for.

## Source issues

- none

## For the human reviewers

- **Not tested.** Schneider–Weil (2008) has the largest share of the locators and could not be read, nor could the other three books; wording, arrangement and all locators are unchecked against the cited sources.
- **Licence.** README "Prior formalization" (lines 766–778) says the definitions of 1.1–1.2 and five statements coincide with the author's public repository lean-MSSS (commit 6826ba2, `MSSS/StochasticGeometry/IntegralGeometry.lean`); GitHub reports its licence as Apache-2.0.
