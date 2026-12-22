# FIX-DESIGN-NoPatchRuleByDiagonalizationPartIII~3

Repair of the review REV-DESIGN-NoPatchRuleByDiagonalizationPartIII~2: findings F01 and F02 (the review's text also calls them R01 and R02), small corrections C01 and C02, and format note N01. Files changed: `packages/NoPatchRuleByDiagonalizationPartIII/design/README.md` and `packages/NoPatchRuleByDiagonalizationPartIII/design/plan.json`. `sources.toml` is unchanged, and no source was fetched. The module docstrings were read in the worker's cached extractions of OAI26lib at commit 25d68c0.

## F01 (P2) — applied

Verified, by hand and by enumerating all 27 maps f with exact integers. The example is the path a – b – c in singleton blocks 0, 1, 2 with Q = 1:
- The loads are 2, 3, 2, so the order is b, a, c.
- At C = 2 the quantiles are (1, 1) for a and c, and (0, 2) for b.
- Without the heaviness clause, the unique solution is (1, 1, 1). It is not a merging step, because 2 < 2·1·1 fails.
- With the clause, the unique solution is the identity, which is a merging step.
- At C = 4 both rules give (1, 1, 1).

EdgeSeparatorsOfMinorSparseGraphs §8.1 defines rounds only for C, Q ≥ 1.

Old: "the rule sending each block to the first earlier centre found among C quantiles … has exactly one solution, a merging round with constant C".
New: the bullet defines wt and the load, adds the clause load(i) < C·Q·wt(i, j) and the order (decreasing load, ties by name), and keeps i when no quantile qualifies. Its conclusion is "a merging step with constant C, and for Q ≥ 1 a merging round with constants (C, Q)".

Other places that state the rule: 5.3, its Comparison, *How to read the build*, the Layer 4 opening, and the 5.3 entry of plan.json. All of them already carry the clause. No other text says "merging round" without Q ≥ 1.

## F02 (P2) — applied

Verified. The opening of Layer 5 repeats the module docstring of SeparatorDecision.lean clause by clause, in the same order (OAI26lib, SeparatorDecision.lean extraction lines 12–19):
1. a block need not record the whole histogram;
2. a share above 1/1024 appears among the 1024 quantiles;
3. a quantile needs two sums.

The new opening follows the roadmap's own sections. It says what the rule fixes and that its unique solution is a merging step (4.2). It then defines the quantile by its interval [C·below(x), C·(below(x) + w(x))) containing k·d, with the fallback when d = 0. Then come heavy names as targets (5.1(b)), the pick with its fallback (5.2) and the predicate of 5.3. The histogram framing and the "two sums" sentence are gone.

**Same pattern, repaired too: the Layer 6 opening.** It followed the docstring of SeparatorBlock.lean (extraction lines 12–19) in the same order: a header determined by equations in block totals, compiled to local tests, headers replicated on blocks, and sum certificates inside the blocks. It now reads in the roadmap's order: masking and block sums (6.1), then systems, labels and the test (6.2).

I compared the openings of Layers 1, 3, 4 and 7 with the docstrings of SeparatorTree, DiskPanel, DiskEuler, SeparatorProgress and SeparatorRound. None follows its docstring's sequence, so they are unchanged.

## Small corrections and format notes

All three were applied; none is disputed.

- **C01.** The Check *Receiving ports, not peers* (1.3) now names the edge (ports 0 paired, six stubs) and writes the equations with the stub terms: s(r) = 1 + s(u) + 3·s(r) and s(u) = 1 + s(r) + 3·s(u). These have no solution in ℕ, because 2·s(r) + s(u) + 1 = 0 would follow. The Check also states the receiving-port values s(u) = 1 and s(r) = 2. The test `all_peers` in plan.json is updated to match.
- **C02.** Section 6.2 now opens "In the setting of 6.1 (injective names n : V → [M] on a finite set V, and p : V → [M] led by n), let S be a sum scheme for (M, B)". It also says a labelling is read through the triples (n(v), p(v), label of v). The hypotheses of 6.2 in plan.json now list V finite, n injective into [M], p led by n, and S. I checked every other section that uses an earlier setting: 3.2, 3.3, 1.3, 1.4, 4.3, 5.3, 7.2 and 7.3 each state theirs.
- **N01.** Four Checks are now exhaustive. I recomputed each with a C program written for this round:
  - **1.2, three vertices.** All 140,152 maps with M = 3 and every root set (1,121,216 cases): never two valid labellings. In all 357,696 connected one-root cases, exactly one labelling is valid, and it is the predicted one. None of the 62,760 disconnected one-root cases has one.
  - **1.4.** Every connected map with at most three vertices (10, 664 and 119,232 maps) and every root (359,034 cases): exactly one numbering in [#V]^V, and it is a bijection.
  - **2.2.** M = B = 1 on 11 maps, and M = 2, B = 1 on all 764 two-vertex maps, with every root set and weights up to B + 1 (27,565 cases). In all 5,332 cases where (a) applies, exactly one labelling passes and it is the predicted one. All 7,988 passing labellings with one root carry the total.
  - **2.3.** The 1,328 connected cases each have the predicted labelling. With M = 1, none of the 1,528 one-root cases on two-vertex maps passes.

  The Checks of 4.2, 4.3, 5.3, 7.1 and 7.3 still report random samples. They enumerate merging steps, rules and rounds on maps with up to six vertices, and a full range there is not cheap.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Summary, merging rule (new) | the path, Q = 1, C = 2 and 4, all 27 maps f; Q = 0 with C ∈ {1, 2, 4}; C = 1 with Q = 1 | loads 2, 3, 2; quantiles at C = 2: a ↦ (1, 1), b ↦ (0, 2), c ↦ (1, 1); with the clause: the identity at C = 2 (a merging step: 2·1 ≤ 2, 2·1 ≤ 3) and (1, 1, 1) at C = 4 (2 < 4); without it: (1, 1, 1) at C = 2, and 2 < 2 fails; Q = 0 and C = 1 give the identity, a merging step | holds with the clause | F01 |
| Summary, "for Q ≥ 1 a merging round" | Q = 0 | rounds of EdgeSeparatorsOfMinorSparseGraphs §8.1 need C, Q ≥ 1; the step is the identity | holds | F01 |
| Summary, darts leaving block i | path, block a | darts at a with partner outside: 1 = degree(0) = Σ_j wt(0, j) = 1; load 1·1 + 1 = 2 | holds | none |
| Layer 5 opening, the quantile interval | w = (1, 3), C = 4, d = 4 | intervals [0, 4) and [4, 16); k·d = 0, 4, 8, 12 ↦ 0, 1, 1, 1, as in the Check of 5.1 | holds | F02 |
| Layer 5 opening, heavy names are targets | the same w | x = 1: 4 < 12, a target; x = 0: 4 < 4 fails, but it is still a target (trial 0), which is allowed | holds | none |
| Layer 5 opening, the fallback | d = 0 | every Hit gives x = i; the pick with no trial satisfying the predicate gives i | holds | F02 |
| Layer 6 opening | 6.1(b) and 6.2 | root bit [n(v) = p(v)] at the one leader of each nonempty block; S-total = Σ of w over the block; a unique solution gives a unique labelling (6.2, second statement) | holds | F02 pattern |
| 1.3 Check, all peers | edge r – u, weights 1 | receiving ports: s(u) = 1, s(r) = 1 + 1 = 2; all peers: s(r) = 1 + s(u) + 3s(r) ⇒ 2s(r) + s(u) + 1 = 0, impossible in ℕ | holds | C01 |
| 6.2 with its setting | M = 2, block 1 absent | as in its Check: no solution, and a labelling passes; with n injective and p led by n each nonempty block has one leader, as 6.1(a) needs | holds | C02 |
| 1.2 Check, three vertices | all 140,152 maps, M = 3, all root sets | 1,121,216 cases; 0 with two valid; 357,696 / 357,696 unique and predicted; 0 / 62,760 disconnected | holds | N01 |
| 1.4 Check | connected maps on 1–3 vertices, every root | 10 + 1,328 + 357,696 = 359,034 cases, all with one solution, a bijection | holds | N01 |
| 2.2 Check | M = B = 1 (11 maps); M = 2, B = 1 (764 maps); weights ≤ B + 1 | 1 + 60 + 27,504 = 27,565 cases; (a) applies in 0 + 20 + 5,312 = 5,332, all unique and predicted; 0 + 20 + 7,968 = 7,988 one-root passes, all with τ = Σ w | holds | N01 |
| 2.3 Check | M = 2 and M = 1 on 764 maps | 1,328 / 1,328 unique and predicted; 0 / 200 disconnected; 1,328 with distinct names; 0 / 764 without a root; M = 1: 0 / 1,528 | holds | N01 |

## Checks

Dependency check:

```
candidate: NoPatchRuleByDiagonalizationPartIII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
depcheck: 80 roadmaps, 296 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 2f3f6dc); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
sections: 0 finding(s) against 56b2c7131b2f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No section check line remains.

The head of PlanarPricesInPositiveCharacteristic has moved since the review (36ed10d to 2f3f6dc). I re-read its §2.2 at the new head: (c), (d) and (e) still state the classes with the bounds (M + 2)^10, (M + B + 2)^10, (M + b + 2)^1000 and K = 1025^(32768a)·(8a + 1). The citations of it here still hold. No *Needs:* line changed this round.

Lean: a design has no `Suggested.lean`, so the `#check` comparison does not apply.

## For the maintainer

- No name, id or section that another roadmap cites changed. No section was added, removed or renumbered. No supplier edge changed.
- The new Summary bullet defines wt and the load in words. It uses no Lean names and no locators.
- No object was added, so ownership is unaffected.
- The C program and the Python witness used for the computed values (run with `python3 -I`) stay in the job's scratch directory, not in the package.

## Beyond the filed text

- The Summary bullet on the merging rule. It defines wt and the load, and says what happens for Q = 0, which the filed §7 statement (at C = 1024) leaves implicit.
- The openings of Layers 5 and 6. This is prose of the design, and the filed text has none.
- The Checks of 1.2 (three-vertex run), 1.4, 2.2 and 2.3 are now exhaustive.
- The Check of 1.3 (*Receiving ports, not peers*) now uses the stub terms. It is the design's own Check.

## Filed text

| Filed | README | Status |
| --- | --- | --- |
| §1 Check (computed), random maps on at most three vertices | 1.2 Checks | reworded (N01): an exhaustive run on all maps with at most three vertices |
| §2 Check (computed), random connected maps on at most five vertices | 1.4 Checks | reworded (N01): an exhaustive run on all connected maps with at most three vertices |
| §7 (the rule from 1024 quantiles) | 5.3, the Layer 5 opening and the Summary bullet | same in 5.3; the Summary bullet now carries the heaviness clause of filed §7(c) that it had dropped (F01); the Layer 5 opening is reworded (F02) |
| §8 opening and §8(b) (systems in the setting "Fix M, injective names n : V → [M] on a finite V and p : V → [M] led by n") | 6.2 | reworded (C02): the setting that filed §8 fixes for the whole section is now stated in 6.2 |
