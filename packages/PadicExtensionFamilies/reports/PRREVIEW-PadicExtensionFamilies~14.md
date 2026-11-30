# Review of PadicExtensionFamilies (pull request #2944 at e17c8f8)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `e17c8f8`, which had no finding, and this round read the pull request's title and description against the head. The mathematics the description states (the nine parts of §4.3 with their locators, the `ℚ_2`, `n = 2` masses, the added Lean statement) agrees with the head. There is one small correction and no format note: the sentence about the other pull request on the References entry is out of date, since that change is now on main and this branch conflicts with it there. Nothing new is left for a human beyond the note on AI drafting.

## C01 — The description's sentence on the References entry describes a state that has passed: the citation correction is on main, and this branch now conflicts with main in that entry

A reader of the description expects two open pull requests and an undecided order; in fact the order is decided and this branch cannot merge as it stands. The description says "#2942 changes the same References entry; whichever merges second is rebased and keeps this pull request's entry". Main now carries that change (commit `a4032e78`, "correct Pagano's J. Algebra citation"), the merge base of this branch (`08d955f`) predates it, and a trial merge of main into this head reports a content conflict in `TauCetiRoadmap/PadicExtensionFamilies/README.md`, in the Pagano entry of the References (README line 2465 at this head; main has only the one-line correction "J. Algebra 593 (2022), 398–476").

The smallest change: merge main into the branch, keeping this head's entry (it already has the corrected volume and pages together with the §4.3 locators), and replace the sentence by, for example, "The corrected J. Algebra citation is already on main; this branch is merged with main and its References entry carries that citation with the §4.3 locators."

## Previous findings

- none: the previous review, of `e17c8f8`, had no finding, no small correction and no format note; its seven repaired points (R01, R02, C01–C03, N01, N02) stand, the folder being unchanged.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 4.3(e) `measure_eisensteinSet_setOf_exists_rootCount_pos` (the statement the description says is added) | `K=ℚ_2`, `n=2`; `S=σ_K(2)`, `S=∅`, `S=` class of `ℚ_2(i)` | `vol(Eis)=1/4·1/2=1/8`; `S` full: `(2·2⁻¹+4·2⁻²)/2=1`; `∅`: `0=0`; `ℚ_2(i)`: `v(a_1)=1` half of Eis, shared by two fields, `1/4=(1/2)·2⁻¹` | holds | none |
| Description: "field masses 1/4, 1/2, 1/4" for `ℚ_2`, `n=2` | discriminant exponent `d=2` (`ℚ_2(i)`, `ℚ_2(√3)`), `d=3` (four fields); `c=d−1` | `1/(2·2)=1/4` each for `d=2`; `4·1/(2·4)=1/2`; total `1` | agrees with the README Check of §4.3 | none |
| Description: mass `1/(#Aut·q^c)` against README `(1/n)Σq^{−c}` | `ℚ_2(i)`: `#Aut=2`, `c=1`, class of size 1 | `1/(2·2)=1/4` and `(1/2)·2⁻¹=1/4` | agree | none |

The rows for the untouched statements stand as in the previous review, of `e17c8f8`. No Lean statement changed.

- Source locators checked against the text: 11, all in pagano, those the description names (Theorem 1.6 line 259, p.7; Theorems 1.7–1.8 lines 313 and 328, p.8; Proposition 3.42 line 1315, p.31; Theorem 5.4 line 1616 and Propositions 5.5–5.6 lines 1636 and 1656, p.37; Corollary 5.7 line 1683, p.38; Corollary 3.41 line 1301; Proposition 8.1 line 2236, p.50; §9.1.2 line 2352; §§9.2–9.3 lines 2413 and 2464, pp.54–55).
- Seeded sample: the folder has no changed passage, so none of the fifteen targets falls in one.
- Library declarations opened at the pin: `measure_eisensteinSet` (`TauCeti/NumberTheory/LocalField/MassFormula/Eisenstein/Region.lean` line 214); the pinned mass-formula folder has no statement of 4.3(e).
- Description read against the head, sentence by sentence: parts (a)–(i) and their locators match §4.3 (README lines 1129–1301); the "Not owned here" bullet on Pagano §6 and §§10–12 is at README line 2290; the header of `Suggested.lean` names the jump-set statements of 4.3 as not statable; one Lean theorem added (the diffstat's second "added" name, `only`, is a word of the README, not a declaration). One sentence out of date (C01).
- Revision audit: against the merge base no layer or item is removed, retitled or renumbered; one heading added (§4.3); no change outside the folder.
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks on this head: all passed. `Suggested.lean` elaborates with 19 warnings, all `sorry`; no `set_option`, no sorry'd data.
- Trial merge of main into the head: one content conflict, in the README (C01).

Overlap check: read MassFormula, EtaleMassFormula, LocalFieldsRamification; nothing shared (MassFormula owns `σ_K(n)`, the Eisenstein region and Serre's formula, consumed here through the pinned library; EtaleMassFormula hands Krasner's and Monge's counts to this roadmap; jump sets and the shooting game occur in no other roadmap, open or on main). No other open pull request changes this roadmap.

Source independence: changed passages only: the folder has none; the description's 11 locators compared with 1 source (pagano), no wording shared; largest share pagano, about 23 of 60 page or knowl locators, as in the previous review; contents not compared again (no layer added, removed or reordered).

Research link: §4.3 states the mass formula of C. Pagano, *Jump sets in local fields* (2018; J. Algebra 2022), refining Serre (1978); Layers 5–6 state Krasner (1966) and Monge (2011, 2014); Layers 3 and 7 follow Jones–Roberts (2006, 2007). Rests on the README's references and the texts read.

## Not verifiable

- Deligne's Appendix A.6, Serre's *Local Fields*, Krasner 1966, Ore 1928, Fried 1974, Serre 1978: not obtained from a legal source; nothing changed cites them except through the pinned library.
- Pagano's published version (J. Algebra) is paywalled; the README and the description cite the arXiv v1 numbering, which is what was read.

## Source issues

- **Misprint** in pagano at §9.2, p.55: the source says the units are guaranteed by "Proposition 5.7"; it should be Corollary 5.7; affects nothing.
- **Misprint** in pagano at §9.1.2, p.54: the source says the Galois extension is `F/K` and then conditions on a subfield of `F/E`; it should be `F/E` throughout; affects nothing.

## For the human reviewers

- The description's AI-assistance note says a model drafted §4.3, the Lean signature and the `ℚ_2` check; the earlier "Draft until I have read it through" is now struck through and followed by "PR ready for review & merge".
