# Review of RankAndOrderOfVanishing (pull request #7620 at 12317da)
**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The 79 lines changed since `8f1df4a` replace the claims that no other proof of the joint statements is known and that no roadmap plans them by plain statements of what this roadmap assumes, add six classical references with locators, and name two consuming roadmaps; the locators of four of the six were read in the sources and hold, and the earlier correction to the description's summary block is repaired. One question for the author, on the page given for Schoenfeld's Theorem 10. The licence question and the note on what 6.3 (b) rests on stay with the human reviewers.

## Questions for the author

- In 4.1 (b) and in the References, Schoenfeld's Theorem 10, (6.3), is placed on p. 337, which is the first page of the article (337–360). Is the theorem stated there, or does the page belong to the abstract and the theorem to the section on the Riemann hypothesis later in the paper? The publisher's copy could not be opened; two later papers that quote the theorem (arXiv:2002.11068, (1.5); arXiv:2203.05917, (2.12)) confirm the inequality and the range, written there as `x ≥ 599`, and give no page.

## Previous findings

- C01 — repaired: the summary block now opens "The roadmap states the rank equality for elliptic curves over ℚ, one of the three results in which the programme of ArithmeticTensorProductFormula ends"; no series or later roadmap is announced, and the README's *Downstream consumers* says the same.

The previous report, of `8f1df4a`, has no finding and no format note.

## Verified sound

