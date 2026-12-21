<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41651#issuecomment-7920279687 -->
Review (codex) of bf58371

Verdict: needs_changes

**Source independence:** 19 passages compared with 13 sources; no copied nonmathematical passage established. Largest share KMOS07, 23 of 189 source-key mentions before References (including repeated locators). Its construction §§4.1–4.7 was compared with Layers 8–9: configurations, functional, blowup, critical points, trajectories and complexes are connected by explicit Needs edges. The ten-layer organization is not a one-to-one reproduction of that source. This does not certify wording in the five unavailable primary texts.

**Research link:** KMOS07 (Kronheimer–Mrowka–Ozsváth–Szabó, 2007) uses the monopole constructions for lens-space surgery obstructions; Manolescu (2003) uses finite-dimensional approximation for SWF; Gutt–Hutchings (2018) uses the capacity vocabulary for embedding obstructions. These links are supported by the opened source introductions, not inferred from roadmap names.

**Scope:** mainstream mathematics — symplectic and low-dimensional topology; GH18, Algebraic & Geometric Topology 18 (2018), and KMOS07, Annals of Mathematics 165 (2007), verified from publisher records; Man03, Geometry & Topology 7 (2003), verified from the cached published header. These support the dictionary's central constructions.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The finite-dimensional flow has the opposite sign from the desuspension used to define SWF.

   The definition in §10.3, lines 1291–1297 of `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`, takes the flow of a cutoff of `l + p c`, whereas its first sentence and its Conley-index computations require the negative of that field. On the one-dimensional test `l = −1`, `c = 0`, the written field has flow `e^(−t)x`, an attractor with index `S⁰`; the required negative field has flow `e^t x`, with index `S¹`. Desuspension by the negative eigenspace therefore gives `S^(−1)` in the written construction instead of `S⁰`. Man03, introduction, printed p. 890, lines 79–95, explicitly specifies `x′ = −(l + p c)x`. Write that differential equation in §10.3, including the cutoff. It then agrees with §10.1 and with the negative-eigenvalue suspension in the cutoff-independence Check.

2. **F02** (P2) Arbitrary pointed CW complexes do not give the category of finite spectra.

   The last Check of §10.2, lines 1278–1280, identifies the entire category just defined with the Spanier–Whitehead category of finite complexes. But line 1262 permits every pointed space of CW homotopy type. For trivial `G`, take `X = ∨_(n≥1) S¹` and `q = 0`: its suspension spectrum has `H₁ = ⊕_(n≥1) ℤ`, while every finite spectrum has finitely generated integral homology in each degree. The proposed functor does not even land in the claimed target. GeneralizedCohomology §5.1, `TauCetiRoadmap/GeneralizedCohomology/README.md`, line 3403, explicitly uses finite cell spectra and their retracts. Qualify this Check as the finite-CW full subcategory, leaving the general definition intact. The infinite wedge then lies outside the comparison rather than contradicting it.

3. **F03** (P2) Negating degrees does not make the algebra a graded algebra over its entire Laurent coefficient ring.

   The comparison in §5.4, lines 704–705, cannot use the pinned `TauCeti.IsDGAlgebra` over `R_Λ` when base-point variables have nonzero degrees. The declaration in `TauCeti/Algebra/Homology/DG/Algebra/Defs.lean`, lines 148–160, takes homogeneous pieces that are `R`-submodules and a `GradedAlgebra` instance. Mathlib's `Mathlib/RingTheory/GradedAlgebra/Basic.lean`, lines 163–169, makes this a grading by submodules. Since the unit is in degree zero, closure under scalar multiplication puts every element of `R` in degree zero.

   For one base point on a rotation-one component, §5.3 gives `|t| = −2`; after regrading it is `2`, not `0`. The invertible nonzero element `t` cannot lie in both disjoint homogeneous pieces. Compare the general regraded algebra with `TauCeti.IsDGAlgebra` over `ℤ`, and state the comparison over `R_Λ` only when every base-point variable has degree zero. This preserves the general Legendrian definition and works on the rotation-one test.

