<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41651#issuecomment-7924677361 -->
Review (codex) of 8dabd73

Verdict: needs_changes

**Source independence:** 19 passages compared with 9 sources; no copying finding established. Largest share KMOS07, 27 of 205 source-key mentions before References, counting repeats (a reproducible mention count, not a count of distinct theorems). Its outline, printed p. 3, lines 100–124, was compared: the surgery/nonvanishing/application arrangement differs from the dictionary. Layers 8–10 depend on configurations, then functional and flow, then index; no unforced imitation of that outline was established.

**Research link:** MSi25 Theorem A uses full fillings for symplectic embedding results; CG24 §4.4 uses disk surgery to construct exact fillings; KMOS07's outline connects monopole Floer groups with lens-space surgery. These are links in the opened texts, not applications invented for this review.

**Scope:** mainstream mathematics — symplectic and low-dimensional topology. Man03, Geometry & Topology 7 (2003), is verified from the cached published running heads. GH18, Algebraic & Geometric Topology 18 (2018), and KMOS07, Annals of Mathematics 165 (2007), retain the preceding review's venue verification for capacity and monopole facts.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Chord degrees need not be independent of a base-pointed potential on a connected knot.

   The fourth Check of §5.3 promises independence that fails for the potentials used to define the degrees. In `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md:730`, it says that two potentials of a connected knot differ by a constant. However, the definition at lines 707–711 allows independent jumps at several base points, and the final Check at lines 738–741 itself constructs potentials whose difference is not constant.

   Use the standard unknot and put two base points on its upper strand, on opposite sides of the upper endpoint of its unique chord. Start with upper potential 1 and lower potential 0. Increase the potential by 2 only on the arc between the base points. Both potentials satisfy the cusp rule, and all jumps remain even, as §5.4 requires. The chord degrees are respectively `1−0+1−1=1` and `3−0+1−1=3`; the base-point jumps change from `(0,0)` to `(-2,2)`. Qualify the Check to potentials with the same prescribed jump at every base point (including potentials with no base points). Their difference extends across both cusps and base points and is constant on a connected component. Keep the existing arbitrary-jump definition and its final negative control. EN18 Remark 3.4, printed pp. 11–12, lines 460–475, defines the locally constant function on the complement of both cusps and base points; it supplies no arbitrary-jump independence theorem.

2. **F02** (P2) The cutoff used to define the equivariant Floer flow must preserve the group action.

   The expression defining the equivariant Conley index is not justified for every cutoff allowed in §10.3. In `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md:1495`, the cutoff is only required to be smooth, compactly supported and equal to 1 on `B(3R)`. These conditions do not make `−u(l+p c)` equivariant, whereas §10.1 explicitly requires an equivariant flow.

   Already on the weight-one representation `V=ℂ`, take `l=id`, `c=0`, and choose such a cutoff with `u(a)=1/2` and `u(ia)=1/4` at two points of one circle outside `B(3R)`. Smooth bumps away from that ball give these values. The vector field satisfies `F(ia)=−ia/4`, whereas `iF(a)=−ia/2`. Thus its flow is not circle-equivariant. Require an invariant cutoff, for example a smooth function of the invariant squared norm, and use an invariant cutoff for the larger groups as well. Then `u(gv)=u(v)` gives `F(gv)=gF(v)` directly. This changes neither the flow on the isolating ball nor its index. Man03 §6, printed pp. 907–908, lines 790–813, describes the cutoff and then uses invariance of the resulting flow; the missing requirement must be explicit in this dictionary's construction. Its local agreement with an equivariant field does not make the globally defined flow equivariant.

**Summary.** The five previous findings and the pointed-quotient correction are repaired. Two further findings concern the dependence of chord degrees on base-point jumps and the equivariance required of the cutoff in the Floer homotopy construction. There are no small corrections or format notes. The checks below establish these findings; the limitations listed under Not verifiable prevent this report from being read as a complete certification of the remaining design.

## Previous findings

These statuses refer to the five findings labelled F01–F05 in the preceding repair, and its C01. The quoted text is the repaired README, not a quotation from a source.

