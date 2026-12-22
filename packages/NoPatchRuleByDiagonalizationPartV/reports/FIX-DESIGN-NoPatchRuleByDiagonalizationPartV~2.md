# FIX-DESIGN-NoPatchRuleByDiagonalizationPartV~2

This round settles one review, REV-DESIGN-NoPatchRuleByDiagonalizationPartV of dd320a1. It has two findings (F01 and F02) and one small correction (C01). The files changed are `packages/NoPatchRuleByDiagonalizationPartV/design/README.md` and `design/plan.json`. `sources.toml` is unchanged, because no source was added.

## F01 (P2) — applied

§1.1: "A layer (j, a) acts as …" → "A layer (j, a) with a ≠ j, in particular every layer of Λ_b, where j < a, acts as …"; (j, j) is no comparator. "Layers as comparators" is restricted to a ≠ j. New control: (0, 0) sends (0, 1) to (0, 0). Examples and plan.json follow.

## F02 (P2) — applied

5.3 Needs: Tau Ceti Hamming lemmas → NoPatchRuleByDiagonalizationPartII §5.1, whose clause (a) is the filed Part II §6(a). The route cites it and keeps the Tau Ceti lemmas as that section's route. Also changed: the Layer 5 Dependencies, Scope, a new Part II contract, the Summary, and the plan's suppliers and 5.3 prerequisites.

## C01 — applied

The §3.2 "Ascending is needed" Check now uses b = 2 and ((d, 1), (d′, 1), (d, 1), (d′, 0)) with both limits 1. Every position is a cut, the accumulators (1, 1, 1, 0) pass every step, and the totals are 2 at d and 1 at d′, with 2 > ℓ(d). The plan's `unsorted` test changed to match.

## Evidence

**F01.** The claim was checked in scratch with Python, as exact integer enumeration.
- b = 1, x = (0, 1): the layer (0, 0) gives (0, 0), and the layer (0, 1) gives (0, 1). The reviewer's values are right.
- For b ≤ 3, every j < b, every a ≤ b + 1 (26 cases) and every array in {0, 1, 2}^(2^b), the layer equals its directed comparators exactly when a ≠ j. In the same range, the layer keeps the multiset of every array exactly when a ≠ j.
- Every layer of Λ_b has j < a, and Λ_b has b(b + 1)/2 layers (checked for b ≤ 4).

The reviewer proposed the hypothesis j < a. The exact condition is a ≠ j, which includes every layer of Λ_b. It is stated with "in particular every layer of Λ_b, where j < a", so the reviewer's wording is in it. The general layer definition is kept as it was.

The pattern sweep covered every use of "layer (j, a)" and of "comparator" in the README (§§1.1, 2.1, 2.3 and 2.5, Scope, and From Tau Ceti). Each of the others concerns the layers of Λ_b only, so nothing else changed. In plan.json, the `bitonicLayer_eq_comparators` api line was the same unrestricted claim; it now carries a ≠ j.

**F02.** The filed §5 Needs and the filed "Owned elsewhere" both cite "Part II §6(a)". NoPatchRuleByDiagonalizationPartII's design was accepted on the board's main branch (commit 7f70f4db1). It was inserted into the board-main merge order at line 549 (commit b9eb67e25). Its design report maps the filed §6 Data (a)–(c) to its 5.1. The README states the claim at `### 5.1 Cable assemblies over the hypercube`, clause (a): "A function f on P with f(ν(p, i)) = f(p) for all p and i is constant". It holds for all L ∈ ℕ, and its ν is ours. Its Downstream consumers already list "NoPatchRuleByDiagonalizationPartV the constancy on the hypercube (5.1(a))". Its Needs lines do not cite this roadmap, so the new edge closes no cycle.

The design had replaced the citation by the library on the triage's C5, "so that Part II is not a supplier". At that time Part II had no accepted design and was not in the merge order. The filed text is the specification, and Part II is now an ordered supplier. The citation is therefore carried as filed, at the id it has now.

Route check: the function "p is hot" is closed under neighbours, and ν(ν(p, j), j) = p, so the function is unchanged across every coordinate. §5.1(a) then makes it constant. Two instances were computed:
- the reviewer's test: on {0, 1}², closing any one processor under the two coordinate flips reaches all four;
- L = 0: there is one processor, and constancy is trivial.

The pattern sweep found no other filed supplier citation that the design replaced. The design report's Filed text table names only this one (row §5(c)).

