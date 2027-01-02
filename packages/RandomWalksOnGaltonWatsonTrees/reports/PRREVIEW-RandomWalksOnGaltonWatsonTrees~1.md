# Review of RandomWalksOnGaltonWatsonTrees (pull request #10933 at b5d9c34)
**Verdict:** accepted

**Summary.** Accepted: no finding. The speed formula, the augmented law, the first-entrance identity of 2.3, the ergodicity argument of 2.4 and the transfer of 3.3 were recomputed and hold as stated, every locator into Lyons–Peres was read at its page, and the Lean file elaborates with `sorry` as its only warning. There are two small corrections and three format notes, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The radial drift of 3.1 is stated for trees transient at the root, while the source's (13.5) holds on every infinite tree

A reader who needs the drift approximation on a recurrent infinite tree (a ray with finite bushes, say) finds it excluded, although the cited statement covers it. Lyons–Peres (13.5), p. 429, is stated for simple random walk on an infinite tree: the only use of the hypothesis is that the density of visits to the root is zero, which holds on every infinite tree because the stationary measure proportional to the degree has infinite mass. On a finite tree the statement with the README's root term `1 − 2/deg(o)` fails (root visits have positive density and each contributes `2/deg(o)`), so "infinite" is the exact hypothesis. In 3.1 (line 272) and in `drift`, either state the result for infinite trees, or say in one clause that this is the transient case of (13.5) and that the route given (a finite root correction) is the reason for the restriction. Every use in 3.2 and 3.3 is on transient trees, so nothing downstream changes.

## C02 — `degree` is defined by choosing a representative, so that it is a function of the class is an unstated obligation

