# Review of GroupTestingAndDisjunctMatrices (pull request #3359 at 173b125)

**Verdict:** accepted

**Summary.** Accepted: the two lines changed since the previous review repair its one finding and its one small correction, and neither repair introduces a new problem. The example closing Layer 1 now gives a true reason (each column is contained in the union of the other two), and `Nat.choose_symm` is cited at the file that holds it in the pinned Mathlib. There are no findings, no small corrections and no format notes; the two points for the human reviewers stand as before.

## Previous findings

- R01 — repaired: the Examples of Layer 1 (line 99) now read "not `2`-disjunct (each column is contained in the union of the other two)"; `{1,2} ⊆ {1,3} ∪ {2,3} = {1,2,3}`, and likewise for the other two columns.
- C01 — repaired: "From Mathlib" (line 414) now gives `Mathlib/Data/Nat/Choose/Basic.lean`: `Nat.choose_symm` (`k ≤ n`); the declaration is at line 195 of that file at the pin, with hypothesis `k ≤ n`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 1 example (changed) | columns `{1,2},{1,3},{2,3}` on 3 tests; `d = 1`, `d = 2` | `d = 1`: distinct 2-sets, none contains another; `d = 2`: `{1,2} ⊆ {1,3} ∪ {2,3} = {1,2,3}`, proper, so the old "is the union" was false, the new text true | holds | none |
| 1.1 `IsDisjunct` (cited by the example) | same design, `L = ∅`, `L` = the other two items | `L = ∅`: `{1,2} ⊄ ∅`; `|L| = 2`: column covered, so not `2`-disjunct under the "at most `d`" reading | holds | none |
| 2.2 Sperner exactness (uses the re-cited `Nat.choose_symm`) | `t = 3`, `t = 5` | `C(3,1) = C(3,2) = 3`, the example's design attains it; `C(5,2) = C(5,3) = 10`; lemma needs `k ≤ n`: `⌊t/2⌋ ≤ t` | holds | none |

The rows for the untouched statements stand as in the previous review, of `b344dcb`.

- Changed passages: 2 lines of `README.md` (the Layer 1 example, one Mathlib path); `Suggested.lean` unchanged; no file changed outside the folder.
- Library declarations opened at the pin: 1 (`Nat.choose_symm`, `Mathlib/Data/Nat/Choose/Basic.lean` line 195; the directory `Mathlib/Combinatorics/Choose` does not exist, and no mention of it remains in the folder).
- Elaboration: `Suggested.lean` elaborates with `sorry` on its 9 theorems as the only warnings.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: rerun at this head, all passed.
- Pull request text: read against this head; the change touches nothing the title or description states, and no sentence is contradicted.
- Cross-roadmap citations: none in the changed passages; the one citation (BoundsOnCodes 4.2 on main) is untouched.

Overlap check: read SymmetricChainDecompositions, DeletionCorrectingCodes, BoundsOnCodes; nothing shared (SymmetricChainDecompositions leaves Sperner's theorem for the Boolean lattice to Mathlib, as this roadmap does; BoundsOnCodes owns `grsCode`, which is cited here and not restated).

Source independence: changed passages only; 2 passages compared with 2 sources, none shared (one is a corrected clause of the roadmap's own example, the other a library file path); largest share Aldridge–Johnson–Scarlett, 12 of 21 locators; no layer added, removed or reordered, so the contents comparison stands: independent.

Research link: Layers 1–4 are the zero-error nonadaptive theory (Bassalygo's bound, Kautz–Singleton 1964) that Aldridge–Johnson–Scarlett 2019, §1.6, present as the base for the bounds of D'yachkov–Rykov, Ruszinkó and Füredi and the Porat–Rothschild construction; Layer 5 is Dorfman 1943. Rests on that survey's text.

## Not verifiable

- The "Prior formalization" paragraph of the scope section (the contents of atlas-lean, formal-conjectures and qatlib at the commits named): the repositories were not opened; the passage is unchanged.
- Dorfman 1943 and Kautz–Singleton 1964: cited through the two surveys and not read; no statement rests on a locator into them.

## Source issues

- none

## For the human reviewers

- Scope: 1.2, 4.1, the constant of 4.2 and both Dorfman theorems 5.1–5.2 carry "(Proved here.)" and no source locator for the statement as written (README lines 84, 241, 269, 308, 336); their routes were checked by hand in the previous review.
- Licence: the scope section describes three public Lean repositories (README lines 384–405) and says nothing is taken from them; they were not opened here.
