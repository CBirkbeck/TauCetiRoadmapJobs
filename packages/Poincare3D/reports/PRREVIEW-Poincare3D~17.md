# Review of Poincare3D (pull request #7019 at 2d49d2d)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `4905b70`, whose subject is the pull request's title and description as they now stand. The folder is identical to the head the previous review accepted, and its whole change against `main` is still one line: the Dependencies paragraph of Layer 9 names MinimalSurfaces §6.3b for 9.5. The title, the opening paragraph, the row on this roadmap, the row on PCurvature (the only folder that changed since `4905b70`), the list of what is left out and the paragraph on the checks agree with the head. Accepted: no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous report (at `4905b70`) had no finding, no small correction and no format note. The folder has not changed since.
- The format note of an earlier review stays repaired: "Layer 1; AlgebraicTopology based-loop inputs; DifferentialGeometry smoothing; Riemannian area calculus; PDE/GMT weak compactness; MinimalSurfaces §6.3b (for 9.5)." (README line 1146).

## Verified sound

**Adversarial table.** The change since `4905b70` touches no statement of this folder. The rows cover the statement the description's row on this roadmap cites (9.5) and the sentences of the title and description, each against the head.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 9.5 inequality `A′ ≤ −4π − (ρ/2)A`, cited by the changed Dependencies line | `S²×S¹`, slice of radius `r` under Ricci flow: `r² = r₀² − 2t`, `R = 2/r²`, `ρ = R` | `A = 4πr²`, `A′ = −8π`; right side `−4π − (1/r²)·4πr² = −8π` | equality; constant and factor sharp | none |
| Description row "names MinimalSurfaces §6.3b for 9.5, as the *Needs* line of 9.5 does" | README lines 1099 (Needs of 9.5) and 1146; every other occurrence of §6.3b (lines 1071, 1073, 1702) | diff against `main`: 1 insertion, 1 deletion, line 1146 only; §6.3b on a Needs line at 1099 only | true | none |
| Title "to fifteen roadmaps"; opening "fourteen merged roadmaps" | roadmap folders in the diff against `main`; rows of the table | 15 folders, 18 files (15 READMEs, 3 Lean files); 15 rows; the PolynomialsOverFiniteFields row says it comes from another review: 14 + 1 | true, read with that row | none |
| "Nothing here changes what a target states" (for this folder) | headings, layers, Lean declarations at merge base `cb36662` and head | 15 layers on both sides; 0 headings and 0 declarations removed, added or restated; `Suggested.lean` identical | true | none |
| PCurvature row: seven theorems and four definitions leave `Suggested.lean`, three declarations of 2.0–2.2 enter; pins `9a422c5b`, `f98bd9c3` | the Lean diff of that folder against `main`; the manifest's revisions | removed: 7 theorems, `jacobsonLie`, `RestrictedLieAlgebra`, `pPow`, the instance, both layer headings; added: `horizontalSections`, `cartier_descent`, `pCurvature_eq_zero_iff_span`; manifest revisions begin `f98bd9c3`, `9a422c5b` | true | none |
| "0 … in the 15 changed READMEs"; "that of PCurvature removes declarations, adds the three of 2.0–2.2" | diffstat against `main` | 15 READMEs changed; Lean files changed: GraphDirectedSystemsAndSchiefsTheorem, PolynomialsOverFiniteFields, PCurvature | true | none |

The rows of the previous review for the untouched statements (the headlines 13.1, 14.1, 15.1, 15.2, the locators of 9.5) stand as in the previous review, of `4905b70`.

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 9 Dependencies (for 9.5) | MinimalSurfaces §6.3b | yes: "6.3b Branched minimal immersions of Riemann surfaces", on main and at this head (its README line 1428) | yes: branched minimal immersions of a Riemann surface into a Riemannian `m`-manifold, `m ≥ 3`, with their branch points | this pull request appends Checks-only needs to §6.3b's *Needs* line; its statement is unchanged |

- The folder's diff since `4905b70` is empty; against `main` it is one line of the README. No section, target or source is added, so the scope check is not repeated.
- Pull request text: the title and description on the pull request are those read here (same head, `2d49d2d`). The title, the opening paragraph, the row on this roadmap, the row on PCurvature, the "Left out" list and the "Checks run" paragraph were read against the head. No sentence is contradicted; no section, headline, declaration or supplier of this folder is removed, renumbered or added, so nothing is left unstated.
- Changes outside the listed folders: none (the diff against `main` restricted to everything else is empty).
- Seeded sample: no sampled target lies in changed text (there is none). The README flags no locator as unverified.
- Cross-roadmap citations resolved: 1 (MinimalSurfaces §6.3b, on main and at this head). Source locators read this round: 0 (no changed passage has one). No open pull request drops an id this README cites, and none other changes this folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings only (lines 37, 48, 69, 75); the file is unchanged, and its elaborated types are those the earlier review compared with the README.
- Dependency check: `depcheck: 51 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against cb366628780b (CYCLE, UNRESOLVED and HELD block)`. All automatic checks passed.
- Downstream use: not required for an incremental re-review; 9.6 and the extinction of Layer 11, which 9.5 feeds, are untouched.

Overlap check: read MinimalSurfacesInThreeManifolds, DiffeomorphismGroupsOfThreeManifolds, ScalarCurvatureAndHyperbolicVolume (open) and SingularRicciFlows, RicciFlow, RiemannianGeometry (main), as the previous review did; the folder and its one changed line own nothing new. Branched minimal immersions: owner MinimalSurfaces §6.3b, cited here. Filling area, discs under `π₂ = 0` and least sphere area: owner Poincare3D 9.2, 9.3, 9.5. Nothing else shared.

Source independence: changed passages only. The folder has no changed passage since `4905b70`, so 0 passages were compared; the one line changed against `main` is a list of supplier sections with no source wording. Largest share of the locators: Morgan–Tian. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap carries out Perelman's proof of the Poincaré conjecture (preprints 2002–03) as Morgan and Tian (2007) write it; 9.5, which the changed line cites, is their Lemmas 18.10–18.11, the `π₂` step of finite extinction. Rests on the README's summary and references and on Morgan–Tian Chapter 18 as read.

Scope: mainstream mathematics — Morgan and Tian, *Ricci Flow and the Poincaré Conjecture*, Clay Mathematics Monographs 3 (AMS and Clay Mathematics Institute, 2007), states every headline target; the series, volume and publishers were read on the published text's own cover; Perelman's arXiv preprints are taken up by that monograph and by Kleiner–Lott, Geometry & Topology 12 (2008).

## Not verifiable

- Nothing the change touches. Hildebrandt (1969), cited in untouched 9.3, is paywalled and cited by its locator alone.

## Source issues

- none

## For the human reviewers

- none
