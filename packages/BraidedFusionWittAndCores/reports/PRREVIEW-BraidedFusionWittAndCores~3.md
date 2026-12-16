# Review of BraidedFusionWittAndCores (pull request #6418 at 0ea6730)

**Verdict:** needs changes

**Summary.** Changes are needed, for one finding: the new supplier-contract paragraph says that the action of G on the neutral component of a de-equivariantization is faithful, which is false in general and is not what the cited supplier section states. The five findings of the previous review are repaired: nondegeneracy is now standing in Layers 1–3, the product classification of 0.2 is stated from Davydov–Nikshych–Ostrik, the locators are exact, 3.2 uses the Tau Ceti quadratic modules, and the folder has its Lean file. There are three small corrections and three format notes; one ownership question is left to the human reviewers.

## R01 (P2) — The supplier contracts say the group action on the neutral component is faithful; it is not, and the cited section does not say so

In the Exact supplier contracts (line 129): "TensorGroupActionsAndEquivariantization §§0.3, 2.1–2.2 and 3.1–3.2 supplies the complex local-module convention, de-equivariantization and its faithful neutral-component action." An implementer of 4.1–4.2 who takes this contract at its word identifies the symmetry image Γ with G, and the independence statement of 4.2 (cores with conjugate images Γ) is then stated for the wrong group.

Take C = Rep(G) with G nontrivial and E = C, which is maximal Tannakian. Then E′ = C, the core (E′)_G is Vec, and G acts trivially on it: the action is not faithful and Γ = 1. The supplier does not claim otherwise: TensorGroupActionsAndEquivariantization §3.1 says the grading is "not required faithful", and §3.2 proves faithfulness of the G-grading (not of the action) only when D is nondegenerate; in the same example the grading of C_G = Vec is not faithful either. Section 4.1 of this README is right ("Retain the action of G and its image Γ").

Smallest change: delete "faithful" in that sentence, or write "de-equivariantization, its G-grading (faithful when D is nondegenerate) and the action of G on the neutral component, whose image is the Γ of 4.1".

## C01 — Section 1.1 is now stated for nondegenerate C only, while Lemma 3.11 has no such hypothesis and 4.2 still lists §1.1 for categories that are not nondegenerate

After the repair, 1.1 reads "For nondegenerate braided fusion C and connected étale A … prove FPdim(C_A)=FPdim(C)/FPdim(A)", and the Conventions put Layer 1 under nondegeneracy. DMNO Lemma 3.11 is for a connected étale algebra in any braided fusion category. The needs line of 4.2 (line 114) still lists "§§0.2, 1.1", but Layer 4 does not assume nondegeneracy, and what 4.2 took from the old 1.1 (local modules over a general field) now sits in §0.1; the dimension FPdim(E′)/|G| is already given by TensorGroupActionsAndEquivariantization §2.1.

Either state the formula of 1.1 for braided fusion C, as the lemma does, or replace §1.1 by §0.1 in the needs line of 4.2.

## C02 — The Scope sentence on the quadratic-module Witt quotient does not say how it relates to the successor IntegralLattices names

"… and the finite-quadratic-module Witt quotient that IntegralLattices leaves to a successor" (line 118). IntegralLattices names that successor, `FiniteQuadraticModuleWittTheory`, and gives it four items in its Scope table: orthogonal sum, metabolic reduction, the Gauss-sign homomorphism to `ℤ/8`, and the equivalence of the trivial Witt class with the existence of a Lagrangian subgroup. Section 3.2 here states the quotient with product, inverse and isotropic reduction, but neither of the last two. A reader of either roadmap cannot tell who owns those.

Either add the two statements to 3.2 (both are short: the Gauss sign is additive and vanishes on metabolic modules by `TauCeti.FiniteQuadraticModule.gaussSign_eq_zero_of_isMetabolic`), or say in Scope that they remain with the successor named by IntegralLattices.

## C03 — The description names a revision head that is not this head

"Revision head: 8990049142e8d2e07abf64bc1409a2634e3f4a84." The pull request is at 0ea6730; the two differ by one line of `TauCetiRoadmap/BasedRingsAndFusionGradings/Suggested.lean`. Update the hash or drop the line. The description would also do well to say that this roadmap now takes the Witt quotient of finite quadratic modules (C02) and cites IntegralLattices 1G–1H and the Tau Ceti quadratic-module declarations.

## N01 — One sentence that hands the targets to the papers remains

Section 4.2 (line 112) still ends "The cited papers supply the detailed targets."; its locators are exact, so the sentence can go, as in the other nine sections.

## N02 — Library names are written without their namespaces

`IsCommMonObj` is `CategoryTheory.IsCommMonObj`; `IsMetabolic`, `primaryDecomposition` and `nonempty_isometry_iff_bilinear_isometry_and_gaussSign_eq` are in `TauCeti.FiniteQuadraticModule`. In 0.1 and 3.2 they are also outside code font.

## N03 — The module docstring of `Suggested.lean` is titled "missing headline interfaces"

