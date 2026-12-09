# Review of BordismFormalGroups (pull request #4352 at 22651bd)

**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `2279c5e`: one import line of `TauCetiRoadmap/BordismFormalGroups/Suggested.lean`, which arrived with the merge of `main` and its bump of the library pins; against `main` the folder's change is still six one-word replacements ("moment" to "momentum") in the README. The new import names a module that exists at the pin and the file elaborates. No finding; four small corrections (two carried over, two that the new pin brings: the pinned Tau Ceti now proves the Lazard classification headline and has its own ⋆-isomorphism predicate), none blocking, and none of the four about lines this pull request wrote in this folder. One naming question is left to the human reviewers.

## C01 — Untouched text: the geometric instantiation of F6.7 that 6.7 places in ConvexityToric T2 is not stated there

In `TauCetiRoadmap/BordismFormalGroups/README.md`, the second paragraph of 6.7 (line 3679, "Construct the geometric instantiation in SymplecticGeometry/ConvexityToric T2 … Retain the full integral MU-module momentum-filtration application"), the overview (lines 137–140) and the last sentence of the downstream consumers (line 3732) say that ConvexityToric T2 instantiates the module-extension nullhomotopy. A reader who follows the pointer finds nothing: `TauCetiRoadmap/SymplecticGeometry/ConvexityToric/README.md` at this head names neither BordismFormalGroups nor F6.7 and has no MU-module statement. The pull request changed one word in each of these sentences and did not write the claim, so this is for a separate pull request: either ConvexityToric's Layer 2 gains the instantiation as a target with a `*Needs:*` line naming F6.7, or 6.7 says that the geometric instantiation is outside this roadmap and names what a consumer must supply (the stable-stratum cofibre, `j`, the diagonal Thom/Euler homotopy, the finite-piece decomposition of A).

## C02 — The description's list of derived terms omits the two that this folder renames

The description's sentence "The derived terms follow: momentum image, polytope, polygon, cone, cocycle, defect, equation, value, level, fibre, component and stratification, …" does not cover three of the six replacements here: "finite moment filtration" (README line 140), "moment-filtration application" (line 3684) and "moment-stratum extension nullhomotopy" (line 3662) become "momentum filtration", "momentum-filtration" and "momentum-stratum". A reader checking the rename against the list would take these for unintended. Adding "filtration" and "stratum" to the list makes it describe this folder.

## C03 — The pinned Tau Ceti now proves the Lazard classification that `Suggested.lean` still states with `sorry`

With the pins this head inherits from `main`, `nonempty_formalGroupIso_iff_height_eq` (line 75 of `TauCetiRoadmap/BordismFormalGroups/Suggested.lean`) asks an implementer for nothing: `FormalGroup.height_eq_height_iff_nonempty_formalGroupIso` in `TauCeti/RingTheory/FormalGroup/Height/Classification.lean` is the same statement with the two sides exchanged (same `[Field K] [IsSepClosed K]`, `[CharP K p]`, `[F.IsComm] [G.IsComm]`), and on a copy of the file that imports that module the theorem closes with `(FormalGroup.height_eq_height_iff_nonempty_formalGroupIso F G).symm`. The README's item in 1.5 (lines 495–506) and the module docstring still present it as open. The file is `main`'s, not this pull request's, so this is for a separate pull request: keep the item of 1.5 with its statement, add the line `` *In Tau Ceti:* `FormalGroup.height_eq_height_iff_nonempty_formalGroupIso` `` to it, and take the restatement out of `Suggested.lean` (its docstring then lists the classification with the other theorems of the pinned library).

## C04 — The definition `IsStarIso` of `Suggested.lean` is now the pinned `TauCeti.FormalGroupIso.IsStarIso`

The local predicate (line 101, "forward series reduces along `π` to `X`") has the same body as the class `TauCeti.FormalGroupIso.IsStarIso` of `TauCeti/RingTheory/FormalGroup/Deformation/StarIso.lean` at the pin, whose field is `e.toHom.toPowerSeries.map π = X`. The Lubin–Tate headline can be stated on the library's predicate (`e.IsStarIso π`), so the local definition is no longer needed to make it statable; the universality itself stays open (the pinned `Deformation/LubinTate.lean` says that it is not proved there). Also inherited from `main` and for a separate pull request: import that module, state the headline with the library's predicate and drop the local definition.

