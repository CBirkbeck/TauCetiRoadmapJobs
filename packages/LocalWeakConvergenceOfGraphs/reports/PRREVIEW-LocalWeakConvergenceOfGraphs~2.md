# Review of LocalWeakConvergenceOfGraphs (pull request #6677 at b0aacb6)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and a full second pass found no false statement, no unowned prerequisite and no second owner. Layer 4 now identifies the tree classes of the rooted graph space with the coherent ball sequences of MarkovBranchingTrees §5.1, takes the number of plane orderings from RungeKuttaOrderTheoryAndBSeries §2.2, and names both roadmaps in its needs lines, contracts and scope. There are no small corrections and three format notes, none blocking; one question on a link's host is left for the human reviewers.

## N01 — Mathematics is still written with TeX delimiters throughout

Inline `$…$` spans on almost every line and the displays at lines 186–189, 228–230, 373–375, 441, 443, 562–565 and 573–576 use TeX (`\mathbb`, `\frac`, `\sum`, `\longrightarrow`, `\mathbin`). The house style is Unicode with code spans, and an indented code block for a display. Unchanged since the previous review.

## N02 — `Suggested.lean` imports three other roadmaps' modules

Lines 11–13 import the `Suggested` modules of BienaymeGaltonWatsonTrees, BranchingProcessesAndRandomGraphs and MarkovBranchingTrees, for `bgwLaw`, `kestenLaw`, `componentSize`, `maxComponentSize`, `edgeProb`, `Coherent`, `planeBall` and `planeBall_quotient`. The aim is Mathlib and Tau Ceti modules only, so a rename in a supplier breaks this file. The module docstring now lists the names used, and the bare `import Mathlib` is gone.

## N03 — `number` and `traffic` take their datum by choice

`number` (line 43) is an arbitrary injection and `traffic` (line 212) evaluates on a chosen representative. Both are harmless: the docstring of `number` now says that no criterion depends on the injection, and `traffic_spec` states the independence of the representative. No change is needed; a definition of `traffic` by descent along `traceAt_eq_iff` would remove the choice.

## Verified sound

