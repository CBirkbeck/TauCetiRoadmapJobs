# Review of MarkovBranchingTrees (pull request #5772 at 6debf8d)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the fifteen sampled sections and every headline theorem was recomputed on small instances and checked against its source at the cited locator, and the file elaborates with `sorry` as its only warning. There are two small corrections (the owner of the plane-side leaf conditioning is not named; one hypothesis is not needed) and three format notes, none blocking. Two points are left for the human reviewers.

## C01 — The plane law conditioned on its number of leaves has an owner on main, which §4.1 and the scope paragraph describe without naming

A reader of §4.1 ("conditioning the finite plane law on exactly n childless vertices commutes with the projection", line 479) and of the scope sentence "on the plane side the conditioning agrees with degree-count conditioning for this set" (lines 909–912) cannot find the object referred to. It is CondensationInRandomTrees §6.1 on main: `omegaConditionedLaw μ Ω n` conditions `finiteTreeLaw μ` on the number of vertices with outdegree in `Ω`, with the atom formula and the zero-measure convention, and that section says that `Ω = {0}` is conditioning on leaves. Its carrier is `TauCeti.PlaneTree Unit` (`TauCetiRoadmap/CondensationInRandomTrees/Suggested.lean`, `abbrev Tree`), the same type `unorderedBGW` sums over, so `bgwFamily .leaves μ n` is the image of `omegaConditionedLaw μ {0} n` under `forgetPlane`.

The smallest change: name CondensationInRandomTrees §6.1 in that scope sentence and in the comparison sentence of §4.1, add it to the *Needs* line of §4.1 and give it a `### From CondensationInRandomTrees` entry. Nothing else changes: the unordered image and its splitting law stay this roadmap's.

## C02 — The hypothesis `0 < n` of `isHierarchy_iff` is not needed

At `n = 0` both sides are false: `IsHierarchy` asks that `Finset.univ = ∅` belong to `C` and that every member of `C` be nonempty, and no equivalence `Fin 0 ≃ leaves t` exists because `leaves t` is never empty. So the equivalence of §3.1 holds for every `n`, and the hypothesis `hn` (`Suggested.lean`, line 234) can be dropped, or kept with a word in the docstring saying it is there for readability only.

## N01 — The README writes most of its mathematics in LaTeX

Layers 1, 2, 4 and 5 and the Conventions use `$…$` and `$$…$$` with `\sum`, `\frac`, `\bigotimes`, `\operatorname` and the like (several hundred places, from line 9 on); these do not render on the project's pages. Layer 3 already uses the house style (Unicode in code spans, displays as indented code blocks); the other layers would follow it.

## N02 — A commit hash and the word "prototype" are in the text

"at `c52d9ca41`" (README line 968, and the module docstring of `Suggested.lean`, line 15) and "the prototype namespace", "the prototype uses" (README lines 57 and 967) describe the state of the repository on one day. The sentences read as well without the hash, with "`Suggested.lean`" for "the prototype".

## N03 — Two Tau Ceti names are attributed to the module that re-exports them

