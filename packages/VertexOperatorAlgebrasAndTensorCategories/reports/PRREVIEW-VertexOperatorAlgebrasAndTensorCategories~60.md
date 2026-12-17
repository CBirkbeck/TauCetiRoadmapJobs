# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #6778 at bc6a4c2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 523 changed lines since `8cfa2e6`. The change is 113 items given headings (text unchanged, checked item by item), one changed `*Needs:*` line in 0.3c, and the new sections 10.4–10.6; those were read against the pinned libraries, the roadmaps on main and the cited papers. Changes are needed for three findings: 10.5 states the extension and local-module correspondence that TensorGroupActionsAndEquivariantization already owns and rests on categorical objects no cited supplier has; the same pull request makes AffineLieAlgebras and this roadmap supply each other; and the C₂-cofiniteness step of 10.6 has no supplier at its stated generality. There are four small corrections and one format note, and nothing is left for a human to decide.

## R01 (P2) — 10.5 states the correspondence between extensions and commutative algebras, and between extension modules and local modules, which TensorGroupActionsAndEquivariantization Layer 4 owns, and no cited supplier has local modules or separable algebra objects

An implementer finds the same theorem planned twice, and cannot write 10.5 or 10.6 from their `*Needs:*` lines. On main, TensorGroupActionsAndEquivariantization §0.3 constructs the local-module category `C_A^loc` of a commutative algebra with its relative tensor product, braiding and descended twist, and its Layer 4 ("vertex operator algebra extensions and local modules") states the two Huang–Kirillov–Lepowsky theorems: extensions against commutative algebras with trivial twist, and extension modules against local modules, with both inverse constructions. Section 10.5 (line 3170) states the same two correspondences. Its `*Needs:*` line gives "Mathlib algebra objects and module categories" for the categorical side, and 10.6 gives "Mathlib separable algebra objects". The pinned Mathlib has `MonObj`, `IsCommMonObj` and `Mod` (`Mathlib/CategoryTheory/Monoidal/Mon.lean`, `Mod.lean`) but no local modules, no monoidal or braided structure on modules over a commutative monoid object, and no separable algebra objects; the pinned Tau Ceti has none either.

This roadmap cannot cite TensorGroupActionsAndEquivariantization for them: that roadmap consumes §§1.1, 1.6 and Layers 5 and 8–10 of this one, so the citation would make the two supply each other. The smallest repair that keeps one owner is to add what 10.5 and 10.6 say beyond Layer 4 of TensorGroupActionsAndEquivariantization (no haploid, semisimplicity or positive-energy hypothesis; grading-restricted modules; the braided equivalence; the regular case) to that roadmap, as new sections at the end of its Layer 4, citing §0.3 there and §§0.2a, 1.6, 8.1, 9.2 and 10.4 here, and to let FiniteTypeAVOARealization cite them there. Section 10.4, which only defines predicates on this roadmap's carriers, stays here.

## R02 (P2) — With the sections this pull request adds to AffineLieAlgebras, that roadmap and this one supply each other

A reader can no longer order the two roadmaps. This roadmap consumes AffineLieAlgebras throughout: the opening `**Needs:**` of Layer 0 takes its formal vertex algebras, 0.3a and 0.3b take A6.2 and A7.1, and 3.0 (line 747) takes the mode-derivative quotient of A8.1. The pull request adds AffineLieAlgebras §A6.5, whose `*Needs:*` line cites §§0.2a, 1.1, 1.2, 1.2b of this roadmap, and §A6.6, which cites §§10.4, 3.0, 4.3, 5.1, 6.3a, 10.1, 10.2, 10.3. On main AffineLieAlgebras cites nothing of this roadmap. At the level of layers this is a loop: A6 needs 3.0 here, 3.0 needs A8.1, and A8 is built on A6. The dependency check reports no problem only because it reads one README at a time.

