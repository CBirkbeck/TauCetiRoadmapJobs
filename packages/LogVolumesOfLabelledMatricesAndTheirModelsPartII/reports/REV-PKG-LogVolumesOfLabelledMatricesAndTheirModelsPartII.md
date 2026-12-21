<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40800#issuecomment-7902022389 -->
Review (codex) of 2a17072

Verdict: accepted

**Source independence:** 20 passages compared with LSABC26, with no copied prose found; largest share LSABC26, 17 of 17 substantive statement/consumer locator groups; file and declaration arrangement compared with LSABC26: independent, with the window→limit→ray→dimension order forced by the recorded dependencies.

**Research link:** These are the step and congruence-count interfaces used in the arithmetic Gaussian and adelic models of Alpöge et al. with Claude (2026), rewritten by Sernau with Claude (2026). This connection is supported by the README's consumers and LSABC26's OfLogVolume and adelic StepLattice files.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed arithmetic Gaussian geometry carried by Alpöge–Anonymous–Claude and its expressly endorsed Sernau rewrite. The field is mathematics: ordered lattices, modules and convex functions. The audited source declarations supply the headline results and their model applications; the lowest layer uses native Mathlib lattices and convexity.

**Summary.** Accepted with no blocking findings, one small correction and one format note. All fifteen sampled sections were checked against the source declarations and by explicit examples, and all twelve admitted headline statements elaborate with only `sorry` warnings. The supplier contracts resolve, including the four suppliers whose texts are presently in their design folders; the correction concerns claims about their companion files, not their mathematical contracts.

## C01 — The claims of identical supplier companion definitions describe files that are not present.

A reader cannot verify the claimed identity of bodies or find the referenced existence signature. In `packages/LogVolumesOfLabelledMatricesAndTheirModelsPartII/README.md`, lines 44, 48, 556, 587 and 592, and its `Suggested.lean`, lines 49–53, the definitions are described as copies of supplier companion files. The available packages for LogVolumesOfLabelledMatricesAndTheirModels, DimensionModulesAndDefinableSubspaces and DimensionModulesAndDefinableSubspacesPartII contain their mathematical specifications in `design/README.md`, but no `Suggested.lean`. In particular, the first supplier's §§8.1 and 8.3, at lines 730 and 763 of `packages/LogVolumesOfLabelledMatricesAndTheirModels/design/README.md`, supply the existence and action clauses as prose. They do support the mathematical structure used here.

Describe these declarations as local statements of the cited README definitions and axioms, and point the existence claim to those two README sections. Reserve “identical bodies” for companion definitions actually available for comparison, such as `IsPositiveValuation` in ContinuousRankLatticesAndFiltrationsPartIII. This changes neither the realisation axioms nor any theorem: the local fields were compared with the supplier statements, including the full relative-image formula and exact action.

## N01 — Supplier references in needs lines should carry section signs.

Add `§` to the individually named supplier sections in the `*Needs:*` lines and Dependencies paragraphs, for example `ContinuousRankLatticesAndFiltrationsPartIII §3.1` at README line 62. These references repeat the full supplier name for every item and resolve correctly; this is a notation correction, not the ambiguous shorthand-list defect.

## Verified sound

The review covers all five submitted files, all fifteen mathematical sections, their thirty-nine Check bullets, and the twelve admitted theorems. There are no supplier additions. This is a continuation of the base roadmap's Layers 1–8, not a second plan of them. General commutative coefficients, all finite arities including the empty arity, arbitrary real order thresholds, and all primes in §10.4(c) are retained. No computational algorithm, sorry-valued data, `set_option`, copied source passage, upward supply, cycle or private machine path was found in the submitted text. `core = true` fits its algebra and lattice theory.

The inspected pins are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, and roadmap main `a47988c64e2efa5c54aed2e25890d6d3f5cb722a`.

### Source verification

All locators below refer to LSABC26 at commit `6b1a33c1a32933e35fb9584b09ac00f74f4eea16`, under `src/`. These are Lean sources, with file and declaration locators rather than printed pages or numbered theorems. The author marks several extensions as its own; those were checked by their stated derivations rather than attributed to a stronger source theorem. The source files and the two consumer files were accessible through the sources service. No locator remains unread.

For this table, C is `New/Model/Gaussian/LogVolume/Convexity.lean`, R is `New/Model/Gaussian/LogVolume/Realization.lean`, and S is `New/Model/Gaussian/Model/Steps.lean`.

