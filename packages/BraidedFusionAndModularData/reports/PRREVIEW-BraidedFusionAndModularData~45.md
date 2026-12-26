# Review of BraidedFusionAndModularData (pull request #6762 at a01076c)
**Verdict:** accepted

**Summary.** Accepted: the revised simple-unit argument cites the supplier that states it, and semisimplicity remains a correctly sourced target. The previous description correction and format note are repaired. This incremental review leaves no findings, small corrections or format notes, and no additional question for human reviewers.

## Previous findings

The previous report had no blocking findings.

- C01 — repaired: the description now names #7707 and says that whichever merges later rebases and keeps both additions.
- N01 — repaired: §3.4, lines 290–295, applies TensorMoritaAndCentres §1.1's simple-unit criterion and uses EGNO Corollary 9.3.3 for semisimplicity; the supplier paragraph, lines 409–416, agrees.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §3.4: regular action is indecomposable; dual unit simple | C = Rep(C₂), D = Vec; regular action on simples 1, ε | Tensoring by ε exchanges 1 and ε: one orbit; End(unit of dual) = k, dimension 1 | Criterion applies | Supplier now cited |
| Supplier criterion requires indecomposability | Vec acting on M = Vec ⊕ Vec | Two invariant components; dual unit = E₁₁ ⊕ E₂₂; End(unit) = k², dimension 2 | Non-simple unit excludes wrong model | None |
| §3.4: semisimplicity completes fusion | C = Rep(C₂); D = Vec and D = C, characteristic zero | Relative centres have respectively 2 and 4 invertible simples; FP dimensions 2 = 1·2 and 4 = 2·2 | Semisimple, simple unit; EGNO Corollary 9.3.3 applies | Semisimplicity distinguished from supplied criterion |

The rows for untouched statements stand as in the previous review, of `50c7507`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.4 | FiniteTensorAndExactModuleCategories §0.5 | yes, main | yes | FP dimension of Deligne products; README lines 139–170 |
| §3.4 | PivotalSpherical §6.4 | yes, main | yes | Deligne product of fusion categories is fusion; README lines 238–247 |
| §3.4 | PivotalSpherical §11.6 | yes, main | yes | Pivot-free centre FP square; README lines 707–739 |
| §3.4 | TensorMoritaAndCentres §1.1 | yes, main | yes | Finite multitensor dual; simple unit iff module indecomposable |
| §3.4 | TensorMoritaAndCentres §3.1 | yes, main | yes | Morita-dual FP invariance; dominance of the absolute-centre forgetful functor |
| §3.4 | OcneanuRigidity §1.1 | yes, main | yes | Relative centre and monoidal structure; README lines 209–217 |

- Source comparison: 3 locators opened: EGNO Definition 7.12.2 and following sentence, printed p. 155; Corollary 9.3.3, printed p. 279; DGNO §3.6, printed pp. 32–33, relative-centre duality and (56).
- Citations: all 6 external prerequisites of §3.4 resolved on main; internal §§0.1, 0.2, 1.2, 2.3 and consumer G2TensorCategoryReconstruction §4.2 reopened; no changed Lean declaration or binder.
- Dependency check output: `depcheck: 153 roadmaps, 790 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against 8cfa2e6e30aa (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check; independent Lean elaboration exited 0 with 15 `sorry` warnings only.
- Pull request text: the added supplier and §3.4 remain described accurately; the #7707 ordering sentence repairs C01. No changes outside the two authorized roadmap folders.
- Filed text: none found.

Overlap check: read PivotalSpherical, TensorMoritaAndCentres, ConcreteFusionCategories and OcneanuRigidity on main; Deligne fusion structure belongs to PivotalSpherical §6.4, the dual and simple-unit criterion to TensorMoritaAndCentres §1.1, and the relative-centre carrier to OcneanuRigidity §1.1. The update cites these owners and adds no construction; the other overlap conclusions stand as in the previous review.

Source independence: changed passages only; 2 passages compared with EGNO, with DGNO §3.6 checked for context; no copied expression or reused material. EGNO has the largest share, 20 of 29 bracketed source citations before References. Contents comparison not repeated: no layer was added, removed or reordered.

Research link: §3.4 is Müger's decomposition of a braided fusion category along a nondegenerate subcategory in the pivot-free form of Drinfeld–Gelaki–Nikshych–Ostrik (2010), used in the classification of braided fusion categories and here by the G₂ small-level reconstruction; rests on the README's sources and DGNO §3.

Scope: mainstream mathematics — the added §3.4 is Theorems 3.13 and 3.14 and Corollary 3.11 of Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. (N.S.) 16 (2010), 1–119 (venue verified from the DOI registry record; text read in the arXiv version); the roadmap's other targets rest on Etingof–Gelaki–Nikshych–Ostrik, AMS Surveys 205 (2015). No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- none within the incremental review's scope.

## Source issues

- none

## For the human reviewers

- none