The repair is to move ownership, not to cut a citation. The quantum principal reduction and the minimal-series rationality theorem use this roadmap's module, Zhu, fusion and modular layers, so they belong after it: state them in FiniteTypeAVOARealization (which needs them and already consumes both roadmaps), or here as a section of their own after Layer 10, and leave AffineLieAlgebras without a citation of this roadmap.

## R03 (P2) — The C₂-cofiniteness step of 10.6 is used for a lower-bounded integer-graded V, and the only section that gives it assumes nonnegative grading and is not cited

Section 10.6 (line 3201) asks to "Prove C₂ cofiniteness from finite generation over V" for the extension. The step it needs is that a finitely generated module M over a C₂-cofinite V has finite-dimensional `M/C₂(M)`; then `C₂(A) ⊇ span{v_(−2)a : v ∈ V, a ∈ A}` gives the result. In this roadmap that step is 4.1, which is stated "For a C₂-cofinite nonnegatively graded VOA" and whose own text says its spanning argument is by strict decrease of weight with zero-weight representatives handled separately. Section 10.6 takes V from 10.5, a lower-bounded integer-graded VOA whose weights may be negative (the last sentence of 10.6 says so), and its `*Needs:*` line lists §§10.4, 1.2, 3.0, 4.3, 10.5: neither 4.1 nor any section that treats negative weights. A generator of negative weight lowers the weight under its `(−1)` mode, so the weight induction of 4.1 does not carry over as written.

Either add the nonnegative-grading hypothesis to this clause and cite 4.1, or state the module cofiniteness theorem for lower-bounded grading as a target with its source and cite it. One observation that may help: `C₂(V)` and `C₂(M)` are defined by modes of all states and do not depend on the conformal vector, so 4.1 applies whenever V carries some conformal vector with nonnegative grading; that covers a shifted conformal vector but is a hypothesis to state.

## C01 — The new `*Needs:*` line of 0.3c drops the comparison isometries its statement still uses

The body of 0.3c (lines 195 and 217) still uses the rationalization and restriction isometries of IntegralLattices 0A–0B and 1A and its 2A bounded-norm finiteness "after its exact rationalization comparison", but the changed line (line 227) lists only `IntegralLattice.integralForm`, evenness, positive-definiteness and `IsPosDef.finite_setOf_norm_le`. An implementer reading the line alone misses the comparison. Add `TauCeti.IntegralLattice.restrictFullIsometry` (`TauCeti/LinearAlgebra/IntegralLattice/Restriction.lean`), and write the names with their namespace and as declarations: `TauCeti.IntegralLattice.integralForm`, `TauCeti.IntegralLattice.IsEven`, `TauCeti.IntegralLattice.IsPosDef.finite_setOf_norm_le`.

## C02 — The sources of 10.4 and 10.5 are abbreviations with no entry in the References, and the cited theorems carry hypotheses 10.5 does not

"HKL" and "CKM" (line 3187) are expanded nowhere in the README, and neither paper is in `## References`. Theorem 3.2 of Huang–Kirillov–Lepowsky, as stated, assumes V simple, every module completely reducible, nonnegative real weights with weight zero only in V, `dim V_(0) = 1`, and a haploid algebra; Theorem 3.4 inherits them. The form 10.5 states (no haploid or semisimplicity hypothesis, injective unit) is their Remark 3.3 together with Creutzig–Kanade–McRae, *Tensor categories for vertex operator superalgebra extensions*, Theorem 3.42 (injective unit) and Theorem 3.65 (the braided monoidal equivalence). Cite those numbers, give the second Creutzig–Kanade–McRae paper a theorem number too, and add the three papers to the References. The term "moderately rational" of 10.4 is that of Creutzig–Gannon–Yang (their introduction defines it as strongly rational with CFT type weakened to an integer grading with finite-dimensional pieces); a citation there would tell the reader it is the literature's term.

## C03 — 10.5 is stated for grading-restricted modules with the HLZ products, but its `*Needs:*` line cites only the ordinary constructions

