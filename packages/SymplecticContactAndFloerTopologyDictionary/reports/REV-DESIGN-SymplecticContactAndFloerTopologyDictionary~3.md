<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41651#issuecomment-7923577824 -->
Review (codex) of 42dff5b

Verdict: needs_changes

**Source independence:** 20 selected passages compared with 14 sources; no copied nonmathematical passage established. Largest share KMOS07, 27 of 205 source-key mentions before References, counting repeats. Its outline, printed p. 3, lines 100–124, organizes surgery and nonvanishing applications rather than this dictionary. Layers 8–9's configuration-to-functional-to-flow order is forced by their Needs. No arrangement finding is established.

**Research link:** MSi25 Theorem A uses full fillings for symplectic embeddings; Pascaleff–Tonkonog (2020), §4.5, develops Lagrangian mutation; Kronheimer–Mrowka–Ozsváth–Szabó (2007), introduction, uses monopole Floer theory for lens-space surgeries. These links follow from opened sources, not a proposed new application.

**Scope:** mainstream mathematics — symplectic and low-dimensional topology. Man03, Geometry & Topology 7 (2003), is verified from its cached published header. Prior verified publisher records for GH18, Algebraic & Geometric Topology 18 (2018), and KMOS07, Annals of Mathematics 165 (2007), are retained for the capacity and monopole headline facts.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The reduced one-form does not extend continuously across the origin.

   The justification for Stokes in the exactness Check of §6.2 is false, although its integral identity is repairable. In `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`, lines 940–942, the form `β = ½|w| d(arg w)` is called continuous at zero. In Cartesian coordinates it is `(-y dx + x dy)/(2√(x²+y²))`. At `(t,0)`, its value on `∂y` is `1/2` for `t>0` and `−1/2` for `t<0`; no value at zero makes it continuous.

   Replace that justification by Stokes on the region with a disk of radius `δ` removed, followed by `δ → 0`. The omitted boundary integral has magnitude `πδ` times the winding near zero, and `½∫_{|w|<δ}|w|⁻¹ dA = πδ`; both tend to zero. This proves the stated balance identity without the false regularity claim. Apply the same qualification to the reduced-form description at lines 872–873: the ordinary differential-form identity is on the punctured plane.

2. **F02** (P2) Local surgery does not make an arbitrary embedded surface closed in its ambient manifold.

   The Check in §6.2, lines 933–935, promises more than its hypotheses provide: it concludes that the new surface is “closed in `W`,” whereas line 861 assumes only an embedded Lagrangian surface. Start with the graph model in lines 915–925 and remove a point `p` of `A_{ℓ₊}` far outside a relatively compact surgery neighbourhood. The punctured cylinder remains an embedded exact Lagrangian surface; the same disk and surgery data still apply. Surgery leaves a neighbourhood of `p` unchanged, so `p` is absent from the result but belongs to its closure. Closedness is false before and after the operation.

   Keep the general surface definition. Replace the conclusion by “embedded Lagrangian; closed in `W` if `L` is closed in `W`.” Compactly supported replacement preserves that property. The filling application already has the necessary proper ends and compact core, and is unaffected.

3. **F03** (P2) Cylindrical capacity has no section-level prerequisites.

   Section 1.4, lines 168–189, ends immediately before §1.5 without a `*Needs:*` line. An implementer scheduling this section cannot recover its dependence on the embedding and capacity definitions or the cited nonsqueezing theorem from the section's dependency record. In particular its new counterexample uses the relative capacity axioms and normalization test of §1.2, and the normalization of `c_Z` uses HeegaardFloer §4.6f.

   Add `*Needs:* §1.2; HeegaardFloer §4.6f.` at the end of §1.4. This supplies precisely the inputs used by the definition and its Checks, without adding any reverse dependence from §1.2's forward illustrative pointer. The section gate returned zero findings, but direct inspection establishes the omission independently of that output.

4. **F04** (P2) The Hamiltonian-isotopy supplier is restricted to compact ambient manifolds.

   Section 6.2, line 901 and its Needs line 953, cites HamiltonianReduction §R1a.1 for compactly supported Hamiltonian isotopy on the arbitrary `W` of line 861. In `TauCetiRoadmap/SymplecticGeometry/HamiltonianReduction/README.md`, lines 477–483, §R1a.1 explicitly assumes that `M` is compact. It therefore does not supply this notion at the stated generality, already needed for the model `W=ℂ²`.

   Use HamiltonianReduction §R1a.4 for this use, consistently in §6.2, Layer 6 Dependencies and the supplier contract. That section, lines 632–649, explicitly defines common-compact-support Hamiltonian paths on noncompact manifolds and distinguishes compact-support flux from ordinary flux. Retain the compact case from §R1a.1 where relevant. This repairs the ambient-category citation; it does not turn the flux theorem into a proof of independence of surgery data, for which the cited local geometric argument remains necessary.