| Target | Source declarations read | Hypotheses and comparison |
|---|---|---|
| 9.1 Segments and joins of two | C: `sup_inf_sup_le_of_concaveOn_of_convexOn` | Positive valuation, concave single value and convex pair-join value match. Source gives the nontrivial inclusion; the reverse inclusion gives the stated equality. |
| 9.2 Joins and meets of four | C: `sup_inf_sup_le_of_convexOn`, `inf_le_inf_sup_inf_of_concaveOn` | Source assumes linear single value. Subtracting the affine constant from val preserves both modularity and strictness, so the declared affine extension is justified. |
| 10.1 Realisations | R: `val_box`, `val_bordered`, `lattice_mono`, `val_lattice`, `continuous_lattice`, `convexOn_val_mapSup` | Source concerns its constructed calculus. Here the exact same value and action laws are assumptions on an arbitrary realisation; the claims follow from those laws. Distance, the path-free criterion, and the more general convex-family statement have explicit routes. |
| 10.2 Lattice system at a place | R: `placeModule`, `twist_lattice`, `ball_eq_lattice`, `action`, `action_lattice`, `val_lattice_sup_ball` | Negative shift agrees with the source twist. The source's ball formula uses integral shifts; the real-shift pair formula follows from the realisation value formula. |
| 10.3 Counts as values of f | R: `conditions_ball`, `conditions_inf_box` | Finite source and target arities and the two block matrices match. The subtraction and target-box shifts have the correct signs. The reformulation (c) follows by substituting the two expressions. |
| 10.4 Orders as inclusions | R: `smul_mem_hom` | Source gives the sufficient direction for natural orders. Strictness proves the converse for real thresholds; submodule closure and composition after a real shift prove the ideal and product claims. The local-coefficient clause uses the base's condition (O), not a restriction to unramified primes. |
| 11.1 Lattices along a segment | R: `sup_inf_sup_le_of_mem_segment`, `inf_le_inf_sup_inf_of_mem_segment` | One common frame is retained. The four-fold meet value is the sum of shifts minus the bordered value, providing the required concavity. |
| 11.2 Windows | S: `layers`, `layer_mem_uIcc`, `layers_zero`, `monotone_layers`, `antitone_layers` | Window endpoints, dilation parameter and direction of monotonicity match. |
| 12.1 Window limits | S: `stepLattice`, `tendsto_layers`, `stepLattice_smul`, `stepLattice_le`, `le_stepLattice` | Completeness and bounded decreasing windows give existence. Closed order gives the added greatest-lower-bound description and the stated right-continuity criterion. Positive rescaling is essential. |
| 12.2 Cones in one frame | S: `stepLattice_add_mem_uIcc` | Source treats a sum. Positive scale invariance extends it to the cone; the separate zero-coefficient cases and positive total coefficient are necessary and supplied. |
| 12.3 Rays | S: `isRay_stepLattice` | Its argument compares shifted windows with labels of slightly larger shift, then uses right continuity. The roadmap retains both limit passages and the window composition input. |
| 13.1 Steps | S: `step`, `monotone_step`, `le_step`, `step_smul`, `step_add_mem_uIcc`; proof of `one_le_dim_step_add_dim_step` | Source includes the zero-step calculation in that proof. The other constant shifts are evaluated directly. Meet and join are those of the module of rays, with the correct bounds from depthwise operations. |
| 13.2 Dimensions | S: `one_le_dim_step_add_dim_step`, `dim_step_le`, `pairLogVolume_sub_le` | The dimension is one plus the depth-one value. The added limit formula follows from the ray value law and continuity. The translated label in (d) is required. |
| 13.3 Product counts | S: `tendsto_conditions` | The condition that the target contains the depth-n ball is present. Continuity of boxes and counts and the chain-rule subtraction give (c); its target is an actual count, not a new scalar parameter. |
| 13.4 Homogeneous counts | S: `GaussianLogVolume.conditions_ball_smul`, `GaussianLogVolume.conditions_mul_depth`, `GaussianLogVolume.conditions_eq_mul` | Although the source bundles tail bounds with homogeneity, these proofs use homogeneity, the preceding limit formula and the ray growth theorem only. Removing the unused tail assumptions is justified. |

The two consumer locators are also genuine: `New/Model/Gaussian/Model/OfLogVolume.lean` constructs the Gaussian model from steps, and `New/Model/Adelic/Lattices/StepLattice.lean` uses step lattices for the adelic construction. The README calls these future consumers outside its scope; it does not pretend that they are suppliers.

### Adversarial computations

In the table, a path-free model means J₀ over a field or Δℓ over the integers, as specified in the base's §6.1. In either model `pair((x,β),r)=max(β,r)`, and an arity-one lattice U(zero,β) has value β. Thus joins and meets of these lattices have values max and min. Values are used only where strictness or the indicated chain identifies the objects. For the diagonal lattice model, order and all displayed pairs are coordinatewise. “Excluded” means that the proposed wrong variant fails a hypothesis of the actual statement.

