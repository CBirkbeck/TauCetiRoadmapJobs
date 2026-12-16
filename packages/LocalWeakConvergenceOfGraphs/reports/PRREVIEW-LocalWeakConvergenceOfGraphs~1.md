# Review of LocalWeakConvergenceOfGraphs (pull request #6677 at e80dd67)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason of ownership and none of mathematics: every formula, Check and Lean statement I recomputed is correct, and the file elaborates with `sorry` as its only warning. The one finding is that §§4.1–4.2 build a second local space of unordered locally finite trees, a second order-forgetting projection of the plane trees, and a second count of plane orderings, beside those that MarkovBranchingTrees §§1.1 and 5.1 and RungeKuttaOrderTheoryAndBSeries §2.2 own on main, without naming either roadmap. There is one small correction and three format notes, one question about a page locator, and nothing left for a human to decide.

## R01 (P2) — The unordered local tree space, the projection from plane trees and the count of plane orderings in §§4.1–4.2 already have owners on main, and the roadmap neither cites them nor says how its own versions relate to them

An implementer of Layer 4 would build, on a new carrier, three things the library already plans elsewhere, and a later user would find two unrelated spaces of unordered trees with two projections from the same `LocallyFiniteTree`, with no statement that the laws pushed forward along them agree.

MarkovBranchingTrees §5.1 (on main) represents an unordered locally finite rooted tree by its coherent sequence of unordered balls, proves that this subspace is closed and Polish and that every coherent sequence comes from a tree unique up to rooted isomorphism, and proves that the ball map from the plane trees of BienaymeGaltonWatsonTrees is continuous with image exactly the coherent sequences (`planeBall_quotient`); its §1.1 has the finite projection `forgetPlane`, and its §4.1 the projected finite part of the BGW law. Here §4.1 defines `forgetOrder` from the same plane trees into `Rooted` and proves `continuous_forgetOrder` and that the induced ball is the unordered truncation; this is the same construction with the tree classes of `Rooted` in place of coherent sequences. In §4.2 the route proves that a pattern with `h` rooted automorphisms has `∏ d_u!/h` plane orderings; RungeKuttaOrderTheoryAndBSeries §2.2 (`ButcherTree.symmetry_mul_orderingCount`) states exactly this conversion of sums over ordered trees with weight `1/∏(children)!` into sums over unordered trees with weight `1/σ`. The Scope section (lines 580–606) and the supplier contracts name neither roadmap.

The graph space `Rooted` is new and needed, so nothing has to go. The smallest repair: (i) add to §4.1 a comparison target, that sending a tree class of `Rooted` to its sequence of unordered radius-`r` balls is a homeomorphism from the tree classes onto the coherent sequences of MarkovBranchingTrees §5.1, and that it carries `forgetOrder` to that roadmap's plane ball map (so that `poissonTree` and `kestenTree` correspond to the projected plane laws there); (ii) in the route of §4.2, take the number of plane orderings from RungeKuttaOrderTheoryAndBSeries §2.2 through this comparison, with `h` identified with `σ` of the truncated shape, or say in one sentence why the group-action proof on `SimpleGraph (Fin k)` is kept beside it; (iii) add both roadmaps to the `*Needs:*` lines of §§4.1–4.2, to the supplier contracts and to Scope and ownership, with what each owns.

## C01 — The component conventions are cited at BranchingProcessesAndRandomGraphs §2.1, which uses them but does not define them

In the `*Needs:*` line of §5.2 (line 461) and in the supplier contract (line 661), `componentSize` and `maxComponentSize` are attributed to "§2.1" of BranchingProcessesAndRandomGraphs. That section is the domination of a cluster by a branching process; the two definitions, and the value `0` on the empty graph, are in that roadmap's Conventions ("Random graphs"), as line 462 itself half says. A reader who opens §2.1 for the definition does not find it. Cite "BranchingProcessesAndRandomGraphs, Conventions" in both places.

## N01 — Mathematics is written with TeX delimiters throughout

About six hundred inline `$…$` spans and the displays at lines 184–187, 226–228, 335–337, 398–401, 519–522 and 530–533 use TeX (`\mathbb`, `\frac`, `\sum`, `\longrightarrow`). The house style is Unicode with code spans, and an indented code block for a display.

## N02 — The header of `Suggested.lean` imports all of Mathlib and two other roadmaps' modules

