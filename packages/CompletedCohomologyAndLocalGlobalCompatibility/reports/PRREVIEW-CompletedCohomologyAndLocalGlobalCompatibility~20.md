# Review of CompletedCohomologyAndLocalGlobalCompatibility (pull request #5337 at 7659f44)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 16 changed lines since `45dc7df`. The two changed passages (the comparison paragraph and `*Needs:*` line of §2.6, and one sentence of §4.7) were read against Nakamura's text, against KatoEulerSystems §2.3 at this head and against the supplier sections they cite. The mathematics of the new comparison is sound, but the new `*Needs:*` citation of KatoEulerSystems §2.3 makes this roadmap a consumer of a roadmap that consumes it through two others, so the supply is no longer in one direction (one finding, P2). There is one small correction and no format note; nothing is left for a human to decide.

## R01 (P2) — The new `*Needs:*` citation of KatoEulerSystems §2.3 in §2.6 closes a cycle of roadmaps: KatoEulerSystems consumes this roadmap through AdelicImagesAndModularCurves and SerreModularityByCompatibleSystems

On `main` the supply runs one way: KatoEulerSystems §2.3 takes the integral map from §2.6 here. This head reverses the edge, and §2.6 now ends "KatoEulerSystems §2.3 is used for the comparison of integral moment maps" (README line 994). But KatoEulerSystems still depends on this roadmap indirectly, by three `*Needs:*` lines that this pull request leaves as they are: KatoEulerSystems §4.7 needs AdelicImagesAndModularCurves §4.3 (its README, line 1807); AdelicImagesAndModularCurves needs SerreModularityByCompatibleSystems Layer S6 (line 1247); SerreModularityByCompatibleSystems needs CompletedCohomologyAndLocalGlobalCompatibility §§5.4, 5.6, 6.3, 6.5 and 6.6 (line 62). So after the merge each of the four roadmaps is a supplier of itself, where on `main` none is. The merge order says the same thing: this roadmap stands at position 267, SerreModularityByCompatibleSystems at 268, AdelicImagesAndModularCurves at 391 and KatoEulerSystems at 392, so the new citation points 125 places up. No single section depends on itself (KatoEulerSystems §2.3 needs neither its §4.7 nor anything of this roadmap), which is why a section-level reading does not show it; the cycle is between roadmaps, and that is what the single direction of supply forbids.

The edge is not needed. KatoEulerSystems §2.3 at this head already identifies its finite-level trace moment with "the degree-one edge map from completed Borel–Moore homology with the diagonal coefficient action, followed by finite-level duality", from CompletedCohomologyPartII §§3.3 and 6.3 and ModularCurvesPartII alone. Those are suppliers of §2.6 as well, and Nakamura defines the integral map of Lemma 2.10 as exactly that composite (the Lemma 2.9 isomorphism followed by the canonical projection to finite level; NAK lines 1190–1193, p. 29, and lines 1669–1671, p. 38). The smallest repair: let the new paragraph of §2.6 compare the integral coefficient map, for a `K_p`-stable lattice and at each exponent, with the edge map of CompletedCohomologyPartII §6.3 followed by the duality of ModularCurvesPartII §14.11 (the same untwisting on a deep level, projection formula and compatibility with reduction), and drop the last sentence of the `*Needs:*` line. The equality with the trace moment is then KatoEulerSystems §2.3's own statement, through the common object that CompletedCohomologyPartII owns, and KatoEulerSystems can be named in prose as the user of the comparison, not as a supplier.

One fact for the same pull request, outside this folder: §§3.5–3.5a and 6.x here need PadicFamilies §§2.4–2.10 (for example line 1312), and PadicFamilies §4 at this head needs KatoEulerSystems §§0.0, 3a.3–3a.4, 4.2b, 4.4–4.4a and 7.3a (its README, lines 2299–2317). That gives a second cycle through the same AdelicImagesAndModularCurves and SerreModularityByCompatibleSystems lines, which the repair above does not remove.

## C01 — The rewritten sentence of §4.7 sends the reader to a use of the factorization in KatoEulerSystems §2.3 that KatoEulerSystems no longer makes

