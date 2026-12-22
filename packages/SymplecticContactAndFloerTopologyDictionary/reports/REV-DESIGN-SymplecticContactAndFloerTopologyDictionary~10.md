<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41651#issuecomment-7938762746 -->
Review (codex) of 18b81c4

Verdict: needs_changes

**Source independence:** 20 passage comparisons across 13 cached sources, with no non-forced copied prose identified; largest share KMOS07, 31 of 245 source-key mentions before References (a repeatable proxy for locator share). The previous contents comparison with KMOS07 is retained: its §4 progression is dependency-forced in Layers 8–9, while capacities, relative classes, Legendrian fillings and stabilization have independent scopes. No new layer or source-ordered sequence was introduced by the repair.

**Research link:** the capacity strand supplies the language of Artstein-Avidan–Ostrover (2008); the Legendrian strand supplies Ekholm–Honda–Kálmán's (2016) exact cobordisms; the gauge strand supplies Kronheimer–Mrowka–Ozsváth–Szabó's (2007) lens-space surgery theory and Manolescu's (2003) stable invariant. Evidence: AAO08 Theorem 1.3, EHK16 §1, KMOS07 introduction and Man03 §6.

**Scope:** mainstream mathematics — symplectic and low-dimensional topology; headline sources AAO08, IMRN 2008, rnn044; KMOS07, Annals of Mathematics 165 (2007); Man03, Geometry & Topology 7 (2003). Venues verified from publisher records for the first two and printed running heads for Man03; recent preprints use these established notions.

1. **F01** (P1) Strands and Maslov potentials must distinguish the two preimages of a front crossing.

   The definition identifies branches that must carry independent potential values, so it cannot supply the intended graded Legendrian algebra. In `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`, §5.1, lines 685 and 692–693, the front is explicitly its image, and a strand is a component of that image minus the cusps. At a transverse crossing this component contains both branches and is not the graph of a function. Section 5.3, lines 741–743, then defines an ordinary potential on this same front minus its cusps, whereas its base-pointed potential correctly lives on the Legendrian preimage. The distinction matters: EN18 Remark 3.4, printed pp. 11–12, lines 464–475, defines the potential on the Legendrian with cusp preimages and basepoints removed, and evaluates it separately on the two strands.

   For a local witness take front branches `z=0` and `z=x`. Their Legendrian lifts are `(x,0,0)` and `(x,1,x)`: at the crossing the lifts are the distinct points `(0,0,0)` and `(0,1,0)`. On every small puncture-free front neighbourhood their images form one connected X, with two z-values for each nonzero x. Potentials 0 and 1 on the lifted branches are valid locally; no function on the front image can have both values at its single crossing point. These branches can belong to two rotation-zero components, whose potentials §5.3 expressly allows one to shift independently. Its crossing degree can consequently be `0−1=−1`, while identification of the branches forces `0`. This is a carrier error, not a choice of grading sign.

   The smallest repair is to define a strand as a connected component of `Λ` minus the preimages of the front cusps, viewed through its front projection. Define the ordinary Maslov potential on that preimage as well, just as the base-pointed definition already does; use local graph branches when discussing crossings. Update the corresponding descriptions in `plan.json`. On the witness the repaired carrier has two points over the crossing and admits the values 0 and 1, preserving both the graph description of each branch and the independent component shifts. No section needs to move or disappear.

**Summary.** The previous finding about CW's partial family of compressible curves is repaired. One definition still needs correction: taking strands in the front image joins distinct branches at crossings and gives the wrong domain for Maslov potentials. There is one P1 finding, no small corrections and no format notes; both dependency checks pass.

## Previous findings

| previous finding | status | repaired passage and evidence |
|---|---|---|
| F01 (called R01 in the previous adversarial table), CW family versus a full basis | repaired | §6.3 now says “a canonical family `S` of `ℓ` embedded curves” whose classes are “linearly independent”, and explicitly says it “need not be a compressing system in the sense of §6.2”. CW Theorem 1.1, pp. 3–4, Proposition 3.31, p. 35, and §3.9, p. 36, support the completion and the distinction. |

