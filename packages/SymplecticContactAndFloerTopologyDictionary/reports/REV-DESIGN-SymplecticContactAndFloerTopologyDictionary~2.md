<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41651#issuecomment-7922057938 -->
Review (codex) of c6c7045

Verdict: needs_changes

**Source independence:** 18 selected passages compared with 13 sources; no copied nonmathematical passage established. Largest share KMOS07, 27 of 197 source-key mentions before References, including repetitions. Its outline (printed p. 3, lines 100–124) concerns surgery and nonvanishing theorems, not this ten-layer dictionary. The order configurations → functional → blowup → trajectories → complexes in Layers 8–9 is forced by their stated needs. This is not a certification of wording in unavailable sources.

**Research link:** the constructions support symplectic embedding obstructions, Legendrian filling and augmentation theory, and monopole surgery obstructions. MSi25 Theorem A uses full fillings; Casals–Gao (2024), §4.4, uses Lagrangian disk surgery; Kronheimer–Mrowka–Ozsváth–Szabó (2007), introduction, uses monopole Floer theory for lens-space surgeries. These links come from opened texts.

**Scope:** mainstream mathematics — symplectic and low-dimensional topology. Man03, Geometry & Topology 7 (2003), is verified from its published cached header. The earlier review verified GH18, Algebraic & Geometric Topology 18 (2018), and KMOS07, Annals of Mathematics 165 (2007), from publisher records; those venue checks are retained.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Normalization on finite ellipsoids does not imply normalization on the cylinder.

   The last assertion of the definition in §1.2, line 122 of `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`, would let a consumer use a cylinder value that the axioms do not determine. In complex dimension at least two, let `C` be the relative cylindrical capacity of §1.4 and define `d(A)=C(A)` for bounded sets and `d(A)=2C(A)` for unbounded sets. A global diffeomorphism of Euclidean space preserves boundedness in both directions (apply continuity to the compact closure, and likewise to its inverse). Consequently `d` is monotone under relative embeddings and conformal, with `d(B(1))=π>0` and `d(Z(1))=2π<∞`. On every finite ellipsoid it has value `min a_j=N₁(a)`, so it is 1-normalized as defined here, but it is not normalized.

   ABE25, Introduction, printed pp. 5–6, lines 202–207, asserts the opposite implication: normalized capacities are 1-normalized. Replace the implication by that direction. Retain the broader notion of a relative capacity; an exhaustion axiom is an additional hypothesis, not a consequence of the present definition. The displayed `d` then remains a legitimate counterexample to the converse.

2. **F02** (P1) The semicircle replacement in the disk-surgery formula creates a boundary at the seam.

   The definition in §6.2, lines 824–837 of `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`, does not produce the embedded surface it promises. The two semicircles have the same endpoints but do not agree in collars of them. Set `ε=1`, take `γ={e^{iθ}:−δ≤θ≤π+δ}` for small `δ>0`, and let `L=A_γ`, `D=A_[0,i]` in the stated local model, with the identity as `Φ`. This is an exact Lagrangian annulus: on it `λ₀=½dθ`, hence it has primitive `θ/2`; the disk meets it cleanly over `i`. The formula replaces its upper semicircle by the lower semicircle. The retained pieces with `−δ≤θ<0` and `π<θ≤π+δ` already lie in the replacement. Thus the resulting set is exactly `A_{σ₋}`. Its boundary is over `1` and `−1`, whereas the boundary of the original annulus was over `e^{−iδ}` and `e^{i(π+δ)}`. Points where the replacement was meant to join the retained surface have become boundary points.

   CG24 §4.4, printed p. 36, lines 1489–1499, describes surgery preserving the boundary, but does not state this semicircle formula. PT20 §4.5, printed pp. 24–25, lines 1124–1140, uses tori over closed curves in the punctured-plane model; its Lemma 4.11 concerns mutation configurations of tori, not the asserted semicircle substitution. Keep the illustrative annuli, but define the actual replacement using a supported local surgery model whose old and new annuli coincide on boundary collars, with its precise locator or a derivation. Require that the replacement lie in the chart domain. Recompute the seam in the example above: it must have two sides and keep the original boundary. Mere equality of boundary circles does not repair it.

