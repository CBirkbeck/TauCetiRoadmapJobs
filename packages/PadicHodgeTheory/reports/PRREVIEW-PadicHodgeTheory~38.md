# Review of PadicHodgeTheory (pull request #4629 at 37ab830)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `72435ad`. It checked the new §4.7 (Serre's openness theorem, with Sen's theorem on the Lie algebra of the inertia image and the equality Lie(DH) = [Lie H, Lie H] stated as targets), its route step by step, its three Checks, the added Dependencies, consumer, supplier-contract and reference lines, and the pull request's text, against Serre 1979, Fontaine 2004, both Milne texts, the three supplier sections on main and the pinned Tau Ceti. Both findings and all four small corrections of the previous review are repaired, and no finding remains. Accepted, with one format note, not blocking; nothing is left for a human to decide.

## N01 — The equality Lie(DH) = [Lie H, Lie H] is a statement about algebraic groups that only §4.7 of this roadmap states

The second paragraph of §4.7 (line 921) makes it a target here, with its source. It is true and sourced, so nothing is wrong; but a later roadmap that needs it will look for it in ReductiveGroups, beside the pinned inclusion, and not find it. A clause saying that it belongs with ReductiveGroups' derived subgroup would help such a reader. This is an offer, not a request.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §4.7 openness | V = 0; K = ℚ̆_p, V = ℚ_p(1); quadratic character of K(√p)/K, p = 2 included | G = 1, image 1; G = 𝔾_m, image ℤ_p^× open; G = μ₂, image {±1} = G(ℚ_p) | true; Serre79 §1.1 (line 42) and Théorème 1 (line 125) have the same hypotheses | none |
| §4.7 Sen's theorem | V unramified; V = ℚ_p(1); logχ extension | Θ = 0, 𝔰 = 0, inertia image trivial; Θ = 1, 𝔰 = ℚ_p; Θ = [[0,1],[0,0]], 𝔰 = ℚ_p·Θ, image ≅ ℤ_p | true; Fontaine04 lines 3122–3131, printed p. 78, perfect residue field (line 73) | none |
| §4.7 Lie(DH) = [Lie H, Lie H] | H torus; H = SL₂; H = Borel of SL₂; characteristic p as control | 0 = 0; 𝔰𝔩₂ = 𝔰𝔩₂; 𝔫 = 𝔫; pin's docstring withholds equality in characteristic p | true in characteristic 0; MilneLAG line 5318, p. 130, chapter in characteristic 0 (line 4321) | N01 |
| Pinned inclusion | `Derived/Tangent.lean` at the pin | `derivedSeries … 1 ≤ lieIdeal(derivedDefiningIdeal)`: [Lie H, Lie H] ⊆ Lie(DH), namespace `CommHopfAlgCat` at the root | name and direction as the README says | none |
| Route: smallest subspace exists; 𝔰 ⊆ 𝔤 | S₁, S₂ with Θ in both C-spans | (C⊗S₁) ∩ (C⊗S₂) = C⊗(S₁∩S₂); 𝔤 is one such S | true | none |
| Route: reduction to G° | ρ⁻¹(G°(ℚ_p)) of finite index | closure of a finite-index subgroup has finite index in G and lies in G°, so equals G°; residue field unchanged | true | none |
| Route: Ad(G) trivial on 𝔤/𝔰 | 𝔰 = 0 ⊂ 𝔰𝔩₂ as abstract ideal (control) | ad(Θ) maps C⊗𝔤 into C⊗𝔰; Sen for r = Ad on 𝔤/𝔰 gives Lie algebra 0, finite image, connected G ⇒ trivial | true; the step missing before is now written | none |
| Route: U trivial | Hom(𝔾_m, U_C), U unipotent | trivial (pin: `bialgHom_eq_unit_comp_counit_of_groupLikeSetSpan_eq_top`, algebraically closed field); finite dense subgroup of connected U ⇒ U = 1 | true | none |
| Route: Lie T′ by Galois descent | T = Res_{F/ℚ_p}𝔾_m, F quadratic, μ = (1,0) and (1,1) | Galois orbit spans ℚ² and ℚ(1,1): T′ = T and the diagonal 𝔾_m; semilinear-stable span of the orbit is Lie T′ ⊗ ℚ̄_p | true | none |
| Route: 𝔰 = 𝔤 ⇒ open | 𝔰 ⊇ Lie(DG), image of 𝔰 = Lie(G/DG) | dim 𝔰 = dim Lie(DG) + dim Lie T = dim 𝔤; openness by AdelicAlgebraicGroups §4.2 with RG2.0.2's charts | true | none |
| Check 1 | Φ_{pⁿ}(x+1) over W(𝔽̄_p) | Eisenstein, degree φ(pⁿ) for all n; image ℤ_p^×, open in ℚ_p^× | true | none |
| Check 2 | u = 1+p² (p = 2: u = 5), a ∉ ℚ | u^{ℤ_p} = 1+p²ℤ_p; x^m y^n trivial ⇔ m + an = 0 ⇔ m = n = 0; dimension 1 < 2; wording now "cannot be dropped" | true | none |
| Check 3 | p odd, p = 2 | v(p) = 1 so √p ∉ ℚ̆_p; closure of {±1} is μ₂ | true | none |
| Consumer line | AdmissiblePairsAndPadicHodgeStructures §3.3; PadicHodgeTheoryPartII §§3.2, 3.5 | first cites §4.7 in its route and *Needs:*; second uses the same theorem in §§3.2 and 3.5 (lines 343, 389 on main) | true | none |
| Headline `potentiallyMultiplicativeTwistReduction` | elaboration at the pins | exit 0, one `sorry` warning (line 70); untouched by the change | elaborates | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.7 | PadicHodgeTheory §4.4 | yes | yes | Sen operator on C⊗V, naturality, tensor and dual formulas |
| §4.7 | PadicHodgeTheory §4.6 | yes | yes | μ = t^Θ is a cocharacter of G_C with image in the identity component |
| §4.7 | ReductiveGroups Layer 2 | yes | yes | Lie G, Ad, differential of Ad is ad |
| §4.7 | ReductiveGroups Layer 3 | yes | yes | §3.2 Lie algebra of a kernel, §3.3 quotients, §3.5 identity component |
| §4.7 | ReductiveGroups Layer 4 | yes | yes | Jordan decomposition, §§4.2–4.3 multiplicative type and tori |
| §4.7 | ReductiveGroups Layer 5 | yes | yes | §5.1 unipotent groups; Lie(DH) is no longer asked of it (stated in §4.7 with Milne's corollary) |
| §4.7 | AdelicAlgebraicGroups §4.2 | yes (main, item "Closed subgroups of p-adic Lie groups") | yes | Lie(C) ⊆ Lie(L); equality ⇒ open; zero ⇒ discrete; continuous homomorphisms analytic |
| §4.7 | NoncommutativeAndEquivariantIwasawa §0.13a, item 1 | yes (main) | yes | closed subgroup of GL_n(ℤ_p) compact analytic; L(G) the span of logarithms; functorial |
| §4.7 | ReductiveGroupsPartII §RG2.0.2 | yes (main, *smooth-group-analytic-charts*) | yes | analytic manifold of dimension d, analytic group law, tangent space at 1 dual to the cotangent space |

- Previous review: R01 repaired (line 921 states Lie(DH) = [Lie H, Lie H] with Milne, II, Corollary 3.35, and names the pinned inclusion; the contract line now says "unipotent groups"). R02 repaired (Sen's theorem is a stated target with Fontaine's locator; the three analytic suppliers are in the *Needs:* line, the Layer 4 Dependencies and the contracts). C01 repaired ("the hypothesis on the residue field cannot be dropped"). C02 repaired (Serre's locator and reference entry; PadicHodgeTheoryPartII named as consumer). C03 repaired (the finite-image step is written). C04 repaired (the description names the two other pull requests and says the second to merge is rebased).
- Downstream use: AdmissiblePairsAndPadicHodgeStructures §3.3, 4 clauses: K with algebraically closed residue field → §4.7's hypothesis; Hodge–Tate ρ → this roadmap's §3.3; Zariski closure → its own §3.3; openness → §4.7.
- Source locators checked against the text: 5 (Serre79 §1.1 p. 156 and §1.3 Théorème 1 p. 158; Fontaine04 §4.4 remark after Lemme 4.4, p. 78; MilneLAG II Corollary 3.35, p. 130, version 2.00; milne Corollary 16.15, printed p. 329).
- Library declarations opened at the pin: Tau Ceti `Algebra/AlgebraicGroup/Derived/Tangent.lean` (`CommHopfAlgCat.derivedSeries_le_lieIdeal_derivedDefiningIdeal`), `Derived/Basic.lean` (`TauCeti.CommHopfAlgCat.derivedDefiningIdeal`), `Unipotent/Diagonalizable.lean`.
- Cross-roadmap citations resolved: 9 (table above), plus the two consumers.
- Record: the merge base has 10 layers; the head removes or retitles none and removes no item; the one deleted line is the Milne reference entry, extended.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 141 edges, 0 problem(s)`; AdelicAlgebraicGroups, the new supplier, is on main and does not cite this roadmap. Elaboration: `lake env lean` on `Suggested.lean` exits 0 with one `sorry` warning; the change adds no declaration.
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; nothing shared. Sen's Lie-algebra theorem and the open-image theorem are stated by no other roadmap on main or open; the others cite this roadmap for them.

Source independence: changed passages only; 8 passages compared (statement, Sen's theorem, the derived-group statement, route, three Checks, one contract line) with 4 sources (Serre 1979, Fontaine 2004, Milne 2013, Milne 2017), none shared beyond forced formulas and statements of a dozen words; the README's largest share is BC (Brinon–Conrad); arrangement not compared, since no layer is added, removed or reordered.

Research link: §4.7 is Serre's openness theorem (Serre 1979, Théorème 1, after Sen 1973), which AdmissiblePairsAndPadicHodgeStructures §3.3 and PadicHodgeTheoryPartII §§3.2, 3.5 use for open Galois images at period points; the roadmap's headlines are the p-adic comparison theorems of Scholze 2013. Rests on the README and on Serre 1979 and Fontaine 2004.

## Not verifiable

- The seeded-sample targets (0.3, 1.1, 1.2, 1.3, 2.2, 3.1, 3.3, 3.6, 3.7, 4.1, 4.5, 5.4, 6.1, 6.3, 7.3) lie in untouched text that the change does not affect, so this review of the change did not check them.
- Sen 1973 and Sen 1980 were not opened: Sen's theorem was checked in Fontaine 2004 at the locator the README gives.

## Source issues

- none

## For the human reviewers

- none