`PlaneTree` and `PlaneTree.rec'` are declared in `TauCeti.Combinatorics.Tree.Plane.Basic`; `TauCeti.Combinatorics.Tree.Plane.Address`, which the supplier list names for them (README line 992), imports that module and adds `vertices`, `nodup_vertices`, `degreeAt` and `height`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `trunc`, `trunc_trunc`, `leafCount_mk` | cherry, path, root over leaf and 2-path | trunc 0 = leaf both sides; 4 vertices, 2 leaves for both plane orders; path: 1 leaf | holds | none |
| 1.2 `Allowed`, `partition_of_split` | unary root over cherry; n = 1 both conventions | vertices (3), 1+3 = 4; leaves (2), sum 2 = parent; one leaf: (1) and ∅ legal; one vertex: ∅ only | holds | none |
| 1.3 `addressDist`, `sampleLaw`, `representative_iso` | cherry; two branches | root mass 1/3 (vertices), 0 (leaves); distance across branches = depths + 2 | holds | none |
| 2.1 `graftLaw`, `graftLaw_perm` | two occurrences, shapes a, b at 1/2 each; empty list | aa, ab, bb: 1/4, 1/2, 1/4; empty list gives δ at leaf | holds | none |
| 2.2 `IsFamily.stem`, `no_sure_unary` | p₁ = 1/3; k = 0; pₙ = 1 | order k+1 with mass (2/3)3⁻ᵏ; k = 0 gives Tₙ = Tₙ; restriction = Σ_{m≥k}(1−p)pᵐ = pᵏ·(Jᵏ)⁎Tₙ | holds | none |
| 2.3 `IsFamily.joint`, `map_split` | cherry law, s = (2); s outside the support | both sides 0; with q{s} = 0 right side is 0·∞ = 0 in ℝ≥0∞ | holds | none |
| 3.1 `isHierarchy_iff`, `labelled_root`, `labelled_branch` | splits (2,2), (3,1), (n); unary root over cherry; n = 0 | q/3, q/4, q; unary: p₂·T₂(cherry) both sides; automorphism count cancels on both sides; n = 0 both sides false | holds | C02 |
| 3.2 `afterDeletion`, `samplingConsistent_iff` | (3,1); (1,1); (2,2) with (1,1,1) | 3/4 δ₍₂,₁₎ + 1/4 q₃; n = 1 gives q₁ = q₁; δ₍₂,₁₎ ≠ δ₍₁,₁,₁₎ | holds | none |
| 3.3 `tagProb`, `tag_markov`, `tag_absorbed_iff` | (3,1,1); q₁{(1)} = 1/3; i = 0; i ∉ A | p(5,1) = 2/5; hold 1/3, absorb 2/3; row sum = Σ_{s≠∅} q{s} + q{∅} = 1; null history 0 = 0·∞ | holds | none |
| 4.1 `bgwSplit`, `isFamily_bgw` | μ(0) = μ(2) = 1/2, 4 leaves; one leaf, μ(1) > 0; one vertex | (2,2): 1/5, (3,1): 4/5; a₁ = μ(0)/(1−μ(1)), q₁{∅} = 1−μ(1), q₁{(1)} = μ(1); vertices q₁{∅} = 1 | holds | C01 |
| 4.2 `betaWeight`, `samplingConsistent_betaSplit`, binary criterion | β = 0, n = 4; β = −1; general β | 2/3 and 1/3; w = 1/(k(n−k)); (a+1)w(a+1)+(b+1)w(a) = (n+2β+2)wₙ(a); sum gives (n+1)Z₍ₙ₊₁₎ − 2w₍ₙ₊₁₎(1) | holds | none |
| 4.3 `fordSplit`, `fordSplit_special` | n = 2, 4; α = 0, 1/2, 1 | p₂(1) = 1; P{2,2} = (1−α)/(3−α): 1/3, 1/5, 0; 2p₄(1)+p₄(2) = 1; α = 0 gives 1/(n−1); coefficient (n−1)(n+2−2α)/(n−α) | holds | none |
| 4.4 `cayleySplit`, `not_samplingConsistent_cayleyCuts` | n = 2, 3, 4, 5 | p₂(1) = 1; p₃ = 1/2, 1/2; p₄(2) = 1/4; P{3,2} = 9/25, P{4,1} = 16/25; after deletion 31/125 ≠ 1/4 | holds | none |
| 5.1 `cap`, `tendsto_profile_iff`, `tendsto_balls_iff` | (n,2) → (∞,2); {5} against {∞}; cap 0 | caps agree for n ≥ K; separated at K = 6; cap 0 of (n,2) is {0,0}, of (n) is {0} | holds | none |
| 5.2 `InfiniteLaw`, `existsUnique_infiniteLaw`, `infiniteLaw_joint` | Q = δ₍∞₎; Q = δ₍∞,∞₎; child of height h | ray; `fullBinary` satisfies the branch equation; child flagged ∞ exactly while r ≤ h, then its size | holds | none |
| 5.3 `localLimit_of_splitLimit`, `splitLimit_of_localLimit` | qₙ{(n)} = 1−1/n (leaves); two equal child balls; paths in leaf convention | limit is the ray; conditional mass p₁p₂, not 2p₁p₂; child reaching radius K has ≥ K vertices; paths refute the leaf converse | holds | none |
| 5.4 `splitLimit_iff_onePart`, `infiniteLaw_spine` | s = ∅; s = {0}; K above max part | atom (n) against (∞); both sides 0; the cap event equals the atom once mₙ − sum ≥ K | holds | none |
| 5.5 `betaProfile`, `betaProfile_limit`, `beta_fullBinary` | β = −3/2; β = −1; n = 4 bound | p₁ = 1/2, p₂ = 1/8; Σpₖ = 1 by telescoping; Zₙ = (2/n)H₍ₙ₋₁₎; bound 4(n−1)/(n−2) = 6 at n = 4 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | RungeKuttaOrderTheoryAndBSeries §2.3 | yes, on main | yes | first conjunct of `treeCount_values`: finitely many trees of each order |
| 1.1 | BienaymeGaltonWatsonTrees §§1.1–1.3 | yes, on main | yes | §1.2 equivalences with `OrderedTree` and `PlaneTree Unit`; §1.3 truncation |
| 1.3 | BienaymeGaltonWatsonTrees §2.3 | yes, on main | yes | `commonPrefixLength`, same body |
| 1.3 | ContinuumRandomTrees §3.1 | yes, on main | yes | `addressDist`, `scaledTreeClass` with the uniform vertex measure |
| 1.3 | GromovHausdorffProkhorov §5.3 | yes, on main | yes | `toRootedGHPSpace`, classes modulo root-preserving measured isometries; invariance is its §5.1 |
| 4.1 | BienaymeGaltonWatsonTrees §§3.4, 4.2 | yes, on main | yes | `bgwLaw_singleton` for any probability offspring law; `sizeConditionedLaw`, zero when the mass is zero |
| 4.4 | SpanningTreesAndShortestPaths §5.2 | yes, on main | yes | `card_isTree`, nonempty finite type, natural subtraction |
| 5.1 | BienaymeGaltonWatsonTrees §§1.3–1.4 | yes, on main | yes | `truncate`, `LocallyFiniteTree.tendsto_nhds_iff_truncate` |