3. **F03** (P1) Nondegenerate critical points of pairwise front differences do not characterize chord-genericity.

   The asserted equivalence in §5.1, lines 623–626 of `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`, misses the prohibition of triple points in its own definition at lines 617–618. Near `x=0`, take front branches `f₀=0`, `f₁=1+x²`, `f₂=2+2x²`. Their Legendrian lifts are `(x,f′_j(x),f_j(x))`. They are disjoint at heights `0,1,2`, but their Lagrangian projections all pass through `(0,0)`, with slopes `0,2,4`. The three pairwise differences have second derivatives `2,2,4`: every corresponding critical point is nondegenerate. Nevertheless the projection has a triple point, so it is not chord-generic. These local front arcs can be closed outside the displayed neighbourhood with generic cusps and transverse double points; the local obstruction remains.

   State the pairwise-transversality criterion under the additional assumption that the projection has only double multiple points and that the chord endpoints lie on the front graph charts being used. Keep the separate prohibition of higher multiple points in the general definition. The example then satisfies the transversality clause but correctly fails chord-genericity. Mirror this correction in target 5.1 of `design/plan.json`.

4. **F04** (P2) The restored symplectic-homology comparison still omits nonsmooth convex bodies.

   The Ekeland–Hofer–Zehnder entry in the filed text, board issue 41461, states agreement on convex domains with the symplectic homology capacity, without a smooth-boundary restriction. In §2.2, lines 271–283 of `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`, and target 2.2 of `design/plan.json`, that comparison is expressly restricted to smooth boundary. The earlier F08 omission is therefore only partly repaired. For example, the closed polydisc used in the same layer is a convex body but does not meet the new comparison's hypothesis.

   AK22's Introduction, printed pp. 5–6, lines 184–201, defines the smooth star-shaped capacity, explicitly records extension to arbitrary open subsets, and states its smooth convex corollary; lines 205–211 describe the resulting coincidence on convex bodies. Carry the filed general comparison beside the smooth corollary: specify the extension of `c_SH` to convex interiors and cite or give the continuity/approximation passage that proves equality there. Do not silently replace the filed convex-body statement by its smooth special case. On `P̄(1,1)` the retained target must assert `c_SH(P(1,1))=c_EHZ(P̄(1,1))`, not leave it outside the comparison.

**Summary.** Changes are needed: the capacity normalization implication is false, pairwise transverse chord intersections do not exclude triple points, and the explicit disk-surgery replacement does not glue smoothly to the retained surface. Eight earlier findings are repaired; the symplectic-homology comparison is restored only for smooth convex bodies and still falls short of its filed scope. There are four findings, two small corrections and no format notes. The verification limits below are not an acceptance claim.

## C01 — Specify that the reference connection has flat determinant connection.

Sections 8.3, 8.4 and 10.3 call `B₀` flat (lines 1038, 1070 and 1364). LM18 §3.1, printed p. 27, uses this shorthand too, but here `B₀` was explicitly defined as a compatible connection on the rank-two spinor bundle. Write `F_{B₀^t}=0` instead. This is precisely the condition used in the displayed CSD calculation and in KMOS07 §4.2.1, printed p. 16, lines 820–825; it does not claim that the Levi-Civita-induced spin curvature vanishes on the round sphere.

## C02 — The suspension colimit should run over indices for which both representations exist.

In §10.2, lines 1339–1341, take `r=1`, `q=0`, `q′=1`, `k=0`. The target would contain `−1` copies of `V₁`. Write the colimit over the cofinal set `k_i≥max(0,q′_i−q_i)` instead. This makes the intended ordinary representation spheres well-defined and leaves the colimit and its suspension comparison unchanged; it is not a request to replace the general category.

