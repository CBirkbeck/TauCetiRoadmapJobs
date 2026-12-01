# Review of StableHomotopyKTheory (pull request #3391 at 80333b9)

**Verdict:** accepted

**Summary.** An incremental re-review whose subject is the pull request's title and description: the folder has not changed since `f45d14a`, and against `main` it still differs in one link only, the OrthogonalSpinGroups link of the supplier contracts (README line 2854), which now points under `Completed/`. The title and description agree with this head for this folder: the description counts this roadmap once among the 20 repaired links to archived roadmaps, says no README target is removed or restated, counts 18 READMEs and 21 files, and gives the order against the two other open pull requests that change the folder. Accepted, with one small correction carried over in untouched text and no format notes; nothing is left for a human to decide.

## C01 — Untouched text: the supplier-contract preamble (README line 2758), the Downstream consumers row (line 2768) and Scope and ownership (line 2786) name a roadmap HomotopyTheoryOfCategories that does not exist

These lines name a roadmap HomotopyTheoryOfCategories, cite its "Layer 4" and its "§§2.3–2.4", and give it Theorem A for an arbitrary basic localizer. No roadmap of that name is on main, in the merge order or at the head of any open roadmap pull request, so a reader cannot follow any of the three citations. This pull request did not write these lines and the point does not block it. For a separate change there are two options: name the roadmap that is meant, if one is planned under another title, or rewrite the three passages to say only what this roadmap does not state (Theorem A for an arbitrary basic localizer) and drop the consumer row.

## Previous findings

The previous review, of `f45d14a`, had no finding (no R01).

- Its C01 (the roadmap HomotopyTheoryOfCategories named at lines 2758, 2768 and 2786) — not repaired: the three lines are unchanged at this head; it lies in text this pull request does not touch and is C01 above.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| Description, the count of repaired links to archived roadmaps ("fixed, all 20", this roadmap "(1)") | the eight per-roadmap counts; the folder's diff against `main` | 3 + 1 + 1 + 3 + 1 + 1 + 1 + 9 = 20; the folder's diff is 1 insertion and 1 deletion, the link of line 2854 | agrees |
| Description, "18 roadmap READMEs", "three `Suggested.lean` files", "the diff (21 files)" | diff of the merge base `e4921d5` against this head | 21 files, 121 insertions, 139 deletions: 18 READMEs and the `Suggested.lean` of ExpanderGraphs, LinearFormsInLogarithms and LocalVariationalFieldTheory | agrees |
| Description, "removes no target of a README", for this folder | headings and Lean declarations of the folder at `e4921d5` and at this head | 0 headings removed or added; 0 declarations removed, added or restated; 7 layers at both | agrees |
| Description, shared-folder order for this roadmap (this pull request, then #3027, then #2772) | the two other open pull requests that change the folder | both listed; the folder's change here is one link, which either can keep on rebase | stated; nothing left unstated |
| Changed link, line 2854 | path from `TauCetiRoadmap/StableHomotopyKTheory/`; main; the open revision of OrthogonalSpinGroups | `Completed/OrthogonalSpinGroups/README.md` exists at this head, is identical to main's, and is kept by the open revision | resolves |
| OrthogonalSpinGroups 0C as cited ("bilinear/quadratic base-change comparison") | 0C on main (line 368) and at the revision's head (line 516); 𝔽₂² with Q = xy; ℤ² with J = ⟨1⟩⊥⟨−1⟩ | over 𝔽₂: O(Q) = {id, swap}, order 2, but the polar form is alternating with isometry group SL₂(𝔽₂), order 6; over ℤ: norm ±1 vectors (±1,0), (0,±1), O(J) of order 4 | 0C's "2 invertible" is needed for the dictionary; §4.27 uses only the ring-level base change, which needs no 2⁻¹ |
| C01, the name HomotopyTheoryOfCategories | merge order; main; open heads; README | 0 lines in the merge order; no folder of that name on main or at an open head; README lines 2758, 2768, 2786 | the cited roadmap does not exist |

The rows of the previous review for untouched statements stand as in the previous review, of `f45d14a`.

- Source locators checked against the text: none. The folder is unchanged since `f45d14a` and the change against `main` carries no locator; the seeded sample lies wholly in untouched text.
- Library declarations opened at the pins: Tau Ceti `TauCeti.BilinForm.isometryGroup` (`TauCeti/LinearAlgebra/BilinearForm/Isometry.lean` line 183) and `TauCeti.BilinForm.isometryGroupBaseChange` (same file, line 326).
- Cross-roadmap citations resolved: OrthogonalSpinGroups 0C on main and at its open revision; HomotopyTheoryOfCategories resolved nowhere (C01).
- Pull request's text: the title, the whole description and its merge-order block were read against this head; no sentence about this folder is contradicted and no change to this folder is unstated. The earlier insertion and deletion counts are no longer in the description.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 42 roadmaps, 350 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the eighteen folders this pull request owns.
- Elaboration: `Suggested.lean` is unchanged and elaborates at the pins with 11 `sorry` warnings and nothing else.
- Record: the README at `e4921d5` and at this head differ only in the link of line 2854. No layer or item is removed, renumbered or retitled.
- Overlap check: read GeneralAlgebraicKTheory, GeneralizedCohomology, AlgebraicTopology; nothing shared with respect to the change. The base change of bilinear-form isometry groups is owned by OrthogonalSpinGroups 0C (on main, archived), which this roadmap cites.
- Source independence: changed passages only. One passage compared (the changed link, a relative path with no source wording) with 0 sources, none shared; largest share W IV, as an earlier review counted (109 of about 234 lines carrying a locator, not recounted); contents not compared, since no layer is added, removed or reordered.
- Research link: the roadmap is the homotopy foundation of Quillen–Waldhausen algebraic K-theory: Quillen's Theorems A and B and the plus and S⁻¹S constructions (Quillen 1973), Waldhausen's K-theory (1985), and, in §7.31, Pstrągowski's synthetic spectra (2018). This rests on the README's overview and references.

## Not verifiable

- Seeded sample targets 1.5, 1.6, 1.16, 1.32, 2.14, 2.15, 3.1, 3.20, 3.28, 3.29, 3.35, 4.8, 4.15, 4.19 and 7.2: they lie in text unchanged since `f45d14a` and untouched by this pull request, so this incremental re-review did not open their locators.

## Source issues

- none

## For the human reviewers

- none
