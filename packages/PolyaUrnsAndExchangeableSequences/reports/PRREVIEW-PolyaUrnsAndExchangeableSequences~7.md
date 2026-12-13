# Review of PolyaUrnsAndExchangeableSequences (pull request #5442 at ba0a248)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `7f3a1a6` (0 lines), so this round read the pull request's title and description against the folder's change from `main` and against this head. The description now states the three exactness changes the previous review asked for (the one-colour Check of 1.1, the weight-zero remark of 2.3, the fallback of `polyaUrnLaw`), and every sentence it writes about this roadmap agrees with the head. Accepted, with no finding and no small correction; two format notes carried from before, neither blocking. Nothing is left for a human to decide.

## N01 — The Gamma identity (Conventions, line 69) and the cylinder argument of 2.3 re-derive pinned Tau Ceti lemmas

`Real.Gamma_add_nat_div_Gamma_eq` (`TauCeti/Analysis/SpecialFunctions/Gamma/Basic.lean`) and `measure_eq_of_prefixProj_map_eq` (`TauCeti/Probability/Process/PathLaw/FiniteMarginals.lean`) give both steps; citing them would shorten the routes.

## N02 — The last sentence of the Layer 2 example (line 389) reports a simulation, not a computed value

The exact Checks of 2.1 already carry its content.

## Previous findings

The previous report had no finding (no R-numbered point); its small correction and format notes are accounted for here.

- C01 — repaired: the description's paragraph on this roadmap now reads "Two Checks and the description of one fallback are made exact, with no target's statement changed", and its opening paragraph names "two Checks" among the exceptions.
- N01 — not repaired: N01 above.
- N02 — not repaired: N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Description: 1.1 one-colour Check, "for `a = 0` the first factor is `0/0` and both sides are `0` once `n ≥ 1`" | `a = 0, n = 1`; `a = 2, n = 2` | factor `i = 0` is `0/0 = 0`, product `0`; closed form `0⁽¹⁾/0⁽¹⁾ = 0/0 = 0`. `a = 2`: `(2/2)(3/3) = 1 = 2⁽²⁾/2⁽²⁾` | description and Check true | none |
| Description: fallback `p₀` where `(x c).toNNReal` do not sum to `1`; "a point off the simplex whose positive coordinates sum to `1` is read as a simplex point" | two colours, `x = (−1,1)`, `(−1,2)`, `(1/2,1/2)` | weights `(0,1)`, sum `1`: `p x = (0,1) ≠ p₀`; `(0,2)`, sum `2`: `p₀`; `(1/2,1/2)`: itself. `extendWeights` is `Function.extend` along the weights map | true | none |
| Description: 2.3 remark assumes nonnegative weights with positive total | `a = (0,1), n = 2`; `a = (−1/2,1), n = 1` | words: `(1,1) ↦ (1/1)(2/2) = 1`, the others `0`, sum `1`; second: word `(0) ↦ (−1/2)/(1/2) = −1`, no law | true; hypothesis needed | none |
| Description: page locators (2.3, 2.4, 3.2, 3.5 p. 30; Theorem 2.1 p. 5; Lemma 2.5, (2.5) p. 7; §4.2 pp. 29–30; construction pp. 4–5) | running heads of Pemantle2007 | Theorem 2.1 under head 5 (line 192); Lemma 2.5, (2.5) under 7 (lines 309, 320); §4.2 heading under 29 (line 1297); posterior and "Dirichlet distributions" under 30 (lines 1306, 1312); construction lines 178–187 across heads 4–5 | agree with the README at this head | none |
| Description: 3.5 names `StdSimplex.toFun_comp_weights_injective`; `main` names a declaration neither pinned library has | grep of both pins | `toFun_comp_weights_injective` in `TauCeti/Geometry/Convex/ConvexSpace/Defs.lean`; `injective_toFun_comp_weights` in neither pinned Mathlib nor Tau Ceti | true | none |
| 1.1 word probability (cited by the Check above) | `a = (1,1,1)`, `w = (0,1,0)` | product `(1/3)(1/4)(2/5) = 1/30`; closed form `1⁽²⁾·1⁽¹⁾·1⁽⁰⁾/3⁽³⁾ = 2/60 = 1/30` | true | none |

The rows for the untouched statements stand as in the previous review, of `7f3a1a6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 (no change since `7f3a1a6`; named by the description) | ConjugatePriorsAndPosteriorUpdates §1.2 | yes, on main | yes: `(κ†π) k = dirichletMeasure (a + k)` (`posterior_multinomial_dirichletMeasure`) | on main, as the description says |

- The pull request's text: every sentence of the description about this roadmap (the §2.3 and §3.2 "Sources:" paragraphs; the paragraph "The fourth is in `PolyaUrnsAndExchangeableSequences`"; the exceptions of the opening paragraph) compared with the 85-line diff against the merge base, hunk by hunk: each hunk is described, and no sentence is contradicted. No heading, layer or Lean declaration is added or removed, and the description claims none. The title describes the pull request as a whole.
- Source locators checked: 8 page locators of Pemantle2007 against the running heads (Pemantle2007 lines 182, 192, 309, 320, 1297, 1306, 1312, and 178–187).
- Library declarations opened: `StdSimplex.toFun_comp_weights_injective`, `StdSimplex.extendWeights`, `extendWeights_weights` (`TauCeti/Geometry/Convex/ConvexSpace/Defs.lean`); `Real.Gamma_add_nat_div_Gamma_eq`, `measure_eq_of_prefixProj_map_eq` (files in N01).
- Cross-roadmap citations resolved: 1 (ConjugatePriorsAndPosteriorUpdates §1.2, on main).
- Automatic checks: every check on this head passed. Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 16 `sorry` warnings and nothing else; the file is unchanged since `7f3a1a6`, so no signature changed.
- Outside the folder: no file changes outside the pull request's nine roadmap folders; since `7f3a1a6` the two files changed elsewhere are in `AdditivePolynomialsAndWoundUnipotentGroups` and `LogCalabiYauPairs`, the pull request's own. The other open pull request that changes this folder merges cleanly with this one.

Overlap check: read ConjugatePriorsAndPosteriorUpdates, Exchangeability and FiniteSamplingDiscrepancy; nothing shared. The Dirichlet–multinomial posterior is owned by ConjugatePriorsAndPosteriorUpdates §1.2 and cited by 3.5.

Source independence: changed passages only: the folder has no changed passage since `7f3a1a6`, so 0 passages were compared in this round; largest share Pemantle2007, named in 9 of the 11 in-layer source sentences. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–3 state, for finitely many colours, Pemantle (2007) Lemma 2.5 and Theorem 2.1 and Blackwell and MacQueen's (1973) Dirichlet limit, the base case of the reinforcement processes Pemantle's survey treats. Rests on the README's References and on Pemantle2007 §§2.1, 2.2 and 4.2 as read.

## Not verifiable

- Durrett, *Probability: Theory and Examples*, 5th ed., §4.3.2 (cited in untouched source sentences): no text in the sources cache.
- Blackwell and MacQueen (1973), Theorem 1: cited through Pemantle's §4.2, which I read; the article itself was not read.

## Source issues

- **Misprint** in Pemantle2007 at §4.2, "Dirichlet distributions", p. 30: the source spells the second author of the cited 1973 paper as McQueen; it should be MacQueen (J. B. MacQueen); affects nothing.
- **Misprint** in Pemantle2007 at §2.1, "Pólya's urn", p. 4: the source starts the recursion for the contents at step n+1 from n ≥ 1, which leaves step 1 undefined; it should be n ≥ 0; affects nothing.

## For the human reviewers

- none