| previous item | status | repaired passage and verification |
|---|---|---|
| F01 | repaired | §6.2: “On `µ^{−1}(0) ∖ {0}`” and “has no continuous extension across `0`”; the Stokes Check now excises a disc. Evaluation on `∂v` is `+1/2` and `−1/2` on the two real rays; the omitted boundary term and omitted integral both equal `wind_C(0) πδ`. |
| F02 | repaired | §6.2: “It is closed in `W` if `L` is”. The remote puncture example now records `p∉µ_D(L)` and `p∈closure(µ_D(L))`. The compact replacement preserves closedness when the original surface is closed. |
| F03 | repaired | §1.4 ends “*Needs:* §1.2; HeegaardFloer §4.6f.” The nonsqueezing statement is present at the cited supplier, line 3292. |
| F04 | repaired | §6.2 distinguishes “on a noncompact `W`, HamiltonianReduction §R1a.4” from “on a compact `W`, HamiltonianReduction §R1a.1”. Both sections were reopened; their hypotheses match that division. |
| F05 | repaired | §6.2 uses `(e^{−iφ}x,e^{iφ}y)`. At `(1,0)`, on `(1,0)`, its generator gives contraction `+1=dµ`; the opposite action gives `−1`. |
| C01 | repaired | §10.1: “`N/∅` is `N` with a disjoint fixed base point added”. An attracting interval gives `[-1,1]₊≃S⁰`; a repelling interval gives `[-1,1]/{±1}≃S¹`. |

The revised passages do not reintroduce the old continuity, closedness or moment-sign assertions. The compact and noncompact Hamiltonian citations agree in the section, dependency paragraph and supplier contract. Other occurrences of these patterns were read in the conventions and the local model. The fixed-point quotient with empty fixed exit set now uses the same pointed convention.

## Verified sound

The design contains ten layers and 39 numbered targets. The design and sources were left unchanged. There is no `Suggested.lean` or `metadata.toml` in this design package. Elaboration: **not available (this lane does not elaborate)**. No Lean compilation, one-tactic probe or expanded-binder probe was run; there is no compiler-warning result. The package-stage headline test must address the three Summary facts: the ellipsoid action/minimum formula, CSD gauge change, and exclusion of irreducible trajectories with the stated reducible ends. No substitute Lean declarations were assessed.

### Computed adversarial witnesses

