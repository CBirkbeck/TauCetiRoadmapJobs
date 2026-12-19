# Review of PCurvature (pull request #7019 at 2d49d2d)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 7 lines changed since `9433d5f`, with the pull request's title and description read against this head. The one small correction of the previous review is repaired: 2.0 and the SchemeAndStackFoundations entry of the supplier contracts now cite the rank of the relative Frobenius of a smooth algebra by the label that SchemeAndStackFoundations §0.29 gives it, and that section states what 2.0 uses. No finding, no small correction, no format note; nothing for a human to decide.

## Previous findings

- C01 (small correction, no finding in the previous report) — repaired: "it is finite locally free of positive rank, SchemeAndStackFoundations §0.29, *finrank_relativeFrobenius_of_smooth*"; the contract entry reads "`SchemeFrobenius.relativeFrobenius` and *finrank_relativeFrobenius_of_smooth* (2.0)". The old name occurs nowhere in the folder.

## Verified sound

| Statement | Instances | Values each side | Result | Change |
| --- | --- | --- | --- | --- |
| 2.0: for `A` smooth over `R` of characteristic `p`, the relative Frobenius is injective with image `frobeniusImage R A p` (finite locally free of positive rank, by the cited label) | `A = R`; `A = 𝔽_p[x]`; `A = 𝔽_p[x]/(x^p)` (not smooth); `𝔸¹ ⊔ 𝔸²` | `d = 0`: rank `p⁰ = 1`, map the identity, image `R`; `x ↦ x^p`, rank `p`, injective, image `𝔽_p[x^p]`; `x ↦ x^p = 0`, not injective, so smoothness is used; ranks `p` and `p²`, both `≥ 1` | "positive rank" is what the supplier's `p^{d(x)}` gives; a finite locally free map of positive rank is faithfully flat, hence injective | none |
| The citation against SchemeAndStackFoundations §0.29 | the label as that section writes it; its hypotheses | §0.29 (on `main`, unchanged by this pull request) states *finrank_relativeFrobenius_of_smooth*: `f` smooth, relative dimension `d(x)` locally constant, rank `p^{d(x)}`, no constant rank assumed; its affine form `b ⊗ a ↦ b^p a` is *relativeFrobenius_affine* of the same section | the label resolves, and its hypotheses cover 2.0's (smooth, characteristic `p`) | none |

The rows for the untouched statements stand as in the previous review, of `9433d5f`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.0 | SchemeAndStackFoundations §0.29 | yes, on `main` | yes: the relative Frobenius, its affine form, and *finrank_relativeFrobenius_of_smooth* (finite locally free of rank `p^{d(x)}` for smooth maps) | the label is an italic target label of §0.29, cited as such, not in code font |
| 2.0 | DerivedDeRhamCohomology §3.6 | yes, on `main` | yes: the smooth Cartier isomorphism, of which 2.0 uses degree `0` | sentence rewrapped only; unchanged in content |

- Source locators checked against the text: 0 this round; the diff changes no source locator and no sampled target's statement (the seeded sample lies in untouched text, read by the earlier reviews).
- Library declarations opened at the pin: `AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension` (`TauCeti/AlgebraicGeometry/Frobenius/Smooth.lean`), the constant-dimension form that §0.29 names beside its own target; the pin has no declaration under the label 2.0 cites, which is why 2.0 cites the roadmap's target and not a library name.
- Cross-roadmap citations resolved: 2 (the rows above), against SchemeAndStackFoundations and DerivedDeRhamCohomology on `main`; this pull request does not change either folder.
- Elaboration of `TauCetiRoadmap/PCurvature/Suggested.lean`: six `sorry` warnings, nothing else. The file is unchanged since `9433d5f`.
- Dependency check, run for this review: `depcheck: 51 roadmaps, 177 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against cb366628780b`.
- Automatic checks: all passed. No file changed outside the pull request's own folders. Against the merge base: no layer or item removed or retitled (5 layers, 0 headings changed).
- Pull request's text: the title counts fifteen roadmaps and the table has fifteen rows, one per changed folder. The PCurvature row's last sentence states this round's change (the label of §0.29 "instead of a name found nowhere"); its other sentences hold at this head: the contracts name the pins `9a422c5b` and `f98bd9c3`, which are the manifest's; `Suggested.lean` has no Layer 0 or Layer 1 section, 10 declarations removed and 3 added against the merge base (`horizontalSections`, `cartier_descent`, `pCurvature_eq_zero_iff_span`). No sentence contradicted, no change left unstated.

Overlap check: read AlgebraicFoliations (open), GaussManinAndKatzPCurvature and GroupSchemesOverABase (on `main`); the third list is empty; nothing shared. The change adds no object.

Source independence: changed passages only; 2 passages compared with 0 sources (the two changed sentences cite a supplier's label and no source); the arrangement was not compared, since no layer is added, removed or reordered; largest share Katz 1970.

Research link: Layers 0–2 are the affine `p`-curvature and Cartier descent of Katz 1970, §5, used there for the local monodromy theorem and in Katz 1972 for the `p`-curvature formula; Layer 4 is the rank-one Grothendieck–Katz case (Honda 1981; Bostan–Caruso–Roques 2024). Rests on the README's *Research context* and Katz 1970 as read.

Scope: mainstream mathematics — Katz 1970, Publ. Math. IHÉS 39 (1970), verified on the Numdam scan; Bostan–Caruso–Roques, Bulletin of the AMS (the arXiv record of 2304.05061 says it is to appear there; the volume and year come from the README); Jacobson 1937 and 1941, Trans. AMS, and Honda 1981, Academic Press, as the README gives them, not opened.

## Not verifiable

- Jacobson 1941 (the locator of 0.2) and Katz 1972 (*Invent. Math.* 18): not opened this round; both are cited only in untouched text outside the change.

## Source issues

- none

## For the human reviewers

- none