4. **F04** (P2) The allowed base-pointed potentials need not descend after reduction modulo twice the rotation gcd.

   The last Check of §5.3, lines 663–664, claims every base-point jump is a multiple of `2r`, but the definition at lines 637–640 imposes no such condition. On the rotation-zero unknot put two base points on the same smooth strand and start with its usual integral potential. Add `1` on the arc between these points and `0` elsewhere. This still satisfies every cusp rule and is locally constant on the stipulated complement. Its jumps are `1` and `−1`; their sum is zero, but neither vanishes modulo `0` (the stipulated integral case). Forgetting the base points leaves discontinuities.

   Keep the general base-pointed definition, but state descent exactly when each individual jump vanishes in `ℤ/2r`; note that one base point per component ensures this. The example then correctly fails descent. EN18 Remark 3.4, printed pp. 11–12, lines 461–475, defines potentials on the complement of the preimages of cusps and base points; it does not supply the missing implication for arbitrary extra base points.

5. **F05** (P1) The gauge action on the stated blown-up space is not free for disconnected three-manifolds.

   Sections 8.2–8.5 assume a closed oriented three-manifold, without connectedness. The assertion in §8.5, lines 1058–1062, that the action is free and the boundary fibre is a quotient by one constant circle is false in that scope. Take `Y = S³ ⊔ S³`, a unit spinor supported on the first component, and `u = (1, e^(iθ))`. Then `u⁻¹du = 0` and `uψ = ψ` for every `θ`, so the stabilizer contains `S¹`. For the reducible configuration the stabilizer is `S¹ × S¹`, not one circle; the same defect appears in §8.3, lines 1001–1003.

   State the connected construction explicitly, and retain the filed generality by defining the disconnected theory componentwise, with a radial coordinate for each component and the resulting corners. Alternatively give a separate precise account of the nonfree global blowup; it cannot be called the free Hilbert-manifold quotient written here. With two componentwise unit spinors the displayed stabilizer disappears. This is also a mathematical defect in the unqualified free-action assertion in the filed Blown-up configuration space definition, board issue 41461, rather than a reason to silently narrow the filed scope.

6. **F06** (P2) The Laurent-series identification requires the completion that the definition omits.

   Section 9.3, lines 1156–1159, takes direct sums over generators, and §9.4 takes their homology. Its last Check, lines 1206–1208, then identifies the result with Laurent series finite in the negative direction. KMOS07 Proposition 2.6 is about the completed groups: §2.4, printed pp. 6–7, lines 277–308, distinguishes the direct sums from their filtered completions; Proposition 2.6, lines 417–419, identifies the latter with the Laurent-series module.

   For `S³` with simple perturbed spectrum there are countably many generators. The direct sum over `𝔽₂` is countable as a set, and so is any subquotient; `𝔽₂((U))` is uncountable. In particular `Σ_(n≥0) U^n` is allowed on the asserted right side but has infinite support. Retain the filed uncompleted complexes, add the completed variant and its grading filtration, and attach the cited Laurent-series identification to that variant. Distinguish the notation in §9.4 and `design/plan.json`.

7. **F07** (P2) The weighted-link and relative-Chern constructions have two owners.

   Sections 4.2–4.3 and the ownership paragraph at lines 1391–1393 assign these constructions here without citing the earlier EmbeddedContactHomologyDictionary owner. At the head of pull request 6433, `TauCetiRoadmap/EmbeddedContactHomologyDictionary/README.md`, §1.4, lines 352–376, already defines weighted links and relative classes, their nonemptiness criterion, torsor structure and concatenation. Its §3.1, lines 650–676, defines the relative first Chern number, change of class, twisting and additivity; its ownership list, lines 1492–1498, explicitly claims them. These are actual overlaps, not just common vocabulary.

   The merge order puts EmbeddedContactHomologyDictionary earlier. Cite its §§1.3–1.4 and 3.1 for orbit sets and the three-dimensional cases. Retain here the extension to arbitrary ambient manifolds and arbitrary complex bundles, explicitly stating its agreement with those supplied cases, and adjust both the plan and the supplier contracts. A promise that whichever roadmap merges second will change its ownership is not a single-direction contract. On an orbit set in a contact three-manifold the revised text should invoke precisely one existing definition.