5. **F05** (P2) The circle action in the surgery Check has moment map minus the displayed function.

   The first Check of §6.2, lines 907–908, calls `µ=(|x|²−|y|²)/2` the moment map of `(x,y)↦(e^{iφ}x,e^{−iφ}y)`. This contradicts Convention 2 and the supplier's contraction convention. Its infinitesimal generator is `X=(ix,−iy)`, and `ι_X ω₀=−dµ`. At `(x,y)=(1,0)`, on the tangent vector `(1,0)`, the two sides asserted to agree have values `−1` and `+1`.

   Call `−µ` the moment map of this action, or reverse the action. Its zero level and orbit directions are unchanged, so the Lagrangian argument and balance calculation survive verbatim. This is a sign correction in a Check, not a change to the surgery data.

**Summary.** The previous four findings have been addressed at their original counterexamples, but the enlarged surgery construction contains three false subsidiary assertions. Two further findings concern missing prerequisites and a supplier cited outside its hypotheses. There are five P2 findings, one small correction and no format notes; the verification limits below are not an acceptance of the remaining analytic interfaces.

## C01 — Specify the pointed quotient when the exit set is empty.

In §10.1, lines 1414–1415, explicitly say that `N/∅` means `N` with a disjoint base point. The attracting linear flow on `ℝ` has the stated pair `N=[−1,1]`, `L=∅`; the pointed quotient is then homotopy equivalent to `S⁰`, as the Morse-index Check requires. An ordinary unbased quotient would remain a connected interval and supplies no class `[L]`. This makes the customary pointed-quotient convention explicit.

## Previous findings and repairs

The identifiers here are those of the preceding review, which labels its four findings F01–F04.

| previous remark | status | repaired passage and recomputation |
|---|---|---|
| F01 | repaired | §1.2, lines 122–126: “A normalized relative capacity is `1`-normalized”; the converse fails for `n≥2`. The new §1.4 example gives ball `π`, cylinder `2π`, finite ellipsoid `min a_j`. In dimension one the cylinder is the ball and has value `π`. |
| F02 | repaired at the seam; new subsidiary defects above | §6.2, lines 886–888: the replacement “has the same boundary circles and agrees with `L` beyond them.” Equal graph collars give a cylinder with two sides at each seam, unlike the former semicircle replacement. R01, R02 and R05 concern new assertions in its derivation. |
| F03 | repaired | §5.1 restricts the criterion to chords without cusp endpoints and assumes “no three points of `Λ` have the same Lagrangian projection.” For the three fronts `0,1+x²,2+2x²`, Hessians `2,4,2` are nonzero but multiplicity is `3`, so the revised equivalence does not apply. |
| F04 | repaired for the filed convex-body comparison | §2.2, lines 293–305: “For every convex body `K`” and the explicit smooth sandwich. On `P̄(π,π)` the sandwich bounds tend to `π`; the nonsmooth domain is now covered. The identification of the chosen extension on arbitrary nonconvex open sets is not certified below. |
| C01 | repaired | §8.3, lines 1138–1139: “whose induced connection on `det S` is flat, `F_{B₀^t}=0`.” The same correction occurs in §§8.4 and 10.3. On round `S³` the determinant curvature is zero while spin curvature need not be. |
| C02 | repaired | §10.2, lines 1441–1443: indices satisfy `k_i≥max(0,q′_i−q_i)`. For `(q,q′)=(0,1)`, `k=1` gives target multiplicity `0`; the inadmissible multiplicity `−1` at `k=0` is excluded. |

## Verified sound

The design has ten layers and 39 targets. No design, plan, source entry or supplier was edited. This is a design-stage review: there is no `Suggested.lean` or `metadata.toml`. Elaboration: **not available (this lane does not elaborate)**. No Lean command, one-tactic probe or expanded-binder check was run, and no assertion about compiler warnings is made. Suggested.lean padding, imports and missing signatures are package-stage checks here.