The house form is "<title>: target signatures", with a sentence that the roadmap is `README.md` and this file is not the roadmap. The content (each headline and the carrier it lacks) is as it should be.

## Previous findings

- R01 — repaired: Conventions, "Layers 1–3 concern nondegenerate braided fusion C (and D) … Layers 0 and 4 do not assume nondegeneracy"; 1.2, 2.1, 2.2, 3.1 each open "For nondegenerate braided fusion C". The repair narrowed 1.1 (C01).
- R02 — repaired: 0.2 states "connected étale A₁∈C and A₂∈D, fusion subcategories C₁⊂C_(A₁)^loc and D₁⊂D_(A₂)^loc, and a braided equivalence φ:C₁^rev≃D₁", with DNO Corollary 3.3, Lemma 3.5, Theorem 3.6.
- R03 — repaired: every section 0.1–4.1 carries DMNO, DNO or DGNO locators by number; EGNO §8.27.1 and §8.27.3 are marked "a survey". One leftover sentence in 4.2 (N01).
- R04 — repaired: 3.2 opens "Use TauCeti.FiniteQuadraticModule, IsMetabolic, primaryDecomposition and nonempty_isometry_iff_bilinear_isometry_and_gaussSign_eq, as recorded by IntegralLattices milestones 1G–1H"; Scope claims only the Witt quotient (C02).
- R05 — repaired: `Suggested.lean` exists, imports `Mathlib.CategoryTheory.Monoidal.CommMon_`, states nothing and names the missing carriers; it elaborates with no message.
- C01 — repaired: 3.2 states W_pt(2)≅ℤ/8⊕ℤ/2, ℤ/4 for p≡3 mod 4, ℤ/2⊕ℤ/2 for p≡1 mod 4.
- C02 — repaired: order 16 now by the ℤ/4 representative of the square and injectivity of W_pt→W; "Over ℂ also compute the positive spherical Gauss-sum comparison."
- C03 — repaired: nondegeneracy and the squared denominator are deduced in 1.2 after the centre decomposition.
- C04 — repaired: 0.1 names `CategoryTheory.MonObj` and `IsCommMonObj` and defines separability itself.
- C05 — repaired: 4.1 identifies the core with (E′)_G "by TensorGroupActionsAndEquivariantization §3.2" and lists the finite-group step as its own.
- N01 — repaired: the three contract subsections name their roadmaps and sections; the repair introduced R01.
- N02 — repaired: Checks added under 1.2 and 3.2, both true.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| 0.1 separability by bimodule section; local modules braided fusion | Rep(G), A=Fun(G) | C_A=Vec, semisimple; DMNO Def. 2.5, Prop. 2.7, Def. 3.1 read | agrees |
| 0.2 classification in C⊠D, FPdim(A)=FPdim(A₁)FPdim(A₂)FPdim(C₁) | D=C^rev, A₁=A₂=𝟙, C₁=C; C₁=Vec | graph algebra ⊕X*⊠X of dimension FPdim(C); A₁⊠A₂ of dimension FPdim(A₁)FPdim(A₂) | DNO Thm 3.6, Lemma 3.5 |
| 1.1 FPdim(C_A)=FPdim(C)/FPdim(A) | Rep(G), A=Fun(G) (degenerate C) | 1 = \|G\|/\|G\| | true without nondegeneracy; C01 |
| 1.2 Z(C_A)≃C⊠(C_A^loc)^rev, FPdim(C_A^loc)=FPdim(C)/FPdim(A)² | Z(Vec_G), A canonical; A=𝟙 | \|G\|²/\|G\|²=1; Z(C)≃C⊠C^rev | DMNO Cor. 3.30, 3.32; Check true |
| 2.1 Witt relation, now with nondegeneracy | D=C | C⊠C^rev≃Z(C) holds for nondegenerate C | DMNO Def. 5.1, Cor. 5.9 |
| 2.2 [C]=[C_A^loc], FPdim(A)²≤FPdim(C) | semion, A=𝟙; Z(Vec_G) | 1≤2; \|G\|²≤\|G\|² | DMNO Prop. 5.4, 5.8 |
| 3.1 maximal algebra gives anisotropic representative | Z(Vec_G) | maximal A Lagrangian, C_A^loc=Vec | DMNO Thm 5.13 |
| 3.2 primary pieces of W_pt | p=2; p=3; p=5 | ℤ/8⊕ℤ/2; ℤ/4; ℤ/2⊕ℤ/2 | DMNO §5.3, p. 26 |
| 3.2 Ising order 16 | ℤ/4 with q(1)=e^(3πi/4) | Gauss sum 2q(1), normalised a primitive 8th root: order 8; Ising order 16 | DMNO §6.4(3), DGNO Lemma B.24 |
| 3.2 Check, semion | ℤ/2, q(1)=i | Gauss sum (1+i)/√2 primitive 8th root, order 8; Lagrangian dimension √2 ∉ ℤ | true |
| 4.1 core = (E′)_G, image Γ | C=Rep(G), E=C | core Vec, action trivial, Γ=1 | section right; contract sentence wrong (R01) |
| 4.2 FPdim(Core)=FPdim(E′)/\|G\| (cited by C01) | Rep(G); sVec | \|G\|/\|G\|=1; 2/1=2 | TensorGroupActionsAndEquivariantization §2.1 gives it |

