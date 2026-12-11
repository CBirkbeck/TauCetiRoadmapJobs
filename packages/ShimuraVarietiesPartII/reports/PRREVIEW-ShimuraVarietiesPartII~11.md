# Review of ShimuraVarietiesPartII (pull request #4856 at e022175)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 150 lines changed since `c55486b`, which turn the 18 declared supplier contracts into citations of new supplier sections. Seventeen of them cite sections that exist at this head and state what is used. The eighteenth does not: §0.6 now cites PadicHodgeTheory §8.5 for the extension of étale tensor sections to morphisms of convergent F-isocrystals (HT Corollary A.7), and the supplier paragraph describes a §8.5 with that statement, but §8.5 at this head is the pointwise comparison of absolute Hodge tensors and no roadmap states the family result. One finding, two format notes, nothing left for a human to decide.

## R01 (P2) — §0.6 cites PadicHodgeTheory §8.5 for the descent of tensor sections to convergent F-isocrystals, which neither that section nor any other roadmap states

An implementer of §0.6 needs, on the special fibre of a normal Hodge model, global Frobenius-invariant tensors of the convergent F-isocrystal D; the source obtains them from HT Corollary A.7 (p.39, by Lemma A.4 and Proposition A.6). The Needs line of §0.6 (line 159) now reads "CrystallineCohomology §CR.7.1; PadicHodgeTheory §8.5", and the paragraph "From TauCetiRoadmap.PadicHodgeTheory" (line 1430) says that §8.4 carries the étale component of an absolute Hodge tensor to its de Rham component and that §8.5 gives, for "a flat normal finite-type W(k)-scheme S with a relative Cartier divisor D", "a unique morphism of convergent F-isocrystals 1→E^⊗ on U". At this head PadicHodgeTheory §8.4 is "Relative crystalline comparison over an absolutely unramified base" (a proper smooth family over a smooth formal W(κ)-scheme, constant coefficient) and §8.5 is "Absolute Hodge tensors under the de Rham comparison": one abelian variety over one complete discretely valued field, no base S, no divisor, no isocrystal on U. The two differ on the first example: for the modular curve and the Weil-pairing tensor, §8.5 gives the crystalline tensor at each lift separately, and says nothing of a horizontal Frobenius-invariant section over the special fibre, which is what §0.6 constructs. A search of every roadmap on `main` and at the open heads for the statement (Corollary A.7, semi-abelian extensions, tensor sections of isocrystals) finds it only in this README. So the statement that was a declared contract is now written as supplied, with no owner; the same pair of citations stands in the Layer 0 Dependencies (line 181).

The smallest change: in the PadicHodgeTheory paragraph, describe §8.5 as it is (the absolute Hodge tensor comparison, with the HT (1.3.4.2) locator now attached to "§8.4") and drop the sentence on S, D and U; and give the descent statement an owner. It is special to this roadmap's models, so it can be stated in §0.6 itself as a target with its hypotheses (S flat normal of finite type over W(k), D a relative Cartier divisor, a semi-abelian extension) and a Needs line naming what its route uses, for instance ShimuraCompactifications §7.36(d) for the log Dieudonné crystal and its B_st comparison, CohomologyComparisons Layer 4 for the semistable comparison, CrystallineCohomology §CR.7.1 for log coefficients, and whichever sections supply de Jong's alterations and the descent of morphisms of convergent isocrystals along proper hypercoverings (HT, proof of Corollary A.7). Alternatively it becomes a new section at the end of a supplier's layer in this pull request, cited by its id. The citations of §8.5 for the pointwise comparison (§§0.5, 1.1, 1.4, 1.7 and the Scope paragraph) are right as they stand.

## N01 — The supplier contracts give line numbers of library files at a revision that is no longer the pin

Carried, unchanged at this head: "From Tau Ceti" (line 1326) says its line numbers refer to the earlier revision `2fd255d`, and "From Mathlib" (line 1322) is dated "At 1b1ccf4b…", which is not the pinned Mathlib. The declaration name and file alone would not drift.

## N02 — Two of the new supplier ids cited here are also added by other open pull requests

AlgebraicModuliForArithmeticGeometry §7.10.3 (cited in §6.3) and ReductiveGroupsPartII §RG2.3.8 (cited in §5.4) are ids that other open pull requests add to the same suppliers; the second to merge renumbers its addition and its citations.

## Previous findings

- The previous review had no finding.
- C01 of the previous review — partly repaired: 17 of the 18 contracts are citations of sections that state them ("ShimuraCompactifications §7.35", "ReductiveGroupsPartIII §2.6", …); `cr-isocrystal-tensor-descent` became "PadicHodgeTheory §8.5", which does not state it. Written again as R01.
- N01 of the previous review — not repaired: "At the Tau Ceti pin (line numbers refer to the earlier revision `2fd255d`)"; written again as N01.