The table covers the sample, the Summary facts, the repaired material and both findings. Rows are computations, not proofs of the cited analytic results. Unchanged computed witnesses from the previous review were recalculated where repeated here.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 domains and sequence | `a=(1,2)`; unit radius four-ball | `vol E=1·2/2=1`; ball volume `π²/2`; ordered multiples `1,2,2,3,4,4` | agrees | none |
| 1.1 strict enlargement | `π|z₁|²=1`, other coordinate zero, scale 2 | old sum `1`, new sum `1/2<1` | closed-to-open inclusion | none |
| 1.2 normalization | finite `E(1,2)` | contained ball area `1`, containing cylinder area `1`; squeeze `1≤c≤1` | agrees | none |
| 1.4 relative converse | bounded/unbounded capacity modification | ball `π`, cylinder `2π`, finite `E(1,2)` value `1` | distinguishes normalization | none |
| 2.1–2.2 ellipsoid headline | coordinate loops of `Ē(1,2)` | periods `1,2`; actions `1,2`; minimum `1` | agrees | none |
| 3.1 volume bound | unit-area four-ball, `x=1` | lower bound `sqrt(1/(2·1/2))=1`; inclusion upper bound `1` | agrees | none |
| 3.2 full filling | ball into `P(1,1)` | maximal ball area `1`, volume `1/2`; target volume `1` | fails fullness as claimed | none |
| 3.4 stabilization | ball at `x=1`, `N=0,1` | product inclusion upper bound `1`; nonsqueezing lower bound `1` | agrees | none |
| 4.1 relative Euler number | trivial line on disc, sections `1,z,conj(z)` | zero counts `0,1,−1`; boundary degrees `0,1,−1` | agrees | none |
| 4.3 twisting | degree-one change of boundary section | Euler increment `1`; weighted formula with weight 1 gives `1` | agrees | none |
| 5.2 classical invariants | standard unknot; one zigzag | `tb=0−2/2=−1`, `rot=(1−1)/2=0`; zigzag gives `tb=−2`, `rot=±1` | agrees | none |
| 5.3 potentials | same unknot, two base points | chord degrees `1` and `3`; jumps `(0,0)` and `(-2,2)` | independence fails | R01 |
| 5.4 algebra | unknot, `t=1` | `∂a=1+1=2` over integers, `0` over `𝔽₂`; `∂²a=0` | agrees | none |
| 5.4 odd square | free odd generator after graded commutator quotient | relation `2a²=0`; mod 2 image `a²≠0`; over rationals `a²=0` | distinguishes integral and rational objects | none |
| 6.1 cylinder | `ℝ×Λ` | pullback `e^sα₀=0`; derivative of constant primitive `0` | agrees | none |
| 6.2 reduced form | `(±t,0)`, vector `∂v` | `u/(2|w|)=±1/2` | discontinuous at origin as repaired | none |
| 6.2 excised Stokes | circle radius `ε`, excision radius `ε/2` | boundary period `πε`; annular integral `πε/2`, omitted contribution `πε/2` | sum `πε` | none |
| 6.2 moment sign | `(1,0)` and real tangent `(1,0)` | `Im(i)=1`, `dµ=1`; reversed action `−1` | agrees | none |
| 6.2 remote puncture | remove `p` outside surgery support | membership at `p`: result `0`, closure `1` | closedness requires hypothesis | none |
| 6.2 balanced primitive | balanced and mirror models | balanced integral `0`, collar mismatch `0`; mirror mismatch `+(1/2)∫Ω₁|w|⁻¹dA>0` | distinguishes exactness | none |
| 8.2 Clifford convention | `ρ(e_j)=iσ_j` | squares `−I`; triple product `+I`; replacing all generators by negatives gives `−I` | agrees | none |
| 8.4 CSD headline | cup evaluations `0,2` | `(1/2)(2πi)(−2πi)m=2π²m`, hence `0,4π²` | agrees | none |
| 8.4 determinant factor | `β=2a` | `−(1/8)∫2a∧2da=−(1/2)∫a∧da` | conversion factor 1 | none |
| 8.5 disconnected blowup | `S³⊔S³`, spinor on first component only | single-radius stabilizer `{1}×S¹`; product-radius stabilizer `{1}×{1}` | product fixes freeness | none |
| 9.1 gradient | unit eigenvector with eigenvalue `λ` | spinor component `λψ−λψ=0`; normal component `λr=0` at `r=0` | agrees | none |
| 9.2 trajectory headline | normal eigenvalues `+1,−1` | solutions `Ce^(−t),Ce^t`; forbidden-end convergence requires `C=0` | agrees with local obstruction | none |
| 9.4 reduced group | `S³`, disjoint grading supports | grading-preserving `j=0`, image `0`, quotient by image of `i` also `0` by exactness | agrees | none |
| 10.1 pointed quotient | attracting and repelling real line | indices `S⁰,S¹`, unstable dimensions `0,1` | agrees | none |
| 10.1 fixed points | sign action, repelling interval | `(N/L)^G` has two points; `N^G/L^G={0}/∅={0}₊` has two points | agrees | none |
| 10.2 indices | `q=0,q′=1` | first legal `k=1`; source multiplicity 1, target multiplicity 0 | nonnegative | none |
| 10.2 rational grading | `q=(0,1/2),q′=(0,0)` | difference not integral; morphism set empty | agrees | none |
| 10.3 downward sign | `l=−1,c=0` on real line | index `S¹`; desuspension by `ℝ` gives `S⁰` | agrees | none |
| 10.3 cutoff | weight-one complex line, `u(a)=1/2,u(ia)=1/4` | `F(ia)=−ia/4`; `iF(a)=−ia/2` | not equivariant | R02 |

### Source sample

Locators below refer to the cached versions recorded in the manifest. No new source was fetched. Where a second reference was not independently checked, the row does not certify it by association with the first.

