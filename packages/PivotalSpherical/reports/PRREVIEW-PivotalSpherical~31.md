# Review of PivotalSpherical (pull request #9794 at e73d0dc)
**Verdict:** accepted

**Summary.** Accepted: the revised title repairs the previous correction, and the title and description now match this head. The roadmap folder has no changes since the previous accepted review; the build, elaboration, dependency and section checks pass. There are no findings, small corrections or format notes, and nothing remains for a human beyond final approval.

## Previous findings

The previous report had no findings and one small correction.

- C01 — repaired: the title now names 11.7, dropping the `Suggested.lean` restatements of 6.1 and 6.2, and correcting CategoricalOperatorAlgebras, alongside the four sections already named.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 11.7 induced-object dimension, cited by the description | Standard spherical Vec(C₃) over ℂ; V = 1 ⊕ δ_g ⊕ δ_g; also V = 0 | Three induction summands each have dimension 3: 9 = 3·3. Zero object: 0 = 3·0. | Matches both pinned dimension formulas | none |

The rows for untouched statements stand as in the previous review, of `e73d0dc`.

- Increment: 0 changed folder lines, sections, targets, sources or signatures; the seeded source sample and signature checks stand from the previous review, with no new source locators to check.
- Description against the merge-base diff: 37 insertions, 47 deletions; 0 headings removed or added; precisely the six named Lean declarations removed; no supplier added or dropped. The coend comparison and the two indicator formulas are explicitly excluded from the implementation claims.
- Library bodies reopened: `doubleDualTrace`, `squaredNorm`, `normGlobalDim`, `normGlobalDim_eq_globalDim` in `TauCeti/CategoryTheory/Monoidal/Pivotal/SquaredNorm.lean`, lines 105, 180, 421, 447; induced dimensions in `TauCeti/CategoryTheory/Monoidal/Center/Semisimple.lean`, lines 270 and 278. The description's same-body claim holds.
- Fingerprints: 7 PivotalSpherical units, all editorial; 16 other-folder entries give the description's total of 23. No fingerprint classification changed since the previous review.
- Automatic checks: the supplied head checks all passed. Rerun: all gate counters zero except the two authorized other-folder reports described below; supplier-gap counter zero. Dependency output: `depcheck: 168 roadmaps, 1147 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against ce70b86c106c (CYCLE, UNRESOLVED and HELD block)`.
- Targeted build passed; direct `lake env lean` elaboration passed with 21 `sorry` warnings only. The build additionally reports the existing Mathlib module-system advisory.
- Outside-folder diff: only CategoricalOperatorAlgebras and the named fingerprint record, both authorized; worktree unchanged. `metadata.toml` retains `core = true`.
- Filed text: none found.

Overlap check: read the ownership passages of OcneanuRigidity, BraidedFusionAndModularData and PresentationsOfMonoidalCategories; all assign their shared fusion infrastructure to PivotalSpherical. No ownership or citation changes in this increment; the previous open-head audit stands.

Source independence: changed passages only; 0 changed mathematical passages, 0 source comparisons required. The revised title describes repository edits. The previous audit stands: largest share EGNO, 20 of 55 bracketed locators; no layer added, removed or reordered, so arrangement was not compared again.

Research link: 11.7 is the indicator formula of Ng–Schauenburg (2007, Theorem 4.1), from which they derive the periodicity of indicators and the Frobenius–Schur exponent (ModularCategoryCongruenceAndGalois 0.3). 11.1–11.3 give the induction functor and semisimplicity of the centre of Etingof–Nikshych–Ostrik (2005, §5.8). Rests on the README and on ENO as read.

Scope: mainstream mathematics — 11.7 is Theorem 4.1 of Ng–Schauenburg, Adv. Math. 211 (2007) 34–71 (arXiv text read; journal as the README and the pinned library's references give it). 9.2 rests on Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS 2015, §4.11 (publisher's notice on the cached text). No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- CategoricalOperatorAlgebras content remains assigned to its separate review; only its presence and the 16-entry fingerprint count were checked here.

Automatic checks set aside as false positives: the rule against unauthorized edits outside the reviewed folder flags CategoricalOperatorAlgebras README.md and Suggested.lean; both files are explicitly included in this pull request's authorized scope and have their own review.

## Source issues

- none

## For the human reviewers

- none