The repair's new Check computes `b−ℓ+t−1` frozen variables for connected L. The exact sequence gives an injection of absolute homology with free cokernel `ker(ℤ^t→ℤ)`, so the two-step integral completion is legitimate. The corresponding §6.3 plan statement and tests retain this distinction. Other uses in §6.2 and its intersection-matrix Check still mean a full basis. No previous finding was marked not actionable, and there were no maintainer notes.

## Verified sound

The design has 10 layers and 39 targets. The repair reports 153 tests. There is no `Suggested.lean` at this design stage: elaboration is **not available (this lane does not elaborate; say so in the report)**. Consequently no passing Lean build, binder inspection, import validation or one-tactic probe is claimed. The plan's API names are proposals rather than declarations in an acceptance file. No executable algorithm, admitted data definition, option override or machine path was found in the reviewed mathematical text.

The three Summary headlines are the ellipsoid action/minimum formula, the Chern–Simons–Dirac gauge-change formula, and the exclusion of irreducible trajectories at the wrong reducible ends. A future acceptance file must assess these actual statements, without scalar substitutes or Check padding. The current report does not certify that future file.

### Adversarial computations

Rows below cover all seeded targets, the headlines, the repair and R01, plus sections not covered by a computed row in the previous report. Previously computed rows for unchanged Euler twisting, surgery balance, completion, spectral boundary conditions and stable-versus-space objects remain applicable. Numerical models test the stated conventions and distinguish wrong definitions; they are not independent proofs of analytic existence or invariance.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 model domains | E(1,2), E(2,1), equal axes | volumes 1 and 1; first-axis point with π\|z\|²=3/2 is outside E(1,2), inside E(2,1); sequence 1,2,2,3,4,4 | inclusion needs coordinatewise inequalities, not volume | none |
| 1.1 infinite axis | E(1,∞) | first-axis area 1, second-axis unrestricted; sequence 1,2,3,… | cylinder convention agrees | none |
| 1.2 capacity normalization | E(1,2); symplectic squeeze diag(2,1/2) | ball lower bound 1 = cylinder upper bound 1; Euclidean inradius changes 1→1/2 and πρ² changes π→π/4 | capacity differs from inradius | none |
| 1.2–1.4 relative normalization | bounded/unbounded multiplier d | d(B(1))=π, d(Z(1))=2π, d(E(1,2))=1 | 1-normalized does not determine cylinder value | none |
| 2.1 action, first headline | E(1,2), coordinate circles, mixed period 2 | actions 1,2; mixed orbit action 2Σπ\|z_j\|²/a_j=2; reversed action −2 | positive orientation and period agree | none |
| 2.1 nonsmooth body | unit polydisc face circle | normal-cone condition holds; action (1/2)·2π=π | corners allowed | none |
| 2.2 least action | closed E(1,2), dilation 2 | minimum 1; dilated minimum 4=2²·1 | capacity scaling agrees | none |
| 2.2 approximation | s=1/2,t=2, E(1,2) | sandwich bounds 1/4≤1≤4, tending to 1 as s,t→1 | smooth approximation preserves equality | none |
| 2.3 FR index | empty space, free orbit, weighted S³, fixed point | indices 0,1,2,∞; on S³, u≠0 and u²=0 rationally | shift and coefficients matter | none |
| 2.3 finite stabilizer | S¹/(ℤ/2) | rational positive-degree cohomology 0 gives index 1; integral u^k≠0 for all k gives ∞ | rational choice justified | none |
| 2.4 loop action | unit coefficient, modes −1,0,2 | integral action −π,0,2π equals quadratic action −π,0,2π; mode 2 stabilizer ℤ/2 | signs and finite stabilizers agree | none |
| 2.4 pseudo-index | identity deformation | h(ξ)∩S⁺=ξ∩h⁻¹(S⁺)=ξ∩S⁺ | moving-set conventions match for identity; inverse generality is cited | none |
| 2.5 EH capacities | ball in ℂ², k=1,2,3; unit polydisc | ball π,π,2π; polydisc π,2π,3π | repetitions essential | none |
| 3.1 embedding function | unit-area ball, x=1,4 | x=1 lower=upper=1; x=4 bounds 2≤c≤4; rescaling ω by 2 gives c/2 | volume and scaling agree | none |
| 3.2 full filling | ball into itself or P(1,1) | self volumes 1/2=1/2; polydisc volume 1 but embedded ball volume ≤1/2 | second is not a full filling | none |
| 3.4 stabilization | N=0,1, form doubled | N=0 returns c_X; nonempty target volume ∞ for N=1; doubling form divides infimum by 2 | no finite volume bound survives | none |
| 5.1 strands | z=0 and z=x | 2 lifted points versus 1 image crossing; 2 local graphs versus connected X | definition identifies branches | R01 |
| 5.1 Reeb chords | standard unknot; three local branches 0,1+x²,2+2x² | unknot length 2, gap second derivative −6; triple-point pairwise second derivatives 2,4,2 and chord lengths 1,1,2 | pairwise transversality alone is insufficient | none |
| 5.2 classical invariants | standard unknot and zigzag | tb=0−2/2=−1, rot=(1−1)/2=0; extra two cusps change tb by −1, rot by ±1 | cusp correction necessary | none |
| 5.3 potential domain | crossing branch values 0,1 | lift permits degree −1; identified image forces degree 0 | ordinary and base-pointed carriers disagree | R01 |
| 5.5 augmentation | unknot, ∂a=1+t⁻¹ | ε(t)=−1 gives 0 over ℚ; ε(t)=1 gives 0 over 𝔽₂; t=1 over ℚ gives 2≠0 | coefficient/basepoint dependence correct | none |
| 6.1 exact cobordism | trivial cylinders, glued ends | e^sα restricted to cylinder=0, primitive=0, glued constants 0=0 | exactness Check agrees | none |
| 6.3 partial basis repair | b=3,ℓ=2,t=1; b=2,ℓ=2,t=4 | relative ranks 3,5; frozen counts 1,3; full-basis misreading of first gives 0 | repaired count retains absolute frozen directions | none |
| 6.3 completion | t=1,2,3, connected L | cokernel ker(ℤ^t→ℤ)=0,ℤ,ℤ² | free cokernel permits splitting | none |
| 6.3 functions versus values | disc framings 2,3; 𝔽₂ | forward 2/3, reverse 3/2, product 1; over 𝔽₂ value 1 satisfies X−1=0 | values are not independent functions | none |
| 7.1 Liouville field | cotangent bundle; open unit disc | cotangent flow (q,p)→(q,e^t p) exists for all t; disc point radius 1/2 exits at t=2log2 | completeness separates examples | none |
| 7.2 polygons | triangle with vertices (0,0),(1,0),(0,1), λ=xdy | area=1/2; along x+y=1 integral ∫₀¹(1−y)dy=1/2, other edges 0; primitive telescoping sum=1/2 | energy sign agrees | none |
| 7.2 domain parameters | triangles and quadrilaterals | dimensions 3−3=0 and 4−3=1 | associahedron indexing agrees | none |
| 8.2 Clifford convention | ρ(e_j)=iσ_j, Pauli matrices | each square −I; product i³σ₁σ₂σ₃=I; negating all gives −I; trace(bI)=2b | orientation and determinant factor agree | none |
| 8.3 gauge action | S³, reducible/nonzero spinor; disconnected pair | stabilizers S¹/{1}; on S³⊔S³ with second spinor zero, stabilizer {1}×S¹ | connectedness used correctly | none |
| 8.3 Coulomb projection | a=dh, mean(h)=0 | Gd*a=h; a−dGd*a=0; d*0=0 | projection sign agrees | none |
| 8.4 gauge-change headline | cup pairing 2 | (1/2)(2πi)(−2πi)·2=4π²; 2π²·2=4π²; torsion pairing=0 | factor and sign agree | none |
| 8.5 blow-up | one and two components | one global unit spinor supported on first leaves S¹ stabilizer; two unit spinors give stabilizer {1} | product repair essential | none |
| 9.1–9.2 reducible-end headline | λ=1,−1, multiplicity 2 | r(t)=r₀e^(−t) diverges at negative end; r₀e^t diverges at positive end; repeated eigenspace gives CP¹ with 2 real tangent dimensions | end exclusion and degeneracy agree | none |
| 10.1 Conley index | ẋ=−x, ẋ=x | attracting pair (D,∅) gives S⁰; repelling pair (D,∂D) gives S¹ | disjoint basepoint and sign required | none |
| 10.2 suspension | (S⁰,1), (S¹,1) | H_(−1) of first=ℤ, of a space=0; second desuspends to S⁰ | stable objects need not be spaces | none |
| 10.3 stable normalization | l=−1 downward flow | ẋ=x gives index S¹; desuspension by ℝ gives S⁰; wrong flow gives S⁻¹ | correct flow sign | none |
| 10.3 splitting | p=3, twist by primitive cube root | cube of corrected lift=1; fixed spinor dimension changes 1→0 under twist | splitting is genuine data | none |