| Statement | Instances tried | Computed sides or defining tests | Result; change |
|---|---|---|---|
| Supplier definitions used in the signatures: paths and dilation | One binary coordinate; coefficient 1; t=1,2; dilation factor 0 | The coefficient path at 1 separates the letters, while at 2 it identifies them. `pathScale 0` is the zero path, whose value at positive time identifies them; blindly dividing the argument by zero would instead evaluate the separating path at 0. | The explicit zero branch excludes the wrong dilation; none. |
| 9.1 equality | L=ℝ², val=sum, u(a)=(a,−a), p=−1,q=1,r=0 | Left side `(0,1) ∧ (1,0)=(0,0)`; right side `(0,0)`. With u(a)=abs(a) on ℝ, left=1 and right=0. | Equality holds; the latter map fails concavity; none. |
| 9.2 join and meet inclusions | Same model, b=2; also u(a)=(a+3,−a+2) | Join inclusion `(2,−1)≤(2,0)`; dual `(0,−2)≤(1,−2)`. Affine-offset versions `(5,1)≤(5,2)` and `(3,0)≤(4,0)`, with constant val∘u=5. | Tests both inequalities, their strictness and the affine extension; none. |
| 9.2 missing strictness/affinity; rank zero | Constant val=0 on ℝ with u=abs; or val=id, u=abs, b=r=0,p=−1,q=1; singleton lattice | In the first model all value hypotheses give 0=0 but the desired order is 1≤0. In the second, the desired order is again 1≤0. On the singleton, both sides are its unique element and values are 0. | Wrong models excluded by strictness or affinity; legitimate rank zero works; none. |
| 10.1 values, distance, exact action | Path-free labels at −1 and 2; box with these two shifts; Φ(1,1) | Join value=2; distance=`2·2−(−1)−2=3=abs(−1−2)`; box value=1=−1+2. Φ(1,1)o has value 1=0+1, whereas reversing its sign gives −1. | Correct signs and normalization; none. |
| 10.1 zero ring | One row, shifts 0 and 1 | On the zero ring V1 compares the unique surjective matrices in both directions, giving 1≤0 when combined with C1. | No convex log volume and hence no realisation exists there; correctly stated; none. |
| 10.2 twist, balls and symmetries | π¹o, π¹(o²), Φ(2,1)U(zero,−1), Φ(1,ψ)o | Values −1, −2, 1, 1 respectively; formulas give 0−1, 0−2, −1+2, and symmetry would require 0. | Twist lowers values; nonzero shifts cannot fix o. Real β gives every real value, not just (1/d)ℤ; none. |
| 10.3 chain rule | Δ₂, p=−1,q=−3,v=1 | Left count `−1−(−3)=2`; right difference `(−1+4)−(0+1)=2`. | Block order and signs agree; none. |
| 10.3 field ranks, empty arities | J₀, v=(2), n=2 over 𝔽₂ and 𝔽₃; no rows; no source coordinates | Counts 0 and 2, respectively, equal 2 times ranks 0 and 1. No rows gives 0=0; zero source gives target minus itself, 0. | Characteristic and empty-arity controls pass; none. |
| 10.3 integer image formula | v=[[ℓ,1],[0,ℓ]], depths (1,2), ℓ=2,3 | For ℓ=2 the image is {(0,0),(1,2)}, so log₂ size=1. For ℓ=3 it is {(0,0),(1,3),(2,6)}, so log₃ size=1. Nonzero minor contributions have maximum `max(0,0,1,1,1)=1`. | Unequal depths and small primes agree with the determinant expression; none. |
| 10.4 iff, zero, units and ideal product | Δ₂, a=12, e=2,3,3/2; a=0,1; thresholds 1/2+1/2 | At e=2, left volume=−2=−e; at e=3, −2≠−3. I₃⁄₂=4ℤ. Zero has volume −e for every e; a unit at e>0 has volume 0≠−e. I₁⁄₂I₁⁄₂=4ℤ⊊2ℤ=I₁. | Both directions and strict product inclusion pass; no use of a junk finite order of zero; none. |
| 10.4 thresholds and fields | J₀, e=0,−1,1 | For e≤0 every scalar satisfies the equality and I_e=O; for e=1 only zero does, so I₁=0 over a field. In the local-coefficient clause a∈𝔭^e has order≥e by (O), irrespective of ramification. | General thresholds retained; none. |
| 11.1 frame inclusions | J₀ shifts p=−1,q=1,r=0,b=2 | Join sides `min(max(2,−1),max(2,1))=2=max(2,0)`; meet sides `min(2,0)=0≤max(−1,1)=1`. | Common-frame specialization agrees; none. |
| 11.2 window value, monotonicity, bounds | β=−1/4,n=1,t=0,1,2,4,8; β=0,1; n=0 | Values `0,−1/4,−1/2,−1,−1`, equal `max(tβ,−1)−max(tβ,0)`. Nonnegative β gives 0 at all t; width 0 gives 0 for every β. | Both window formulas and endpoint conventions agree; none. |
| 11.2 segment necessity | a=0,a′=−1,c=−2,n=2 | Meet of endpoint windows has value −1, but the window at c has value −2; the proposed lower bound would say −1≤−2. | c is outside the segment and is excluded; none. |
| 12.1 existence, infimum, scaling and right continuity | β=−1/4,n=1; positive scale 2; β approaching 0 | Limit and infimum are both −1, attained for t≥4; scale 2 changes that threshold to 2, not the limit. At β=0 the value is 0, right limit 0, left limit −1. | Correct infimum and one-sided convention; none. |
| 12.2 cone bounds | a=1,b=−1,n=1; (s,s′)=(2,1),(1,2),(1,1); also a=b=−1,s=s′=0 | Endpoint values 0 and −1; middle values 0,−1,0, each in [−1,0]. In the forbidden all-zero case middle=0 while both endpoints=−1. | Positive total coefficient is necessary; none. |
| 12.3 ray equation versus a finite window | Negative path-free step, s=1,l=1,n=2; positive step; window β=−1/2 | Negative step: Λ₄ has value −4; raise by 1 and clip to [−2,0] gives −2=val Λ₂. Positive step clips raised value 1 to 0=val Λ₂. The finite window has values −1/2 at depths 1 and 2, whereas twice its depth-one value is −1. | Limits are rays; finite windows need not be; none. |
| 13.1 steps and dimension; symmetry | Path-free β=−1,0,1; positive rescaling 2 | Steps are bottom, top, top; dimensions `−1+1=0`, `0+1=1`, `0+1=1`. Rescaling preserves each. Symmetries fix the zero path and therefore these steps. The strict event convention would wrongly give dimension 0 at β=0. | Closed-event convention fixed; none. |
| 13.1 lattice operations on rays | Rays of K(1,0) and K(1,π) at depth 1 | Depthwise join has value −1, but their join as rays has depth-one value 0. The meet of rays is below depthwise meet, and depthwise join below join of rays. | The proof uses bounds, not a false pointwise identification; none. |
| 13.2(a),(b) | β<0,β=0,β>0; n=2 | Negative case val Λ₂=−2=2·(0−1), and `1+lim(pair(t p,−1)−pair(t p,0))=1−1=0`. Nonnegative case gives 0=2·(1−1) and dimension 1. Opposite nonzero shifts give 1≤1+0; zero gives 1≤1+1. | Limit, normalization and complement bound pass; none. |
| 13.2(c),(d) | β=−1/4,n=2,c=1; β=−3,n=2; β=0 | (c) gives 1/4≤2, and at β=−3 gives 2=2. (d) gives 0≤3/4 at β=−1/4 and 1≤1 at β=0; removing the shift gives false 1≤0. | Both estimates and the shift-by-one control pass; none. |
| 13.3 count limit | J₀,v=1,n=2,D=B₂; positive and negative shift labels | Positive label: bordered value=t, comparison value=t, target shift −2, hence limit 2=cond(o;1,B₂). Negative label: `max(−t,−2)+2→0=cond(B₂;1,B₂)`. | Formula includes the target shift with the correct sign; none. |
| 13.3 target-ball hypothesis | J₀,v=1,p=−1,n=1,D=B₂ | Expression tends to 0, but `cond(Λ₁;1,B₂)=−1+2=1`. Here B₁ is not contained in B₂. | The stated hypothesis excludes the counterexample; none. |
| 13.4 homogeneous counts | J₀,v=(1 1), two nonnegative shifts; n=0,1,2,3,4; c=2 | N(n)=0,1,2,3,4, equal n·1, not n·2. For a target shift −1, scaling by 2 gives count 2=2·1. | Image dimension, rather than number of columns, is used; none. |
| 13.4 missing homogeneity | Δ₂,v=(2),p=0; n=0,1,2,3,4 | N(n)=0,0,1,2,3 but n·dim(image)=0,1,2,3,4. Also target depth 2 gives 1, while twice the depth-1 count is 0. N(n)/n→1 still holds. | This model fails (H), as required; none. |

