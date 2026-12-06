# Review of PadicExtensionFamilies (pull request #2944 at 11e888e)

**Verdict:** accepted

**Summary.** Accepted: since the review of `e17c8f8` the branch was rebased on main, and the only files of the folder that differ are the generated `PROGRESS.md` and `STATUS.md`, which are main's own; `README.md` and `Suggested.lean` are byte-identical to the head already reviewed, and the mathematics of §4.3 stands. There is no finding. One small correction remains, carried from the previous review: the description's sentence about the other pull request on the References entry describes a state that has passed. Nothing new is left for a human beyond the note on AI drafting.

## C01 — The description's sentence on the References entry is out of date: the citation correction is on main and this branch is already rebased on it

A reader of the description expects two open pull requests and an undecided order. The description says "#2942 changes the same References entry; whichever merges second is rebased and keeps this pull request's entry". That pull request is merged (main's commit `a4032e78`, "correct Pagano's J. Algebra citation", is an ancestor of this head), the branch now sits on a merge base that contains it (`14cbec9`), and a trial merge of main into the head is clean. The References entry at this head (README line 2465) carries the corrected "J. Algebra 593 (2022), 398–476" together with the §4.3 locators.

The smallest change is to replace the sentence by, for example, "The corrected J. Algebra citation is already on main; this branch is rebased on it and its References entry carries that citation with the §4.3 locators."

## Previous findings

- C01 (the previous review had no finding; this was its one small correction) — partly repaired: the branch is rebased on main and merges cleanly; the description still says "#2942 changes the same References entry; whichever merges second is rebased". Written again as C01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 4.3(e) `measure_eisensteinSet_setOf_exists_rootCount_pos` (unchanged; the statement this pull request adds) | `K=ℚ_2`, `n=2`; `S=σ_K(2)`, `S=∅`, `S=` class of `ℚ_2(i)` | `vol(Eis)=1/8`; full `S`: `(2·2⁻¹+4·2⁻²)/2=1`; `∅`: `0=0`; `ℚ_2(i)`: `1/4=(1/2)·2⁻¹` | holds | none |
| `PROGRESS.md` (changed text, generated, equal to main): 92 totally ramified quartics over `ℚ_2`, against §5.1–5.2 (Ore, Krasner) | `n=4`, `q=2`; Ore-admissible `j ∈ {1,3,5,6,7,8}` | counts `4,8,16,16,16,32`, sum `92`; mass `4/2+8/8+16/32+16/64+16/128+32/256=4=n` | agrees with the README's formulas and with Serre | none |

The rows for the untouched statements stand as in the previous review, of `e17c8f8`. No Lean statement changed.

- Changed files: `PROGRESS.md` and `STATUS.md` only (43 lines); both are identical to main's copies, so they are no change of this pull request. `README.md` and `Suggested.lean` have an empty diff against `e17c8f8`; against main the folder's change is the same 221 insertions and 13 deletions as before.
- Seeded sample: the README has no changed passage, so none of the fifteen targets falls in one.
- Library declarations opened at the pin (the pins did not move): `measure_eisensteinSet` (`TauCeti/NumberTheory/LocalField/MassFormula/Eisenstein/Region.lean`), `IntermediateField.one_div_pow_wildExponent_mul_measure_eisensteinSet` (`MassFormula/Total.lean`, the single-field form); the pinned folder still has no statement of 4.3(e) for a set `S`.
- Description read against the head, sentence by sentence: parts (a)–(i), the `ℚ_2` masses, the scope bullet and the added Lean statement agree with the head; one sentence out of date (C01).
- Revision audit: against the merge base no layer or item is removed, retitled or renumbered; one heading added (§4.3); no change outside the folder.
- Dependency check: `depcheck: 51 roadmaps, 248 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks on this head: all passed. `Suggested.lean` elaborates with 19 warnings, all `sorry`; no `set_option`, no sorry'd data.
- Trial merge of main into the head: clean.

Overlap check: read MassFormula, EtaleMassFormula, LocalFieldsRamification; nothing shared (MassFormula owns `σ_K(n)`, the Eisenstein region and Serre's formula, consumed here through the pinned library; EtaleMassFormula hands Krasner's and Monge's counts to this roadmap; jump sets and the shooting game occur in no other roadmap, open or on main). No other open pull request changes this roadmap.

Source independence: changed passages only: the README and the Lean file have none, and the two changed files are generated progress text citing no source; nothing to compare; largest share pagano, about 23 of 60 page or knowl locators, as in the previous review; contents not compared again (no layer added, removed or reordered).

Research link: §4.3 states the mass formula of C. Pagano, *Jump sets in local fields* (2018; J. Algebra 2022), refining Serre (1978); Layers 5–6 state Krasner (1966) and Monge (2011, 2014); Layers 3 and 7 follow Jones–Roberts (2006, 2007). Rests on the README's references and the texts read.

## Not verifiable

- Deligne's Appendix A.6, Serre's *Local Fields*, Krasner 1966, Ore 1928, Fried 1974, Serre 1978: not obtained from a legal source; nothing changed cites them except through the pinned library.
- Pagano's published version (J. Algebra) is paywalled; the README and the description cite the arXiv v1 numbering, which is what was read.

## Source issues

- **Misprint** in pagano at §9.2, p.55: the source says the units are guaranteed by "Proposition 5.7"; it should be Corollary 5.7; affects nothing.
- **Misprint** in pagano at §9.1.2, p.54: the source says the Galois extension is `F/K` and then conditions on a subfield of `F/E`; it should be `F/E` throughout; affects nothing.

## For the human reviewers

- The description's AI-assistance note says a model drafted §4.3, the Lean signature and the `ℚ_2` check; the earlier "Draft until I have read it through" is struck through and followed by "PR ready for review & merge".
