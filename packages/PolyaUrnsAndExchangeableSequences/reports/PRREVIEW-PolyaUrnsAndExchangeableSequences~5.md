# Review of PolyaUrnsAndExchangeableSequences (pull request #5442 at cccde23)

**Verdict:** accepted

**Summary.** An incremental re-review of the four lines changed since `3460ee3`: the Sources sentences of 2.3 and 3.2 now give Pemantle's "Dirichlet distributions" passage its printed page, p. 30, which I confirmed against the text, and the description's sentence on 3.2 now says what the change does. Accepted, with no finding. Four small corrections and two format notes remain, none blocking, all on text this pull request does not otherwise touch; the first matters a little more now, because 2.4 and the References still give p. 29 for the passage that 2.3 and 3.2 give as p. 30. The title and description agree with this head. Nothing is left for a human to decide.

## C01 — The remaining Pemantle pages are one or two low, and 2.4 and the References now disagree with 2.3 and 3.2 about the same passage

A reader sees "Dirichlet distributions" on p. 30 in 2.3 (line 324) and 3.2 (line 452), and on p. 29 in 2.4 (line 360), 3.5 (line 562) and the References (line 910). The printed pages of the journal version the References cite, read from the running heads (Pemantle2007 lines 182, 274, 1260, 1304):

| place | README gives | printed page |
|---|---|---|
| 2.4, "Dirichlet distributions" (line 360) | p. 29 | p. 30 |
| 3.5, the two-colour posterior `β(R(n), B(n))` (line 561) | p. 28 | p. 30 |
| 3.5, the Dirichlet posterior (line 562) | p. 29 | p. 30 |
| References, Theorem 2.1 (line 906) | p. 4 | p. 5 |
| References, Lemma 2.5 and (2.5) (line 907) | p. 6 | p. 7 |
| References, §4.2 "Statistics" (line 909) | pp. 28–29 | pp. 29–30 |
| References, the posterior (line 909) | (p. 28) | p. 30 |
| References, "Dirichlet distributions" (line 910) | (p. 29) | p. 30 |

The section, theorem and equation numbers are right; changing the eight pages, or dropping them and keeping those numbers, makes the README agree with itself.

## C02 — `StdSimplex.injective_toFun_comp_weights` exists in neither pinned library

An implementer who searches for it finds nothing. It is cited in 3.5 (lines 533 and 557), in Layer 3's Dependencies (line 587) and under "From Mathlib" (line 827). The statement the route uses, that a simplex point is determined by its weights, is Tau Ceti's `Convexity.StdSimplex.toFun_comp_weights_injective` (`TauCeti/Geometry/Convex/ConvexSpace/Defs.lean`). Write that name in the four places and list it under Tau Ceti instead of Mathlib.

## C03 — The Summary (line 37), 3.5 (line 539) and the Scope (line 694) call ConjugatePriorsAndPosteriorUpdates "the open roadmap"; it is on main

Its §1.2 on main states what 3.5 uses. "The roadmap ConjugatePriorsAndPosteriorUpdates" in the three places is true and timeless.

## C04 — Targets 1.3, 1.4, 1.5, 2.1, 2.2 and 3.4 give no place in the literature

For 2.1, and for the uniform-variable example of Layer 2, Pemantle's recursive construction in §2.1, just before Theorem 2.1, fits (Pemantle2007 lines 180–187). For the others one clause each would do, such as "derived from 1.1; no separate source" (or from 1.3, or from 3.1).

## N01 — The Gamma identity (Conventions, line 69) and the cylinder argument of 2.3 (lines 305–311) re-derive pinned Tau Ceti lemmas

`Real.Gamma_add_nat_div_Gamma_eq` (`TauCeti/Analysis/SpecialFunctions/Gamma/Basic.lean`) and `measure_eq_of_prefixProj_map_eq` (`TauCeti/Probability/Process/PathLaw/FiniteMarginals.lean`) give both steps; citing them would shorten the routes.

## N02 — The last sentence of the Layer 2 example (line 380) reports a simulation, not a computed value

The exact Checks of 2.1 already carry its content.

## Previous findings

The previous report had no finding (no R-numbered point); its small corrections and format notes are accounted for here.

