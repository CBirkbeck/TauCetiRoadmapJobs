# Review of PlanarMaps (pull request #4345 at 04fcc80)

**Verdict:** accepted

**Summary.** Accepted: no false statement, missing hypothesis or unsound dependency was found, and the one finding of the previous review (two owners for the oriented dart carrier) is repaired by a statement of ownership. Every Check and worked example I recomputed agrees with its theorem; the Lean closure rotation, simulated on 400 random labelled trees and 400 random mobiles, produces the quadrangulations, bipartite maps, distances, root face and label sequences that 2.2–2.6 state; the Lean file elaborates with `sorry` as its only warning. There are two small corrections and four format notes, none blocking. The human reviewers are asked about the reuse of the author's own Lean library, the second declaration of the carrier in the open surface-topology pull request, and four sources whose text could not be read.

## C01 — The README names two roadmaps that are not on main and says what one of them "can cite"

A reader of main who follows "SurfaceTopology Layer 2 can cite PlanarMaps 1.1 for the carrier and the map to permutation triples, and keep its conversions to and from generalized maps" (Scope and ownership, line 1884) finds no such roadmap: PlanarTopology and SurfaceTopology exist only in an open pull request, and the project does not accept either as a supplier. The sentence also plans the content of another roadmap, which this one cannot do. The names occur again in the Summary (line 82) and in the heading of the bullet (line 1877).

The mathematics of the paragraph is right and should stay: the topological side is outside this roadmap, the carrier and its map to triples are owned here, and the conversion from a generalized map needs a closed surface with a chosen orientation. The smallest change is to say it by subject, as 1.1 already does ("presentations of surfaces by generalized maps"): for example "A presentation of surfaces by generalized maps converts to and from this carrier and cites 1.1 for it", with the two names removed in the three places.

## C02 — Invariance is proved for `relabel` only, while every class-level statement goes through `transport`

In 1.3 the first bullet proves that relabelling preserves `V`, `E`, `F`, degrees, connectedness and genus, and 1.6 that it preserves distances. The closures of 2.3 and 2.5 and the isomorphism of 3.6 are carried to `Fin (2n)` or `Fin (4n)` by `transport e` along a bijection of dart types (lines 303, 585, 621, 764, 1235), and no item says that `transport e` preserves anything. The specification `IsCVSEquiv` asks for a planar quadrangulation `Q` with `Q = (closureMap …).transport e`, and reading `closureMap_tree_dist` on the class `f (x, ε)` needs distances to survive the transport; an implementer has to supply both without a target to point at.

Nothing is false: `transport e` is the same conjugation. One clause suffices, for example in the first bullet of 1.3: "relabelling, and likewise `transport e` with the bijections of cells induced by `e`, preserves `V`, `E`, `F`, degrees, connectedness, genus, planarity, bipartiteness and (1.6) distances".

## N01 — `Suggested.lean` imports another roadmap's module

Line 4 imports `TauCetiRoadmap.BienaymeGaltonWatsonTrees.Suggested`; the form rule allows `Mathlib` and `TauCeti.*` only. The supplier on main does the same with two roadmaps, and nothing in Layers 2–4 is statable without `PlaneTree`, so this is recorded for the maintainers, as in the previous round.

## N02 — Tau Ceti lemma names appear without their namespace in the prose of 1.1–1.3

