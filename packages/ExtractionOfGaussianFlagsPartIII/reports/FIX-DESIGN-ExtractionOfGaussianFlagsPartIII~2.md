# FIX-DESIGN-ExtractionOfGaussianFlagsPartIII~2: repair of the design, round 2

One review: REV-DESIGN-ExtractionOfGaussianFlagsPartIII (three findings F01–F03, one small correction C01, no format notes). All four are applied. The edited files are `packages/ExtractionOfGaussianFlagsPartIII/design/README.md` and `packages/ExtractionOfGaussianFlagsPartIII/design/plan.json`. `sources.toml` is unchanged.

## F01 (P1) — applied

Old: 1.3(f) said "the claims of (a)" hold without dim V = 1, with (1 + dim V)·ε in place of 2ε. New: "the third and fourth claims of (a) and the second claim of (b)" hold with those coefficients. The unit bound (second claim of (a)) keeps dim V = 1, and in general reads e(x, y) ≤ dim V (SamplingFromExpandingNets §2.8(d)).

Evidence. The finding is right. OAI26lib Current/Energy.lean states e_unit inside `variable (dim : V.dim = 1) … include dim` (OAI26lib, Current/Energy.lean, extraction lines 33–41). At dim V = 4, e(const_0, const_1) = 4 > 1. SamplingFromExpandingNets §2.8(d) (head 095dbb5) gives d(X, Y)² ≤ dim V for flags within [0, 1]. Plan target 1.3.f already named only the estimates, so its statement is unchanged.

Pattern, repaired at the same time:
- the Conventions numbering line now says the four added clauses state the *estimates* of the clauses beside them, with constants that grow with dim V;
- the route of 1.6(e) now uses 1.3(f) "in place of the fourth claim of 1.3(a) and the second claim of 1.3(b)", not "in place of 1.3(a)–(b)";
- the Check *The constant grows with dim V* of 1.3 adds the negative control: e(x, y) = 4 > 1 at dim V = 4, while e(x, y) ≤ dim V holds with equality. Plan test `constant_grows_with_dim` was extended to match.

1.7(a) and 2.10(c) only use the estimates and needed no change.

## F02 (P2) — applied

Old: 2.15(b)–(c) stated the bounds with no run, time or stream in scope. New: a sentence before (b): "For (b) and (c), let Y be good for (f, X, r); in (b), let j ∈ Time and w be a stream, and Y_j(S) the family z ↦ Y_j(w, S, z) over World, as in 2.12." New Check *The run hypothesis is needed in (b)*. The plan's hypotheses, statement and tests now include the same.

Evidence. The finding is right. OAI26lib Kayak/Spread.lean opens `namespace Good` with `variable (h : Good f X r Y)` and `include h`. cost_move takes `(i : Time) (w)`, and collect_avg sits in the same section (OAI26lib, Kayak/Spread.lean, extraction lines 23–32 and 82–84). The reviewer's family gives a counterexample to the unqualified (b). Take dim V = 1, deck columns u ≠ v, j = 0, p = (u v), and Y_t(w, U, z) = const_1 for U = {u}, const_0 otherwise. Then the difference is 1 − 0 = 1. For a charge's price, res(cols)·r = variance(X) ≤ 1, so 1 > r/res(cols). Good excludes this family: a good run has Y_0(S) = X∘pad_S, and 2.10(a) with p({u}) = {v} (empty difference, res(0) = 0) bounds D(Y_0({u}), Y_0({v})∘act(ren p)) by 2δ, whereas here it is 1. That is the new Check.

Pattern: 2.12, 2.13 and 2.14 each open with "Let Y be good for (f, X, r)". 2.17(b) states "If Y is good …", and 2.17(a) concerns "a good run". 2.15 was the only section that used Y_j without that hypothesis. 2.15(a) needs no run and is unchanged. ExtractionOfGaussianFlagsPartIV uses only 2.15(a).

## F03 (P2) — applied

Old: the Summary's power law began "for every net g whose n-step lazy walk fits the room". New: "for every length n with 1 ≤ n ≤ iterCap (the length up to which the gossip property runs midpoint recursions) that is moderate at the scale G, and every net g whose n-step lazy walk fits the room".

Evidence. 1.7 and OAI26lib Current/Power.lean `power_law` both carry `(p : (1:ℝˢ) ≤ n) (m : G.Mod n) (hn : n ≤ iterCap)` (OAI26lib, Current/Power.lean, extraction lines 27–30). Room does not imply n ≤ iterCap. With one seed type, |Seeds_n(J)|ₕ = 2^n, s = n, h = 2^40·n and q ≥ h satisfy Room's inequalities for n = 2·iterCap, as the reviewer computed. The remaining hypotheses are covered: testability and nonemptiness by the Conventions' standing data, and dim V = 1 by 1.7(a).

