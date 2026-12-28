# Review of BraidedFusionAndModularData (pull request #6762 at a4d0364)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the head the previous review accepted, and the build, the dependency check and the section check pass at this head. The description now carries both corrections of the previous review (#6759 is named among the conflicting revisions, and #7707 is said to edit the [DGNO] entry). One small correction, not blocking: a further open revision of this roadmap, #9792, also adds a section numbered 3.4 and conflicts with this pull request, and the description does not mention it. Nothing is left for a human to decide beyond the final approval.

## C01 — The description does not mention #9792, which also adds a §3.4 to this README and conflicts with this pull request

A reader of the paragraph "Overlap and textual conflict with the other open revisions of BraidedFusionAndModularData" takes #6418, #6845, #7707 and #6759 to be the open pull requests that collide with this one. #9792 does too: at its head it adds `### 1.3 Braidings as sections of the centre`, `### 1.4 Categories with exactly two braidings` and `### 3.4 Modular identities over fields that split the category` to `TauCetiRoadmap/BraidedFusionAndModularData/README.md`. Its §3.4 has another subject than this pull request's `### 3.4 Nondegenerate subcategory factorization`, under the same id and at the same place (the end of Layer 3). A three-way merge of the two heads stops with two conflicts: at the end of Layer 3, where both insert their §3.4, and in the [DGNO] reference entry, which this pull request extends with its §3.4 locators and after which #9792 inserts a new entry [Nik19].

Only one of the two can keep the number: the second to merge renumbers its section to 3.5 and its citations with it. For this pull request those are the README's own mentions of 3.4 (the Checks, the supplier paragraphs, the [EGNO] and [DGNO] reference entries) and the citations `BraidedFusionAndModularData §3.4` in `TauCetiRoadmap/G2TensorCategoryReconstruction/README.md` and in this description. A sentence such as this would do: "#9792 also adds a section numbered 3.4 (modular identities over fields that split the category) at the end of Layer 3 of that README, and a reference entry after [DGNO]; the two conflict there. Whichever merges second takes 3.5 and renumbers its citations, in this PR's case including those in G2TensorCategoryReconstruction."

## Previous findings

The previous report (of `a4d0364`) had no finding; its two small corrections were on the description.

- C01 — repaired: "#6759, a dependency that merges first, also edits §0.2 and the FiniteTensorAndExactModuleCategories/TensorMoritaAndCentres supplier paragraph of that README; this PR rebases onto it, keeps its rewritten sentences on the braided Deligne product".
- C02 — repaired: "#7707 also edits the PivotalSpherical supplier paragraph and the [DGNO] reference entry of that README, the same entry this PR extends with its §3.4 locators."

## Verified sound

The folder's change since `a4d0364` is empty, so no statement changed; the row below recomputes the statement the description cites and C01 touches (§3.4).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §3.4: FPdim(D)·FPdim(D′) = FPdim(C)·FPdim(D ∩ C′); D″ = D ∨ C′; C ≃ D ⊠ D′ only for nondegenerate D | Symmetric C = Rep(S₃), D = Rep(C₂); toric code C = Z(Rep C₂), D = ⟨e⟩ = {1, e} | Rep(S₃): C′ = C, D′ = C; 2·6 = 12 = 6·2; D″ = C = D ∨ C′. Toric code: C′ = Vec, D′ = D (e is a boson; m, em do not centralize e); 2·2 = 4 = 4·1; D″ = D | Holds on both; D ∩ D′ = D ≠ Vec in the toric code, so the factorization is correctly not claimed there | None |

The rows for untouched statements stand as in the previous review, of `a4d0364`.

No section changed since `a4d0364`, so the table of supplier citations of §3.4 stands as in the earlier reviews (six citations, all on main).

- Description against the head: §3.4 and "From OcneanuRigidity" are the two headings the pull request adds to this folder (119 insertions, 3 deletions, no layer or Lean declaration removed), as the description says; the head (`a4d0364`), Lean toolchain (`v4.37.0-rc1`), Mathlib (`9a422c5`) and Tau Ceti (`f98bd9c`) it names are those of this head's manifest; main is at `ece7efb`, as it says; four files change, in the two folders named, and nothing outside them.
- Description against the other open revisions: the sentences on #6759 and #7707 now agree with what the previous review computed. #9792 read at its head (`de06a88`) and merged three-way with this head: two conflicts in this roadmap's README (C01). The other revision that changes this README, #6810, merges cleanly.
- The two Lean names the citation tool reports as found nowhere, `GeneralField.sMatrix_det_ne_zero_iff` and `GeneralField.verlinde_diagonalization`, are declared in `TauCetiRoadmap/BraidedFusionAndModularData/Suggested.lean` in the namespace `GeneralField`; they are text of main, not of this pull request.
- Dependency check output: `depcheck: 165 roadmaps, 1108 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against 8cfa2e6e30aa (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head: all passed, including the targeted build and the supplier-gap check; independent elaboration of `TauCetiRoadmap/BraidedFusionAndModularData/Suggested.lean` exited 0 with 15 `sorry` warnings and nothing else.
- Merge-base comparison: 4 layers at the merge base, none removed, retitled or renumbered at this head; no unit of the folder changes fingerprint.
- Filed text: none found.

Overlap check: read PivotalSpherical, TensorMoritaAndCentres and ConcreteFusionCategories on main as in the previous review, and this roadmap's README at the head of #9792; nothing shared beyond what the description states for #6418 and #6845: the §3.4 of #9792 (modular identities over splitting fields) and its §§1.3–1.4 (braidings as sections of the centre) are other objects than the nondegenerate factorization, sharing only the id 3.4 (C01). No id cited here is dropped by an open pull request and none is dropped here.

Source independence: changed passages only; the folder has no changed passage since `a4d0364`, so 0 passages compared with 0 sources at this round; EGNO keeps the largest share, 20 of 29 bracketed source citations before References. Contents comparison not repeated: no layer was added, removed or reordered.

Research link: §3.4 is Müger's decomposition of a braided fusion category along a nondegenerate subcategory in the pivot-free form of Drinfeld–Gelaki–Nikshych–Ostrik (2010), used in the classification of braided fusion categories and here by the G₂ small-level reconstruction; rests on the README's sources and DGNO §3.

Scope: mainstream mathematics — the added §3.4 is Theorems 3.13 and 3.14 and Corollary 3.11 of Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. (N.S.) 16 (2010), 1–119 (venue verified from the DOI registry record; text read in the arXiv version); the roadmap's other targets rest on Etingof–Gelaki–Nikshych–Ostrik, AMS Surveys 205 (2015). No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description's validation claims about runs made elsewhere (the "56,105 jobs" build, the integration into `2da4c884`, the importing consumer and its axiom output, the scan of 111 section references) were not reproduced; only the head, the pins, the two checks and the elaboration of this folder's Lean file were checked here.

## Source issues

- none

## For the human reviewers

- none
