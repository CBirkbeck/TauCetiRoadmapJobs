# Review of PolyaUrnsAndExchangeableSequences (pull request #5442 at 3460ee3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `eb02585`. The folder's change is the same as at the head the earlier review read: the "Sources:" sentences of 2.3 and 3.2 leave their *Needs:* paragraphs. I checked again that no statement, hypothesis or locator changes, that the repository's reader of needs no longer finds the cycle 2.3 → 4.2 → 3.2 → 2.3, both sentences' Pemantle locators against the text, every library name of the two *Needs:* paragraphs at the pins, the elaboration and the dependency check. Accepted, with no finding. The earlier review's six small corrections and two format notes all still stand, none blocking: two corrections concern the change (a page one too low in both sentences, and a sentence of the description about 3.2), the rest are on untouched text. Nothing is left for a human to decide.

## C01 — In the Sources sentences of 2.3 and 3.2, Pemantle's "Dirichlet distributions" passage is on p. 30, not p. 29

A reader who opens Probability Surveys 4 at p. 29 finds the start of §4.2 and its two-colour opening sentence. The d-colour passage (Blackwell and MacQueen's Theorem 1, the d-sided coin) is on the next page. The arXiv v2 text carries the journal's pagination ("Vol. 4 (2007) 1–79" on its first page): §4.2 opens at the foot of the page whose running head is 29, and the paragraph headed "Dirichlet distributions" stands on the page whose running head is 30 (Pemantle2007 lines 1260, 1297, 1304, 1312–1331).

Change "p. 29" to "p. 30" in 2.3 (line 324) and in 3.2 (line 452), or drop the page and keep the section and the subsection title, which already identify the place. This is the earlier review's C01, not repaired.

## C02 — The description says 3.2's "§4.2" was read as this roadmap's §4.2; at the merge base only 2.3's was

A reader of the description takes both splits to be needed to break the cycle. Running the repository's reader of needs (`gen_umbrella.py`, which the description names) on the README at the merge base gives 2.3 the needs 1.1 and 4.2, and 3.2 the need 2.3 only; with 4.2 needing 3.2 and 3.3, the one cycle is 2.3 → 4.2 → 3.2 → 2.3, and the split in 2.3 breaks it. At this head the reader gives 2.3 the need 1.1 and 3.2 the need 2.3, and the needs of the other fourteen units are the same as at the merge base.

Text that would be right: "§2.3: the "Sources:" sentence, whose "§4.2" is a locator in the cited survey and was read as this roadmap's §4.2; §3.2's sentence of the same form is split the same way." This is the earlier review's C02, not repaired.

## C03 — Untouched text: README, 2.4 (line 360), 3.5 (lines 561–562) and References (lines 906–910): the other Pemantle pages are low too

Each page below is the printed page of the journal version the References entry cites, read from the running heads (Pemantle2007 lines 182, 274, 1260, 1304):

| place | README gives | correct |
|---|---|---|
| 2.4, "Dirichlet distributions" | p. 29 | p. 30 |
| 3.5, the two-colour posterior `β(R(n), B(n))` (line 1306) | p. 28 | p. 30 |
| 3.5, the Dirichlet posterior | p. 29 | p. 30 |
| References, Theorem 2.1 (line 192) | p. 4 | p. 5 |
| References, Lemma 2.5 and (2.5) (lines 309–320) | p. 6 | p. 7 |
| References, §4.2 "Statistics" | pp. 28–29 | pp. 29–30 |
| References, the posterior | (p. 28) | p. 30 |
| References, "Dirichlet distributions" | (p. 29) | p. 30 |

The section, theorem and equation numbers are right. This is the earlier review's C03, not repaired.

## C04 — Untouched text: `StdSimplex.injective_toFun_comp_weights` exists in neither pinned library

An implementer who looks for it finds nothing. It is cited in 3.5 (lines 533 and 557), in Layer 3's Dependencies (line 587) and under "From Mathlib" (line 827). At the pins `#check @Convexity.StdSimplex.injective_toFun_comp_weights` fails with "Unknown constant". The statement the route uses, that a simplex point is determined by its weights, is Tau Ceti's `Convexity.StdSimplex.toFun_comp_weights_injective` (`TauCeti/Geometry/Convex/ConvexSpace/Defs.lean`), which elaborates. Write that name in the four places and list it under Tau Ceti instead of Mathlib. This is the earlier review's C04, not repaired.

## C05 — Untouched text: the Summary (line 37), 3.5 (line 539) and the Scope (line 694) call ConjugatePriorsAndPosteriorUpdates "the open roadmap"; it is on main

ConjugatePriorsAndPosteriorUpdates is on main, and its §1.2 states what 3.5 uses. "The roadmap ConjugatePriorsAndPosteriorUpdates" in the three places is true and timeless. This is the earlier review's C05, not repaired.

## C06 — Untouched text: targets 1.3, 1.4, 1.5, 2.1, 2.2 and 3.4 give no place in the literature

For 2.1, and for the uniform-variable example of Layer 2, Pemantle's recursive construction in §2.1, just before Theorem 2.1, fits (Pemantle2007 lines 180–187). For the others one clause each would do, such as "derived from 1.1; no separate source" (or from 1.3, or from 3.1). This is the earlier review's C06, not repaired.

## N01 — Untouched text: the Gamma identity (Conventions, line 69) and the cylinder argument of 2.3 (lines 305–311) re-derive pinned Tau Ceti lemmas

Tau Ceti has both steps: `Real.Gamma_add_nat_div_Gamma_eq` (`TauCeti/Analysis/SpecialFunctions/Gamma/Basic.lean`, for `x` not a non-positive integer) and `measure_eq_of_prefixProj_map_eq` (`TauCeti/Probability/Process/PathLaw/FiniteMarginals.lean`). Citing them would shorten the routes.

## N02 — Untouched text: the last sentence of the Layer 2 example (line 380) reports a simulation, not a computed value

The exact Checks of 2.1 already carry its content.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.3 path law is the Dirichlet mixture (cited by the changed sentence) | 4 weight vectors, 2–3 colours (incl. `1/2, 5/3, 1/3`), all words `n ≤ 5`, incl. `n = 0`; `a=(1,2)`, `w=(0,0,1)` | 1155 words: sequential word probability `= D(a,k)`, 0 mismatches; masses of each length sum to `1`; `1/15 = 1/15` | true | none |
| 2.3 sources: Pemantle §2.2 Lemma 2.5 and next paragraph; §4.2 | text at locator | Lemma 2.5, (2.5) on p. 7; next paragraph p. 8: Bernoulli given the limit; Dirichlet passage on p. 30, README says p. 29 | supports the statement; page one low | C01 |
| 3.2 Dirichlet limit (cited by the changed sentence) | bound for the 4 weight vectors, `n ≤ 5`, every word and colour, incl. `n=0`; `a=(1,1)`, `n=4` | 3402 cases, 0 violations of `abs(M_n − S_n/n) ≤ A/(A+n)`, largest ratio `13/15`; count law `1/5` on each of `0..4` | true | none |
| 3.2 sources: Pemantle §2.1 Theorem 2.1; §4.2 | text at locator | Thm 2.1 on p. 5: a.s. limit with law `β(a,b)`; Blackwell–MacQueen Thm 1, Dirichlet `(R₁(0),…,R_d(0))`, p. 30 vs README p. 29 | supports the statement; page one low | C01 |
| needs taken by the repository's reader, merge base against head | README at `eb02585` and `3460ee3` | base: 2.3 → {1.1, 4.2}, 3.2 → {2.3}, 4.2 → {3.2, 3.3}: one cycle; head: 2.3 → {1.1}; other 14 units identical | change removes the cycle | C02 |
| 2.4 categorical draws with a `Dir(a)` parameter (page remark) | `a=(1,1,1)`, `w=(0,1,0)` | word probability `(1/3)(1/4)(2/5) = 1/30`; `D(a,(2,1,0)) = 2·1/(3·4·5) = 1/30` | true; p. 29 should be p. 30 | C03 |
| 3.5 posterior given the draws (page and name remarks) | library names of its route at the pins | cited injectivity name: "Unknown constant"; `toFun_comp_weights_injective` elaborates; posterior passage on p. 30, README says p. 28 and p. 29 | name and pages wrong; statement untouched | C03, C04 |
| ConjugatePriorsAndPosteriorUpdates §1.2, as 3.5 uses it | README §1.2 and `Suggested.lean` on main | `(κ†π) k = dirichletMeasure (a + k)` for `∑ k = n`, `0 < a i`, fallback `single (Classical.arbitrary ι)` | matches 3.5's use | C05 (wording only) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 (untouched; context) | ConjugatePriorsAndPosteriorUpdates §1.2 | on main: README §1.2, `posterior_multinomial_dirichletMeasure` in its `Suggested.lean` | yes: prior `Dir(a)`, multinomial kernel, posterior `Dir(a + k)` | the changed sections 2.3 and 3.2 cite no other roadmap |

- Source locators checked: the 4 locators of the two changed sentences (Pemantle2007 lines 192, 305–328, 1297–1331, running heads at 182, 274, 323, 1260, 1304) and the 8 page locators of C03. The rest of the seeded sample lies in untouched text the change does not affect.
- Library declarations: the 23 names of the *Needs:* paragraphs of 2.3 and 3.2 resolve at the pins (13 Mathlib names and `StdSimplex.extendWeights_weights`, `StdSimplex.measurable_extendWeights` by one `#check` file; the other Tau Ceti names opened in their files). 4 more for the remarks: the cited injectivity name is unknown; `toFun_comp_weights_injective`, `Gamma_add_nat_div_Gamma_eq`, `measure_eq_of_prefixProj_map_eq` found.
- Cross-roadmap citations resolved: 1 (ConjugatePriorsAndPosteriorUpdates §1.2, on main).
- Automatic checks: every check passed. Dependency check: `depcheck: 27 roadmaps, 117 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes no file outside its own nine folders.
- Elaboration of `Suggested.lean`: 16 `sorry` warnings and nothing else. The file is the merge base's (no declaration added, removed or restated), so the one-tactic probe and the `#check` comparison of signatures were not repeated.
- The record: the merge base and the head have the same 4 layers and the same 16 sections under the same headings; the diff splits two paragraphs and changes no id, statement, Check or locator.
- Earlier review: it had no finding. Its C01–C06, N01 and N02 are not repaired or taken up; they stand here under the same numbers. The folder is unchanged since the head it read.

Overlap check: read ConjugatePriorsAndPosteriorUpdates, Exchangeability (completed) and FiniteSamplingDiscrepancy; nothing shared. The Dirichlet–multinomial posterior is owned by ConjugatePriorsAndPosteriorUpdates §1.2 and cited by 3.5, and that roadmap's scope leaves the urn proportion out. A search of the open heads and of main finds a Pólya urn only in this roadmap's own README (on main, at this head, and at the head of the other open pull request that changes it, which merges cleanly with this one).

Source independence: 2 passages compared with 1 source (changed passages only): the Sources sentences of 2.3 and 3.2 against Pemantle2007, nothing shared beyond the subsection title "Dirichlet distributions". Largest share Pemantle2007, named in 8 of the 10 in-layer source sentences. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–3 state, for finitely many colours, Pemantle (2007) Lemma 2.5 and Theorem 2.1 and Blackwell and MacQueen's (1973) Dirichlet limit, the base case of the reinforcement processes Pemantle's survey treats. Rests on the README's References and on Pemantle2007 §§2.1, 2.2 and 4.2 as read.

## Not verifiable

- Durrett, *Probability: Theory and Examples*, 5th ed., §4.3.2 (cited in 3.2's changed Sources sentence): no text in the sources cache, and this review fetches nothing into the manifest.
- Blackwell and MacQueen (1973), Theorem 1: cited through Pemantle's §4.2, which I read; the article itself was not read.

Automatic checks set aside as false positives: none (no check failed).

## Source issues

- **Misprint** in Pemantle2007 at §4.2, "Dirichlet distributions", p. 30: the source spells the second author of the cited 1973 paper as McQueen; it should be MacQueen (J. B. MacQueen); affects nothing.

## For the human reviewers

- none