## Verified sound

| Statement | Instances tried | Roadmap side | Supplier / source / computed side | Result |
|---|---|---|---|---|
| §0.6 with its new citation (R01) | modular curve, Weil-pairing tensor; one elliptic curve over O_K | global morphism 1→D^⊗ of convergent F-isocrystals on the special fibre, HT Cor. A.7 | PadicHodgeTheory §8.5: one A/K, 1⊗t_p ↦ 1⊗t_dR; no base, no isocrystal. HT A.7 at `HT` line 1794, p.39 | not supplied: R01 |
| §0.5 citing PadicHodgeTheory §8.5 and CrystallineCohomology §CR.7.4 | endomorphism tensor; constant family Y₀×Spf R | étale and de Rham components correspond; BO composite = Gauss–Manin transport | §8.5 Check: both components are the action of f. §CR.7.4: τ=(β_s′)⁻¹∘β_s, identity for a constant family. HT Prop. 1.3.7 at line 774, p.17 | agrees |
| Contract for GeometricSatakeAndFusionPartII §7.9 | GL₂, μ=(1,0): hyperspecial; Iwahori | unique maximal element at very special level, special fibre integral | hyperspecial: Adm^K(μ) one double coset, fibre P¹. Iwahori: maximal t_(1,0), t_(0,1), two components (xy=p). KZ Thm 4.4.4 at line 1887, p.43 | agrees; hypothesis needed |
| Contract for ReductiveGroupsPartIII §2.9 | H=G_m, I=1; H=GL₂, I=Borel | compact quotient ⇒ Borel; I° reductive ⇒ I=H | F^× not compact; P¹(F) compact, I°=B not reductive, I≠H | agrees with §2.9 (a), (b) |
| Contract for ReductiveGroupsPartIII §§2.6–2.7 | KPZ 2.1.5(1)–(2), Lemma 7.2.11 | quasi-tame products and extensions R-smooth; quasi-tame adjoint and R-smooth centre ⇒ R-smooth | KPZ line 450, p.10: (1) quasi-tame, (2) extensions; line 3555, p.80: p>2, abelian type, Z_G R-smooth | agrees; §2.7 is stated for the quasi-tame class, wider than the lemma |
| Contract for ReductiveGroupsPartIII §5.10 | K̃=K, G=G′ | "for p>2" closed immersion of stabilizer schemes | supplier: "if p>2 or K̃=K"; identity for G=G′. KPZ 2.1.5(3) assumes p>2 (line 455) | agrees; contract narrower than supplier |
| Contract for ReductiveGroupsPartIII §2.8 and HeckeStacksAndLocalShtukas §HS2.20 | GL₂ and PGL₂ at the midpoint of an edge | G_x/Z smooth, neutral component the parahoric of x_ad, not always the full fixer; 1→G°→G^fix→i_*π₀→1 | GL₂: G_x Iwahori, connected, π₀=1; G_x/Z the Iwahori of PGL₂. PGL₂: full fixer contains the swap, π₀=ℤ/2, so G_x/Z≠fixer of x_ad | agrees |
| Contract for HeckeStacksAndLocalShtukas §HS2.19 (5), (6) | PaRa26 Thm 2.5.5, Prop. 5.3.1 | p>2, abelian type: completion ≅ local-model completion; ad-isomorphisms | PaRa26 line 367, p.9: Condition (A) or (B), (A) holding for p>2; line 1433, p.35 | agrees |
| Contract for ShimuraCompactifications §7.35 | dim V=2: chain p^nΛ; Iwahori chain | quasi-projective chain moduli; single lattice gives PELModuli §M2.8 | p^nΛ: elliptic curves, smooth. Iwahori: degree-p isogenies, local ring W[[x,y]]/(xy−p). KPZ Thm 7.1.8 at line 3254, p.74 | agrees |
| Contract for ShimuraCompactifications §7.36 and its use in §§4.7, 5.5 | self-dual Λ; general Λ and chains through the sketch of §4.7 | π₀ bijections; irreducible special fibre of each component when locally integral | §7.36 assumes a self-dual lattice; §4.7 reduces Λ to Λ_Z by Zarhin and a chain to one lattice. MP19 Cor. 4.1.11 at line 3497, p.73 | agrees; hypotheses cover the use |
| Contract for ShimuraData §§4.12–4.13 | (PGL₂,ℍ^±), F=ℚ; GL₂ | lifting with G^der=Res H^♯, reflex field E(G^ad)·E(K^×,h_T); ψ=Tr∘Ψ | F=ℚ: H^♯=SL₂, T=∅, E=ℚ; Ψ=ψ, Tr=id, H′=GL₂=GSp(V,Ψ). KPZ Lemma 7.2.8 at line 3466, p.79 | agrees |
| Contract for ReductiveGroupsPartII §RG2.3.8 | GL₂ Iwahori, standard representation | a lattice with G_x→GL(Λ), no tameness | O² and O⊕ϖO stable; ϖO⊕O not: [[1,1],[0,1]](0,1)=(1,1) | agrees |
| Contract for AlgebraicModuliForArithmeticGeometry §7.10.3 and §6.3 (sample) | B(ℤ/2) over F_q, x the nontrivial torsor | a k-point of an affine smooth chart over x | trivial-torsor chart: fibre Spec F_(q²), no F_q-point; x itself is an étale chart with the point. KZ Cor. 5.2.7 at line 2322, p.52, the step on p.53 | agrees; supplier has no finite-type hypothesis |
| Contract for ReductiveGroupsPartIII §5.11 | G a torus | Conj′ classes of γ_ℓ^m and γ_(p,m) coincide and are rational | torus: Conj′=G, all realizations are the one element γ^m∈G(ℚ) | agrees |