The Summary's three headline facts are the ellipsoid action/minimum formula, CSD gauge-change formula, and exclusion of irreducible trajectories with the specified reducible ends. They are tested below. Prior-round computed rows concerning descent of potentials, rationalization of the orbit algebra, componentwise blowups and completed homology remain applicable; mere earlier prose assurances are not treated as computed evidence.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.2 normalization | `E(1,2)` | enclosing cylinder and contained ball have area `1`; `1≤c≤1` | agrees | none |
| 1.4 converse | bounded/unbounded modification | `d(B)=π`, `d(Z)=2π`, `d(E(1,2))=1=N₁` | distinguishes notions | R03 records prerequisites |
| 1.5 HZ | radial slope `−1/2` | angular speed `π`; period `2>1` | admissible away from fixed plateaux | none |
| 1.5 contractible comparison | annulus `1<|z|<2` | contractible value `∞`; ordinary value `≤4π` | distinct | none |
| 2.1–2.2 headline | `Ē(1,2)` | coordinate periods/actions `1,2`; minimum `1` | agrees | none |
| 2.2 nonsmooth extension | `P̄(π,π)`, `s=1/2,t=2` | lower `π/4`, upper `4π`; limits both `π` | agrees on convex bodies | none |
| 2.3 FR index | free circle, fixed point | Borel cohomology respectively `ℚ`, `ℚ[u]`; indices `1,∞` | distinguishes fixed points | none |
| 2.3 coefficients | stabilizer `ℤ/2` | rational positive-degree powers zero, index `1`; integral powers nonzero, index `∞` | agrees | none |
| 3.1 embedding function | unit-area four-ball, `x=1` | volume `1/2`; lower `√(1/(2·1/2))=1`, inclusion upper `1` | agrees | none |
| 3.2 full filling | ball into `P(1,1)` | maximal ball volume `1/2`, target volume `1` | not a full filling | none |
| 3.4 stabilization | ball at `x=1`, every `N` | product inclusion upper `1`; nonsqueezing lower `1`; `N=0` gives `1` | agrees | none |
| 4.3 relative Chern | trivial line on disc | boundary-section degrees `0,1,−1` give Euler numbers `0,1,−1`; closed `TS²` contribution `2` | agrees | none |
| 5.1 triple point | three quadratic fronts | Hessians `2,4,2`; chord lengths `1,1,2`; multiplicity `3` | correctly excluded | none |
| 6.1 cylinder | `ℝ×Λ` | pullback of `e^sα₀` is `0`, primitive `0` at both ends | agrees | none |
| 6.2 reduced form | approach zero on real axis | evaluations on `∂y`: `+1/2`, `−1/2` | not continuous | R01 |
| 6.2 Stokes repair | circle radius `δ` | boundary integral `πδ`; interior differential integral `πδ`; both →`0` | identity survives | R01 |
| 6.2 properness | remove remote point `p` | `p∉µ_D(L)` but `p∈closure(µ_D(L))` | closedness fails | R02 |
| 6.2 moment sign | `(1,0)`, vector `(1,0)` | contraction `−1`, `dµ=+1` | opposite signs | R05 |
| 6.2 balance | mirror graph, then balancing lobe | mirror integral `−∫Ω₁ r⁻¹dA<0`; balanced integral `0`; primitive mismatch `−½·0=0` | balance is necessary | none |
| 6.2 undo | exchange the two graphs | winding integral `0→−0=0`; replacement set `A₊→A₋→A₊` | agrees | none |
| 6.3 merodromy | disc, two boundary framings `2,3` over `ℚ` | forward `2/3`, reverse `3/2`, product `1` | agrees | none |
| 7.1 completeness | unit disc, starting radius `1/2` | radius reaches `1` at `t=2 log 2`; cotangent scaling exists for every real `t` | distinguishes incomplete case | none |
| 7.2 energy | triangle `(0,0),(1,0),(0,1)` | with `λ=xdy`, corner sum `1/2`; area `1/2` | agrees | none |
| 8.1 homology sphere | `L(2,1)`, `S¹×S²` | rational first Betti numbers `0,1`; integral `H₁` respectively `ℤ/2,ℤ` | distinguishes class | none |
| 8.2 Clifford sign | `ρ(e_j)=iσ_j` | squares `−I`; triple product `+I`; negated representation gives `−I` | agrees | none |
| 8.4 headline | cup evaluations `0,2` | `½(2πi)(−2πi)m=2π²m`, hence `0,4π²` | agrees | none |
| 8.4 conversion | determinant difference `2a` | `−⅛∫2a∧2da=−½∫a∧da` | factor `1` | none |
| 9.1 gradient | normalized eigenvector of eigenvalue `λ` | spinor component `λψ−λψ=0`; normal component `λr`, zero at `r=0` | agrees | none |
| 9.2 headline | eigenvalues `+1,−1` | radial solutions `Ce^(−t),Ce^t`; convergence at forbidden end forces `C=0` | agrees | none |
| 9.3 signs | one broken contribution of coefficient `1` | integral composite `−1`; reduction mod `2` gives `1`, the displayed mod-two coefficient | agrees | none |
| 10.1 linear index | one positive or one negative direction | attracting index `S⁰`, repelling index `S¹`; unstable dimensions `0,1` | agrees with pointed quotient | C01 |
| 10.2 cofinal indexing | `(q,q′)=(0,1),(1,0)` | first legal multiplicities `(1,0),(0,1)` | agrees | none |
| 10.3 desuspension | `l=−1,c=0` | downward index `S¹`, desuspension by `ℝ` gives `S⁰` | agrees | none |