8. **F08** (P2) The comparison with symplectic homology capacity filed for convex domains is missing.

   The Ekeland–Hofer–Zehnder capacity definition in the filed text, board issue 41461, includes agreement on convex domains with the Hofer–Zehnder, first Ekeland–Hofer **and symplectic homology** capacities. Section 2.2, lines 266–270, retains only the first two comparisons; the corresponding plan target does the same. Section 2.5's comparison of a sequence with positive equivariant capacities on star-shaped domains does not state this filed comparison or identify the symplectic homology capacity meant there.

   Carry the missing agreement as a cited fact, with the precise symplectic homology capacity and a locator supporting that version. It need not become a research theorem target in this dictionary. The omission is a fidelity finding, not an assertion that the missing comparison is false. AAO08 Theorem 1.3, printed p. 5, lines 160–167, supports the two comparisons presently written, not the omitted third one.

9. **F09** (P2) The integral commutator quotient is not the rational supercommutative algebra supplied by SymplecticFieldTheory.

   The Check in §5.4, lines 701–703, identifies an algebra over `ℤ[t_i±¹]` with the free supercommutative algebra of SymplecticFieldTheory §0.3. That supplier, `TauCetiRoadmap/SymplecticFieldTheory/README.md`, lines 158–171, works over `ℚ` and explicitly has vanishing odd squares. In the integral graded-commutator quotient an odd generator `a` satisfies only `2a² = 0`. Its square is nonzero: reduction modulo 2 maps it to the nonzero monomial `a²` in `𝔽₂[a]`. The rational supplier instead has `a² = 0`.

   Keep the integral quotient and describe its graded-commutativity correctly. Make the supplier comparison only after rational extension of scalars, with the corresponding Laurent coefficients and grading convention made explicit. This changes neither the integral Chekanov–Eliashberg algebra nor the characteristic-two instance.

**Summary.** Changes are needed: the finite-dimensional SWF flow has the wrong sign, and several definitions and comparisons fail on explicit examples. The design also leaves shared ownership unresolved and omits one filed capacity comparison. There are nine findings, no small corrections and one format note; the verification limitations below are not claims of acceptance.

## N01 — Process descriptions should be removed from the mathematical exposition.

The phrases “filed form” and “filed notions” in §§2.4, 6.3 and Scope and ownership describe document history. Replace them with the mathematical names of the equivalent presentations; retain the comparisons themselves.

## Verified sound