### Seeded source sample

All entries refer to the cached versions recorded in the manifest, not page counters substituted for printed pages. Secondary citations do not certify the unread original works.

| sampled target | source read | outcome |
|---|---|---|
| 1.1 | GH18 §1, equations (1.1)–(1.4), pp. 3–4 | closed domain convention and repeated multiple sequence support the open/closed distinction |
| 1.2 | ABE25 §1, pp. 1–2; GH18 §1, p. 3 | intrinsic versus ambient symplectomorphism monotonicity and π normalization distinguished |
| 2.1 | HK19 Definition 2.1 and §2.3, pp. 6–7; AAO14 Definition 2.6 and Proposition 2.7, pp. 7–9 | W¹,² and piecewise-smooth conventions distinguished from the dictionary's absolutely continuous convention |
| 2.2 | AAO14 Proposition 2.7; AAO08 Theorem 1.3; AK22 Introduction (3)–(4) and Corollary, pp. 5–6 | minimum/action and smooth convex comparison supported; nonsmooth extension uses the explicit sandwich |
| 2.3 | GR24 §1.2, p. 3, and §2.2, p. 6 | source uses exponent k rather than k−1; README explicitly records its index shift; FR78 remains uncertified |
| 2.4 | GR24 §1.2, pp. 2–3 | Fourier norm and Γ conditions, including A_H≤0 cutoff, found |
| 2.5 | CHLS07 §2.3.1; GH18 equations (1.3)–(1.4) | Hamiltonian class and ball/cylinder/ellipsoid/polydisc formulas found; EH90 remains uncertified |
| 3.1 | MSi25 §1.2b, equation (1.2.3), p. 6 | reciprocal scaling and closed ellipsoids found |
| 3.2 | MSi25 Theorem A, p. 8 | full filling is arbitrarily close volume, not attainment |
| 3.4 | MSi25 equation (1.3.1), p. 8 | product stabilization and reciprocal scaling found; N=0 is the direct definition extension |
| 6.1 | EHK16 Definition 1.1 and §1.2, p. 2 | whole-end constants and compact core agree |
| 7.2 | GPS20 §3.2, pp. 39–42, equations (3.31)–(3.34) | cylindrical exact setting, universal ends and compatible domain-dependent data found; README identifies the narrower K=0 source setting |
| 8.3 | LM18 §§3.1–3.2, pp. 27–28, equation (23) | gauge action and normalized Coulomb projection agree |
| 10.1 | Man03 §5, pp. 904–906, Theorem 4 | index-pair clauses and attracting/repelling normalization agree; stated source existence setting is finite-dimensional manifolds |
| 10.3 | Man03 §6, pp. 907–910, equation (6) | finite-dimensional index, desuspension and rational correction match; previous computed spectral-domain/splitting checks retained |

