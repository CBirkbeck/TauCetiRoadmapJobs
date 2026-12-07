# Review of PlanarMaps (pull request #4345 at afe2560)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason, and it is about ownership, not about the mathematics: the oriented dart carrier `CombinatorialMap` and its map `toPermutationTriple` are declared both here and in the open surface-topology roadmap, and the README says the two roadmaps "share" them, so the object has no single owner. No false statement was found: every Check and worked example I recomputed agrees with its theorem, the Lean file elaborates with `sorry` as its only warning, and the sampled locators that could be read are correct. There are three small corrections and four format notes, none blocking; the human reviewers are asked to look at the reuse of the author's own Lean library and at sources that are lecture notes or slides.

## R01 (P2) — The oriented dart carrier and its map to permutation triples have two owners, this roadmap and the open surface-topology roadmap

Two roadmaps that each plan `CombinatorialMap D` and `CombinatorialMap.toPermutationTriple` leave an implementer not knowing which statement is the library's, and whichever merges second restates the first. The Scope section first says that this roadmap owns "the equivalence from oriented maps on arbitrary finite dart types to map triples", and then, in the paragraph on related roadmaps (line 1867), "PlanarMaps and SurfaceTopology Layer 2 share the oriented dart carrier and its map to permutation triples." The pull request's description repeats the sentence.

The overlap is real. The open pull request #271 (PlanarTopology, SurfaceTopology) has, in `TauCetiRoadmap/SurfaceTopology/README.md` Layer 2, line 425, `structure CombinatorialMap (D : Type*) [Fintype D] [DecidableEq D]` with the same four fields `σ`, `α`, `α_involutive`, `α_free`, and at line 461 `def CombinatorialMap.toPermutationTriple (M : CombinatorialMap D) (e : D ≃ Fin n) : PermutationTriple n`; `Suggested.lean` here declares the same structure (line 88) and the same map (line 197). Neither text cites the other for them. The surface-topology roadmaps may not be named as suppliers in this project, so the carrier cannot be handed to them.

The smallest change: replace the "share" sentence by a statement of ownership, for example "The oriented dart carrier `CombinatorialMap` and its map `toPermutationTriple` to permutation triples are this roadmap's (1.1); a presentation of surfaces by generalized maps converts to and from this carrier and cites 1.1 for it", and, in the same paragraph and in the Summary, describe the topological side (drawings, Heffter–Edmonds–Ringel, planarity of graphs) as outside this roadmap rather than as belonging to those two roadmaps. No statement of Layers 1–4 changes.

## C01 — The conditional product law of the label increments is stated for an arbitrary bijection, so the quadrangulation plays no part in it

`map_cond_uniformOn_quadrangulation_increments` (4.5) takes any equivalence `f : LabelledTree n × Bool ≃ PointedRootedClass …` with no hypothesis that `f` is the Cori–Vauquelin–Schaeffer map. The pushforward of a uniform law by any bijection is uniform, so the statement holds for every `f` and is a statement about uniform labelled trees (it follows from `exists_labelling_equiv_increments`); the README's "given the CVS tree" is not what the Lean says. The same holds, harmlessly, for the labelling equivalence `g` of `cond_boltzmannLawOfEdges_eq_map_uniformOn_bridgeLabelling`, which the README describes as "the labelling equivalence of 2.6".

Either state the increments theorem on `uniformOn (Set.univ : Set (LabelledTree n))` directly, or name the specification already written inside `exists_cvs_equiv` as a predicate (as `IsBDGEquiv` does for 2.5) and assume it of `f`.

## C02 — Five of the six proved theorems of `Suggested.lean` ask an implementer for nothing

`isLink_edgeOf` is `⟨d, rfl, rfl, rfl⟩`, the definition of `multigraph` unfolded; `IsConnected.eulerChar_le_two` is the pair of the two Tau Ceti theorems the README says are "not proved again"; `natCard_bridgeLabelling_jsWhite` is two lines from two other targets; `isLoopAt_edgeOf_iff` and `graph_adj_iff` are short comparisons with the definitions. (`edgeOf_eq_iff` is used by the fields of `multigraph` and has to stay.) If they are kept as sanity checks that the definitions say what is meant, say so in their docstrings; otherwise the README statements suffice. None of the 68 `sorry` targets closes with `rfl`, `simp`, `constructor <;> simp` or `infer_instance`.