The design and plan were read across all 39 numbered sections. The following table records explicit calculations, not a claim that every analytic theorem cited in those sections was reproved. No earlier review or maintainer notes were supplied. No design file was changed.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 model domains | `E(1,2)`; ball in complex dimension 2 | volume `1·2/2=1`; `N₁…N₆=1,2,2,3,4,4`; ball terms `a,a,2a` | matches | none |
| 1.2 capacities | symplectic squeeze `diag(2,1/2)` | determinant `1`; inradius squares `1` and `1/4`, proposed monotonicity `π≤π/4` false | negative control works | none |
| 1.3–1.5 width and HZ | disc; radial slope `−1/2` | area `πr²`; orbit period `2>1` | normalization and orbit exclusion agree | none |
| 2.1–2.2 action and EHZ | coordinate circles of `Ē(1,2)` | actions `1` and `2`; minimum `1`; reversing gives `−1,−2` | sign fixed | R08 concerns omitted comparison |
| 2.3 FR index | free circle; fixed point; sphere in `ℂ²` | Borel cohomology `ℚ`, `ℚ[u]`, `ℚ[u]/(u²)`; indices `1,∞,2` | shifted convention internally correct | source convention disclosed |
| 2.4 action | unit-amplitude Fourier modes `k=1,−1` | integral `π,−π`; half norm difference `π,−π` | agrees | none |
| 2.5 EH values | `E(1,2)`; ball in dimension 2 | `c₁=1,c₂=2,c₃=2`; ball `a,a,2a` from cited ellipsoid formula | sequence computation agrees | primary EH90 remains unread |
| 3.1–3.2 embedding/full filling | unit-area ball into itself and into `P(1,1)` | self volumes `1/2=1/2`; polydisc volume `1` versus ball supremum `1/2` | full/nonfull tests distinguish | none |
| 3.3 staircase | alternating slopes on dyadic intervals | increment `1/2+1/8+…=2/3`; endpoint limit `5/3`; integer corners have no bounded accumulation | two predicates differ as stated | filed predicate retained under second name |
| 3.4 stabilization | `N=0`, scale `µ=2` | product with a point recovers `c_X`; admissible scaling parameters divided by `2` | agrees | none |
| 4.1–4.3 relative classes | disc; unknot in `S³`; essential circle in `S¹×S²` | degrees `0,1,−1` give Euler numbers `0,1,−1`; torsor over `0` is singleton; boundary class `1≠0` gives empty set | basic values agree | R07 ownership |
| 5.3 chord grading | standard unknot | `1−0+1−1=1`; with two extra base-point jumps: `1,−1`, neither `0` in `ℤ` | chord value correct; descent fails | R04 |
| 5.4 CE differential | unknot; odd square | `∂a=1+t⁻¹`, `∂²a=0`; at `t=1`, `∂a=2`; odd square survives mod 2 | source unknot agrees; supplier comparisons fail | R03, R09 |
| 5.5 augmentation | unknot over `ℚ`, `𝔽₂` | `1+t⁻¹=0` gives `t=−1`, respectively `1`; `a=0` | unique augmentations | none for this instance |
| 6.3 merodromy | trivial system on disc, two framings `2,3` | forward scalar `2/3`; backward `3/2`; product `1` | transport convention agrees | none |
| 7.1 complete field | radial field on open disc | starting radius `1/2` reaches radius `1` at `2 log 2` | incompleteness detected | none |
| 7.2 polygon | triangle with vertices `0,1,i` and `K=0` | area and energy `1/2`; domain dimension `3−3=0` | agrees | none |
| 8.1 homology spheres | `S³`, `S¹×S²` | `H₁(−;ℚ)=0`, respectively `ℚ` | distinguishes | none |
| 8.2 Spinᶜ | Clifford volume; scalar connection change `b` | `(e₁e₂e₃)²=1`; `tr(b id₂)=2b` | signs and factor agree | no independent source check of entire classification |
| 8.3–8.5 configurations | two components, spinor on first only | stabilizer of unit-spinor triple includes `{1}×S¹`, not `{1}`; reducible stabilizer `(S¹)²` | fails in written scope | R05 |
| 8.4 CSD headline | gauge class pairing `m=0,2` | `½(2πi)(−2πi)m=2π²m`, hence `0,4π²` on both formulae | agrees | none |
| 9.1 gradient | boundary `r=0`; eigenvalue `λ=2` | radial component `Λr=0`; downward normal solution `r(t)=Ce^(−2t)` | tangency/stable sign agree | none |
| 9.2 trajectory headline | eigenvalues `2,1`; normal eigenvalues `±1` | ratio of eigencomponents `e^(−t)`; endpoints larger then smaller; `Ce^(−t)` cannot tend to 0 at `−∞` unless `C=0` | agrees for connected construction | R05 scope |
| 9.3 matrices | stable-to-unstable-to-irreducible composite | `C^s→C^u→C^o`; integral coefficient `−1` reduces to `+1` in `𝔽₂` | matrix domains and displayed signs agree | KM07 signs unread |
| 9.4 completion | countable generators over `𝔽₂` | direct sum cardinality `ℵ₀`; series cardinality `2^ℵ₀` | identification impossible as written | R06 |
| 10.1–10.3 SWF | scalar `l=−1`; positive versus negative flow | attracting index `S⁰`, repelling index `S¹`; desuspended results `S^(−1)`, `S⁰` | fails | R01 |
| 10.2 finite comparison | infinite wedge of circles | `H₁=ℤ^(ℕ)`, versus finitely generated homology of any finite spectrum | fails | R02 |

