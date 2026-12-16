# Review of BraidedFusionWittAndCores (pull request #6418 at ce8b216)

**Verdict:** needs changes

**Summary.** Needs changes: the statements of the new §4.3 agree with Natale's Theorems 1.1, 4.1–4.2 and Green–Nikshych's Proposition 3.10, but its proof route rests on four results that are neither targets of this roadmap, nor stated by a section it cites, nor given a locator (one finding). The revised §3.2, Scope and contracts correctly hand the arithmetic Witt quotient to FiniteQuadraticModuleWittTheory. There are two small corrections and one format note; nothing is left for a human to decide.

## R01 (P2) — The route of §4.3 uses four results that no target, cited section or locator provides

An implementer of §4.3 has the two classification theorems as targets but not what their proofs stand on, and one cited supplier does not contain what it is cited for.

(a) Natale's Theorem 4.1 is proved from her Theorem 3.1 (an integral weakly group-theoretical braided fusion category is pointed or contains a nontrivial Tannakian subcategory) and Corollary 3.2 (the Γ-anisotropic form, with a Tannakian subcategory of prime dimension); the proof invokes them three times (Natale2017 lines 599, 612, 620). §4.3 (lines 127–136) lists the ingredients of the induction and does not mention this existence theorem; FusionArithmeticAndLifting §§0.1–0.3 state closure, weak integrality and descent, and its §1.2 only the nilpotent case.

(b) "the multiplicity-free generalized Tambara–Yamagami step" (line 131) is, in Natale's proof of Theorem 4.2, a theorem of another paper: a nondegenerate braided category with generalized Tambara–Yamagami fusion rules is I ⊠ D (Natale2017 lines 662–667, her reference [21], Theorem 5.5). §4.3 gives it no statement and no locator, and ConcreteFusionCategories §§3.1–3.2 treat only TY(A,χ,τ) as fusion categories.

(c) "an Ising braided category" and "an Ising factor has primitive sixteenth-root charge" (lines 122, 149–150): ConcreteFusionCategories §§3.1–3.2, cited for them, construct and classify Tambara–Yamagami fusion categories and say of [Siehler] that "braiding classification is not a target here"; no section of that README mentions a braiding on TY(ℤ/2), its nondegeneracy or its Gauss sum. §3.2 here uses "Ising braidings" in the same way.

(d) "Its multiplicative central charge is 1 and is unchanged by the core construction" (lines 147–148): BraidedFusionAndModularData §3.1 defines τ± and proves τ⁺τ⁻=dim, and §2.3 gives modularity of the centre; neither states τ⁺(Z(A))=dim(A), and no cited section states invariance of τ⁺/√dim under passing to the neutral component (Green–Nikshych assert both inside the proof of Proposition 3.10, referring to DGNO §6.2).

Smallest change: make each a target of §4.3 (or, for (c), of §3.2) in one sentence with its hypotheses and locator: Natale Theorem 3.1 and Corollary 3.2; the generalized Tambara–Yamagami theorem with its locator in Natale's 2013 paper; the braidings on an Ising fusion category with their nondegeneracy, anisotropy and central charge (DGNO Appendix B, which Natale's introduction names for this); and the two central-charge statements with their locators in DGNO §6. Then the citation of ConcreteFusionCategories reads "for the Ising fusion category TY(ℤ/2,χ,τ)".

## C01 — The needs line of §4.3 omits the section that makes the centre nondegenerate

§4.3 says "The centre is nondegenerate, hence this crossed grading is faithful" (line 141), which is BraidedFusionAndModularData §2.3 (factorizability of the Drinfeld centre). The needs line (line 161) lists §§0.1–0.2, 3.1, 4.1–4.2 of that roadmap; the supplier contract does list §2.3. Add §2.3 (and §1.2, through which §2.3 gives a trivial transparent centre) to the needs line.

## C02 — The description does not state the new §4.3 or its two new suppliers

The description speaks of "braided Witt classes/cores" and of the quadratic-module supplier, but not of the change this head makes to the folder: §4.3 (the pointed or pointed ⊠ Ising classification of weakly group-theoretical cores, and the pointed core of Z(A)), with FusionArithmeticAndLifting §§0.1–0.3 and BasedRingsAndFusionGradings §3.3 as new suppliers. A sentence such as "BraidedFusionWittAndCores gains §4.3, the classification of cores of weakly group-theoretical braided fusion categories (Natale) and the pointed core of a centre (Green–Nikshych), consuming FusionArithmeticAndLifting §§0.1–0.3 and BasedRingsAndFusionGradings §3.3" would be right.