| Statement | Instances tried | Values computed (README / mine) | Result | Change |
|---|---|---|---|---|
| 4.1 (b), added sentence: under RH `abs(θ(y) − y) < √y·log² y/(8π)` for `y > 599` | y = 599, 600, 1000, 10⁵; against `P(1/2)` with `(1 + log y)²` | left 36.02, 37.02, 43.75, 314.6; right 39.83, 39.88, 60.04, 1667.8; `√y(1 + log y)²` = 1338.5, 1340.2, 1977.5, 49512.8 | holds; consistent with (b) since `log² ≤ (1 + log)²` | none |
| 2.3, added sentence: `RI` is the rank part of the conjecture of BSD65 (A), with (2.2) | 37a1; 5077a1; the sign of the exponent | (A) p. 79 links `∏ N_p/p` to the behaviour at `s = 1` of the zeta function; (2.2) p. 82 is `ζ(s)ζ(s − 1)/L(s)`; ranks and orders 1, 1 and 3, 3 | holds | none |
| 2.4 and 5.3 Checks: 11a1 `0 ≤ 0`, 37a1 `1 ≤ 1`, by GZ86 (6.3), (7.3) and Zhang14 | (7.3) at `L(E, 1) = 0`, `L′(E, 1) ≠ 0`; rank 0 | GZ86 (7.3) 1) gives a point of infinite order (rank ≥ 1); the bound `rk ≤ r` is Kolyvagin's half, cited through Zhang14 as OAI26BSD p. 2 cites it | holds | none |
| 5.4 Check: 37a1 on `y² = x³ − 16x + 16`, `a = 1` | the point `(0, 4)`; discriminant | `4² = 16 = 0 − 0 + 16`; `4·(−16)³ + 27·16² = −16384 + 6912 = −9472` | holds | none |
| 6.3 Check: 5077a1, rank BGZ85 §2, triple zero BGZ85 p. 479 | model of BGZ85 against `y² + y = x³ − 7x + 6`; `P₀ = (0, 2)`; `L‴(1)/6` | `(2y + 1)² = 4x³ − 28x + 25`; `2² + 2 = 6`; BGZ85 (14): 1.7318499…, the supplier's worked example: 1.7318499 | holds | none |
| *Downstream consumers*, added item | the two roadmaps named, at their open heads | ArithmeticTensorProductFormula (#7719) Summary names this roadmap for the rank equality among three end results; PressureLawsAndTaggedPackets (#7656) cites §4.1 in its 2.11 and 4.1 (b) in its 3.8 | holds | none |

The rows for the untouched statements stand as in the previous review, of `8f1df4a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | EllipticCurvePeriodsAndModularParametrizations, worked example `389.a1` | yes, main | yes: rank 2, `L″(E, 1)/2 = 0.7593165` | Check only |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §§3.3, 3.4, 3.7 | yes, main | yes: continuation hypothesis, analytic rank, weak assertion | |
| 2.4 | EllipticCurves Layer 6 | yes, main | yes: Mordell–Weil over number fields | |
| 2.4 | EllipticCurves §7.3 | yes, main | yes: the statement over `ℚ` | |
| 2.4 | EllipticCurveModularity Layer R29.6 (*Continuation and the functional equation*) | yes, main | yes: entire completed L-function | |
| 2.4 | ArithmeticStatisticsPartVI Layer 4 (*Heegner logarithm and low rank*) | yes, main | yes: analytic rank 0 or 1 gives the same algebraic rank | Check only |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.2 | yes, main | yes: `ZeroFreeRightOf` | |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.9 | yes, main | yes: at `K = ℚ`, `θ(x) − x = O(x^σ log² x)`, and `O(√x log² x)` under `RiemannHypothesis` | |
| 4.1 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes, main | yes: `RiemannHypothesis` as a theorem | see the human reviewers |
| 5.3 | ArithmeticStatisticsPartVI Layer 4 | yes, main | yes | Check only |
| 5.4 | ArithmeticStatisticsPartVI Layer 4 | yes, main | yes | Check only |
| 6.3 | EllipticCurvePeriodsAndModularParametrizations §3.4 and worked examples `389.a1`, `5077.a1` | yes, main | yes: ranks 2 and 3 with the orders at 1 | Check only |

- Source locators read in the text: GZ86 Theorem (6.3) on p. 230 and Theorem (7.3) on p. 231; BGZ85 §2 on pp. 475–476 and the order at least 3 with the nonzero third derivative on p. 479; Tunnell83 Theorem 4 and the two conjectures after it on p. 330; BSD65 conjecture (A) on p. 79 and (2.1), (2.2) on p. 82; OAI26BSD p. 2, which gives Zhang14 pp. 193–195 for the theorem of Gross, Zagier and Kolyvagin. 9 locators, 5 texts.
- Description checked against the head: the three paragraphs of the summary block, the prose, the dependency list (unchanged, and no `*Needs:*` line changed), the title; no sentence the head contradicts. `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Dependency check: `depcheck: 80 roadmaps, 298 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7aa8c96fd2d4`. No file changes outside the folder. Every automatic check passed at this head.
- Elaboration: `lake env lean` on `Suggested.lean`, 7 `sorry` warnings and nothing else; the change to the file is its module docstring only, so no signature changed. No fingerprint of a unit on main changes.
- Merge order: this roadmap stands before PressureLawsAndTaggedPackets, and ArithmeticTensorProductFormula is later still; both are named as consumers only.
- Filed text: none found.

Overlap check: read ZerosOfEllipticLFunctions (#7622), EllipticCurveModularity (main), CMRankZeroConverse (main), RiemannHypothesisStatementsAndConsequences (main, #3027). The L-functions of `E`, the zero-free statement and its equivalence (2.2, 5.1, 5.2): owner here, cited by ZerosOfEllipticLFunctions by section; entire continuation: EllipticCurveModularity Layer R29.6, cited; prime counts for large `y`: RiemannHypothesisStatementsAndConsequences §9.9, cited; CMRankZeroConverse: nothing shared. The change moves no ownership.

Source independence: changed passages only: 6 passages compared with 5 sources (GZ86, BGZ85, Tunnell83, BSD65, OAI26BSD), none shared; largest share OAI26lib, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again. Schoenfeld76 and Zhang14 could not be read.

Research link: Layers 5–6 restate the rank-equality claims of OpenAI's December 2026 manuscripts (OAI26BSD Theorems 1.1–1.3; OAI26RHE Theorem 1.1, Corollary 1.4) and their formal library; Layer 3 is the modularity theorem (Wiles 1995; Breuil–Conrad–Diamond–Taylor 2001, as OAI26BSD p. 1 cites); Layers 1–2 tie them to Tau Ceti's weak Birch–Swinnerton-Dyer predicate. Rests on the README and OAI26BSD §1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published, personal and fit tests: the joint and rank statements come from OAI26BSD, OAI26RHE and the openai/math library at 25d68c0, built on arithmetic tensor geometry (OAI26BSD p. 11). Field: number theory. CBirkbeck matches no author (OpenAI). Modularity: Wiles, Annals 141 (1995); BCDT, JAMS 14 (2001). The change adds no target; its six new sources are journal articles.

## Filed text

Filed text: none found.

## Not verifiable

- Schoenfeld76: the publisher's copy refuses the request; the inequality and its range are confirmed by two later papers that quote Theorem 10, the equation number (6.3) and the page are not (see the question).
- Zhang14: the publisher's copy refuses the request and no author's copy was accepted; pp. 193–195 is the locator OAI26BSD p. 2 gives, as the README says.
- BSD65, conjecture (A): the scan's recognised text drops the exponents, so the powers of `log P` and of `s − 1` were not read; the place and the two linked clauses were.
- The description's sentence on how the text was produced describes work outside the repository.
- Wiles 1995 and Breuil–Conrad–Diamond–Taylor 2001 were not opened: their venues come from OAI26BSD's bibliography and serve only the `Scope:` line.

## Source issues

- none

## For the human reviewers

- Licence: `MeromorphicRankStatement`, `InternalRankStatement`, `RankBound` and `RadialBound` in `Suggested.lean` state what openai/math (25d68c0) states as `WeakBSD` (`ComparatorChallenges/BSD.lean`), `BSD.MainStatement`, `HW.RankBound` and `HW.Radial`, under other names.
- 4.1 (c) and 6.3 (b) hold with no prime-count hypothesis only through `RiemannHypothesis` as a theorem of GeneralizedRiemannHypothesisFromWindowBounds §5.2, whose source is an unrefereed formal proof; the Lean headline 6.3 (c) keeps `P(1/2)` as a hypothesis.