## Previous findings, checked individually

The F-labels below are the earlier review's labels, retained by its repair. Quoted passages are from the revised design, not from sources.

| Earlier finding | Status | Repaired passage and verification |
|---|---|---|
| F01, flow sign | repaired | §10.3: “`−u^µ_λ (l + p^µ_λ c)`”; lines 1370–1372. For `l=−1`, the new flow is `e^t x`, index `S¹`, and desuspension gives `S⁰`. Man03 §1, printed p. 891, line 84 agrees. |
| F02, infinite versus finite spectra | repaired | §10.2: “the full subcategory … of a finite pointed CW complex”; lines 1353–1358. The infinite wedge has `H₁=⊕ℕℤ`, outside the finite comparison. GeneralizedCohomology §5.1, line 3403, supplies finite spectra. |
| F03, graded coefficient ring | repaired | §5.4: “a cohomological DG algebra over `ℤ`”; “over `R_Λ` exactly when every `\|t_i\| = 0`”; lines 743–748. For rotation one the regraded degree of `t` is `2`, whereas scalars over `R_Λ` have degree zero. |
| F04, descent of potentials | repaired | §5.3: “exactly when the jump … at every base point … is a multiple of `2r`”; lines 687–693. At `r=0`, jumps `−1,1` sum to zero but do not descend. The even-jump condition in §5.4 fixes the commutator-ideal pattern as well. |
| F05, disconnected blowup | repaired | §8.5: “the product `C^σ(Y,s)=Π_i C^σ(Y_i,s_i)`”; lines 1103–1108. Two unit spinors eliminate the old stabilizer `{1}×S¹`; two zero radial coordinates give a codimension-two corner. §9.1 expressly assumes connectedness. |
| F06, completed homology | repaired | §9.4: “the completed `H̄M_•(Y,s)`”; lines 1278–1283. The grading filtration is now defined at lines 1264–1271; the countable direct sum and uncountable Laurent-series module are distinguished. KMOS07 §2.4 and Proposition 2.6 support this. |
| F07, ECH ownership | repaired | §4.2: “those of EmbeddedContactHomologyDictionary §1.4”; §4.3: “the relative first Chern number of … §3.1”; lines 527–536 and 568–574. The local targets explicitly retain arbitrary ambient dimension and bundle rank. |
| F08, SH comparison | partly repaired | §2.2 now says “for smooth boundary, the agreement `c_EHZ(K)=c_SH(int K)`”; the missing capacity is identified, but its filed nonsmooth cases remain missing: R04. |
| F09, integral versus rational quotient | repaired | §5.4: “After extending scalars to `ℚ`”; lines 733–742. Over `ℤ`, `2a²=0` does not force `a²=0`; reduction mod 2 detects it. Over `ℚ` it vanishes, matching SymplecticFieldTheory §0.3. |
| N01, process prose | repaired | The former phrases are replaced by “the variant” (§2.4), “its pointed form” (§6.3), and mathematical descriptions in Scope and the wrapped-Fukaya contract. |

## Verified sound

