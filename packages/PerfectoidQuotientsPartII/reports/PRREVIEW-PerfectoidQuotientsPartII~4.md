# Review of PerfectoidQuotientsPartII (pull request #2272 at 78fa45e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `cf0d268`. The change renames one consumer in "Downstream consumers"; I checked the renamed bullet, the untouched "Not owned here" sentence that points at it, the cited layer Q7 and the consumer's own text, and found no finding: the folder is ready for human approval. There are two small corrections, none blocking. The bullet still describes the consumer as the pro-fppf site at a locator that is not the pro-fppf site, and the pull request's description does not say it revises this roadmap. Nothing is left for a human to decide beyond the licence note carried from the earlier review.

## C01 — The renamed consumer is described by a subject it disclaims and a locator that is not that subject

A reader who follows the bullet will look in FlatCohomologyOfHenselianAndCompleteRings for the pro-fppf site and not find it. The bullet in "Downstream consumers" (README lines 1652–1653) says the consumer covers "flat cohomology and the pro-fppf site of Česnavičius–Scholze §4.1.1" and "uses the ind-fppf and ind-syntomic ring maps of Q7.1–Q7.3". Three things are wrong here.

- The consumer covers the continuity formula and adic descent of Česnavičius–Scholze §§5.6–5.7 (its overview, line 3). Its "Scope and ownership" says the pro-fppf topology (CS24 §4.1.5 and Lemma 4.1.6) belongs with PrismaticCohomologyPartIII §6.0 and that "none of them is planned here".
- CS24 §4.1.1 (p. 36) is about crystalline Dieudonné modules over perfect bases. The pro-fppf site is §4.1.5 (p. 37).
- The consumer's *Needs:* lines cite this roadmap for "§§Q7.1–Q7.3 (ind-fppf maps and stability)" and for the compatible-root cover of the Q9.6 proof route. It never uses ind-syntomic maps: "syntomic" appears in its README only where it names this roadmap as their owner.

The untouched sentence "Not owned here" (lines 1740–1742) points at the same bullet when it lists "the pro-fppf site (§4.1.1)" among the consumers. After this change, no consumer listed there owns the pro-fppf site.

A wording that would be right for the bullet: "FlatCohomologyOfHenselianAndCompleteRings (flat cohomology of henselian and complete rings, Česnavičius–Scholze §§5.6–5.7) uses the ind-fppf ring maps and their stability (Q7.1–Q7.3) and the compatible-root cover of the Q9.6 proof route." In "Not owned here" you could either drop "the pro-fppf site (§4.1.1)", which §§3–6 already covers, or replace it with "the continuity formula and adic descent for flat cohomology (§§5.6–5.7)".

## C02 — The description does not say that the pull request revises this roadmap on main

A reader of the description learns of one new roadmap folder only. The last clause of the validation paragraph also says that the pull request changes no path outside the new roadmap folder. The head, however, changes this roadmap's README (line 1652) and four lines of the PurityForFlatCohomology README, and both roadmaps are on main. A sentence such as this would be right: "It also revises two roadmaps on main to use the new name: one line of the Downstream consumers of PerfectoidQuotientsPartII and the ownership paragraphs of PurityForFlatCohomology (four lines). No statement, layer or Lean declaration of either changes." That last clause of the validation paragraph would then name the two folders instead of counting none.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Consumer bullet, lines 1652–1653 (changed) | consumer's overview and scope; CS24 table of contents and §4.1 | consumer: CS24 §§5.6 (p. 71), 5.7 (p. 78); §4.1.1 = Dieudonné modules p. 36; pro-fppf = §4.1.5 p. 37, owned by PrismaticCohomologyPartIII §6.0 | description and locator wrong | C01 |
| Q7.1 ind-fppf, as the consumer uses it (root cover `A → A[X_a^{1/p^∞}]/(X_a − a)`) | `A = 𝔽_p`, `a = 0`; `A = 0`; one root `a` over any `A` | `𝔽_p[T]/(T^p)` free, basis `1,…,T^{p−1}`; stage `n` free with basis `Y^j`, `j < p^n`, and the transition maps send basis to basis; over the zero ring every module is 0, so the map is ind-fppf | ind-fppf, as the Q9.6 route says | none |
| Q7.3 product and colimit clauses (cited range) | empty product over `ℤ`; over `A = 0`; filtered colimit of finite root extensions | over `ℤ`: `0 ⊗ 𝔽_p = 0`, so not faithfully flat; over `A = 0`: product `0 = A`, ind-fppf; colimit faithfully flat because every fibre is nonzero | "nonempty" is needed and is stated | none |
| "uses ind-syntomic maps" (changed bullet) | every occurrence of "syntomic" and of PerfectoidQuotientsPartII in the consumer README | 1 hit for "syntomic" (its ownership line); its *Needs:* lines cite Q7.1–Q7.3 for ind-fppf maps and Q9.6 | not used | C01 |

