# Review of PolyaUrnsAndExchangeableSequences (pull request #5442 at ca148cb)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `eb02585`. The change moves the "Sources:" sentences of 2.3 and 3.2 out of their *Needs:* paragraphs. I checked that it changes no statement, hypothesis or locator, and that the repository's reader of needs no longer sees the cycle 2.3 → 4.2 → 3.2 → 2.3. I also checked both sentences' Pemantle locators against the text, every library name in the two *Needs:* paragraphs at the pins, the elaboration and the dependency check. Accepted, with no finding. There are six small corrections and two format notes, none blocking: two corrections concern the change (a page one too low in both sentences, and a sentence of the description about 3.2), and the other four corrections and both notes are on untouched text carried over from the earlier review; one of those is now a name that the pins no longer have. Nothing is left for a human to decide.

## C01 — In the Sources sentences of 2.3 and 3.2, Pemantle's "Dirichlet distributions" passage is on p. 30, not p. 29

A reader who opens Probability Surveys 4 at p. 29 finds the start of §4.2 and the two-colour discussion. The d-colour passage (Blackwell and MacQueen's Theorem 1, the d-sided coin) is on the next page. The arXiv v2 text carries the journal's pagination ("Vol. 4 (2007) 1–79" on its first page). In it, §4.2 opens at the foot of the page headed 29, and the paragraph headed "Dirichlet distributions" is on the page headed 30 (Pemantle2007 lines 1297, 1304, 1312–1331).

To fix it, change "p. 29" to "p. 30" at 2.3, line 324, and at 3.2, line 452. Alternatively, drop the page and keep the section and the subsection title, which already identify the place. This is the earlier review's C01, not repaired; C03 covers the same slip in the untouched text.

## C02 — The description says 3.2's "§4.2" was read as this roadmap's §4.2; at the merge base only 2.3's was

A reader of the description takes both splits to be needed to break the cycle. I ran the repository's reader of needs (`gen_umbrella.py`, which the description names) on this README at the merge base. It reads 2.3 as needing 1.1 and 4.2: the "§4.2" after the semicolon at line 322 of the base text resumes the reading of local ids. It reads 3.2 as needing 2.3 only, because there "§4.2" follows "Pemantle, … and" with no semicolon. Since 4.2 needs 3.2 and 3.3, the one cycle is 2.3 → 4.2 → 3.2 → 2.3, and splitting 2.3 alone breaks it. At this head the reader takes 2.3 → 1.1 and 3.2 → 2.3, and nothing else in the folder changes.

Text that would be right: "§2.3: the "Sources:" sentence, whose "§4.2" is a locator in the cited survey and was read as this roadmap's §4.2; §3.2's sentence of the same form is split the same way."

## C03 — Untouched text: README, 2.4 (line 360), 3.5 (lines 561–562) and References (lines 906–910): the other Pemantle pages are low too

This is the earlier review's C01, not repaired. Every page below is the printed page of the journal version that the References entry cites (Pemantle2007, running heads at lines 182, 274, 1260, 1304):

| place | README gives | correct |
|---|---|---|
| 2.4, "Dirichlet distributions" | p. 29 | p. 30 |
| 3.5, the two-colour posterior `β(R(n), B(n))` (line 1306) | p. 28 | p. 30 |
| 3.5, the Dirichlet posterior | p. 29 | p. 30 |
| References, Theorem 2.1 | p. 4 | p. 5 |
| References, Lemma 2.5 and (2.5) | p. 6 | p. 7 |
| References, §4.2 "Statistics" | pp. 28–29 | pp. 29–30 |
| References, the posterior | (p. 28) | p. 30 |
| References, "Dirichlet distributions" | (p. 29) | p. 30 |

The section, theorem and equation numbers are right.

## C04 — Untouched text: `StdSimplex.injective_toFun_comp_weights` exists in neither pinned library

An implementer who looks for it finds nothing. It is cited in 3.5 (lines 533 and 557), in Layer 3's Dependencies (line 587) and under "From Mathlib" (line 827). At the pins, `#check @Convexity.StdSimplex.injective_toFun_comp_weights` fails with "Unknown constant". The statement the route uses, that a simplex point is determined by its weights, is Tau Ceti's `Convexity.StdSimplex.toFun_comp_weights_injective` (`TauCeti/Geometry/Convex/ConvexSpace/Defs.lean`). Write that name in the four places, and move it from the Mathlib lists to the Tau Ceti ones. This is the earlier review's C02 (the name listed under the wrong library), not repaired; at the present pins the name itself is gone.

## C05 — Untouched text: the Summary (line 37), 3.5 (line 539) and the Scope (line 694) call ConjugatePriorsAndPosteriorUpdates "the open roadmap"; it is on main

ConjugatePriorsAndPosteriorUpdates is on main at the merge base, and its §1.2 states what 3.5 uses. Writing "the roadmap ConjugatePriorsAndPosteriorUpdates" in the three places makes the sentences true and timeless. This is the first half of the earlier review's N02, not taken up; the sentence is now out of date.

## C06 — Untouched text: targets 1.3, 1.4, 1.5, 2.1, 2.2 and 3.4 still give no place in the literature

This is the earlier review's C03, not repaired. For 2.1, and for the uniform-variable example of Layer 2, Pemantle's recursive construction in §2.1, just before Theorem 2.1, fits (Pemantle2007 lines 179–187). For the others, one clause each would do, such as "derived from 1.1; no separate source" (or from 1.3, or from 3.1).

## N01 — Untouched text: the Gamma identity (Conventions, line 69) and the cylinder argument of 2.3 (lines 305–311) re-derive pinned Tau Ceti lemmas

Tau Ceti already has these steps: `Real.Gamma_add_nat_div_Gamma_eq` (`TauCeti/Analysis/SpecialFunctions/Gamma/Basic.lean`, for `x` not a non-positive integer) and `measure_eq_of_prefixProj_map_eq` (`TauCeti/Probability/Process/PathLaw/FiniteMarginals.lean`). Citing them would shorten the routes. This is the earlier review's N01, not taken up.

## N02 — Untouched text: the last sentence of the Layer 2 example (line 380) reports a simulation, not a computed value

It is the second half of the earlier review's N02, not taken up. The exact Checks of 2.1 already carry its content.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.3 path law is the Dirichlet mixture (cited by the changed sentence) | 4 weight vectors, 2–3 colours (incl. `1/2, 5/3, 1/3`), all words `n ≤ 5`; `a=(1,2)`, `w=(0,0,1)` | 1155 words: cylinder mass `= D(a,k)`, 0 mismatches; `1/15 = 1/15`; Beta form `B(3,3)/B(1,2) = 1/15`; word masses sum to `1` | true; Lean has `ha`, `hX`, any `p₀`, as README | none |
| 2.3 sources: Pemantle §2.2 Lemma 2.5 and next paragraph; §4.2 | text at locator | (2.5) on p. 7; next paragraph p. 8: Bernoulli given `X`, `β` limit; Dirichlet passage p. 30, README says p. 29 | supports the statement; page one low | C01 |
| 3.2 Dirichlet limit (cited by the changed sentence) | bound for 4 weight vectors, `n ≤ 6`, every `S`, each colour, incl. `n=0`; `a=(1,1)`, `n=4` | 280 cases, 0 violations of `abs(M_n − S_n/n) ≤ A/(A+n)`, max ratio `50/51`; count law `1/5` each, uniform limit | true | none |
| 3.2 sources: Pemantle §2.1 Theorem 2.1; §4.2 | text at locator | Thm 2.1 (p. 5): a.s. limit, law `β(a,b)`, real `a,b>0`; Blackwell–MacQueen Thm 1, Dirichlet `(R₁(0),…,R_d(0))` limit, p. 30 vs README p. 29 | supports the statement; page one low | C01 |
| needs read by the repository's reader, base against head | README at `eb02585` and `ca148cb` | base: 2.3 → {1.1, 4.2}, 3.2 → {2.3}, 4.2 → {3.2, 3.3}: one cycle; head: 2.3 → {1.1}; other units identical | change removes the cycle | C02 |
| 2.4 categorical draws with a `Dir(a)` parameter (page remark) | `a=(1,1,1)`, `w=(0,1,0)` | `E[x₀²x₁]` under `Dir(1,1,1)` `= (2/120)·2 = 1/30`; word probability `(1/3)(1/4)(2/5) = 1/30` | true; page p. 29 should be p. 30 | C03 |
| 3.5 posterior given the draws (page and name remarks) | 2 weight vectors, 3 colours; words `w` of length `≤ 3`, `v` of length `≤ 2` | 1040 cases `P(E_wv) = P(E_w)·polyaWordProb(a+k(w), v)`, 0 mismatches; cited injectivity name unknown, Tau Ceti `toFun_comp_weights_injective` elaborates | true; name and pages wrong | C03, C04 |
| ConjugatePriorsAndPosteriorUpdates §1.2, as 3.5 uses it | README §1.2 and `Suggested.lean` on main | `(κ†π) k = dirichletMeasure (a + k)` for `∑ k = n`; Markov `κ` with fallback `single (Classical.arbitrary ι)`; `0 < a i` | matches 3.5's use | C05 (wording only) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 (untouched; context) | ConjugatePriorsAndPosteriorUpdates §1.2 | on main: README §1.2, `posterior_multinomial_dirichletMeasure` in its `Suggested.lean` | yes: prior `Dir(a)`, the same kernel and fallback point, posterior `Dir(a + k)` | the changed sections 2.3 and 3.2 cite no other roadmap |

- Source locators checked: the 4 locators of the changed sentences (Pemantle2007 lines 305–328, 192, 1297–1331, with running heads at 182, 274, 1260 and 1304), and 5 more as context (Pemantle §2.2 for 1.1, 1.2 and 3.3; §2.1 for 4.2; WagenmakersZabellGronau2024 eq. (1), lines 55–61, for 4.1). The rest of the seeded sample lies in untouched text.
- Library declarations: all 23 names of the *Needs:* paragraphs of 2.3 and 3.2 elaborate at the pins (one `#check` file). There are 4 more for the remarks: the cited injectivity name is unknown, and `toFun_comp_weights_injective`, `Gamma_add_nat_div_Gamma_eq` and `measure_eq_of_prefixProj_map_eq` were found.
- Cross-roadmap citations resolved: 1 (ConjugatePriorsAndPosteriorUpdates §1.2, on main).
- Automatic checks: every check passed. Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`. The pull request changes no file outside its own nine folders.
- Elaboration of `Suggested.lean`: 16 `sorry` warnings and nothing else. The file is unchanged since the merge base (no declaration added, removed or restated), so the one-tactic probe was not repeated.
- The record: the merge base and the head have the same 4 layers and the same 16 sections under the same headings. The diff only splits two paragraphs; no id, statement, Check or locator changes.
- Earlier review: C01 not repaired (C01, C03); C02 not repaired (C04); C03 not repaired (C06); N01 not taken up (N01); N02 not taken up (C05, N02).

Overlap check: read ConjugatePriorsAndPosteriorUpdates, Exchangeability (completed), FiniteSamplingDiscrepancy, KestenStigumAndCriticalBranching, SeriesOfIndependentRandomVariables, PPSSamplingHansenHurwitzMidzuno and LindleyRecursionAndQueueRuinDuality. Nothing is shared: no other roadmap on main or at an open head, and no pinned file, states a Pólya urn. The Dirichlet–multinomial posterior is owned by ConjugatePriorsAndPosteriorUpdates and cited by 3.5. Tau Ceti's `Polya.lean` is the unrelated Pólya characteristic-function law. Ownership against open pull requests was checked through the index of 351 heads.

Source independence: 2 changed passages compared (the Sources sentences of 2.3 and 3.2) with 1 source, Pemantle2007, changed passages only. They share no wording beyond the subsection title "Dirichlet distributions". The largest share of locators is Pemantle2007's, 12 of 18 in-layer locators. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–3 state, for finitely many colours, Pemantle (2007) Lemma 2.5 and Theorem 2.1 and Blackwell and MacQueen's (1973) Dirichlet limit, the base case of the reinforcement processes Pemantle's survey treats. This rests on the README's References and on Pemantle2007 §2.1, §2.2 and §4.2 as read.

## Not verifiable

- Durrett, *Probability: Theory and Examples*, 5th ed., §4.3.2 (cited in 3.2's changed Sources sentence): no legal copy is in the sources cache, and this review fetched nothing (it edits no manifest).
- Blackwell and MacQueen (1973), Theorem 1: cited through Pemantle's §4.2, which I read; the article itself was not read.

Automatic checks set aside as false positives: none (no check failed).

## Source issues

- **Misprint** in Pemantle2007 at §4.2, "Dirichlet distributions", p. 30, and bibliography entry [BM73]: the source spells the second author of the 1973 Ferguson-distributions paper as McQueen; it should be MacQueen (J. B. MacQueen); affects nothing.

## For the human reviewers

- none