- C01 — repaired: 2.3 and 3.2 read `§4.2, "Dirichlet distributions", p. 30`; the passage stands under the running head 30.
- C02 — repaired: the description reads "§3.2's sentence of the same form is split the same way", and says both sentences now give p. 30 instead of p. 29.
- C03 — not repaired: 2.4, 3.5 and the References keep the low pages; C01 above.
- C04 — not repaired: the injectivity name is unchanged in four places; C02 above.
- C05 — not repaired: "the open roadmap" stands in three places; C03 above.
- C06 — not repaired: the six targets carry no locator or derivation clause; C04 above.
- N01 — not repaired: N01 above.
- N02 — not repaired: N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.3 path law is the Dirichlet mixture (cited by the changed sentence) | `a=(1,2)`, word `(0,0,1)` | sequential `(1/3)(2/4)(2/5) = 1/15`; closed form `(1·2)·2/(3·4·5) = 1/15` | true | none |
| 2.3 Sources: Pemantle §4.2, "Dirichlet distributions", p. 30 | text at locator | running head "30" at line 1304; heading at 1312; `d`-colour limit and `d`-sided coin at 1313–1331 | page right | repaired |
| 3.2 Dirichlet limit (cited by the changed sentence) | `a=(1,1)`, `n=4`, counts `k=0..4` | `C(4,k)·k!·(4−k)!/(2·3·4·5) = 24/120 = 1/5` for each `k`; uniform, as `Beta(1,1)` limit predicts | true | none |
| 3.2 Sources: Pemantle §4.2, p. 30 (Blackwell–MacQueen Theorem 1 for `d` colours) | text at locator | line 1315–1316: Dirichlet limit with parameters `(R₁(0),…,R_d(0))`, on the page headed 30 | page right | repaired |
| 2.4 and References, same passage | README lines 360, 910 against 324, 452 | p. 29 against p. 30 for one passage; printed page 30 | README inconsistent with itself | C01 |

The rows for the untouched statements stand as in the previous review, of `3460ee3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3, 3.2 (changed sentences) | no other roadmap | n/a | n/a | the changed sentences cite Pemantle and Durrett only; the one cross-roadmap citation of the README (3.5, ConjugatePriorsAndPosteriorUpdates §1.2, on main) is untouched |

- Source locators checked: the 2 changed page locators (Pemantle2007 lines 1260, 1297, 1304, 1312–1331) and again the 8 pages of C01 (running heads at lines 182, 274, 1260, 1304). The rest of the seeded sample lies in untouched text.
- Library declarations opened: `toFun_comp_weights_injective` at `TauCeti/Geometry/Convex/ConvexSpace/Defs.lean` (present); `injective_toFun_comp_weights` found in neither pinned library.
- Cross-roadmap citations resolved: 1 (ConjugatePriorsAndPosteriorUpdates, on main).
- Automatic checks: every check passed. Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 16 `sorry` warnings and nothing else; the file is unchanged since the merge base.
- The record: against the merge base the folder changes by 12 lines of the README, no heading, layer, statement or Lean declaration added or removed.
- The pull request's text: title and description read against this head; the sentences about this roadmap (the split of the two Sources sentences, the page p. 30 instead of p. 29, "one page number" among the exceptions) agree with the diff. No file changes outside the pull request's nine folders. The other open pull request that changes this folder merges cleanly with this one.

Overlap check: read ConjugatePriorsAndPosteriorUpdates, Exchangeability and FiniteSamplingDiscrepancy; nothing shared. The Dirichlet–multinomial posterior is owned by ConjugatePriorsAndPosteriorUpdates §1.2 and cited by 3.5.

Source independence: 2 passages compared with 1 source (changed passages only): the Sources sentences of 2.3 and 3.2 against Pemantle2007, nothing shared beyond the subsection title "Dirichlet distributions". Largest share Pemantle2007, named in 8 of the 10 in-layer source sentences. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–3 state, for finitely many colours, Pemantle (2007) Lemma 2.5 and Theorem 2.1 and Blackwell and MacQueen's (1973) Dirichlet limit, the base case of the reinforcement processes Pemantle's survey treats. Rests on the README's References and on Pemantle2007 §§2.1, 2.2 and 4.2 as read.

## Not verifiable

- Durrett, *Probability: Theory and Examples*, 5th ed., §4.3.2 (cited in 3.2's Sources sentence): no text in the sources cache.
- Blackwell and MacQueen (1973), Theorem 1: cited through Pemantle's §4.2, which I read; the article itself was not read.

Automatic checks set aside as false positives: none (no check failed).

## Source issues

- **Misprint** in Pemantle2007 at §4.2, "Dirichlet distributions", p. 30: the source spells the second author of the cited 1973 paper as McQueen; it should be MacQueen (J. B. MacQueen); affects nothing.

## For the human reviewers

- none
