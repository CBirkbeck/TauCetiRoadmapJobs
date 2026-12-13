# Review of PeriodsAndSpecialValues (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of the 34 lines changed since `70e094a`. The previous review had no finding; four of its six remarks are repaired (the scope list and the Layer PS.9 introduction now name mixed Tate motives over a number field, PS.9.24 carries its Deligne–Goncharov locators, the vanishing argument covers weight zero, the Ext groups are in code spans), and the repairs were checked against the source and recomputed. The other changed lines are supplier citations rewritten to the ids the suppliers' headings carry; each resolves on `main` to a section that states what is used. One citation in untouched text of a changed line does not resolve: IntegralLattices has no milestone 5H. Accepted with no finding; one small correction and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: PS.8.4 cites IntegralLattices milestone 5H, which IntegralLattices does not have

PS.8.4 (lines 1389, 1391 and its *Needs:* line 1407), the Layer PS.8 dependencies (line 1825), the prerequisites list (line 2434) and the contract for IntegralLattices (line 2474) cite "Layer 5 milestones 5G–5H" for existence and uniqueness of primitive embeddings into even unimodular lattices. IntegralLattices on `main` has 5G (existence, Nikulin Theorems 1.12.2 and 1.12.4) and then 5I; its scope table and its references assign the uniqueness theorem (Nikulin Theorem 1.14.4, "label 5H") to IntegralLatticesPartII, and no folder of that name is on `main` or in an open pull request. So the uniqueness half that PS.8.4 uses for the abstract identification of the complement has no section to cite. This pull request changed only the K3Surfaces label on line 1407; the IntegralLattices citation is `main`'s text, so it does not block here. The smallest repair, for a separate change: cite 5G for existence alone, and for uniqueness either state the case PS.8.4 needs in PS.8.4 itself (even unimodular ambient lattice, both signature differences positive, complement rank at least the discriminant length plus two; Nikulin Theorem 1.14.4) or cite the section that owns it once one exists.

## N01 — The *Needs:* line of PS.9.24 (line 2364) omits PS.9.9, which its first Check uses for the comparison with MT(ℤ)

Add it, marked as used by the Check only. This note was made on the previous head and the line is unchanged.

## N02 — Untouched text: PS.3.3a (line 692) uses BorelRegulators §1.1, which no list of that supplier's sections names

PS.3.3a takes the Tate-divided coordinate structure from BorelRegulators §1.1. Its *Needs:* line (line 714), the BorelRegulators bullet of the prerequisites list (line 2430) and the contract heading for BorelRegulators (line 2516) do not list §1.1. For a separate pull request.

## Previous findings

The previous review (of `70e094a`) had no finding. Its small corrections and format notes at this head:

- C01 — repaired: the Layer PS.9 scope bullet (line 2419) now names "mixed Tate motives over a number field with their Tannakian group and extension groups (PS.9.24)"; the layer introduction (line 1828) says "over ℤ and over every number field, their Galois groups".
- C02 — repaired: the statement of PS.9.24 ends with "(DG, §1.1, printed pp. 3–5; §1.6, (1.6.11)–(1.6.12), pp. 13–14; §2.1, (2.1.2), pp. 18–19, stated there for the subcategories of Definition 1.4 …)"; each locator was read and agrees.
- C03 — repaired: line 2348 now reads "for n ≥ 0 and i ≤ 0 with (i, n) ≠ (0, 0) the degree 2n − i is either even and at least 2, or equal to 2k − 1 with k ≥ n + 1"; recomputed below.
- N01 — repaired: the three Ext groups (lines 2346 and 2354) are in code spans.
- N02 — not repaired: the *Needs:* line of PS.9.24 still omits PS.9.9; N01 above.
- N03 — not repaired (untouched text): N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| PS.9.24 vanishing route, as rewritten (n ≥ 0, i ≤ 0, (i,n) ≠ (0,0)) | (i,n) = (−1,0), (−2,0), (−3,0), (0,1), (−1,1), (−2,1), (0,0) excluded | degrees 1, 2, 3, 2, 3, 4; odd ones 2k−1 with k = 1, 2, 2 against n = 0, 0, 1, so k ≥ n+1 and the weight-n part is 0; even ones ≥ 2, K⊗ℚ = 0; (0,0): K₀⁽⁰⁾ = ℚ | true; every case of the claim covered (n < 0 by negative weights) | none |
| General form of the same sentence | i even; i odd | i even: 2n − i even and > 0, so ≥ 2; i odd: k = n + (1 − i)/2 ≥ n + 1; k = 1 only at (−1, 0), where K₁ has weight 1 ≠ 0 | as stated | none |
| PS.9.24 locator: DG §1.1 | (1.1.5) | Ext^i → Hom^i bijective for i ≤ 1, injective for i = 2; §1.1 on printed pp. 3–5 (DG lines 76–149) | as cited | none |
| PS.9.24 locator: DG (1.6.11)–(1.6.12) | number field k | Ext¹(ℚ(0), ℚ(n)) = K_(2n−1)(k)⊗ℚ, Ext² = 0; the Hom computation on printed p. 13, the displays on p. 14 (DG lines 389–395) | as cited | none |
| PS.9.24 locator: DG §2.1, (2.1.2), Definition 1.4 | finite-dimensional subspace of k^×⊗ℚ | G_ω = 𝔾_m ⋉ U_ω for the subcategory of Definition 1.4 (printed p. 7); (2.1.2) on p. 18 (DG lines 184, 486–496); each object has finitely many extension classes, so the union is MT(k) | as cited, with the qualification the README states | none |
| Layer PS.9 introduction and scope bullet | against PS.9.8, PS.9.9, PS.9.24 | MT(ℚ) and MT(ℤ) with their groups in PS.9.8–PS.9.9; MT(F), G_F = 𝔾_m ⋉ U_F, Ext¹, Ext² in PS.9.24 | both sentences true | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `70e094a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| PS.1.5 | MotivesAndAlgebraicCycles Layer 1, §6.10 and MC.2 | yes: "Layer 1: pure motives, twists, and duality", "6.10 Artin and pure Tate acceptance cases", "Layer 2 (MC.2): classical realizations and normalized comparisons" | yes: §1.1 projectors in the Karoubi envelope; §6.10 Artin motives as representations of the Galois group; MC.2 realizations and comparison | unchanged words of a changed line |
| PS.1.5 | AutomorphicLFunctionsAndLocalFactors AL.1 and AL.5 | yes, at this head (this pull request adds to that folder and keeps both layers) | yes: AL.1.3 local ε- and γ-factors; AL.5.1 imprimitive functions and leading terms | unchanged words |
| PS.1.5 | DirichletPadicLFunctions Layer 0 | yes, "Layer 0: complex special values, common algebraic data and the Iwasawa logarithm" | yes | formerly written L0 |
| PS.4.1 | SelmerIwasawaCohomology §§2.9, 2.21, 2.23, 2.24 | yes | yes: Galois Selmer groups; Selmer complex as a mapping fibre; condition-change triangles; lattice changes | formerly L2 |
| PS.4.1 | ArithmeticGaloisDuality D7 | yes, "Layer D7: Derived continuous cohomology and compact arithmetic duality" | yes: perfect amplitude and derived tensor at the head of the layer; D7.5 compact support with the Tate-modified fibre | unchanged words |
| PS.4.1 | NoncommutativeAndEquivariantIwasawa §F.3 | yes, "F.3 Continuous arithmetic cochains and duality" | yes: the ordinary-real complex with its real-plus determinant factor, against Tate-modified compact support | unchanged words |
| PS.4.1 | PadicMeasuresIwasawaAlgebras §5.1 | yes, "5.1 Determinant lines of perfect complexes" | yes: determinant line, trivialization of an acyclic complex, rational trivialization of [A → A] | unchanged words |
| PS.4.2 | PadicMeasuresIwasawaAlgebras §5.1 | yes | yes: the rational trivialization sends the determinant lattice of [A --a--> A] to a⁻¹A | unchanged words |
| PS.4.2 | ArithmeticGaloisDuality D7 | yes | yes: derived tensor, perfect amplitude and the Tor spectral sequence | unchanged words |
| PS.4.2 | SelmerIwasawaCohomology §3.14 | yes | yes: determinant line and its characteristic divisor | formerly L3 |
| PS.4.3 | SelmerIwasawaCohomology Layer 2 and §4.9 | yes | yes: §4.9 is the Bloch–Kato local condition | formerly L2, L4 |
| PS.4.3 | AutomorphicLFunctionsAndLocalFactors AL.5 | yes, "Layer AL.5: Values, signs and finite corrections" | yes: AL.5.1 Euler corrections of imprimitive functions | unchanged words |
| PS.4.3 | EllipticCurves Layer 4 | yes, "Layer 4: elliptic curves over local fields — reduction, Tate's algorithm, the Tate curve" | yes: reduction types and Tate's algorithm, from which the local index c_p is read | unchanged words |
| PS.5.3 | NoncommutativeAndEquivariantIwasawa Layer 7 | yes | yes: §7.9 global zeta isomorphism, §7.15 local ε-isomorphism, §7.13 determinant shift | formerly NE.7 |
| PS.5.4 | NoncommutativeAndEquivariantIwasawa Layer 7 | yes | yes: §§7.10, 7.13–7.14 Tate-motive descent and interpolation | formerly NE.7 |
| PS.5.4 | IntegralIwasawaTheory §11.1 and §11.7 | yes: "11.1 Twisting the integral CM order", "11.7 The all-prime integral theorem and its arithmetic presentation" | yes: §11.7 proves the integral determinant main conjecture for every prime p | unchanged words |
| PS.6.1 | MotivesAndAlgebraicCycles MC.2 | yes, "Layer 2 (MC.2)" | yes: the classical realizations and their comparisons | unchanged words |
| PS.6.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P3, R07.P5 | yes: "R07.P3 Fundamental period sequences with continuous sections", "R07.P5 Crystalline and de Rham realization data" | yes | unchanged words |
| PS.6.1 | SelmerIwasawaCohomology §2.9 and §§4.7, 4.9 | yes | yes: Galois Selmer groups; small-weight comparison; finite condition | formerly L2 |
| PS.6.2 | SelmerIwasawaCohomology Layer 2 and Layer 4 | yes | yes: Selmer structures and complexes; finite conditions | formerly L2, L4 |
| PS.6.5 | SelmerIwasawaCohomology Layer 2 and Layer 4 | yes | yes, as for PS.6.2 | formerly L2, L4 |
| PS.6.6 | SelmerIwasawaCohomology Layer 2 and Layer 4 | yes | yes, as for PS.6.2 | formerly L2, L4 |
| PS.6.6 | AutomorphicLFunctionsAndLocalFactors AL.3 | yes, "Layer AL.3: Rankin–Selberg theory and function-field factors" | yes: AL.3.2–AL.3.6 Rankin–Selberg integrals, poles and functional equations; AL.3.8 central periods | unchanged words |
| PS.6.6 | AutomorphicGaloisRepresentationsPartII AG2.5–AG2.6 | yes: "Layer AG2.5: Local comparison, monodromy and purity", "Layer AG2.6: Coefficient-prime comparison and compatible systems" | yes | unchanged words |
| PS.8.4 | K3Surfaces Layer 2 | yes | yes: §2.1 the integral cup lattice | formerly K2 |
| PS.8.4 | K3SurfacesAndSymplecticBoundedness §3.1 | yes, "3.1 Integral geometric étale invariants" | yes: free H² of rank 22 with perfect cup-trace pairing, compared with the singular cup lattice | unchanged words |
| PS.8.4 | IntegralLattices Layer 5 milestones 5G–5H and Layer 6 milestone 6A | 5G and 6A yes (the IntegralLattices roadmap under `TauCetiRoadmap/`); 5H no | 5G: existence of primitive embeddings into even unimodular lattices; 6A: indefinite unimodular classification; uniqueness (5H) is not stated there | unchanged words; C01 |
| PS.9.10 | MotivesAndAlgebraicCycles Layer 6 | yes, "Layer 6: Tensor reconstruction and formal periods" | yes: neutral fibres and the torsors of tensor isomorphisms between them | unchanged words |
| PS.9.10 | AnabelianGeometryAndNonabelianChabauty Layer 2 | yes | yes: unipotent fundamental groups and their realizations | formerly written with the layer's short label |
| PS.9.24 | MotivesAndAlgebraicCycles §3.6, §4.19, §§6.1–6.3 | yes, unchanged by this pull request | yes, as in the previous review | *Needs:* line unchanged |
| PS.9.24 | ArithmeticKTheory §3.4 | yes, unchanged by this pull request | yes: ranks and K_(2i)(F)⊗ℚ = 0 | unchanged |
| PS.9.24 | BorelRegulators §6.3 | yes; this pull request changes BorelRegulators near lines 274–326 and 790 only | yes: the rational Adams weight | unchanged |

- Source locators checked against the text: 4, all in DG: §1.1 with (1.1.5), (1.6.11)–(1.6.12), (2.1.2), Definition 1.4; printed page = extraction page marker − 2. The README flags no locator as unverified. The seeded sample (the fixed-fibre projective map; residue coordinates and the small prime) falls in untouched text and stands as in the previous review.
- Cross-roadmap citations resolved: every citation of the 13 changed *Needs:* lines and of PS.9.24 (the rows above), on `main` or, for the folders this pull request changes, at this head; all found but IntegralLattices 5H (C01).
- Record: 10 layers at the merge base, all at the head with their titles; against the merge base the folder has 24 insertions and 2 deletions (PS.9.24, the introduction sentence and the scope bullet). The 13 citation rewrites are `main`'s own text, arrived by the merge of `main`.
- Automatic checks at this head: every check passed (the three TeX subscripts of the previous round are gone). The files this pull request changes against `main` lie in the 51 roadmap folders it names (51 README files and seven `Suggested.lean` files of the other folders).
- Elaboration: `lake env lean` on `TauCetiRoadmap/PeriodsAndSpecialValues/Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else; the file is unchanged since `70e094a`, so no probe was rerun.
- Dependency check, in full: `depcheck: 35 roadmaps, 179 edges, 0 problem(s)`.
- Pull-request text against this head: "in PeriodsAndSpecialValues, a clause in the Layer PS.9 introduction that names mixed Tate motives over every number field" holds, and the scope bullet is one of the "entries added to their own lists"; the table row "PeriodsAndSpecialValues | §PS.9.24", the ZagierConjecturePolylogarithms paragraph (group 𝔾_m ⋉ U_F, Ext¹ for n ≥ 1, Ext² = 0), "README files (51) and seven Lean files" and "Every cited roadmap is on `main`" hold for this folder. The pull request's live head has moved past `a3c0f35`; this report is of `a3c0f35`.