The review inspected the ten-layer design and the 39-target plan, the filed specification and the previous repair. No design, plan, source entry, or supplier file was changed. The following calculations cover the seeded sample, the three Summary facts, and every new mathematical finding. They also retest the earlier repair patterns. Unchanged rows of the earlier review with actual computed values remain useful evidence; its generic “interface inspected” rows are not treated as fresh proof of supplier hypotheses.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 domains | `E(1,2)` | volume `1·2/2=1`; first six sequence terms `1,2,2,3,4,4` | agrees | none |
| 1.2 relative capacities | bounded/unbounded modification of `c_Z,rel` | finite ellipsoids `min a_j=N₁(a)`; ball `π`; cylinder `2π≠π` | converse fails | R01 |
| 1.2 embedding control | `diag(2,1/2)` on one complex coordinate | symplectic determinant `1`; inradii `1` and `1/2`; alleged monotonicity `π≤π/4` | negative control succeeds | none |
| 1.3 width | planar disc, rescaling by `s` | area `πr²`; source radius becomes `r/√s`, giving `s·π(r/√s)²=πr²` | agrees | none |
| 2.1–2.2 Summary ellipsoid fact | coordinate circles of `Ē(1,2)` | periods/actions `1,2`; minimum `1`; double cover of first circle has action `2` | normalization agrees | none |
| 2.2 filed comparison | `P̄(1,1)` | convexity true; smooth-boundary hypothesis false; filed comparison applies but repaired comparison does not | scope missing | R04 |
| 3.2 full filling | `E(1,1)` into itself; ball into `P(1,1)` | first: volume `1/2`, infimum `1`, bound `√(1/(2·1/2))=1`; second: ball volume at most `1/2<1` | equality and negative example agree | none |
| 3.3 staircase | stated alternating slopes | increments `1/2+1/8+1/32+…=2/3`; endpoint limit `1+2/3=5/3` | agrees | none |
| 4.2 relative classes | unknot in `S³`; essential circle in `S¹×S²` | first torsor over `H₂(S³)=0`, one class; second boundary class `1≠0`, no class | agrees with ECH special case | none |
| 4.3 relative Chern | trivial line on disc; add `S²` with bundle `TS²` | boundary sections of degrees `0,1,−1` give `0,1,−1`; closed-class increment `⟨c₁(TS²),[S²]⟩=2` | agrees | none |
| 5.1 chord-generic criterion | fronts `0,1+x²,2+2x²` | pairwise Hessians `2,2,4≠0`; projection multiplicity `3`, required maximum `2` | equivalence false | R03 |
| 5.2 classical invariants | unknot and one zigzag | unknot `tb=0−2/2=−1`, `rot=(1−1)/2=0`; zigzag changes `tb` by `−1`, `rot` by `±1` | agrees | none |
| 5.3 descent repair | unknot with two marked points | jumps `−1,1`, sum `0`; neither is zero in `ℤ/0=ℤ` | repaired criterion rejects it | none |
| 5.4 coefficient repair | rotation one; odd chord | original `\|t\|=−2`, regraded `2`; scalar degree `0`; odd square has `2a²=0` and nonzero image in `𝔽₂[a]` | repaired comparisons agree | none |
| 5.5 augmentation | unknot over `𝔽₂` and `ℚ` | `1+t⁻¹=0` gives `t=1` and `t=−1`; chord image `0`; setting `t=1` over `ℚ` instead gives `2≠0` | agrees for integral grading | none |
| 6.1 cylinder | `ℝ×Λ` | pullback of `e^sα₀` is `0`; primitive `0` on both ends | satisfies definition | none |
| 6.2 surgery seam | `γ=e^{iθ}`, `−δ≤θ≤π+δ` | `λ₀|L=½dθ`; original boundary over `e^{−iδ},e^{i(π+δ)}`; replacement boundary over `1,−1` | wrong gluing | R02 |
| 7.2 polygon energy | triangle with vertices `(0,0),(1,0),(0,1)`, `λ=xdy` | primitives on bottom/diagonal/left: `0`, `y−y²/2`, `0`; corner sum `0+0+1/2=1/2=area` | Stokes sign agrees | none |
| 8.2 Clifford convention | `ρ(e_j)=iσ_j`, Pauli matrices | each square `−I`; product `i³σ₁σ₂σ₃=I`; reversing all signs gives `−I` | orientation choice distinguished | none |
| 8.3 stabilizers | connected and two-component reducibles | stabilizers `S¹` and `(S¹)²`; nonzero spinor on first component leaves `{1}×S¹` | repair agrees | none |
| 8.4 Summary gauge formula | cup-product evaluations `0,2` | `½(2πi)(−2πi)m=2π²m`, hence `0,4π²` on both sides | factor and sign agree | C01 clarifies reference |
| 8.5 blowup | two components | radial parameters `(r₁,r₂)`; both zero has codimension `2`; two normalized spinors have trivial stabilizer | repair agrees | none |
| 9.2 Summary trajectory exclusion | radial eigenvalue `+1` or `−1` | downward solutions `Ce^(−t)` or `Ce^t`; forbidden-end convergence to zero forces `C=0` | agrees | none |
| 9.4 completion | `S³` over `𝔽₂` | direct sum cardinality `ℵ₀`; series cardinality `2^ℵ₀`; `Σ U^n` has infinite support | repair distinguishes the objects | none |
| 10.1/10.3 flow sign | `l=−1,c=0` | negative flow `e^t x`, index `S¹`, desuspension `S⁰`; opposite flow gives `S⁰` then `S^(−1)` | repair correct | none |
| 10.2 finite comparison | infinite wedge of circles | `H₁=⊕ℕℤ`, not finitely generated; finite CW comparison excludes it | repair correct | C02 on index set |
| 10.3 fixed sphere | one negative fixed real direction | fixed index `S¹`; fixed desuspension by `ℝ` gives `S⁰` | agrees | none |

