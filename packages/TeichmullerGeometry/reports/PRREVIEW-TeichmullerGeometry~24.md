# Review of TeichmullerGeometry (pull request #7223 at 1f19518)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 1 changed lines since `f50dae0`. I checked the line this pull request adds under Downstream consumers (README line 996) item by item against §7.4 and against PlanarQuasiconformalMaps at this head. I also checked it against the other roadmaps that cite §7.4. The line asserts nothing false, takes nothing away from §7.4, and gives no object a second owner. Accepted, with one small correction (an ownership phrase broader than the consumer's own scope), no format notes, one question on a locator in untouched text, and nothing left for a human to decide.

## C01 — The phrase "owns the theory of quasiconformal maps of plane domains and of the sphere beyond it" gives PlanarQuasiconformalMaps topics that its own scope section disowns

A reader of this roadmap who wants to know who owns the λ-lemma, quasicircles or area distortion is sent to PlanarQuasiconformalMaps. That roadmap's Scope and ownership says these are not part of it. Its last bullet under "The following belong elsewhere" excludes holomorphic motions and the λ-lemma; quasicircles, quasidiscs and conformal welding; extremal maps and Teichmüller spaces of plane domains; area distortion; and maps of finite distortion. Its QuasiregularMaps bullet leaves the planar comparison with injective quasiregular maps and the `ACL` characterization with QuasiregularMaps (§§2.10, 5.1–5.3). The list after the colon is accurate: each item is a layer of that roadmap (Layers 1–7).

The smallest repair would be to the opening of the line (README line 996), for example "owns, beyond it, these parts of the theory of quasiconformal maps of plane domains and of the sphere:".

## Questions for the author

- §7.4 (untouched text) cites holomorphic dependence on a parameter as "Ahlfors–Bers 1960, the parameter theorem", with no number. PlanarQuasiconformalMaps §3.4 cites Theorems 10 and 11 of the same paper for the same result. Is §7.4's statement Theorem 11 there? If so, a separate pull request could add the number to §7.4. The paper is behind a paywall and I had no legal copy, so I could not check.

## Verified sound

| # | Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|---|
| 1 | Line 996: §7.4 keeps the measurable Riemann mapping theorem "with its dependence on one parameter" | `μ_t = t` and `μ_t = t̄`, `\|t\| < 1` | `φ_t = (z + t z̄)/(1 + t)`, `∂_t φ_t = (z̄ − z)/(1 + t)²`, `−2i/(1 + t)²` at `z = i`; the `t̄` family is not holomorphic in `t` | true: §7.4 one complex parameter; PlanarQuasiconformalMaps §3.4 `T ⊆ ℂⁿ` | none |
| 2 | Line 996: §7.4 keeps the composition and inverse laws | `f_a(z) = z + a z̄`, `a = ±1/2` | `K(f_{1/2}) = 3`; `f_{1/2}∘f_{1/2} = (5/4)z + z̄`, `μ = 4/5`, `K = 9`; `f_{1/2}∘f_{−1/2} = (3/4)z`, `K = 1`; `f_{1/2}⁻¹`: `μ = −1/2`, `K = 3` | true (`9 ≤ 3·3`, `1 ≤ 9`, `3 = 3`) | none |
| 3 | §7.4's normalized solution, as PlanarQuasiconformalMaps §3.2 reads it | `μ = a = i/2` | `f(z) = (z + a z̄)/(1 + a)`: `f(0) = 0`, `f(1) = 1`, `f_z = 1/(1 + a)`, `f_z̄ = a f_z`; §3.2's first Check gives the same map | conventions agree | none |
| 4 | Line 996: §7.4 keeps compactness of normalized `K`-quasiconformal maps of the sphere | `z ↦ nz`; §3.4's `μ_n = 1 − 1/n` | `nz` is 1-quasiconformal, unnormalized, and tends to `∞` off `0`; `φ_{μ_n}(x + iy) = x + iy/(2n − 1)`, `K_n = 2n − 1 → ∞`, limit not injective | consistent: needs both normalization and a fixed `K` | none |
| 5 | Line 996: the weak Wirtinger derivatives stay in §7.4 | `f(z) = z̄`, `U z v = v̄` | `U z 1 = 1`, `U z i = −i`; `f_z = (1 − i·(−i))/2 = 0`, `f_z̄ = 1`; QuasiregularMaps §2.10 (main) takes these formulas from §7.4 | one owner | none |
| 6 | Line 996: what PlanarQuasiconformalMaps owns | the 8 topics listed; that roadmap's 5 excluded topics | 8 of 8 found (§§1.1–1.3, 2.1, 2.4, 3.2–3.4, 4.1–4.2, 5.1, 6.1, 7.1–7.2); all 5 excluded topics fall under "the theory … beyond it" | list true; summary phrase too broad | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers, line 996 | PlanarQuasiconformalMaps, Scope and ownership and `From TauCetiRoadmap.TeichmullerGeometry` (this head) | yes | yes: it consumes §7.4 for exactly the four things the line says §7.4 keeps (18 citations of `TeichmullerGeometry §7.4`) | summary phrase broader than its scope (C01) |
| Downstream consumers, line 996 | §7.4 (this roadmap) | yes | yes: weak derivatives, the definition with chart invariance and `K` laws, the theorem with one complex parameter, compactness | none |