The rows of the earlier reviews still hold for every statement the diff does not touch. `Suggested.lean` is byte-identical to the merge base.

- Source locators checked against the text: 3 (CS24 §4.1.1 at CS24 line 1476, p. 36; §4.1.5 at line 1538, p. 37; §§5.6–5.7 at lines 2954 and 3256, pp. 71 and 78, consistent with the table of contents at lines 40–41). The seeded sample (generic "Theorem" targets) does not fall in the changed passage, which cites no theorem.
- Cross-roadmap citations resolved: the consumer FlatCohomologyOfHenselianAndCompleteRings at this head (lines 3, 333, 341, 359, 361, 449–451); PurityForFlatCohomology on main, lines 761–770, cites §Q7.1. Ind-fppf maps have one owner, this roadmap.
- Citation-tool leads in untouched text all resolved. `DerivedDeRham.ordinaryFlatnessFromCompleteFlatness` and `…FaithfulFlatnessFromCompleteFaithfulFlatness` are declared in DerivedDeRhamCohomology `Suggested.lean` on main. `RegularTower.exists_perfectoidTower` is the name PerfectoidSpaces P7.17 proposes on main.
- Automatic checks at this head: every check passed. Dependency check: `depcheck: 33 roadmaps, 153 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: 16 warnings, all `declaration uses 'sorry'`; no error.
- Files changed outside the three folders the pull request owns: none.
- Downstream-use check not repeated: this is an incremental review, and no statement changed.

Overlap check: read FlatCohomologyOfHenselianAndCompleteRings (this head), PurityForFlatCohomology, PerfectoidQuotients, PerfectoidSpaces, PerfectoidSpacesPartII, all on main, and the overlap list, which reports no other open pull request changing this roadmap and no dropped or revision-only id. Ind-fppf maps (Q7) and the Q9.6 cover are owned here and cited by FlatCohomologyOfHenselianAndCompleteRings and PurityForFlatCohomology. The pro-fppf site is owned by PrismaticCohomologyPartIII §6.0 and not by this roadmap. Nothing else is shared.

Source independence: changed passages only. I compared 1 passage with 1 source (CS24) and found no shared wording: the changed line carries a locator and no source prose. The largest share is CS24, about 60 of 125 locators. I did not compare the contents again because the diff adds, removes or reorders no layer (independent as of the earlier full review).

Research link: Layers Q5–Q9 are the structure theory of integral perfectoid rings and the ind-syntomic André lemma of Česnavičius–Scholze (2019, §§2.1–2.3), which that paper uses for purity for flat cohomology (§§3–6). Layer Q10 relates to Bhatt (2016) and Heitmann–Ma (2017) on regular local rings. This rests on the README's overview and its "Downstream consumers".

## Not verifiable

- Stacks Lemma 15.32.2 as the number of tag 0BIQ (untouched text, carried over): the cached Stacks text is only the Commutative Algebra chapter.

## Source issues

- none

## For the human reviewers

- Licence (carried over, untouched text): `Wedhorn` is cited from an arXiv text (1910.05934v1) with no journal reference, and `HM17` from arXiv 1708.05761v3 with no journal named in the README.
