# Review of FourDimensionalTorusSurgery (pull request #3780 at 381b192)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the single line changed since `6203c91`, the line `core = true` in `metadata.toml`, which is right for a roadmap in geometric topology. The previous review had no findings, and none arises here; the README and `Suggested.lean` are unchanged and still elaborate with `sorry` as the only warning. There is one small correction (the description still calls three suppliers drafts that are now on main) and no format note; two cited texts could not be read legally, which is left to the human reviewers.

## C01 — The description calls three suppliers "draft sibling roadmaps" that are now on main

A reader of the description takes SurfaceBundlesAndMappingClassGroupsOfSpheres, GraphsOfSpaces and SurfacesInFourManifolds for open pull requests that must merge first. The sentence is "together with the draft sibling roadmaps SurfaceBundlesAndMappingClassGroupsOfSpheres (…/pull/3775) GraphsOfSpaces (…/pull/3773), SurfacesInFourManifolds (…/pull/3781, …) and GeometricTopologyPartII (…/pull/3784, …)". The first three are folders on main (`TauCetiRoadmap/SurfaceBundlesAndMappingClassGroupsOfSpheres`, `TauCetiRoadmap/GraphsOfSpaces`, `TauCetiRoadmap/SurfacesInFourManifolds`), with the cited sections under their ids; only GeometricTopologyPartII is still an open pull request. Text that would be right: "together with SurfaceBundlesAndMappingClassGroupsOfSpheres, GraphsOfSpaces and SurfacesInFourManifolds (framings and normal Euler numbers) on main, and the draft roadmap GeometricTopologyPartII (mapping classes of the three-torus)".

## Questions for the author

- For "depends only on the image of the meridian" (§2.1 and the References) the locator is Gompf–Stipsicz, Section 8.3, pp. 310–311. Is that the passage meant, rather than Section 3.3 ("Logarithmic transformation")? No legal copy of the book's text could be read, so the page could not be checked.

## Previous findings

The previous review, of `6203c91`, had no finding, no small correction and no format note; there is nothing to account for. Its question for the author is carried above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `metadata.toml`: `core = true` | topic `math.GT`; what the roadmap builds; FourManifolds and GeometricTopology on main | surgery on smooth four-manifolds is topology, a core area; both neighbours carry `topic = "math.GT"`, `core = true` | correct | none |
| `surgerySlope_eq_iff` (Lean, §0.2), the statement behind the slope headline | `A = 1, A′ = −1`; `A = 1`, `A′ = P` swapping `e₁, e₂`; `A = P`, `A′ = P·S`, `S` the shear `e₂ ↦ e₂ + e₃` | slopes `±e₁` equal, `A⁻¹A′e₁ = −e₁` in stabilizer; slopes `e₁ ≠ e₂`, `Pe₁ = e₂` not; equal slopes `±e₂`, `A⁻¹A′ = S` in, while `A′A⁻¹e₁ = e₁ + e₃` is not: left quotient is the right one | holds | none |

The rows for the untouched statements stand as in the previous review, of `6203c91`.

- Source locators checked against the text: 0 new (the change adds none).
- Library declarations opened at the pin: 0 new (the change touches no statement).
- Cross-roadmap citations resolved again, since three suppliers have reached main: SurfacesInFourManifolds §§2.4, 3.1, 3.3; SurfaceBundlesAndMappingClassGroupsOfSpheres §§4.1, 4.3, 4.4, 5.3, 6.2; GraphsOfSpaces §§6.1, 6.2, each a heading with that id on main; GeometricTopologyPartII §8.3 at the head of its open pull request (a new roadmap). The citation resolver reports no cross-roadmap citation found nowhere.
- Dependency check: `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line. The section check is not available in this checkout and was not run here.
- Elaboration: `Suggested.lean` gives 21 `sorry` warnings and nothing else; the file is byte-identical to the one read at `6203c91`.
- No change outside the roadmap folder; the diff since `6203c91` is the one line of `metadata.toml`.
- Scope check made in full (no earlier report carries a `Scope:` line): venues read from Crossref records; cited authors (Gompf, Stipsicz, Fintushel, Stern, Auroux, Donaldson, Katzarkov, Baldridge, Kirk, Atiyah, Singer) against the pull request's author kim-em: no match; the lowest rung stands on Tau Ceti's open gluing, Dehn filling and van Kampen declarations at the pin.
- Overlap check: read SurfacesInFourManifolds, GraphManifolds, SurfaceBundlesAndMappingClassGroupsOfSpheres, TanglesLongKnotsAndSatellites, DehnSurgeryIntersectionGraphs (scopes as in the previous review; the change adds no object); framings and normal Euler numbers: SurfacesInFourManifolds; linear torus maps and torus bundles: SurfaceBundlesAndMappingClassGroupsOfSpheres; each cited here, nothing owned twice.

Source independence: changed passages only; the change is one line of `metadata.toml` and adds no prose, so 0 passages compared; largest share AurouxDonaldsonKatzarkov, 2 of 6 locators, as before; no layer added, removed or reordered, so the arrangement stands as compared before: independent. The texts of Atiyah–Singer III and Gompf–Stipsicz could not be read.

Research link: the slope theorem, van Kampen formula and invariance of `χ` and `σ` are the inputs of Fintushel–Stern knot surgery (1998) and of Luttinger surgery as used by Auroux–Donaldson–Katzarkov (2003) and Baldridge–Kirk (2008, an exotic `CP² # 3(−CP²)`); rests on README §§2.4, 4.1, 5.2 and on those three texts as read.

Scope: mainstream mathematics — geometric topology; Gompf–Stipsicz (AMS, Graduate Studies in Mathematics 20, 1999), Fintushel–Stern (Invent. Math. 134, 1998), Auroux–Donaldson–Katzarkov (Math. Ann. 326, 2003), Baldridge–Kirk (Geom. Topol. 12, 2008), Atiyah–Singer (Ann. of Math. 87, 1968); venues verified from Crossref records; no cited author is the pull request's author.

## Not verifiable

- Atiyah–Singer III, §7, Proposition (7.1), p. 588 (cited in §4.4): no legal open copy; unchanged since the previous review.
- Gompf–Stipsicz, Section 8.3, pp. 310–311 (cited in §2.1): no legal copy of the text.
- The published numbering of Baldridge–Kirk (Geom. Topol. 12) and Fintushel–Stern (Invent. Math. 134) was checked only against the arXiv versions (math/0702211v1, dg-ga/9612014v2).

Automatic checks set aside as false positives: the check of the sections' needs reported twelve citations as naming a roadmap that does not exist (SurfacesInFourManifolds, SurfaceBundlesAndMappingClassGroupsOfSpheres, GraphsOfSpaces, GeometricTopologyPartII); the first three are on main with the cited sections and the fourth is an open pull request adding a new roadmap with its §8.3, so the citations hold, and the check looked only in this branch's tree, which predates them.

## Source issues

- **Misprint** in FintushelStern1998 at Section 1, the paragraph after the definition of `X_K` (arXiv v2, p. 4): the source says simple connectivity follows because `π₁(X ∖ F)` is trivial, with `F` undefined; it should be `π₁(X ∖ T)`; affects nothing.

## For the human reviewers

- Two cited texts could not be read legally: Atiyah–Singer III (JSTOR only), the sole source for §4.4's Novikov additivity, and Gompf–Stipsicz §8.3. The wording and locators of §4.4 and §2.1 were not compared against them.
