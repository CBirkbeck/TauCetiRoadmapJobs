# Review of PolynomialsOverFiniteFields (pull request #7019 at 4905b70)
**Verdict:** accepted

**Summary.** Accepted, with no finding, no small correction and no format note. The folder has not changed since the review of `4f5790e`, so this round read the pull request's title and description against the head: every sentence that bears on this folder holds, the counts in the title and the first paragraph match the fifteen folders the branch changes, and the description's statements about the two Lean files and the section check were confirmed on this head. For the human reviewers there is only the note that the main source, Lidl–Niederreiter, could not be read.

## Previous findings

- none: the review of `4f5790e` had no finding, small correction or format note, and the folder is byte for byte as it read it.

## Verified sound

The folder's diff since `4f5790e` is empty, so no statement changed. The row is for the statement the description's row for this folder cites.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| *From Tau Ceti*: `Polynomial.dickson_one_eval_add`, as the description states it ("stated in one commutative ring") | `n = 4` in `ℤ`, `x = 2`, `y = 3`, `a = 6`; `n = 1` | `D₄(X, a) = X⁴ − 4aX² + 2a²`: `625 − 600 + 72 = 97 = 16 + 81`; `D₁ = X`: `5 = 2 + 3`; pinned type `x * y = a → eval (x + y) (dickson 1 a n) = x ^ n + y ^ n`, `[CommRing R]` | holds; description and README agree with the pin | none |

The rows of the previous review, of `4f5790e`, stand for every other statement.

- The pull request's text against the head. Title: "fifteen roadmaps (fourteen left open by their last reviews)"; the branch changes 15 README files in 15 roadmap folders and 2 Lean files, and the table has 15 rows, this folder the one the description marks as found by another review. The row for this folder: four mentions corrected (the *Needs:* of 3.3 at README line 405, the Layer 3 *Dependencies* at line 445, the *From Tau Ceti* bullet at line 802, the docstring of `isPermutationPolynomial_dickson_iff`), the contract in the single-ring form, and `Polynomial.map_dickson` in the needs of 3.3: each is in the diff against the merge base `cb36662` (16 lines, 8 in and 8 out). The old name and the old path occur nowhere in the folder.
- "Nothing here changes what a target states": for this folder, 0 headings and 0 Lean declarations removed, added or restated; the one Lean edit is inside a docstring. "The edits of the two `Suggested.lean` files are all inside docstrings": the other file is GraphDirectedSystemsAndSchiefsTheorem's, whose five hunks lie in the module docstring and three declaration docstrings.
- "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG in the 15 changed READMEs": run again on this head against main at `8936d77`; no line of its output names one of the 15 READMEs (its 39 lines are all in READMEs that main changed after the branch point).
- The description on GitHub is the text reviewed (same title, same head, 7,922 characters, not cut). Its merge-order block names #7045 and #5417 for this folder; both merge cleanly with this head.
- Library declarations opened at the pins: `Polynomial.dickson_one_eval_add` (`TauCeti/RingTheory/Polynomial/Dickson.lean`), `Polynomial.map_dickson` (`Mathlib/RingTheory/Polynomial/Dickson.lean`); `TauCeti/Algebra/Polynomial/Dickson.lean` is absent at the pin, as the description says.
- Files changed outside the folder since `4f5790e` (DGAInfinity, GraphDirectedSystemsAndSchiefsTheorem, PCurvature, MinimalSurfaces) are the pull request's own folders; each is described in its row of the table. Nothing outside the fifteen folders changes.
- Dependency check: `depcheck: 42 roadmaps, 138 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration of `Suggested.lean`: 37 `sorry` warnings, no error, no other warning (the remaining output is that of the file's `#check` lines).

Overlap check: read FactorizationOfPolynomials, PolynomialDecompositionAndRittTheory and CharacterSumsOverFiniteFields (main), and FactorizationStatisticsOfRandomPolynomials and CharacterSumsOverFiniteFields (open); nothing shared. The folder is unchanged since the previous review, whose account of each stands.

Source independence: changed passages only; the folder has none since `4f5790e`, so 0 passages were compared. Largest share Lidl–Niederreiter (not readable), 49 of the 54 source names in the README before its references. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: PolynomialDecompositionAndRittTheory, which treats Dickson polynomials in Ritt's decomposition theory (its Layers 4–7), names 3.3 as the owner of the Dickson permutation criterion. FactorizationStatisticsOfRandomPolynomials (open) consumes 1.2, and the README names exceptional polynomials and Carlitz's conjecture, without authors, as beyond it. This rests on the README and those roadmaps.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets rest on Lidl–Niederreiter, *Finite Fields*, Cambridge University Press 1997 (its DOI resolves to Cambridge Core), von zur Gathen–Gerhard, *Modern Computer Algebra*, Cambridge University Press 2013, and Lang, *Algebra*, Springer GTM 211, 2002 (the latter two as the README gives them).

## Not verifiable

- The seeded sample (1.1, 1.2, 2.1–2.4, 3.1–3.3, 4.1–4.3, 5.1, 5.2, 6.1) lies in text that has not changed since the previous review, so it was not re-read; its main source, Lidl–Niederreiter, is paywalled (Cambridge Core) and no legal copy is known.
- The description's sentences about the other fourteen folders were checked only where they bear on this one (the counts, the two Lean files, the section check); each of those folders has a review of its own.
- `gen_goals.py --validate`, `check_roadmap_topics.py` and `roadmap_ids.py`, which the description reports as passing, were not run again.

Automatic checks set aside as false positives:
- The rule that a backticked name shaped like this roadmap's own declarations must be declared in `Suggested.lean` flagged `Polynomial.map_dickson`. It is Mathlib's declaration, and both places that name it call it Mathlib's; the roadmap's own names share its `Polynomial.` prefix.
- The rule asking for `[Finite K]` rather than `[Fintype K]` flagged the variable line of the last section of Layer 3 in `Suggested.lean`. Its three statements sum over `K` or use `quadraticChar`, and both need `Fintype`, as the README's *Conventions* say.

## Source issues

- none

## For the human reviewers

- Not tested: Lidl–Niederreiter, the source of 49 of the README's 54 source names, could not be read (Cambridge Core, paywalled). This round compared no wording, since the folder did not change.
