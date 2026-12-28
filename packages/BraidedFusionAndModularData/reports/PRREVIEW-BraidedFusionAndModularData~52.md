# Review of BraidedFusionAndModularData (pull request #6762 at a4d0364)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the head the previous review accepted, and the build, the dependency check and the section check pass at this head. The description now carries the one small correction of the previous review: it names #9792, the second section numbered 3.4, the two conflicts and which citations follow a renumbering, and each of those sentences agrees with the two heads. No finding, no small correction and no format note; nothing is left for a human to decide beyond the final approval.

## Previous findings

The previous report (of `a4d0364`) had no finding; its one small correction was on the description.

- C01 — repaired: "#9792 also edits that README: it adds §§1.3 and 1.4 and a different section under the same number, "3.4 Modular identities over fields that split the category", at the end of Layer 3, and inserts a new reference entry [Nik19]".

## Verified sound

The folder's change since `a4d0364` is empty, so no statement changed; the row below recomputes the statement the description cites (§3.4).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §3.4: for nondegenerate D ⊂ C, D ⊠ D′ ≃ C, and D′ nondegenerate iff C is; FPdim(D)·FPdim(D′) = FPdim(C)·FPdim(D ∩ C′) | Pointed: C = Semion ⊠ conjugate Semion, D = first factor; C = Semion ⊠ sVec, D = Semion; C = C(ℤ/4, q(a) = e^{2πi a²/8}), D = {0, 2} | First: D′ = second factor, 2·2 = 4·1, C and D′ both nondegenerate. Second: D′ = sVec = C′, 2·2 = 4·1, both degenerate. Third: b(a,2) = (−1)^a, D′ = D, 2·2 = 4·1, D ∩ D′ = D ≠ Vec | Holds on all three; in ℤ/4 no factorization exists (ℤ/4 ≠ ℤ/2 × ℤ/2) and none is claimed, D being degenerate | None |

The rows for untouched statements stand as in the previous review, of `a4d0364`.

No section changed since `a4d0364`, so the table of supplier citations of §3.4 stands as in the earlier reviews (six citations, all on main).

- Description against this folder: the *Needs:* line of §3.4 reads §§0.1, 0.2, 1.2, 2.3; FiniteTensorAndExactModuleCategories §0.5; PivotalSpherical §§6.4, 11.6; TensorMoritaAndCentres §§1.1, 3.1; OcneanuRigidity §1.1, as the description lists; the two headings the pull request adds here are §3.4 and "From OcneanuRigidity"; no layer or Lean declaration is removed; four files change, in the two folders named, nothing outside them.
- Description against #9792, read at its head (`de06a88`): its README has `### 1.3`, `### 1.4` and `### 3.4 Modular identities over fields that split the category`, and a [Nik19] entry directly after [DGNO]. A three-way merge of the two READMEs against main's stops with exactly two conflicts, at the end of Layer 3 and in the [DGNO] entry, as the description says. The mentions of 3.4 it lists for a renumbering are the ones this README has (heading, Checks, supplier paragraphs, [EGNO] and [DGNO] entries), and `TauCetiRoadmap/G2TensorCategoryReconstruction/README.md` cites `BraidedFusionAndModularData §3.4` on the *Needs:* line of its §4.2 and in its supplier contract.
- Description against the other open work: #6418, #6759, #6845 and #7707 conflict with this head in this README and are all named; #6810 merges cleanly; #6759 and #6755 are open, BMWAlgebras, OcneanuRigidity and PresentationsOfMonoidalCategories are on main; G2TensorCategoryReconstruction has eighteen numbered sections; the pins named (Lean `v4.37.0-rc1`, Mathlib `9a422c5`, Tau Ceti `f98bd9c`) are this head's.
- The two Lean names reported as found nowhere, `GeneralField.sMatrix_det_ne_zero_iff` and `GeneralField.verlinde_diagonalization`, are declared in `TauCetiRoadmap/BraidedFusionAndModularData/Suggested.lean` in the namespace `GeneralField`; they are text of main.
- Dependency check output: `depcheck: 168 roadmaps, 1149 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against 8cfa2e6e30aa (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head: all passed, including the targeted build and the supplier-gap check; independent elaboration of `TauCetiRoadmap/BraidedFusionAndModularData/Suggested.lean` exited 0 with 15 `sorry` warnings and nothing else. No unit of the folder changes fingerprint; 4 layers at the merge base, none removed or retitled.
- Filed text: none found.

Overlap check: read PivotalSpherical, TensorMoritaAndCentres and ConcreteFusionCategories on main as in the previous review, and this roadmap's README at the head of #9792; nothing shared beyond what the description states for #6418 and #6845. The §3.4 of #9792 is another object under the same id: the second to merge renumbers its addition and its citations, which the description now says. No id cited here is dropped by an open pull request and none is dropped here.

Source independence: changed passages only; the folder has no changed passage since `a4d0364`, so 0 passages compared with 0 sources at this round; EGNO keeps the largest share, 20 of 29 bracketed source citations before References. Contents comparison not repeated: no layer was added, removed or reordered.

Research link: §3.4 is Müger's decomposition of a braided fusion category along a nondegenerate subcategory in the pivot-free form of Drinfeld–Gelaki–Nikshych–Ostrik (2010), used in the classification of braided fusion categories and here by the G₂ small-level reconstruction; rests on the README's sources and DGNO §3.

Scope: mainstream mathematics — the added §3.4 is Theorems 3.13 and 3.14 and Corollary 3.11 of Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. (N.S.) 16 (2010), 1–119 (venue verified from the DOI registry record; text read in the arXiv version); the roadmap's other targets rest on Etingof–Gelaki–Nikshych–Ostrik, AMS Surveys 205 (2015). No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description's validation claims about runs made elsewhere (the "56,105 jobs" build, the integration into `2da4c884`, the importing consumer and its axiom output, the topic and fingerprint scripts at `f2487899`, the scan of 111 section references) were not reproduced; only the head, the pins, the two checks and the elaboration of this folder's Lean file were checked here.

## Source issues

- none

## For the human reviewers

- none