Pattern: the Summary's charge theorem and raw cube theorem were compared with 1.8(b) and 2.17(c). They have no walk length, and their hypotheses (ledgerD ≤ G, no port, gossip) are those of the layers. Neither changed.

## C01 (small correction) — applied

Old: the *Formal statements* convention said the Lean file states "the permutation lemmas behind 2.9(b) and 2.15(a) and the standard sampling lemma 2.16(c)". New: it states only 2.16(c), named as a supporting statement rather than a headline. The finite permutation facts behind 2.9(b) and 2.15(a) are README statements only, as extensions of injections from Mathlib `Equiv.Perm.exists_extending_pair` (`Mathlib/Logic/Equiv/Fintype.lean`, at the pin). The plan encodes no `Suggested.lean` contents, so it is unchanged.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.3(f), unit claim excluded | dim V = 4, x = const_0, y = const_1 | e(x, y) = 4 against the unit bound 1 (fails) and against dim V = 4 (equality) | The general claim must leave the unit bound out | (f) names the 3rd/4th claims of (a) and the 2nd of (b) |
| 1.3(f), third claim | dim V = 4, x = z = const_0, y = const_1, w = const_(1−t), t = 1/2 | ε = 2t = 1; e(x, y) − e(z, w) = 4 − 1 = 3; 2ε = 2 < 3; (1 + 4)ε = 5 ≥ 3 | The general coefficient holds where the dim-1 coefficient fails | none further |
| 1.3(f), third claim, a < b | dim V = 4, x = y = const_0, z = const_0, w = const_1 | ε = d(y, w) = 2; a = 0, b = 2; a² − b² = −4 ≤ 5·2 = 10 | Sign case with max(a − b, 0) = 0 holds | none |
| 1.3(f), coefficient 2√D ≤ 1 + D | D = 0, 1, 4 | 0 ≤ 1; 2 ≤ 2; 4 ≤ 5 | AM–GM, equality at D = 1 | none |
| 1.3(f), second claim of (b) | dim V = 4, I = {0, 1}, X = (const_0, const_1), g the swap, exact midpoints (ε = 0) | variance(X) = 4/2 = 2, E_X(g) = 4, variance(Y) = 0 = 2 − 4/2 + 0 | Equality, as at dim V = 1 | none |
| 1.6(e) route | (b) uses the 2nd claim of 1.3(b); (c) the 4th claim of 1.3(a); (d) the 1st claim of 1.3(b) (dimension-free) and (c) | coefficients 2(1 + dim V)ε, res(n)(1 + dim V)ε, res(n)(1 + dim V)ε; at dim V = 1: 4ε, 2res(n)ε, 2res(n)ε | The wide route uses only the claims (f) generalises | route wording |
| 1.7(a) constants | ε = W/(5000(1 + dim V)N), u(t + 1) ≤ 21N | 2(1 + dim V)ε·21N = 42W/5000 = 84W/10000; 6N(1 + dim V)ε = 12W/10000 | Same as the dim-1 route | none |
| Summary power law | n = 2·iterCap with singleton seeds, h = 2^40·n, s = n | Room holds (2^40·s = h); n/iterCap = 2 > 1 | Room does not bound n; the Summary now has 1 ≤ n ≤ iterCap and n G-moderate, as 1.7 has | Summary |
| Summary power law, n = 1 | n = 1 | 1 ≤ 1 ≤ iterCap; 1 is G-moderate | The smallest walk is admitted, as in the 1.7 Check | none |
| 2.15(b) without Good | Y(U) = const_[U = {u}], p = (u v), j = 0 | D(Y({u}), Y(∅)) = 1, D(Y({v}), Y(∅)) = 0; difference 1 > r/res(cols) since r ≤ 1/res(cols) | False without the run hypothesis | hypothesis added; negative-control Check |
| 2.15(b) under Good, same Y | 2.10(a), T = {v}, p(S) = {v} | D(X∘pad_{u}, X∘pad_{v}∘act(ren p)) ≤ 2δ + 8·res(0)·2^80·r = 2δ = 2r/res(cols)⁸ < 1 | The family is excluded | none |
| 2.15(b) range of j | j ∈ Time | j < rounds, so 2.12(b) and 2.13(b) apply at t = j ≤ rounds | Hypotheses of the cited bounds met | none |
| 2.15(c) | Y good; average over j ∈ Time, w, b | (res(β)³ + 1)²·r/res(β)^45 + 6r/res(β)^100 ≤ 4r/res(β)^39 + 6r/res(β)^100 ≤ r/res(β)^38 at res(β) ≥ 10 | Constants unchanged | none |
| Conventions numbering line | 1.3(f), 1.6(e), 1.7(a), 2.10(c) | each is an estimate with coefficient (1 + dim V) or 2(1 + dim V) in place of 2 or 4 | The new wording is true of all four | wording |
| Formal statements (C01) | finite form of 2.15(a): A = {1}, L = {2}, B = R = ∅ in {1, 2, 3} | the map 1 ↦ 2 on {1} ∪ {3} (identity at 3) is injective; its extension is the transposition (1 2) | Follows from `Equiv.Perm.exists_extending_pair` | removed from the planned Lean file |