`degree r` takes `r.property.choose` and counts the neighbours of its root. The value does not depend on the choice (the radius-one code fixes the root's neighbour count), but nothing in the file says so: `degree_view` and the measurability half of `measurable_observations` each silently need it first, and an implementer meets the choice in every later statement that mentions `degree` (`drift`, `frequencies`). Reading the degree from the radius-one coordinate `r.val 1`, or adding the one-line statement that any `M` with `M.traceAt none = r.val` has `(M.G.neighborSet M.root).ncard = degree r`, would make the definition determine its object on its face. The README's sentence in 1.2 ("the root degree of any representative, is well defined") already says the right thing.

## N01 — TeX delimiters and commands throughout the README

The Summary's display, the Conventions and every section use `$…$`, `$$…$$`, `\frac`, `\sum`, `\mathbb`, `\mathrm`. House style is Unicode, with formulas in code spans or indented code blocks.

## N02 — Some inputs are named in words or without a namespace, and "the prototype" is not defined

On the `*Needs:*` lines several Tau Ceti names follow a qualified one without their namespace (`graph_biasedNetwork_adj`, `walk_apply_of_weight_eq_zero`, `map_restrict_rootDegree_bgwLaw`, `bgwLaw_isFinite`, `extinctionProb_le_one`, …), and the Mathlib inputs are described rather than named; for instance the approximation by a generating algebra used in 2.4 is `MeasureTheory.exists_measure_symmDiff_lt_of_generateFrom_isSetRing`. In the supplier contracts "the prototype" (twice) presumably means `Suggested.lean`; saying so would help.

## N03 — The primary article is not in the References

Lyons–Peres, p. 569, refer for the rigorous proof of Theorem 17.11 to Lyons, Pemantle and Peres, *Ergodic theory on Galton–Watson trees: speed of random walk and dimension of harmonic measure*, Ergodic Theory Dynam. Systems 15 (1995), 593–619. The roadmap gives its own routes, so nothing rests on it, but a reader looking for the original statement of the speed formula would be helped by the entry.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Summary / `speed_bgw`, `speed` | ν=δ_b; p₁=p₂=½; p₀=p₃=½ | (b−1)/(b+1); ⅙; q=(√5−1)/2, −(√5−1)/4+½(1−(√5−1)/4)=(7−3√5)/8≈0.0365; LP p. 572 same | holds | none |
| 1.1 `walkLaw`, `joint_rect`, `ae_joint_iff` | isolated root; leaf | weight 0 ⇒ holds at [] forever; leaf steps to parent w.p. 1; rectangle = ∫_D walkLaw(T)(B) dμ | holds | none |
| 1.2 `view`, `degree_view`, `edgeView_spec` | u=[]; u≠[]; invalid word | T.val []; T.val u + 1; pruned value 0 ⇒ isolated; `traceAt y r` is the closed radius-r ball, so index 1 gives degree | holds | C02 |
| 1.3 `joinTree`, `root_children`, `surviving_root` | p₀=p₃=½; p₀=1 | root degrees 1, 4 w.p. ½ each; A(S)=1−q·q; Σₖ pₖ(1−q^{k+1}) = 1−q f(q) = 1−q²; p₀=1: root with one leaf | holds | none |
| 1.4 `first_edge`, `reversible_pair`, `stationary`, `stationary_surviving` | δ₂; p₀=1; A(S)=0 | δ₂: degree 3 at every step (ordinary: 2 then 3); p₀=1: two-vertex tree, both views equal; A(S)=0: zero measure, trivially preserved | holds | none |
| 2.1 `escape` | m=∞; A with T finite, U infinite | supplier §3.6 gives br=m in `ℝ≥0∞`; child's br ≤ tree's, so br(join)≥m>1; transience needs 1<br only | holds | none |
| 2.2 `avoid_density`, `avoid_equivalent` | d=0; N=∞; transient | d=0: join root has only new edge ⇒ restriction 0, weight 0 (N=∞); each root departure 1/(d+1) vs 1/d ⇒ (d/(d+1))^N; transient: N<∞, d>0 ⇒ weight >0 | holds | none |
| 2.3 `fresh`, `killed`, `noReturn` | l=r=0, d=n=1; δ₂; n=0 | both sides P(H₁)=α; δ₂: child has degree 3 = binary root + leaf; n=0, d≥1: both sides 0; ball at time ≤l reaches depth l+r ≤ d−1 | holds | none |
| 2.4 `ergodic_surviving` | c>0; α−c>0 | Q(E∩B)≥cQ(B), Q(Eᶜ∩B)≥(α−c)Q(B); B=Eᶜ gives Q(Eᶜ)=0, B=E gives Q(E)=0; α>0 by 2.3 | holds | none |
| 3.1 `drift` | regular degree d; finite tree; recurrent infinite tree | 1−2/d; finite: fails with root term (positive root density); infinite recurrent: holds by LP (13.5) | holds as stated; narrower than source | C01 |
| 3.2 `frequencies`, `speed_augmented`, `speed_pos`, `speed_leafless` | sum over k; p₀=0; δ₁ | Σₖ pₖ(1−q^{k+1})/(1−q²)=1; (1−q²)·speed = 1−q²−2∫_q¹f = 2∫_q¹(s−f(s))ds>0; p₀=0 ⇒ q=0; δ₁: 0 | holds | none |
| 3.3 transfer | T surviving, U arbitrary | join survives for every U; restriction to avoiding paths equivalent to `walkLaw T` by 2.2; lengths unchanged | holds | none |
| Worked examples | p₀=p₃=½ | leaf fraction p₀(1−q)/(1−q²)=1/(2(1+q)); other visits degree 4, drift ½; mean 3/2 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LocalWeakConvergenceOfGraphs §§1.1–1.2 | yes, on main | yes: `Model`, `traceAt`, restriction, `Rooted` as the range of unmarked records with its Borel structure | — |
| 1.2 | LocalWeakConvergenceOfGraphs §3.1 | yes, on main | yes: Borel set of two-root records, measurable forgetting and interchange of roots | — |
| 1.2 | LocalWeakConvergenceOfGraphs §4.1 | yes, on main | yes: `addressGraph`, isolated invalid words, `finite_address_neighbors`, projection at the root | — |
| 2.1 | PercolationOnGaltonWatsonTrees §3.6 | yes, on main | yes: `br T = m` almost surely on survival, `m = ∞` allowed | ordinary trees only; 2.1 derives the augmented case |

- Source locators read at their place: 11 of 11 (LP (13.5) p. 429; Theorem 17.4 p. 563; standing assumption of §17.3 p. 568; AGW and Theorem 17.11 p. 569; Proposition 17.12 p. 570; Theorem 17.13, Exercises 17.6–17.7, (17.5) p. 571; conditioned formula and both examples p. 572), in the paperback version of 19 August 2026 from the authors' page.
- Library declarations opened at the pin: 31 Tau Ceti names of the `*Needs:*` lines, all present (among them `Model.traceAt` in `Combinatorics/SimpleGraph/LocalWeakConvergence/Observation.lean`, `prune`, `child`, `rootDegree`, `IsFinite` in `Combinatorics/Tree/LocallyFinite.lean`, `bgwLaw_isFinite`, `map_restrict_rootDegree_bgwLaw`, `map_foldl_child_restrict_setOf_truncate_eq_bgwLaw`, `isTransient_walk_biasedNetwork_of_lt_branchingNumber`, `Ergodic.ae_tendsto_birkhoffAverage_integral`); `offspringMean : Measure ℕ → ℝ≥0∞`, `extinctionProb : ℝ`; no Tau Ceti or Mathlib declaration states a target of this roadmap.
- Cross-roadmap citations resolved: 4 of 4 (table above). Dependency check: `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: succeeds, 22 `sorry` warnings and nothing else; no `set_option`, no sorried data. One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) on all 22 sorried theorems: none closes. `avoid_independent` follows from `avoid_density` by rewriting and `speed_leafless` is proved; both are marked as checks by the author.
- Headline theorems (stationarity, ergodicity on survival, speed for the augmented and the ordinary tree, positivity): all statable and stated; elaborated types compared with the README statements, no binder lost.
- Downstream use: quenched speed on the ordinary tree, 7 clauses: offspring law and `m>1` → Tau Ceti `offspringMean`; BGW law → Tau Ceti `bgwLaw`; survival → `LocallyFiniteTree.IsFinite`; walk → §1.1 on Tau Ceti `markovChainLaw`, `biasedNetwork`; `|Xₙ|` → word length; `q` → Tau Ceti `extinctionProb`; limit value → §3.2 `speed`.
- Downstream use: ergodicity of the views on survival, 5 clauses: rooted classes → LocalWeakConvergenceOfGraphs §1.2; views along the path → §1.2; augmented law → §1.3; conditioning → Mathlib `ProbabilityTheory.cond`; shift and ergodicity → Tau Ceti `shift`, Mathlib `Ergodic`.
- Filed text: none found.

Overlap check: read TreeBoundariesAndHausdorffDimension, TransienceOfInfiniteNetworksAndTrees, BranchingRandomWalks, LocalWeakConvergenceOfGraphs, PercolationOnGaltonWatsonTrees, EntropySpeedAndLiouvillePropertyOfRandomWalks; nothing shared (the rooted space and the address graph stay with LocalWeakConvergenceOfGraphs, the branching number with PercolationOnGaltonWatsonTrees; speed in the entropy roadmap and in BranchingRandomWalks is of other processes).

Source independence: 17 passages compared with 1 source, none shared; largest share LP, 11 of 11 locators; contents compared with LP §13.1 and §§17.2–17.3: independent (the order stationarity → ergodicity → speed → transfer is forced by the needs of 2.4, 3.2 and 3.3; the routes are one-sided and do not use the source's regeneration slabs).

Research link: the headline is the speed formula of Lyons, Pemantle and Peres (1995) for simple random walk on Galton–Watson trees, as stated in Lyons–Peres (2016), Theorem 17.13 and p. 572; it is the first step toward harmonic measure and its dimension on these trees (Lyons–Peres §§17.4–17.8). Rests on the source read.

Scope: mainstream mathematics — Lyons and Peres, Probability on Trees and Networks, Cambridge University Press 2016 (publisher read from the book's front matter), Theorem 17.13; its bibliography gives the original as Ergodic Theory Dynam. Systems 15 (1995), 593–619. Field probability; no cited work is the pull request author's; lowest rung is Tau Ceti's BGW law and tree walks.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
