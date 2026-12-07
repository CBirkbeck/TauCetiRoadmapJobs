# Review of BordismFormalGroups (pull request #4352 at cdf5b6b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `5bf1356`. The change to this folder is six one-word replacements in `TauCetiRoadmap/BordismFormalGroups/README.md` ("moment" to "momentum" in the overview, in 6.7 and in the downstream consumers); no statement, hypothesis, locator, layer, heading or Lean declaration changes, and the cross-reference to ConvexityToric's Layer 2 title matches that heading as this pull request renames it. No finding; one small correction on untouched text (not blocking) and no format note. One point is left to the human reviewers: the pull request also edits a completed roadmap's README.

## C01 — Untouched text: the geometric instantiation of F6.7 that 6.7 places in ConvexityToric T2 is not stated there

In `TauCetiRoadmap/BordismFormalGroups/README.md`, the second paragraph of 6.7 (line 3679, "Construct the geometric instantiation in SymplecticGeometry/ConvexityToric T2 … Retain the full integral MU-module momentum-filtration application"), the overview (lines 137–140) and the last sentence of the downstream consumers (line 3732) say that ConvexityToric T2 instantiates the module-extension nullhomotopy. A reader who follows the pointer finds nothing: `TauCetiRoadmap/SymplecticGeometry/ConvexityToric/README.md` names neither BordismFormalGroups nor F6.7, has no MU-module statement, and its Layer 2 works with ordinary Borel cohomology only; this is so on `main` and at this head alike. The pull request changed one word in each of these sentences and did not write the claim, so this is for a separate pull request: either ConvexityToric's Layer 2 gains the instantiation as a target with a `*Needs:*` line naming F6.7, or 6.7 says that the geometric instantiation is outside this roadmap and names what a consumer must supply (the stable-stratum cofibre, `j`, the diagonal Thom/Euler homotopy, the finite-piece decomposition of A).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.7 (F6.7), module-extension nullhomotopy (sampled; the changed text names it) | general family; zero weight | `δq~0` and `qj~⊕eν_C` give `δ∘(⊕eν_C)~δqj~0`; F6.6 injectivity (6.6, line 3511) gives `[δ]=0`; zero weight: `eν=0`, identity `0~0`, no information | consistent with Check 1 | none |
| 6.7, empty family and empty A | `Q=0`; `A=0` | `δ:0→ΣA` null, `A≃B`; triangle `0→B→Q→0`, `B≃Q`, `δ=0` | consistent with Check 2 | none |
| 6.7, rank zero | `r_C=0` | `eν_C=1`, so `qj~id`, `δ=δqj~0` without F6.6; shift `Σ^0` | consistent with Check 3 | none |
| Cross-reference "ConvexityToric T2, Morse–Bott and momentum map topology" (lines 138, 3680) | heading at this head; heading on `main` | head: `## Layer 2: Morse–Bott and momentum map topology` (ConvexityToric README line 324); main: "moment-map"; both renamed by this pull request | titles agree at head | none |
| Rename scope in this folder | all occurrences of "moment" in the README | 6 occurrences at head, all "momentum"; 0 of "moment" left; all six refer to the torus momentum map of ConvexityToric, none to moments of measures | rename complete and of the right notion | none |
| `Suggested.lean` headline statements (height classification, invariant primes, Lubin–Tate) | diff against merge base | 0 lines changed; 3 theorems and 1 definition elaborate, 3 `sorry` warnings only | unchanged | none |

- Source locators checked against the text: 0 (the changed passages carry none; 6.7 is the roadmap's own lemma, a formal consequence of 6.6 and GeneralizedCohomology G5.7).
- Library declarations opened: 0 new; elaborated signatures of the 4 declarations compared with the unchanged README statements, no binder lost.
- Cross-roadmap citations resolved: ConvexityToric Layer 2 title (head); GeneralizedCohomology G5.5 and G5.7 exist on `main` (README section 5.5 at line 3613; G5.7 cited at lines 67, 1035, 1936).
- Record comparison with the README at the merge base: 6 layers, 0 removed, 0 retitled, 0 added; 0 headings and 0 Lean declarations changed.
- Dependency check output: `depcheck: 50 roadmaps, 220 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/BordismFormalGroups/Suggested.lean`: exit 0, `sorry` the only warning (lines 75, 90, 116).
- Pull request text against the head for this folder: the description names BordismFormalGroups among the renamed roadmaps, says lines are not rewrapped and that cross-references to T2's title change together; all three hold here.
- Other open pull requests touching this folder: one merges cleanly with this head; the conflicts listed for the others lie in other folders.

Overlap check: read ChromaticHomotopyTheory, EllipticCohomology, GeneralAlgebraicKTheoryPartII; nothing shared (each cites BordismFormalGroups F1–F6.5 as a supplier; none owns or cites F6.7, and the change adds no object).

Source independence: changed passages only; 6 changed passages compared, none carries a source locator and none is taken from a source (each is a one-word replacement in the roadmap's own sentence); arrangement not compared, since the diff adds, removes or reorders no layer, and the share of locators by source was not recounted.

Research link: The README's purpose and sources: Lazard's ring and Quillen's theorem on MU (Quillen 1969), Lubin–Tate deformations (Lubin–Tate 1966), Landweber exactness (Landweber 1976), and nilpotence and periodicity (Devinatz–Hopkins–Smith 1988; Hopkins–Smith 1998), the foundations of chromatic homotopy theory used by the elliptic cohomology and string orientation roadmaps.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged `Completed/AnalyticToricGeometry/README.md`; the change there is the same one-word rename ("symplectic moment maps" to "symplectic momentum maps", line 48) in a completed roadmap's scope sentence, which the description announces, and it does not bear on this folder. It is reported to the human reviewers below.

## Source issues

- none

## For the human reviewers

- **Scope of the pull request.** It also changes `Completed/AnalyticToricGeometry/README.md` (line 48, one word, the same rename), a completed roadmap that no per-folder review of this pull request covers; the description announces it.
- **Terminology.** Whether the project adopts "momentum map" for "moment map" across roadmaps while the Tau Ceti declarations keep `moment` in their names (as the description says) is a naming decision; this folder's Lean file is unaffected.