The Summary has three explicit theorem-like facts: the ellipsoid action/minimum formula, the CSD gauge-change formula, and exclusion of irreducible trajectories at the stated stable/unstable ends. They are the three headline checks above. This is a design, with no `Suggested.lean`; no absent Lean file, missing signature or padding finding is raised. Elaboration: **not available (this lane does not elaborate)**. No Lean command was run, so there is no assertion that `sorry` was the only warning.

Downstream use: ellipsoid capacity vocabulary, 5 clauses: area-indexed domain → §1.1; symplectic embedding → §1.2; action and positive orientation → §2.1; least positive action → §2.2; comparison with the filed symplectic homology capacity → missing, R08.

Downstream use: Legendrian algebra with augmentations, 5 clauses: link and chord generators → §5.1; degrees → §5.3 (R04); coefficient ring and differential → §5.4; pinned DG comparison → R03 and R09; augmentations of the unknot → §5.5, `t=−1` and `a=0`.

Downstream use: Seiberg–Witten Floer homotopy type, 6 clauses: rational homology sphere → §8.1; Coulomb slice → §8.3; CSD → §8.4; finite-dimensional negative flow → §10.3, R01; index and desuspension → §§10.1–10.2, with R02 on the finite-spectrum comparison; correction grading → §10.3 and Man03 §6. These are the definitions the Summary names, not an invented downstream research theorem.

### Seeded source sample

Locators below refer to the cached arXiv versions recorded in the manifest, not an unverified claim of identical journal pagination.

| target | text opened | outcome |
|---|---|---|
| 1.1 | GH18 §1 before (1.3), lines 121–131 | multiset values and repetition convention supported |
| 1.2 | ABE25 introduction, lines 25–67; CHLS07 §2.1, lines 156 onward | intrinsic/relative distinction and normalization supported; ABE25's domain is open subsets, so arbitrary-subset extension is the design's extension |
| 2.2 | AAO08 Theorem 1.3, printed p. 5; AAO14 Proposition 2.7, printed p. 8 | smooth comparison and generalized minimum supported; R08 |
| 2.3 | GR24 §1.2, printed p. 3, lines 89–106 | source's shifted index and group formula read; FR78 unavailable |
| 2.5 | GH18 (1.3)–(1.4); GR24 §1.2; CHLS07 loop-space discussion | cited ellipsoid/polydisc formulas and minimax structure read; EH90 Propositions 4–5 not independently read |
| 3.2 | MSi25 Theorem A discussion, lines 302–315 | full filling expressed as arbitrarily close volumes |
| 3.3 | CGHMP Definition 1.2, lines 103–106 | weaker infinite-nonsmooth-points definition confirmed |
| 4.2 | Hut14 §3.1, lines 1442–1452, and §3.2, printed pp. 36–37, lines 1482–1489 | relative chains and surface presentation supported in the three-manifold setting; arbitrary-manifold extension requires its own argument |
| 5.3 | EN18 Remark 3.4, printed pp. 11–12 | cusp and crossing conventions read; R04 concerns the added many-base-point descent assertion |
| 5.4 | EN18 Definition 3.1, Example 3.5, Theorems 3.8 and 3.10, printed pp. 10–16 | polygon words, unknot differential, degree and invariance read; theorem statements there are for knots; full link extension in ENS02/Ng03 not certified by this review |
| 8.2 | SpinGeometry §§3.1–3.3, 6.1 and FourManifolds §4.1 | supplier interfaces inspected; no independent primary locator for every three-dimensional classification assertion verified |
| 8.5 | KMOS07 §4.1, printed pp. 15–16, lines 763–801 | blowup presentation read; scope failure R05 |
| 9.1 | KMOS07 §4.2 and Definitions 4.4–4.6, printed pp. 16, 19–20 | normal stability and regularity conditions supported |
| 9.2 | KMOS07 Lemma 4.1, Example 4.4.1, Remark 4.5.1 and dimension formula, printed pp. 17–20 | negative flow, eigenvalue direction, boundary obstruction supported |
| 9.3 | KMOS07 Definition 4.12, printed p. 24; LM18 §4.7 (54) | three mod-2 matrices and integral check differential supported; remaining integral signs unavailable |