Earlier findings at this head. R01 (unordered tree space, projection and ordering count had owners on main): repaired. §4.1 now has "Sending each class to the sequence of unordered shapes of its induced balls is a homeomorphism onto the `Coherent` sequences of MarkovBranchingTrees §5.1" with `treeClasses_homeomorph`; §4.2 takes the count "By RungeKuttaOrderTheoryAndBSeries §2.2, `ButcherTree.symmetry_mul_orderingCount`" and identifies `h` with the symmetry factor in `Pattern.existsUnique_shape`; both roadmaps are in the needs lines of §§4.1–4.2, the supplier contracts and Scope and ownership. C01 (component conventions cited at §2.1): repaired, lines 504 and 739 now cite "Conventions (Random graphs)". N01: not repaired. N02: partly (Mathlib imports are now by module; roadmap imports remain). N03: repaired for `number`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Finite observations (`Presents`, `traceAt`) | r=0; mark outside the ball; ball not finite | open ball of radius 1 is `{x}`; outside mark forces piece mark `none`; empty code set gives `sInf ∅ = 0`, excluded by `Model.finite` | sound | none |
| 1.2 `traceAt_eq_iff` | y unreachable, z=`none`; y unreachable, z reachable | first: both mark clauses false for every v, unmarked iso suffices; second: at v=e⁻¹(z) left false, right true | sound both ways | none |
| 1.2 `localDist_spec` | triangle vs middle of P₃; end of P₃ vs end of edge | first difference r₀=1 gives 1; r₀=2 gives 1/2; 1/r₀ ≤ 1/(r+1) ⇔ r<r₀ ⇔ equal at r (by `traceAt_restrict`); H Def 2.5 is 1/(R⋆+1), r₀=R⋆+1 | sound | none |
| 1.3 `weak_iff_cylinders` | unattained code; two cylinders | empty cylinder: 0=0; intersecting cylinders nested, so cylinders with ∅ are a π-system | sound | none |
| 2.1 `empirical`, `LocallyInProbability`, `locallyInProbability_iff_tests` | s=∅; edge ⊔ isolated vertex; r=0 | `0⁻¹•0=0`; masses 2/3, 1/3; r=0 has one code of μ-mass 1, so empty pools have vanishing probability | sound | none |
| 2.2 `locallyInProbability_iff_two_roots` | coin between empty graph and n-cycle | E p_A = 1/2, E p_A² = 1/2 ≠ 1/4; cycle ball is a path iff n > 2r+1 | Check true; second moment needed | none |
| 3.1 `traffic`, `traffic_spec` | star with d leaves; radius bound of route | outgoing total d from d equal records; restricted sums ≤ m, determined at radius max(2R, R+s) ≤ 2R+s | sound | none |
| 3.2 `IsUnimodular`, `empirical_unimodular`, `unimodular_of_annealed` | P₃ at middle; P₃ uniform; empty V | out 2, in 0; out (0+2+0)/3 = 2/3, in (1+0+1)/3 = 2/3; empty V: zero measure, 0=0 | sound | none |
| 4.1 `addressGraph`, `ball_addressGraph`, `treeClasses_homeomorph`, `treeClasses_eq_range` | invalid word; r=0; leaf + 2-chain children | `T.val u = 0` off vertices, so isolated; `planeBall 0 = leaf`, `trunc 0 = leaf`; radius 1: 1 truncation, 2 automorphisms; radius 2: 2 truncations, 1 automorphism | sound; e is determined since `forgetOrder` is onto | none |
| 4.2 `Pattern.existsUnique_shape` | r=0; star with d leaves | k=1: t=leaf, order 1, symmetry 1, `symmetries`=1, event is everything, `planeBall 0 U`=leaf; star: σ=d!=h, orderings d!/d!=1 | sound; uniqueness from a realising plane tree | none |
| 4.2 `ncard_copies`, `tree_probabilities` | k=1; n<k; star; b=0; c=0 | 1·1=(n−1)₀; 0=0; ∏d_u!/h plane orderings × e^{−ca}c^{k−1}/∏d_u! = c^{k−1}e^{−ca}/h; star e^{−c}c^d/d!, d·e^{−1}/d!; b=0 gives 0; c=0,k=1: 0⁰=1 | sound | none |
| 4.3 `of_disjoint_patterns` | r=0; diagonal; non-tree cylinder | distinct roots disjoint at r=0; diagonal weight 1/n; overlap ≤ P(|B₂ᵣ|>K)+K/n; mass-zero cylinder: p_A² ≤ p_A, E p_A → 0 | sound | none |
| 5.1 `binomial_pattern`, `binomial_twice`, `locally_binomial` | singleton r=1; P₃ middle n=3; two edges n=4 | (1−p)^{n−1}, pair 2(n−1)−1=2n−3; (2)₂/2·p²(1−p)^{1+0}; L=2, 2L−a²=3, 2p²(1−p)³; 2L ≥ a² for n ≥ 2k | all match | none |
| 5.2 `largest`, `split_largest` | n=0; two j-cycles + 2j isolates | ∅, card 0; μ(I)=2j/4j=1/2, largest j/4j=1/4, complement has j/3j=1/3 in a cycle; #(A∩D_K∖largest) ≤ #D_K − #largest | sound; size hypothesis needed | none |
| 5.3 `poissonTree_infinite`, `poissonTree_cond_finite`, `locally_giant` | c ≤ 1; ratio at cq vs c; isolated root | q=1, mass 0; q^{k−1}e^{c(1−q)a}=q^{k−1−a}=q^{b−1} since e^{c(1−q)}=1/q; q·e^{−cq}=e^{−c} | sound | none |
| 6.1 `weighted_trees`, `cayley_pattern`, `cayley_twice` | m=2 weights 2,3; n=4 edge; n=4 two roots; b=0; n=2k | 6=6·5⁰; 3·1·3¹/16=9/16; 2·1·2⁰/16=2/16; both leaves: 4 trees, 2 stars; 0; exponent 0 gives b² | all match | none |
| 6.2 `locally_cayley` | k=2, r=1; general pattern | (n−1)(n−1)^{n−3}/n^{n−2}=(1−1/n)^{n−2}→e^{−1}; n−k+b=n−a, so b(1−a/n)^{n−k−1}/h → b e^{−a}/h; two-root limit its square | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | BienaymeGaltonWatsonTrees §§1.3–1.4 | yes, on main | yes: truncation, address predicate, convergence through truncations | |
| 4.1 | MarkovBranchingTrees §1.1 | yes, on main | yes: `trunc`, `trunc_trunc`, `forgetPlane` through `ButcherTree.mk`, compatible with truncation | |
| 4.1 | MarkovBranchingTrees §5.1 | yes, on main | yes: `Coherent`, `planeBall`, `planeBall_quotient` (continuous, image the coherent sequences), realisation unique up to rooted isomorphism | |
| 4.2 | BienaymeGaltonWatsonTrees §1.2 | yes | yes: equivalences with `OrderedTree` and `PlaneTree Unit` preserving the ordered children | |
| 4.2 | BienaymeGaltonWatsonTrees §§3.1, 5.1 | yes | yes: `bgwLaw_truncate`; `kestenLaw_truncate` for 0 < m < ∞ | |
| 4.2 | MarkovBranchingTrees §§1.1, 5.1 | yes | yes, as above | |
| 4.2 | RungeKuttaOrderTheoryAndBSeries §2.2 | yes, on main | yes: `symmetry_mul_orderingCount`; stated there on that roadmap's own tree types, and the contract here says so and gives the transfer | |
| 5.2 | BranchingProcessesAndRandomGraphs, Conventions (Random graphs) | yes | yes: `componentSize`, `maxComponentSize`, value 0 at n=0 | |
| 5.3 | BienaymeGaltonWatsonTrees §§3.2–3.3 | yes | yes: branching property, `bgwLaw_isFinite` | |
| 5.3 | BranchingProcessesAndRandomGraphs §4.1 | yes | yes: c>1, ζ>0, a∈(1/2,1), O(n^{−δ}) | |
| 6.1 | SpanningTreesAndShortestPaths §§5.1–5.2 | yes | yes: Prüfer bijection for n ≥ 2 with deg−1 occurrences; `card_isTree` | |