The rows for statements the change does not touch stand as in the previous review, of `c55486b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | ShimuraVarieties §P.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.1 | ShimuraVarieties §8.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.1 | PELModuli §§M2.2–M2.3, M4.5–M4.6, M6.1–M6.4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.1 | ShimuraCompactifications §7.35 | yes | yes | new section, read at this head: lattice-chain Siegel moduli over Z_(p), quasi-projective, generic fibre Sh_K′ |
| §0.1 | ShimuraCompactifications §7.18 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.1 | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.1 | NeronModelsAndSemistableAbelianVarieties §§5.1–5.2 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.1 | AbelianSchemesAndArithmeticModuli §A1.2 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.1 | ReductiveGroupsPartII §RG2.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §2.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§2.10–2.11 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.3 | ShimuraVarieties §8.2 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.3 | ShimuraData Layer 4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.3 | PELModuli §§M6.1–M6.4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.3 | ShimuraCompactifications §7.35 | yes | yes | new section, read at this head: lattice-chain Siegel moduli over Z_(p), quasi-projective, generic fibre Sh_K′ |
| §0.3 | AdelicAlgebraicGroups §4.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.3 | AbelianSchemesAndArithmeticModuli §A4.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.3 | SchemeAndStackFoundations §§1.17–1.23 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.5 | AbelianSchemesAndArithmeticModuli §A4.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.5 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.5 | CrystallineCohomology §§CR.7.3 and CR.7.4 | yes | yes | new section, read at this head: Berthelot–Ogus composites equal Gauss–Manin transport on the polydisc |
| §0.5 | ShimuraVarieties §7.0i | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.5 | PadicHodgeTheory §8.5 | yes | yes | new section, read at this head: absolute Hodge tensors under the de Rham comparison, any perfect residue field |
| §0.6 | CrystallineCohomology §CR.7.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.6 | PadicHodgeTheory §8.5 | yes | no | §8.5 is the pointwise comparison of absolute Hodge tensors; the family descent of HT Corollary A.7 is stated nowhere: R01 |
| §0.6 | MotivesAndAlgebraicCycles Layer 6 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §0.6 | BunGAndNewtonStrata §0.8 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | ShimuraVarieties §P.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | ShimuraVarieties §8.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | ShimuraVarieties §8.2 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | ShimuraData Layer 4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | PELModuli §§M2.2–M2.3, M4.5–M4.6, M6.1–M6.4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | ShimuraCompactifications §7.18 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | NeronModelsAndSemistableAbelianVarieties §§5.1–5.2 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | AbelianSchemesAndArithmeticModuli §A1.2 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | ReductiveGroupsPartII §RG2.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | SchemeAndStackFoundations §§1.17–1.23 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | AbelianSchemesAndArithmeticModuli §A4.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | AutomorphicBundles §§3.4–3.8 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | AbelianSchemesAndArithmeticModuli §A4.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | CrystallineCohomology §§CR.7.3 and CR.7.4 | yes | yes | new section, read at this head: Berthelot–Ogus composites equal Gauss–Manin transport on the polydisc |
| Layer 0 Dependencies | CrystallineCohomology §CR.7.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | PadicHodgeTheory §8.5 | yes | yes for §0.5; no for §0.6 | listed twice; the second listing stands for the descent of HT Corollary A.7, which §8.5 does not state: R01 |
| Layer 0 Dependencies | MotivesAndAlgebraicCycles Layer 6 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | BunGAndNewtonStrata §0.8 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | ShimuraCompactifications §7.35 | yes | yes | new section, read at this head: lattice-chain Siegel moduli over Z_(p), quasi-projective, generic fibre Sh_K′ |
| Layer 0 Dependencies | ShimuraVarieties §7.0i | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §2.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§2.10–2.11 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | ShimuraVarieties §0.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 0 Dependencies | AdelicAlgebraicGroups §4.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§4.3–4.4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.1 | ShimuraVarieties §7.0i | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.1 | PadicHodgeTheory §8.5 | yes | yes | new section, read at this head: absolute Hodge tensors under the de Rham comparison, any perfect residue field |
| §1.4 | ShimuraVarieties §7.0i | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.4 | PadicHodgeTheory §8.5 | yes | yes | new section, read at this head: absolute Hodge tensors under the de Rham comparison, any perfect residue field |
| §1.4 | AbelianSchemesAndArithmeticModuli §A4.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.4 | GeometricSatakeAndFusionPartII §§3.1, 7.6 and 7.9 | yes | yes | new section, read at this head: unique maximal element of Adm^K(μ) at very special level; integral special fibre |
| §1.6 | PELModuli §§M2.2–M2.3, M4.5–M4.6, M6.1–M6.4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.6 | ShimuraCompactifications §7.35 | yes | yes | new section, read at this head: lattice-chain Siegel moduli over Z_(p), quasi-projective, generic fibre Sh_K′ |
| §1.6 | NeronModelsAndSemistableAbelianVarieties §§5.1–5.2 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.6 | PELModuli §§M2.2–M2.3, M6.1–M6.4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.6 | AdelicAlgebraicGroups §4.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.7 | ShimuraVarieties §7.0i | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.7 | PadicHodgeTheory §8.5 | yes | yes | new section, read at this head: absolute Hodge tensors under the de Rham comparison, any perfect residue field |
| §1.7 | HeckeStacksAndLocalShtukas §HS2.19 | yes | yes | new section, read at this head: items 1–6: M^int for quasi-parahoric models, purity, shtukas of de Rham torsors, extension, completions |
| §1.7 | DiamondsAndVStacksPartII §D9.8 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.7 | DiamondsAndVStacksPartII §§D9.8, D10.11 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.7 | PELModuli §§M2.2–M2.3, M6.1–M6.4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.7 | ShimuraCompactifications §7.35 | yes | yes | new section, read at this head: lattice-chain Siegel moduli over Z_(p), quasi-projective, generic fibre Sh_K′ |
| §1.7 | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.7 | NeronModelsAndSemistableAbelianVarieties §§5.1–5.2 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.8 | ShimuraCompactifications §7.35 | yes | yes | new section, read at this head: lattice-chain Siegel moduli over Z_(p), quasi-projective, generic fibre Sh_K′ |
| §1.8 | HeckeStacksAndLocalShtukas §HS2.19 | yes | yes | new section, read at this head: items 1–6: M^int for quasi-parahoric models, purity, shtukas of de Rham torsors, extension, completions |
| §1.8 | GeometricSatakeAndFusionPartII §§3.1, 7.6 and 7.9 | yes | yes | new section, read at this head: unique maximal element of Adm^K(μ) at very special level; integral special fibre |
| §1.8 | DiamondsAndVStacksPartII §D10.11 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.8 | AlgebraicModuliForArithmeticGeometry Layer 6 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.9 | GeometricSatakeAndFusionPartII §§3.1, 7.6 and 7.9 | yes | yes | new section, read at this head: unique maximal element of Adm^K(μ) at very special level; integral special fibre |
| §1.9 | GeometricSatakeAndFusionPartII §3.7 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §1.9 | GeometricSatakeAndFusion Layer GS0 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 1 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§4.3–4.4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 1 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§2.10–2.11 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 1 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §4.12 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 1 Dependencies | AbelianSchemesAndArithmeticModuli §A4.9 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 1 Dependencies | AlgebraicModuliForArithmeticGeometry Layer 6 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 1 Dependencies | AbelianSchemesAndArithmeticModuli §A4.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 1 Dependencies | GeometricSatakeAndFusionPartII §§3.1, 7.6 and 7.9 | yes | yes | new section, read at this head: unique maximal element of Adm^K(μ) at very special level; integral special fibre |
| Layer 1 Dependencies | ReductiveGroupsPartII §RG2.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 1 Dependencies | HeckeStacksAndLocalShtukas §HS2.19 | yes | yes | new section, read at this head: items 1–6: M^int for quasi-parahoric models, purity, shtukas of de Rham torsors, extension, completions |
| Layer 1 Dependencies | PELModuli §§M2.2–M2.3, M4.5–M4.6, M6.1–M6.4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 1 Dependencies | NeronModelsAndSemistableAbelianVarieties §§5.1–5.2 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 1 Dependencies | GeometricSatakeAndFusion Layer GS0 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 1 Dependencies | ShimuraCompactifications §7.35 | yes | yes | new section, read at this head: lattice-chain Siegel moduli over Z_(p), quasi-projective, generic fibre Sh_K′ |
| Layer 1 Dependencies | ShimuraVarieties §7.0i | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 1 Dependencies | PadicHodgeTheory §8.5 | yes | yes | new section, read at this head: absolute Hodge tensors under the de Rham comparison, any perfect residue field |
| Layer 1 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §2.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 1 Dependencies | DiamondsAndVStacksPartII §§D9.8, D10.11 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 1 Dependencies | AdelicAlgebraicGroups §4.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 1 Dependencies | GeometricSatakeAndFusionPartII §3.7 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 1 Dependencies | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 1 Dependencies | AbelianSchemesAndArithmeticModuli §A1.2 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.2 | ShimuraData §4.12 | yes | yes | new section, read at this head: fundamental Hodge-type lifting (o)–(e), T chosen at p |
| §2.2 | ReductiveGroupsPartII §RG2.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.3 | ShimuraData §4.12 | yes | yes | new section, read at this head: fundamental Hodge-type lifting (o)–(e), T chosen at p |
| §2.3 | ReductiveGroupsPartII §RG2.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.3 | ShimuraData §4.13 | yes | yes | new section, read at this head: ψ=Tr∘Ψ, H′→GSp_F(V,Ψ) |
| §2.3 | ShimuraData §4.10 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.3 | ReductiveGroupsPartII §RG2.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.3 | ReductiveGroupsPartIII §2.6 | yes | yes | new section, read at this head: R-smooth tori: quasi-tame products, extensions |
| §2.3 | ReductiveGroupsPartIII §2.7 | yes | yes | new section, read at this head: quasi-tame adjoint group and R-smooth centre give R-smooth G |
| §2.3 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §3.13 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.3 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §3.16 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.3 | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.4 | ShimuraData §4.12 | yes | yes | new section, read at this head: fundamental Hodge-type lifting (o)–(e), T chosen at p |
| §2.4 | ReductiveGroupsPartII §RG2.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.4 | ShimuraData §4.13 | yes | yes | new section, read at this head: ψ=Tr∘Ψ, H′→GSp_F(V,Ψ) |
| §2.4 | ShimuraData §4.10 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.4 | ReductiveGroupsPartII §RG2.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.4 | ReductiveGroupsPartIII §2.6 | yes | yes | new section, read at this head: R-smooth tori: quasi-tame products, extensions |
| §2.4 | ReductiveGroupsPartIII §2.7 | yes | yes | new section, read at this head: quasi-tame adjoint group and R-smooth centre give R-smooth G |
| §2.4 | ReductiveGroupsPartIII §§5.3a and 5.10 | yes | yes | new section, read at this head: closed immersion of stabilizer schemes, p>2 or K̃=K |
| §2.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§3.14–3.15 and 3.17 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §3.16 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.4 | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.5 | ReductiveGroupsPartII §RG2.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.5 | ShimuraData §4.10 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.5 | ReductiveGroupsPartII §RG2.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.5 | ReductiveGroupsPartIII §2.6 | yes | yes | new section, read at this head: R-smooth tori: quasi-tame products, extensions |
| §2.5 | ReductiveGroupsPartIII §2.7 | yes | yes | new section, read at this head: quasi-tame adjoint group and R-smooth centre give R-smooth G |
| §2.5 | ReductiveGroupsPartIII §§5.3a and 5.10 | yes | yes | new section, read at this head: closed immersion of stabilizer schemes, p>2 or K̃=K |
| §2.6 | ReductiveGroupsPartII §RG2.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §2.6 | ReductiveGroupsPartIII §2.6 | yes | yes | new section, read at this head: R-smooth tori: quasi-tame products, extensions |
| §2.6 | ReductiveGroupsPartII §RG2.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 2 Dependencies | ShimuraVarieties §P.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 2 Dependencies | ShimuraData §4.12 | yes | yes | new section, read at this head: fundamental Hodge-type lifting (o)–(e), T chosen at p |
| Layer 2 Dependencies | ReductiveGroupsPartII §RG2.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 2 Dependencies | ReductiveGroupsPartII §RG2.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 2 Dependencies | ShimuraData §4.13 | yes | yes | new section, read at this head: ψ=Tr∘Ψ, H′→GSp_F(V,Ψ) |
| Layer 2 Dependencies | ShimuraData §4.10 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 2 Dependencies | ReductiveGroupsPartIII §2.6 | yes | yes | new section, read at this head: R-smooth tori: quasi-tame products, extensions |
| Layer 2 Dependencies | ReductiveGroupsPartIII §2.7 | yes | yes | new section, read at this head: quasi-tame adjoint group and R-smooth centre give R-smooth G |
| Layer 2 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §3.13 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 2 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §3.16 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 2 Dependencies | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 2 Dependencies | ReductiveGroupsPartIII §§5.3a and 5.10 | yes | yes | new section, read at this head: closed immersion of stabilizer schemes, p>2 or K̃=K |
| Layer 2 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§3.14–3.15 and 3.17 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §3.8 | GeometricSatakeAndFusionPartII §§3.1, 7.6 and 7.9 | yes | yes | new section, read at this head: unique maximal element of Adm^K(μ) at very special level; integral special fibre |
| §3.8 | SchemeAndStackFoundations §§1.17–1.23 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §3.9 | HeckeStacksAndLocalShtukas §HS2.20 | yes | yes | new section, read at this head: exact sequence of the component group; functorial local-model map |
| §3.9 | DiamondsAndVStacksPartII §D7.6 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §3.9 | EtaleCohomologyFoundations §F.0.4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §3.9 | GeometricSatakeAndFusionPartII §§3.1, 7.6 and 7.9 | yes | yes | new section, read at this head: unique maximal element of Adm^K(μ) at very special level; integral special fibre |
| §3.9 | ReductiveGroupsPartIII §2.8 | yes | yes | new section, read at this head: closure of the centre smooth; G_x/Z with parahoric neutral component |
| §3.10 | GeometricSatakeAndFusionPartII §§3.1, 7.6 and 7.9 | yes | yes | new section, read at this head: unique maximal element of Adm^K(μ) at very special level; integral special fibre |
| §3.10 | ReductiveGroupsPartIII §2.8 | yes | yes | new section, read at this head: closure of the centre smooth; G_x/Z with parahoric neutral component |
| Layer 3 Dependencies | ShimuraVarieties §§6.3–6.6 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 3 Dependencies | ReductiveGroupsPartII §RG2.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 3 Dependencies | ReductiveGroupsPartII §RG2.0 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 3 Dependencies | SchemeAndStackFoundations §§1.17–1.23 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 3 Dependencies | AbelianSchemesAndArithmeticModuli §§A6.28–A6.29 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 3 Dependencies | GeometricSatakeAndFusionPartII §§3.1, 7.6 and 7.9 | yes | yes | new section, read at this head: unique maximal element of Adm^K(μ) at very special level; integral special fibre |
| Layer 3 Dependencies | HeckeStacksAndLocalShtukas §HS2.20 | yes | yes | new section, read at this head: exact sequence of the component group; functorial local-model map |
| Layer 3 Dependencies | ReductiveGroupsPartIII §2.8 | yes | yes | new section, read at this head: closure of the centre smooth; G_x/Z with parahoric neutral component |
| Layer 3 Dependencies | DiamondsAndVStacksPartII §D7.6 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 3 Dependencies | EtaleCohomologyFoundations §F.0.4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §4.7 | ShimuraCompactifications §7.36 | yes | yes | new section, read at this head: (c): π₀ bijections, irreducible special fibre of each component when locally integral |
| §4.12 | ReductiveGroupsPartII §RG2.0 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §4.12 | ReductiveGroupsPartIII §2.9 | yes | yes | new section, read at this head: (a) Borel, (b) I=H |
| §4.12 | ArithmeticGaloisRepresentations §§5.1, 5.13 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §4.13 | ShimuraVarieties §7.0i | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §4.13 | ReductiveGroupsPartIII §5.11 | yes | yes | new section, read at this head: Conj′ classes of γ_ℓ^m and γ_(p,m) equal and rational |
| §4.13 | ReductiveGroupsPartII §RG2.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §4.13 | ReductiveGroupsPartIII §0.7 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | BunGAndNewtonStrata §0.6 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | BunGAndNewtonStrata §1.23 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§4.3–4.4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | PadicHodgeTheory §5.5 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | BunGAndNewtonStrata §§1.22–1.26, 2.16 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | PadicDifferentialEquationsAndRigidCohomology §RD.3.43 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | BunGAndNewtonStrata §1.34 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | BunGAndNewtonStrata §1.37 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | BunGAndNewtonStrata §1.39 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | ReductiveGroupsPartIII §2.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | ReductiveGroupsPartIII §2.5 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | ShimuraVarieties §4.5 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | PELModuli §§M4.5–M4.6, M6.1–M6.4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | ShimuraVarieties §5.6 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | BunGAndNewtonStrata §1.26 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | ShimuraCompactifications §7.36 | yes | yes | new section, read at this head: (c): π₀ bijections, irreducible special fibre of each component when locally integral |
| Layer 4 Dependencies | AbelianSchemesAndArithmeticModuli §A6.21 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | AbelianSchemesAndArithmeticModuli §§A6.7, A6.20, A6.22 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | BunGAndNewtonStrata §1.16 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | ReductiveGroupsPartIII §§3.5 and 3.9 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | AbelianSchemesAndArithmeticModuli §A6.14 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | ReductiveGroupsPartII §RG2.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | ReductiveGroupsPartII §RG2.0 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | ReductiveGroupsPartIII §2.9 | yes | yes | new section, read at this head: (a) Borel, (b) I=H |
| Layer 4 Dependencies | ArithmeticGaloisRepresentations §§5.1, 5.13 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | ShimuraVarieties §7.0i | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 4 Dependencies | ReductiveGroupsPartIII §5.11 | yes | yes | new section, read at this head: Conj′ classes of γ_ℓ^m and γ_(p,m) equal and rational |
| Layer 4 Dependencies | ReductiveGroupsPartIII §0.7 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §5.1 | HeckeStacksAndLocalShtukas §HS2.19 | yes | yes | new section, read at this head: items 1–6: M^int for quasi-parahoric models, purity, shtukas of de Rham torsors, extension, completions |
| §5.1 | GeometricSatakeAndFusionPartII §§3.1, 7.6 and 7.9 | yes | yes | new section, read at this head: unique maximal element of Adm^K(μ) at very special level; integral special fibre |
| §5.1 | DiamondsAndVStacksPartII §D10.11 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §5.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §2.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §5.3 | BunGAndNewtonStrata §1.28 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §5.3 | ReductiveGroupsPartII §RG2.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §5.3 | ReductiveGroupsPartIII §2.6 | yes | yes | new section, read at this head: R-smooth tori: quasi-tame products, extensions |
| §5.3 | ReductiveGroupsPartIII §2.7 | yes | yes | new section, read at this head: quasi-tame adjoint group and R-smooth centre give R-smooth G |
| §5.3 | ShimuraData §4.11 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §5.3 | ShimuraData §4.10 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §5.3 | GeometricSatakeAndFusionPartII §7.7 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §5.3 | GeometricSatakeAndFusionPartII §2.8 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §5.3 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §2.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §5.4 | PELModuli §§M4.5–M4.6, M6.1–M6.4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §5.4 | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §5.4 | ReductiveGroupsPartII §RG2.3.8 | yes | yes | new section, read at this head: lattice Λ with G_x→GL(Λ), no tameness hypothesis |
| §5.4 | ShimuraVarieties §5.6 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §5.4 | NeronModelsAndSemistableAbelianVarieties §§5.1–5.2 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §5.4 | GeometricSatakeAndFusionPartII §§3.1, 7.6 and 7.9 | yes | yes | new section, read at this head: unique maximal element of Adm^K(μ) at very special level; integral special fibre |
| §5.4 | ShimuraCompactifications §7.36 | yes | yes | new section, read at this head: (c): π₀ bijections, irreducible special fibre of each component when locally integral |
| §5.7 | GeometricSatakeAndFusionPartII §§3.1, 7.6 and 7.9 | yes | yes | new section, read at this head: unique maximal element of Adm^K(μ) at very special level; integral special fibre |
| §5.7 | GeometricSatakeAndFusionPartII §3.7 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §5.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§2.10–2.11 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §5.7 | BunGAndNewtonStrata §1.29 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §5.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §2.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | HeckeStacksAndLocalShtukas §HS2.19 | yes | yes | new section, read at this head: items 1–6: M^int for quasi-parahoric models, purity, shtukas of de Rham torsors, extension, completions |
| Layer 5 Dependencies | GeometricSatakeAndFusionPartII §§3.1, 7.6 and 7.9 | yes | yes | new section, read at this head: unique maximal element of Adm^K(μ) at very special level; integral special fibre |
| Layer 5 Dependencies | ReductiveGroupsPartII §RG2.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | ShimuraData §4.11 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | ShimuraData §4.10 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | BunGAndNewtonStrata §1.28 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | ReductiveGroupsPartII §RG2.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | ReductiveGroupsPartIII §2.6 | yes | yes | new section, read at this head: R-smooth tori: quasi-tame products, extensions |
| Layer 5 Dependencies | ReductiveGroupsPartIII §2.7 | yes | yes | new section, read at this head: quasi-tame adjoint group and R-smooth centre give R-smooth G |
| Layer 5 Dependencies | GeometricSatakeAndFusionPartII §7.7 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | GeometricSatakeAndFusionPartII §2.8 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | PELModuli §§M4.5–M4.6, M6.1–M6.4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | AbelianSchemesAndArithmeticModuli §A4.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | AbelianSchemesAndArithmeticModuli §A4.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§2.10–2.11 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | BunGAndNewtonStrata §1.29 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§6.4–6.5 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | AbelianSchemesAndArithmeticModuli §A4.9 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | AbelianSchemesAndArithmeticModuli §A4.8 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | ShimuraData Layer 1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | AutomorphicBundles §§3.4–3.8 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §2.1 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | ShimuraVarieties §5.6 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | ShimuraCompactifications §7.36 | yes | yes | new section, read at this head: (c): π₀ bijections, irreducible special fibre of each component when locally integral |
| Layer 5 Dependencies | ReductiveGroupsPartII §RG2.3.8 | yes | yes | new section, read at this head: lattice Λ with G_x→GL(Λ), no tameness hypothesis |
| Layer 5 Dependencies | NeronModelsAndSemistableAbelianVarieties §§5.1–5.2 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 5 Dependencies | DiamondsAndVStacksPartII §D10.11 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §6.1 | GeometricSatakeAndFusion Layer GS0 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §6.1 | GeometricSatakeAndFusionPartII §§3.1, 7.6 and 7.9 | yes | yes | new section, read at this head: unique maximal element of Adm^K(μ) at very special level; integral special fibre |
| §6.1 | GeometricSatakeAndFusionPartII §3.7 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §6.3 | GeometricSatakeAndFusionPartII §§3.1, 7.6 and 7.9 | yes | yes | new section, read at this head: unique maximal element of Adm^K(μ) at very special level; integral special fibre |
| §6.3 | AlgebraicModuliForArithmeticGeometry §7.10.3 | yes | yes | new section, read at this head: k-point of an affine smooth chart over a k-point, any field k |
| §6.3 | LefschetzPencilsAndVanishingCyclesPartII §2.4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| §6.3 | GeometricSatakeAndFusionPartII §5.5 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 6 Dependencies | GeometricSatakeAndFusion Layer GS0 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 6 Dependencies | GeometricSatakeAndFusionPartII §§3.1, 7.6 and 7.9 | yes | yes | new section, read at this head: unique maximal element of Adm^K(μ) at very special level; integral special fibre |
| Layer 6 Dependencies | ReductiveGroupsPartII §RG2.3 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 6 Dependencies | AlgebraicModuliForArithmeticGeometry §7.10.3 | yes | yes | new section, read at this head: k-point of an affine smooth chart over a k-point, any field k |
| Layer 6 Dependencies | LefschetzPencilsAndVanishingCyclesPartII §2.4 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |
| Layer 6 Dependencies | GeometricSatakeAndFusionPartII §5.5 | yes | yes | item unchanged since the review of `c55486b`; existence rechecked at this head |

- Source locators checked against the text: 14 (HT Corollary A.7, Proposition A.6, Propositions 1.3.7 and 1.3.12; KZ Theorem 4.4.4, Corollary 5.2.7; KPZ Theorem 7.1.8, Lemmas 7.2.8 and 7.2.11, Proposition 2.1.5; MP19 Corollary 4.1.11; PaRa26 Definition 2.5.2, Theorem 2.5.5, Proposition 5.3.1), printed pages read from the running heads.
- Library declarations opened at the pin: none; the change touches no library citation.
- Cross-roadmap citations resolved: the 18 new section ids in nine suppliers read at this head (17 state what is used, one does not); all 270 supplier items of the changed Needs lines and Dependencies resolve to an existing section.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, no output; the file declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Dependency check: `depcheck: 28 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Change against `main`: no heading, layer or Lean declaration removed; every other change of the pull request lies in its own 47 further roadmap folders, none outside them.
- Description against this head: its paragraph on this folder (17 new units in nine suppliers; §§0.5–0.6 cite PadicHodgeTheory §8.5; AlgebraicModuliForArithmeticGeometry §7.10.3 at the end of Layer 7) agrees with the head; its remark that the family comparison of §0.6 is left to CohomologyComparisons is the point of R01, which this README does not cite.
- Seeded sample: the targets whose Needs lines changed (§§0.5, 2.5, 5.1, 5.3, 5.4, 5.7, 6.1, 6.3) are covered by the rows above; the statements of the sample are untouched.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, GeometricSatakeAndFusionPartII, ReductiveGroupsPartIII; nothing shared in the changed passages: each of the 17 statements now has its supplier as single owner and is cited here; the descent of R01 has no owner. One other open pull request changes this roadmap's folder and merges cleanly with this one.

Source independence: changed passages only; 5 passages (the contract summaries of ShimuraData §4.12, ReductiveGroupsPartIII §§2.9 and 5.11, HeckeStacksAndLocalShtukas §HS2.19 and ShimuraCompactifications §7.36) compared with 5 sources (KPZ, K17, HT, PaRa26, MP19), none shared beyond formulas; largest share KZ, as in the previous review; contents not compared, no layer added, removed or reordered.

Research link: §4.13 is the Tate comparison of Kisin–Madapusi Pera–Shin (HT Corollary 2.1.9, 2021), whose stable centralizers ReductiveGroupsPartIII §3.9 supplies; it feeds the ℓ-independence theorem of Kisin–Zhou (KZ Theorem 5.1.4, 2024), §7.6 here. Rests on the README Summary and HT §2.1.

## Not verifiable

- none: every changed passage was read against the suppliers at this head and the sources at their locators.

## Source issues

- none

## For the human reviewers

- none
