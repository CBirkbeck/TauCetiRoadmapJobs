# Review of NoPatchRuleByDiagonalizationPartVIII (pull request #8049 at 843b75d)
**Verdict:** accepted

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math at 25d68c0, an unrefereed Lean library, read: 13.1 is PatchImpliesCompression.stepFlavor of GrammarStep.lean). Field: mathematics (combinatorics of port maps and exact counting). The library's author is OpenAI, not the pull request's author.

**Summary.** Accepted: the folder is unchanged since the head the previous review accepted, and this round read the pull request's title and description against it and found no sentence the head contradicts and no change left unstated. The one small correction of the previous review is repaired: the description now names NoPatchRuleByDiagonalizationPartVII as a supplier with no pull request. There is no finding, no small correction and no format note. Two matters stay with the human reviewers: no tool records the dependency on Part VII, and the arrangement and licence of the single source.

## Previous findings

- C01 (the previous review had no finding; this was its small correction) — repaired: the description now reads "NoPatchRuleByDiagonalizationPartVII, which the README cites throughout for the calculus of records, is a supplier as well: it is an accepted design on the board with no pull request yet".

## Verified sound

| statement | instances tried | values computed (description side / head) | result |
| --- | --- | --- | --- |
| 13.1 and 13.2, the compression input as the description's summary states it | the description's clauses against README 13.1, 13.2 and `compression_every_t`; p = 0 and t = 0 | "for all p, z, t", "T large", "a terminal" (1 ≤ b), "at most B(p) vertices", "small at width B(t)", "parameters z and t": the same six clauses in 13.2 and in the Lean binders; B(0) = 2^(0·T) = 1, so p = 0 gives one-vertex slabs and t = 0 width 1 | agrees |
| the description's four classes as hypotheses | Lean binders of `compression_input` | hPC, hOL, hSR, hCS: four explicit hypotheses, then PatchRule φ → CompressionProperty φ | agrees |
| "the proofs splitting only in clipping and cooling" | README 13.1 Checks, contract of base §1.1 | routes split in 4.4 (clipping) and 6.3(i) (cooled alternatives) only | agrees |
| "the planned ninth and tenth parts reuse its reset step and threshold" | README, Downstream consumers | Part IX: the step of 2.2(i), general form 0.1; Part X: 13.1 and the threshold of 12.1 | agrees |
| "Part VII … no pull request yet, so the merge order below does not list it" | the open roadmap pull requests' index, the description's merge-order paragraph, the board | no open pull request adds NoPatchRuleByDiagonalizationPartVII; the paragraph lists 12 pull requests, none of them Part VII; the board holds its design | agrees |

The rows of the previous review for the statements of the folder stand as in the previous review, of `843b75d`: the folder changed by 0 lines. No section changed, so no table of supplier citations is owed.

- Pull request's text: title (adds a roadmap), the summary block (3 paragraphs) and 5 paragraphs of prose read against the head; end goals and chains as in the README's Summary; "the Lean imports none of them" true (Mathlib imports only); the outside-folder diff is empty; 2 review rounds and 2 red-team rounds match the board's reports.
- Automatic checks, rerun at this head: all passed. Dependency check: "depcheck: 87 roadmaps, 353 edges, 0 problem(s)". Section check: "sections: 0 finding(s)", the citations of NoPatchRuleByDiagonalization, PlanarPricesInPositiveCharacteristic and NoPatchRuleByDiagonalizationPartII read at their open heads.
- Elaboration of `Suggested.lean`: six warnings, all `declaration uses sorry`; no error.
- Fingerprints: no unit of the folder changes fingerprint; no record to read.
- Overlaps: no other open pull request changes this roadmap, drops an id it cites, or adds the same id.
- Filed text: no passage changed, none compared this round (13 sections compared by the previous review); departures: none.

Overlap check: as in the previous review (read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, PlanarPricesInPositiveCharacteristic and the design of NoPatchRuleByDiagonalizationPartVII); nothing shared beyond what is cited; the folder is unchanged and the overlap report lists nothing new.

Source independence: changed passages only: none changed, so none compared this round; the previous review compared 12 passages with 1 source, longest shared run four words; largest share OAI26lib, 44 of 44 locators; contents compared with the section headings of its four main files: independent as a whole, Layers 9–13 following GrammarStep's parts in an order the needs lines of 11.3, 12.1 and 13.1 force up to two exchanges.

Research link: 13.1 is the step from the patch rule to compression in the diagonal argument of the OpenAI formal library (OpenAI, 2026), whose final statement feeds its results on divisor classes of surfaces over finite fields and on Ш over function fields; from the README Summary and GrammarStep.lean and GrammarSpec.lean of OAI26lib, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math at 25d68c0, an unrefereed Lean library, read: 13.1 is PatchImpliesCompression.stepFlavor of GrammarStep.lean). Field: mathematics (combinatorics of port maps and exact counting). The library's author is OpenAI, not the pull request's author.

## Not verifiable

- §§2.4, 3.4 and 7.4 of the planned NoPatchRuleByDiagonalizationPartIII, named only in the comparison of 13.1 and the Check of 12.1: the board holds its target and no design text.
- How the tools read the unsigned Part VII citations once Part VII is in the tree: not tested; at this head they read none of them.

## Source issues

- none

## For the human reviewers

- NoPatchRuleByDiagonalizationPartVII, a supplier on the needs lines of Layers 1–11, is an accepted board design with no pull request; the description now says so, but its citations carry no §, so no check and no merge-order paragraph enforces that this pull request merges after it.
- OAI26lib, the only source, is machine-written, unrefereed and Apache-2.0; Layers 9–13 follow the parts of GrammarStep.lean in order, and the titles of Layers 4 and 9 nearly repeat those of Clip.lean and GrammarStep.lean.
- `Suggested.lean` keeps the library's names and hypothesis names in `Clip`, `overhead`, `Params`, `reset`, `clip_expands` (expands_prod) and `Params.Plan` (repository openai/math, Diagonal/Clip.lean, GrammarReset.lean, GrammarStep.lean).