- Source locators checked against the text: H Definitions 2.1–2.3 (printed pp. 48–49, H lines 2666–2692), 2.5, 2.6, 2.11, Theorems 2.7 (p. 51), 2.15, 2.18 (p. 60), (2.4.17)–(2.4.18) (p. 61), Lemmas A.11 (p. 466), A.13 (p. 467), Propositions A.10, A.12, A.15 (p. 469); A §2 and Definition 2.1 (p. 10, A line 381); C Proposition 6.3 (p. 99); G Theorem 2.5 (p. 7). All agree.
- Library declarations opened at the pin: `TauCeti.ButcherTree.node`, `symmetry_node`, `orderedWeight_node`, `order`, `symmetry` (TauCeti/Combinatorics/ButcherTree/Basic.lean); `TauCeti.isAddress_append_singleton`, `LocallyFiniteTree.val_eq_zero_of_not_isVertex` (TauCeti/Combinatorics/Tree/LocallyFinite.lean); `hasSum_descFactorial_poissonMeasure`, `pgf_poissonMeasure`; `Measure.extinctionProb` (real-valued), `isLeast_extinctionProb`; `binomialRandom_real_setOf_subset_and_disjoint_edgeSet`; Mathlib `SimpleGraph.ball` (radius in `ℕ∞`). `symmetry_mul_orderingCount` is not in the pinned libraries; it is the supplier's target, as cited.
- Cross-roadmap citations resolved on main: the 11 rows above and the scope citations of SymbolicMethodAndCombinatorialClasses §5.1 (rooted trees on `Fin n` up to root-preserving isomorphism) and BienaymeGaltonWatsonTrees Layer 5 examples (which leaves the unordered labelled limit unstated).
- Elaboration: `Suggested.lean` elaborates; 37 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `constructor <;> simp`) on a copy: none of the 37 closed. `#check` of `Pattern.existsUnique_shape`, `Pattern.inside`, `Pattern.twice`, `Pattern.ncard_disjointCopies`, `treeClasses_homeomorph`, `split_largest`, `locally_giant`: each keeps `T : Pattern r` and its hypotheses; nothing dropped.
- Dependency check: `depcheck: 39 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. All five suppliers are on main. Nothing outside the folder is changed.
- Pull request text: title and description agree with the head (a new roadmap, six layers, five suppliers on main, 37 admitted theorems).
- Downstream use: `locally_binomial`, 4 clauses: G(n, pₙ) → Mathlib `binomialRandom`; n pₙ → c ≥ 0 → hypothesis; convergence in probability of the empirical law → §2.1; limit `poissonTree c` → §4.2 on BienaymeGaltonWatsonTrees §3.1.
- Downstream use: `locally_giant`, 5 clauses: c > 1 → hypothesis; `edgeProb`, largest size → BranchingProcessesAndRandomGraphs Conventions and §4.1; `largest` → §5.2; conditioning on `infiniteComponent` → §5.2 with Mathlib `cond`; limit at `c·q` → §5.3 with Tau Ceti `extinctionProb`. `locally_cayley` with unimodularity, 4 clauses: uniform labelled tree → §6.1 with Mathlib `uniformOn`; empirical convergence → §§2.2, 4.3; `kestenTree` → §4.2 on BienaymeGaltonWatsonTrees §5.1; unimodular limit → §3.2.

Overlap check: read MarkovBranchingTrees, BranchingProcessesAndRandomGraphs, CondensationInRandomTrees and BienaymeGaltonWatsonTrees (scope and the cited sections), and searched every open head and main for rooted-graph spaces, Benjamini–Schramm limits, unimodularity and mass transport (KestenStigumAndCriticalBranching, GrowthFragmentations and PlanarMaps have none); shared: coherent unordered balls and the plane projection (owner MarkovBranchingTrees §5.1, cited), the ordering count (owner RungeKuttaOrderTheoryAndBSeries §2.2, cited), the giant's size (owner BranchingProcessesAndRandomGraphs §4.1, cited); nothing else shared.

Source independence: 12 passages compared with 4 sources (H, A, C, G), none shared; largest share H, 9 of 14 citation places; contents compared with H (Chapter 2 and Appendix A.3): independent (Layers 1–2 meet its §§2.2–2.4 in the order the needs lines of §§1.2–2.1 force; Layers 3, 4 and 6 have no counterpart there). J not compared at its published numbering.

Research link: the targets are the local-limit statements of Aldous–Lyons (2007, unimodular networks, A §2) and van der Hofstad (2024, H Theorems 2.15 and 2.18; G Theorem 2.5, local limit of the giant), with the uniform labelled tree tied to Janson (2012, J); rests on the README's sources as read.

Scope: mainstream mathematics — Aldous–Lyons, Electron. J. Probab. 12 (2007), venue read on the text's first page; van der Hofstad, Random Graphs and Complex Networks vol. 2, author's version of April 2024 (publisher not printed in it); Janson, Probability Surveys 9 (2012), by DOI. No source is the pull request author's.

## Not verifiable

- J at its published numbering (Example 10.2, pp. 130–131): the published text could not be read (the publisher's page returned no text, and the linked mirror is on a host the sources service does not classify); arXiv:1112.0510v1 has the passage as Example 9.2, pp. 26–27, and no second arXiv version exists.
- G formulas (2.37)–(2.40): the pages are an image scan read by OCR; the theorem, its page and the equation numbers are legible, the symbols inside the displays only partly.

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in H at Proposition A.15, proof, p. 469: the source says that for every measurable set the sets of graphs sharing an r-ball with a member decrease to the set itself; it should be to its closure, so the argument covers closed sets only and needs a π-system step; affects the proof.

## For the human reviewers

- Licence: the References link Janson's pp. 130–131 to a copy on emis.de (README line 766), a host the sources service puts in no licence class; the DOI link beside it is the publisher's. Whether to keep the mirror link is yours to decide.