### Supplier and overlap evidence

The supplier sections in the table below were located on main and their defining paragraphs inspected. This checks the named interfaces and conventions; it is not a second review of the suppliers' proofs. The explicit mismatches are R03 and R09. Four-dimensional constructions cited for comparison do not by themselves prove the three-dimensional analytic assertions.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | HeegaardFloer §4.6f | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 1.2 | HeegaardFloer §4.1 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 1.3 | HeegaardFloer §4.6f | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 1.4 | HeegaardFloer §4.6f | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 1.5 | DGFloer §§6.0–6.1, 6.5 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 1.5 | HamiltonianReduction §R1a.4 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 2.1 | DGFloer §§6.1, 6.4 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 2.1 | ConvexAnalysisAndDuality §3.7 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 2.3 | GeneralizedCohomology §5.7 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 2.3 | CharacteristicClasses §3.0 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 2.3 | AlgebraicTopology §2.1 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 2.4 | DGFloer §6.1 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 4.1 | CharacteristicClasses §§2.2–2.3, 3.0 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 4.1 | AlgebraicTopology §6.4 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 4.2 | AlgebraicTopology §2.1 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 4.2 | ContactGeometry §2.1 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 4.3 | CharacteristicClasses §3.0 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 5.1 | ContactGeometry §5.3 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 5.4 | DGAInfinity §1.1 | main | not over graded R_Λ | R03; use ℤ for the general comparison. |
| 5.4 | SymplecticFieldTheory §§0.3, 0.5 | main | not at integral coefficients | R09; §§0.3 and 0.5 are rational. |
| 6.1 | ContactGeometry §4.1 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 6.1 | CotangentLagrangian §2.2 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 6.2 | HamiltonianReduction §R1a.1 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 6.2 | CotangentLagrangian §§2.2, 4.7 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 6.3 | AlgebraicTopology §§2.1, 2.6, 6.4 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 6.3 | SmoothBundlesConnections §§B5.2, B6.6 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 6.3 | ClusterAlgebras §§1.1–1.2 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 7.1 | DGFloer §6.2 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 7.1 | ContactGeometry §§4.1, 4.3 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 7.1 | WrappedFukayaCategoriesDictionary §§1.1, 3.1 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 7.2 | HeegaardFloer §5.2 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 7.2 | WrappedFukayaCategoriesDictionary §§3.1, 4.1, 6.2 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 7.2 | FukayaTheory §§2.1–2.2 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 7.2 | HamiltonianFloerOperations §2.2 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 7.2 | PseudoholomorphicCurveAnalysis §2.2 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 8.1 | AlgebraicTopology §§2.1, 6.4–6.5 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 8.2 | CharacteristicClasses §3.0 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 8.2 | SpinGeometry §§3.1–3.3, 6.1 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 8.2 | FourManifolds §4.1 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 8.2 | SeibergWittenTheory §§1.2–1.4 | main | comparison only where four-dimensional | Three-dimensional construction remains a local target. |
| 8.3 | SmoothBundlesConnections §B4.2 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 8.3 | SeibergWittenTheory §§1.2, 4.1, 4.3 | main | comparison only where four-dimensional | Three-dimensional construction remains a local target. |
| 8.4 | SpinGeometry §6.1 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 8.4 | SeibergWittenTheory §1.4 | main | comparison only where four-dimensional | Three-dimensional construction remains a local target. |
| 8.5 | SeibergWittenTheory §10.1 | main | comparison only where four-dimensional | Three-dimensional construction remains a local target. |
| 9.2 | HeegaardFloer §2.4 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 9.2 | SpinGeometry §6.3 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 9.2 | SeibergWittenTheory §1.2 | main | comparison only where four-dimensional | Three-dimensional construction remains a local target. |
| 9.3 | HeegaardFloer §2.2 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 10.2 | GeneralizedCohomology §§2.4, 5.1 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |
| 10.3 | SpinGeometry §6.3 | main | yes, interface | Defining interface inspected; supplier proof not re-reviewed. |

