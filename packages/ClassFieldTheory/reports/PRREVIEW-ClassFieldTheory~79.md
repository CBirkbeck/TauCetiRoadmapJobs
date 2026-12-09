# Review of ClassFieldTheory (pull request #4811 at fdb3467)

**Verdict:** accepted

**Summary.** An incremental re-review of the 42 lines changed since `a1addea`. The one small correction of the previous review is repaired: Layer 14 and Scope and ownership now name the two placewise comparisons of the norm-equation Hilbert symbol with the cohomological Hilbert invariants by declarations the pinned Tau Ceti has, and the description says so; the rest of the change is the generated progress and status files brought in from `main`. The file elaborates with `sorry` as its only warning and the dependency check reports nothing. Accepted, with no small correction and two format notes carried over, none blocking; one licence fact is left to the human reviewers.

## N01 — Layer 13's Dependencies block

It still omits GlobalNumberFields Layer 2 (used by §13.2), and its last sentence, on the sections that list their own inputs, does not name §§13.2–13.3; their *Needs:* lines carry everything.

## N02 — Tau Ceti's relative norms

The norm of §13.3 lifts `ClassGroup.relNorm` and the fractional-ideal norm of §11.2 extends `Ideal.relNorm0` (both in `TauCeti/RingTheory/ClassGroup/RelNorm.lean`); naming them would tell an implementer that the descent to classes exists.

## Previous findings

The previous review had no findings (R); its small correction and format notes are accounted for here.

- C01 — repaired: §14.1 and the Scope bullet on QuadraticFormInvariants cite `TauCeti.hilbertSymbol_unitAtFinitePlace_eq_neg_one_uzpow` and `TauCeti.hilbertSymbol_unitAtRealPlace_eq_neg_one_uzpow`; no name containing `hilbertSign` remains in the folder.
- N01 — not repaired: written again as N01.
- N02 — not repaired: written again as N02.

## Verified sound

| Statement | Instance | Values computed on each side | Result |
|---|---|---|---|
| §14.1 finite-place comparison, `hilbertSymbol_unitAtFinitePlace_eq_neg_one_uzpow` | K=ℚ, v=3, a=b=3 | left: `3x²+3y²=z²` has no solution in ℚ₃ (−1 a non-square mod 3), symbol −1; right: quaternion class (3,3) ramified at 3, invariant 1, `(−1)^1 = −1` | agree |
| same, trivial case | K=ℚ, v=3, a=1, b=3 | left: `x²+3y²=z²` solved by (1,0,1), symbol 1; right: class split, invariant 0, `(−1)^0 = 1` | agree |
| §14.1 real-place comparison, `hilbertSymbol_unitAtRealPlace_eq_neg_one_uzpow` | K=ℚ, a=b=−1 | left: `−x²−y²=z²` has no real solution, symbol −1; right: Hamilton quaternions, invariant 1, sign −1 | agree |
| §14.1 sign form `hilbertSymbol_productFormula` through the two comparisons | K=ℚ, a=b=−1 | place 2: −1; real place: −1; odd p: 1; product 1; additive side 1+1=0 in `ZMod 2` | holds |
| the two cited names at the pin | `TauCeti/NumberTheory/QuadraticForm/Global/CohomologicalSymbol.lean`, namespace `TauCeti` | finite: symbol of `v.unitAtFinitePlace a, b` equals `(-1 : ℤˣ) ^ finiteHilbertInvariantAt K v a b`; real: same with `infiniteHilbertInvariantAt K w.val a b` | names and statements as the README says |

The rows for untouched statements stand as in the previous review, of `a1addea`.

- Source locators checked against the text: 0 (the diff changes no locator; the Milne locators beside the changed sentence are untouched and stand as before).
- Library declarations opened at the pins (4): Tau Ceti `hilbertSymbol_unitAtFinitePlace_eq_neg_one_uzpow`, `hilbertSymbol_unitAtRealPlace_eq_neg_one_uzpow` (`NumberTheory/QuadraticForm/Global/CohomologicalSymbol.lean`), `hilbertSymbol_productFormula` (`NumberTheory/QuadraticForm/Global/ProductFormula.lean`, derived from `ClassFieldTheory.hilbertProductFormula` through the product of the two comparisons), `hilbertSymbol_eq_cohomological` (`FieldTheory/GaloisCohomology/MuTwo/LocalSymbol.lean`). A search of the pinned Tau Ceti for `hilbertSign` returns nothing.
- Cross-roadmap citations: none added or changed; the sentence "QuadraticFormInvariants consumes these comparisons" was checked against that README at this head, which names the sign as Mathlib's `Int.instUnitsPow` and the `…_eq_neg_one_uzpow` forms. The citation tool reports no citation or Lean name found nowhere.
- Automatic checks: all passed. Dependency check output: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: ten `declaration uses sorry` warnings, nothing else. The diff does not touch the file.
- Record check: against the merge base the folder changes only `README.md` (187 insertions, 11 deletions); three headings added (§§11.2, 13.2, 13.3), none removed or retitled, no layer removed or renumbered. `PROGRESS.md` and `STATUS.md` changed since `a1addea` only by the merge of `main` and are identical to `main`'s.
- Pull request text: the paragraph on ClassFieldTheory's Layer 14 and Scope names the two replaced declarations as the head has them; the sentences on §§11.2, 13.2, 13.3 and their locators agree with the head.

Overlap check: read LocalGaloisGroups, FilteredLocalGaloisGroups, FunctionFieldArithmetic; nothing shared (as in the previous review; the change adds no object). The other open pull requests that touch this pull request's files conflict in other roadmaps' READMEs, not in this folder; no id this README cites is dropped by an open pull request.

Source independence: changed passages only; 2 passages compared (the two rewritten sentences, which change declaration names only) with 1 source (milne-cft, V Example 5.4 beside the first), none shared; largest share milne-cft; contents not compared, no layer being added, removed or reordered.

Research link: §13.3 is the class-field input that Andreatta, Goren, Howard and Madapusi Pera (2018) use in the proof of their Proposition 9.5.2 toward the averaged Colmez conjecture; §13.2 is the Galois group over which p-adic L-functions of Hecke characters are measures. Rests on the README's References and agmp read at arXiv v3.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: the References entry for AGHMP links the publisher's copy at `annals.math.princeton.edu`, a host the sources service does not classify; it also gives arXiv:1508.00178v3, the open copy the previous review read.