- Previous findings: the previous review of this folder (of the pull request that added it) left no finding open, so there was nothing to repair.
- Record: 12 layers at the merge base and 12 at this head; no heading removed or retitled; no Lean declaration changed. The folder is unchanged on `main` since `f50dae0`, and the head merges cleanly with `main` at `f08197e`.
- Automatic checks: the worker's run on this head passed every check. A rerun of the gate passed every check except the one for files outside the folder, which listed only files of the five other roadmap folders this pull request adds or revises; it also repeated the note on `import Mathlib`.
- Dependency check: `depcheck: 44 roadmaps, 152 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. The merge order lists TeichmullerGeometry at line 321 and QuasiregularMaps at line 456; PlanarQuasiconformalMaps, a new consumer, is not listed yet.
- Elaboration: `lake env lean` on `TauCetiRoadmap/TeichmullerGeometry/Suggested.lean` gave 21 "declaration uses `sorry`" warnings (lines 91–700) and nothing else, exit 0. The file is unchanged since `f50dae0`, so its headline statements and binders stand as reviewed before.
- Cross-roadmap citations of §7.4 resolved: PlanarQuasiconformalMaps at this head (Needs lines, Scope and ownership, supplier contract); QuasiregularMaps on main (§2.10 and its scope bullet); PseudoholomorphicCurveAnalysis on main (scope); GeometricallyFiniteKleinianGroups and HyperbolizationOfHakenManifolds at their open heads (the former's conventions, §9.1 and supplier contract; the latter's Teichmüller-metric preliminaries and its quasiconformal parametrization of deformation spaces). Each cites §7.4 only for what the new line says §7.4 keeps.
- Library at the pin: Tau Ceti's `TauCeti.HasWeakConjWirtingerDerivOn` (`TauCeti/Analysis/Complex/Wirtinger/Weak.lean`) and the Hölder-coefficient Beltrami files under `TauCeti/Analysis/Complex/Beltrami/`. Neither proves the measurable Riemann mapping theorem or defines quasiconformal maps, so §7.4 is not realized at the pin.
- Downstream use: not repeated (review of the change; every statement and `Suggested.lean` unchanged since `f50dae0`).

Overlap check: for the objects of the changed line, read the scopes of PlanarQuasiconformalMaps and QuasiconformalDeformationsOfRationalMaps (this pull request), QuasiregularMaps, PseudoholomorphicCurveAnalysis and ConformalMappingPartII (main), and GeometricallyFiniteKleinianGroups and HyperbolizationOfHakenManifolds (open). Searched the vocabulary lists' GeometricTopology, SurfaceBundlesAndMappingClassGroupsOfSpheres and SurfaceGroupCharacterVarieties (main) and PlanarTopology, BirmanHildenTheory and SeifertFiberedSpaces (open) for quasiconformal or Beltrami material: none. Shared objects and their owners: the weak Wirtinger derivatives, the definition of a quasiconformal map, the theorem with one parameter and compactness belong to TeichmullerGeometry §7.4, and every other roadmap cites them; the planar theory the line lists, including several-parameter dependence, belongs to PlanarQuasiconformalMaps. The other open pull request that changes this roadmap (#5417) merges cleanly with this one.

Source independence: changed passages only. One passage (the added consumer line) was compared, with 0 sources, since it cites none; its wording is its own beyond the standard names of the objects. The largest share of the README's source mentions is still Epstein 1966 (28 of 87 by name). The arrangement was not compared, because no layer was added, removed or reordered.

Research link: Layers 8–11 prove that trivial isometry group, a nonarithmetic uniformizing group and a maximal uniformizing group are each open dense conditions in Teichmüller space. They rest on Kerckhoff 1983 (Nielsen realization), Takeuchi 1975 and Borel 1981 (arithmetic lattices), and Greenberg 1963 (maximal Fuchsian groups). §7.4 supplies the quasiconformal theory that PlanarQuasiconformalMaps builds on (README Summary and References).

Scope: mainstream mathematics — the change adds no target. The headline targets rest on Kerckhoff, Annals of Mathematics 117 (1983); Greenberg, Bulletin of the AMS 69 (1963); and Takeuchi, Journal of the Mathematical Society of Japan 27 (1975). Greenberg and Takeuchi verified from their published texts (AMS, J-STAGE); Kerckhoff's venue as the README gives it, not reopened.

## Not verifiable

- The §7.4 locators in the seeded sample, Ahlfors–Bers 1960 (Theorem 1 and "the parameter theorem") and Imayoshi–Taniguchi (Chapter 4, §4.4): the README marks both uncertified, and both are behind publisher paywalls (JSTOR, Springer). The other sampled targets lie in untouched text the change does not affect.

## Source issues

- none

## For the human reviewers

- none