`eulerChar_smul`, `isConnected_smul_iff`, `eulerChar_le_two_mul_card_monodromyOrbits`, `eulerChar_one` (and `IsConnected.eulerChar_le_two`, which is also the short name of this roadmap's own theorem) are written bare in the bullets; the `*Needs:*` lines below give the full `TauCeti.PermutationTriple.…` names. Using the full name at first mention would let a search find them.

## N03 — The successor rule of 2.2 is on p. 8 of Mz17, not p. 7

"Mz17, §2.3, p. 7" (line 560): §2.3 begins on p. 7 and the rule `j = min{k > i : …}` is on p. 8 (Mz17 line 440). "pp. 7–8", as 2.5 writes, is right.

## N04 — The Lean file is still much larger than its headlines need

113 definitions and 74 theorems in 1761 lines. The fine specifications of 3.5 and 4.7 (`IsRootDeletionPiece`, `IsSliceProjection`, `IsPointedSliceGluing`, `sliceGeodesic`) and the loop-written `blossomPairs` are where a later change of convention costs most; the README carries them in prose already.

## Verified sound

Previous findings at this head. R01 (two owners of `CombinatorialMap` and `toPermutationTriple`): repaired; "This roadmap owns the oriented dart carrier `CombinatorialMap`, its map `toPermutationTriple` …" (Scope) and the "share" sentence is gone (see C01 for the wording that remains). C01 (increment law for an arbitrary bijection): repaired; `map_cond_uniformOn_quadrangulation_increments` now assumes `IsCVSEquiv hn f`, and the bridge-labelling law assumes `IsJSLabellingEquiv t g`. C02 (five proved theorems): repaired; each docstring now says it is a sanity check. C03 ("`q₀ = 0`"): repaired; the Check of 4.2 reads "`q₂ = 1/12` and all other weights of positive index are zero". N02 ("prototype"): repaired. N01, N03, N04: unchanged, kept above as N01 and N04.

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.1 cells, `toPermutationTriple_spec` | figure eight `σ=(0 1 2 3)`, `α=(0 1)(2 3)`; digon | `φ=(0 2)`, `V,E,F=1,2,3`; `(ασ)⁻¹=(1 3)`, face `{0,2}` ↔ `{α0,α2}`; digon faces `(0 3)`, `(1 2)` | agrees |
| 1.2 Euler characteristic, planarity | torus `σ=(0 2 1 3)`; edge ⊔ torus on `Fin 6`; Tau Ceti `eulerChar` | `φ=(0 3 1 2)`, `χ=0`; `φ=(0 1)(2 5 3 4)`, `χ=3−3+2=2`, disconnected; `χ=V+E+F−2E` | agrees |
| 1.3 counting; rigidity | all maps on `Fin 2, 4, 6` (brute force) | labelled planar `2, 54, 6480`; rooted `2, 9, 54`; `54/4!` not integral | agrees; C02 |
| 1.4 dual, mirror | figure eight; quadrilateral split along `AC` | mirror `φ'=(1 3)`, degree at `0` is `1` = degree of face of `α0`; mirror faces `(AB BC CA)`, `(BA AD DC CB)` | agrees |
| 1.5 bipartite iff even faces; boundary counts | all planar maps with ≤ 3 edges; `(m,p)=(3,0),(2,0)`; two triangles | equivalence holds on all `6536` maps; `E=3,1`; two triangles `E=6≠12` | agrees |
| 1.6 distance, bridge criterion | single edge, digon, torus; `Graph.IsEdgeCut` at the pin | edge: dual loop and cut; digon: neither; torus: dual loops, no cut; `IsEdgeCut F ↔ ∃ S, edgeCut S = F` | agrees |
| 2.1 labelled trees | `n=0,1,2` | `1, 3, 18 = 3ⁿ·catalan n`; well-labelled `1, 2, 9` | agrees |
| 2.2 successor closure (Lean `closureRotation`) | cherry `(1,1)`, cherry `(−1,−1)`, star `1,3,0,2`, 400 random trees `n ≤ 7` | root rotation `(0T 1F 2T 3F)`; faces `(0T 1T 3F 2F)`, `(0F 2T 3T 1F)`; arcs cross; always bijective, `n` faces of degree 4 | agrees |
| 2.3 CVS, `IsCVSEquiv` | `n=1,2`; LGM sign convention | `2·3·1=6=3·2`; `2·9·2=36=4·9`; `ε=1` roots from `s(e₀)` to `e₀` in both | agrees |
| 2.4 distances, two bounds | root `0`, leaves `1,1,−1`; 400 random trees, all pairs of corners | `d=2`, cactus `2`, contour `4` and `6`; `d(v*,·)=ℓ−min+1` and both inequalities hold in every case | agrees |
| 2.5 BDG closure, root face | mobile `node [leaf, node [leaf]]`; 400 random mobiles | rotation `(0T 2T)(4T)(0F 4F 2F)`, faces of degree `2`, `4`; `V=#white+1`, face degrees `2·deg`, root face `2·deg b₁` always | agrees |
| 2.6 `jsWhite`, `IsJSLabellingEquiv` | all trees with ≤ 7 edges; 400 random labelled mobiles | bijective on `1,1,2,5,14,42,132,429` trees with the degree statistics; DFS labels = white contour labels; image is a bridge labelling | agrees |
| 3.1 Tutte's quadrangulation | general dart; `n=1` | `φ_Q²(d,T)=(σφ⁻¹d,T)`, `σφ⁻¹=σασ⁻¹` free involution, degree 4; `χ_Q=V+F−2E+E` | agrees |
| 3.2 Tutte; `positiveLabelCount_rec` | `n=1..5`; `i=1..4`, `n ≤ 3` | `2,9,54,378,2916`; `aᵢ(1)=2,3,3,3`; `aᵢ(2)=9,17,18,18`; `a₁(3)=54` | agrees |
| 3.3 prescribed degrees, rerooting | `n₂=3`; `n₁=4`; `(n₁,n₂)=(1,1)` brute force; `n₃=1,2` | `54`; `1`; `6` split `2+4`; `5`; `100` | agrees |
| 3.4 Krikun (Lean form) | `(m,p)=(3,0),(4,0),(5,0),(2,0),(2,1),(1,1),(1,2)`; brute force at four; recursion for `n ≤ 25`, `m ≤ 13` | `1,2,5,1,3,1,4`; brute force `1,1,1,3`; recursion: 0 mismatches; K Theorem 1 at `r=0`, `k=p−1` same form | agrees |
| 3.5 root-edge deletion, perimeter polynomial | `n=1,2,3` brute force; `DiskDeletion 0 0`, `0 1` | `A₁=u+u²`, `A₂=2u+2u²+3u³+2u⁴`, `A₃=9,9,11,10,10,5` from recurrence and from enumeration; one element each | agrees |
| 3.6 minimal 3-orientation, opening | triangle (traversal by hand); octahedron; Tau Ceti Hakimi statement | `+ D D − U U`; two 3-orientations; criterion `Σd=#E ∧ #internal(S) ≤ Σ_S d`, i.e. `≤ 3i` | agrees |
| 4.1 weights, totals | `q₂=a`; `q₁` only; `q≡1`, `n=1,2,3` brute force | `Z=2`, `3/2`; `Z=1/(1−q₁)`; pointed bipartite classes `2, 8, 40 = 2Zₙ₊₁` | agrees |
| 4.2 offspring law, `map_boltzmannLaw` | general | `Σpₖ=g(Z)/Z=1`; `P(t)=w(t)/Z`; both sides `w(t)/(Z−1)`; `g'(Z)=1 ⇔ Z²f'(Z)=1` | agrees |
| 4.3 two-type law | general; `Z=2`, `Z=3/2`; Mathlib `geometricMeasure` | `Π_white Z⁻¹(1−Z⁻¹)^k · Π_black p_{k+1}/(1−p₀) = p₀^{#white} Π p_{k+1}`; `μ₀(0)=2/3`; mass `(1−p)ⁿp` | agrees |
| 4.4 conditionings, mirror-reverse | `q₁=1/4, q₂=1/24`; `mirrorReverse` algebra | `Z=2`, `p=(1/2,1/4,1/4)`, total `2/3`, `P(j)=3·4^{−j}`; ends exchanged, root-face degree kept, `ι²=id` | agrees |
| 4.5 uniform quadrangulations | `n=1,2` | `6` classes; trees `1/2, 1/2`; increments `1/3` each | agrees |
| 4.6 disk equation | `q=0`; first order in `t=q₂` | `1,1,2,5`; `W₁=1+2t`, `W₂=2+9t` | agrees |
| 4.7 slices | first order; `α=(0 1)(2 3)(4 5)`, `σ=(0 2)(1 4 3)`; path of two edges | `R₁=1+2t`, `R₂=1+3t`, `R₁²+R₂R₁=2+9t` as in 4.6; walk `(0 4 5 3)`, scan picks `1`; `a₁(1)=2`, `a₂(1)=3` | agrees |
| Ownership of `CombinatorialMap` | this roadmap's Scope; open pull request #271, `TauCetiRoadmap/SurfaceTopology/README.md` lines 425, 461 | owned here with reason; same structure still declared there without a citation | C01; human reviewers |

Downstream use: Tutte's formula (`tutte_planarMaps`; Summary), 4 clauses: `n ≥ 1` → hypothesis; rooted classes on `Fin (2n)` → 1.3; planar → 1.2 on Tau Ceti `IsConnected`, `eulerChar`; `catalan` → Mathlib.

Downstream use: the distance profile of the CVS quadrangulation of a uniform labelled tree (Downstream consumers, metric scaling limits), 6 clauses: labelled tree → 2.1; bijection → 2.3 `IsCVSEquiv`; class representative and marked vertex → 1.3; distance → 1.6; label formula → 2.4 `closureMap_tree_dist`, through `transport` (C02); uniform law → 4.5. A trial statement of the profile on `Quot.out (f (x, ε))`, written against the built module, elaborated with no further hypothesis.

Downstream use: the tree of a Boltzmann map is a conditioned BGW tree (`map_boltzmannLaw`; Summary), 7 clauses: weights, admissibility → 4.1; (W) → hypothesis; BDG bijections → 2.5 `IsBDGEquiv`; `jsWhite` → 2.6; `boltzmannLaw` → 4.1; `bgwLaw`, `toLocallyFinite` → BienaymeGaltonWatsonTrees 3.1, 1.3; conditioning → Mathlib `ProbabilityTheory.cond`.

- Source locators checked against the text: about 80, in LGM, K, MM, JS, CS, Mz17, BG, Guitter, AP, Chapuy, C and FusyIII; all correct except the page of N03.
- Library declarations opened at the pins: 24 in Tau Ceti (`Combinatorics/PermutationTriple/Basic.lean`, `…/EulerCharacteristic.lean`, `GroupTheory/Perm/OrbitCount/Basic.lean`, `Combinatorics/Graph/Orientation/Basic.lean`, `…/Hakimi.lean`), 8 in Mathlib (`Graph.IsEdgeCut`, `Graph.restrict`, `Graph.Simple`, `geometricMeasure`, `DyckWord`, `Nat.doubleFactorial`, `Equiv.permCongr`, `Equiv.Perm.SameCycle.setoid`).
- Cross-roadmap citations resolved on main: BienaymeGaltonWatsonTrees 1.1, 1.3, 2.1–2.3, 2.5, 2.6, 3.1, 3.3, 3.4, 4.1–4.4 (24 declarations in its `Suggested.lean`); PopulationDynamics 1.1, 1.4; GeometricTopology 4.14 (also present at the head of its open revision); BelyiMaps 0.1–0.6; Foams 2.4; KhovanovHomology 1.6.
- Dependency check: `depcheck: 51 roadmaps, 248 edges, 0 problem(s)`; no upward or cyclic line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: 68 `sorry` warnings and nothing else; no `set_option`, no sorried data; 74 theorems, 113 definitions, 3 instances, as the description says. The elaborated types of the declarations inside `variable` sections were printed and compared with the README: no binder is lost.
- One-tactic probe on the 68 targets (`rfl`, `simp`, `infer_instance`, `constructor <;> simp`): none closes.
- The title and description were read against the head: they say that the roadmap is added, name its suppliers, and their counts and the list of changed statements hold.
- GeometricTopology's `Suggested.lean` on main declares nothing for the contour code of 4.14, as the module docstring says, so the opening–contour identification is rightly stated in the README only.

Overlap check: read ContinuumRandomTrees and SurfaceTopology (open), BienaymeGaltonWatsonTrees and BranchingProcessesAndRandomGraphs (main); plane trees and their laws are BienaymeGaltonWatsonTrees' and are cited; `CombinatorialMap` and `toPermutationTriple` are owned by PlanarMaps (every layer here uses them and SurfaceTopology is not an accepted supplier), and SurfaceTopology Layer 2 at its open head still declares them without a citation; nothing shared with the other two.

Source independence: 14 passages compared with 9 sources (LGM §5.4.1, proofs of Lemma 5.3 and of Propositions 5.8 and 5.9; K §2.1; MM pp. 4–5 and Proposition 7; JS §3 and Appendix; CS §3.3; BG Appendix A; Mz17 §2.4; C (2.9); Chapuy Theorem 6), none shared beyond formulas and two attributed phrases of ten words in quotation marks; the route of the contour bound in 2.4 keeps the steps of LGM line 1814–1819 in compressed form, with at most seven consecutive tokens, all formula; largest share LGM, 29 of about 155 locators; contents compared with LGM (eight sections: trees, real trees, snake, maps, convergence, Brownian map, homeomorphism): independent.

Research link: Layers 2 and 4 are the tree codings and their laws on which scaling limits of random maps are proved (Le Gall–Miermont 2012; Marckert–Miermont 2007; Janson–Stefánsson 2015; Marzouk 2018); 3.5 and 4.6 are the peeling step of Curien's notes; rests on the README's Downstream consumers and on LGM §§5–7.

## Not verifiable

- T and TO (Tutte 1963 and 1979, Canad. J. Math.): the DOI resolves to a publisher page that is not an open source; the locators of 1.1, 1.3, 1.6, 3.1, 3.2, 3.5 and 3.6 into them were not read. The statements they support in the sample were checked by computation.
- Mz18 (arXiv:1803.07899) and KM (arXiv:2101.01682): the sources service timed out on every attempt (three for Mz18, two for KM); the locators of 2.5, 2.6, 4.2, 4.4 and of the Conventions into them were not read.
- Schaeffer's handbook chapter, SF, Felsner, Albenque's slides, Fusy's lectures II and IV and his article: not read; none is in the sample.

Automatic checks set aside as false positives: four names in code font that were reported as claims of this roadmap's own declarations missing from the Lean file are Tau Ceti declarations cited as suppliers, each found in the pinned library (their missing namespace is N02).

## Source issues

- **Misprint** in JS at (A.17), p. 34: the source says the geometric number of black children has law Ge(p₀) = Ge(1 − Z⁻¹); it should be parameter p₀ = Z⁻¹, mass (1 − Z⁻¹)ⁱ Z⁻¹ as on p. 33; affects nothing.
- **Misprint** in JS at (2.1), p. 6: the source lets the index run over 0 ≤ j ≤ k with u_k = u₀; it should run over 0 ≤ j ≤ k − 1; affects nothing.
- **Misprint** in LGM at the proof of Proposition 5.9(ii), p. 36: the source names the two consecutive vertices of the geodesic u and v, the names of its endpoints; it should say the contour visits w between visits of those two vertices; affects nothing.

## For the human reviewers

- Licence: several definitions of `TauCetiRoadmap/PlanarMaps/Suggested.lean` (`facePerm`, `Vertex`, `Face`, `IsBipartite`, `jsWeight`, `jsChain`) use the formulas of random-trees-lean (GitHub, tag v1.0.1, Apache-2.0, the author's own library), as the README's Prior work section states.
- Scope of ownership: `CombinatorialMap` and `toPermutationTriple` are declared here and, without a citation, in open pull request #271 (`TauCetiRoadmap/SurfaceTopology/README.md`, lines 425 and 461); this README claims them, and the other text has not changed.
- Licence: sources read from authors' pages are unpublished notes or slides (SF, C, Chapuy, Fusy's lectures, Albenque's slides); each headline also has a published source (LGM, CS, BDG, MM, JS, K, Bouttier–Guitter, Guitter).
- Not tested: the locators into T, TO, Mz18 and KM (about 27 of 155) could not be read against the text.