The remaining implications in the API lists were checked against their routes. In particular: §10.4(b) uses arbitrary real shifts before composing scalar matrices; §12.1(c) uses the closed order, not an interchange of two arbitrary limits; §12.3 uses right continuity after its shifted-window comparison; and §13.4 uses positive dilation factors before taking the growth limit. Natural division at depth zero is not used in that argument: N(0)=0 is handled separately. There is no assumption of a finite residue field, unramified coefficients, or a chosen prime in the abstract headlines. Nonabelian-group and scheme-thickening tests do not concern these objects.

### Headline signatures, elaboration and padding

`lake env lean` on `packages/LogVolumesOfLabelledMatricesAndTheirModelsPartII/Suggested.lean`, run in the pinned content project, exited successfully. Its only warnings are the twelve uses of `sorry`; no Tau Ceti object-file build was needed. A separate elaboration with `#check @name` for all 51 named declarations also succeeded. The elaborated types retain the needed strictness, completeness, action and value hypotheses through `Realisation`; no section binder silently disappears.

The README overview names four headline groups, expanded in its formal-statements paragraph into the following acceptance targets. Each row was tested separately with `rfl`, `simp` and `infer_instance`, using `solve` so an unfinished tactic could not count as success. None closed. Searches by objects and conclusions found no pinned single lemma proving one of these statements; the library near-matches concern general limits, convexity or bare order operations, not the labelled-calculus statements.

| README target | Theorem suffix in Suggested.lean | Line | One-tactic outcome |
|---|---|---:|---|
| 9.2(a), convex inclusions | `join_inclusion_of_convexOn` | 385 | All three fail |
| 9.2(b), dual inclusions | `meet_inclusion_of_concaveOn` | 396 | All three fail |
| 10.4(a), orders as inclusions | `hasOrderAtLeast_iff_mem_homSet` | 504 | All three fail |
| 10.4(b), ideals and products | `exists_ideal_hasOrderAtLeast` | 514 | All three fail |
| 11.1, frame inclusions | `frame_inclusions_of_mem_segment` | 530 | All three fail |
| 12.1(a), existence and greatest lower bounds | `exists_isWindowLimit` | 549 | All three fail |
| 12.2, cone inclusions | `cone_inclusions` | 565 | All three fail |
| 12.3, ray equation | `isRayOf` | 576 | All three fail |
| 13.2(a), value and dimension limit | `value_eq_mul_and_tendsto_pairVol` | 588 | All three fail |
| 13.2(b), opposite labels | `one_le_add_of_neg` | 598 | All three fail |
| 13.3(c), product-count limit | `tendsto_vol_sub_vol_of_isWindowLimit` | 613 | All three fail |
| 13.4(b), homogeneous depth formula | `cond_eq_mul_dim_of_isHomogeneous` | 637 | All three fail |

