# Review of FourDimensionalTorusSurgery (pull request #3780 at 1d5e44e)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of 0 changed lines since `1d5e44e`, whose subject is the pull request's title and description as they now stand. The title and every sentence of the description, including its opening summary, agree with the folder at this head; the clause the previous review corrected (GeometricTopologyPartII named as a supplier that merges first) is gone and the three sibling suppliers are correctly said to be on main. There is no finding, no small correction and no format note; two cited texts could not be read legally, which is left to the human reviewers.

## Questions for the author

- For "depends only on the image of the meridian" (§2.1 and the References) the locator is Gompf–Stipsicz, Section 8.3, pp. 310–311. Is that the passage meant, rather than Section 3.3 ("Logarithmic transformation")? No legal copy of the book's text could be read, so the page could not be checked.

## Previous findings

The previous review, of `1d5e44e`, had no finding. Its small correction is accounted for here:

- C01 (description names GeometricTopologyPartII as a supplier that merges first) — repaired: the sentence now ends "…GraphsOfSpaces and SurfacesInFourManifolds (framings and normal Euler numbers), all on main."; GeometricTopologyPartII is no longer mentioned, matching the scope section's "is not used here".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `TorusSurgery.eulerChar_eq` (§4.3; the description's "preservation of Euler characteristic for closed manifolds") | `X = T⁴`, `T = T² × pt`, any `A`; `X = S⁴`, unknotted torus, any `A`; negative control: capping an `S³` boundary by `D⁴` | `χ(X_A) = χ(X∖T) + χ(ℂ×T²) − χ(T³) = 0 + 0 − 0 = 0 = χ(T⁴)`; `χ(S⁴∖T) = 2 − 0 = 2`, so `χ(X_A) = 2 = χ(S⁴)`; control changes `χ` by `χ(D⁴) − χ(S³) = 1` | holds; §4's standing "boundaryless" with "compact" is the description's "closed" | none |

The folder did not change; the rows for every other statement stand as in the previous review, of `1d5e44e`.

- Description read against the head, sentence by sentence: Hausdorff and second countable four-manifolds (Conventions, §2 standing hypotheses); slope up to sign (§2.1); van Kampen quotient (§4.1); `χ` for closed `X`, `σ` for `det A = 1` on closed oriented `X` (§§4.3, 4.4); products and Dehn surgery (§5.1); knot surgery's homology, unknot and simple-connectivity claims (§5.2); caps, corner rounding and torus-strip circuits (§§3.3–3.5); Luttinger coefficients (§2.4); Novikov additivity in every dimension `4k` (§4.4); compact framed codimension-two cores and uniformity in `n ≥ 1` (Layer 1, Conventions). No sentence is contradicted; the pull request adds the roadmap, as the title says, and removes or renumbers nothing.
- Suppliers the description names: GeometricTopology, SurfaceBundlesAndMappingClassGroupsOfSpheres, GraphsOfSpaces and SurfacesInFourManifolds each have a README on main, as it says; so have AlgebraicTopology, FourManifolds, IntegralLattices, DifferentialGeometry and TangentialBordism of the supplier contracts.
- Source locators checked against the text: 0 new (no changed passage; no target of the seeded sample falls in one).
- Dependency check: `depcheck: 54 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` gives 21 `sorry` warnings and nothing else.
- The worker's automatic checks all passed at this head. No change outside the roadmap folder against the merge base; `metadata.toml` has `topic = "math.GT"` and `core = true`; no fingerprint of a unit on main changes.
- Overlap check: read SurfacesInFourManifolds, GraphManifolds, DehnSurgeryIntersectionGraphs, TanglesLongKnotsAndSatellites, GeometricTopologyPartII (scopes as in the previous review; nothing changed in the folder and no open pull request changes this roadmap or drops an id it cites); framings and normal Euler numbers: SurfacesInFourManifolds; linear torus maps and torus bundles: SurfaceBundlesAndMappingClassGroupsOfSpheres; mapping classes of `T³`: GeometricTopologyPartII, named in the scope section and not used; nothing owned twice.

Source independence: changed passages only; 0 passages changed, so none compared anew; largest share AurouxDonaldsonKatzarkov, 2 of 6 locators, as before; no layer added, removed or reordered, so the arrangement stands as compared before: independent. The texts of Atiyah–Singer III and Gompf–Stipsicz could not be read.

Research link: the slope theorem, van Kampen formula and invariance of `χ` and `σ` are the inputs of Fintushel–Stern knot surgery (1998) and of Luttinger surgery as used by Auroux–Donaldson–Katzarkov (2003) and Baldridge–Kirk (2008, an exotic `CP² # 3(−CP²)`); rests on README §§2.4, 4.1, 5.2 and on those three texts as read.

Scope: mainstream mathematics — geometric topology; Gompf–Stipsicz (AMS, Graduate Studies in Mathematics 20, 1999), Fintushel–Stern (Invent. Math. 134, 1998), Auroux–Donaldson–Katzarkov (Math. Ann. 326, 2003), Baldridge–Kirk (Geom. Topol. 12, 2008), Atiyah–Singer (Ann. of Math. 87, 1968); venues verified from Crossref records; no cited author is the pull request's author.

## Not verifiable

- Atiyah–Singer III, §7, Proposition (7.1), p. 588 (cited in §4.4): no legal open copy; unchanged since the previous review.
- Gompf–Stipsicz, Section 8.3, pp. 310–311 (cited in §2.1): no legal copy of the text.
- The published numbering of Baldridge–Kirk (Geom. Topol. 12) and Fintushel–Stern (Invent. Math. 134) was checked only against the arXiv versions (math/0702211v1, dg-ga/9612014v2).

## Source issues

- **Misprint** in FintushelStern1998 at Section 1, the paragraph after the definition of `X_K` (arXiv v2, p. 4): the source says simple connectivity follows because `π₁(X ∖ F)` is trivial, with `F` undefined; it should be `π₁(X ∖ T)`; affects nothing.

## For the human reviewers

- Two cited texts could not be read legally: Atiyah–Singer III (JSTOR only), the sole source for §4.4's Novikov additivity, and Gompf–Stipsicz §8.3. The wording and locators of §4.4 and §2.1 were not compared against them.
