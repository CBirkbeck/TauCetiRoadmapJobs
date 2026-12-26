# Review of BraidedFusionAndModularData (pull request #6762 at a4d0364)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the head the previous review accepted, and the build, the dependency check and the section check pass at this head. This round read the pull request's description against the head and against the other open revisions of this roadmap: two small corrections, both in the paragraph on textual conflicts (it omits #6759, and it names the wrong reference entry for #7707), none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The description's paragraph on conflicting revisions of this README omits #6759

A reader of the paragraph "Overlap and textual conflict with the other open revisions of BraidedFusionAndModularData" concludes that #6418, #6845 and #7707 are the only open pull requests whose edits to `TauCetiRoadmap/BraidedFusionAndModularData/README.md` collide with this one ("Whichever of the three merges later rebases onto the others"). #6759 also edits that README: it rewrites the sentence of §0.2 on the braided Deligne product and the last two lines of the paragraph "From FiniteTensorAndExactModuleCategories and TensorMoritaAndCentres" ("The braided Deligne refinement and the equal-FP-dimension fully faithful equivalence criterion are constructed in 0.2 and 1.2 here"). This pull request appends its §3.4 supplier sentences directly after those two lines, and a three-way merge of the two heads against main stops there with one conflict.

The order is already fixed, since the description lists #6759 among the suppliers that merge first; only the conflict is unstated. A sentence such as this would do: "#6759, a dependency that merges first, also edits §0.2 and the FiniteTensorAndExactModuleCategories/TensorMoritaAndCentres supplier paragraph of that README; this PR rebases onto it, keeps its rewritten sentences on the braided Deligne product, and appends the §3.4 sentences after them."

## C02 — #7707 edits the [DGNO] reference entry, not the [EGNO] one

The description says "#7707 also edits the PivotalSpherical supplier paragraph and the [EGNO] reference entry of that README." At the head of #7707 the [EGNO] entry is main's, unchanged; the entry it extends is [DGNO] (it adds "Lemma 3.31 for invertible objects and tensor automorphisms of the identity" after "Proposition 3.7 for the pivot-free general characteristic-zero criterion"), which is the same line this pull request extends with its §3.4 locators. The three-way merge has two conflicts, in the PivotalSpherical supplier paragraph and in the [DGNO] entry, and none in [EGNO]. Replace "[EGNO]" by "[DGNO]" in that sentence, so that whoever rebases looks at the right entry.

## Previous findings

The previous report (of `a01076c`) had no finding, no small correction and no format note; its two bullets recorded repairs of an earlier round.

- C01 (earlier round) — repaired, with the slip of C02 above: "#7707 also edits the PivotalSpherical supplier paragraph and the [EGNO] reference entry of that README. Whichever merges later rebases and keeps both additions."
- N01 (earlier round) — repaired: §3.4 and the supplier paragraph are unchanged since `a01076c`; TensorMoritaAndCentres §1.1 is cited for the simple-unit criterion, [EGNO] Corollary 9.3.3 for semisimplicity.

## Verified sound

The folder's change since `a01076c` is empty, so no statement changed; the row below recomputes the statement the description cites (§3.4).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §3.4: FPdim(D)FPdim(D′) = FPdim(C)FPdim(D ∩ C′); D″ = D ∨ C′; factorization only for nondegenerate D | Symmetric C = Rep(S₃), D = Rep(C₂); toric code C = Z(Rep C₂), D = ⟨e⟩ | Rep(S₃): D′ = C, 2·6 = 12 = 6·2; D″ = C = D ∨ C′. Toric code: D′ = D, 2·2 = 4·1; D″ = D; D ∩ D′ = D ≠ Vec, D ⊠ D′ ≄ C not claimed | Holds on both; degenerate D excluded by the hypothesis | None |

The rows for untouched statements stand as in the previous review, of `a01076c`.

No section changed since `a01076c`, so the table of supplier citations of §3.4 stands as in the previous review (six citations, all on main).

- Description against the head: §3.4 and "From OcneanuRigidity" are the two headings the pull request adds to this folder (119 insertions, 3 deletions, no layer or Lean declaration removed), as the description says; the suppliers it names for §3.4 are on its `*Needs:*` line; the head, Lean toolchain (`v4.37.0-rc1`), Mathlib (`9a422c5`) and Tau Ceti (`f98bd9c`) it names are those of this head's manifest; four files change, in the two folders named.
- Description against the other open revisions: #6418 §4.2 (the centralizer FP identity) and #6845 §§5.1–5.7 (finite versions) read at their heads and as described; #6759 and #7707 merged three-way against main with this head: 1 and 2 conflicts (C01, C02).
- Sibling folder: the change since `a01076c` is in `TauCetiRoadmap/G2TensorCategoryReconstruction/` only (§4.1 and one Lean statement, generalised to arbitrary fields); its citations of this roadmap (§§0.1, 0.2, 2.3, 3.1, 3.3, 3.4) are unchanged and all exist at this head. Nothing changes outside the two folders.
- Dependency check output: `depcheck: 157 roadmaps, 829 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against 8cfa2e6e30aa (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head: all passed, including the targeted build and the supplier-gap check; independent elaboration of `TauCetiRoadmap/BraidedFusionAndModularData/Suggested.lean` exited 0 with 15 `sorry` warnings and nothing else.
- Merge-base comparison: 4 layers at the merge base, none removed, retitled or renumbered at this head.
- Filed text: none found.

Overlap check: read PivotalSpherical, TensorMoritaAndCentres, ConcreteFusionCategories and OcneanuRigidity on main, and this roadmap's README at the heads of #6418, #6759, #6845 and #7707; Deligne fusion structure belongs to PivotalSpherical §6.4, the dual and simple-unit criterion to TensorMoritaAndCentres §1.1, the relative-centre carrier to OcneanuRigidity §1.1; the overlap of §3.4 with #6418 §4.2 and #6845 §§5.2–5.5 is stated in the description with its order; no id cited here is dropped by an open pull request and none is dropped here.

Source independence: changed passages only; the folder has no changed passage since `a01076c`, so 0 passages compared with 0 sources at this round; EGNO keeps the largest share, 20 of 29 bracketed source citations before References. Contents comparison not repeated: no layer was added, removed or reordered.

Research link: §3.4 is Müger's decomposition of a braided fusion category along a nondegenerate subcategory in the pivot-free form of Drinfeld–Gelaki–Nikshych–Ostrik (2010), used in the classification of braided fusion categories and here by the G₂ small-level reconstruction; rests on the README's sources and DGNO §3.

Scope: mainstream mathematics — the added §3.4 is Theorems 3.13 and 3.14 and Corollary 3.11 of Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. (N.S.) 16 (2010), 1–119 (venue verified from the DOI registry record; text read in the arXiv version); the roadmap's other targets rest on Etingof–Gelaki–Nikshych–Ostrik, AMS Surveys 205 (2015). No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description's validation claims about an external build ("56,105 jobs", the integration commit `2da4c884`, the importing consumer and its axiom output) describe runs made elsewhere; only the head, the pins and the elaboration of this folder's Lean file were checked here.

## Source issues

- none

## For the human reviewers

- none
