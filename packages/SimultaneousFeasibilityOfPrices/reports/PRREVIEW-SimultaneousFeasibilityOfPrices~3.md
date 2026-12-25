# Review of SimultaneousFeasibilityOfPrices (pull request #8975 at a3ca37f)
**Verdict:** accepted

**Summary.** Accepted, on an incremental re-review of the 8 lines changed since 4f70ccd: the one finding of the previous review is repaired (the stitching of tests is no longer claimed as owned here; 1.21 says that it belongs in ActivationOfProjectedProducts Layer 2), and the three changed passages say nothing untrue. There are no findings, no small corrections and no format notes. One finding of an earlier round stays deferred to ConvexAnalysisAndDuality §1.5, and one licence question is left for a human, the same as before.

## Previous findings

- R01 — repaired: 1.21 opens "This section belongs in ActivationOfProjectedProducts Layer 2"; Scope and ownership drops 1.21 from what is owned and says "these sections are stated here, all but 1.21 are owned here".
- C01 — not repaired: deferred (D01).
- C02 — repaired: the description reads "every other roadmap the README names is a consumer (…), or is named only for ownership, for a comparison, or because it uses the same words for other objects".
- N01 — repaired: ConvexAnalysisAndDuality's Downstream consumers ends with an entry saying that this roadmap uses the first headline of 1.5 in its 4.16 and 4.17(d)(i).

The two small corrections of the review of 4c3750b are also repaired: Downstream consumers no longer calls SimultaneousArithmeticRealizationPartIII planned, and the opening of 1.21 now restricts its claim to 1.3, 2.10(c)–(e) and Layer 5 and says that the stitching of ⊔ in 2.10(a) is applied with cold second tapes only. Neither repair introduced a new problem.

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.21 opening: every second test of 1.3, 2.10(c)–(e), Layer 5 is exact | 1.3(c); the five pairs and unmixing of 2.10(c); 2.10(d), (e); 5.18(b)–(e) | second tests: reveals(r) + cold b; 0, cold y, tap(a, f), tap(a, g), 0 ⊔ step(−a); cold y, cold tap; cold 0 ⊔ B, step(−a), cold tap, cold step(a) | all exact reads only (reveals and ex are exact; cold has no probe labels, Conventions) | none |
| 1.21 opening: ⊔-stitching of 2.10(a) applied with cold second tapes only | the uses in 5.18(b) and 5.18(e), the only ones | 5.18(b): second tape 0 ⊔ B, B cold; 5.18(e): second tape 0 ⊔ step(a) (upper) and 0 ⊔ step(a) (lower), cold | true; 2.10(a) itself is stated for tapes at any ports | none |
| 1.21 opening: (d) and (f) follow from the definition | (d) with X = ex(d, f), Y = ex(e, f), s = d + e − 1; (f) with T one read r | (d): generator (d + e, exact, f), then ex(s, f) ≤ ex(d + e, f); (f): Can(X, r) from {r} ≤ T ≤ X, generator at depth(r) + 0 | both follow from generators, sums and passage to smaller tests | none |
| 1.21 opening against ActivationOfProjectedProducts 2.3(d) (design on the board) | its definition; its listed closure laws | least class with the same generators, 0, sums, smaller tests, Y exact; laws: larger X, Y; pull-backs; shifts; dilations; sums of pairs | as described; it states neither (d) nor (f) of 1.21 | none |
| 1.21 Check (unchanged statement the opening cites) | Ω = {0, 1}, X = ex(a, id), Y = ex(b, id) | non-constant generators have depth ≤ a + b; ex(a + b, id) stitched, ex(a + b + 1, id) not | true, and Y is exact, so the Check holds in 2.3(d) as well | none |

The rows for the untouched statements stand as in the previous review, of 4f70ccd.

The changed passages add no `*Needs:*` item; the supplier citations of 1.21 are unchanged:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.21 | PressureLawsAndTaggedPackets §1.6 | yes, open pull request at 4300cfd | yes: Can, the order, pull-backs | unchanged |
| 1.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open pull request at 9924448 | yes: (o) transitivity, shifts, ex(d, f) ≤ ex(e, f) for d ≤ e | unchanged |

