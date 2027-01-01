# Review of ContinuousRankLatticesAndFiltrations (pull request #10754 at ed870d0)
**Verdict:** accepted

**Summary.** An incremental re-review of the 21 lines changed since `406d12b`. Accepted: the previous review had no findings, and its three small corrections and one format note are all repaired at this head without a new problem. The theorem of 1.1 now carries its `*In Tau Ceti:*` line and is no longer restated with `sorry`, the locator line of 1.3 and the second route of 8.3 say what was asked, and the description names the two open roadmaps that state forms of 8.3–8.5. There are no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

The previous report had no findings (no R items). Its other remarks, each checked at this head:

- C01 — repaired: 1.1 reads "**Theorem.** A real-valued lattice is modular." followed by "*In Tau Ceti:* `StrictMono.isModularLattice`."; `IsRealValuedLattice.isModularLattice` is gone from `Suggested.lean`, its docstring list and the README.
- C02 — repaired: the description names ContinuousRankLatticesAndFiltrationsPartII (4.2, 7.2, 7.3) and LatticeSystemsWithRealScalingAndPlaces (2.2, 2.4), says they are to cite 8.3–8.5, and says the roadmaps for the end goal "are not opened yet".
- C03 — repaired: the locator line of 1.3 now ends "the form of (d) for a real-valued lattice and the form of (e) for any lattice are this roadmap's."
- N01 — repaired: 8.3 now says "Only this second route uses 8.2; the route above does not, so 8.3 does not wait for 8.2."

## Verified sound

| statement | instances tried | stated side | independently computed side | result / change |
|---|---|---|---|---|
| 1.1 theorem, recorded as Tau Ceti `StrictMono.isModularLattice` | pinned declaration opened; a copy of the Lean file with the extra import and a one-line `example` | a real-valued lattice is modular | declaration needs `Add`, `IsRightCancelAdd`, `Preorder` on the target (ℝ has them), `StrictMono f` = (ii), the sum identity = (i); `StrictMono.isModularLattice h.strictMono h.sup_add_inf` elaborates with no error | the line is true at the pin; (iii), (iv) not used |
| 1.1, pentagon Check against the recorded theorem | 0 < a < c < 1 with b | no val exists | (i) on (a, b) and (c, b): val(a) = val(1) + val(0) − val(b) = val(c); (ii) wants val(a) < val(c) | agree: a non-modular lattice fails the lemma's hypotheses |
| 1.3 locator sentence | AAC26 `SS/MeasuredSystems/DirectedPartialSups.lean`, fetched at the cited commit | the laws of (d) and the interval of (e) are stated there for continuous rank lattices | `existsIsLUB`, `existsIsGLB` in the real-valued namespace (AAC26 lines 170, 188; namespace ends 239); `infLeInfLeftRelBoundEq`, `supLeSupLeftSupLeSupRightEq`, `instIcc` in the complete-rank namespace (lines 294, 299, 346; namespace 241–349) | sentence true |
| 8.3, sentence on the two routes | inputs of the first route listed against 8.2 | only the second route uses 8.2 | first route uses 1.3(e), 3.4, 7.1, 7.2(b), 8.1(b) and (d); none is 8.2; Needs of 8.3: 1.3, 3.4, 7.1, 7.2, 8.1; Layer 8 Dependencies say the same | agree; no cycle, 8.2 needs 2.2, 3.2, 7.1 |
| `Suggested.lean` after the removal | elaboration at the pins | 16 theorems, no use of the removed name or import | 16 `sorry` warnings (17 before), no error, no other warning; the removed name occurs in no other roadmap on main or at an open head | agree |

The rows of the previous review for the untouched statements (1.3(d) and (e), 8.1(c), 8.3, 8.4, 8.5) stand as in the previous review, of `406d12b`.

The changed sections (1.1, 1.3, 8.3) cite no other roadmap on their Needs lines, so there is no supplier-citation table.