## C03 — The Check of 4.2 on quadrangulations at `a = 1/12` sets "`q₀ = 0`", a weight the roadmap never uses and that the citation just above takes to be `1`

In the first Check of 4.2 (line 1380), "`q₀ = 0` and `p₀ = p₂ = 1/2`": `jsWeight q 0 = 1` whatever `q 0` is, and the paragraph defining `jsOffspringLaw` cites Mz18 "with its convention `q₀ = 1`". A reader computing `p₀` from `q₀` gets `0`. "The other `qₖ = 0`, so `p₀ = p₂ = 1/2`" is presumably what is meant.

## N01 — `Suggested.lean` imports another roadmap's module

Line 4 imports `TauCetiRoadmap.BienaymeGaltonWatsonTrees.Suggested`. The form rule allows only `Mathlib` and `TauCeti.*` modules. Thirteen roadmaps on main do the same (the supplier itself imports two), and without the import nothing in Layers 2–4 is statable, so this is recorded and left to the maintainers.

## N02 — "In the prototype" in 2.4 does not say what it refers to

Line 671: "In the prototype `e' = φᵏ e` …". Say "In the Lean statement" or name `closureMap_tree_dist_le_contour_min`.

## N03 — Two data definitions are written as programs

`blossomPairs` is a `do` block with `let mut` and a `for` loop, and `triangulationOpening` is built in a tactic block. Both are the objects of `triangulationOpening_spec`, so every proof about them goes through the desugared loop. A structural recursion on the word (or Mathlib's `DyckWord`, which 4.7 already uses, for the matching) and a term-mode `Nat.iterate` would state the same objects.

## N04 — The Lean file is far larger than its headlines need

111 definitions and 74 theorems in 1728 lines; the acceptance test is meant to carry the headline theorems and the few definitions that make them statable. The fine specifications of 3.5 and 4.7 (`IsRootDeletionPiece`, `IsSliceProjection`, `IsPointedSliceGluing`, `sliceGeodesic`) are where a later change of convention is likeliest to cost; the README already carries them in prose.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.1 cells, `toPermutationTriple_spec` | figure eight `σ=(0 1 2 3)`, `α=(0 1)(2 3)` | `φ=(0 2)`, `V,E,F=1,2,3`; `(ασ)⁻¹=(1 3)`; face `{0,2}` ↔ `σinf`-cycle `{1,3}` | agrees |
| 1.2 Euler, planarity | torus `σ=(0 2 1 3)`; edge ⊔ torus on `Fin 6` | `φ=(0 3 1 2)`, `χ=0`; `φ=(0 1)(2 5 3 4)`, `χ=3−3+2=2`, not connected | agrees |
| 1.3 counting | `n=1,2` | `2·1!=2`; `9·3!=54`, `54/4!` not integral | agrees |
| 1.4 dual, mirror | figure eight | dual face perm `φα=σ`; mirror face perm `(1 3)`, degree at `0` is `1` = degree of face of `α0` | agrees |
| 1.5 bipartite iff even faces; boundary counts | loop; `(m,p)=(3,0),(2,0),(1,0)`; two triangles | loop: faces `1,1`, not bipartite; `E=2m+3p−3=3,1,−1`; two triangles `E=6≠12` | agrees |
| 1.6 bridge ⇔ dual loop | single edge, digon, torus | edge: dual loop, cut; digon faces `(0 3),(1 2)`: no dual loop, no cut; torus: dual loops, no cut (planarity needed) | agrees |
| 1.7 contour map | `n=1,2` | `α=φ=(0 1)`, `σ=1`; `catalan 2=2` | agrees |
| 2.2 closure rotation (Lean `closureRotation`) | cherry labels `1,1`; cherry `−1,−1`; star `1,3,0,2` | root rotation `(3F 0T 1F 2T)`; faces `(0T 1T 3F 2F)`, `(0F 2T 3T 1F)`; arcs `1→0`, `3→2` cross | agrees |
| 2.3 CVS | `n=1,2` | `2·3·1=6=3·2`; `2·9·2=36=4·9` | agrees |
| 2.4 distances and two bounds | root `0`, leaves `1,1,−1` | `d(v*,·)=2,3,3,1`; `d(leaf₁,leaf₂)=2`; cactus `2`; contour bounds `4` and `6` | agrees |
| 2.5 BDG closure, root face | mobile `node [leaf, node [leaf]]`, labels `0` | rotation `(0T 2T)(4T)(0F 4F 2F)`; faces `(0F 2T)` deg `2`, `(0T 4F 4T 2F)` deg `4`; `3−3+2=2` | agrees |
| 2.6 `jsWhite`, bridge labels | path, cherry, `node [leaf, node [leaf]]`; `N(2),N(3)` | cherry; path; `node [node [leaf, leaf]]`, DFS labels `(0,0,ℓ(w),0)` = white contour labels; `3`, `10` | agrees |
| 3.1 Tutte's quadrangulation | general `d`; dual | `φ_Q²(d,T)=(σφ⁻¹d,T)`, `σφ⁻¹=σασ⁻¹` free involution, so degree `4`; `Q(dual)` = mirror of `Q` with ends exchanged | agrees |
| 3.2 Tutte, `positiveLabelCount_rec` | `n=1..5`; `i=1,2,3`, `n=1,2` | `2,9,54,378,2916`; `a_i(1)=2,3,3`; `a_i(2)=9,17,18` | agrees |
| 3.3 prescribed degrees, rerooting | `n₂=n`; `n₁=N`; `(n₁,n₂)=(1,1)`; `n₃=1`; `n₃=2` | Tutte again; `1`; `6`, split `2+4`; `5`; `100` | agrees |
| 3.4 Krikun (Lean form with `0!!`) | `(m,p)=(3,0),(4,0),(5,0),(2,0),(2,1),(1,1),(1,2)`; recursion at `(n,m)=(3,3),(4,2)` | `C=1,2,5,1,3,1,4`; recursion gives `1` and `1+2=3`; K Theorem 1 at `r=0`, `k=p−1` gives the same form | agrees |
| 3.5 root-edge deletion, perimeter polynomial | `n=0,1`; Lean `DiskDeletion 0 p` | `A₁=u+u²`, `A₂=2u+2u²+3u³+2u⁴` (sum `9`); `p=1` split only, `p=0` merge `k=0` only | agrees |
| 3.6 opening word (Lean `triangulationOpening`) | triangle; tetrahedron (rotations written out) | `+ D D − U U`, pairs `(1,5),(2,4),(0,3)`; `+ D + + U D − D − − U U`, tree `AX,AB,BC`, stems matched `3↔6, 2↔8, 0↔9` | agrees |
| 4.1 admissibility, totals | `q₂=a`; `q₁` only; `q≡0`; `q≡1` | `Z=2` at `1/12`, `3/2` at `2/27`; `Z=1/(1−q₁)`; `Z=1`, total `0`; `Z=∞`, one-edge classes `2`, mass `1/2` each | agrees |
| 4.2 offspring law, `map_boltzmannLaw` | general | `Σpₖ=1/Z+(Z−1)/Z=1`; `P(t)=w(t)Z^{(n−1)−n}`; both sides `w(t′)/(Z−1)`; zero normalizer: both sides the zero measure | agrees |
| 4.3 two-type weight | general; `Z=3/2` | product `Π_white Z⁻¹ · Π_black pₖ` = BGW probability; `μ₀(0)=2/3` | agrees |
| 4.4 conditionings, mirror-reverse | `q₁=1/4,q₂=1/24`; mobile of 2.5 | `Z=2`, `p=(1/2,1/4,1/4)`, total `2/3`, `P(j)=3·4^{−j}`; mirror faces `(0T 2F)`, `(0F 2T 4F 4T)`; root-face degree `4` kept | agrees |
| 4.5 uniform quadrangulations | `n=1,2` | `6` classes; trees `1/2,1/2` (Poisson `2/3,1/3`) | agrees; see C01 |
| 4.6 disk equation | `q=0`; `ℓ=1` at first order | `1,1,2,5`; `W₁=1+q₂W₂=1+2t` | agrees |
| 4.7 slices | first order in `t`; `i=n=1` and `i=1,n=2`; `α=(0 1)(2 3)(4 5)`, `σ=(0 2)(1 4 3)` | `R₁=1+2t`, `R₂=1+3t`, `W₂`: `4+5=9`; slices `3` = descending classes `3`; outer walk `(0 4 5 3)`, digon `(1 2)`, scan picks `1` | agrees |
| `geodesicSlice_empty_spec` | a slice with `i` edges, `i≥2` | one-face map is the path; `v₁=v_{2i−1}`, so the sides meet off the apex | agrees |
| Ownership of `CombinatorialMap` | this file line 88; surface-topology README lines 425, 461 | same four fields, same signature of `toPermutationTriple` | R01 |

Downstream use: Tutte's formula `tutte_planarMaps`, 4 clauses: `n ≥ 1` → hypothesis; rooted classes on `Fin (2n)` → 1.3 `RootedClass`; planar → 1.2 `IsPlanar` (Tau Ceti `PermutationTriple.IsConnected`, `eulerChar`); `catalan` → Mathlib.

Downstream use: CVS with distances (`exists_cvs_equiv`, `closureMap_tree_dist`), 6 clauses: labelled trees → 2.1 on BienaymeGaltonWatsonTrees 1.1 `PlaneTree`; contour map → 1.7 on BienaymeGaltonWatsonTrees 2.3 `contourAddresses`; closure → 2.2; pointed classes → 1.3; quadrangulation → 1.5; distance → 1.6 on Mathlib `SimpleGraph.dist`.

Downstream use: the tree of a Boltzmann map is a conditioned BGW tree (`map_boltzmannLaw`), 7 clauses: weights and admissibility → 4.1; (W) → hypothesis `hq2`; BDG bijections → 2.5 `IsBDGEquiv`; `jsWhite` → 2.6; `boltzmannLaw` → 4.1; `bgwLaw`, `toLocallyFinite` → BienaymeGaltonWatsonTrees 3.1, 1.3; conditioning → Mathlib `ProbabilityTheory.cond`.

- Source locators checked against the text: about 60, in LGM, CS, JS, MM, Mz17, K, Bouttier–Guitter, Guitter, Chapuy, C and SF; all correct.
- Library declarations opened at the pins: 22 in Tau Ceti (`Combinatorics/PermutationTriple/Basic.lean`, `…/EulerCharacteristic.lean`, `GroupTheory/Perm/OrbitCount/Basic.lean`, `Combinatorics/Graph/Orientation/Basic.lean`, `…/Indegree.lean`, `…/Hakimi.lean`), 4 in Mathlib (`Graph.IsEdgeCut`, `Graph.restrict`, `Graph.Simple`, `geometricMeasure`).
- Cross-roadmap citations resolved on main: BienaymeGaltonWatsonTrees 1.1, 1.3, 2.1–2.3, 2.5, 2.6, 3.1, 3.3, 3.4, 4.1–4.4 (18 declarations); PopulationDynamics 1.1, 1.4; GeometricTopology 4.14 (also kept at the head of its open revision); BelyiMaps 0.1–0.6; Foams 2.4; KhovanovHomology 1.6.
- Dependency check: `depcheck: 51 roadmaps, 248 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration of `Suggested.lean`: exit 0, 68 `sorry` warnings, nothing else; no `set_option`, no sorried data. One-tactic probe on the 68 targets: none closes.
- The pull request's title and description were read against the head: the counts (111 definitions, 3 instances, 74 theorems, 6 proved) and the supplier statements hold; the only sentence to change is the "share" sentence of R01.
- GeometricTopology's `Suggested.lean` on main has no declaration for the contour code of 4.14, as the module docstring says, so the opening–contour identification is rightly README-only.

Overlap check: read ContinuumRandomTrees and SurfaceTopology (open), BienaymeGaltonWatsonTrees and BranchingProcessesAndRandomGraphs (main); plane trees and their laws are BienaymeGaltonWatsonTrees' and cited; `CombinatorialMap` and `toPermutationTriple` are declared both here and in SurfaceTopology Layer 2 with no single owner (R01); nothing shared with the other two.

Source independence: 8 passages compared with 6 sources (LGM §5.4.1 and proof of Proposition 5.9, JS (2.5)–(2.6), MM p. 5, K §2.1, Chapuy Theorem 6, CS §3.1, Bouttier–Guitter Appendix A), none shared beyond six consecutive words of forced wording; largest share LGM, 23 of about 125 locators; contents compared with LGM (eight sections: trees, real trees, snake, maps, convergence, Brownian map, homeomorphism): independent.

Research link: Layers 2 and 4 are the tree codings and laws on which the scaling limits of random maps are proved (Le Gall–Miermont 2012; Marckert–Miermont 2007; Janson–Stefánsson 2015; Marzouk 2018); 3.5 and 4.6 are the peeling step of Curien's notes; README Downstream consumers and LGM §§5–7.

## Not verifiable

- Mz18 (arXiv:1803.07899) and KM (arXiv:2101.01682): the sources service timed out on both, four attempts each; the locators of 2.6, 4.2 and 4.4 into them were not read.
- T and TO (Tutte 1963 and 1979, Canad. J. Math.): the DOI resolves to a publisher page the service does not classify; locators of 1.1, 3.1, 3.2 and 3.5 into them were not read.
- Schaeffer's handbook chapter (eqs. (1.9), (1.11); 3.3, 3.5): the service did not accept the URL as an author's page.
- Fusy's lectures and article, Albenque's slides, Felsner (3.2, 3.6, 4.7): not fetched; the statements they support in the sample were checked by computation only.

Automatic checks set aside as false positives: four names in code font that were reported as declared nowhere in the Lean file (`eulerChar_le_two_mul_card_monodromyOrbits`, `eulerChar_one`, `eulerChar_smul`, `isConnected_smul_iff`) are Tau Ceti declarations cited as suppliers, each found in the pinned library; the names of the author's own external library in the Prior work table, reported as found in no pinned source, are citations of that library and not claims about the pins.

## Source issues

- **Misprint** in JS at (A.17), p. 34: the source says the geometric number of black children has law Ge(p₀) = Ge(1 − Z⁻¹); it should be Ge(p₀) with p₀ = Z⁻¹, mass (1 − Z⁻¹)ⁱ Z⁻¹ as on p. 33; affects nothing.
- **Misprint** in JS at (2.1), p. 6: the source lets the index run over 0 ≤ j ≤ k with u_k = u₀; it should run over 0 ≤ j ≤ k − 1; affects nothing.
- **Misprint** in LGM at the proof of Proposition 5.9(ii), p. 36: the source calls the two consecutive vertices of the geodesic u and v, the names of its endpoints; it should say the contour visits w between visits of those two vertices; affects nothing.

## For the human reviewers

- Licence: several definitions of `Suggested.lean` (`facePerm`, `Vertex`, `Face`, `IsBipartite`, `jsWeight`, `jsChain`) use the formulas of random-trees-lean (GitHub, tag v1.0.1, Apache-2.0, the author's own library), as the README's Prior work section states.
- Licence: `CombinatorialMap` here and in the open pull request #271 (`TauCetiRoadmap/SurfaceTopology/README.md`, line 425) agree in name and field names; both resemble the structure of the closed Mathlib pull request the README's Conventions describe.
- Licence: sources read from authors' pages are unpublished notes or slides (SF, C, Chapuy, Fusy's lectures, Albenque's slides); the headline theorems also have published sources (LGM, CS, BDG, MM, JS, K, Bouttier–Guitter).
- Not tested: the locators into Mz18, KM, T and TO (24 of about 125) could not be read against the text.
