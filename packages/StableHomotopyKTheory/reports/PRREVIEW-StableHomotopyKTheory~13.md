# Review of StableHomotopyKTheory (pull request #3391 at f45d14a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `e4921d5`. The folder is unchanged since the head the previous review read; the one change is still the OrthogonalSpinGroups link in the supplier contracts (README line 2854), which now points under `Completed/`. That path resolves on main, milestone 0C there is the bilinear dictionary with the ring-level base change of isometry groups that the README cites it for, and the open revision of that roadmap keeps both the folder and 0C. The description now gives the right size for the diff, so the previous review's first small correction is repaired. No layer, item, supplier or Lean declaration changes; the dependency check is clean and `Suggested.lean` elaborates with `sorry` as its only warning. Accepted, with one small correction in untouched text and no format notes, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: README, the supplier-contract preamble (line 2758), the Downstream consumers row (line 2768) and Scope and ownership (line 2786) name a roadmap HomotopyTheoryOfCategories that does not exist

These lines name a roadmap HomotopyTheoryOfCategories, cite its "Layer 4" and its "§§2.3–2.4", and give it Theorem A for basic localizers. No roadmap of that name is on main, in the merge order or at the head of any open roadmap pull request, so a reader cannot follow any of the three citations. This pull request did not write these lines. For a separate pull request there are two options: name the roadmap that is meant, if one is planned under another title, or rewrite the three passages to say only what this roadmap does not state (Theorem A for an arbitrary basic localizer) and drop the consumer row.

## Previous findings

The previous review had no finding. Its C01 (the description gave the diff as "64 insertions, 40 deletions") is repaired: the description now says "(77 insertions, 52 deletions)", and the diff from `e4921d5` to this head is 19 files, 77 insertions and 52 deletions (18 READMEs and one `Suggested.lean`, as its first sentence says). Its C02 lies in untouched text and still stands; it is C01 above.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| Changed link, line 2854 | path from `TauCetiRoadmap/StableHomotopyKTheory/`; main `244e895`; the open revision of OrthogonalSpinGroups | `../../Completed/OrthogonalSpinGroups/README.md` exists at head and on main; `TauCetiRoadmap/OrthogonalSpinGroups/` exists on neither; the revision keeps `Completed/OrthogonalSpinGroups/` | resolves, and survives the revision |
| OrthogonalSpinGroups 0C as cited ("bilinear/quadratic base-change comparison") | 0C on main (line 368) and at the revision's head (line 516) | both: O(Q) ≃* O(polarBilin Q) when 2 is invertible, plus O(β) →* O(β.baseChange S) over a commutative ring | citation matches 0C |
| 0C's dictionary, degenerate characteristic | 𝔽₂², Q = xy, B = polarBilin Q | O(Q) = {id, swap}, order 2; B alternating nondegenerate, O(B) = SL₂(𝔽₂), order 6 | groups differ; 0C's "2 invertible" is needed, and §4.27 uses only the ring-level map |
| 0C as §4.27 uses it, over ℤ | J = ⟨1⟩⊥⟨−1⟩ | vectors of norm ±1: (±1,0), (0,±1); O_ℤ(J) = {diag(±1,±1)}, order 4, injecting into O(1,1)(ℝ) | base change needs no 2⁻¹; pinned `isometryGroupBaseChange` realises it |
| §4.27 cofinality (the consumer of 0C) | L = 0, ⟨1⟩, E₈ | L⊥(−L)⊥J: rank 2, 4, 18; signature (1,1), (2,2), (9,9); odd, indefinite, unimodular, so ≅ J¹, J², J⁹ | holds; agrees with its Checks |
| C01, the name HomotopyTheoryOfCategories | merge order; main; README | 0 lines in the merge order; no folder of that name on main; README lines 2758, 2768, 2786 | the cited roadmap does not exist |

- Source locators checked against the text: none. The change carries no locator, and the seeded sample lies in text that the change neither touches nor affects.
- Library declarations opened at the pins: Tau Ceti `TauCeti.BilinForm.isometryGroup` (`TauCeti/LinearAlgebra/BilinearForm/Isometry.lean` line 183) and `isometryGroupBaseChange` (documented there at lines 55 and 70).
- Cross-roadmap citations resolved: OrthogonalSpinGroups 0C on main and at its open revision; all 11 distinct relative links of the README resolve at this head.
- Pull request's text: lists StableHomotopyKTheory once under the archived-roadmap link repair, says no README target is added, removed or restated, and gives the order against the two other open pull requests that change this roadmap; the head agrees with each.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 42 roadmaps, 350 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the eighteen folders this pull request owns.
- Elaboration: `Suggested.lean` is unchanged and elaborates at the pins with 11 `sorry` warnings and nothing else.
- Record: the README at `e4921d5` and at this head differ only in the link of line 2854. No layer or item is removed, renumbered or retitled, and no Lean declaration is added, removed or restated.
- Overlap check: read GeneralAlgebraicKTheory, GeneralizedCohomology, AlgebraicTopology; nothing shared with respect to the change. The base change of bilinear-form isometry groups is owned by OrthogonalSpinGroups 0C (on main, archived), which this roadmap cites.
- Source independence: changed passages only. One passage compared (the changed link, a relative path with no source wording) with 0 sources, none shared; largest share W IV, as the previous review counted (109 of about 234 lines carrying a locator, not recounted); contents not compared, since no layer is added, removed or reordered.
- Research link: the roadmap is the homotopy foundation of Quillen–Waldhausen algebraic K-theory: Quillen's Theorems A and B and the plus and S⁻¹S constructions (Quillen 1973), Waldhausen's K-theory (1985), and, in §7.31, Pstrągowski's synthetic spectra (2018). This rests on the README's overview and references.

## Not verifiable

- Seeded sample targets 1.5, 1.10, 1.15, 1.16, 2.6, 2.12, 3.22, 4.8, 4.27, 5.5, 7.10, 7.12, 7.18, 7.21 and 7.34: they lie in text that the change neither touches nor alters, so this review of the change did not check their locators. For 4.27, which names OrthogonalSpinGroups 0C, the mathematics was recomputed (table above) but its locator (HK III Section 3.2) was not opened.

## Source issues

- none

## For the human reviewers

- none