### Sources checked

These are checks of the cached versions identified in the manifest, not a blanket claim that preprint numbering equals journal numbering. Settled uncertified sources were neither fetched again nor requested under another key.

| sampled target | locator opened | result |
|---|---|---|
| 1.5 | CHLS07 §2.3.2, printed p. 8, lines 308–323; pinned HZ definition | simple Hamiltonians distinguished; HZ94 remains uncertified |
| 2.3 | GR24 §1.2, printed p. 3, lines 89–106; §2.2, p. 6 | the one-step indexing difference is expressly acknowledged; FR78 remains uncertified |
| 3.1 | CGHMP (1.1), lines 95–106; MS12 Lemma 1.1.1, lines 104–121 | target scaling and squared-radius conversion agree |
| 3.2 | MSi25 Theorem A, lines 300–315 | full filling means arbitrarily close volumes, not an attained optimum |
| 3.4 | MSi25 (1.3.1), lines 284–288 | product and scaling convention agree for positive stabilization dimension; `N=0` is the definition's extension |
| 4.3 | Hut14 §3.2 and Exercise 3.2, printed pp. 36–37, lines 1468–1495 | relative zero count and change-of-class formula; determinant extension stated separately |
| 5.1 | EN18 §2 and §3.1, printed pp. 5, 8, lines 184–200, 315–327 | generic double-point and Reeb-chord descriptions agree |
| 6.1 | EHK16 Definition 1.1 and §1.2, printed p. 2, lines 55–88 | both ends, common primitive constants on each end, compact core and concatenation agree |
| 7.2 | GPS20 §3.2, printed pp. 39–42, lines 1650–1688, 1766–1787 | unperturbed exact cylindrical case and energy sign agree; the Hamiltonian-perturbed extension is a supplier interface |
| 8.1 | AlgebraicTopology §§6.4–6.5 | duality and torsion linking inputs read; the elementary consequences computed above |
| 8.2 | SpinGeometry §6.1 and SeibergWittenTheory §§1.2, 1.4 | compatible-connection and determinant normalization inputs read; not independent certification of all three-dimensional classification claims |
| 8.4 | KMOS07 §4.2, printed p. 16, lines 802–825 | factors `−1/8`, `1/2`, determinant-flat condition and metric factor `1/4` agree |
| 9.1 | KMOS07 §4.5, printed pp. 18–19, lines 912–970 | nondegeneracy and stable/unstable signs agree; complete tame perturbation theory not certified |
| 9.3 | KMOS07 Definition 4.12, printed p. 24, lines 1160–1202; LM18 (54), printed p. 51, lines 2003–2014 | mod-two matrices and integral check differential agree; integral hat/bar signs remain under uncertified KM07 |
| 10.1 | Man03 §5, printed pp. 904–906, lines 680–755 | index-pair and equivariant construction in the finite-dimensional setting agree, with C01 |

Additional source comparisons included PT20 Lemmas 4.11–4.14, printed pp. 24–25, and AK22 Introduction, printed pp. 5–6. The former is a torus mutation argument and is not silently treated as a general-surface theorem. The latter establishes the smooth convex capacity agreement; the sandwich in the README supplies its convex nonsmooth consequence.

### Supplier and library evidence