### Source sample and access

The table records the versions actually opened from the manifest's legal cache. A preprint locator is not a certification of identical journal pagination.

| target | source passage read | outcome |
|---|---|---|
| 1.2 | ABE25 Introduction, printed pp. 2 and 5–6, lines 42–67, 194–215 | relative axioms supported; implication is reversed in design, R01 |
| 1.3 | ABE25 Introduction, printed p. 2, lines 60–67; HeegaardFloer §4.6f | width and cylinder definitions and nonsqueezing normalization supported |
| 3.2 | MSi25 Theorem A, lines 300–315 | full filling means arbitrarily close volumes; no assertion of an attained optimum is needed |
| 3.3 | CGHMP Definition 1.2, printed p. 3, lines 93–106 | broader infinitely-many-nonsmooth-points definition supported; filed alternating-piece definition remains separately present |
| 4.3 | Hut14 §3.2, Exercise 3.2, printed pp. 36–37, lines 1475–1495 | relative zero count and change-of-class formula supported for the plane-field case; determinant extension is local elementary theory |
| 5.2 | EN18 §2.2, printed pp. 7–8, lines 268–297 | writhe, cusp correction, rotation and stabilization formulas supported |
| 5.5 | EN18 §4.1 and Remark 4.1, printed p. 28, lines 1097–1123 | degree-zero augmentation and invertible base variable supported; general `ρ`-graded variant is distinguished |
| 6.1 | EHK16 Definition 1.1 and §1.2, printed p. 2, lines 55–88 | both cylindrical ends, primitive constants and compact core supported |
| 7.2 | GPS20 §3.2, printed pp. 39–42, lines 1650–1688, 1766–1787 | exact cylindrical unperturbed case and energy sign supported; the roadmap says explicitly that this locator has no Hamiltonian term |
| 8.2 | SpinGeometry §§3.1–3.3 and 6.1 | actual Clifford and connection supplier definitions read; not an independent primary verification of every three-dimensional classification fact |
| 8.3 | LM18 §3.1, printed p. 27, lines 1128–1142 | configurations, gauge action and normalized group supported; C01 clarifies shorthand |
| 8.4 | KMOS07 §4.2, printed p. 16, lines 802–825 | factors `−1/8`, `1/2`, metric factor `1/4` and determinant-flat reducibles supported |
| 9.4 | KMOS07 §2.4 and Proposition 2.6, printed pp. 5–8, lines 243–314, 405–419 | completion and Laurent-series identification supported |
| 10.2 | Man03 §6, printed pp. 906–907, lines 758–788; GeneralizedCohomology §§2.4, 5.1 | circle category supported; general compact-group and other-universe comparisons not fully certified here |
| 10.3 | Man03 §1, printed p. 891, lines 77–90, and §6, printed p. 907, lines 790–800 | negative flow, spectral cutoff and isolating-ball construction read; larger-group extensions remain a verification limit |

