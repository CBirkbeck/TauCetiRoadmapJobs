# Review of FusionExtensionsAndBrauerPicard (pull request #4753 at 7c0c74a)

**Verdict:** needs changes

**Summary.** Changes are needed, for four reasons: this roadmap and ConcreteFusionCategories cite each other, so no merge order exists; the nondegeneracy theory it consumes is planned by its supplier over ℂ only, while the statements here are over an arbitrary algebraically closed field of characteristic zero; the isomorphism `Pic(B) ≅ Aut_br(B)` is cited to a section of [ENO] that states it and defers the proof; and the folder has no `Suggested.lean`. The statements I checked against [ENO] (Theorems 1.1, 1.3, 6.1, 7.12, 8.4, 8.5, 8.8, 8.9, Propositions 8.10, 8.12, 8.15, Example 9.4, §10) are otherwise faithful, and every computed instance agrees. There are seven small corrections and two format notes, none blocking; two facts are left for the human reviewers.

## R01 (P1) — This roadmap and ConcreteFusionCategories each name the other as a supplier, so neither can be merged first.

Section 1.2 needs "ConcreteFusionCategories Layers 0–2" and 4.2 needs its construction 3.1 (lines 120, 233–235, 283–288), while ConcreteFusionCategories at its open head lists "From FusionExtensionsAndBrauerPicard" among its supplier contracts and its 3.2 "consumes that construction" (its README, lines 173–181 and 307–312). The dependency check reports it as: `CYCLE through open pull requests: FusionExtensionsAndBrauerPicard (#4753) cites ConcreteFusionCategories; ConcreteFusionCategories (#4752) cites FusionExtensionsAndBrauerPicard (no merge order exists while all of these stand)`. Both READMEs say the layer-level graph is acyclic; that is true, but supply is ordered roadmap by roadmap, and a pair of roadmaps that cite each other has no order.

