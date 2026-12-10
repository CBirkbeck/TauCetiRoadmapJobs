# Review of PerfectoidQuotientsPartII (pull request #2272 at 78fa45e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `cf0d268`. The change renames one consumer in "Downstream consumers"; I checked the renamed bullet against the consumer's own text at this head, the untouched "Not owned here" sentence that points at it, the cited sections Q7.1–Q7.3 and the pull request's description, and found no finding: the folder is ready for human approval. The head is the one the previous review read, so its two small corrections are both unrepaired and are repeated here; neither blocks. Nothing is left for a human to decide.

## C01 — The renamed consumer is described by a subject it disclaims, at a locator that is not that subject

A reader who follows the bullet into FlatCohomologyOfHenselianAndCompleteRings to find the pro-fppf site will not find it there. The bullet in "Downstream consumers" (README lines 1652–1653) says the consumer covers "flat cohomology and the pro-fppf site of Česnavičius–Scholze §4.1.1" and "uses the ind-fppf and ind-syntomic ring maps of Q7.1–Q7.3". Only the name was changed; the description was written for another subject.

- The consumer's overview (its README, line 3) gives its theorems as those of Česnavičius–Scholze §§5.6–5.7. Its "Scope and ownership" (line 361) places "the pro-fppf topology and the perfection of its covers (CS24 §4.1.5 and Lemma 4.1.6)" with PrismaticCohomologyPartIII §6.0, not with itself.
- CS24 §4.1.1 is on crystalline Dieudonné modules over perfect bases; the pro-fppf site is §4.1.5.
- The consumer cites this roadmap for "§§Q7.1–Q7.3 (ind-fppf maps and stability)" and for the compatible-root cover in the Q9.6 proof route (its lines 333 and 449–451). The word "syntomic" occurs in its README once, where it names this roadmap as the owner of ind-syntomic maps; and the Q9.6 use is not mentioned in the bullet.

The untouched sentence under "Not owned here" (lines 1740–1742) lists "the pro-fppf site (§4.1.1)" among the consumers "listed under Downstream consumers"; after the rename no consumer listed there has that subject.

A wording that would be right for the bullet: "FlatCohomologyOfHenselianAndCompleteRings (flat cohomology of henselian and complete rings, Česnavičius–Scholze §§5.6–5.7) uses the ind-fppf ring maps and their stability (Q7.1–Q7.3) and the compatible-root cover of the Q9.6 proof route." Under "Not owned here", "the pro-fppf site (§4.1.1)" would become "the continuity formula and adic descent for flat cohomology (§§5.6–5.7)".

## C02 — The description does not say that the pull request revises this roadmap on main

The description presents one new roadmap folder, and its validation paragraph ends by saying that the pull request changes no path outside that new folder. The head also changes one line of this roadmap's README (line 1652) and four lines of the PurityForFlatCohomology README, both on main. A sentence that would be right: "It also revises two roadmaps on main to use the new name: one line of the Downstream consumers of PerfectoidQuotientsPartII and the ownership paragraphs of PurityForFlatCohomology. No statement, layer or Lean declaration of either changes." The last clause of the validation paragraph would then name the two folders.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Consumer bullet, lines 1652–1653 (changed) | consumer's overview, scope and supplier contract; CS24 contents and §4.1 | consumer: CS24 §§5.6 (p. 71), 5.7 (p. 78); §4.1.1 = Dieudonné modules; pro-fppf = §4.1.5, owner PrismaticCohomologyPartIII §6.0 | description and locator wrong for the new name | C01 |
| Q7.1 ind-fppf, on the root cover the consumer takes from Q9.6 | `A = 𝔽₂`, `a = 1`; `A = 𝔽_p`, `a = 0`; `A = 0` | `𝔽₂[T]/(T² − 1) = 𝔽₂[T]/(T − 1)²`: free of rank 2, nonreduced, faithfully flat; `𝔽_p[T]/(T^p)` free of rank `p`; over `0` every algebra is `0` | finite free stages, so ind-fppf | none |
| Q7.3 products and colimits (cited range; Example at line 783) | empty product over `ℤ` and over `0`; `A[T^{1/p^∞}]` | over `ℤ`: `0 ⊗ 𝔽_p = 0`, flat, not faithfully flat; over `0`: `0 = A`, ind-fppf; colimit of free rank-`pⁿ` stages, all fibres nonzero | ind-syntomic but not ind-fppf, as the README says | none |
| "uses the ind-syntomic ring maps" (changed bullet) | every occurrence of "syntomic" and of this roadmap's name in the consumer README | "syntomic": 1 occurrence (ownership sentence, line 359); citations: Q7.1–Q7.3 glossed "ind-fppf maps and stability", Q9.6 | ind-syntomic maps not used by name | C01 |

- Previous review's remarks at this same head: C01 not repaired, C02 not repaired (the live description is unchanged); both repeated above.
- Source locators checked against the text: 4 (CS24 §4.1.1 at CS24 line 1476; §4.1.5 at line 1538; §5.6 at line 2954, p. 71 by the contents at line 40; §5.7 at line 3256, p. 78 by line 41). The seeded sample of theorem locators does not fall in the changed passage, which cites no theorem.
- Cross-roadmap citations resolved: 1 changed (FlatCohomologyOfHenselianAndCompleteRings, at this head: lines 3, 333, 359, 361, 449–451). No roadmap named SchemeAndStackFoundationsPartII exists on main or among the open roadmap folders, so the old name pointed nowhere.
- Record: 0 headings, 0 layers and 0 Lean declarations removed, retitled or added; `Suggested.lean` is identical to the merge base.
- Automatic checks at this head: all passed. Dependency check output: `depcheck: 31 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: 16 warnings, each `declaration uses sorry`; no error.
- Files changed outside the three folders the pull request owns: none.
- Downstream-use check not repeated: a review of a change, and no statement changed.

Overlap check: read FlatCohomologyOfHenselianAndCompleteRings (this head), PerfectoidQuotients, PerfectoidSpacesPartII, PerfectoidSpaces, DirectSummandsAndBigCohenMacaulay and PurityForFlatCohomology, each searched for ind-fppf, ind-syntomic and pro-fppf maps and read where they occur. Ind-fppf and ind-syntomic maps (Q7) and the Q9.6 root cover: owner this roadmap, cited by FlatCohomologyOfHenselianAndCompleteRings and PurityForFlatCohomology (§Q7.1); PerfectoidQuotients §1.2 owns only the modulo-`p` refinement and leaves the ordinary statement to this roadmap; the pro-fppf site: owner PrismaticCohomologyPartIII §6.0. Nothing else shared. No other open pull request changes this roadmap, and no cited id is dropped.

Source independence: changed passages only; 1 passage compared with 1 source (CS24), none shared (the changed line carries a roadmap name and a locator, no source prose); largest share CS24, 59 of about 120 locators; contents not compared, since the diff adds, removes or reorders no layer.

Research link: Layers Q5–Q9 are the structure theory of integral perfectoid rings and the ind-syntomic André lemma of Česnavičius–Scholze (2019, §§2.1–2.3), which that paper uses for purity for flat cohomology; Q10 connects to Bhatt (2016) and Heitmann–Ma (2017) on regular local rings. Rests on the README's overview and "Downstream consumers".

## Not verifiable

- none in the changed or affected text.

## Source issues

- none

## For the human reviewers

- none
