# Review of NoPatchRuleByDiagonalizationPartVII (pull request #8160 at a61e54b)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `a61e54b`, and this round read the pull request's title and description, as they stand now, against the head; no sentence of them is contradicted by the files and no change a reader must know of is left out. The earlier small correction (the description said that (OL) and (SR) enter only as hypotheses) is repaired. One format note is carried, not blocking. Left for the humans: the licence question and the arrangement, both about the Apache-2.0 OAI library, as before.

## N01 — The Conventions bullet "Numbering" (line 24) points to "the text this roadmap was written from", which a reader cannot consult

Carried from the previous review; the README is unchanged. The section ids stand on their own: the first sentence, with its examples §2(d), §8(b)(iii) and §11(d), could go; the sentence on (M1)–(M6) and the windows of Layer 0 would stay.

## Previous findings

The previous report has no finding (no R01). Its two other remarks:

- C01 — repaired: the description's "Approach and generality" now ends "PlanarPricesInPositiveCharacteristic makes the results assuming (OL) or (SR) unconditional", which is what 10.1(b), 11.1(b) and 11.3(b) state.
- N01 — not repaired: Conventions, "Numbering", still reads "the clause §N(x) of the numbering by paragraphs and letters of the text this roadmap was written from"; carried above as a format note.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 10.1(b), 11.1(b), 11.3(b), as the description now cites them ("makes the results assuming (OL) or (SR) unconditional") | one-part cut deck, c = {r}, one vertex with four stubs | block B = V, no dart leaves B, so 0 ports, empty list lifts openly; p = {{r}} only; 11.3(b): a·0 = 0 ≤ 1 = #c | holds with no class assumed; description agrees with README lines 713, 774, 805 | none |

The rows for the other statements stand as in the previous review, of `a61e54b`: no statement changed.

The pull request's text against the head, sentence by sentence:

- Title and scope of the change: the pull request adds the folder (README, `Suggested.lean`, `metadata.toml`; 1778 insertions, no deletion, nothing outside the folder); the description says so and names the three files.
- Summary block, "What this roadmap builds": seventh part, sockets as key pairs at four ports, configurations as balanced multisets with one root, the unique-lift criterion, refinements, factorisation over boundary messages, the zipper, unique decomposition into descriptors, catalogs and choices: each is in the README's Summary (lines 3–10) with the same hypotheses, in shortened form.
- Summary block, "Why Tau Ceti wants it": opens with the end goals and the chain as the README's Summary gives them (DivisorClassesOnSurfacesOverFiniteFields; ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness; through NoPatchRuleByDiagonalizationPartVIII, NoPatchRuleByDiagonalization, PlanarPricesInPositiveCharacteristic modulo a prime and ArithmeticTensorProductFormula dyadically); "Parts IX and X also use it" is the second bullet of Downstream consumers. The same end goal opens the filed text's "Why it matters for the library" (board issue 40785).
- Summary block, "Approach and generality": Tau Ceti's `Function.exists_equiv_of_occCount_eq` and `Function.occCount_eq_count_map_univ` (`TauCeti/Data/Fintype/Fiber.lean`) and `Multiset.map_univ_val_eq_of_equiv` (`TauCeti/Data/Multiset/Fintype.lean`) exist at the pin; 7.4 is the one section with no Locator line ("written afresh"); windows with any number of terminals is the Conventions bullet "Kits and decks".
- Prose: its six tools are Layers 2–3, 4.2(b), 7.2 with 7.4, 6.1 with 6.2(a), 10.1 with 10.3, and 12.3 with 13.1; "the Lean imports none of them" holds (five `Mathlib.*` imports, no other); the three suppliers still open (NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, PlanarPricesInPositiveCharacteristic) are the three the supplier contracts name that are not on main; TemperleyLiebOperatorAlgebras, LowRankRandomizedAndTensorApproximation and MeanFieldAndBeliefPropagation are on main.
- Validation sentence: matches the rerun checks below.

- Automatic checks, rerun at this head: full gate zero on every count; dependency check `depcheck: 90 roadmaps, 372 edges, 0 problem(s)`, no UPWARD or CYCLE line; section check `sections: 0 finding(s)`, with NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII and PlanarPricesInPositiveCharacteristic read at their open heads 665c444, 43e69c7 and 031ad26; no supplier gap; no change outside the folder; `metadata.toml` is math.CO with `core = true`.
- Elaboration: `Suggested.lean` gives 9 `sorry` warnings (the 9 headline theorems) and nothing else.
- Library declarations opened at the pin this round: 3 (the Tau Ceti ones above). Cross-roadmap names resolved this round: 14 (the roadmaps the description names; on main, at an open head, or as a board package for Parts IX and X).
- Supplier citations: no section changed, so no citation table is owed; the 44 rows of the previous review stand.
- Seeded sample: no sampled section falls in a changed passage (none changed); the previous review read all 15 against OAI26lib.
- Fingerprints: no unit of the folder changes fingerprint; the roadmap is new.
- Filed text: one paragraph compared this round (the end goal of board issue 40785 against the description and the README's Summary); the 13 sections stand as compared in the previous review; departures: none.

Overlap check: read NoPatchRuleByDiagonalizationPartVIII, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartVI, NoPatchRuleByDiagonalizationPartIV (the open list; the two lists on main are empty), as the previous review did; shared: port maps, flows, panels, cuts, local rules, sockets, kits, decks (owner NoPatchRuleByDiagonalization, cited) and renaming, joins, windows, substitution, glued maps (owner NoPatchRuleByDiagonalizationPartII, cited); nothing else shared. The overlap report lists no dropped id and no other pull request changing this folder.

Source independence: changed passages only: none changed in the folder, so no new passage was compared; the previous review's result stands (20 passages against 7 files of OAI26lib, none shared; largest share OAI26lib, 41 of 42 Locator lines; arrangement reported to the human reviewers).

Research link: the headlines are the record calculus with which NoPatchRuleByDiagonalizationPartVIII writes one compression round of the diagonal proof that the patch rule fails (OAI26lib 2026, D/GrammarReplace.lean module header); 7.4 is the distributive law along a vertex partition, of which the library's factorisation over glued windows is the case 7.2. Rests on the README's Summary and on the library text read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions…") meets the published, personal and fit tests for OAI26lib (openai/math, Diagonal/Grammar*.lean at 25d68c0), which carries every central notion and every Lean headline but 7.4 (3.1(a) is its Refines.value for any g); 7.4 is the multi-block form of Szegedy's gluing identity, J. Amer. Math. Soc. 20 (2007) §2.3 eq. (1). Field: finite combinatorics. No cited author matches CBirkbeck.

## Not verifiable

- The random Checks of 3.2, 6.1, 7.2 and 7.4: their samples are not given, so the counts cannot be reproduced (as in the previous review; untouched).
- The description's sentence on AI assistance (which model ported the package): not checkable from the files; the board holds one package review and two red-team rounds, as it says.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s `CutDeck` (fields `name`, `part`, `peer`, `guarantee`), `CutDeck.Layout` and `CutDeck.Catalog` (`count`, `alt`, `charge`) follow `CutDeck`, `Layout` and `Catalog` of OAI26lib D/GrammarReplace.lean (openai/math at 25d68c0), stated there to be under Apache-2.0.
- Arrangement: Layers 1–13 follow the declaration order of OAI26lib's four Grammar files, as §§1–13 of board issue 40785 prescribe; the README's Dependencies force that order except where Layers 5 and 8 sit and whether 3 precedes 4.