- Changed passages: 3 (the opening of 1.21; the Realization bullet of Downstream consumers; two sentences of Scope and ownership), each read against the sections it names.
- Cross-roadmap statements resolved: ActivationOfProjectedProducts 2.3(d), Layer 2, and its Scope and ownership (design on the board; no text on main or in an open pull request, so "planned" is right); SimultaneousArithmeticRealizationPartIII (open pull request at 30682b6), whose scope leaves "the wallet bank and the inventory theorem" to this roadmap and its parts, citing SimultaneousFeasibilityOfPricesPartII §§0.12(e) and 5.17(e); SimultaneousArithmeticRealization is on the board only, so "planned" is right for it.
- Outside the folder since 4f70ccd: two lines added to the Downstream consumers of ConvexAnalysisAndDuality (the entry of N01), true of 4.16 and 4.17(d)(i), with no statement, instruction or gap.
- Automatic checks: gate OK, every counter 0; dependency check "133 roadmaps, 643 edges, 0 problem(s)"; section check "0 finding(s)".
- Elaboration: `Suggested.lean` elaborates with the two `sorry` warnings only; the diff changes no Lean line.
- The pull request's text against this head: the title, the summary block and the prose agree with it (stitching "stated here in 1.21; the section says that it belongs in Layer 2 of the planned ActivationOfProjectedProducts"; the consumer entry in ConvexAnalysisAndDuality is named).
- Fingerprints: none; the roadmap is new.
- Filed text: one paragraph of 1.21 and two of the closing sections compared (board issue 41540, its "Owned elsewhere" entry for stitching); departures: none. The filed citation of ActivationOfProjectedProducts for stitching is carried as the statement of 1.21 with the sentence saying where it belongs, since that roadmap has no text in the repository.

Overlap check: read SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV, SimultaneousArithmeticRealizationPartIV and PressureLawsAndTaggedPacketsPartII as in the previous review (the list on main is empty); the change shares nothing new. Stitching: owner ActivationOfProjectedProducts 2.3(d), stated here in 1.21 until that roadmap has a text. ConvexAnalysisAndDuality §1.5: added by this pull request and by two others (D01).

Source independence: changed passages only; 3 passages compared with 1 source (OAI26lib, as its declarations are described in the README's locators), none shared; the largest share of locators is OAI26lib's, 65 of about 100, as before; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: the headlines are steps of the inventory theorem, the formal counterpart of OAI26TSF Theorem 9.9 (simultaneous feasibility, p. 238), which the manuscript uses on its route to the finiteness of Tate–Shafarevich groups. The discrepancy of 5.20 is modelled on the Ruzsa distance and its triangle inequality (Tao 2010, (12), (16)). This rests on the README and on OAI26TSF §§9.2–9.3.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for OAI26lib (openai/math at 25d68c0, unrefereed), which carries the four headlines (Palette.of_books, Book.threat, Execution.delta, Shape.card_le); 1.1(f) generalises the last by elementary counting. Field: mathematics. No cited author or owner is the pull request's author.

## Not verifiable

- OAI26lib AP/Scene.lean (prod_stitch) and ER/LEX/Stitch.lean were not reopened in this round: the diff changes no statement or locator, and the claims of the new paragraph were checked against the README's own 2.10(a) and 1.21.
- The pagination of the published Tao10 (Combin. Probab. Comput. 19, 2010) was not read, as before; the README cites arXiv v5.

## Source issues

- none

## For the human reviewers

- Licence: in `Suggested.lean`, `Shape` follows OAI26lib EllipticRank/Gems/Shape.lean `Shape` (openai/math at 25d68c0, Apache-2.0, no copyright line in the file). The name and the fields `cell`, `Sig`, `coord`, `coord_smul` are the same. `Shape.card_cell_le_of_injective` has the statement and binders (f, hf, c) of its `Shape.card_le`.