- Changed passages: every hunk read (README 1.1, the locator line of 1.3, the second route of 8.3; `Suggested.lean` header, module docstring and the removed theorem). No section, target, source, layer or id is added, removed or renumbered. The item of 1.1 keeps its full statement, route, Needs and Checks; the Mathlib entry for `IsModularLattice` in the supplier list still serves 1.1 and Layer 2.
- Source locators checked against the text: 1 (AAC26 `DirectedPartialSups.lean`, for the seeded target 1.3, the only seeded target the change touches).
- Library declarations opened at the pins: Tau Ceti `TauCeti/Order/ModularLattice/Grade.lean`, `StrictMono.isModularLattice` (in the root namespace, as the README writes it).
- The pull request's text against this head: the title and every sentence of the description agree with the head (the 1.1 record line, the removed Lean theorem and import, the locator sentence, the 8.3 sentence, 3 strengthened and 45 editorial units). PartII §§4.2, 7.2, 7.3 and LatticeSystemsWithRealScalingAndPlaces §§2.2, 2.4 exist at their open heads under the subjects the description gives.
- Automatic checks: every check passed at this head. Run again here: the dependency check, `depcheck: 160 roadmaps, 1121 edges, 0 problem(s)`; the section check, `sections: 0 finding(s) against 8d786056487f (CYCLE, UNRESOLVED and HELD block)`. Nothing outside the folder changes besides the pull request's own fingerprint record.
- Fingerprints: 48 transitions, 45 editorial, 3 strengthened, none unclassified, none read otherwise than recorded. Since `406d12b` the record changed only the new fingerprints of 1.3 and 8.3 (still strengthened) and the note and digest of the editorial group. 1.1 is rightly editorial: its theorem, hypotheses and conclusion are as on `main`; it gains a record line and loses its `sorry` restatement.
- Filed text: none found.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartII, ContinuousRankLatticesAndFiltrationsPartIII, ContinuousRankLatticesAndFiltrationsPartIV, LatticeSystemsWithRealScalingAndPlaces and EntropyProfilesAndGaussianModels at their open heads, and CATZeroSpaces on main; the change since `406d12b` shares nothing new. As before: the Hadamard property and the general superadditivity are shared with PartII and LatticeSystemsWithRealScalingAndPlaces; owner ContinuousRankLatticesAndFiltrations, on main, and the description now says so.

Source independence: changed passages only. 3 passages compared with 2 texts (the record line and route sentence of 1.1 with the Tau Ceti docstring; the locator sentence of 1.3 with AAC26 `DirectedPartialSups.lean`; the 8.3 sentence, which has no source counterpart); nothing shared beyond a declaration name. No layer is added, removed or reordered, so the arrangement is not compared again. Largest share of locators: AAC26, 85 of the 95 in the layers.

Research link: 8.3–8.5 state, for the L² filtrations of a continuous rank lattice, the CAT(0) cone structure (superadditive pairing, comparison inequality, non-expansive sum) that LSABC26 (Sernau, with Claude, 2026, a rewriting of the Lean proofs of Alpöge et al.) builds in `src/Lib/CatZero/Basic.lean` and `RealFiltration/Sum.lean`; AAC26 project 11 uses the lattices and filtrations. Rests on LSABC26, read, and the README.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, meets publication, personal mathematics and fit for AAC26. AAC26 carries the central notions and a complete CAT(0) instance for its L² points (`SS/CAT0Geometry`). The general 8.3–8.5 are also located in LSABC26 (unrefereed; owner L. Sernau) and, for finite length, in Cornut, arXiv 1703.08047 (venue unverified). The field is mathematics; no cited author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- AAC26 `SS/L2Filtrations/AEqTop.lean` and the statements of `SS/MeasuredSystems/RealValuedLattice.lean` beyond its definitions, the other two files of the locator line of 1.3, were not compared again: the line's new sentence concerns only the declarations of `DirectedPartialSups.lean`, which was read.
- The seeded targets in untouched text (3.1, 3.2, 3.4, 4.2, 4.4, 5.2, 5.3, 6.1, 7.2, 8.4, 9.1, 10.1–10.3) were not checked at their locators again: they are unchanged since the previous review.
- Cornut, arXiv 1703.08047, named in the carried `Scope:` line, was not opened in this round.

## Source issues

- none

## For the human reviewers

- none