## Checks

Dependency check (`gate --candidate … --only ExtractionOfGaussianFlagsPartIII`):

```text
candidate: ExtractionOfGaussianFlagsPartIII is not in the merge order yet; checked as if placed after SamplingFromExpandingNets (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 800 edges, 0 problem(s)
```

Section check (`gate --sections …`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. The design validator (`lanes.design.validate_plan`) returns no problems. Its summary reads: 2 layers, 17 targets, 37 tests (36 before, plus `run_hypothesis_needed`), 1 gap (1 for suppliers). The README scans (LaTeX, process residue, private paths, pull-request numbers, target ids, layer ids) report nothing. Elaboration: a design has no `Suggested.lean`, so there was no `#check @` run. No gate failure was listed for this round.

## Supplier citations of the changed sections

The sections whose text changed and whose *Needs:* lines cite other roadmaps are 1.3 and 1.6. 2.15 changed too, but its *Needs:* line names other roadmaps only through the Dependencies paragraph, which is unchanged. No citation was added or changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | SamplingFromExpandingNets §2.8 | yes, open head 095dbb5 | yes | display d(X, Z)² ≤ 2d(X, Y)² + 2d(Y, Z)²; (d) d(X, Y)² ≤ dim V within [0, 1], the bound the corrected (f) now cites |
| 1.3 | CATZeroSpaces Layer 1 | yes, on main (Layer 1, §§1.1–1.3) | planned | the averaged quadrilateral inequality for commuting permutations is the planned addition at the end of Layer 1 (plan `gaps` entry), listed under `### From TauCetiRoadmap.CATZeroSpaces` |
| 1.3 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes | (c) square roots in R_G, used in the route of (f) |
| 1.3 | HyperfiniteLengthCategoriesPartII §4.12 | yes, board design | yes | (d) averages and reindexing along legal bijections |
| 1.3 | HyperfiniteLengthCategoriesPartII §4.13 | yes, board design | yes | (d) exact telescoping over internal predicates |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.13 | yes, board design | yes | triangle inequality (a), CN inequality (b), quadGap ≥ 0 (c) |
| 1.6 | SamplingFromExpandingNets §1.6 | yes, open head 095dbb5 | yes | nets, variance and edge, (a) |
| 1.6 | HyperfiniteLengthCategoriesPartII §4.12 | yes, board design | yes | averages and reindexing, (d) |
| 1.6 | ExtractionOfGaussianFlagsPartII §1.2 | yes, board design branch | yes | (d) propagation of bounds over a G-moderate range |
| 1.6 | ExtractionOfGaussianFlagsPartII §4.15 | yes, board design branch | yes | (c) Gossip(O) for n ≤ iterCap, used for the existence clauses (a) and (e) |

## For the maintainer

- No name that other roadmaps cite changed, and no section id changed. 2.15(b)–(c) now carry the run hypothesis. ExtractionOfGaussianFlagsPartIV cites only 2.15(a), so its citation is unaffected.
- On the review's question about the parents: ExtractionOfGaussianFlags's design, at the head of its board submission (6525901), numbers stacks §2.4 and the absence of a port §2.5(c). ExtractionOfGaussianFlagsPartII's design, on its board design branch, has propagation at §1.2(d) and Gossip at §4.15(c). These are the ids this README cites. Both are board designs, not yet on main or in roadmap pull requests.
- CATZeroSpaces §1.4 is defined only by the open revision ArithmeticTensorProductFormulaPartV (pull request 8409). This README cites it only in comparisons and in clause (iv) of the planned addition, as before this round.

## Beyond the filed text

- 2.15: the negative-control Check *The run hypothesis is needed in (b)*.
- 1.3: the sentence that the unit bound keeps dim V = 1 and in general reads e(x, y) ≤ dim V (a citation of SamplingFromExpandingNets §2.8(d)), and the extension of the dimension-4 Check.
- The added clauses 1.3(f) and 1.6(e) remain additions. This round narrowed their wording only.

## Doubts about the filed text

None new. Filed §15(b)–(c) omit the run hypothesis. That is not a doubt but a correction, recorded below.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §3 | 1.3 | same as before for the filed claims (a)–(e). Only the added clause (f), which is not filed, and a Check changed |
| §6 | 1.6 | same for the filed clauses. Only the route of the added clause (e) changed |
| §7 | 1.7 | same. Only the Summary's restatement of it changed, to carry §7's own hypotheses 1 ≤ n ≤ iterCap and n G-moderate |
| §15 | 2.15 | corrected: F02. Filed (b): "If p fixes past(j) pointwise: …", and (c): "For a shape: …", with no run in scope. New: for Y good for (f, X, r), and in (b) j ∈ Time and a stream w, as in OAI26lib Kayak/Spread.lean |