The statement takes C to be "a specified vertex tensor category of grading-restricted V-modules, with the actual HLZ products", while the line (line 3191) cites 6.3a, 9.2a and 9.2b, which are the ordinary fusion bifunctor, associator and braiding. Either cite 9.1–9.2 and the Layer 7 products, or say that C is a category of ordinary modules.

## C04 — Two things 10.6 promises are named but not stated

"Give the corresponding tensor-product preservation theorem for the same regular bases" (line 3212) does not say what is preserved: that the equivalence of 10.5 is monoidal, that induction is a tensor functor, or that a tensor product of two such VOAs is again of this kind. State the one meant with its hypotheses. Likewise "counit" (line 3200): a commutative algebra has none; say that it is the projection of A onto its unit summand, which exists because A is connected and the category semisimple, and that nondegeneracy of the pairing is then proved, not assumed.

## N01 — In 10.5 "integer conformal weights" follows from `θ_A = id`

On a grading-restricted generalized module `θ = e^(2πiL(0))`, so `θ_A = id` already forces L(0) semisimple on A with integer eigenvalues; the clause could be stated as a consequence.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 10.4 moderately rational | V=ℂ1; rank-one Heisenberg; strongly rational V; lattice VOA with shifted conformal vector | ℂ1: R_V=ℂ, all four clauses hold. Heisenberg: classes of a_(−1)^n independent, R_V infinite, fails. Strongly rational: four of its five clauses. Shifted lattice: negative weights, still in | predicate strictly wider than strongly rational, definition determines its object | none |
| 10.5 extension from an algebra | A=V; A=0; θ_A²=id only | A=V: extension V, local modules = C. A=0: unit not injective, no extension contains V. θ_A²=id: half-integer weights, a superalgebra | hypotheses injective unit and θ_A=id each needed; source supports the statement (HKL Rem. 3.3, CKM Thm 3.65) | R01, C02, C03, N01 |
| 10.5 integer weights | L(0)=h+N on a generalized eigenspace | e^(2πih)e^(2πiN)=1 gives h∈ℤ and N=0 | redundant clause | N01 |
| 10.6 simplicity of the extension | A=V; A=V⊕V product algebra | A=V: End_A(A)=Hom(1,A)=ℂ, simple. V⊕V: Hom(1,A) of dimension 2, two ideals, not simple | connectedness needed and sufficient with separability | none |
| 10.6 C₂-cofiniteness | V nonnegatively graded; V with a state x of weight −1 | nonnegative: 4.1 applies. wt x=−1: wt(x_(−1)m)=wt m−1, weight induction of 4.1 does not terminate as written | unsupported at stated generality | R03 |
| 0.3c `*Needs:*` | rank 0; A₁; hyperbolic plane | rank 0: {x: norm ≤ C}={0}. A₁: half-norm 1, weight-one piece 1+2=3=dim sl₂. Hyperbolic plane: norm 2ab, infinitely many of norm 0 | positive definiteness needed; declarations exist at the pin | C01 |
| heading conversions (0.2, 3.2a, 3.3, 3.3a, 3.4, 4.0, 4.0c, 4.3c, 5.1a, 5.1g, 5.1h, 6.1, 10.2, 10.2b and 96 more) | each removed line against the three lines replacing it | 110 hunks: removed line equals id + added text exactly; 3 further hunks (1.2c/1.3, 8.2a/8.2b) read by eye, text identical | no statement changed | none |
| layers at the merge base | 11 layer ids at `8cfa2e6` against the head | 11 kept, 0 retitled, 0 removed; no numbered heading id occurs twice | record kept | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.2a | AffineLieAlgebras (formal vertex algebra and translation contracts, no section named) | yes, A6.1 | yes | the heading is new, the `*Needs:*` line is unchanged |
| 0.3a | AffineLieAlgebras A6.1 | yes | yes | formal vertex algebras and the extension theorem |
| 0.3a | AffineLieAlgebras A6.2 | yes | yes | `Vκ` as the induced module, with PBW identification, vacuum, grading, translation and current fields |
| 0.3b | AffineLieAlgebras A6.1 | yes | yes | reconstruction used for the Fock vertex algebra |
| 0.3b | AffineLieAlgebras A7.1 | yes | yes | Heisenberg Lie algebra and uncharged Fock module `Sym(⊕_(n>0) H t^(−n))` for any symmetric form |
| 0.3c | AffineLieAlgebras A6.1 | yes | yes | formal vertex algebras and the Borcherds identity; citation unchanged by the diff |
| 0.3c | AffineLieAlgebras A7.1 | yes | yes | free-field prerequisites; citation unchanged by the diff |
| 0.3c | Tau Ceti `IntegralLattice.integralForm`, `IsEven`, `IsPosDef.finite_setOf_norm_le` | yes | yes | `TauCeti/LinearAlgebra/IntegralLattice/Basic.lean`, `Even.lean`, `PosDef/Finite.lean`; the restriction isometry is missing from the line (C01) |
| 0.3c | IntegralLattices 0A–0B, 1A, 2A (in the statement) | yes | yes | labels of the Tau Ceti rows of Layers 0–2 (rationalization, bounded-norm finiteness); the `*Needs:*` line now names the declarations instead (C01) |
| 0.3d | AffineLieAlgebras A6.2 | yes | yes | PBW carrier of the affine vacuum |
| 0.3d | AffineLieAlgebras A7.1 | yes | yes | Fock carrier |
| 0.3d | QSeriesPartitionsAndMockModularForms §1.4 | yes | yes | formal q-Pochhammer product and its positive tail over any commutative ring |
| 0.3d | QSeriesPartitionsAndMockModularForms §3.5 | yes | yes | partition series as the inverse of the positive tail, coefficient `p(n)` |
| 0.3d | ThetaSeries §2.4 | yes | yes | rational model of an integral lattice through Tau Ceti's `IntegralLattice.ofIntegralForm` |
| 0.3d | ThetaSeries §2.7 | yes | yes | shells, representation numbers, their finiteness, emptiness off `2ℕ` for even `L` |
| 0.3e | Rank24LatticeConstructions Layer 6 | yes | yes for the lattice | 6.2 and 6.4 give the Leech lattice and minimum 4 in `Fin 24 → ℚ`; the comparison with Λ after scalar extension is not there, and the supplier contracts assign it to 0.3e itself |
| 3.0 | AffineLieAlgebras A8.1 | yes | yes | mode/enveloping functor for nonnegatively graded vertex algebras, as 3.0 says |
| 4.0d | JetSchemesAndArcSpaces 0.2, 1.1–1.5, 2.4 | yes | yes | Hasse–Schmidt derivations, jet algebras, the arc algebra and its canonical derivation |
| 4.3c | FiniteTensorAndExactModuleCategories 0.1 | yes | yes | projective generator and the `Hom(P,−)` equivalence with finite-dimensional `End(P)`-modules |
| 5.1e | CertifiedModularFunctionComputation §4.2 | yes | yes | named as the consumer that keeps the radius majorants (they are in §4.2), not as a supplier |
| 5.1i | QSeriesPartitionsAndMockModularForms §1.6 | yes | yes | finite products converge locally uniformly to the infinite product inside the unit disc |
| 5.1i | QSeriesPartitionsAndMockModularForms §3.5 | yes | yes | `Σ p(n)qⁿ = 1/P(q;q)` inside the unit disc |
| 5.1i | ThetaSeries §2.4 | yes | yes | rational model |
| 5.1i | ThetaSeries §3.1 | yes | yes | theta series, summability on ℍ, holomorphy |
| 5.1i | ThetaSeries §3.3 | yes | yes | `Θ_L(τ) = Σ r_L(2m) q^m` for even `L` |
| 5.3d | VectorValuedModularFunctions §§1.1–1.4, 2.1, 4.1 | yes | yes | holomorphic specialization, central compatibility on the value span, fixed cusp expansion, congruence kernel |
| 5.3d | PrincipalPartsOfVectorValuedModularForms `NativeWeak`, `CentralCompatible`, `Exponent`, `gaugeCoeff`, `ExactPrincipalMap` | yes | yes | cited by name, no section; the first four are declared in that roadmap's `Suggested.lean`, the README names `NativeWeak` and `ExactPrincipalMap` |
| 5.3d | ModularCovariantDifferentialEquations §§1.1–1.3, 3.6 | yes | yes | intertwiner transport, slash covariance, coefficient rule, weakly holomorphic frames |
| 5.3d | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes | yes | the general carrier and the Fourier expansion with parabolic monodromy; named as owner |
| 5.3d | ModularFormsPartII §7.3 | yes | yes | vector-valued modular forms; named as owner |
| 5.3e | VectorValuedModularFunctions §§4.1–4.2 and `compare_via_scalar_sturm` | yes | yes | congruence kernel and the finite test with explicit width; the signature is named in §4.2 |
| 10.4, 10.5, 10.6 | no other roadmap | n/a | n/a | their categorical inputs are named as Mathlib's and are not there (R01) |

