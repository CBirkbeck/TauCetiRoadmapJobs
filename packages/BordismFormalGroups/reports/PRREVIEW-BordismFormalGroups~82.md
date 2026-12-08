# Review of BordismFormalGroups (pull request #4352 at 2279c5e)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines in this folder since `cdf5b6b`, which also reads the pull request's title and description against this head. The folder's change against `main` is still six one-word replacements ("moment" to "momentum") in `TauCetiRoadmap/BordismFormalGroups/README.md`; no statement, hypothesis, locator, layer, heading or Lean declaration changes, and the description agrees with this head for this folder, including its sentence that the completed roadmaps are left alone. No finding; two small corrections (one carried over on untouched text, one on the description's list of derived terms) and no format note, none blocking. One naming question is left to the human reviewers.

## C01 — Untouched text: the geometric instantiation of F6.7 that 6.7 places in ConvexityToric T2 is not stated there

In `TauCetiRoadmap/BordismFormalGroups/README.md`, the second paragraph of 6.7 (line 3679, "Construct the geometric instantiation in SymplecticGeometry/ConvexityToric T2 … Retain the full integral MU-module momentum-filtration application"), the overview (lines 137–140) and the last sentence of the downstream consumers (line 3732) say that ConvexityToric T2 instantiates the module-extension nullhomotopy. A reader who follows the pointer finds nothing: `TauCetiRoadmap/SymplecticGeometry/ConvexityToric/README.md` at this head names neither BordismFormalGroups nor F6.7 and has no MU-module statement. The pull request changed one word in each of these sentences and did not write the claim, so this is for a separate pull request: either ConvexityToric's Layer 2 gains the instantiation as a target with a `*Needs:*` line naming F6.7, or 6.7 says that the geometric instantiation is outside this roadmap and names what a consumer must supply (the stable-stratum cofibre, `j`, the diagonal Thom/Euler homotopy, the finite-piece decomposition of A).

## C02 — The description's list of derived terms omits the two that this folder renames

The description's sentence "The derived terms follow: momentum image, polytope, polygon, cone, cocycle, defect, equation, value, level, fibre, component and stratification, …" does not cover three of the six replacements here: "finite moment filtration" (README line 140), "moment-filtration application" (line 3684) and "moment-stratum extension nullhomotopy" (line 3662) become "momentum filtration", "momentum-filtration" and "momentum-stratum". A reader checking the rename against the list would take these for unintended. Adding "filtration" and "stratum" to the list makes it describe this folder; the other three replacements (T2's title twice, "momentum map stratification") are covered as written.

## Previous findings

- none: the review of `cdf5b6b` had no finding (R-numbered remark). Its one small correction is not repaired (the passage is untouched) and is written again as C01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.7 (F6.7), module-extension nullhomotopy (the changed text names it) | general family; zero weight | `δq~0`, `qj~⊕eν_C` give `δ∘(⊕eν_C)~δqj~0`; F6.6 injectivity gives `[δ]=0`; zero weight: `eν=0`, identity reads `0~0` | agrees with Check 1 | none |
| 6.7, empty family; empty A | `Q=0`; `A=0` | `δ:0→ΣA` null, `A≃B`; triangle `0→B→Q→0`, `B≃Q`, `δ=0` | agrees with Check 2 | none |
| 6.7, rank zero | all `r_C=0` | `eν_C=1`, `qj~id_Q`, `δ~δqj~0` without F6.6; shifts `Σ^0` | agrees with Check 3 | none |
| Cross-reference "ConvexityToric T2, Morse–Bott and momentum map topology" (lines 138, 3680) | heading at head | `## Layer 2: Morse–Bott and momentum map topology` (ConvexityToric README line 326), old anchor kept on line 324 | titles agree | none |
| Rename in this folder | every "moment" in README and Lean file | head: 6 occurrences, all "momentum", 0 bare "moment"; base: the same 6 lines with "moment"; Lean file: 0 | complete; torus momentum map in all six | none |

The rows for the other statements stand as in the previous review, of `cdf5b6b`.

- Folder diff since `cdf5b6b`: 0 lines; against the merge base `109d9bc`: 12 lines (6 insertions, 6 deletions), README only.
- Source locators checked against the text: 0 (the changed passages carry none; no seeded target lies in them except 6.7, the roadmap's own lemma with no source locator).
- Library declarations opened: 0 new; the elaborated types of the 3 theorems and 1 definition are unchanged.
- Cross-roadmap citations resolved: ConvexityToric Layer 2 title (head); no id cited here is dropped by an open pull request.
- Record comparison with the README at the merge base: 6 layers, 0 removed, 0 retitled, 0 added; 0 headings and 0 Lean declarations changed.
- Dependency check output: `depcheck: 45 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Elaboration of `TauCetiRoadmap/BordismFormalGroups/Suggested.lean`: `sorry` the only warning (lines 75, 90, 116).
- Pull request text against the head: the pull request changes 21 files, all in the roadmap folders the description names and the SymplecticGeometry family index; nothing under `Completed/` ("The completed roadmaps are left alone" holds); BordismFormalGroups is named; no heading renamed here, so the anchor sentence asks nothing of this folder; no Lean file of this folder changes; "momentum map" is unhyphenated in all three places it occurs here.

Overlap check: read ChromaticHomotopyTheory, EllipticCohomology, GeneralAlgebraicKTheoryPartII; nothing shared (as in the review of `cdf5b6b`; the change adds no object). The one other open pull request that changes this folder merges cleanly with this head; the conflicts listed for the others lie in other folders, and the description states the order (they go first, the rename is reapplied).

Source independence: changed passages only; 6 changed passages compared, none carries a source locator and none is taken from a source (each is a one-word replacement in the roadmap's own sentence); arrangement not compared, since the diff adds, removes or reorders no layer, and the share of locators by source was not recounted.

Research link: The README's purpose and sources: Lazard's ring and Quillen's theorem on MU (Quillen 1969), Lubin–Tate deformations (Lubin–Tate 1966), Landweber exactness (Landweber 1976), and nilpotence and periodicity (Devinatz–Hopkins–Smith 1988; Hopkins–Smith 1998), the foundations of chromatic homotopy theory used by the elliptic cohomology and string orientation roadmaps.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Terminology.** Whether the project adopts "momentum map" for "moment map" across roadmaps while the Tau Ceti declarations keep `moment` in their names (as the description says) is a naming decision; this folder's Lean file is unaffected.