AK22's Introduction was additionally opened for F08/R04; CG24 §4.4 and PT20 §§4.4–4.5 were opened for R02. All five previously uncertified works (EH90, FR78, Che02, HZ94, KM07) remain settled as uncertified; none was requested again or relabelled. No new source was fetched.

### Library and supplier evidence

At the pins, `TauCeti.SmoothTwoForm.IsSymplecticMap` in `TauCeti/Geometry/Symplectic/Manifold/SymplecticMap.lean:96` is the differential-preservation equation, explicitly without a regularity requirement. The design correctly adds `Manifold.IsSmoothEmbedding`, whose two fields in `Mathlib/Geometry/Manifold/SmoothEmbedding.lean:70` are immersion and topological embedding. `TauCeti.IsDGAlgebra` in `TauCeti/Algebra/Homology/DG/Algebra/Defs.lean:155` grades by `R`-submodules and raises degree by one; `TauCeti.DGAlgAugmentation` is in `TauCeti/Algebra/Homology/DG/Algebra/Augmentation.lean:58`. These support F03's repair.

Other declarations located at the pin include `EuclideanSpace` (`Mathlib/Analysis/InnerProductSpace/PiL2.lean:113`), the Bochner `integral` (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean:157`), `AddCircle` (`Mathlib/Topology/Instances/AddCircle/Defs.lean:189`), `FreeAlgebra` (`Mathlib/Algebra/FreeAlgebra.lean:167`), `LaurentPolynomial` (`Mathlib/Algebra/Polynomial/Laurent.lean:87`), `MvPolynomial` (`Mathlib/Algebra/MvPolynomial/Basic.lean:79`), and `Flow` (`Mathlib/Dynamics/Flow.lean:85`). The specified Tau Ceti files contain `IsHZNormalized` at line 119, `IsContractibleHZAdmissible` at line 196, the annulus theorem at line 240, the Hamiltonian field at line 275, `IsLiouvilleDomain` at line 88, and `Flow.exitTime` at line 135. Locating these declarations is not a complete audit of every theorem in those modules.

The following table resolves the cross-roadmap needs of repaired passages. Paths in the note column are below `TauCetiRoadmap/`; line numbers refer to the read heads. Four-dimensional comparison citations are not mistaken for suppliers of three-dimensional results.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | AlgebraicTopology §2.1 | main | yes, relative-chain construction | `AlgebraicTopology/README.md:300` |
| 4.2 | ContactGeometry §2.1 | main | yes, via its pinned Reeb-field imports | `SymplecticGeometry/ContactGeometry/README.md:295` |
| 4.2 | EmbeddedContactHomologyDictionary §1.3 | PR 6433, ad50762 | yes, orbit sets | `EmbeddedContactHomologyDictionary/README.md:315` |
| 4.2 | EmbeddedContactHomologyDictionary §1.4 | PR 6433, ad50762 | yes, three-dimensional relative classes | same file, line 352; arbitrary dimension remains local |
| 4.3 | CharacteristicClasses §3.0 | main | yes, determinant and first Chern class | `CharacteristicClasses/README.md:1624` |
| 4.3 | EmbeddedContactHomologyDictionary §3.1 | PR 6433, ad50762 | yes, plane-field special case | same file, relative zero-count construction |
| 5.4 | DGAInfinity §1.1 | main | yes, after stated regrading over ℤ | `DGAInfinity/README.md:393` |
| 5.4 | SymplecticFieldTheory §0.3 | main | yes, after rational extension | `SymplecticFieldTheory/README.md:158` |
| 5.4 | SymplecticFieldTheory §0.5 | main | yes, signed Leibniz rule | same file, line 238 |
| 8.3 | SmoothBundlesConnections §B4.2 | resolved by section gate | not independently re-audited | gauge action verified directly in LM18 §3.1 |
| 8.3 | SeibergWittenTheory §§1.2, 4.1, 4.3 | resolved by section gate | four-dimensional comparison only | full hypothesis audit remains open |
| 8.5 | SeibergWittenTheory §10.1 | main | yes, as comparison only | `SeibergWittenTheory/README.md:1238`, solution-set blowup |
| 10.2 | GeneralizedCohomology §2.4 | main | yes, stable category | `GeneralizedCohomology/README.md:551` |
| 10.2 | GeneralizedCohomology §5.1 | main | yes, finite spectra | same file, line 3403 |
| 10.3 | SpinGeometry §6.3 | main | yes, Lichnerowicz formula | `SpinGeometry/README.md:2037` |

The ownership search used the roadmap service for open and main heads, by objects including compressing disks, Conley indices and graded suspension categories. It established no second copy of this roadmap and no dropped cited id. The five plan entries called `gaps` actually assign local numbered sections 4.1, 4.2, 8.1, 10.1 and 10.2; they are not unfilled demands on another supplier. There are no supplier-addition files in this design-stage package.

Overlap check: read EmbeddedContactHomologyDictionary, BauerFurutaInvariants, SymplecticGeometry, SkeinLasagnaModules, SurfacesInFourManifolds, WrappedFukayaCategoriesDictionary, HeegaardFloer and SymplecticFieldTheory; ECH owns the three-dimensional weighted-link and plane-field cases; SurfacesInFourManifolds owns normal-bundle relative Euler numbers; WrappedFukayaCategoriesDictionary owns finite-type Liouville objects, branes and wrapped complexes; HeegaardFloer owns nonsqueezing; SymplecticGeometry's subroadmaps own the cited underlying symplectic/contact geometry; SymplecticFieldTheory owns rational orbit algebras. The arbitrary-bundle, non-finite-type and Legendrian-chord variants here are distinguished. Bauer–Furuta's four-dimensional monopole-map invariant and skein lasagna fillings are different objects.

### Mechanical checks and headline signatures

The requested dependency check returned:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 238 edges, 0 problem(s)
```

The requested section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line was returned. `plan.json` parses and contains 39 targets. No automatic check was set aside as a false positive.

The Summary's three theorem-like acceptance facts are the ellipsoid action/minimum formula, CSD gauge-change formula, and exclusion of irreducible trajectories with the stated stable/unstable ends. Their computed checks are above. This is a design, with no `Suggested.lean` or `metadata.toml`; absent signatures, padding, imports, expanded binders and `core` metadata are not findings at this stage. Elaboration: **not available (this lane does not elaborate)**. No Lean command was run, so no claim is made that `sorry` was the only warning.

Downstream use: ellipsoid capacity vocabulary, 5 clauses: area-indexed domain → §1.1; embeddings → §1.2; positive action → §2.1; minimum → §2.2; symplectic-homology comparison on all filed convex bodies → R04, smooth case only supplied by §2.2.

Downstream use: Legendrian algebra and its augmentations, 5 clauses: link and chord generators → §5.1, with R03 on its genericity criterion; degrees → §5.3; ring and differential → §5.4; cohomological comparison → §5.4 and DGAInfinity §1.1; augmentation → §5.5 and `TauCeti.DGAlgAugmentation`.

Downstream use: Seiberg–Witten Floer homotopy type, 6 clauses: rational homology sphere → §8.1; Coulomb slice → §8.3; functional → §8.4; negative finite-dimensional flow → §10.3; index/desuspension → §§10.1–10.2; correction grading → §10.3, Man03 §6. The circle version is the tested construction; the larger-group comparisons are not fully certified below.

Filed text: 25 definition entries across 3 filed layers compared; departures: R04. The false surgery formula and genericity criterion are additions, not filed requirements. The earlier F03–F06/F09 mathematical corrections are retained as corrected. The two staircase predicates are both present; branes and Floer complexes are carried by the wrapped-Fukaya supplier citations. No finding asks to reinstate the false disconnected free-action assertion.

Source independence: 18 selected passages compared with 13 sources; no copied nonmathematical passage established. Largest share KMOS07, 27 of 197 source-key mentions before References, including repetitions. Its outline (printed p. 3, lines 100–124) concerns surgery and nonvanishing theorems, not this ten-layer dictionary. The order configurations → functional → blowup → trajectories → complexes in Layers 8–9 is forced by their stated needs. This is not a certification of wording in unavailable sources.

Research link: the constructions support symplectic embedding obstructions, Legendrian filling and augmentation theory, and monopole surgery obstructions. MSi25 Theorem A uses full fillings; Casals–Gao (2024), §4.4, uses Lagrangian disk surgery; Kronheimer–Mrowka–Ozsváth–Szabó (2007), introduction, uses monopole Floer theory for lens-space surgeries. These links come from opened texts.

Scope: mainstream mathematics — symplectic and low-dimensional topology. Man03, Geometry & Topology 7 (2003), is verified from its published cached header. The earlier review verified GH18, Algebraic & Geometric Topology 18 (2018), and KMOS07, Annals of Mathematics 165 (2007), from publisher records; those venue checks are retained.

## Beyond the filed text

The added foundations include model domains and capacity axioms; separate action, index and loop-space sections; relative Euler numbers and weighted links; front projections and classical invariants; augmentations and exact cobordisms; rational homology spheres and Clifford data; and equivariant index and suspension categories. This repair additionally supplies componentwise blowups, completion notation, the rational coefficient comparison, and explicit sign/descent counterexamples. R01–R03 concern additional mathematical assertions; R04 concerns fidelity.

## Not verifiable

- EH90, FR78, Che02, HZ94 and KM07 remain settled as uncertified. Their primary text, including the integral matrix signs in KM07 Definition 22.1.3, was not available. No request was made for these settled works.
- The full link version of CE invariance, all tame-perturbation hypotheses, and the Pin(2) and cyclic-action extensions in §§10.2–10.3 were not independently certified at all their primary locators. The sample table distinguishes the verified circle construction from these extensions.
- The full source/publication-numbering concordance and every unchanged supplier's hypotheses have not been independently re-audited. In particular a passing section-resolution check proves existence of a cited section, not mathematical coverage. The table above expressly marks the rows supported only by that resolution.
- The filed comparison was checked by its 25 definition entries, but every historical supplier attribution was not certified. No blanket acceptance of those attributions is implied.
- The copyright comparison covers the stated sample, not the unavailable primary texts. The filing operator's mathematical-author identity was not supplied, so no reliable source-author identity comparison can be claimed.
- There is no Lean file at this design stage; elaboration, one-tactic probes and expanded-type checks were unavailable.

## Source issues

- **Error** in ABE25 at Introduction, printed p. 6, after the k-th normalization condition: the source calls both ellipsoid-envelope functions capacities on all open sets; the upper envelope should be restricted to bounded sets or separately extended; affects a stated result. An unbounded cylinder cannot embed by a global Euclidean symplectomorphism into a bounded ellipsoid, so that envelope is infinite there, contradicting nontriviality.
- **Misprint** in CG24 at Definition 4.1, printed p. 34: the source requires disjointness for every pair of disk indices including equal indices; it should require distinct indices; affects a stated result.

## For the human reviewers

- Five primary works remain uncertified: EH90, FR78, Che02, HZ94 and KM07. Their settled access status was respected; this review does not certify their unread statements.
- The report establishes four blocking findings but does not certify the full analytic, larger-group, supplier-hypothesis or historical-attribution audit listed under Not verifiable. Passing dependency checks must not be read as that certification.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "c6c70453a524f5490d76e9c16d9251688aacfb0c", "job": "REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~2", "model": "gpt-6-astra", "supplier_gaps": "add", "worker": "chris-4"} -->