The repaired §6.3 was additionally compared with CW §1.2, Theorem 1.1, Proposition 3.31 and §3.9. EN18 §3.1 and Remark 3.4 were opened for R01. The supplemental fresh wording comparisons include §§5.1, 5.3, 5.5, 6.3 and 10.2. No fetched source was added and the manifest was not edited.

### Suppliers and ownership

Every supplier name and section was passed through the current resolver; it found no cross-roadmap citation missing. Its external Lean-name test was unavailable, so it is not evidence that all library names exist. Direct pin reads included `Manifold.IsSmoothEmbedding` in `Mathlib/Geometry/Manifold/SmoothEmbedding.lean:70`, `Flow` in `Mathlib/Dynamics/Flow.lean:85`, `TauCeti.SmoothTwoForm.IsSymplecticMap` in `TauCeti/Geometry/Symplectic/Manifold/SymplecticMap.lean:96`, `TauCeti.IsDGAlgebra` in `TauCeti/Algebra/Homology/DG/Algebra/Defs.lean:155`, and `TauCeti.SmoothTwoForm.IsContractibleHZAdmissible` in `TauCeti/Geometry/Symplectic/Capacity/HoferZehnder.lean:196`. Smooth embedding includes immersion and topological embedding; the symplectic-map predicate alone supplies no smoothness. Flow supplies continuity/action laws, no local compactness or Hausdorffness. DG degree is +1, and HZ admissibility excludes only contractible fast loops. The README supplies or distinguishes these conditions.