Lines 1, 6 and 7. The aim is the Mathlib modules the file needs and Tau Ceti modules only; `bgwLaw`, `kestenLaw`, `componentSize`, `maxComponentSize` and `edgeProb` are then taken from the two suppliers' `Suggested.lean`, so a rename there breaks this file. Several roadmaps on main do the same; if the imports stay, the module docstring's sentence on them is the right place to list the five names used.

## N03 — Two definitions pick their datum by choice

`number` (line 34) is an arbitrary injection and `traffic` (line 204) evaluates on a chosen representative. Both are harmless here (`traceAt_eq_iff` and `traffic_spec` state the independence), and the README says so in §3.1; a sentence in the docstring of `number` that no statement depends on the injection would save a reader the check.

## Questions for the author

- [J] is cited as "Example 10.2, pp. 130–131" of the published survey. The only version I could read is arXiv:1112.0510v1, where the passage on uniform labelled rooted trees and Poisson(1) weights is Example 9.2, pp. 26–27, and Example 10.2 is about probability weights for balls in boxes; BienaymeGaltonWatsonTrees (Layer 4, Examples) cites the same passage by the arXiv numbering. Is 10.2, pp. 130–131, the published numbering? The published text is not openly readable, so I could not confirm it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Finite observations (`Presents`, `traceAt`, `traceAt_restrict`) | r=0; mark outside ball; mark `none`; infinite ball | r=0 ball = `{x}`; mark at distance > r forces piece mark `none`; empty code set gives `sInf ∅ = 0`, excluded by `Model.finite` | sound | none |
| 1.1 Checks | path P₃ at middle vs triangle, r=1; edge marked at far end | induced balls: 2 edges vs 3 edges, distinct; mark invisible at r=0, visible at r=1 | true | none |
| 1.2 `traceAt_eq_iff` | y unreachable, z=none; y unreachable, z reachable | first: both mark clauses false for all v, iso exists; second: at v=e⁻¹(z) left false, right true, no iso | sound both ways | none |
| 1.2 `localDist`, `localDist_spec` | triangle vs P₃-middle; P₃-end vs edge-end; x=y | first difference at r=1 gives 1; at r=2 gives 1/2; 0. Ball: 1/r₀ ≤ 1/(r+1) ⇔ r<r₀ ⇔ agree at r | matches [H] 1/(R⋆+1) with r₀=R⋆+1 | none |
| 1.2 `isCompact_boundedDegree` | d=0; stars of growing degree | d=0: singleton class; stars: radius-1 codes pairwise distinct, no convergent subsequence | sound | none |
| 1.3 `weak_iff_cylinders` | unattained code i; two cylinders | empty cylinder: both sides 0; two cylinders are nested or disjoint (π-system with ∅), clopen countable base | sound | none |
| 2.1 `empirical`, `BenjaminiSchramm`, `benjaminiSchramm_iff`, `locallyInProbability_iff_tests` | s=∅; edge ⊔ isolated vertex; r=0 test | ∅: `0⁻¹ • 0 = 0`; masses 2/3, 1/3; r=0 cylinder has μ-mass 1, freq 0 on empty pool, so emptiness has vanishing probability | sound | none |
| 2.2 `locallyInProbability_iff_two_roots` | coin between empty graph and n-cycle | E p_A = 1/2, E p_A² = 1/2 ≠ 1/4; cycle ball is a path iff n > 2r+1 (n=2r+2: 2r+1 vertices, ends not adjacent) | Check true; criterion separates | none |
| 3.1 `traffic`, `traffic_spec` | star with d leaves, adjacent-pair indicator; bound in route | outgoing total d (d records equal, counted d times); restricted sum ≤ m, determined by radius max(2R, R+s) ≤ 2R+s | sound | none |
| 3.2 `IsUnimodular`, `empirical_unimodular`, `unimodular_of_tendsto`, `unimodular_of_annealed` | P₃ rooted at middle; P₃ uniform; empty V | middle: out 2, in 0; uniform: out 2/3, in 2/3; empty V: zero measure, both integrals 0 | sound | none |
| 4.1 `addressGraph`, `ball_addressGraph`, `forgetOrder` | index 0; invalid word; r=0 | children are `u ++ [j]`, 1 ≤ j ≤ T(u), as in Tau Ceti `isAddress_append_singleton`; invalid words isolated; ball `[] 1 = {[]}` | sound; duplicates another owner | R01 |
| 4.2 `Pattern`, counts, `tree_probabilities` | r=0; star with d leaves; b=0; c=0; n<k | (k,a,b,h)=(1,0,1,1), mass 1 and 1; star: e^{−c}c^d/d!, d e^{−1}/d!; b=0 Kesten 0; c=0,k>1: 0; n<k both sides 0; copies·h=(n−1)_{k−1} | sound; ordering count owned elsewhere | R01 |
| 4.3 `of_disjoint_patterns` | r=0; diagonal term | r=0 distinct roots always disjoint; non-disjoint pairs have probability ≤ P(|B_2r|>K)+K/n; diagonal weight 1/n | sound | none |
| 5.1 `binomial_pattern`, `binomial_twice`, `locally_binomial` | singleton r=1; P₃ middle n=3; two edges n=4; r=0 | (1−p)^{n−1}; pair (1−p)^{2n−3} (direct count 2(n−1)−1); p²(1−p); 2p²(1−p)³; r=0 gives 1; 2L−a² ≥ 0 when n ≥ 2k | all match | none |
| 5.2 `largest`, `split_largest` | n=0; two j-cycles + 2j isolates | n=0: ∅, card 0 = `maxComponentSize`; μ(I)=1/2 but largest fraction 1/4, complement has 1/3 in a cycle: size hypothesis needed | sound | C01 (pointer) |
| 5.3 `poissonTree_infinite`, `poissonTree_cond_finite`, `locally_giant` | c ≤ 1; ratio at cq vs c; isolated root | c ≤ 1: q=1, mass 0; ratio q^{k−1}e^{c(1−q)a}=q^{b−1}; q·e^{−cq}=e^{−c}; ζ=1−q solves 1−ζ=e^{−cζ} | sound | none |
| 6.1 `weighted_trees`, `cayley_pattern`, `cayley_twice` | m=2 weights 2,3; n=4 edge; n=4 two roots; b=0; n=2k | 6=6·5⁰; 3·3/16=9/16 (direct: 9 trees with a given leaf); 2/16 (two paths); 4/16 unrestricted; b=0: 0; exponent 0 gives 1 | all match | none |
| 6.2 `locally_cayley` | k=2, r=1 | (n−1)^{n−2}/n^{n−2} → e^{−1}; powers of n cancel: k−1+n−k−1 = n−2 and 2(k−1)+n−2k = n−2; limits b e^{−a}/h and its square | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | BienaymeGaltonWatsonTrees §§1.3–1.4 | yes, on main | yes: truncation, address predicate, convergence through truncations | |
| 4.2 | BienaymeGaltonWatsonTrees §§3.1, 5.1 | yes | yes: `bgwLaw_truncate`, `kestenLaw_truncate` for 0 < m < ∞ | |
| 5.2 | BranchingProcessesAndRandomGraphs §2.1 | yes | the definitions are in its Conventions; §2.1 only uses them | C01 |
| 5.3 | BienaymeGaltonWatsonTrees §§3.2–3.3 | yes | yes: branching at generation n, `bgwLaw_isFinite` | |
| 5.3 | BranchingProcessesAndRandomGraphs §4.1 | yes | yes: c>1, ζ>0, a∈(1/2,1), O(n^{−δ}) at `edgeProb c n` | |
| 6.1 | SpanningTreesAndShortestPaths §§5.1–5.2 | yes | yes: Prüfer bijection for n ≥ 2 with occurrences deg−1; `card_isTree` | |