Overlap check: read BorelRegulators, NoncommutativeAndEquivariantIwasawa, KatoEulerSystems (the list by results and headings is empty); MT(F) over a number field is owned by PeriodsAndSpecialValues PS.9.24 alone, as in the previous review; nothing else shared. The open revision that divides large layers into sections changes this roadmap too and merges cleanly with this folder (it conflicts with this pull request in two other folders, which the description states).

Source independence: changed passages only; 4 passages (the locator sentence and the rewritten vanishing sentence of PS.9.24, the Layer PS.9 introduction clause, the scope clause) compared with 1 source (DG §§1.1, 1.4, 1.6, 2.1, in French), none shared; largest shares Deligne and BF, about 28 and 25 locators by a pattern count; the diff adds, removes or reorders no layer, so contents were not compared.

Research link: PS.9.24 is the category of mixed Tate motives over a number field of Deligne–Goncharov (2005, §§1–2), whose Ext¹ = K_(2n−1)(F)⊗ℚ ZagierConjecturePolylogarithms §3.8 uses for the motivic correlators of Goncharov–Rudenko toward Zagier's conjecture; rests on DG §§1.6 and 2.1, read, and on the consumer's README.

## Not verifiable

- BG, BK and Deligne (uncertified) and Tate-legal (waived) are cited only in untouched text; none was read.
- The mathematics of the untouched targets was not audited again.

## Source issues

- none

## For the human reviewers

- none