Changed-section citations were opened on main. Paths below mean `TauCetiRoadmap/<name>/README.md`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3 | SmoothBundlesConnections §B5.2 | line 1446 | yes | flat transport, relative-endpoint homotopy invariance and associated vector bundles |
| 6.3 | AlgebraicTopology §2.1 | line 300 | yes | relative quotient and short exact sequence of chain complexes |
| 6.3 | AlgebraicTopology §2.6 | line 393 | yes | local systems, pair/triple sequences and connecting maps |
| 6.3 | AlgebraicTopology §6.4 | line 2777 | yes | integral duality and boundary/triad forms |
| 6.3 | ClusterAlgebras §1.1 | line 734 | yes | skew-symmetrizable exchange matrices, including symmetrizer all ones |
| 6.3 | ClusterAlgebras §1.2 | line 820 | yes for seed formalism | geometric identification is cited separately to CW |

Object searches in the roadmap index covered merodromy, equivariant Conley index and relative Euler number. Searches at both library pins covered Legendrian, Maslov, Conley and Ekeland objects. The previous review's wider duplication audit remains background evidence, not a fresh certification of every declaration. The board-package index was read before checking absence; no second copy was identified. The five plan supplier-extension records locate their content in §§4.1, 4.2, 8.1, 10.1 and 10.2, rather than promising an absent supplier. No new addition is part of this repair.

Overlap check: read EmbeddedContactHomologyDictionary (pull request 6433), BauerFurutaInvariants (7220), SkeinLasagnaModules (3777), SymplecticGeometry, SurfacesInFourManifolds, WrappedFukayaCategoriesDictionary, HeegaardFloer and DGFloer; shared objects belong to EmbeddedContactHomologyDictionary for three-dimensional relative classes, SurfacesInFourManifolds for normal Euler numbers, WrappedFukayaCategoriesDictionary for finite-type Liouville manifolds/branes/complexes, HeegaardFloer for nonsqueezing and analytic trajectories, and DGFloer for Hamiltonian dynamics and symplectic homology. The dictionary states its wider variants. BauerFurutaInvariants owns the four-dimensional monopole-map invariant, not the three-dimensional flow invariant; SkeinLasagnaModules owns labelled-surface skein modules, not exact Lagrangian fillings. SymplecticGeometry delegates the cited foundations to its constituent roadmaps.

The dependency check returned:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 75 roadmaps, 269 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 16c7d08e5847 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: ellipsoid action and minimum, 5 clauses: finite positive axes → §1.1; normal-cone loops → §2.1 and ConvexAnalysisAndDuality §3.7; action → §2.1 and DGFloer §6.1; periods → §2.1; minimum → §2.2 with cited existence.

Downstream use: gauge-change formula, 5 clauses: Spinᶜ connection → §8.2; gauge action → §8.3; functional → §8.4; determinant factor → §8.2 and SeibergWittenTheory §1.4; torsion evaluation → AlgebraicTopology §§2.1, 6.4.

Downstream use: reducible-end exclusion, 4 clauses: blown-up space → §8.5; normal eigenvalue → §9.1; asymptotic trajectory → §9.2; radial ODE exclusion → §§9.1–9.2. The computed exponential witness verifies the direction.

Filed text: 25 sections compared; departures: none.