The rows of the previous review for statements this change does not touch stand as in that review, of `44006b4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | TensorMoritaAndCentres §0.1 | yes | yes | relative tensor over an algebra |
| 0.1 | TensorGroupActionsAndEquivariantization §0.3 | yes | yes | ℂ-linear; extended in 0.1 |
| 0.2 | FiniteTensorAndExactModuleCategories §0.4 | yes | yes | at this head |
| 0.2 | TensorGroupActionsAndEquivariantization §0.3 | yes | yes | |
| 1.1 | FiniteTensorAndExactModuleCategories §0.5 | yes | yes | FP dimension |
| 1.1 | BraidedFusionAndModularData §§0.1, 1.2, 4.2 | yes | yes | at this head |
| 1.2 | TensorMoritaAndCentres §§3.1–3.3 | yes | yes | |
| 1.2 | BraidedFusionAndModularData §§0.2, 1.2, 2.3 | yes | yes | |
| 2.1 | TensorMoritaAndCentres §§2.1–2.2, 3.1–3.2 | yes | yes | |
| 3.1 | FiniteTensorAndExactModuleCategories §0.5 | yes | yes | strict positivity on nonzero objects |
| 3.2 | IntegralLattices 1G–1H | yes | yes | names the four declarations; Witt group left to a named successor (C02) |
| 3.2 | ConcreteFusionCategories §§2.1–2.2, 3.1–3.2 | yes | yes | |
| 3.2 | BraidedFusionAndModularData §§3.1, 4.1 | yes | yes | now used over ℂ only |
| 3.2 | PivotalSpherical §6.3 | yes | yes | over ℂ, as 3.2 now says |
| 4.1 | BraidedFusionAndModularData §§0.1, 4.2 | yes | yes | |
| 4.1 | TannakianCategories §4.4 | yes | partly | finiteness of G is now 4.1's own step |
| 4.1 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2 | yes | yes | no faithful action there (R01) |

- Source locators checked against the text this round: 33 (DMNO 24, DNO 3, DGNO 6), all of the changed sections 0.1–4.1; 4.2 is unchanged.
- Library declarations opened at the pin: `CategoryTheory.MonObj`, `CategoryTheory.IsCommMonObj` (`Mathlib/CategoryTheory/Monoidal/Mon.lean`); `TauCeti.FiniteQuadraticModule` (ℚ/ℤ-valued, `…/Quadratic/Basic.lean`), `IsMetabolic` (`…/Metabolic.lean`), `primaryDecomposition` (`…/Primary/Decomposition.lean`), the comparison theorem (`…/Comparison.lean`, needs `A.IsNondegenerate`), `gaussSign_eq_zero_of_isMetabolic`.
- No de-equivariantization, local-module or Witt-group declaration under `TauCeti/CategoryTheory` at the pin, so the docstring's "not statable" reasons hold.
- Cross-roadmap citations resolved: 17 rows above.
- Dependency check: `depcheck: 35 roadmaps, 132 edges, 0 problem(s)`; no upward or cyclic edge.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no warning; it has no declaration, so there is no signature to compare and nothing to probe for padding.
- No file outside the pull request's own eight roadmap folders is changed.

Overlap check: read FusionExtensionsAndBrauerPicard, ConcreteFusionCategories, BraidedFusionAndModularData (and TensorGroupActionsAndEquivariantization, IntegralLattices); metric groups: ConcreteFusionCategories §2.1; finite quadratic modules and their classification: Tau Ceti and IntegralLattices 1G–1H, cited; their Witt group: claimed here, named by IntegralLattices for `FiniteQuadraticModuleWittTheory`, which exists neither on main nor among the open pull requests (C02); neutral component = (E′)_G: TensorGroupActionsAndEquivariantization §3.2, cited.

Source independence: changed passages only; 8 passages compared with 3 sources (DMNO, DNO, DGNO), none shared; largest share DMNO, 28 of 43 locators; no layer added, removed or reordered, so the contents were not compared again (previous review: independent of DMNO §§3–5).

Research link: Layers 0–3 are the Witt group of Davydov–Müger–Nikshych–Ostrik (2013) with the product classification of Davydov–Nikshych–Ostrik (2013); Layer 4 is the core of Drinfeld–Gelaki–Nikshych–Ostrik (2010). Rests on the README's References and on those texts, read at the locators above.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- IntegralLattices (on main, Scope table) assigns the Witt group of finite quadratic modules to a successor it names `FiniteQuadraticModuleWittTheory`; this README's Scope (line 118) now claims that quotient. No roadmap of that name exists on main or in an open pull request.