| sampled target | source passage read | result and limit |
|---|---|---|
| 1.1 | GH18 §1.1, printed pp. 3–4, equations (1.1)–(1.3), lines 71–129 | closed ellipsoid and polydisc normalization and repeated-multiple sequence agree; opening and infinite-axis conventions are explicit extensions |
| 3.2 | MSi25 Theorem A, printed p. 8, lines 300–315 | full filling means arbitrarily close volumes, not an attained volume-maximizing embedding |
| 3.4 | MSi25 (1.3.1), printed p. 8, lines 284–288 | inverse scaling of both axes and the product agree; source takes `N≥1`, dictionary also defines `N=0` |
| 4.1 | Hut14 §3.2, printed pp. 36–37, lines 1468–1495 | relative complex-line zero count agrees; arbitrary real oriented bundles use the Euler-class supplier, not a claim that Hut14 states that generality |
| 5.2 | EN18 §2.2, printed p. 7, lines 268–286 | writhe, cusp correction and rotation sign agree |
| 5.3 | EN18 Remark 3.4, printed pp. 11–12, lines 460–475 | deleted base points and cusp jumps agree; R01 concerns the dictionary's extra independence claim |
| 5.4 | EN18 Definition 3.1, printed pp. 9–10, lines 368–411; Example 3.5, p. 12, lines 483–491 | punctured-disc words, signed Leibniz rule and unknot differential agree; not a new verification of ENS02's full sign theory |
| 6.1 | EHK16 Definition 1.1 and §1.2, printed p. 2, lines 55–82 | end direction, compact core and filling convention agree |
| 6.2 | CG24 §4.4 and Remark 4.5, printed pp. 35–36, lines 1480–1506; PT20 Definition 4.10 and Lemma 4.11, printed p. 24 | embedded disks and embedded attaching curves are essential; CG24 discusses fillings and PT20 tori; neither passage alone certifies every arbitrary-surface independence assertion |
| 8.2 | native Clifford computation above; supplier references inspected in the design | not independently certified from every SpinGeometry and SeibergWittenTheory supplier section this round |
| 8.5 | KMOS07 §4.1, printed pp. 15–16, lines 763–801 | connected blowup and projective boundary fibres agree; product version is the dictionary's extension |
| 9.1 | KMOS07 §4.5, printed pp. 18–19, lines 912–970 | normal signs and nondegeneracy agree; full tame perturbation theory not certified from these paragraphs |
| 9.4 | KMOS07 §4.7, printed p. 24, lines 1200–1226 | three chain-map matrices and stated invariance agree; integral signs and completion require the separate citations |
| 10.2 | Man03 §6, printed p. 907, lines 769–789 | integral-difference condition and suspension/desuspension formulas agree for the circle category; larger-group spectrum comparisons not certified |
| 10.3 | Man03 §6, printed pp. 907–909, lines 790–850 | cutoff and symmetry passages opened; R02; rational correction uses a four-manifold Dirac operator with spectral boundary conditions |

Five further prose comparisons were made at §1.2 against GH18's capacity axioms; §4.3 against Hut14 Exercise 3.2; §5.1 against EN18's front description; §8.4 against KMOS07 §4.2; and §10.1 against Man03 §5. They gave no verified copying finding. This is not a certification of unread source passages.

### Suppliers and ownership

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | HeegaardFloer §4.6f | main | yes | `TauCetiRoadmap/HeegaardFloer/README.md:3292`: ball-to-cylinder nonsqueezing, `n≥1`, positive radii |
| 6.2 | CotangentLagrangian §2.2 | main | yes | `TauCetiRoadmap/SymplecticGeometry/CotangentLagrangian/README.md:417`: exactness and primitives |
| 6.2 | CotangentLagrangian §4.7 | main | neighbourhood theorem, not the whole disk-pair generalization | same file, line 1121; the extra local argument is explicitly attributed to PT20 |
| 6.2 | HamiltonianReduction §R1a.1 | main | yes, compact case | `TauCetiRoadmap/SymplecticGeometry/HamiltonianReduction/README.md:477`, compactness at line 484 |
| 6.2 | HamiltonianReduction §R1a.4 | main | yes, noncompact case | same file, line 632: common compact support, `Ham_c` |

At the pin, `Manifold.IsSmoothEmbedding` in `Mathlib/Geometry/Manifold/SmoothEmbedding.lean:70` has immersion and topological-embedding fields; it does not assert properness. `Flow` in `Mathlib/Dynamics/Flow.lean:85` has continuity, the addition law and time-zero identity; it supplies no group equivariance. These distinctions support the repaired closedness qualification and R02 respectively.

The roadmap service was used for object searches over main and open heads for relative Euler numbers, Conley indices and Maslov potentials. The relative Euler occurrences in GraphManifolds and Seifert-fibration work concern circle-fibration boundary sections; SurfacesInFourManifolds owns the normal-bundle instance. No second-copy finding was established. The five plan records under `gaps` each name this roadmap and an existing local section: §§4.1, 4.2, 8.1, 10.1, 10.2; they are not demands on an absent supplier. There are no supplier-addition files in this design package.

Overlap check: read EmbeddedContactHomologyDictionary, BauerFurutaInvariants, SymplecticGeometry, SkeinLasagnaModules, SurfacesInFourManifolds, WrappedFukayaCategoriesDictionary, HeegaardFloer and DGFloer; ECH owns three-dimensional relative-link classes; SurfacesInFourManifolds owns normal Euler numbers; WrappedFukayaCategoriesDictionary owns finite-type Liouville objects, branes and wrapped complexes; HeegaardFloer owns nonsqueezing; DGFloer owns Hamiltonian dynamics and the contractible capacity; SymplecticGeometry's children own underlying contact and symplectic geometry. Bauer–Furuta's four-dimensional monopole-map invariant and skein lasagna fillings are different objects. No conflicting ownership was established by these scope readings.

