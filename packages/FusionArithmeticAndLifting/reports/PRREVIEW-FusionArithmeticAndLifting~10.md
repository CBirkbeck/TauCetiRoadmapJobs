# Review of FusionArithmeticAndLifting (pull request #6418 at 158e1d9)

**Verdict:** accepted

**Summary.** Accepted: this incremental review finds no blocking defect, and the title and description agree with the addition of this folder. There is one small correction for core metadata and one carried-forward format note. The previous source observation remains for human reviewers.

## C01 — The algebra roadmap is missing its core designation

Workers selecting core roadmaps will skip this folder: `TauCetiRoadmap/FusionArithmeticAndLifting/metadata.toml`, line 1, contains only `topic = "math.QA"`. The roadmap develops algebra, and README's “Filing a roadmap” now requires `core = true` for that area. Add that line after the topic.

## N01 — The Mathlib contract still omits the centre used in §2.5

In `TauCetiRoadmap/FusionArithmeticAndLifting/README.md`, line 197, adding `CategoryTheory.Center` and `CategoryTheory.Center.forget` to the Mathlib contract would match the explicit dependency at line 124.

## Previous findings

- N01 — not repaired: line 197 still lists Witt vectors, discrete valuation rings, finite free modules and matrices without the centre and forgetful functor named at line 124; retained above as a format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.4 square-ratio theorem, cited in the PR description | C=Rep(D₈), regular module; simple dimensions (1,1,1,1,2) | Σm²=8; 8/m²=(8,8,8,8,2), all in ℤ₊; dim(C_ad)=8/2=4; 4/d²=(4,4,4,4,1), all in ℤ₊ | Both integer-ratio conclusions hold; character inner-product matrix is I₅ | none |

The rows for untouched statements stand as in the previous review, of `831061e`.

- Source locators checked anew: 0; no section, target or source changed, so the seeded sample is unchanged.
- Library declarations reopened: 2, `CategoryTheory.Center` and `CategoryTheory.Center.forget`, at `Mathlib/CategoryTheory/Monoidal/Center.lean:72` and line 325; both elaborated Hopf signatures retain the README's hypotheses.
- Automatic checks: every supplied check passed at this head, including the supplier-gap check; none set aside. No unit of this new folder requires a fingerprint transition.
- Targeted build: passed, 4218 jobs, with admitted-goal and module-system import warnings; direct Lean elaboration passed with only the two `sorry` warnings.
- Dependency check output: `depcheck: 168 roadmaps, 1148 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- PR text and scope: 0 changed folder lines since `831061e`; against main, 246 added lines, no removed headings or declarations. The description identifies the new roadmap, §0.4 and the supplier clarifications accurately; the diff outside the ten named folders and their record is empty.
- Filed text: none found.

Overlap check: the ownership audit of ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorFibreFunctorsAndReconstruction and FiniteGroupDoubleSubcategories stands as in `831061e`; no new object or changed ownership. The current overlap report lists no conflicting revision or dropped cited id. The integration adds no change to the cited PivotalSpherical §§6.3 and 6.7–6.9.

Source independence: changed passages only; 0 changed roadmap passages, 0 new source comparisons. EGNO remains the largest locator share as recorded previously; no layer was added, removed or reordered, so arrangement was not compared again.

Research link: The targets are the main theorems of Etingof–Nikshych–Ostrik 2011 (weakly group-theoretical and solvable categories, Burnside), the lifting theory of Etingof–Nikshych–Ostrik 2005 §9 and Etingof 2018, Etingof–Gelaki 1998 on semisimple cosemisimple Hopf algebras, and Gelaki–Nikshych 2006 §5 on nilpotent fusion categories; README References and the texts read.

Scope: mainstream mathematics — fusion categories: Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories (AMS Surveys 205, 2015); Etingof–Nikshych–Ostrik, Annals of Mathematics 162 (2005) and Advances in Mathematics 226 (2011); Etingof, Algebra & Number Theory 12 (2018); Gelaki–Nikshych, Advances in Mathematics 217 (2008). Venues verified on the Annals page, Crossref and arXiv journal references; no cited author is the pull request's author.

## Not verifiable

- Ostrik as published (Mathematical Research Letters 10 (2003), 177–183): agreement with arXiv version 1 numbering remains unchecked; the README cites version 1.
- Zhu (1994), Etingof–Gelaki (1998), and the published versions of Etingof 2018 and Gelaki–Nikshych 2008 were not reread in this incremental round; their unchanged locators stand as in the earlier reviews.

## Source issues

- none

## For the human reviewers

- **Licence/sources.** The pull-request description says its checks are not "human semantic approval" and that the contribution was "aided by Muse Spark and Codex"; the README cites EGNO for most located statements.