## N01 — Missing spaces in the added lines

"Section4.3" (contracts, line 193, and the module docstring of `Suggested.lean`), "Theorem1.1", "Theorems4.1–4.2" and "Proposition3.10" (References) lack the space.

## Previous findings

- R01 — repaired: unchanged at this head; the contract still reads "its G-grading (faithful when the original braided category is nondegenerate) and the action of G on the neutral component, whose image is the Γ retained in §4.1".
- C01 — repaired: the needs line of 4.2 is still "§4.1; §§0.1–0.2; TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2".
- C02 — repaired, and superseded: Scope now says FiniteQuadraticModuleWittTheory "owns the arithmetic quotient, isotropic reduction, prime-primary Witt relations, Gauss-sign homomorphism and trivial-class/Lagrangian theorem"; that roadmap is added by this pull request and states them.
- C03 — partly repaired: the description is accurate on the earlier changes but leaves out §4.3 (C02 above).
- N01 — repaired: the Source line of 4.2 ends at "§5.5.2."
- N02 — repaired: library names are written in full in 0.1, 3.2 and the contracts.
- N03 — repaired: the docstring keeps "target signatures" and "this file is not the roadmap".

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| 4.3 core ≃ P or P⊠I; integral ⇒ pointed | C=Ising; C=Rep(G); C=Ising⊠Ising | Ising: only Tannakian subcategory Vec, core Ising (P=Vec); Rep(G): core Vec; Ising⊠Ising: core pointed (DGNO Lemma B.24) | agrees with Natale Theorem 1.1 |
| 4.3 integral ⇒ core integral | simple X of D, Y of D^G over X | FPdim Y = e·[G:H]·FPdim X ∈ ℤ, FPdim X rational algebraic integer, so integer | true; uses supplier §1.2 on stabilizers |
| 4.3 centre: D_e pointed | Z(Ising); Z(Vec_G) | ξ(Z(A))=1; ξ(P)⁸=1, ξ(I) primitive 16th root, product ≠1; Z(Vec_G): D=Vec_G, D_e=Vec | agrees with Green–Nikshych Proposition 3.10 |
| 4.3 Check, Z(Ising) | FPdim | FPdim(Ising)=1+1+2=4, FPdim Z=16; Z≃Ising⊠Ising^rev has σ⊠𝟙 of dimension √2; core pointed although Z not integral | true |
| 4.3 Check, Ising nonpointed core | pointed part of Ising | sVec with twist −1 on ψ, not Tannakian; core = Ising, FPdim σ=√2 | true; integrality not removable |
| 4.3 grading faithful for a centre | Z(Vec_G), E=Rep(G); contrast C=Rep(G) | support G; support {e} | faithful iff E∩C′=Vec, true for nondegenerate Z(A) |
| 3.2 transported relations | supplier generators a=[ℤ/2,x²/4], b=[ℤ/4,x²/8] | a order 8, b−a order 2, so b order 8; Ising²=ℤ/4 class of order 8, Ising order 16 | consistent with W(2)≅ℤ/8⊕ℤ/2 |
| 3.2 supplier Lagrangian witness for 2b−2a | (1,1,1,0), (0,2,1,1), their sum | 2/8−1/4=0; 4/8−2/4=0; 10/8−1/4=1≡0; subgroup order 8=√64 | isotropic, Lagrangian |
| 3.2 isotropic reduction ↔ local modules | (A,q)=hyperbolic on ℤ/2×ℤ/2, H=ℤ/2×0 | H⊥/H=0; C(A,q)=Z(Vec_ℤ/2), regular algebra of Rep(ℤ/2), local modules Vec | agree |