The filed text of board issue 41461 is carried through the same section mapping as the previous review: capacities in §§1.3–2.5; embedding/filling/staircase/stabilization in §§3.1–3.4; relative Chern numbers in §§4.1–4.3; potentials/algebra in §§5.3–5.4; surgery/merodromy in §§6.1–6.3; Liouville/polygons in §§7.1–7.2; branes/complexes by citation of WrappedFukayaCategoriesDictionary; configurations/CSD/blow-up in §§8.3–8.5; trajectories/complexes/homology in §§9.1–9.4; SWF in §§10.1–10.3. The changed merodromy passage is `corrected: F01`, preserving the documented earlier correction of the unrestricted cluster assertion. R01 concerns a mathematical carrier defect, including wording inherited from the filed Maslov-potential section; fidelity does not make it correct.

## Beyond the filed text

The design supplies model domains, normalization and minimax foundations, general Euler/weighted-link interfaces, front and augmentation conventions, rational homology spheres and suspension categories, with separating examples. This repair adds the distinction between CW's partial family and a full compressing system, the two-step integral completion and its frozen-variable count.

## Not verifiable

- EH90, FR78, Che02, HZ94 and KM07 are settled uncertified works. Their original text was not available; in particular the original EH capacities, FR index and integral monopole signs are not independently certified here. No replacement key or repeated request was made.
- Lean elaboration, inferred-binder inspection and one-tactic probes are unavailable in this design lane. No acceptance file is certified.
- Fresh semantic supplier inspection was concentrated on the repaired §6.3; the other citations have current existence resolution and the prior review's audit, not a new clause-by-clause semantic audit of every supplier body. The resolver expressly did not check external Lean names; only the pin reads identified above are freshly certified.
- For unchanged mathematics, computed rows in the preceding report were retained where available. Neither that reuse nor the present finite examples constitutes a proof of the cited analytic compactness, transversality, invariance or APS theorems.
- The supplied material does not establish the author's publication identity; no personal-mathematics attribution is inferred from an account name.

Automatic checks set aside as false positives: none.

Source independence: 20 passage comparisons across 13 cached sources, with no non-forced copied prose identified; largest share KMOS07, 31 of 245 source-key mentions before References (a repeatable proxy for locator share). The previous contents comparison with KMOS07 is retained: its §4 progression is dependency-forced in Layers 8–9, while capacities, relative classes, Legendrian fillings and stabilization have independent scopes. No new layer or source-ordered sequence was introduced by the repair.

Research link: the capacity strand supplies the language of Artstein-Avidan–Ostrover (2008); the Legendrian strand supplies Ekholm–Honda–Kálmán's (2016) exact cobordisms; the gauge strand supplies Kronheimer–Mrowka–Ozsváth–Szabó's (2007) lens-space surgery theory and Manolescu's (2003) stable invariant. Evidence: AAO08 Theorem 1.3, EHK16 §1, KMOS07 introduction and Man03 §6.

Scope: mainstream mathematics — symplectic and low-dimensional topology; headline sources AAO08, IMRN 2008, rnn044; KMOS07, Annals of Mathematics 165 (2007); Man03, Geometry & Topology 7 (2003). Venues verified from publisher records for the first two and printed running heads for Man03; recent preprints use these established notions.

Publication evidence: [AAO08 publisher record](https://academic.oup.com/imrn/article-abstract/doi/10.1093/imrn/rnn044/697105), [KMOS07 publisher record](https://annals.math.princeton.edu/2007/165-2/p03). Lowest interfaces meet the pinned library's smooth embeddings, symplectic maps, continuous flows and DG algebras; the analytic objects above them remain substantial library work.

## Source issues

- **Misprint** in EN18 at Remark 3.4, printed p. 12: the source says the basepoint degree is twice the rotation number; it should be minus twice the rotation number; affects a stated result.
- **Misprint** in EN18 at Example 3.5, printed p. 12: the source says the standard Legendrian unknot has Thurston–Bennequin number 1; it should be −1; affects a stated result.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "18b81c492319af42ed636d77fdd0a643fe6d6216", "job": "REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~10", "model": "gpt-6-astra", "supplier_gaps": "add", "worker": "chris-4"} -->