The table resolves citations in the changed sections. Paths in its notes are relative to `TauCetiRoadmap/`; line numbers refer to the read main version.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | HeegaardFloer §4.1 | yes | symplectic foundations | `HeegaardFloer/README.md:2553` |
| 1.4 | HeegaardFloer §4.6f | yes | yes, nonsqueezing | same file, line 3292; absent from a local Needs line, R03 |
| 5.1 | ContactGeometry §5.3 | yes | yes, one-jet graph criterion | `SymplecticGeometry/ContactGeometry/README.md:679` |
| 6.2 | CotangentLagrangian §2.2 | yes | yes, exactness and primitives | `SymplecticGeometry/CotangentLagrangian/README.md:417` |
| 6.2 | CotangentLagrangian §4.7 | yes | compact Lagrangian neighbourhoods; the disk-and-collar extension uses the separate PT20 argument | same file, line 1121 |
| 6.2 | HamiltonianReduction §R1a.1 | yes | only compact ambient manifolds | `SymplecticGeometry/HamiltonianReduction/README.md:477`; R04 |
| 8.3 | SmoothBundlesConnections §B4.2 | yes | yes, inverse-pullback gauge action | `SmoothBundlesConnections/README.md:1247` |
| 8.3 | SeibergWittenTheory §1.2 | yes | four-dimensional spinor comparison | `SeibergWittenTheory/README.md:177` |
| 8.3 | SeibergWittenTheory §4.1 | yes | four-dimensional Sobolev comparison, not a three-dimensional construction | same file, line 551 |
| 8.3 | SeibergWittenTheory §4.3 | yes | four-dimensional Coulomb comparison; local three-dimensional assertion cites LM18 | same file, line 591 |
| 8.4 | SpinGeometry §6.1 | yes | yes, compatible-connection Dirac operator | `SpinGeometry/README.md:1905` |
| 8.4 | SeibergWittenTheory §1.4 | yes | curvature normalization | `SeibergWittenTheory/README.md:225` |
| 10.2 | GeneralizedCohomology §2.4 | yes | nonequivariant stable category | `GeneralizedCohomology/README.md:551` |
| 10.2 | GeneralizedCohomology §5.1 | yes | finite spectra | same file, line 3403 |
| 10.3 | SpinGeometry §6.3 | yes | yes, spin Lichnerowicz formula | `SpinGeometry/README.md:2037` |

Opened at the pin: `TauCeti.SmoothTwoForm.IsSymplecticMap`, `TauCeti/Geometry/Symplectic/Manifold/SymplecticMap.lean:96`, has the form-preservation equation and explicitly no regularity assumption. `Manifold.IsSmoothEmbedding`, `Mathlib/Geometry/Manifold/SmoothEmbedding.lean:70`, adds immersion and topological embedding; it does not add properness, relevant to R02. `TauCeti.IsHZNormalized`, `TauCeti/Geometry/Symplectic/Capacity/HoferZehnder.lean:119`, requires compact support and vanishing on a nonempty open subset of the specified domain. `TauCeti.DGAlgAugmentation`, `TauCeti/Algebra/Homology/DG/Algebra/Augmentation.lean:58`, targets the base ring concentrated in degree zero. The design's regrading/coefficient distinction is retained.

The ownership search used the roadmap service on open heads and main for relative Euler numbers, compressing disks, FR indices and equivariant Conley indices. The similarly named Euler numbers in Seifert-fibration roadmaps concern circle fibrations rather than arbitrary rank-two bundles on surfaces. No second copy of this roadmap was established. The five plan entries called gaps assign local numbered sections, not an unowned demand on a later supplier. There are no supplier-addition files.

Overlap check: read EmbeddedContactHomologyDictionary, BauerFurutaInvariants, SymplecticGeometry, SkeinLasagnaModules, SurfacesInFourManifolds, WrappedFukayaCategoriesDictionary, HeegaardFloer and DGFloer; ECH owns the three-dimensional relative-link and plane-field cases; SurfacesInFourManifolds owns normal-bundle relative Euler numbers; WrappedFukayaCategoriesDictionary owns finite-type Liouville objects, branes and wrapped complexes; HeegaardFloer owns nonsqueezing; DGFloer owns Hamiltonian dynamics and the contractible capacity; SymplecticGeometry's subroadmaps own the underlying symplectic/contact geometry. Bauer–Furuta's four-dimensional monopole map and skein lasagna fillings are different objects.

The dependency check returned:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 67 roadmaps, 245 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither output establishes mathematical coverage of suppliers. No automatic finding was set aside.