The rows of the previous reviews for statements this change does not touch stand as in the previous review, of `0e3dde0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | FiniteQuadraticModuleWittTheory §§1.1, 2.1–2.2 | yes (this pull request) | yes | §1.1 quotient, operations, [A]=[H⊥/H]; §2.1 prime-primary generators and relations; §2.2 dictionary along ε |
| 3.2 | ConcreteFusionCategories §§2.1–2.2, 3.1–3.2 | yes | partly | metric groups yes; Ising only as a fusion category (R01 c) |
| 3.2 | BraidedFusionAndModularData §§3.1, 4.1 | yes | yes | |
| 3.2 | PivotalSpherical §6.3 | yes | yes | over ℂ |
| 4.3 | FusionArithmeticAndLifting §§0.1–0.3 | yes (this pull request) | yes | towers and witnesses, closure under centres, subcategories, Morita equivalence; weak integrality; field of definition |
| 4.3 | BasedRingsAndFusionGradings §3.3 | yes (this pull request) | yes | square-class grading, integral neutral component |
| 4.3 | ConcreteFusionCategories §§2.1–2.2, 3.1–3.2 | yes | partly | no braiding on TY(ℤ/2) (R01 c) |
| 4.3 | BraidedFusionAndModularData §§0.1–0.2, 3.1, 4.1–4.2 | yes | partly | τ± defined; centre nondegeneracy is §2.3 (C01); central charge of a centre not stated (R01 d) |
| 4.3 | TensorGroupActionsAndEquivariantization §§1.1–1.2, 2.1–2.2, 3.1–3.2 | yes | yes | |
| 4.3 | TensorMoritaAndCentres §§3.1–3.2 | yes | yes | |
| 4.3 | PivotalSpherical §§6.3, 6.9 | yes | yes | canonical positive structure over ℂ |

- Source locators checked against the text this round: 4 (Natale2017 Theorem 1.1 at lines 80–85, Theorems 4.1 and 4.2 at lines 590–679; GreenNikshych2019 Proposition 3.10 at lines 411–431), with Natale Theorem 3.1 and Corollary 3.2 (lines 482–564) read for R01. The locators of 3.2 are unchanged.
- Cross-roadmap citations resolved: 11 rows above, on main or at this head; the open roadmap WeaklyGroupTheoreticalBraidImages cites §4.3 as its supplier and plans no core classification of its own.
- Library at the pin: no declaration for weakly group-theoretical categories, Tannakian subcategories or de-equivariantization in Mathlib or Tau Ceti, so the docstring's statement that the §4.3 headline is not statable holds.
- Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`; no upward or cyclic edge.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no message; it has no declaration, so there is no signature to compare and nothing to probe for padding.
- No file outside the pull request's own nine roadmap folders is changed.

Overlap check: read WeaklyGroupTheoreticalBraidImages, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard (and FiniteQuadraticModuleWittTheory, FusionArithmeticAndLifting); arithmetic Witt quotient, its relations and the metric-group dictionary: FiniteQuadraticModuleWittTheory; categorical injection and Ising comparison: here (§3.2); core classification and pointed core of a centre: here (§4.3), consumed by WeaklyGroupTheoreticalBraidImages; closure of weak group-theoreticalness: FusionArithmeticAndLifting §0.2.

Source independence: changed passages only; 5 passages (the three statement paragraphs and the Check of 4.3, the changed sentences of 3.2) compared with 3 sources (Natale2017, GreenNikshych2019, DMNO §5.3), none shared; largest share DMNO, 28 of 47 locators; a section was added inside Layer 4 and no layer was added, removed or reordered, so the contents were not compared again.

Research link: Layers 0–3 are the Witt group of Davydov–Müger–Nikshych–Ostrik (2013) with the product classification of Davydov–Nikshych–Ostrik (2013); Layer 4 is the core of Drinfeld–Gelaki–Nikshych–Ostrik (2010), with Natale's (2017) classification of weakly group-theoretical cores, used by Green–Nikshych (2019) for braid group images. Rests on the README's References and those texts.

## Not verifiable

- Natale's 2013 theorem on generalized Tambara–Yamagami fusion rules (her reference [21], Theorem 5.5) was not opened; R01 (b) rests on Natale2017's own citation of it.

## Source issues

- **Misprint** in GreenNikshych2019 at the proof of Proposition 3.10, p. 10: the source says the canonical spherical structure is on the integral category Z(A); it should be the weakly integral (pseudo-unitary) category Z(A), as its preceding clause says; affects nothing.
- **Misprint** in Natale2017 at the proof of Theorem 4.2, p. 15: the source says the adjoint subcategory is pointed by Proposition 4.1 (twice); it should be Theorem 4.1, there being no Proposition 4.1; affects nothing.

## For the human reviewers

- none