No admitted declaration is a boundary computation or a restated Check. The local support declarations describe actual paths, matrix axioms, boxes, action laws and limits. In particular `IsWindowLimit` (line 496) is convergence in the specified rank distance; `IsLimitRayOf` (line 485) is convergence of the specified depth shifts. Neither is a free predicate or an assumed numerical conclusion. The latter expresses the image through the limit construction of LatticeSystemsAtAPlaceAndIntegralStructures §4.1(c); it does not choose an unrelated dimension. The full module-of-rays carrier and its meet/join are explicitly identified as unavailable at the pins in the module docstring, lines 41–45. The file states the depthwise results that give the advertised inclusions, and the numerical count result with the actual limit defining its image. This introduces no sorry-valued construction.

### Pinned declarations and duplication by object

These are the relevant library declarations opened at the pins, not matches inferred from a search result. File names in this table are relative to Mathlib, except where Tau Ceti is explicitly named.

| Object used | Definition or theorem and file:line | What the pin supplies |
|---|---|---|
| Convexity and concavity | `ConvexOn`, `ConcaveOn`, `Analysis/Convex/Function.lean:57,62` | Convex domain and Jensen inequalities, without continuity or strictness assumptions. |
| Convex compositions and duality | `ConvexOn.translate_right`, `ConvexOn.comp_linearMap`, `neg_convexOn_iff`, same file:319,494,823 | Translations, linear precomposition, and sign reversal; they do not prove the lattice inclusion headline. |
| Concavity of the four-fold meet value | `LinearMap.concaveOn`, `ConcaveOn.sub`, same file:395,870 | Linear functions are concave; subtracting a convex function gives the required concavity. |
| Segments and affine maps | `segment`, `Analysis/Convex/Segment.lean:50`; `AffineMap`, `LinearAlgebra/AffineSpace/AffineMap.lean:61` | Nonnegative coefficients summing to one; an affine map includes its linear part and translation law. |
| Opposite order and additive action notation | `OrderDual`, `Order/OrderDual.lean:36`; `Multiplicative`, `Algebra/Group/TypeTags/Basic.lean:43` | Native type synonyms with the required order/group conventions. |
| Dilation domain and tails | `NNReal`, `Basic/NNReal/Defs.lean:60`; `Filter.atTop`, `Order/Filter/AtTopBot/Defs.lean:43` | Nonnegative reals and the filter of upper tails. |
| Eventual bounds and rescaling | `Filter.Tendsto.eventually_ge_atTop`, `Order/Filter/AtTopBot/Tendsto.lean:39`; `Filter.Tendsto.const_mul_atTop`, `Order/Filter/AtTopBot/Field.lean:72` | Eventual lower bounds; multiplication by a strictly positive constant preserves divergence to infinity. |
| Closed-order limits | `le_of_tendsto_of_tendsto`, `le_of_tendsto_of_tendsto'`, `Topology/Order/OrderClosed.lean:453,461` | Require an order-closed topology and a nontrivial filter. The supplier's metric lattice provides the former; the directed tail filters provide the latter. |
| Uniqueness and product limits | `tendsto_nhds_unique`, `Topology/Separation/Hausdorff.lean:179`; `tendsto_pi_nhds`, `Topology/Constructions.lean:834` | Hausdorffness plus a nontrivial filter for uniqueness; coordinatewise characterization for product convergence. |
| Block matrices | `Matrix.fromRows`, `Matrix.fromCols`, `Data/Matrix/ColumnRowPartitioned.lean:35,40` | Sum-indexed vertical and horizontal concatenation, respectively. |
| Ideals and ideal products | `Ideal`, `RingTheory/Ideal/Defs.lean:42`; `Submodule.mul`, `Submodule.mul_le`, `Algebra/Algebra/Operations.lean:215,223` | An ideal is a submodule of the ring; products are generated by pairwise products. The scalar mapping argument gives membership of every generator. |
| Completeness near-match | `IsComplete`, `Topology/UniformSpace/Cauchy.lean:35` | Completeness of a set in an existing uniform space. It is not the package's predicate on all arities of a calculus with an explicitly specified distance. |
| Integer minor Check background | `Module.Basis.SmithNormalForm.toAddSubgroup_index_eq_ite`, `LinearAlgebra/FreeModule/Int.lean:150`; Tau Ceti `Matrix.minorGcd_eq_gcd_plucker`, `TauCeti/LinearAlgebra/Matrix/MaximalMinor.lean:278` | Finite-index product in Smith coordinates and the gcd of maximal minors. These concern the integer Check, not the general log-volume or step theorems. |