The object in the middle is also owned twice: the derivation of the Tambara–Yamagami classification from O₃/O₄ is 4.2 here and the second half of 3.2 there. The smallest repair is to give it one owner here. Section 4.2 already states it (the component class of χ, the Shapiro vanishing, `H⁴(C₂,k×)=0`, `H³(C₂,k×)≅{±1}`, the comparison with TY(A,χ,τ)); let ConcreteFusionCategories 3.2 keep only the direct classification and its comparison of the C₂-grading with a bimodule class, and drop its contract from this roadmap. Then delete the sentence "Its later classification 3.2 consumes 4.2 here; these layer-level dependencies form no cycle" (lines 287–288). The other direction (moving 1.2's pointed inputs here) would re-plan Layers 0–2 of that roadmap and is worse.

## R02 (P2) — The nondegeneracy and centralizer theory that 0.3 consumes is planned by its supplier over ℂ, and the statements here are over a general field.

The Conventions fix "k is algebraically closed of characteristic zero" (line 27), and 0.3 proves `Pic(B) ≅ Aut_br(B)` for nondegenerate braided fusion B over that k, with "braided centralizers" in its needs and "centralizers and nondegeneracy" in the contract from BraidedFusionAndModularData (lines 88, 299). That roadmap, at its open head, says "The base field is `ℂ`" in its summary and states the criterion as `C' ≃ Vec_ℂ` iff `C ⊠ C^revBraided → Z(C)` is a braided equivalence (its 1.2). So the equivalence `B ⊠ B^rev ≃ Z(B)` for nondegenerate B over k, which the construction of the two α-inductions in 0.3 starts from, has no owner at the generality used here: an implementer of 0.3 over `k = ℚ̄` finds the supplier's theorem does not apply.

Either state in the contract exactly what is needed (the centralizer, the Müger centre, and "trivial Müger centre iff `B ⊠ B^rev → Z(B)` is an equivalence", for braided fusion categories over an algebraically closed field of characteristic zero) and have BraidedFusionAndModularData's Layers 0–1.2 state it at that generality, or make that criterion over k a target of 0.3 with its own locator ([DGNO] Proposition 3.7, as [ENO] §5.4 cites it; I did not open [DGNO]). Narrowing this roadmap to ℂ would be the wrong repair: [ENO] and Davydov–Nikshych both work over k.

## R03 (P2) — The isomorphism `Pic(B) ≅ Aut_br(B)` is cited to [ENO] §5, which states it without proof.

Section 0.3 asks to "prove the resulting Pic(B)→Aut_br(B) comparison is an isomorphism in the nondegenerate case" with locator "[ENO] §5" (lines 86–88), and 1.1 cites "[ENO] Theorems 1.1 and 5.2". In [ENO] (arXiv v2, §5.4) Theorem 5.2 is followed by the remark that the details of its proof will appear in a subsequent article; the section constructs the two functors and proves nothing further. An implementer who follows the locator finds a statement and a one-line appeal to "careful examination".

A proof is in A. Davydov, D. Nikshych, *The Picard crossed module of a braided tensor category* (arXiv:1202.0061v1): Theorem 4.3 shows that the isomorphism `BrPic(C) ≅ Aut_br(Z(C))` restricts to an isomorphism of `Pic(C)` onto the autoequivalences trivializable on C, and Corollary 4.6 deduces that `∂ : Pic(C) → Aut_br(C)` is an isomorphism for factorizable C, over an algebraically closed field of characteristic zero. Add that reference with these locators to 0.3 (checking the numbering of the published version, Algebra Number Theory 7 (2013), which I did not read), and in 1.1 cite Theorem 5.2 for the statement only.

## R04 (P2) — The folder has no `Suggested.lean`, so the roadmap has no acceptance test and its module cannot be built.

The folder holds `README.md` and `metadata.toml` only; the description says so ("Prose-only specification: no Suggested.lean"). A roadmap folder carries the file even when nothing is statable: it is where a reader learns which headline theorems cannot yet be written and why.

I checked what is statable at the pins. Mathlib has the Drinfeld centre (`CategoryTheory.Center`, `Mathlib/CategoryTheory/Monoidal/Center.lean`), monoidal actions and group cohomology with coefficients in a representation (including `FiniteCyclic.lean` and `Shapiro.lean`); neither pinned library has bimodule categories over a tensor category, their balanced product, an invertible bimodule category, or a faithfully graded extension. So none of the four headlines (BrPic(C) ≅ Aut_br(Z(C)); O₃(c)=1 iff a system of products exists; O₄(c,M)=1 iff a pentagon-coherent associator exists; the H² and H³ torsors) is statable, and the scalar computations (`H⁴(C₂,k×)=0`) would be padding. The repair is a file with `import Mathlib`, the namespace `TauCetiRoadmap.FusionExtensionsAndBrauerPicard`, and a module docstring that names each of the four headlines and the carrier it lacks; no declaration is needed.

## C01 — In 1.2 the Lagrangian-correspondence theorem is stated more widely than [ENO] §10 proves it, with a term the source does not use and a locator to the wrong subsection.

The text constructs correspondences "between finite metric groups" and proves "its correspondence with pointed bimodule categories" (lines 114–117). [ENO] Theorem 10.4 and Corollary 10.5 give an equivalence between the category whose morphisms are equivalence classes of (Vec_B, Vec_A)-bimodule categories and the full subcategory of Lag on the hyperbolic groups `A⊕A*`; nothing is claimed for other metric groups, and morphisms in Lag are ℤ₊-combinations of Lagrangian subgroups, which is where the multiplicities live. "Pointed bimodule category" is not a term of the literature; say "bimodule categories over Vec_A and Vec_B" and "the full subcategory on hyperbolic metric groups". The locator "[ENO] §§2.6, 10" (line 121) points at the subsection on the special orthogonal group and its determinant, which 1.2 does not use; the definitions of metric group and Lagrangian subgroup are in §2.4, and the group statement is Corollary 1.2.

## C02 — The summary says CohomologyOfGroups supplies torsors; it does not.

"CohomologyOfGroups supplies cochains, cohomology with nontrivial coefficient actions and torsors" (lines 15–16). The README of CohomologyOfGroups on main does not contain the word. The contract further down has it right ("Torsor actions use the existing group-action/torsor vocabulary", line 281), which is Mathlib's. Drop "and torsors" from the summary sentence.

## C03 — "Categorical group" is used for an object with three levels of morphisms.

The Conventions describe the Brauer–Picard categorical group as having objects, 1-morphisms and 2-morphisms (lines 45–47). A categorical group in the usual sense (and in [ENO] §2.2, a categorical 1-group) is a monoidal groupoid; the object described is what [ENO] §4.1 calls the categorical 2-group, and the same holds for the Picard categorical group of 0.3 and 4.1 ([ENO] §4.4). Since 1.1 then speaks of "the associated 2-truncations", a reader cannot tell which level each statement is at. Use "categorical 2-group" for the three-level objects, and say in 1.1 that the equivalence proved is of the truncated categorical 1-groups ([ENO] Theorem 1.1 and §5.1).

## C04 — Section 0.3 defines the autoequivalence induced by an invertible module only for nondegenerate B; the sources define it for every braided fusion category.

"For invertible M prove these are equivalences and define the induced braided autoequivalence when B is nondegenerate" (lines 83–85). [ENO] Remark 5.3(i) notes that the construction of θ_M makes sense for an arbitrary braided fusion category and gives a monoidal functor from the Picard group to braided autoequivalences, which is trivial on symmetric categories; Davydov–Nikshych define the same map ∂ in general. Layer 4.1 uses the Picard 2-group of an arbitrary braided B, so the homomorphism should be defined at that generality, with nondegeneracy attached only to the isomorphism statement.

## C05 — The obstruction-theoretic form of the crossed classification in 4.1 is not what [ENO] Theorem 7.12 states.

Theorem 7.12 says that faithfully graded braided G-crossed categories with trivial component B correspond to morphisms of categorical 2-groups from G to the Picard 2-group of B, and its proof goes through the classifying-space Theorem 7.7. The classes `O₃ ∈ H³(G,Inv(B))`, `O₄ ∈ H⁴(G,k×)` and the two torsors of 4.1 (lines 212–214) follow from that and Proposition 7.3, but [ENO] does not write them down, and the algebraic proof of §8 is carried out for BrPic only. Say that this form is derived here by running Layers 2–3 inside the Picard 2-group, and cite Proposition 7.3 for the coefficient groups.

## C06 — The coefficient action on `Inv(Z(C))` is defined in two ways, and Layer 2 lists only one of them.

The Conventions define it "through the centre-transport homomorphism of Layer 1" (lines 40–41); 0.2 says that conjugation by invertible bimodules "supplies the coefficient action used in Layer 2" (line 74), which is the definition of [ENO] §8.2, and the needs of 2.2 list 0.2 but not Layer 1. The two agree (that is the last sentence of 1.1), so nothing is false, but an implementer of O₃ does not know which is the definition. Make the conjugation action of 0.2 the definition in the Conventions and leave the comparison with centre transport as the statement of 1.1.

## C07 — The description lists corrections that concern other roadmaps.

"Corrections include centre braiding inversion, inverse twist/ribbon conventions, projective-weighted FP dimension, nondegenerate separable-Frobenius bases, pointed conjugation cochains, both TY module branches": no twist, ribbon structure, Frobenius–Perron weighting, Frobenius algebra or TY module category appears in this folder. The paragraph is shared with the companion pull requests. A description of this change would name what this README covers: the orientation of the O₄ scalar ([ENO] equation (58)), the dependence of O₄ and of the Pontryagin–Whitehead map on the product system, and the marked versus unmarked classification.

## N01 — Three supplier citations are less precise than the rest.

CohomologyOfGroups is cited without sections (Shapiro's lemma is its 1.4, normalized cochains its 6.1; the finite cyclic computation is Mathlib's `Rep.FiniteCyclicGroup` API, not that roadmap's). The needs of 4.2 omit TensorGroupActionsAndEquivariantization 1.3, which owns `C ⋊ G` and the Morita witness with `C^G` that the first paragraph of 4.2 uses. That paragraph has no locator; [ENO] Remark 7.11 is the nearest statement.

## N02 — The [EGNO] sections in the reference list are attached to no statement.

"§§7.12, 7.16, 8.23–8.24 and 9.7, with authors' errata" appears only under References; no layer cites [EGNO]. Attach each to the claim it supports or drop the list.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.1 invertible bimodule | regular bimodule C; M with only an abelian equivalence | C⊠_C C ≃ C; README demands bimodule equivalences, as [ENO] Def. 4.1 / Prop. 4.2 | agrees | none |
| 0.2 automorphisms of the regular bimodule | C = Vec | Inv(Z(Vec)) = 1, Aut(id) = k×; [ENO] Prop. 7.1 gives π₂ = Inv(Z(C)), π₃ = k× | agrees | C03 |
| 0.3 Pic(B) → Aut_br(B) | B symmetric; B = Z(C) | symmetric: α₊ = α₋, θ_M = id, not injective in general; nondegenerate: iso by DN Cor. 4.6 | statement true; ENO gives no proof | R02, R03, C04 |
| 1.1 BrPic(C) ≅ Aut_br(Z(C)) | C = Vec; C = Vec_{C₂} | Vec: both trivial ([ENO] Prop. 4.9, k closed); Vec_{C₂}: both of order 2 | agrees with [ENO] Thm 1.1 | none |
| 1.2 BrPic(Vec_A) ≅ O(A⊕A*, q) | A = C₂ | q = −1 only at (1,χ); O(q) fixes (1,χ): order 2. Automorphisms preserving b_q: GL₂(𝔽₂), order 6 | q, not b_q, is the parameter, as README says | C01 |
| 1.2 Lagrangian correspondences | identity; graph of an isometry | diagonal is the identity ([ENO] after Lemma 10.1); isomorphisms = graphs of isometries (Prop. 10.2) | agrees on hyperbolic groups only | C01 |
| 2.1 components invertible | G = 1; Vec_G | G = 1: E = C; Vec_G: each component Vec, products equivalences ([ENO] Thm 6.1) | agrees | none |
| 2.2 O₃ and H² torsor | G = 1; C = Vec; change M by L | G = 1: H³ = 0; Vec: Z_inv = 1; change of T is L_{fg,h} L_{f,g} ρ_f(L_{g,h})⁻¹ L_{f,gh}⁻¹, a twisted coboundary ([ENO] §8.4) | agrees with Thms 8.4, 8.5 | C06 |
| 3.1 O₄ | C = Vec; change α by λ | Vec: ν is the coboundary of the associator cochain, zero iff ω is a 3-cocycle; ν′/ν = λ_{g,h,k}λ_{f,gh,k}λ_{f,g,h}/(λ_{f,g,hk}λ_{fg,h,k}) ([ENO] (60)) | agrees with Thm 8.8 | none |
| 3.2 H³ torsor, marked data | C = Vec, G = C₂ | H³(C₂,k×) = {x : x² = 1} = ±1: two associators on Vec_{C₂}; unmarked count is not claimed | agrees with Thms 1.3, 8.9 | none |
| 3.3 PW quadratic | L₁ = L₂ = L; trivial L | PW(L²) = PW(L)² b_q(L,L), so not a homomorphism unless b_q∪ vanishes; PW(1) = 1; O₄(c,LM)/O₄(c,M) = PW_M(L) ([ENO] Props 8.12, 8.15) | agrees | none |
| 4.1 crossed extensions | G = 1; B symmetric | G = 1: B itself; coefficient groups Inv(B), k× from [ENO] Prop. 7.3 | consistent with Thm 7.12; O₃/O₄ form not in source | C05 |
| 4.2 TY as C₂-extension | A = C₂; general A | A⊕A* ≅ Fun(C₂,A) so Hⁱ = 0 for i > 0; H⁴(C₂,k×) = k×/(k×)² = 1; H³ = ±1; τ = ±\|A\|^(−1/2): two classes | agrees with [ENO] Ex. 9.4 | R01 |
| Worked example, A = C₂ | Ising fusion rules | FPdim(m)² = \|A\| = 2, total 1+1+2 = 4 | agrees | none |
| Headline: torsors, not classes | O₃ = 1 | product systems: H²(G,Z_inv)-torsor; associators: H³(G,k×)-torsor ([ENO] Thms 8.5, 8.9) | agrees | none |

- Downstream use: `BrPic(C) ≅ Aut_br(Z(C))`, 5 clauses: fusion category over k → PivotalSpherical on main; Z(C) braided → Mathlib `CategoryTheory.Center`; invertible bimodule and its product → 0.1 with TensorMoritaAndCentres 2.1; BrPic as a group → 0.2; the homomorphism and its inverse → 1.1 with TensorMoritaAndCentres 3.2.
- Downstream use: classification of marked G-extensions by (c, M, α), 6 clauses: G-extension → Conventions; c → 2.1; O₃ and its coefficients → 2.2 with Mathlib group cohomology of a representation; H² torsor → 2.2 with Mathlib torsors; O₄ → 3.1; H³ torsor and inverse extraction → 3.2. Nondegeneracy over k, used by 0.3 only, has no provider (R02).
- Source locators checked against the text: 19 in [ENO] arXiv v2 (Theorems 1.1, 1.3, 5.2, 6.1, 7.12, 8.4, 8.5, 8.8, 8.9; Propositions 7.1, 7.3, 8.10, 8.12, 8.15, 9.3; Corollary 1.2; equation (58); Example 9.4; §10.1–10.3) and 2 in Davydov–Nikshych arXiv v1 (Theorem 4.3, Corollary 4.6).
- Library declarations opened at the pin: `CategoryTheory.Center` (`Mathlib/CategoryTheory/Monoidal/Center.lean`); the directory `Mathlib/RepresentationTheory/Homological/GroupCohomology` (FiniteCyclic, Shapiro, LowDegree present); no bimodule-category, fusion-extension or Brauer–Picard declaration in either pinned library.
- Cross-roadmap citations resolved: TensorMoritaAndCentres Layers 0–3, ConcreteFusionCategories Layers 0–2, 3.1, 3.2, TensorGroupActionsAndEquivariantization Layer 3 and 1.3, BraidedFusionAndModularData 0.1, 0.2, 1.2 (all at their open heads); CohomologyOfGroups 1.4, 5.4, 6.1 (main).
- Dependency check: one problem, the cycle quoted in R01; no upward line. Elaboration: not run, there is no Lean file.

Overlap check: read ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, TensorMoritaAndCentres, BraidedFusionAndModularData (open) and PivotalSpherical, OcneanuRigidity, PresentationsOfMonoidalCategories (main); the O₃/O₄ derivation of the Tambara–Yamagami classification is shared with ConcreteFusionCategories 3.2 and should be owned here (R01); crossed products and braided G-crossed definitions are owned by TensorGroupActionsAndEquivariantization, balanced products and centre transport by TensorMoritaAndCentres, and each disclaims Brauer–Picard and extension classification; nothing shared with the three on main.

Source independence: 16 passages compared with 1 source ([ENO]), none shared; largest share ENO, 13 of 13 locators in the layers; contents compared with ENO: independent (Layer 0 ↔ §4 and §5.4, Layer 1 ↔ §5 and §10, Layer 2 ↔ §6 and §8.2–8.5, Layer 3 ↔ §8.6–8.7, Layer 4 ↔ §7.8 and §9.2; §7's topological route is not used, and the order of Layers 2–3 is forced by O₄ depending on a product system). [EGNO] was not read.

Research link: The headline targets are Theorems 1.1 and 1.3 of Etingof–Nikshych–Ostrik (2010), with the Picard case completed by Davydov–Nikshych (2012 preprint); [ENO] Example 9.4 uses them to rederive the Tambara–Yamagami classification. Rests on the README's sources and the two texts read.

## Not verifiable

- [EGNO] §§7.12, 7.16, 8.23–8.24, 9.7 and its errata: not read; the README attaches them to no statement.
- The numbering of the published versions (Quantum Topol. 1 (2010) for [ENO]; Algebra Number Theory 7 (2013) for Davydov–Nikshych): only the arXiv versions were read.
- [DGNO] Proposition 3.7 (nondegenerate iff factorizable), quoted from [ENO] §5.4: not opened.
- The original Tambara–Yamagami paper: not read; the comparison in 4.2 was checked against [ENO] Example 9.4 only.
- Ownership against open pull requests was checked through the search of all open heads for the Brauer–Picard group and through the five closest open roadmaps; other open roadmaps were not read in full.

## Source issues

- **Gap** in ENO at Theorem 5.2, §5.4 (arXiv v2): the source says the two functors between Pic(B) and braided autoequivalences are mutually inverse and defers the proof to a later article; it should be supported by a proof; affects a stated result; corrected in print at Davydov–Nikshych, Theorem 4.3 and Corollary 4.6.
- **Misprint** in ENO at Theorem 8.9 (arXiv v2): the source says the associativity constraints form a torsor named with superscript 2 and subscript c; it should be the torsor with superscript 3 and subscript c,M, as in Theorem 1.3; affects nothing.

## For the human reviewers

- Scope and sources: every locator in the layers is to one article, [ENO] (Quantum Topol. 2010), whose two main theorems are the roadmap's headlines; the proof of one consumed statement is in a second article the README does not cite (R03).
- Dependencies: four of the five suppliers (TensorMoritaAndCentres, BraidedFusionAndModularData, TensorGroupActionsAndEquivariantization, ConcreteFusionCategories) are open pull requests by the same author, none yet on main; the description states that the drafting and the author-side review were AI-assisted.
