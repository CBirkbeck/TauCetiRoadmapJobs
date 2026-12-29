# Review of FusionArithmeticAndLifting (pull request #6418 at c6b93de)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the three lines changed since `158e1d9` finds no defect. Both remarks of the previous report are repaired: `metadata.toml` now sets `core = true`, and the Mathlib contract names the Drinfeld centre and its forgetful functor used in §2.5. There are no small corrections and no format notes; the earlier observation on sources remains for the human reviewers.

## Previous findings

The previous report had no finding (R); its two non-blocking remarks are accounted for here.

- C01 — repaired: `TauCetiRoadmap/FusionArithmeticAndLifting/metadata.toml` reads `topic = "math.QA"` then `core = true`.
- N01 — repaired: the Mathlib contract (README line 197) now reads "and, for §2.5, the Drinfeld centre `CategoryTheory.Center` and its forgetful functor `CategoryTheory.Center.forget`", matching the `*Needs:*` line of §2.5 (line 124).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.5 Gauss-sum obstruction (the section the changed contract line cites): `d² = 1 + nd` gives `θ + θ⁻¹ = −nd` | n = 0, 1 (both conjugates), 2 | `(1+d²θ)(1+d²θ⁻¹) = 1+d²` ⇒ `θ+θ⁻¹ = 1−d² = −nd`. n=1: d=1.618, θ=e^{4πi/5}: 2cos144° = −1.618; d=−0.618, θ=e^{2πi/5}: 0.618. n=0: θ=±i, sum 0. n=2: d=2.414 > 2 ≥ \|θ+θ⁻¹\| | holds; n ≥ 2 excluded, n = 0, 1 realised (semion, Fibonacci, Yang–Lee) | none |
| Mathlib contract: `CategoryTheory.Center`, `CategoryTheory.Center.forget` (changed line) | opened at the pinned Mathlib `9a422c5` | `def Center` and `def forget : Center C ⥤ C`, both in `Mathlib/CategoryTheory/Monoidal/Center.lean`; `forget` carries a `Monoidal` instance | both exist under the names written | none |

The rows for untouched statements stand as in the previous review, of `158e1d9`.

- Source locators checked anew: 0; the diff adds no section, target or source, so no seeded-sample target falls in a changed passage.
- Library declarations opened at the pins: 4 — `CategoryTheory.Center` and `CategoryTheory.Center.forget` (`Mathlib/CategoryTheory/Monoidal/Center.lean`), `TauCeti.isSolvable_of_card_eq_prime_pow_mul_prime_pow` (`TauCeti/RepresentationTheory/CharacterTable/Solvable.lean`) and `TauCeti.ConvolutionDual` (`TauCeti/Algebra/HopfAlgebra/FiniteDual/Basic.lean`), the last two at the merged Tau Ceti pin `9843f4f`.
- Cross-roadmap citations resolved for §2.5 at this head after the merge of main: BraidedFusionAndModularData §§1.2, 2.3, 3.3, 4.1 and PivotalSpherical §§6.7–6.9 all exist under their ids (main's new BraidedFusionAndModularData §3.4 shifts none). The changed passage is a contract line, not a `*Needs:*` clause of a changed section, so no citation table is owed.
- Automatic checks: every check passed at this head, the supplier-gap check and the targeted build included; none set aside. The sign check of the `*Needs:*` lines reports 0 problems.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 21 and 29); the two signatures are unchanged from `158e1d9`.
- Dependency check output: `depcheck: 168 roadmaps, 1166 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against 6fe03b714302 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Pull request text: the description's sentences on this folder (the `core = true` key; the Mathlib contract naming the centre and its forgetful functor at Mathlib `9a422c5`; the new roadmap and §0.4) agree with the head; the diff outside the ten named folders and the fingerprint record is empty; no unit of this folder changes fingerprint.
- Filed text: none found.

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorFibreFunctorsAndReconstruction and FiniteGroupDoubleSubcategories as in the earlier reviews; nothing shared. The diff adds no object; the overlap report lists no conflicting revision and no dropped cited id.

Source independence: changed passages only; 1 changed passage (the Mathlib contract sentence) compared, it cites no source and shares no wording with one; EGNO remains the largest locator share as recorded previously; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The targets are the main theorems of Etingof–Nikshych–Ostrik 2011 (weakly group-theoretical and solvable categories, Burnside), the lifting theory of Etingof–Nikshych–Ostrik 2005 §9 and Etingof 2018, Etingof–Gelaki 1998 on semisimple cosemisimple Hopf algebras, and Gelaki–Nikshych 2006 §5 on nilpotent fusion categories; README References and the texts read.

Scope: mainstream mathematics — fusion categories: Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories (AMS Surveys 205, 2015); Etingof–Nikshych–Ostrik, Annals of Mathematics 162 (2005) and Advances in Mathematics 226 (2011); Etingof, Algebra & Number Theory 12 (2018); Gelaki–Nikshych, Advances in Mathematics 217 (2008). Venues verified on the Annals page, Crossref and arXiv journal references; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Ostrik as published (Mathematical Research Letters 10 (2003), 177–183): agreement with arXiv version 1 numbering remains unchecked; the README cites version 1.
- Zhu (1994), Etingof–Gelaki (1998), and the published versions of Etingof 2018 and Gelaki–Nikshych 2008 were not reread in this incremental round; their unchanged locators stand as in the earlier reviews.

## Source issues

- none

## For the human reviewers

- **Licence/sources.** The pull-request description says its checks are not "human semantic approval" and that the contribution was "aided by Muse Spark and Codex"; the README cites EGNO for most located statements.