- Downstream use: not run as a separate pass (a review of the change); the consumer FiniteTypeAVOARealization cites §§10.4–10.6, 0.3c, 6.3a, 10.1–10.3 and all of these ids exist at this head.
- Source locators checked against the text: 5 (HKL Theorem 3.2, Remark 3.3, Theorem 3.4; CKM Theorems 3.42 and 3.65), plus the definition of moderately rational in Creutzig–Gannon–Yang (`CGY` extraction lines 50–53).
- Library declarations opened at the pin: 7 (`TauCeti.IntegralLattice.integralForm`, `IsEven`, `IsPosDef.finite_setOf_norm_le`, `restrictFullIsometry`; Mathlib `IsCommMonObj`, `Mod`, `CommMon`); searches for local modules and separable algebra objects in Mathlib `CategoryTheory` and Tau Ceti returned nothing.
- Cross-roadmap citations resolved: AffineLieAlgebras A6.1, A6.2, A7.1, A8.1; TensorGroupActionsAndEquivariantization §0.3 and Layer 4 (same text on main); the eleven Lean names the citation tool could not find are all in untouched text.
- Automatic checks: all passed. Dependency check output: `depcheck: 39 roadmaps, 146 edges, 0 problem(s)`; the mutual supply of R02 was found by reading the `*Needs:*` lines of the two READMEs.
- Elaboration: `lake env lean` on `TauCetiRoadmap/VertexOperatorAlgebrasAndTensorCategories/Suggested.lean` exits 0 with no message; the file is unchanged and declares nothing, so there is no signature to compare and no one-tactic probe to run. Its docstring names each layer's headline as not statable for want of carriers; the new sections add no headline.
- Overlap check: read TensorGroupActionsAndEquivariantization, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation; the correspondence between conformal extensions and commutative algebras, and local modules, are shared with TensorGroupActionsAndEquivariantization, which owns them (§0.3, Layer 4); nothing shared with the other two. The two other open pull requests that change this roadmap merge cleanly with this head.
- Source independence: 5 passages compared with 3 sources (changed passages only), none shared; largest share not recounted, since the change adds no layer; contents not compared for the same reason.
- Research link: the roadmap's endpoints are Huang's modular tensor category theorem for strongly rational VOAs (Huang 2005–2008) and the Huang–Lepowsky–Zhang logarithmic tensor theory; the added sections are the extension theory of Huang–Kirillov–Lepowsky (2015) and Creutzig–Kanade–McRae (2017). Rests on the README's summary and the papers read.

## Not verifiable

- Creutzig–Kanade–McRae, *Gluing vertex algebras*, "the HKL and finite-sum extension theorems": 10.5 gives no theorem number, so there was no locator to check (C02).
- The locators of the sampled items 0.2, 3.2a, 3.3, 3.3a, 3.4, 4.0, 4.0c, 4.3c, 5.1a, 5.1g, 5.1h, 6.1, 10.2 and 10.2b were not re-read: the change gives each a heading and alters no word of its text.

## Source issues

- none

## For the human reviewers

- none