§4.7 now says "The source export gives the completed-homology factorization for the full-level classes of KatoEulerSystems §2.3 and the source comparison used in AutomorphicCongruences" (lines 1816–1818). On `main` KatoEulerSystems §2.3 cited the export (1_Em)–(2_Em) of §4.7; at this head its README cites this roadmap once, for §2.6, and its §2.3 neither cites nor uses §4.7. The classes of §2.3 there take values in finite-level cohomology `H¹(Y(N), V^*_k)(2)`, while the factorization is of the `ρ̄`-part of completed Borel–Moore homology (Nakamura Corollary 2.5). AutomorphicCongruences is the roadmap that uses it (its §3 needs §§4.1, 4.4, 4.5 and 4.7). Would the sentence say what the export factorizes, the `ρ̄`-part of the completed Borel–Moore homology in which the compatible family of Chern images behind KatoEulerSystems §2.3 lives, and name AutomorphicCongruences as its user?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.6, new paragraph: integral coefficient map equals the finite-level trace moment of KatoEulerSystems §2.3 | `k = 2` (W = ℤ_p trivial); `k = 3`, exponent `s = 1`, level `K_1` | `k = 2`: both sides are the pushforward `H̃^BM_1 → H_1(X(N),C;ℤ_p)` then duality to `H¹(Y(N))(1)`. `k = 3`: `W/p` trivial on `K_1`; both give `v ⊗ x ↦ tr(v·x)`; twists (1)+(1) = (2) on each side | holds; agrees with NAK lines 1190–1193 and 1669–1671 | none to the mathematics; route changed by R01 |
| §2.6 `*Needs:*`: KatoEulerSystems §2.3 as supplier | merge-order positions; `*Needs:*` lines of the chain | 267 → 392; chain 392 → 391 → 268 → 267, each edge read at its line | cycle of four roadmaps; none on `main` | R01 |
| §2.6 (b), which the new paragraph specialises | W trivial, `K_p = GL_2(ℤ_p)`, Y of genus g with c ≥ 1 cusps | rank of `H_1(X,C)` = 2g + c − 1; rank of `H¹(Y)` = 2g + c − 1 | consistent | none |
| §4.7, changed sentence on the source export | Nakamura Corollaries 2.5 and 2.7; citations of §4.7 at this head | Cor. 2.5 at NAK line 1033 (p. 25), Cor. 2.7 at line 1060 (p. 26), hypotheses (a)–(c) of its §2.2; KatoEulerSystems cites §4.7 0 times, AutomorphicCongruences cites it in its §3 | statements supported; named user stale | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.6 | KatoEulerSystems §2.3 | yes, at this head | yes: the moment by pairing with the frame section and étale trace, and its identification with the edge map | the edge closes a cycle: R01 |
| §2.6 | CompletedCohomologyPartII §3.3 | yes, on main | yes: completed homology with its Borel–Moore variant | unchanged citation |
| §2.6 | CompletedCohomologyPartII §3.7 | yes, on main | yes: integral duality between completed homology and cohomology | unchanged citation |
| §2.6 | CompletedCohomologyPartII §6.3 | yes, on main | yes: descent with the diagonal coefficient action for a finite free `W_0` | unchanged citation |
| §2.6 | ModularCurvesPartII §14.11 | yes, on main | yes: the Poincaré pairing with `Sym^r` coefficients, perfect over the fraction field | unchanged citation |
| §2.6 | ModularCurvesPartII §14.1 | yes, on main | yes: the weight coefficient systems with integral lattices and duals | unchanged citation |
| §4.7 | CompletedCohomologyPartII §§3.8, 3.9 | yes, on main | yes: completed modules at varying tame level, tame-level Borel–Moore duality | unchanged citation |
| §4.7 | SmoothRepresentationsOfLocalGroups §§SR.5.1–SR.5.3 | yes, on main | yes: derivatives, co-Whittaker families, coefficient change | unchanged citation |

- Source locators checked against the text: 5 (Nakamura Lemma 2.4 p. 22, Lemmas 2.9–2.10 pp. 28–30, Corollary 2.5 p. 25, Corollary 2.7 p. 26, the map of §3.1.4 p. 38), all in arXiv v2.
- Library declarations opened: none; the change names none and `Suggested.lean` is unchanged (it states no theorem, its docstring says why).
- Cross-roadmap citations resolved: 8 rows above, plus the three `*Needs:*` lines of the chain in R01 and the PadicFamilies lines, each opened at this head.
- Record against the merge base: 7 layers at the base, 7 at the head, no heading removed or retitled, no item removed; the change adds one paragraph and rewrites one sentence and one `*Needs:*` line.
- Dependency check: `depcheck: 28 roadmaps, 150 edges, 0 problem(s)`; it treats roadmaps on `main` as never upward, and the cycle of R01 was found by reading the `*Needs:*` lines.
- Automatic checks: all passed at this head; `lake env lean` on `Suggested.lean` ends with no error and no warning.
- Seeded sample: none of the fifteen sampled targets lies in a changed or affected passage; the README flags no locator as unverified. Downstream-use check: not repeated for a review of a change; the change touches no headline.
- Pull request text: its "Supplier order" paragraph describes this folder's change as the head has it; no other open pull request changes this folder's files.

Overlap check: read GL2ModularityLifting, CompletedCohomologyPartII, CompletedCohomologyAndLocalGlobalCompatibilityPartII, PadicLocalLanglandsForGL2Qp, HilbertModularVarietiesAndShimuraCurvesPartII; nothing shared with the changed passages. The one shared object is with KatoEulerSystems §2.3 (the identification of the integral map with the finite-level moment): owner KatoEulerSystems for the trace moment, CompletedCohomologyPartII §6.3 for the edge map, this roadmap for the coefficient comparison (R01).

Source independence: changed passages only; 2 passages compared with 1 source (Nakamura, arXiv:2006.13647v2, at Lemma 2.10 and §3.1.4), none shared; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: Layer 4 states Emerton's local–global compatibility (Emerton 2011) and its dual form for completed homology, which Nakamura (2023) uses for zeta morphisms over universal deformation rings; Layers 5–6 feed Pan's and Kisin's Fontaine–Mazur results. Rests on the README's sources and Nakamura §§2–3 as read.

## Not verifiable

- Nothing in the changed passages; the fifteen sampled targets were not opened, since none lies in changed or affected text.

## Source issues

- none

## For the human reviewers

- none