The generic Clifford and connection interfaces were read in SpinGeometry §§3.1–3.3, 6.1 and 6.3; its convention is `Cl(V,−g)`, consistent with `ρ(v)²=−|v|²`. HeegaardFloer §4.6f, line 3292, has the nonsqueezing statement with `n≥1`, `r,R>0`, and the same `Σ dx∧dy` convention. DGFloer §§6.0–6.5 distinguishes the contractible capacity, so the ordinary capacity in §1.5 is a meaningful extension. WrappedFukayaCategoriesDictionary §1.1, line 100, is expressly finite type. Its narrower definition does not duplicate §7.1's complete-field generality.

Overlap check: read EmbeddedContactHomologyDictionary, SurfacesInFourManifolds, BauerFurutaInvariants, SkeinLasagnaModules, WrappedFukayaCategoriesDictionary, HeegaardFloer and DGFloer; weighted links and the contact relative-Chern case belong to EmbeddedContactHomologyDictionary (R07); normal-bundle relative Euler numbers belong to SurfacesInFourManifolds, general bundle extension here; finite-type Liouville objects and branes belong to WrappedFukayaCategoriesDictionary; nonsqueezing belongs to HeegaardFloer; Hamiltonian dynamics and contractible capacities belong to DGFloer. BauerFurutaInvariants excludes three-dimensional SWF; skein lasagna fillings are different objects. The SymplecticGeometry umbrella's cited sub-roadmaps were read on main; its revision's entire scope was not audited.

No second copy on main was established. No competing changes or dropped cited ids were reported by the overlap inventory, and the directly inspected overlap is the object-level conflict in R07. A final audit of every pinned library declaration and every statement in all neighbouring roadmaps is not claimed.

The required checks returned:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 237 edges, 0 problem(s)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no upward or cyclic edge in these results. The five plan entries under `gaps` actually assign numbered local sections (4.1, 4.2, 8.1, 10.1, 10.2); they are not demands that a future supplier provide an unstated target. Their mathematical content is reviewed as part of this design.

Filed text: 25 definition entries across 3 filed layers compared; departures: R08. The filed narrow staircase predicate remains a definition under “staircase-shaped” beside the broader CGHMP predicate. The brane and Floer-complex material is carried by citations to WrappedFukayaCategoriesDictionary. The changes to false/overgeneral filed Checks are not licenses to restore false assertions; R05 explicitly addresses one such filed scope problem. The comparison of every filed supplier attribution and every historical name is not certified here.

### Source independence and scope