No pinned declaration was found defining these convex log volumes, their realised calculi, or these label-window limits. The positive-valuation predicate is owned by ContinuousRankLatticesAndFiltrationsPartIII (`TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIII/Suggested.lean:137`, open pull request #7443); the package attributes it there. Label-increasing matrices are owned by RealisationOfMatrixRankFunctionals (`TauCetiRoadmap/RealisationOfMatrixRankFunctionals/Suggested.lean:115`, #7014). The local copies use this package's distinct namespace and introduce no second ownership claim for those theories.

### Supplier and merge-order checks

The full section contracts were read, not just their headings. The four board suppliers resolve at:

- `packages/LogVolumesOfLabelledMatricesAndTheirModels/design/README.md`: §§3.1, 3.4, 4.1, 4.2, 6.1–6.4, 7.1, 8.1 and 8.3.
- `packages/DimensionModulesAndDefinableSubspaces/design/README.md`: §§1.1, 1.2, 2.1, 2.4, 3.1–3.4, 4.1, 4.4, 7.1 and 7.3.
- `packages/DimensionModulesAndDefinableSubspacesPartII/design/README.md`: §13.1.
- `packages/LatticeSystemsAtAPlaceAndIntegralStructures/design/README.md`: §§1.1–1.4, 2.1, 2.2, 3.1–3.3, 4.1–4.3; its Layer 5 is only the stated future-consumer comparison.

The remaining direct supplier is `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIII/README.md` at #7443: §§1.1, 2.2, 2.3 and 3.1. All five are earlier in the supplied merge order. The base's §8.1 constructs the completed strict calculus and §8.3 its exact action. The lattice-system supplier owns the module of rays and its image construction; this package owns the label-specific windows and their limits. Its suppliers do not derive their contracts from these label-specific results.

The following table has one row for each of the 81 direct supplier citations in the mathematical sections' needs lines. “Design” means the corresponding board path listed above; “open” means #7443. The line number is that of the cited section heading.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | open, line 223 | yes | Positive valuation, strictness and order dual |
| 9.2 | LogVolumesOfLabelledMatricesAndTheirModels §6.2 | design, line 591 | yes | Affine-line consequence of convexity |
| 9.2 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | open, line 223 | yes | Positive valuation, strictness and order dual |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §3.4 | design, line 351 | yes | Symmetries fix zero and commute with dilation |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | design, line 404 | yes | Labels and commuting actions |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | design, line 423 | yes | Frame parameterization and scaling |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §6.1 | design, line 566 | yes | Convex log-volume axioms |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | design, line 615 | yes | Pair values and scalar orders |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §8.1 | design, line 730 | yes | Complete strict realisation and value formula |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §8.3 | design, line 763 | yes | Exact shift/symmetry action |
| 10.1 | DimensionModulesAndDefinableSubspaces §1.2 | design, line 101 | yes | Rank distance, completeness and continuity |
| 10.1 | DimensionModulesAndDefinableSubspaces §2.1 | design, line 153 | yes | Strictness |
| 10.1 | DimensionModulesAndDefinableSubspaces §3.1 | design, line 271 | yes | Lattice operations and empty arity |
| 10.1 | DimensionModulesAndDefinableSubspaces §3.3 | design, line 310 | yes | Hom and relative-operation identities |
| 10.1 | DimensionModulesAndDefinableSubspaces §4.1 | design, line 382 | yes | Positive valuation and metric |
| 10.1 | DimensionModulesAndDefinableSubspaces §7.1 | design, line 681 | yes | Lax maps preserve boxes |
| 10.1 | DimensionModulesAndDefinableSubspaces §7.3 | design, line 724 | yes | Exact maps, isometry and composition |
| 10.1 | DimensionModulesAndDefinableSubspacesPartII §13.1 | design, line 427 | yes | V1–V3 and column renumbering |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.1 | design, line 38 | yes | A1–A5 |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | design, line 100 | yes | Balls, values and matrix bounds |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.4 | design, line 127 | yes | Symmetries |
| 10.2 | LogVolumesOfLabelledMatricesAndTheirModels §3.4 | design, line 351 | yes | Symmetries fix zero and commute with dilation |
| 10.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | design, line 404 | yes | Labels and commuting actions |
| 10.2 | DimensionModulesAndDefinableSubspaces §3.2 | design, line 290 | yes | Products and boxes |
| 10.2 | DimensionModulesAndDefinableSubspaces §7.3 | design, line 724 | yes | Exact maps, isometry and composition |
| 10.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.2 | design, line 192 | yes | Condition counts and chain rule |
| 10.3 | DimensionModulesAndDefinableSubspaces §3.1 | design, line 271 | yes | Lattice operations and empty arity |
| 10.3 | DimensionModulesAndDefinableSubspaces §3.2 | design, line 290 | yes | Products and boxes |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | design, line 615 | yes | Pair values and scalar orders |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §7.1 | design, line 670 | yes | All-prime family and local condition (O) |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §8.1 | design, line 730 | yes | Complete strict realisation and value formula |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §8.3 | design, line 763 | yes | Exact shift/symmetry action |
| 10.4 | DimensionModulesAndDefinableSubspaces §1.1 | design, line 55 | yes | Calculus axioms and relative operations |
| 10.4 | DimensionModulesAndDefinableSubspaces §2.1 | design, line 153 | yes | Strictness |
| 10.4 | DimensionModulesAndDefinableSubspaces §3.3 | design, line 310 | yes | Hom and relative-operation identities |
| 10.4 | DimensionModulesAndDefinableSubspaces §7.3 | design, line 724 | yes | Exact maps, isometry and composition |
| 11.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | design, line 423 | yes | Frame parameterization and scaling |
| 11.1 | DimensionModulesAndDefinableSubspaces §1.1 | design, line 55 | yes | Calculus axioms and relative operations |
| 11.1 | DimensionModulesAndDefinableSubspaces §2.4 | design, line 229 | yes | Faithful representation by points |
| 11.1 | DimensionModulesAndDefinableSubspaces §3.2 | design, line 290 | yes | Products and boxes |
| 11.1 | DimensionModulesAndDefinableSubspaces §4.1 | design, line 382 | yes | Positive valuation and metric |
| 11.2 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | design, line 158 | yes | Windows and composition |
| 11.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | design, line 404 | yes | Labels and commuting actions |
| 11.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | design, line 423 | yes | Frame parameterization and scaling |
| 12.1 | LatticeSystemsAtAPlaceAndIntegralStructures §3.2 | design, line 257 | yes | Bounded monotone nets |
| 12.1 | DimensionModulesAndDefinableSubspaces §1.2 | design, line 101 | yes | Rank distance, completeness and continuity |
| 12.1 | DimensionModulesAndDefinableSubspaces §4.1 | design, line 382 | yes | Positive valuation and metric |
| 12.1 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | open, line 45 | yes | Continuous operations and closed order |
| 12.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | open, line 143 | yes | Sorting inequality for rank distance |
| 12.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | design, line 423 | yes | Frame parameterization and scaling |
| 12.2 | DimensionModulesAndDefinableSubspaces §1.2 | design, line 101 | yes | Rank distance, completeness and continuity |
| 12.2 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | open, line 45 | yes | Continuous operations and closed order |
| 12.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | open, line 143 | yes | Sorting inequality for rank distance |
| 12.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | design, line 158 | yes | Windows and composition |
| 12.3 | LatticeSystemsAtAPlaceAndIntegralStructures §3.1 | design, line 229 | yes | Depth shifts and ray identities |
| 12.3 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | open, line 45 | yes | Continuous operations and closed order |
| 12.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | open, line 143 | yes | Sorting inequality for rank distance |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | design, line 158 | yes | Windows and composition |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | design, line 328 | yes | Module of rays, order, dimensions and images |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §4.3 | design, line 371 | yes | Symmetries on rays |
| 13.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | design, line 404 | yes | Labels and commuting actions |
| 13.1 | DimensionModulesAndDefinableSubspaces §7.3 | design, line 724 | yes | Exact maps, isometry and composition |
| 13.2 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | design, line 328 | yes | Module of rays, order, dimensions and images |
| 13.2 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | design, line 615 | yes | Pair values and scalar orders |
| 13.2 | DimensionModulesAndDefinableSubspaces §4.1 | design, line 382 | yes | Positive valuation and metric |
| 13.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.3 | open, line 188 | yes | Subadditivity with zero bottom value |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | design, line 100 | yes | Balls, values and matrix bounds |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | design, line 158 | yes | Windows and composition |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.2 | design, line 192 | yes | Condition counts and chain rule |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | design, line 328 | yes | Module of rays, order, dimensions and images |
| 13.3 | DimensionModulesAndDefinableSubspaces §1.2 | design, line 101 | yes | Rank distance, completeness and continuity |
| 13.3 | DimensionModulesAndDefinableSubspaces §4.4 | design, line 455 | yes | Continuity of boxes |
| 13.3 | DimensionModulesAndDefinableSubspaces §7.1 | design, line 681 | yes | Lax maps preserve boxes |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | design, line 100 | yes | Balls, values and matrix bounds |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §3.3 | design, line 272 | yes | Limit rays |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | design, line 328 | yes | Module of rays, order, dimensions and images |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §4.2 | design, line 357 | yes | Dimension as count growth rate |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §3.1 | design, line 280 | yes | Dilation, including zero |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | design, line 404 | yes | Labels and commuting actions |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §6.4 | design, line 637 | yes | Positive homogeneity |
| 13.4 | DimensionModulesAndDefinableSubspaces §3.4 | design, line 328 | yes | Images when a least object exists |

The dependency check returned:

```text
depcheck: 55 roadmaps, 192 edges, 0 problem(s)
```

The section check returned:

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every mathematical section has a needs line. The source dependencies force windows after realisations and segment inclusions, limits after windows, and dimensions and counts after rays. Layers 9 and 10 may be independent, as README line 24 says. No second copy on main, conflicting open modification, dropped cited section, revision-only citation or colliding supplier addition was found.

### Downstream use

The three end uses tested were taken from the overview's orders, steps and product-count paragraphs, and from the two consumers named at README lines 495–496. Their mathematical clauses have providers as follows.

Downstream use: orders and local coefficients, 6 clauses: general commutative O and f → base §6.1; realisation and exact real shifts → base §§8.1,8.3 and this §10.1; all real thresholds and scalar hom criterion → §10.4(a); ideals and products → §10.4(b); all nonzero primes and coefficient maps → base §7.1; a∈𝔭^e implies the local lattice inclusion → §10.4(c). The first two order conclusions are the theorems at Suggested.lean lines 504 and 514; the local-coefficient application is stated in the README.

Downstream use: steps and their dimensions, 7 clauses: arbitrary labels represented in a frame → base §4.2; convergent windows and their infima → §12.1; positive cone coefficients → §12.2; ray equations → §12.3; steps as subspaces with the correct meet/join → lattice-system supplier §4.1 and this §13.1; dimension and complementary-label inequality → §13.2(a),(b); independence of the realisation → §12.1(d) and §13.2(a). The Lean statements at lines 549–603 give these limit, cone, ray and numerical clauses; the module-of-rays carrier limitation is named in the docstring.

Downstream use: homogeneous product counts, 8 clauses: finite source/target arities and arbitrary matrix v → calculus supplier §1.1; products of the steps → calculus supplier §3.2 and this §13.3(a); target containing the ball → §13.3(b),(c); count as a limit of f values → §13.3(c); homogeneity for surjective matrices and positive real dilations → base §6.4 and `IsHomogeneous`; image v·A as the limit ray of vA_n+B_n → lattice-system supplier §§3.3,4.1(c); its dimension as a growth limit → that supplier §4.2; exact equality for every n including zero → §13.4(b). Suggested.lean lines 637–646 bind boxes X and B, and bind Y to that image by the actual depth-shift convergence predicate. No dimension is freely chosen.

A downstream elaboration also succeeded for the following consequence, using the package definitions in scope. It exposes the necessary coefficient, frame and convergence binders without adding any hypothesis absent from the README:

```lean
example {O : Type} [CommRing O] {A : Alphabet} {τ : A.Splitting}
    {f : ConvexLogVolumeFunction O τ} {R : f.Realisation}
    {g : Equiv.Perm A.Space} {I : Finset A.Coord} {hg : A.IsRenamingOn I g}
    {a : (A.Coord →₀ ℝ) × ℝ} {S : ℕ → R.C.Object Unit}
    (hS : R.IsWindowLimit g I hg a S) :
    ∀ n : ℕ, R.C.value (S n) = n * R.C.value (S 1) :=
  hS.value_eq_mul_and_tendsto_pairVol.1
```

### Ownership, source independence and scope

The scopes read for the closest open roadmaps were those of ContinuousRankLatticesAndFiltrationsPartIII (#7443), GaussianModelsFromPlanarPricesPartII (#7258), ArakelovDegreesOnArithmeticGaussianGeometries (#7270), EntropyProfilesAndGaussianModelsPartII (#7129), and RealisationOfMatrixRankFunctionals (#7014). On main, the nearest scope read was EffectiveCountsOfNumberFieldsAndClassGroupTorsion. The generic metric-lattice results, tag/shift-functional realisations, measured-system rays, L² filtration steps and Arakelov defects in those texts are not the label-window construction planned here. In particular, St(γ,c,b) in GaussianModelsFromPlanarPricesPartII is an infimum in a measured-system subquotient, not the depthwise ray Λ(p); the roadmap explicitly distinguishes them at lines 37–39. No shared object is assigned twice.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartIII, GaussianModelsFromPlanarPricesPartII, ArakelovDegreesOnArithmeticGaussianGeometries, EntropyProfilesAndGaussianModelsPartII, RealisationOfMatrixRankFunctionals and EffectiveCountsOfNumberFieldsAndClassGroupTorsion; generic positive valuations and metric lattices belong to the first, label-increasing matrices and tag-functional realisations to RealisationOfMatrixRankFunctionals, and log-volume label-window limits to this package. The other steps/rays and arithmetic counting objects have distinct definitions and owners as stated above.

For wording, I compared the fifteen sampled passages, the overview's construction description, the sign convention, the realisation docstring, the ray/limit-ray definitions and the homogeneous-count docstring with the cited source text. Formulae, declaration locators and short standard mathematical expressions coincide where necessary; no reproduced prose, clause-by-clause paraphrase, table or exercise list was found. The source is a formalisation with files and declaration blocks rather than a book table of contents. Its ordering was compared explicitly: Layer 9 corresponds to Convexity, Layers 10 and 11.1 share Realization, while 11.2 and Layers 12–13 split Steps. The split is by the prerequisites just recorded, with separate realisation, limit and dimension interfaces and additional real-threshold/ideal results. It is not a one-to-one adoption of source sections.

The LSABC26 README identifies the work as a rewrite and records Apache-2.0 licensing. AAC26, the readable Alpöge–Anonymous–Claude edition, expressly points to Sernau's shorter rewrite in its README, line 41 of the extraction. That supports applying the stated maintainers' decision to this arithmetic Gaussian geometry. The source files actually contain the convex-lattice, step and condition-count results audited above. No refereed publication venue is claimed for them. The package author's identity was not supplied, so no personal-authorship match is asserted; the scope decision already covers these source-carried notions.

Source independence: 20 passages compared with LSABC26, with no copied prose found; largest share LSABC26, 17 of 17 substantive statement/consumer locator groups; file and declaration arrangement compared with LSABC26: independent, with the window→limit→ray→dimension order forced by the recorded dependencies.

Research link: These are the step and congruence-count interfaces used in the arithmetic Gaussian and adelic models of Alpöge et al. with Claude (2026), rewritten by Sernau with Claude (2026). This connection is supported by the README's consumers and LSABC26's OfLogVolume and adelic StepLattice files.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed arithmetic Gaussian geometry carried by Alpöge–Anonymous–Claude and its expressly endorsed Sernau rewrite. The field is mathematics: ordered lattices, modules and convex functions. The audited source declarations supply the headline results and their model applications; the lowest layer uses native Mathlib lattices and convexity.

## Not verifiable

- Byte-for-byte identity with the three absent supplier companion files cannot be checked; C01 identifies the inaccurate file claims. Their mathematical definitions and contracts were checked in the available design READMEs.
- The external development's proofs were read at the listed declarations, not rebuilt. This review's successful Lean elaboration is against the project's pinned libraries and checks signatures; it is not a claim that the external repository or the admitted target proofs were kernel-verified here.

Automatic checks set aside as false positives: the four unresolved-supplier alerts resolve to the board design READMEs listed above; the own-name alerts resolve to this package's declarations; the library same-name hit for `IsComplete` is the uniform-space predicate, not calculus completeness. None supplies evidence of a mathematical or dependency defect.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "2a170729c8bbc6c6a5f47d3010d06b1490ffb419", "job": "REV-PKG-LogVolumesOfLabelledMatricesAndTheirModelsPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
