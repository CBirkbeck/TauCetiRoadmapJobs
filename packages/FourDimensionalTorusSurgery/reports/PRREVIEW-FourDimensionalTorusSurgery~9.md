# Review of FourDimensionalTorusSurgery (pull request #3780 at 1d5e44e)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 44 lines changed since `381b192`, together with the pull request's title and description. The change drops the use of the classification of diffeomorphisms of `T³` (GeometricTopologyPartII §8.3) from §2.1, the overview, the scope section and the supplier contracts, and writes the abelianization in `Suggested.lean` with Mathlib's `Group.Abelianization` names; both are consistent throughout the folder and no finding arises. There is one small correction (the description still names GeometricTopologyPartII as a supplier that merges first) and no format note; two cited texts could not be read legally, which is left to the human reviewers.

## C01 — The description still names GeometricTopologyPartII as a supplier that merges first

A reader of the description takes the roadmap to wait for an open pull request, while the head no longer uses it. The sentence ends "and GeometricTopologyPartII (https://github.com/TauCetiProject/TauCetiRoadmap/pull/3784, mapping classes of the three-torus), which merges first". At this head §2.1 needs only §§0.1–0.3 and 1.3–1.5, the subsection "From GeometricTopologyPartII" of the supplier contracts is gone, and the scope section says of the classification of diffeomorphisms of `T³` that it "is the GeometricTopologyPartII roadmap's, §8.3, and is not used here"; the description's own merge-order paragraph agrees that no open pull request must merge first.

Text that would be right: end the sentence at "…and SurfacesInFourManifolds (framings and normal Euler numbers), which are on main." and, if wanted, add "The classification of diffeomorphisms of the three-torus (GeometricTopologyPartII) is not used."

## Questions for the author

- For "depends only on the image of the meridian" (§2.1 and the References) the locator is Gompf–Stipsicz, Section 8.3, pp. 310–311. Is that the passage meant, rather than Section 3.3 ("Logarithmic transformation")? No legal copy of the book's text could be read, so the page could not be checked.

## Previous findings

The previous review, of `381b192`, had no finding. Its small correction is accounted for here:

- C01 (description calls three suppliers "draft sibling roadmaps") — repaired: the description now reads "the sibling roadmaps SurfaceBundlesAndMappingClassGroupsOfSpheres, GraphsOfSpaces and SurfacesInFourManifolds (framings and normal Euler numbers), which are on main". The clause on GeometricTopologyPartII that follows is this report's C01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `TorusSurgery.ker_abelianization_map_inl` and `surjective_abelianization_map_inl` (§4.2; names changed to `Group.Abelianization.map`, `.of`) | `X = ℂ × T²`, `Φ = id`, `A = 1`; same `X`, `A` swapping `e₀, e₁`; `X = T⁴`, `T = T² × pt`, `A = 1` | `H₁(X∖T) = ℤ³ → H₁(X) = ℤ²`, kernel `ℤ·[meridian] = ⟨[γ]⟩`; kernel `ℤ·e₁ = ⟨[γ]⟩`, quotient `ℤ²`; meridian bounds punctured dual torus, `[γ] = 0`, `ℤ⁴ → ℤ⁴` injective | holds; statement unchanged, only the namespace | none |
| §2.1 "Gluings diffeotopic to linear ones" (text shortened; corollary on arbitrary diffeomorphisms removed) | `g = L_A`; `g` a translation of `T³` (diffeotopic to `L_1`); `g` not known diffeotopic to linear | `Regluing Φ L_A = X_A` by definition; translation gives `X_1 ≃ X` by §1.5 and trivial slope; third case now makes no claim, Layer 4 invariants still from `g_*` on `H₁` | holds; hypothesis "diffeotopic to `L_A`" carries the statement, §1.5 is in its needs | none |
| Scope paragraph: `T³` classification "not used here" | every occurrence of "diffeotopic", "GeometricTopologyPartII", "§8.3" in the folder | README line 554 uses the `T²` statement (SurfaceBundlesAndMappingClassGroupsOfSpheres §4.1); the only §8.3 left besides the scope paragraph is Gompf–Stipsicz's; no needs line names GeometricTopologyPartII | true | none |

The rows for the untouched statements stand as in the previous review, of `381b192`.

- Source locators checked against the text: 0 new (the change adds no locator; no target of the seeded sample falls in a changed passage).
- Library declarations opened at the pin: `Group.Abelianization`, `Group.Abelianization.map`, `Group.Abelianization.of` in `Mathlib/GroupTheory/Abelianization/Defs.lean`; the unqualified `Abelianization` names are deprecated aliases there (since 2026-11-03), so the renaming is the right one.
- Cross-roadmap citations resolved: GeometricTopologyPartII §8.3 ("Waldhausen's isotopy theorem and the mapping classes of `T³`") exists at the head of its open pull request and states the classification the scope paragraph attributes to it; the citation resolver reports no cross-roadmap citation found nowhere.
- Dependency check: `depcheck: 51 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` gives 21 `sorry` warnings and nothing else (no deprecation warning).
- The worker's automatic checks all passed at this head. No change outside the roadmap folder against the merge base.
- Description read against the head: summary block and prose agree with the overview, §4.3 and §5.2 (closed `X` for `χ`, knot surgery claims, Novikov additivity in dimension `4k`), except the clause of C01.
- Overlap check: read SurfacesInFourManifolds, GraphManifolds, SurfaceBundlesAndMappingClassGroupsOfSpheres, TanglesLongKnotsAndSatellites, DehnSurgeryIntersectionGraphs (scopes as in the previous review; the change adds no object and gives one up); framings and normal Euler numbers: SurfacesInFourManifolds; linear torus maps and torus bundles: SurfaceBundlesAndMappingClassGroupsOfSpheres; mapping classes of `T³`: GeometricTopologyPartII, named in the scope section and not used; nothing owned twice.

Source independence: changed passages only; 3 changed passages (overview, §2.1, scope paragraph) compared with the 4 readable sources, none shared (the change removes text and adds one scope paragraph in the roadmap's own words); largest share AurouxDonaldsonKatzarkov, 2 of 6 locators, as before; no layer added, removed or reordered, so the arrangement stands as compared before: independent. The texts of Atiyah–Singer III and Gompf–Stipsicz could not be read.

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