- Source locators checked against the text: 14 in [H] (Definitions 2.1–2.3, 2.5, 2.6, 2.11; Theorems 2.7, 2.15, 2.18; (2.4.17)–(2.4.18); Lemmas A.11, A.13; Propositions A.10, A.12, A.15; printed pages 48–49, 51, 60, 61, 466–469 all agree), 2 in [A] (§2, Definition 2.1, p. 10), 1 in [C] (Proposition 6.3, p. 99), 1 in [G] (Theorem 2.5, (2.37)–(2.40), p. 7); [J] read only in its arXiv version.
- Library declarations opened at the pin: `SimpleGraph.ball` and `ball_top` (Mathlib/Combinatorics/SimpleGraph/Metric.lean), `SimpleGraph.binomialRandom`, the measurable space on `SimpleGraph V`, `exists_injective_nat`, `IsClosed.polishSpace`, `Real.tendsto_one_add_div_pow_exp`, `SimpleGraph.IsTree.card_edgeFinset`, `SimpleGraph.isTree_iff_connected_and_card`, `List.dropLast_concat`, `Nat.sInf_mem`, `poissonMeasure_singleton`, `ProbabilityMeasure.tendsto_iff_forall_integral_tendsto`; Tau Ceti `IsCanonical`, `isAddress_append_singleton`, `LocallyFiniteTree.val_eq_zero_of_not_isVertex`, `Measure.extinctionProb` (real-valued), `Measure.isLeast_extinctionProb`, `pgf_poissonMeasure`, `hasSum_descFactorial_poissonMeasure`, `binomialRandom_real_setOf_subset_and_disjoint_edgeSet`. All exist with the stated meaning.
- Cross-roadmap citations resolved on main: 6 supplier citations (table above) and 5 scope citations (RandomGraphs §0.2, DenseGraphLimits, UniformInfinitePlanarTriangulation §§1.2–1.3, UniformSpanningTreesAndTransferCurrents §1.1, BienaymeGaltonWatsonTrees Layer 4 Examples).
- Elaboration: `Suggested.lean` elaborates; 35 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `constructor <;> simp`) on a copy: none of the 35 closed. `#check` of six declarations, among them those under the one `variable` line (`Pattern.inside`, `Pattern.twice`, `Pattern.ncard_disjointCopies`): each keeps `T : Pattern r`; nothing dropped.
- Dependency check: `depcheck: 37 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line. All three suppliers are on main.
- Pull request text: title and description agree with the head (a new roadmap, six layers, three suppliers on main, no change outside the folder).
- Downstream use: `locally_binomial`, 4 clauses: G(n, pₙ) → Mathlib `binomialRandom`; n pₙ → c ≥ 0 → hypothesis; convergence in probability of the empirical law → §2.1; limit `poissonTree c` → §4.2 on BienaymeGaltonWatsonTrees §3.1.
- Downstream use: `locally_giant`, 5 clauses: c > 1 → hypothesis; `edgeProb` and largest size → BranchingProcessesAndRandomGraphs Conventions and §4.1; `largest` → §5.2; conditioning on `infiniteComponent` → §5.2 with Mathlib `cond`; limit at `c·q` → §5.3 with Tau Ceti `extinctionProb`.
- Downstream use: `locally_cayley` with unimodularity, 4 clauses: uniform labelled tree → §6.1 with Mathlib `uniformOn`; empirical convergence → §§2.1, 4.3; `kestenTree` → §4.2 on BienaymeGaltonWatsonTrees §5.1; unimodular limit → §3.2.

Overlap check: read BranchingProcessesAndRandomGraphs, MarkovBranchingTrees, CondensationInRandomTrees, BienaymeGaltonWatsonTrees (main) and searched the open heads of RandomGraphConnectivity, PercolationOnGaltonWatsonTrees, RandomRecursiveTreesAndPreferentialAttachment for rooted-graph spaces, local weak limits and mass transport; shared: the unordered local tree space and plane projection (owner MarkovBranchingTrees §5.1) and the count of plane orderings (owner RungeKuttaOrderTheoryAndBSeries §2.2), see R01; giant size (owner BranchingProcessesAndRandomGraphs §4.1, cited); nothing else shared.

Source independence: 19 passages compared with 5 sources, none shared; largest share H, 14 of 19 locators; contents compared with H (Chapter 2 and Appendix A.3): independent (Layers 1–2 meet its §§2.2–2.4 in an order the dependencies force; Layers 3, 4 and 6 have no counterpart there).

Research link: the targets are the local-limit statements of Aldous–Lyons (2007, unimodular networks, [A] §2) and van der Hofstad (2024, [H] Theorems 2.15 and 2.18; 2021, [G] Theorem 2.5, local limit of the giant), with the uniform labelled tree limit tied to Janson (2012, [J]); rests on the README's sources as read.

## Not verifiable

- [J] at its published numbering (Example 10.2, pp. 130–131): only arXiv:1112.0510v1 could be read, where the passage is Example 9.2, pp. 26–27; the published text is not openly readable.
- [G] formulas (2.37)–(2.40): the pages are an image scan read by OCR; the theorem, its page and the shape of the four displays are legible, the symbols inside them only partly.

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in H at Proposition A.15, proof, p. 469: the source says that for every measurable set the sets of graphs sharing an r-ball with a member decrease to the set itself; it should be to its closure, so the argument covers closed sets only and needs a π-system step; affects the proof.

## For the human reviewers

- none