Downstream use: ellipsoid capacity vocabulary, 5 clauses: area-indexed domain → §1.1; embeddings → §1.2; positive action → §2.1; minimum → §2.2; convex-body capacity comparison → §2.2's smooth approximation sandwich.

Downstream use: Legendrian algebra and augmentations, 5 clauses: chord generators → §5.1; degrees → §5.3; ring and differential → §5.4; cohomological comparison → §5.4 and DGAInfinity §1.1; augmentations → §5.5 and `TauCeti.DGAlgAugmentation`.

Downstream use: circle-equivariant SWF, 6 clauses: rational homology sphere → §8.1; Coulomb slice → §8.3; functional → §8.4; downward finite-dimensional flow → §10.3; index/desuspension → §§10.1–10.2; rational grading correction → §10.3, Man03 §6. This records the providers, not certification of every analytic theorem they cite.

Filed text: 25 definition entries across 3 filed layers compared; departures: none established beyond previously recorded mathematical corrections. In the filed text of board issue 41461, the convex-body comparison is now covered by §2.2, surgery by §6.2, and branes and Floer cochains by the named WrappedFukayaCategoriesDictionary ownership citations. The prior corrections to disconnected blowups, completion and the flow sign remain in force. Historical supplier-attribution limitations are listed below.

Source independence: 20 selected passages compared with 14 sources; no copied nonmathematical passage established. Largest share KMOS07, 27 of 205 source-key mentions before References, counting repeats. Its outline, printed p. 3, lines 100–124, organizes surgery and nonvanishing applications rather than this dictionary. Layers 8–9's configuration-to-functional-to-flow order is forced by their Needs. No arrangement finding is established.

Research link: MSi25 Theorem A uses full fillings for symplectic embeddings; Pascaleff–Tonkonog (2020), §4.5, develops Lagrangian mutation; Kronheimer–Mrowka–Ozsváth–Szabó (2007), introduction, uses monopole Floer theory for lens-space surgeries. These links follow from opened sources, not a proposed new application.

Scope: mainstream mathematics — symplectic and low-dimensional topology. Man03, Geometry & Topology 7 (2003), is verified from its cached published header. Prior verified publisher records for GH18, Algebraic & Geometric Topology 18 (2018), and KMOS07, Annals of Mathematics 165 (2007), are retained for the capacity and monopole headline facts.

## Beyond the filed text

The auxiliary domain and capacity axioms, relative Euler theory, arbitrary-dimensional weighted links, FR and loop-space definitions, front projections, rational-homology-sphere foundations and equivariant suspension categories support the filed dictionary. This repair adds a balanced surgery model and its explicit graph construction, the convex-body sandwich, a triple-point negative control and a cofinal suspension index set. R01, R02 and R05 concern additions in the surgery derivation, not requirements to restore false filed mathematics.

## Not verifiable

- EH90, FR78, Che02, HZ94 and KM07 remain settled as uncertified. Their unread primary statements, in particular the integral hat/bar differential signs, are not certified here. No new missing-source request was made.
- The general-surface independence of all surgery data, the full tame/Morse–Bott perturbation interfaces, and the Pin(2) and cyclic-action extensions were not fully certified from their primary proofs. PT20 Lemma 4.11 was read with its torus hypotheses intact.
- AK22 states that a capacity extension to arbitrary open sets exists; the opened introduction does not identify it with the particular supremum over geometrically star-shaped subsets used in §2.2. The convex-body sandwich was verified; equality of that extension with the named SH capacity on every nonconvex open set is not certified.
- The current section gate resolved citations, and the changed-section supplier table above records independent readings. A complete hypothesis audit of every unchanged supplier citation and every historical supplier attribution in the filed text is not claimed.
- A source-author identity comparison could not be completed because the filing operator's mathematical identity was not supplied. Copyright comparisons do not extend to unread primary sources.
- No Lean acceptance file exists at this design stage; elaboration and padding probes were unavailable.

## Source issues

- none

## For the human reviewers

- EH90, FR78, Che02, HZ94 and KM07 remain uncertified under their settled access status; this review does not certify their unread statements.
- The analytic and larger-group limitations under Not verifiable remain unresolved; the passing section and dependency checks do not certify them.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "42dff5b3195ad3874c894d060766674aedb83cb7", "job": "REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~3", "model": "gpt-6-astra", "supplier_gaps": "add", "worker": "chris-4"} -->
