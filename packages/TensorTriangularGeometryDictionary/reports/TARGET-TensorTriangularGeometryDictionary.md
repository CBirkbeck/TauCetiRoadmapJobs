# TARGET-TensorTriangularGeometryDictionary: triage report

**Verdict: design, as TensorTriangularGeometryDictionary.** It is a new dictionary roadmap with 23 sections in 9 layers (0–8). Nothing on main, in an open roadmap pull request, or on the board owns any tensor-triangular notion, and no other open target plans the same theory.

## What was searched

1. **The filed text.** I read the full issue (#34605) in TauCetiRoadmapJobs, not the truncated brief.
2. **Open targets.** I read the full texts of the targets filed alongside it:
   - TriangulatedGenerationAndDecompositionsDictionary (#34611);
   - MotivicHomotopyAndCobordismDictionary (#34606);
   - the Donaldson–Thomas dictionary (#34608).

   I also checked the titles of the other available targets.
3. **Main and open roadmap PRs.** `roadmaps grep` over main and all 321 open roadmap PRs, for each of these patterns:
   - `Balmer`, `tensor[- ]triangulated`, `tt-categor`;
   - `thick tensor ideal`, `thick ⊗-ideal`, `tensor ideal`;
   - `smashing`, `telescope`, `cosupport`;
   - `rigidly.compactly`, `Spc\(`.

   Later I also searched for `Brown representab`, and `bhls` within ChromaticHomotopyTheory.
4. **The board.** All `packages/*/target.md` on the board (for Balmer, tensor triangulated, tt-categor, smashing, stratif); the board's index of packages under review (empty); and `merge-order/ORDER.txt` (482 lines).
5. **Suppliers named in the filed text.** I read the cited sections on main: DGAInfinity, EnhancedDerivedSheaves, BordismFormalGroups, AnalyticStacks, GeneralAlgebraicKTheoryPartII, ChromaticHomotopyTheory, SchemeAndStackFoundations and HopfologicalAlgebra. I read two open PRs from their heads:
   - LocalizationOfDGCategories (#3788): §0.3, §0.4 and §5.1;
   - StableInfinityCategories (#2270): §9.4.2.
6. **Lean carriers at the pins.**
   - Mathlib: triangulated categories, `Functor.CommShift₂Int`, `ObjectProperty`, the Verdier localization `trW`, `Localization/Bousfield`, `Localization/Monoidal`, rigid and closed monoidal categories, `ShiftedHom`, `CatCenter`, `HomogeneousIdeal`, `Ideal.IsHomogeneous.isPrime_iff`, `ProjectiveSpectrum`, `SpectralSpace`, Tate cohomology.
   - Tau Ceti: `localizingClosure` and `colocalizingClosure`, `VerdierLocalization`, the pretriangulated and monoidal Karoubi envelopes, `InvertibleObject`, `PicardGroupoid`, `Localization/Bousfield`.
7. **Sources.** Fifteen works were fetched by `sources fetch` and read. One request failed (HoveyPalmieriStrickland1997; see below).

## What was found

### Ownership

- **Not on main.** Nothing owns:
  - the Balmer spectrum, prime ⊗-ideals or thick ⊗-ideals;
  - comparison maps;
  - rigidly-compactly generated tt-categories;
  - Balmer–Favi support, stratification, the telescope property, cosupport or tensor zero-divisors.

  The `Balmer` hits are all Balmer–Schlichting idempotent completion (GeneralAlgebraicKTheory, DGAInfinity, Tau Ceti `Triangulated/Karoubi`). The `smashing` and `telescope` hits are all spectra: BordismFormalGroups F6, GeneralAlgebraicKTheoryPartII §4, ChromaticHomotopyTheory. Exceptions are AnalyticStacks §2.5 (idempotent algebras in CAlg(Pr^L_st)) and ClausenMathew-type hypercompletion. `tt-categor`, `thick ⊗-ideal`, `rigidly.compactly` and `Spc\(` have no hits in any roadmap.
- **Not on the board.** The board targets mentioning smashing or stratification are unrelated. PresentableNCategories sends idempotent algebras of Pr^L itself (a different notion) to TensorProductsOfPresentableCategories. "Stratification" in ToroidalEmbeddings, StackPoints, WeakFactorization and WrappedFukaya means geometric stratifications.
- **No merge candidate.** No open target or design plans this theory, so there is nothing to merge into. The one overlap is TriangulatedGenerationAndDecompositionsDictionary (#34611, filed the same day). It shares only foundations:
  - its Layer 2, compactly generated triangulated categories, is a supplier here;
  - its Layer 8, localizing subcategories, is also a supplier here. But Layer 8 also defines localizing ⊗-ideals and lists a Need on "TensorTriangularGeometry", which is a cycle.

  The two theories are different: generation, semiorthogonal decompositions and exceptional collections there; spectra, supports and stratification here. Merging would put a large tt-geometry layer inside a generation dictionary. The fix is a boundary: TGD owns plain localizing subcategories and comes first; this roadmap owns every ⊗-ideal notion (§1.4), and TGD's design drops its ⊗-ideal sentence.
- **Consumer, not overlap.** MotivicHomotopyAndCobordismDictionary (#34606) names the Balmer spectrum of SH(k) and DM(k) (Vishik; Du–Vishik). The Donaldson–Thomas, HyperKähler, harmonic-map, Einstein, FluidInterfaces and WrappedFukaya targets have no overlap.
- **Name.** "TensorTriangularGeometryDictionary" is unused. Base: none. Owner: none.

### Suppliers

The section numbers were checked on main or on the PR head.

- **DGAInfinity** §5.5 (compact objects in a triangulated category with coproducts, Perf, thick closures) and §6.4.
- **EnhancedDerivedSheaves:**
  - E5:abstract.4: `stableMonoidal_homotopyCategory`, `derivedTensor_symmetricMonoidal`, `exactMonoidalFunctor_triangle`, `idemCompletion`, ∞-level thick tensor closure;
  - E5:presentability.1, .3 and .4: compact generation, `indVerdierLocalization` and `IsRigid`;
  - E3.3.

  E5:presentability.3 states the same Ind-of-Verdier-quotient comparison as StableInfinityCategories §9.4.2 (open PR #2270). Since it is on main, I cite it instead.
- **AnalyticStacks §2.5.** Idempotent algebras and the smashing spectrum. Its closed subsets correspond to Zariski opens, the opposite of the Balmer convention; this is a risk item.
- **BordismFormalGroups** F6.1 and F6.3–F6.4; **GeneralAlgebraicKTheoryPartII** §§4.5–4.6 (finite localization of spectra).
- **ChromaticHomotopyTheory Part II.** The telescope separation; its references list bhls.
- **SchemeAndStackFoundations** §2.18; **HopfologicalAlgebra** §2.2. HopfologicalAlgebra's Suggested.lean says the tt-structure on H-StMod is not statable at the pins.
- **Open PRs.** These must be flagged:
  - **LocalizationOfDGCategories, #3788.** Head db5c3e3, not a draft, not in `ORDER.txt`. It owns §0.3 (graded centre Z*(T), with its degree-0 part in `CatCenter`), §0.4 (localization of graded Hom modules) and §5.1 (central localization T/J_S ≅ S⁻¹T, the triangulated part of Balmer2010 Thm 3.6, Prop 3.7 and Lemma 3.8).
  - **TriangulatedGenerationAndDecompositionsDictionary.** Still a target.
  - **StableInfinityCategories, #2270.** Named in the filed text; not needed.

The gate does not flag every open-PR supplier, so all of them are listed here and in target.md.

### Sources read

All were fetched by `sources fetch` from legal places:
- arXiv for Balmer2005, DellAmbrogioStevenson2014, both BarthelHeardSanders2023 papers, the three BensonIyengarKrause papers, BarthelCastellanaHeardSanders2023, BarthelCastellanaHeardNaumannPol2025, AroneBarthelHeardSanders2025, Vishik2024 and ClausenMathew2021;
- the author's page at UCLA for Balmer2010, BalmerFavi2011 and BalmerGallauer2025. BalmerGallauer2025's arXiv deposit is withdrawn.

HoveyPalmieriStrickland1997 (Mem. AMS 610) failed: the DOI landing page at www.ams.org answered HTTP 403. I stopped there, as the brief requires. It is requested in `needs-references.toml` and recorded in `sources.toml` as `uncertified`, with the locators that BalmerFavi2011 and BarthelHeardSanders2023Strat cite. Every statement taken from it is also in a read source.

## Why the verdict, and the generality chosen

- **Not a duplicate.** No owner exists, by the searches above.
- **Not a Part II.** No base roadmap develops tt-categories.
- **Not a merge.** The one related target is a different theory, and the shared foundations are settled by a supply direction.

Generality is set by what the read sources support.

- **§1.1, tt-categories.** As in Balmer2005 Def 1.1 and Balmer2010 Def 1.2, with the shift and symmetry compatibilities. Balmer2010 line 360 (Remark 2.7) shows that the switch on u ⊗ u is a central unit with square 1.
  - The filed Check 2 (the switch on Σ1 ⊗ Σ1 is −1) is correct in every tt-category of this definition, not only in D(k). Write σ for the switch and e_l, e_r for the left and right shift identifications. The symmetry compatibility gives e_l ∘ σ = Σσ ∘ e_r. Then route A (Σe_r ∘ e_l) composed with σ equals route B (Σe_l ∘ e_r), and B = −A by the anti-commutation axiom, so σ = −id.
  - For other invertible u, ε_u need not be −1, which is why the twisted rings carry ε_u.
- **§3.2, comparison maps.** These are taken at the generality of central 2-rings, because BalmerGallauer2025 Prop 13.4 (the multi-graded comparison of a census paper) is DellAmbrogioStevenson2014 Thm 3.10 (DellAmbrogioStevenson2014 line 1621). This requires §0.2. DellAmbrogioStevenson2014 Lemma 4.1 (DellAmbrogioStevenson2014 line 1737) relates §0.2 to the homogeneous spectrum of §0.1.
- **§2.2, tensor zero-divisors.** These stay in preadditive symmetric monoidal categories. Vishik2024 applies them to Chow motive categories (Vishik2024 line 747, Prop 5.2), which are not triangulated. Its use for primes is Vishik2024 lines 809–811.
- **§5.2, smashing.** At the generality of BalmerFavi2011 Def 2.15 (BalmerFavi2011 line 340), for any tt-category. AroneBarthelHeardSanders2025 line 813 instead defines smashing as colimit preservation. Its Prop 2.36 (AroneBarthelHeardSanders2025 line 820) recovers L ≅ L(1) ⊗ − under compact generation by dualizable objects, so the two agree in the rigidly-compactly generated case, which is stated as a fact.

## Catches in the filed text

1. **Layer order violates dependencies.**
   - Balmer–Favi support (filed Layer 3) uses finite localizations (filed Layer 6).
   - Cohomological stratification (Layer 4) uses Noetherian categories (Layer 7).
   - Costratification (Layer 4) uses cosupport (Layer 7).
   - Smashing (Layer 2) uses localizing ⊗-ideals, which no layer defines.

   Re-layered by dependency in target.md.
2. **Missing definitions under the filed "No gaps" rule.**
   - BIK central actions, local cohomology and supp_R are used by cohomological stratification but never defined. BensonIyengarKrause2008 Notation 4.1 (BensonIyengarKrause2008 line 486), Lemma 4.3, Prop 4.5 (BensonIyengarKrause2008 line 522) and Def 4.6 give them. These are §7.1.
   - The homogeneous spectrum of an ε-commutative graded ring is used but unowned; Mathlib's `ProjectiveSpectrum` is ℕ-graded and keeps only relevant primes. This is §0.1.
3. **Circular smashing entry.** Replaced by BalmerFavi2011 Thm 2.13 and Def 2.15 (BalmerFavi2011 lines 323 and 340), with the coproduct criterion as a fact (BalmerFavi2011 Remark 2.16, BalmerFavi2011 line 343; AroneBarthelHeardSanders2025 Prop 2.36).
4. **Twisted comparison too narrow.** It is generalised to central 2-rings (see above).
5. **Restriction to any open is wrong.** Balmer2010 Construction 6.1 (Balmer2010 line 997) is for quasi-compact U, and Remark 6.2 (Balmer2010 lines 1018–1019) shows Spc K(U) ≅ U exactly for quasi-compact U. The central-localization comparison holds only for rigid K: §6 assumes rigidity from Balmer2010 line 994, and Lemma 6.9 (Balmer2010 line 1091) and Construction 6.10 (Balmer2010 line 1112) take s of even degree.
6. **Theorems placed inside definitions.**
   - BarthelHeardSanders2023Strat Def 4.4 (BarthelHeardSanders2023Strat lines 1249–1251) defines stratification as "the equivalent conditions of Thm 4.1".
   - BarthelCastellanaHeardNaumannPol2025 Def 2.21 (BarthelCastellanaHeardNaumannPol2025 lines 584–586) defines cohomological stratification through Remark 2.20, whose converse direction rests on a later paper.
   - The filed text states both equivalences as definitions, and does the same for costratification (BarthelCastellanaHeardSanders2023 Thm 7.7).

   target.md picks one condition as the definition and turns each equivalence into a remark.
7. **Telescope property in SH.** The texts read call Ravenel's conjecture open (BalmerFavi2011 line 607, Remark 4.3; BarthelHeardSanders2023Strat line 1928, Remark 9.3). These predate the counterexample that ChromaticHomotopyTheory Part II plans (its references cite bhls), so SH is recorded as a non-example.
8. **Costratification Need on cohomological stratification.** Spurious; dropped.
9. **Finite-localization ∞-Check.** Pointed at EnhancedDerivedSheaves E5:presentability.3 on main instead of #2270 §9.4.2.
10. **Missing elementary links.** Supp = supp on compact objects (BalmerFavi2011 Prop 7.17(a)) is added as a fact. "{0} is prime iff no ⊗-zero-divisors on objects" (the use in Vishik2024 Thm 5.13, Vishik2024 line 920) is added as a fact. The filed costratification Check 3 is moved to cosupport.

I checked all other filed Checks mathematically and kept them:
- ∏D(k) has a non-compact unit;
- ℤ/p has dual (ℤ/p)[−1];
- p-completion is not smashing;
- the identity and zero idempotent triangles;
- D(k × k) has two primes and four localizing ideals;
- Cosupp(ℤ/p) = {(p)}. RHom(ℤ/p^∞, ℤ/p) is ℤ/p in a single degree: the Hom tower has zero transition maps, so its lim and lim¹ vanish, and the Ext¹ tower is constant ℤ/p;
- Cosupp(ℚ) = {(0)};
- the Tate ring of ℤ/2 in characteristic 2;
- D(k[x₁, x₂, …]) is not Noetherian;
- the zero-divisor examples in D(ℤ) and D^b(vect_k).

## Risks carried to the design

These are listed in target.md:
- **Existence of localization functors.** Finite localizations and BIK's L_V exist by Brown representability for compactly generated triangulated categories. No roadmap owns that: GeneralizedCohomology G3.1 is the space-level theorem, and BensonIyengarKrause2008 line 532 shows that Prop 4.5 rests on its own Prop 3.6.
- **Merge order.** #34611 must be designed first and drop its ⊗-ideal sentence. #3788 is absent from `ORDER.txt`.
- **Missing carriers at the pins:** derived tensor, compact objects in triangulated categories, the homogeneous spectrum for ε-commutative rings, a tt-structure on StMod.
- **The weight of the 2-ring formalism.**
- **Convention traps.**
- **Class-sized lattices of ideals.**
- **The unread HPS memoir.**
