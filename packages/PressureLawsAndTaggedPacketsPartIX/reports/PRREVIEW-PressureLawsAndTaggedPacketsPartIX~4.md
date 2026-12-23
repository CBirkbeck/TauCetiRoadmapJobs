# Review of PressureLawsAndTaggedPacketsPartIX (pull request #8339 at 43f7e75)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review raises no finding, no small correction and no format note. The four changed lines move the locator of the manuscript's proof of the token lemma to pp. 254–255, which is where the source has it, and the title and description agree with this head, including the sentence on characteristic 0 that the previous review asked for. The two deferred findings on the citations of Parts V–VIII stand as recorded; the human reviewers have the one licence question about the Lean names, as before.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- R01 — not repaired: deferred (D01)
- R02 — not repaired: deferred (D02)
- C01 of the previous review (the page of the Taylor step) — repaired: 3.8 (line 239) and the References entry (line 419) both read "the proof of the token lemma, pp. 254–255"; the Scope paragraph's "pp. 250–254" is unchanged and right.
- C02 of the previous review (the description's "any field") — repaired: the summary block now ends "All but the lane transaction is stated over a field, of characteristic 0 for the correction theorem, the token lemma and the vocabulary theorems."

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| locator of the manuscript's proof of the token lemma (comparison paragraph of 3.8, References) | OAI26RHE lines 12963–13035 | page 254 begins at line 12963, proof opens at line 12974 (grid, polynomial per node); page 255 begins at line 13012, Taylor polynomial of degree < m at lines 13020 and 13033 | "pp. 254–255" covers both steps the paragraph names | none |
| 3.8(b) token lemma (the statement the changed paragraph compares) | diff of the folder since a520178 | 2 insertions, 2 deletions, both the page range; hypotheses and conclusion of 3.8(a)–(b) byte-identical | statement untouched | none |
| description's sentence on fields | 1.3(b), 3.8(a)–(b), 3.9(d)–(e); Layer 2 | each of the five theorems opens "Let K have characteristic 0"; Layer 2 is real and natural arithmetic; 4.11 is over a number field | sentence true at this head | none |

Rows for the untouched statements stand as in the previous review, of `a520178`.

**Supplier citations** of the one section a changed passage lies in (3.8; its needs line is unchanged).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.8 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design on the board, earlier in the merge order; heading 2.3 present | yes | as in the previous review |
| 3.8 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board; heading 2.4 present | yes | as in the previous review |
| 3.8 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design on the board; heading 4.8 present | yes | as in the previous review |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 1.3 | accepted design on the board; heading 1.3 present | yes | as in the previous review |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 1.6 | accepted design on the board; heading 1.6 present | yes | as in the previous review |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design on the board; heading 3.11 present | yes | as in the previous review |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design on the board; heading 3.12 present | yes | as in the previous review |
| 3.8 | PressureLawsAndTaggedPacketsPartVIII 3.8 | no: not on main, in no open pull request, no design on the board | not verifiable | deferred (D01) |

- Source locators checked: 1 (the changed one), against OAI26RHE at pp. 254–255, page breaks read in the text.
- Library declarations opened at the pin: none; the change touches no Lean statement.
- Cross-roadmap citations resolved: the 8 of 3.8's needs line (7 to the designs of Parts V and VI on the board, 1 deferred under D01).
- Automatic checks: all passed at this head. My runs: `depcheck: 102 roadmaps, 445 edges, 0 problem(s)` (no UPWARD or CYCLE line) and `sections: 0 finding(s)`, with PressureLawsAndTaggedPackets read at its open head 4300cfd.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `declaration uses 'sorry'` warnings and nothing else.
- Pull request's text: title and description read against the head. The folder holds README.md, Suggested.lean and metadata.toml (`topic = "math.NT"`, `core = true`); nothing outside the folder changes; Parts V–VIII are neither on main nor in an open pull request, as the description says; the summary block's end goals, chain, approach and Part X's uses match the README's Summary, 3.8, 3.9 and Downstream consumers. No sentence contradicted, no change left unstated.
- Filed text: one paragraph compared (the comparison paragraph of 3.8, whose page locator the filed text does not give); departures: none.
- No fingerprint of a unit on main changes; overlaps: none listed, none found.

Overlap check: read PressureLawsAndTaggedPacketsPartXII, PressureLawsAndTaggedPacketsPartXI, PressureLawsAndTaggedPacketsPartII, ArithmeticTensorProductFormulaPartIV and PressureLawsAndTaggedPackets, as in the previous review; the change adds no object. Shared objects: designs, Scale and Cube, owned by PressureLawsAndTaggedPackets §§2.9–2.10 and cited here; nothing else shared.

Source independence: changed passages only: 2 passages (the page range in 3.8 and in the References) compared with 1 source, OAI26RHE, none shared; largest share OAI26lib, 11 of 11 Locator lines, as before; no layer added, removed or reordered, so the arrangement was not compared again: independent as in the previous review.

Research link: the token lemma (3.8) and the lane transaction (4.11) are the Lean form, at the prime 2, of the token lemma (Lemma 3.121, 3.6.5) and the perturbation lemma (Lemma 3.138, 3.6.14) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed), feeding that collection's gate step. Rests on the README and both sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published, personal and fit for openai/math, whose Gate files (commit 25d68c0, read as text) carry every headline (Game.correct, Token.pay, Game.grow, Token.vocabulary, Token.responses, Lane.perturb) without sorry. Field: number theory. Authors OpenAI; none matches the pull request's author.

## Not verifiable

- The citations of PressureLawsAndTaggedPacketsPartVII and PressureLawsAndTaggedPacketsPartVIII: neither part is on main or in an open pull request, and neither has an accepted design (D01).
- The ids of PressureLawsAndTaggedPacketsPartX named in Downstream consumers and in the description's summary block: Part X has no readable design.
- The description's count of earlier review and red-team rounds: a statement about the pull request's history, not about the folder.

## Source issues

- none

## For the human reviewers

- Licence: in `Suggested.lean`, `precision`, `radius`, `Center`, `shape`, `reserve`, `speed`, `bonus`, `cost`, `Allocation.center` and `Allocation.window` share names and statements with `Token.*` in openai/math, Sharp/Gate/Shares.lean and Reserve.lean (commit 25d68c0; the repository states Apache-2.0).