Dependency output:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 68 roadmaps, 252 edges, 0 problem(s)
```

Section output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These outputs establish no upward or cyclic dependency detected by the tools; they do not prove that every supplier supplies its claimed mathematical generality.

Downstream use: ellipsoid capacity vocabulary, 5 clauses: area-indexed domain → §1.1; embeddings → §1.2; positive action → §2.1; minimum → §2.2; full-volume comparison → §3.2.

Downstream use: Legendrian algebra, 5 clauses: chords → §5.1; potentials and degrees → §5.3, subject to R01; coefficient ring → §5.4; differential → §5.4; augmentations → §5.5.

Downstream use: circle-equivariant SWF, 6 clauses: rational homology sphere → §8.1; Coulomb slice → §8.3; functional → §8.4; equivariant truncated flow → §10.3, subject to R02; index → §10.1; graded desuspension → §10.2.

Filed text: 25 definition entries across 3 filed layers compared at the topic/placement level; departures: none established by this round's comparison. This line does not certify every historical supplier attribution; see Not verifiable. The filed text is that of board issue 41461. Its brane and Floer-complex entries are carried by the ownership citations to WrappedFukayaCategoriesDictionary; the earlier corrections to disconnected blowups, completion and flow sign remain corrections rather than requests to restore false mathematics.

Source independence: 19 passages compared with 9 sources; no copying finding established. Largest share KMOS07, 27 of 205 source-key mentions before References, counting repeats (a reproducible mention count, not a count of distinct theorems). Its outline, printed p. 3, lines 100–124, was compared: the surgery/nonvanishing/application arrangement differs from the dictionary. Layers 8–10 depend on configurations, then functional and flow, then index; no unforced imitation of that outline was established.

Research link: MSi25 Theorem A uses full fillings for symplectic embedding results; CG24 §4.4 uses disk surgery to construct exact fillings; KMOS07's outline connects monopole Floer groups with lens-space surgery. These are links in the opened texts, not applications invented for this review.

Scope: mainstream mathematics — symplectic and low-dimensional topology. Man03, Geometry & Topology 7 (2003), is verified from the cached published running heads. GH18, Algebraic & Geometric Topology 18 (2018), and KMOS07, Annals of Mathematics 165 (2007), retain the preceding review's venue verification for capacity and monopole facts.

## Beyond the filed text

Auxiliary sections on model domains, relative Euler theory, arbitrary-dimensional weighted links, rational homology spheres, Conley indices and suspension categories make the filed definitions usable. The repaired reduced-form calculation, balanced surgery model and pointed-quotient convention are additional explanatory material. R01 and R02 concern assertions and choices in this elaboration, not deletion of a filed target.

## Not verifiable

- EH90, FR78, Che02, HZ94 and KM07 remain settled as uncertified; no request was reopened. Integral hat/bar signs were not checked against KM07.
- The full arbitrary-surface independence theorem for surgery, the tame and Morse–Bott perturbation interfaces, and the Pin(2) and cyclic-action spectrum comparisons were not fully verified from primary proofs. The opened PT20 statement retains torus hypotheses.
- The complete secondary-locator sample is not certified: ABE25, CGHM18, ENS02 and Ng03 were not independently reopened for every assertion to which the sampled sections attach them. The 8.2 supplier classification claims also remain unverified beyond the displayed Clifford computation.
- A complete hypothesis audit of every unchanged supplier citation, every pinned declaration, and every clause and historical citation in the filed text was not completed. The passing gates and scope comparisons cannot substitute for that audit. In particular this report is not an acceptance certificate for all 39 targets.
- The count of source mentions is exact, but wording comparisons were limited to the passages listed above. A source-author identity comparison could not be completed from the supplied operator identity. The apparent sign slips in the EN18 extraction were not checked against page images, so no erratum is asserted from extraction alone.
- Lean elaboration, headline statability, import checks and padding probes are unavailable at this design stage because there is no acceptance file.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- EH90, FR78, Che02, HZ94 and KM07 retain their settled uncertified access status; this report does not certify their unread statements.
- The remaining mathematical and coverage limitations under Not verifiable require further review before acceptance; the two findings alone already require a repair.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "8dabd738df6e1f84480ab0206745bec0b50690e6", "job": "REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~4", "model": "gpt-6-astra", "supplier_gaps": "add", "worker": "chris-3"} -->
