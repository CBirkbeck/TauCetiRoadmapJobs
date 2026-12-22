# Review of BooleanCircuitsAndBitArithmetic (pull request #7729 at 9cb6560)
**Verdict:** accepted

**Summary.** Accepted: the zero-width repair covers the cases omitted from the memory-trace gate-count argument, without changing its theorem. Both previous description corrections are applied. There are no remaining findings, small corrections or format notes; the earlier ownership questions and source-verification limitation remain for human reviewers.

## Previous findings

- R01 — repaired: §10.3, lines 1347–1353, treats empty value words by a constant-true circuit and empty address words by adjacent value equality; the positive-width route now explicitly assumes both widths positive.

Previous small corrections C01 and C02 are repaired: the description distinguishes consumers from comparisons and restricts the smaller division bound to nonzero divisors.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §10.3 empty value words | w=0; w_a=0,1; T=0,…,3 | Consistent/adjacent acceptance: 15/15 and 85/85; constant-true circuit costs 0 | agrees | zero-width branch added |
| §10.3 empty address words | w_a=0; (w,T)=(1,1),(1,2),(2,3) | Route/bound: 1/1, 4/4, 12/14 gates; 2w+1≤3w becomes 3≤3, 5≤6 | agrees | equality used only at positive width |
| §10.3 new Check | w_a=0,w=1,T=2; write 1, then read 1 or 0 | Consistency and adjacent test: true/true, false/false; gate count 1+2+1=4=bound | agrees | negative control added |
| §10.3 semantics supporting repair | T=0,…,3; (w_a,w)=(0,1),(0,2),(1,1) | Consistent/adjacent accepted traces: 40/40 of 85; 156/156 of 585; 259/259 of 585 | agrees | none |

Rows for untouched statements stand as in the previous review of `65baa15`.

- Changed passages: the two additions in §10.3 checked against §5.4, §1.4, the memory definitions and dependent §10.4; no new section, target, source or supplier.
- Source locators newly checked: 0; the repair is an internal derivation, using §5.4 only when w≥1. The seeded source sample is untouched.
- Pinned declarations reopened: `Mathlib/Data/Fin/Tuple/Sort.lean:180` (`Tuple.eq_sort_iff`) and line 257 (`Tuple.isStable_sort`); the unchanged memory signatures retain their linear-order and initial-memory arguments.
- Automatic checks: every worker check at this head passed, including the targeted build and supplier-gap check; independent dependency and section checks also pass, as recorded below.
- Lean: `Suggested.lean` independently elaborated with 17 `sorry` warnings and no errors; no Lean declaration changed, so the earlier signature and one-tactic probes stand.
- Scope of diff: only ten README lines changed since `65baa15`; no outside-folder changes against either the previous head or the pull-request base; no fingerprint classification required for this new roadmap.
- Filed text: one paragraph compared, §10(c) of board issue 40689 and its count route; departures: none. The filed positive-width statement and weaker bound remain.

```text
depcheck: 73 roadmaps, 261 edges, 0 problem(s)
sections: 0 finding(s) against 7a5fe9e67317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: the earlier scope readings of NEXPNotSubsetPPoly, RankTestsAndBlockApproximation, ArithmeticTensorProductFormula, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, ComparisonSortingAndSelection, SatisfiabilityComplexity and AlgebraicCircuitsAndValiantsClasses stand. No ownership or citation changes occur in this repair; no new overlap is reported. The changed section cites internal sections and Mathlib only.

Beyond the filed text: this repair supplies the zero-width branches and their Check for the already stated general bound; it adds no target.

Source independence: changed passages only — two additions checked against the filed §10(c) route and their internal mathematical inputs; neither adds an external citation or reproduces a source passage. The previous source comparison stands: OAI26lib, 25 of 39 literal layer source mentions, was the largest share. No layer was added, removed or reordered, so arrangement was not rechecked.

Research link: circuit complexity and finite arithmetic circuits are treated by Savage (1998, Chapters 2–3); Batcher (1968, pp. 309–310) supplies bitonic networks. The opening names conditional arithmetic-geometric downstream goals. These are distinct from a claim that this roadmap proves those goals.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by…”) covers the unrefereed openai/math forms. The same-head scope assessment is carried forward: theoretical computer science; Savage, Addison-Wesley 1998; Batcher, AFIPS volume 32, 1968; memory consistency in Ben-Sasson et al., ACM ITCS 2013. No cited author matches CBirkbeck. Native words, clauses and comparator networks supply the lowest rung.

## Not verifiable

- Earlier source limitations remain outside this ten-line repair: OAI26lib DSLRealize, Savage's damaged page/sign extraction, the Ben-Sasson locator and reported misprint, and the Coeff/Savage §6.8 comparisons were not newly certified. None is used by the added derivation.

## Source issues

- none

## For the human reviewers

- NEXPNotSubsetPPoly #5466 still defines circuits in its README Layer 1 and `Suggested.lean:53`. The earlier repair assigns ownership here and leaves that pull request's adoption and merge order to maintainers.
- The filed §8 addition (board issue 40689) is carried locally in §§8.3–8.4. ComparisonSortingAndSelection still excludes bitonic sorters in its Scope and ownership paragraph. The earlier repair referred changes to that existing scope to maintainers.

- OAI26lib supplies the largest share of locators. Its cited DSLRealize file was unreadable through the sources service, so the wording comparison for that portion is incomplete.