Source independence: 19 passages compared with 13 sources; no copied nonmathematical passage established. Largest share KMOS07, 23 of 189 source-key mentions before References (including repeated locators). Its construction §§4.1–4.7 was compared with Layers 8–9: configurations, functional, blowup, critical points, trajectories and complexes are connected by explicit Needs edges. The ten-layer organization is not a one-to-one reproduction of that source. This does not certify wording in the five unavailable primary texts.

Research link: KMOS07 (Kronheimer–Mrowka–Ozsváth–Szabó, 2007) uses the monopole constructions for lens-space surgery obstructions; Manolescu (2003) uses finite-dimensional approximation for SWF; Gutt–Hutchings (2018) uses the capacity vocabulary for embedding obstructions. These links are supported by the opened source introductions, not inferred from roadmap names.

Scope: mainstream mathematics — symplectic and low-dimensional topology; GH18, Algebraic & Geometric Topology 18 (2018), and KMOS07, Annals of Mathematics 165 (2007), verified from publisher records; Man03, Geometry & Topology 7 (2003), verified from the cached published header. These support the dictionary's central constructions.

Publisher evidence: [GH18 publication](https://msp.org/agt/2018/18-6/agt-v18-n6-p11-s.pdf), [KMOS07 publication](https://annals.math.princeton.edu/wp-content/uploads/annals-v165-n2-p03.pdf). No personal mathematics was identified in the inspected targets; the filing operator's identity was not supplied, so author-identity comparisons cannot be certified. The lowest rung uses native manifold, flow, algebra and measure carriers; the analytic moduli and equivariant homotopy constructions remain substantial library work.

## Beyond the filed text

The design adds model domains and capacity axioms; separate characteristic, index and loop-space sections; relative Euler numbers and weighted links; projections, classical Legendrian invariants and augmentations; exact cobordisms; rational homology spheres and three-dimensional Spinᶜ data; critical-point perturbation vocabulary; and equivariant Conley and graded suspension categories. It also adds the explicit differential matrices, merodromy conversion and many separating examples. R01–R04, R06, R07 and R09 concern this additional detail or its comparisons.

## Not verifiable

- EH90, FR78, Che02, HZ94 and KM07 are settled as uncertified. Their primary text, including EH90 Propositions 4–5 and KM07 Definition 22.1.3, was not available; no new request was made and none of their manifest entries was changed.
- The full link version of the CE invariance theorem, the analytic tame-perturbation definitions, the Morse–Bott integral signs, and the Pin(2) and cyclic-action extensions were not independently verified at all of their primary locators. The source sample table specifies what was actually read. No finding asserts that an unopened locator is wrong.
- The table of supplier interfaces is not a complete audit of all hypotheses hidden in the analytic constructions. All pinned declarations named by the README were not opened; the grading declarations and supplier statements specifically used as witnesses were opened. No Lean elaboration, one-tactic probe or expanded-type check is available in this design lane.
- The complete copyright comparison of every source passage, publication-numbering concordance and source-author identity comparison was not completed. No acceptance or exhaustive soundness claim is made for those checks.
- The design-stage file set contains no Suggested.lean, metadata.toml or supplier addition files to inspect. No finding is inferred from that design-stage absence.

## Source issues

- **Misprint** in GR24 at §1.2, printed p. 3: the pseudo-index formula uses X after introducing the subset ξ; it should use ξ in that intersection; affects a stated result.

## For the human reviewers

- Five primary sources remain settled as uncertified: EH90, FR78, Che02, HZ94 and KM07. The acceptance of those source-access limitations remains a human decision; the sampled substitutes do not independently certify every integral sign or link theorem.
- The report establishes blocking counterexamples but does not certify the full source, library and identity audit described under Not verifiable. Those checks must not be inferred from the passing mechanical dependency checks.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "bf58371ef210936f1f835e0ffc00c1c05ab01ebb", "job": "REV-DESIGN-SymplecticContactAndFloerTopologyDictionary", "model": "gpt-6-astra", "supplier_gaps": "add", "worker": "chris-4"} -->