**C01.** The values were computed by the same script. All four positions are cuts. The steps hold with (1, 1, 1, 0). Over accumulators in {−3, …, 3}⁴, these are the only ones that pass.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 layer (j, a) as comparators | b = 1, j = a = 0 and j = 0, a = 1, x = (0, 1) | (0, 0) against (0, 1) | the claim is false at a = j and true at a ≠ j | hypothesis a ≠ j added |
| 1.1 the same, exhaustively | b ≤ 3, j < b, a ≤ b + 1 (26 cases), x ∈ {0, 1, 2}^(2^b) | the layer equals its comparators in 20 cases, exactly those with a ≠ j; the multiset is kept in the same 20 | iff a ≠ j | Checks rewritten and added |
| 1.1 degenerate b = 0 | no j < 0 | no layer; Λ_0 is empty | vacuous, consistent with the Check "b = 0 has no layer" | none |
| 1.1 a ≥ b | b = 2, a = 2, 3 | bit a of i is 0 for every i < 4, so every comparator points upward; it matches the comparator form | holds | covered by a ≤ b + 1 |
| 3.2 the control | b = 2, ((d,1),(d′,1),(d,1),(d′,0)), limits 1 | cuts at every position; z = (1,1,1,0) is the only passing z in {−3..3}⁴; totals 2 and 1 | passes the steps without fitting | Check replaced |
| 5.3 all hot or none | L = 2, from each of the 4 processors | closure under flips reaches 4 of 4 | constancy | citation restored |
| 5.3 L = 0 | one processor | constant | trivial | none |
| Part II §5.1(a) contract | L = 0, 1, 2 | the statement is for all L ∈ ℕ, with ν as here | covers L = B(10^6) | contract added |

`Suggested.lean` does not exist at the design stage, so no `#check` or elaboration was run. No Lean name of this roadmap was added or removed.

## Checks

The dependency check is the brief's command on the edited README:

```text
candidate: NoPatchRuleByDiagonalizationPartV is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 249 edges, 0 problem(s)
```

It shows no UPWARD and no CYCLE line. The totals drift between runs because the board state is shared: the same README gave 74/264 an hour earlier.
- Run together, the unedited and the edited README both give 70/249 against the job's `merge-order/ORDER.txt`. That file has 548 lines and does not yet list Part II.
- Against a scratch copy of the board-main ORDER.txt (549 lines), the edited README is placed "after NoPatchRuleByDiagonalizationPartII", with one more edge (70/250) and 0 problems.

The section check is the brief's command. It printed 56 UNRESOLVED lines; before the edits there were 55:

```text
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:518: NoPatchRuleByDiagonalizationPartII §5.1: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 56 finding(s) against f3a0405a4663 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

By supplier, the lines are: 16 for NoPatchRuleByDiagonalization, 39 for NoPatchRuleByDiagonalizationPartIV and 1 for NoPatchRuleByDiagonalizationPartII. The other 55 lines are the review's, shifted by one line number for the added Check. All have the same cause. The check resolves names only on content main and on open roadmap pull requests, and these three suppliers are board designs. Part I and Part II are accepted and in the board-main merge order; Part IV has only a filing on the board. No README edit can clear these lines without dropping the citations. The review set them aside as false positives. The check prints no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

`roadmaps resolve` flags the same three board-only names and no Lean name.

`design.validate_plan` returns `[]`. The design summary is: 9 layers, 35 targets, 41 tests (40 before, plus the F01 control), 0 gaps.

## Maintainer notes

- **New supplier edge.** This roadmap now cites NoPatchRuleByDiagonalizationPartII §5.1. At intake it is placed after Part II (board-main ORDER line 549), not after BooleanCircuitsAndBitArithmetic. No name that other roadmaps cite changed: no section of this roadmap was renumbered, added or removed.
- **The review's question about Part IV.** It is unchanged by this round. Board main has a filing and a target for NoPatchRuleByDiagonalizationPartIV but no design. The ids cited here (§§1.3–8.1) are those the review read at 45e6cc4. Part IV must reach the merge order before this roadmap's intake can place it after Part IV.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §5 (Needs line, "Part II §6(a)") | 5.3 Needs and route; Layer 5 Dependencies; Scope; From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII | moved: the filed citation is carried as NoPatchRuleByDiagonalizationPartII §5.1(a), the id under which Part II's accepted design states the filed §6(a). This restores the design's replacement by Tau Ceti (F02). |
| "Owned elsewhere" (Part II §6(a)) | Scope and ownership, new bullet | moved: same mapping (F02) |

No other filed section was touched. The F01 and C01 changes concern text that the design added (the comparator reading and a Check), not filed statements.

## Beyond the filed text

- The hypothesis a ≠ j in the comparator reading of a layer (§1.1), and its negative-control Check.
- The four-letter scan control (§3.2), which replaces the design's three-letter one.
- A contract bullet for NoPatchRuleByDiagonalizationPartII §5.1(a), stated for every L ∈ ℕ.