## Previous findings

- none: the review of `2279c5e` had no finding (R-numbered remark). Its two small corrections are not repaired (the passages and the description are unchanged) and are written again as C01 and C02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| F1 classification (`nonempty_formalGroupIso_iff_height_eq`; its carrier `TauCeti.FormalGroupIso` comes from the changed import) | `F = G`; additive vs multiplicative law, `p = 2`; one-tactic probe | `F=G`: identity iso, equal heights, true↔true; heights `⊤` vs `1`, no iso (an iso preserves height), false↔false; probe closes with one pinned theorem | true; proved at the pin | C03 |
| Changed import `TauCeti.RingTheory.FormalGroup.Hom.Basic` | module at the pin | `Hom.lean` absent, `Hom/Basic.lean` present; `structure FormalGroupIso` declared there | import resolves | none |
| `IsStarIso` (used by the Lubin–Tate headline) | identity iso with any `π`; pinned class | identity: forward series `X`, maps to `X`, holds; pinned field `e.toHom.toPowerSeries.map π = X`, the same equation | same predicate as the pin's | C04 |
| Rename in this folder | every "moment" in README and Lean file | 6 occurrences, all "momentum"; base has the same 6 lines with "moment"; Lean file: 0 | complete | none |

The rows for the other statements stand as in the previous review, of `2279c5e`.

- Folder diff since `2279c5e`: 2 lines (the import line, from the merge of `main`); against `main`: 12 lines (6 insertions, 6 deletions), README only; `Suggested.lean` is identical to `main`'s.
- Source locators checked against the text: 0 (the changed line carries none; no seeded target lies in it).
- Library declarations opened at the pin: `FormalGroupIso` (`Hom/Basic.lean`), `FormalGroup.height_eq_height_iff_nonempty_formalGroupIso` (`Height/Classification.lean`), `TauCeti.FormalGroupIso.IsStarIso` and `eq_of_isStarIso` (`Deformation/StarIso.lean`), `FormalGroup.lubinTateLaw` (`Deformation/LubinTate.lean`, universality not proved), `eq_iSup_heightIdeal_of_map_rightUnit_eq_map_C` (`CoordinateChange/Invariant.lean`, a partial step toward the Landweber headline, which stays open), `TauCeti.FormalGroupIso.eq_of_map_residue_eq` (`Rigidity.lean`).
- Cross-roadmap citations resolved: ConvexityToric Layer 2 title at this head ("Morse–Bott and momentum map topology"); no id cited here is dropped by an open pull request.
- Record comparison with the README at the merge base: 6 layers, 0 removed, 0 retitled, 0 added; 0 headings and 0 Lean declarations changed.
- Dependency check output: `depcheck: 36 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Elaboration of `TauCetiRoadmap/BordismFormalGroups/Suggested.lean`: `sorry` the only warning (lines 75, 90, 116). Probe copy with the classification closed by the pinned theorem: `sorry` warnings on the other two theorems only.
- Pull request text against the head: 22 files changed, all in the roadmap folders the description names and the SymplecticGeometry family index; nothing under `Completed/`; no Lean file of this folder changes against `main`; the three Lean files the pull request changes are in other folders.

Overlap check: read ChromaticHomotopyTheory, EllipticCohomology, GeneralAlgebraicKTheoryPartII; nothing shared (as in the review of `2279c5e`; the change adds no object). The conflicts listed for other open pull requests lie in other folders, and the description states the order (they go first, the rename is reapplied).

Source independence: changed passages only; 1 changed passage (an import line) compared, it carries no source locator and no prose; arrangement not compared, since the diff adds, removes or reorders no layer, and the share of locators by source was not recounted.

Research link: The README's purpose and sources: Lazard's ring and Quillen's theorem on MU (Quillen 1969), Lubin–Tate deformations (Lubin–Tate 1966), Landweber exactness (Landweber 1976), and nilpotence and periodicity (Devinatz–Hopkins–Smith 1988; Hopkins–Smith 1998), the foundations of chromatic homotopy theory used by the elliptic cohomology and string orientation roadmaps.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Terminology.** Whether the project adopts "momentum map" for "moment map" across roadmaps while the Tau Ceti declarations keep `moment` in their names (as the description says) is a naming decision; this folder's Lean file is unaffected.