- Source locators checked against the text: 24, in 5 sources (P 11, HM 5, H 3, HMPW 2, F 3); all agree with the statements as written.
- Library declarations opened at the pins: 22 (Mathlib: `Measure.infinitePi`, `infinitePi_cylinder`, `uniformOfFinset`, `ProbabilityMeasure.tendsto_measure_of_isClopen_of_tendsto`, `IsPiSystem.tendsto_probabilityMeasure_of_tendsto_of_mem`, `ProbabilityMeasure.tendsto_iff_forall_integral_tendsto`, `Real.Gamma_pos_of_pos`, `Real.Gamma_add_one`, `Real.tendsto_sum_range_one_div_nat_succ_atTop`, `tendsto_tsum_of_dominated_convergence`, `SimpleGraph.IsTree.card_edgeFinset`, `SimpleGraph.fromEdgeSet`, `Finset.orderEmbOfFin`; Tau Ceti: `ButcherTree.out`, `mk_out`, `node`, `children`, `mk_node`, `children_node`, `node_children`, `order_node`, `PlaneTree.rec'`, and the files `Tree/Plane/Address.lean`, `Tree/LocallyFinite.lean`). No Tau Ceti declaration states a target of this roadmap.
- Cross-roadmap citations resolved: 8 (table above), all on main; the dependency check printed `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 44 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a scratch copy: none of the 44 statements closes. Elaborated types of the 114 declarations compared with the README statements: no binder lost, nothing changed.
- Headline theorems, all stated in Lean: `Valid.exists_family`, `IsFamily.unique`, `samplingConsistent_iff`, `tag_markov`, `isFamily_bgw`, `samplingConsistent_betaSplit`, `samplingConsistent_fordGrowth`, `isFamily_cayleyCuts`, `not_samplingConsistent_cayleyCuts`, `existsUnique_infiniteLaw`, `localLimit_of_splitLimit`, `splitLimit_of_localLimit`, `infiniteLaw_spine`, `betaProfile_limit`, `beta_fullBinary`. The docstring names none as not statable, correctly.
- Downstream use: Pagnard's local limit theorem (from the Summary), 5 clauses: family on A → §2.2 `IsFamily`; admissible limit profile → §5.2 `AdmissibleProfile`; infinite law → §5.2 `InfiniteLaw`; weak convergence of splits → §5.1 `SplitLimit`; local convergence → §5.1 `LocalLimit`.
- Downstream use: the deletion criterion (from the Summary), 4 clauses: leaf family on all sizes → §2.2; no unary split → hypothesis `hu`; consistency → §3.2 `SamplingConsistent` over §3.1 `labelled`; deletion equation → §3.2 `deletedSplit`.
- Downstream use: the reduced trees used in HM §4.2, Proposition 30 (from Downstream consumers), 3 clauses: labelled tree with lengths → §3.1 `clusters`; restriction to a sample → §3.1 `spanLabels`; branching at the first separation → §3.1 `labelled_root`, `labelled_branch`.

Overlap check: read the scope of BienaymeGaltonWatsonTrees, CondensationInRandomTrees, BranchingRandomWalks and GrowthFragmentations, and searched ContinuumRandomTrees, StableLevyTrees and PlanarMaps for the shared objects; the plane BGW law conditioned on its number of leaves is owned by CondensationInRandomTrees §6.1 (C01), its unordered image by this roadmap; nothing else shared. No open pull request changes this folder or drops an id it cites.

Source independence: 16 passages compared with 5 sources, none shared; largest share P, 14 of 32 locators; contents compared with P: independent (Layer 3 has no counterpart there, the examples precede the limit theorem here and follow it there, and P's §§3–4 on scaling limits are outside the roadmap).

Research link: Layer 5 states the local limit criterion of Pagnard (2016), its Theorem 2.5 and Proposition 2.7, applied to Aldous's β-splitting model; Layers 2–3 are the finite framework of Haas–Miermont (2012) and Haas–Miermont–Pitman–Winkel (2008), with Ford's (2005) α-model; rests on the README's sources, each read at its locators.

## Not verifiable

- The published versions of P and H: the README cites the arXiv versions (v1 of each), which were read; their numbering was not compared with the journal and proceedings versions.
- The statement line of P, Theorem 2.5 is partly lost in the OCR of the arXiv file (P line 325); the hypotheses were read from the paragraph before it (P line 321) and from its proof (P lines 333–351).
- The external Lean repository linked under "Related Lean work" was not opened; what the README says of its two declarations was not checked.

Automatic checks set aside as false positives: five code-font names reported as found nowhere, of which two belong to the external repository cited under "Related Lean work", two are declarations of the suppliers' own `Suggested.lean` files (the counting theorem of RungeKuttaOrderTheoryAndBSeries §2.3 and the truncation criterion of BienaymeGaltonWatsonTrees §1.4), and one is the name of a Tau Ceti module; two same-name library leads (`Tree`, `Split`) that are unrelated Mathlib objects.

## Source issues

- **Gap** in P at §2.2.1, p. 7: the source says each leaf-indexed first-split law lives on partitions of n and gives the one-part partition mass below one, also at n = 1, where that set has one element; it should be that the partitions of 1 include an empty partition carrying the stopping mass, as in HM §1.2, p. 7; affects nothing.

## For the human reviewers

- Licence: the README (line 922) links the pull request author's own public Lean repository, "Random Trees in Lean", as related work. `Suggested.lean` was not compared with it and its licence was not read.
- Scope: one of the five sources, F (Ford, arXiv:math/0511246v1), is an arXiv report; its Lemma 27 and Propositions 41–42 carry §4.3 and the binary criterion of §4.2. The split formula also appears in H §2.3, Example 4 and P §5.3.3.
