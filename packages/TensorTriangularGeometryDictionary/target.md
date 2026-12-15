Verdict: design
Name: TensorTriangularGeometryDictionary
Base: none
Owner: none

## Scope

This is a dictionary roadmap for tensor-triangular geometry. It defines notions at the generality the cited research papers need. With each definition it gives the few elementary facts and Checks that show the formal definition is the intended one. It proves no theorem of a paper and no classification.

**What it owns.** Every tensor-level notion in the list below. No roadmap on main or in an open pull request states any of them; the searches are in the report.

- Tensor triangulated (tt-) categories and tensor-exact functors.
- Rigid objects in tt-categories.
- Thick ⊗-ideals, localizing ⊗-ideals and colocalizing coideals.
- Prime ⊗-ideals, the Balmer spectrum and supports.
- Tensor zero-divisors.
- Graded and twisted central rings of a tt-category and the comparison maps, from Spc to the homogeneous spectrum or to the spectrum of a graded commutative 2-ring.
- The tt-structure on Verdier quotients and central localizations, and restriction to quasi-compact opens.
- Rigidly-compactly generated tt-categories.
- Bousfield ⊗-localizations, smashing ideals, idempotent triangles, finite localizations and the telescope property.
- Balmer–Favi support, the local-to-global principle and stratification.
- Central ring actions in the sense of Benson–Iyengar–Krause (BIK): local cohomology, support, stratification by a ring, Noetherian categories and cohomological stratification.
- Tensor-triangular cosupport and costratification.

**Left out.**

- The classification theorems: Hopkins–Neeman–Thomason, Balmer's reconstruction, BIK for modular representations, BHS and BCHNP for their examples.
- Surjectivity of the comparison maps (Balmer2010 Thm 7.3) and Neeman's telescope theorem for D(R).
- The ∞-categorical enhancements. These are owned by EnhancedDerivedSheaves E5, AnalyticStacks §2.5 and the InfinityCategoryTheory family; they enter here only through Checks and Remarks read on homotopy categories.

**Changes to the filed text.** Each is argued in the report.

1. **Order by dependency.** The filed layers are not in dependency order:
   - finite localization (filed Layer 6) is used by Balmer–Favi support (filed Layer 3);
   - Noetherian categories (filed Layer 7) are used by cohomological stratification (filed Layer 4);
   - cosupport (filed Layer 7) is used by costratification (filed Layer 4).

   The layers below are named by their mathematics and ordered by what they use. The filed Need of costratification on cohomological stratification is dropped: costratification does not use it.
2. **Four sections added under the filed "No gaps" rule.** The filed text uses each of these notions, and no roadmap or library owns it:
   - §0.1, the homogeneous spectrum of a graded ε-commutative ring. Mathlib's `ProjectiveSpectrum` is ℕ-graded, keeps only relevant primes and needs a commutative ring.
   - §0.2, graded commutative 2-rings and their spectrum, needed for the general comparison map.
   - §1.4, localizing ⊗-ideals and colocalizing coideals.
   - §7.1, BIK central actions, local cohomology Γ_V, L_V, Γ_p and the support supp_R.
3. **Smashing defined without circularity.** The filed entry defines a smashing localization through "a coproduct-preserving Bousfield localization" that is "equivalent to L preserving coproducts". §5.2 defines smashing ideals as BalmerFavi2011 Def 2.15 does: a Bousfield ⊗-ideal whose right orthogonal is also a ⊗-ideal, equivalently L ≅ L(1) ⊗ −. Under rigid compact generation this is equivalent to L preserving coproducts (BalmerFavi2011 Remark 2.16; AroneBarthelHeardSanders2025 Def 2.34 and Prop 2.36), and that equivalence is stated as a fact.
4. **Comparison maps generalised.** The filed variant is the ring ⊕ₙ Hom(1, u^(⊗n)) for one invertible u, which is Balmer2010 Def 3.2. BalmerGallauer2025 Prop 13.4 uses a multi-graded ring built from several invertible objects, through DellAmbrogioStevenson2014 Thm 3.10. §3.2 states the comparison map for any central 2-ring, and the filed maps are special cases.
5. **Restriction only to quasi-compact opens.** K(U) = (K/K_Z)^♮ is defined, and Spc K(U) ≅ U holds, only for quasi-compact U (Balmer2010 Construction 6.1 and Remark 6.2; BalmerFavi2011 Def 5.12). For U = U(cone s), the comparison with the central localization needs K rigid and s of even degree: §6 of Balmer2010 assumes rigidity throughout, and Lemma 6.9 and Construction 6.10 take s even.
6. **Theorems removed from definitions.** Each of the following is a remark, not part of a definition:
   - stratification ⇔ local-to-global principle plus minimality (BarthelHeardSanders2023Strat Thm 4.1);
   - costratification ⇔ its local form (BarthelCastellanaHeardSanders2023 Thm 7.7);
   - existence of finite localizations (BalmerFavi2011 Thm 4.1);
   - cohomological stratification ⇔ BHS stratification plus ρ a homeomorphism. One direction is BarthelHeardSanders2023Strat Cor 7.14; the other is a later paper cited in BarthelCastellanaHeardNaumannPol2025 Remark 2.20. BarthelCastellanaHeardNaumannPol2025 Def 2.21 defines cohomological stratification through these equivalent conditions; §7.3 takes the BIK condition as the definition.
7. **Telescope property in SH.** The filed text leaves Ravenel's conjecture open, and so do the texts read (BalmerFavi2011 Remark 4.3, BarthelHeardSanders2023Strat Remark 9.3). It is false at every height n ≥ 2: ChromaticHomotopyTheory Part II, the higher-height telescope separation, proves a T(n)-local spectrum that is not K(n)-local. §5.4 records SH as a non-example.
8. **Finite-localization Check re-sourced.** The ∞-categorical comparison cites EnhancedDerivedSheaves E5:presentability.3 (`indVerdierLocalization`, on main) rather than StableInfinityCategories §9.4.2 (open PR #2270), which states the same thing.
9. **Tensor zero-divisors at the right generality.** Vishik2024 Prop 5.2 and Thm 5.3 apply the notion to categories of Chow motives, which are additive and not triangulated. §2.2 keeps the filed generality (a preadditive symmetric monoidal category with a zero object), and adds the link to primes that Vishik2024 Thm 5.13 uses.

**Boundaries.**

- **TriangulatedGenerationAndDecompositionsDictionary** (target #34611, available, not yet triaged). It owns compact generation and plain localizing subcategories, and it precedes this roadmap. Its filed Layer 8 also defines localizing ⊗-ideals with a Need on this roadmap, which is a cycle. Here §1.4 owns every ⊗-ideal notion, and that sentence should be dropped from its design.
- **LocalizationOfDGCategories** (open PR #3788). It owns, without tensor products:
  - the graded centre Z*(T) of a triangulated category (§0.3);
  - graded Hom modules and their localization (§0.4);
  - central localization T/J_S ≅ S⁻¹T (§5.1).

  §3.1 and §4.1 add only the tensor structure.
- **EnhancedDerivedSheaves E5, AnalyticStacks §2.5, BordismFormalGroups F6.** These own the ∞-level smashing, idempotent-algebra, rigidity and Bousfield-localization notions. Here they are cited in Checks and Remarks.

## Final targets

The numbering is a proposal for the design. Every section is a definition with its elementary facts and Checks, and has its own Needs line. Locators refer to the versions read, recorded in `sources.toml`. A "fact" is a short lemma whose proof the design writes. A "Remark" cites a theorem and does not plan it.

### Layer 0: Graded-commutative algebra

**§0.1 Homogeneous spectrum of a graded ε-commutative ring.**
- **Definition.** Let G be an abelian group and ε: G × G → {±1} a symmetric bilinear form. A G-graded ring R is ε-commutative if r s = ε(|r|, |s|) s r for all homogeneous r and s.
  - Spec^h(R) is the set of proper homogeneous ideals p such that, for homogeneous x and y, xy ∈ p implies x ∈ p or y ∈ p.
  - Its topology has the closed sets V(I) for homogeneous ideals I. The sets D(s), for homogeneous s, form a basis of opens.
  - A degree-preserving ring map gives a continuous map by preimage, and p ↦ p ∩ R₀ is a continuous map Spec^h(R) → Spec(R₀).
- **Locators.** Balmer2010 Remark 3.4 (ℤ-graded) and Remark 5.5 (the map to Spec R₀); DellAmbrogioStevenson2014 Example 2.4(3) (G-graded, with the signing form ε).
- **Checks.**
  1. If R is commutative and concentrated in degree 0, Spec^h(R) is Mathlib's `PrimeSpectrum R`.
  2. For a commutative ℕ-graded ring, the relevant homogeneous primes form Mathlib's `ProjectiveSpectrum`, a subspace of Spec^h.
  3. If 2 is invertible in R, every homogeneous x with ε(|x|, |x|) = −1 satisfies 2x² = 0, so x lies in every homogeneous prime.
  4. Take ℤ-grading with ε(m, n) = (−1)^(mn). For k[t] with |t| = 2, Spec^h has two points, (0) and (t). For k[t, t⁻¹] with |t| = 1 and char k = 2, Spec^h is one point.
  5. Let R be 2-periodic, evenly graded and commutative. Then q ↦ q ∩ R₀ and p ↦ pR are inverse homeomorphisms between Spec^h(R) and Spec(R₀) (BarthelCastellanaHeardNaumannPol2025 §2, before Prop 2.10).
- **Needs.** Mathlib: `GradedRing`, `DirectSum`, `HomogeneousIdeal`, `PrimeSpectrum`, `ProjectiveSpectrum`.

**§0.2 Graded commutative 2-rings and their spectrum.**
- **Definition.**
  - A symmetric 2-group is a symmetric monoidal groupoid whose objects are all invertible (DellAmbrogioStevenson2014 Def 2.1).
  - A G-graded commutative 2-ring is a symmetric monoidal ℤ-linear category R with a symmetric monoidal functor from a symmetric 2-group G that is surjective on objects (Def 2.3).
  - A homogeneous ideal is a family of subgroups of the Hom groups, closed under composition and under tensoring with any morphism (Def 2.12).
  - A prime is a proper homogeneous ideal with r ∘ s ∈ I implying r ∈ I or s ∈ I. Spec(R) is the set of primes with the Zariski topology (Def 2.21). A morphism of 2-rings induces a spectral map by preimage (Thm 2.44).
- **Checks.**
  1. A commutative ring, viewed as a one-object 2-ring over the trivial 2-group, has spectrum Spec R (DellAmbrogioStevenson2014 Example 2.4(2)).
  2. Each G-graded ε-commutative ring R has a companion 2-ring C_R, and Spec^h(R) ≅ Spec(C_R) (Example 2.4(3), Lemma 4.1). This links §0.1 to §0.2.
- **Needs.** §0.1. Mathlib: `Linear`, `MonoidalCategory`, `SymmetricCategory`, `MonoidalPreadditive`. Tau Ceti: `Monoidal/PicardGroupoid`, `Monoidal/InvertibleObject`.

### Layer 1: Tensor triangulated categories and their ideals

**§1.1 Tensor triangulated categories and tensor-exact functors.**
- **Definition.** A tt-category is a triangulated category K with a symmetric monoidal structure (⊗, 1) such that:
  - ⊗ is exact in each variable;
  - ⊗ commutes with the shift in each variable, with the sign (−1)^(pq) between the two composite identifications Σᵖx ⊗ Σ^q y ≅ Σ^(p+q)(x ⊗ y);
  - the associator, the unitors and the symmetry are compatible with these identifications.

  This is Balmer2005 Def 1.1 and Balmer2010 Def 1.2. The compatibilities are those of HoveyPalmieriStrickland1997 Appendix A.2 as used in BarthelHeardSanders2023Strat Terminology 1.1.

  A tensor-exact (tt-) functor is an exact, strong symmetric monoidal functor whose monoidal structure commutes with the shift identifications.
- **Facts.**
  - For an invertible u, the switch of u ⊗ u is multiplication by a central unit ε_u of End(1), with ε_u² = 1 (Balmer2010 Remark 2.7).
  - For u = Σ1 the compatibilities force ε_u = −1. This is a two-line computation from the anti-commutation sign and the symmetry–shift compatibility, so it is a fact in every tt-category, not a property of examples.
- **Checks.**
  1. The filed Check 1 (README only; no derived tensor at the pins). D^perf(R) with ⊗ᴸ, finite spectra with ∧, and the homotopy category of a stably symmetric monoidal stable ∞-category are tt-categories; the last is EnhancedDerivedSheaves E5:abstract.4 (`stableMonoidal_homotopyCategory`). D_qc(X) is one through SchemeAndStackFoundations §2.18.
  2. The filed Check 2, as the fact above. In D(k) it is the Koszul sign on k[1] ⊗ k[1].
  3. The product of two tt-categories is a tt-category, and both projections are tt-functors.
- **Needs.** Mathlib: `Pretriangulated`, `IsTriangulated`, `MonoidalCategory`, `SymmetricCategory`, `MonoidalPreadditive`, `Functor.CommShift₂Int`, `Functor.IsTriangulated`. EnhancedDerivedSheaves E5:abstract.4 and SchemeAndStackFoundations §2.18, for Checks.

**§1.2 Rigid objects and rigid tt-categories.**
- **Definition.** An object x is rigid (strongly dualizable) if it has a dual D(x) in the monoidal sense. K is rigid if every object is rigid (Balmer2010 Def 1.5). When K is closed, x is rigid if and only if the canonical map D(x) ⊗ y → hom(x, y) is invertible for all y (BalmerFavi2011 Hypotheses 1.1; HoveyPalmieriStrickland1997 Thm 2.1.3(d)).
- **Checks.**
  1. 1 is rigid with dual 1.
  2. Rigid objects are closed under ⊗, Σ^(±1) and direct summands.
  3. The filed Check: in D(ℤ), ℤ/p is rigid with dual (ℤ/p)[−1], because Hom(ℤ/p, ℤ) = 0 and Ext¹(ℤ/p, ℤ) = ℤ/p.
- **Needs.** §1.1. Mathlib: `ExactPairing`, `HasRightDual`, `MonoidalClosed`.

**§1.3 Thick ⊗-ideals.**
- **Definition.** A thick ⊗-ideal is a thick triangulated subcategory J with K ⊗ J ⊆ J (Balmer2005 Def 1.2). ⟨E⟩ is the smallest thick ⊗-ideal containing a family E (Notation 1.3). J is radical if x^(⊗n) ∈ J implies x ∈ J (Def 4.1).
- **Fact.** In a rigid tt-category every thick ⊗-ideal is radical, because x is a summand of x ⊗ x ⊗ D(x), so x ∈ ⟨x ⊗ x⟩ (Balmer2005 Remark 4.3 with Prop 4.4).
- **Checks.**
  1. ⟨1⟩ = K, and ⟨0⟩ is the zero objects.
  2. The kernel of a tt-functor is a thick ⊗-ideal, and so is any intersection of thick ⊗-ideals.
  3. The filed Check: in D^perf(ℤ), ⟨ℤ/p⟩ is the perfect complexes with p-power torsion homology. This is elementary, since ℤ is hereditary and ℤ/pᵏ is an iterated extension of ℤ/p.
- **Needs.** §1.1, §1.2. Mathlib: `ObjectProperty.IsTriangulated`, `IsStableUnderRetracts`.

**§1.4 Localizing ⊗-ideals and colocalizing coideals.**
- **Definitions.**
  - Let K have small coproducts, with ⊗ preserving them in each variable. A localizing ⊗-ideal is a localizing subcategory (TriangulatedGenerationAndDecompositionsDictionary; Tau Ceti `localizingClosure`) closed under x ⊗ −. Loc⊗⟨S⟩ is the smallest one containing a class S (BarthelHeardSanders2023Strat Notation 1.4).
  - Let K be closed with small products. A colocalizing coideal is a colocalizing subcategory (Tau Ceti `colocalizingClosure`) closed under hom(x, −) for all x (BarthelCastellanaHeardSanders2023 Def 2.2). Coloc^hom⟨S⟩ is the smallest one containing S (Notation 2.3).
- **Fact.** If K is compactly generated by rigid objects, a colocalizing subcategory is a coideal as soon as it is closed under hom(c, −) for compact c, equivalently under c ⊗ − (BensonIyengarKrause2012 Lemma 8.5, "Hom closed").
- **Checks.**
  1. 0 and K are both. The kernel of a coproduct-preserving tt-functor is a localizing ⊗-ideal.
  2. In D(R) every localizing subcategory is a ⊗-ideal, because {x : x ⊗ L ⊆ L} is localizing and contains R.
  3. In D(ℤ) the torsion complexes form a localizing ⊗-ideal that is not closed under products.
- **Needs.** §1.1, §1.2. TriangulatedGenerationAndDecompositionsDictionary (localizing subcategories, compact generation). Tau Ceti `ObjectProperty.localizingClosure`, `colocalizingClosure`.

### Layer 2: The Balmer spectrum

**§2.1 Prime ⊗-ideals and the spectrum.**
- **Definition.** Let K be an essentially small tt-category.
  - A prime is a proper thick ⊗-ideal P with x ⊗ y ∈ P ⇒ x ∈ P or y ∈ P (Balmer2005 Def 2.1).
  - Spc(K) is the set of primes, with closed sets Z(S) = {P : S ∩ P = ∅}. supp(x) = {P : x ∉ P}, and the opens U(x) form a basis (Lemma 2.6, Remark 2.7).
  - A tt-functor F induces the continuous map Spc(F): Q ↦ F⁻¹(Q) (Prop 3.6).
  - A Thomason subset is a union of closed subsets with quasi-compact complements (BalmerFavi2011 Def 5.7).
- **Facts.**
  - Spc(K) is empty only for K = 0 (Balmer2005 Prop 2.3), and it is quasi-compact (Cor 2.15).
  - The quasi-compact opens are exactly the U(x) (Prop 2.14).
  - Spc(K/J) ≅ {P ⊇ J} (Prop 3.11).
  - Spc of the idempotent completion is Spc(K) (Cor 3.14).
- **Remark.** Spc(K) is spectral, so Thomason subsets are the opens of the Hochster dual (BalmerFavi2011 Remark 5.11).
- **Checks.**
  1. The filed rules for supp: of 0, 1, ⊕, Σ and ⊗.
  2. Spc(D^perf(k)) is a point. Spc(D^perf(k × k)) is two discrete points, the two ideals of objects vanishing on one factor; {0} is not prime there.
  3. K is not prime. The preimage of a prime under a tt-functor is prime. Spc(id) = id, and Spc(G∘F) = Spc(F)∘Spc(G).
- **Needs.** §1.3. Mathlib: topological spaces, `SpectralSpace`.

**§2.2 Tensor zero-divisors.**
- **Definition.** Work in a preadditive symmetric monoidal category with a zero object.
  - A nonzero object x is a ⊗-zero-divisor if x ⊗ y ≅ 0 for some nonzero y.
  - A nonzero morphism f is a ⊗-zero-divisor if f ⊗ g = 0 for some nonzero morphism g.
  - "No ⊗-zero-divisors" is stated on objects and on morphisms separately (Vishik2024 Prop 5.2, Thm 5.3, Cor 5.4).
- **Fact.** For an essentially small tt-category K ≠ 0, {0} is prime if and only if K has no ⊗-zero-divisors on objects. Hence the kernel of a tt-functor into such a target is prime; this is the use in Vishik2024 Thm 5.13.
- **Checks.**
  1. The filed Check: ℤ/p ⊗ᴸ ℤ/q = 0 in D(ℤ) for p ≠ q.
  2. The filed Check: p ⊗ id(ℤ/p) = 0 in D(ℤ), since End(ℤ/p) = ℤ/p.
  3. The filed Check, extended: D^b(vect_k) has no ⊗-zero-divisors on objects or on morphisms (Künneth over a field).
- **Needs.** §2.1. Mathlib: `MonoidalPreadditive`, `HasZeroObject`.

### Layer 3: Central rings and comparison maps

**§3.1 Graded central rings.**
- **Definition.**
  - R_K = End(1) is a commutative ring (Balmer2010 Def 2.1, Prop 2.2).
  - For an invertible u, the twisted ring R•(K, u) = ⊕ₙ Hom(1, u^(⊗n)), multiplied through u^(⊗m) ⊗ u^(⊗n) ≅ u^(⊗(m+n)), is ε_u-commutative (Notation 3.1, Def 3.2, Prop 3.3).
  - Hom•(x, y) = ⊕ₙ Hom(x, y ⊗ u^(⊗n)) is a graded R•(K, u)-module (Prop 3.3).
  - For u = Σ1 this is End*(1) = ⊕ₙ Hom(1, Σⁿ1), graded-commutative by §1.1. The convention is fixed as cohomological, Rⁿ = Hom(1, Σⁿ1), and the homotopical indexing is Rⁿ = R₋ₙ.
  - There is a graded ring map End*(1) → Z*(K) into the graded centre of LocalizationOfDGCategories §0.3, given by r ↦ r ⊗ id with the shift identification; BensonIyengarKrause2008 §4 states the sign convention.
- **Checks.**
  1. The filed Check (README only): for D(R), End*(1) is R in degree 0.
  2. For u = 1, R•(K, 1) = R_K[t, t⁻¹] with |t| = 1 and ε = 1.
  3. The filed Check (README only; HopfologicalAlgebra §2.2's Suggested.lean says the tt-structure on StMod is not statable): for StMod(kℤ/2) with char k = 2, End*(1) is Tate cohomology k[t, t⁻¹] with |t| = 1.
- **Remark.** BalmerGallauer2025 Def 12.3 and 12.16 grade over several invertible objects at once; §3.2 handles them.
- **Needs.** §0.1, §1.1, §1.2. LocalizationOfDGCategories §0.3. Mathlib: `GradedRing`, `DirectSum`, `ShiftedHom`. Tau Ceti: `Monoidal/InvertibleObject`.

**§3.2 Comparison maps.**
- **Definition.**
  - A central 2-ring of K is a full tensor subcategory R of invertible objects closed under duals. It is a graded commutative 2-ring (§0.2; DellAmbrogioStevenson2014 Def 3.1).
  - ρ_R: Spc(K) → Spec(R) sends P to {r : cone(r) ∉ P}. It is continuous and spectral, and natural for tt-functors F with F(R) ⊆ R′ (Thm 3.10).
- **Special cases (facts).**
  - R = {1} gives ρ₀ = ρ_K: Spc(K) → Spec(End 1) (Balmer2010 Cor 5.6).
  - R generated by one invertible u gives ρ•_u: Spc(K) → Spec^h(R•(K, u)) (Balmer2010 Def 5.1, Thm 5.3), with these properties:
    - ρ•(P) is a homogeneous prime;
    - ρ• is continuous, and the preimage of D(s) is U(cone s);
    - ρ• is natural;
    - ρ₀ = (−)₀ ∘ ρ• (Remark 5.5, Cor 5.6).
  - Several invertible objects give the multi-graded map of BalmerGallauer2025 Prop 13.4.
- **Checks.**
  1. The filed Check 1. For D^perf(k), ρ sends {0} to the zero ideal, since cone(a) = 0 exactly when a is invertible.
  2. The filed Check 2. If R is concentrated in degree 0, then ρ• = ρ₀.
  3. The filed Check 3, naturality: ρ_K ∘ Spc(F) = Spec^h(F*) ∘ ρ_L.
  4. If End*(1) is 2-periodic, ρ• is a homeomorphism if and only if ρ₀ is (§0.1 Check 5; BarthelCastellanaHeardNaumannPol2025 §2).
- **Needs.** §0.1, §0.2, §2.1, §3.1.

### Layer 4: Localization of essentially small tt-categories

**§4.1 Quotients and central localization as tt-categories.**
- **Definition and facts.**
  - For a thick ⊗-ideal J, the Verdier quotient K/J has a unique tt-structure for which K → K/J is a tt-functor (Balmer2005 Remark 3.10, Prop 3.11).
  - The idempotent completion is a tt-category with the same spectrum (Remark 3.12, Cor 3.14).
  - For a multiplicative set S of homogeneous elements of R•(K, u), S⁻¹K ≅ K/⟨cone s : s ∈ S⟩ as tt-categories (Balmer2010 Construction 3.5, Thm 3.6, Prop 3.7, Lemma 3.8).

  The triangulated part of the last statement is LocalizationOfDGCategories §5.1. This section adds the tensor structure.
- **Checks.**
  1. S = {1} gives K.
  2. If 0 ∈ S, then S⁻¹K = 0.
  3. Spc(S⁻¹K) is the preimage under ρ• of the primes missing S (Balmer2010 Thm 5.4).
- **Needs.** §1.3, §2.1, §3.1. Mathlib: `trW`, `Localization/Monoidal`. Tau Ceti: `Triangulated/VerdierLocalization`, `Triangulated/Karoubi`, `Monoidal/Envelope/Karoubi`. LocalizationOfDGCategories §0.4, §5.1.

**§4.2 Restriction to a quasi-compact open.**
- **Definition.** Let U ⊆ Spc(K) be a quasi-compact open with complement Z.
  - K_Z = {x : supp x ⊆ Z} (Balmer2005 Notation 4.7; BalmerFavi2011 Def 5.5).
  - K(U) = (K/K_Z)^♮ (Balmer2010 Construction 6.1; BalmerFavi2011 Def 5.12; BalmerGallauer2025 Construction 14.12).
- **Facts.**
  - Spc K(U) ≅ U, and this characterises quasi-compact U (Balmer2010 Remark 6.2).
  - For rigid K and homogeneous s of even degree, U(cone s) is the preimage of D(s) under ρ•. K(U(cone s)) is the idempotent completion of the central localization of §4.1 at the powers of s, and its graded central ring is R•[1/s] (Balmer2010 Thm 3.6, Lemma 6.9 and its proof, Construction 6.10).
- **Checks.**
  1. The filed Check 1: K_Z is a thick ⊗-ideal.
  2. The filed Check 2: K → K(U) is a tt-functor with kernel K_Z.
  3. K(Spc K) = K^♮, and K(∅) = 0.
- **Needs.** §1.2, §2.1, §4.1.

### Layer 5: Big tt-categories and localizations

**§5.1 Rigidly-compactly generated tt-categories.**
- **Definition.** A tt-category T is rigidly-compactly generated if:
  - T has small coproducts, and ⊗ preserves them in each variable;
  - T is closed;
  - T is compactly generated (TriangulatedGenerationAndDecompositionsDictionary; compact objects from DGAInfinity §5.5);
  - the compact objects are exactly the rigid objects, so 1 is compact (BalmerFavi2011 Hypotheses 1.1; BarthelHeardSanders2023Strat Terminology 1.1; BarthelCastellanaHeardNaumannPol2025 Def 2.7).
- **Fact.** T^c is an essentially small rigid tt-category.
- **Remarks.**
  - The ∞-level analogue is a presentably symmetric monoidal stable ∞-category compactly generated by dualizable objects with compact unit (EnhancedDerivedSheaves E5:presentability.1; AroneBarthelHeardSanders2025 Prop 2.36).
  - EnhancedDerivedSheaves E5:presentability.4 `IsRigid` (rigidity in the Gaitsgory–Rozenblyum sense) is a different notion; relating the two is a theorem and is not planned.
- **Checks.** The filed Checks 1–3:
  1. ∏ₙ D(k) is not rigidly-compactly generated, because its unit is not compact.
  2. The unit of D(R) is compact and rigid.
  3. ℤ/p in D(ℤ) is compact and rigid.
- **Needs.** §1.2, §1.4. TriangulatedGenerationAndDecompositionsDictionary (compactly generated triangulated categories). DGAInfinity §5.5. Mathlib: `MonoidalClosed`, coproducts.

**§5.2 Bousfield ⊗-localizations, smashing ideals and idempotent triangles.**
- **Definitions.**
  - A Bousfield localization functor is (L, η) with Lη = ηL invertible (BalmerFavi2011 Def 2.4). It has a kernel and local objects (Def 2.5, Thm 2.6), and a Bousfield subcategory (Def 2.8).
  - A smashing ideal is a Bousfield localizing ⊗-ideal whose right orthogonal is a ⊗-ideal; equivalently L ≅ L(1) ⊗ − (Thm 2.13, Def 2.15).
  - An idempotent triangle is e → 1 → f → Σe with e ⊗ f = 0 (Def 3.2). Smashing ideals correspond bijectively to idempotent triangles (Thm 3.5).
- **Facts.** In a rigidly-compactly generated T, a ⊗-compatible Bousfield localization is smashing if and only if it preserves coproducts (BalmerFavi2011 Remark 2.16; AroneBarthelHeardSanders2025 Def 2.34, Prop 2.36; HoveyPalmieriStrickland1997 Def 3.3.2).
- **Remarks.** At the ∞-level, idempotent algebras and the smashing spectrum are AnalyticStacks §2.5; its closed subsets correspond to Zariski opens, the opposite of the Balmer convention. Spectral Bousfield localization is BordismFormalGroups F6.1. ClausenMathew2021 Def 2.24 (smashing hypercompletion, with Lemma 2.23) is an instance.
- **Checks.**
  1. The filed Check 1: −⊗ℤ[1/p] on D(ℤ).
  2. The filed Check 2: derived p-completion kills ℚ but ℚ ⊗ ℤ_p ≠ 0, so it is not smashing.
  3. The filed Check 3: the identity and zero localizations.
  4. L(1) ⊗ L(1) ≅ L(1).
- **Needs.** §1.4, §5.1. Mathlib: `Localization/Bousfield`. Tau Ceti: `Localization/Bousfield`. BordismFormalGroups F6.1 and AnalyticStacks §2.5, for Remarks.

**§5.3 Finite localizations.**
- **Definition.** For a set A of compact objects, Loc⊗⟨A⟩ is a smashing ideal. The compact objects of T/Loc⊗⟨A⟩ are the idempotent completion of T^c/⟨A⟩ (BalmerFavi2011 Thm 4.1, after Miller and Neeman; HoveyPalmieriStrickland1997 Thm 3.3.3; BarthelHeardSanders2023Strat Remark 1.23). A smashing ideal is finite if it is generated by compact objects.
- **Constructions.**
  - For a Thomason subset Y, set T_Y = Loc⊗⟨K_Y⟩, with idempotent triangle e_Y → 1 → f_Y → Σe_Y (BalmerFavi2011 Def 5.16, Thm 5.18).
  - For quasi-compact U with complement Z, set T(U) = T/Loc⊗⟨K_Z⟩ (Def 5.12). Its compact part is K(U) of §4.2.
- **Checks.**
  1. The filed Check 1: A = ∅ gives the identity, and A = {1} gives 0.
  2. The filed Check 2: for A = {ℤ/p} in D(ℤ), L_A = −⊗ℤ[1/p].
  3. The filed BF Check 3: e_Y ⊗ f_Y = 0 and e_Y ⊗ e_Y ≅ e_Y; e_∅ = 0, and e_Spc = 1.
  4. ∞-comparison: for a compactly generated presentable stable T = Ind(C), this is EnhancedDerivedSheaves E5:presentability.3 `indVerdierLocalization` read on homotopy categories.
  5. For T = SH, this is the finite localization of GeneralAlgebraicKTheoryPartII §§4.5–4.6.
- **Needs.** §2.1, §4.2, §5.2. DGAInfinity §5.5. EnhancedDerivedSheaves E5:presentability.3.

**§5.4 Telescope property.**
- **Definition.** A rigidly-compactly generated T has the telescope property if every smashing ideal is generated by compact objects, that is, every smashing localization is finite (BarthelHeardSanders2023Strat Def 9.1; BalmerFavi2011 Def 4.2).
- **Checks.**
  1. The filed Check 1: D(k) and D(k × k) have the property.
  2. The filed Check 2: −⊗ℤ[1/p] on D(ℤ) is finite.
- **Remarks.**
  - SH(p) is a non-example. The property would give L_n^f = L_n, but at heights n ≥ 2 a T(n)-local spectrum need not be K(n)-local (ChromaticHomotopyTheory Part II).
  - Under stratification, the property is equivalent to Supp of every smashing ideal being Thomason (BarthelHeardSanders2023Strat Remark 9.2).
- **Needs.** §5.2, §5.3.

### Layer 6: Balmer–Favi support and stratification

**§6.1 Weakly visible points and Balmer–Favi support.**
- **Definitions.**
  - In a spectral space, P is weakly visible if {P} = Y₁ ∩ (complement of Y₂) for Thomason Y₁, Y₂ (BarthelHeardSanders2023Strat Def 2.1). The space is weakly noetherian if every point is weakly visible (Def 2.3). P is visible if its closure is Thomason (BalmerFavi2011 Def 7.9).
  - g(P) = e_(Y₁) ⊗ f_(Y₂), which is independent of the choice (BarthelHeardSanders2023Strat Def 2.7; BalmerFavi2011 Cor 7.5).
  - Supp(t) = {P : t ⊗ g(P) ≠ 0}, and Supp of a class is the union (BarthelHeardSanders2023Strat Def 2.11; BalmerFavi2011 Def 7.16).
  - The detection property: Supp(t) = ∅ forces t = 0 (BarthelHeardSanders2023Strat Def 2.15).
- **Facts.**
  - Supp agrees with supp on compact objects (BalmerFavi2011 Prop 7.17(a)).
  - Supp is a support function (BarthelHeardSanders2023Comp Def 2.1, Example 2.6).
- **Checks.**
  1. The filed Checks 1–2.
  2. In D(k × k), Supp(k × 0) is one point.
- **Needs.** §2.1, §5.3.

**§6.2 Local-to-global principle, minimality and stratification.**
- **Definitions.**
  - The local-to-global principle: Loc⊗⟨t⟩ = Loc⊗⟨t ⊗ g(P) : P⟩ for all t (BarthelHeardSanders2023Strat Def 3.8).
  - Minimality at P: Loc⊗⟨g(P)⟩ is a minimal nonzero localizing ⊗-ideal (Def 4.4).
  - T is stratified if Supp is a bijection from localizing ⊗-ideals to subsets of Spc(T^c), with inverse W ↦ {t : Supp t ⊆ W}. This is condition (c) of Thm 4.1.
- **Remarks.**
  - Stratification is equivalent to the local-to-global principle with minimality everywhere (BarthelHeardSanders2023Strat Thm 4.1).
  - The local-to-global principle holds for noetherian spectra (Thm 3.22).
- **Checks.** The filed Checks 1–3:
  1. D(k) is stratified.
  2. D(k × k) is stratified.
  3. A stratified T has the detection property.
- **Needs.** §1.4, §6.1.

### Layer 7: Central actions and cohomological stratification

**§7.1 Central actions, BIK local cohomology and support.**
- **Definitions.** Let T be compactly generated triangulated and R a graded-commutative Noetherian ring.
  - An R-linear structure is a graded ring map R → Z*(T) (BensonIyengarKrause2008 Notation 4.1; LocalizationOfDGCategories §0.3).
  - For specialization-closed V ⊆ Spec^h(R), T_V is the objects whose Hom*(c, −) is supported in V for every compact c. It is localizing (Lemma 4.3), with localization functor L_V (Prop 4.5) and triangle Γ_V → id → L_V (Def 4.6).
  - Γ_p is built from Γ_(V(p)) and L_(Z(p)), and supp_R(x) = {p : Γ_p x ≠ 0} (BensonIyengarKrause2008 §5).
  - The canonical action on a tt-category is the action of End*(1) (BensonIyengarKrause2011 §7; BensonIyengarKrause2008 §8).
- **Remark.** When T is stratified by the canonical action, BIK support agrees with Balmer–Favi support through ρ (BarthelHeardSanders2023Strat Cor 7.11; BarthelHeardSanders2023Comp Example 2.10).
- **Checks.**
  1. For D(k), supp_k(x) is the point exactly when x ≠ 0.
  2. For D(R) with R commutative Noetherian in degree 0, supp_R(R) = Spec R.
- **Needs.** §0.1, §3.1, §5.2. TriangulatedGenerationAndDecompositionsDictionary. DGAInfinity §5.5. LocalizationOfDGCategories §0.3.

**§7.2 Stratification by a ring and Noetherian categories.**
- **Definitions.**
  - BIK local-to-global principle, minimality, and stratification by R. Stratification means (S1) the local-to-global principle and (S2) each Γ_pT is zero or minimal (BensonIyengarKrause2011 §3, §4).
  - The tensor version uses localizing ⊗-ideals (§7). For the canonical action its local-to-global principle always holds (Thm 7.2, a remark).
  - T is Noetherian if Hom*(c, d) is finitely generated over R for compact c and d (BensonIyengarKrause2011 §5). For rigidly-compactly generated tt-categories this reads: End*(1) is Noetherian and End*(c) is finitely generated for all compact c (BarthelCastellanaHeardNaumannPol2025 Def 2.9). The equivalence is the fact recorded in BensonIyengarKrause2011 §5.
- **Checks.**
  1. The filed Noetherian Checks 1–3.
  2. The filed Check: under stratification by R, objects with equal support generate the same localizing ⊗-ideal.
- **Needs.** §1.4, §7.1.

**§7.3 Cohomological stratification.**
- **Definition.** A Noetherian rigidly-compactly generated T is cohomologically stratified if it is stratified, in the tensor sense, by the canonical action of End*(1) (BarthelCastellanaHeardNaumannPol2025 Def 2.21, through the BIK condition of Remark 2.20; BensonIyengarKrause2011 §7).
- **Remarks.**
  - This is equivalent to BHS stratification together with ρ• being a homeomorphism (BarthelHeardSanders2023Strat Cor 7.14, and the converse cited in BarthelCastellanaHeardNaumannPol2025 Remark 2.20).
  - The filed "2-periodic variant" is §3.2 Check 4, not a separate definition.
  - D_qc(X) is stratified but in general not cohomologically stratified (BarthelCastellanaHeardNaumannPol2025 Example 2.22).
- **Checks.** The filed Check 1: D(k).
- **Needs.** §3.2, §6.2, §7.2.

### Layer 8: Cosupport and costratification

**§8.1 Tensor-triangular cosupport.**
- **Definition.** Cosupp(t) = {P : hom(g(P), t) ≠ 0}, and Cosupp of a class is the union (BarthelCastellanaHeardSanders2023 Notation 4.20, Def 4.23). The codetection property: Cosupp(t) = ∅ forces t = 0 (Def 5.5).
- **Remark.** BensonIyengarKrause2012 §4 is the ring-action analogue, through local homology Λ^p.
- **Checks.**
  1. The filed Checks 1–3: Cosupp(0) = ∅; in D(ℤ), Cosupp(ℤ/p) = {(p)}; Cosupp(ℚ) = {(0)}.
  2. The filed costratification Check 3, moved here: Cosupp(hom(y, t)) ⊆ Cosupp(t).
- **Needs.** §1.4, §6.1.

**§8.2 Costratification.**
- **Definitions.**
  - The colocal-to-global principle: Coloc^hom⟨t⟩ is cogenerated by the hom(g(P), t) (BarthelCastellanaHeardSanders2023 Def 6.1).
  - Cominimality at P (Terminology 7.9).
  - T is costratified if Cosupp is a bijection from colocalizing coideals to subsets of Spc(T^c) (Def 7.1).
- **Remarks.**
  - Costratification is equivalent to its local form (Thm 7.7), and implies stratification (Thm 7.19).
  - BensonIyengarKrause2012 §9 is the ring version.
- **Checks.** The filed Checks 1–2.
- **Needs.** §1.4, §8.1.

## Suppliers

All are earlier in the merge order or on main unless flagged.

**On main.**

- **DGAInfinity** §5.5 (compact objects of a triangulated category with coproducts, thick closures) and §6.4 (compact generators of D(C)).
- **EnhancedDerivedSheaves:**
  - E5:abstract.4: `derivedTensor_symmetricMonoidal`, `stableMonoidal_homotopyCategory`, `exactMonoidalFunctor_triangle`, `idemCompletion`, and the ∞-level thick tensor closure;
  - E5:presentability.1: `compactObjects`, `IsCompactlyGenerated`;
  - E5:presentability.3: `indVerdierLocalization`, with its monoidal specialisation;
  - E5:presentability.4: `IsRigid`, cited in a remark only;
  - E3.3: coproduct preservation criteria.
- **AnalyticStacks §2.5:** idempotent algebras and the smashing spectrum, in Remarks.
- **BordismFormalGroups:** F6.1 (spectral Bousfield localization) and F6.3–F6.4 (finite localization and Hopkins–Ravenel smashing), in examples.
- **GeneralAlgebraicKTheoryPartII §§4.5–4.6:** finite localization of spectra.
- **ChromaticHomotopyTheory Part II:** the telescope separation.
- **SchemeAndStackFoundations §2.18:** derived tensor on D(O_X).
- **HopfologicalAlgebra §2.2:** StMod with its tensor product, in README examples.
- **Libraries.**
  - Mathlib: triangulated categories, `Functor.CommShift₂Int`, `ObjectProperty`, `trW`, `Localization/Bousfield`, `Localization/Monoidal`, symmetric monoidal and rigid categories, `MonoidalClosed`, `ShiftedHom`, `CatCenter`, graded rings and homogeneous ideals, `ProjectiveSpectrum`, `SpectralSpace`.
  - Tau Ceti: `localizingClosure` and `colocalizingClosure`, `VerdierLocalization`, the pretriangulated and monoidal Karoubi envelopes, `InvertibleObject`, `PicardGroupoid`, `Localization/Bousfield`.

**Open, flagged.**

- **LocalizationOfDGCategories** (open PR #3788, not in `merge-order/ORDER.txt`): §0.3 graded centre, §0.4 localized graded Hom modules, §5.1 central localization. Merge-order risk.
- **TriangulatedGenerationAndDecompositionsDictionary** (target #34611, not yet designed): compactly generated triangulated categories and localizing subcategories. It must precede this roadmap.
- **StableInfinityCategories** (open PR #2270): §9.4.2 states the same as E5:presentability.3. It is not needed, and is listed only because the filed text named it.

## Consumers

- MotivicHomotopyAndCobordismDictionary (target #34606), for the Balmer spectrum of SH(k)^c and DM(k)^c (Vishik).
- Later tensor-triangular classification roadmaps (Hopkins–Neeman–Thomason, BIK for kG, BHS and BCHNP for equivariant categories).
- ChromaticHomotopyTheory and equivariant homotopy roadmaps, for the spectrum and the telescope property.
- HopfologicalAlgebra and StablePeriodicCurved, for stable module categories as tt-categories.
- The census papers: BarthelCastellanaHeardNaumannPol2025, AroneBarthelHeardSanders2025, BalmerGallauer2025, Vishik2024, ClausenMathew2021.

## Sources

The full records are in `sources.toml`. Read legally:

| Key | Work | Licence class | Used for |
| --- | --- | --- | --- |
| Balmer2005 | Balmer, Crelle 588 (2005), arXiv math/0409360 v2 | open-repository | Def 1.1–Notation 4.7, Prop 3.6/3.11/4.4: §§1.1, 1.3, 2.1, 4.1, 4.2 |
| Balmer2010 | Balmer, AGT 10 (2010), author page | author-page | Def 1.2–Construction 6.10: §§0.1, 1.1, 1.2, 3.1, 3.2, 4.1, 4.2 |
| DellAmbrogioStevenson2014 | Dell'Ambrogio–Stevenson, Appl. Categ. Struct. 22 (2014), arXiv 1204.2185 v1 | open-repository | Def 2.1–3.1, Thm 2.44/3.10, Lemma 4.1: §§0.1, 0.2, 3.2 |
| BalmerFavi2011 | Balmer–Favi, Proc. LMS 102 (2011), author page | author-page | Hyp 1.1–Prop 7.17: §§1.2, 2.1, 4.2, 5.1–5.4, 6.1 |
| BarthelHeardSanders2023Strat | Barthel–Heard–Sanders, Camb. J. Math. 11 (2023), arXiv 2106.15540 v2 | open-repository | Term 1.1–Def 9.1: §§1.1, 1.4, 5.1, 5.3, 5.4, 6.1, 6.2, 7.1, 7.3 |
| BarthelHeardSanders2023Comp | Barthel–Heard–Sanders, Q. J. Math., arXiv 2106.16011 v2 | open-repository | Def 2.1, Ex 2.6, 2.10: §§6.1, 7.1 |
| BensonIyengarKrause2008 | Benson–Iyengar–Krause, Ann. ENS 41 (2008), arXiv math/0702610 v3 | open-repository | §4, §5, §8: §§3.1, 7.1 |
| BensonIyengarKrause2011 | Benson–Iyengar–Krause, J. Topol. 4 (2011), arXiv 0910.0642 v2 | open-repository | §§2–5, 7: §§7.1–7.3 |
| BensonIyengarKrause2012 | Benson–Iyengar–Krause, Crelle 673 (2012), arXiv 1008.3701 v2 | open-repository | §4, Lemma 8.5, §9: §§1.4, 8.1, 8.2 |
| BarthelCastellanaHeardSanders2023 | Barthel–Castellana–Heard–Sanders, arXiv 2303.13480 v1 | open-repository | Def 2.2–Thm 7.19: §§1.4, 8.1, 8.2 |
| BarthelCastellanaHeardNaumannPol2025 | Barthel–Castellana–Heard–Naumann–Pol, Invent. 239 (2025), arXiv 2301.02212 v2 | open-repository | §2, Def 2.7–2.21: §§0.1, 3.2, 5.1, 7.2, 7.3 |
| AroneBarthelHeardSanders2025 | Arone–Barthel–Heard–Sanders, Invent. 241 (2025), arXiv 2402.04244 v2 | open-repository | Def 2.34, Prop 2.36: §§5.1, 5.2 |
| BalmerGallauer2025 | Balmer–Gallauer, Invent. 241 (2025), author page | author-page | Def 12.3–Construction 14.12: §§3.1, 3.2, 4.2 |
| Vishik2024 | Vishik, Invent. 237 (2024), arXiv 2307.15148 v2 | open-repository | Prop 5.2–Thm 5.13: §2.2 |
| ClausenMathew2021 | Clausen–Mathew, Invent. 225 (2021), arXiv 1905.06611 v3 | open-repository | Lemma 2.23, Def 2.24: §5.2 |

Not read: HoveyPalmieriStrickland1997 (Mem. AMS 610). The publisher page refused (HTTP 403). It is recorded as `uncertified`, with the locators that BalmerFavi2011 and BarthelHeardSanders2023Strat cite, and its text is requested in the job's `needs-references.toml`. Each statement cited from it is also in a read source (BalmerFavi2011, BarthelHeardSanders2023Strat), so no section depends on it alone.

## Risks

1. **Existence of localization functors has no owner.** Finite localizations (§5.3) and BIK's L_V (§7.1, BensonIyengarKrause2008 Prop 4.5 via its Prop 3.6) exist by Brown representability for compactly generated triangulated categories (Neeman). No roadmap owns this; GeneralizedCohomology owns only the space-level Brown theorem. There are three ways to handle it:
   - TriangulatedGenerationAndDecompositionsDictionary states it with compact generation;
   - this design adds a foundational section before §5.3;
   - the sections take the idempotent triangles as data, with existence supplied at the ∞-level by EnhancedDerivedSheaves E5:presentability.3.

   The design must choose one. Lean definitions should phrase g(P) and Supp predicatively, since the gate rejects `.choose` in definitions.
2. **Merge order.**
   - TriangulatedGenerationAndDecompositionsDictionary is only a target. It must be designed first and drop its ⊗-ideal sentence, or the cycle stays.
   - LocalizationOfDGCategories (#3788) is open and absent from `merge-order/ORDER.txt`. If it is not merged first, §3.1, §4.1 and §7.1 lose their graded-centre and central-localization suppliers.
3. **Carriers missing at the pins.** No derived tensor on Mathlib's `DerivedCategory`, no compact objects of triangulated categories, no homogeneous spectrum for ℤ- or G-graded ε-commutative rings (Mathlib's `Ideal.IsHomogeneous.isPrime_iff` needs a linearly ordered cancellative grading and a commutative ring), and no tt-structure on StMod. The D(R), SH and StMod Checks are README-only. Expressible now: §§1.1–1.4, 2.1–2.2, the ρ₀ part of §3.2, §4.2, and idempotent triangles.
4. **§0.2 is heavy.** The 2-ring formalism is the generality BalmerGallauer2025 Prop 13.4 uses. The design may instead state the comparison for G-graded ε-commutative rings built from a family of invertible objects with coherent choices, and relate the two by DellAmbrogioStevenson2014 Lemma 4.1. It must not narrow the comparison to one invertible object.
5. **Convention traps.**
   - AnalyticStacks §2.5's smashing spectrum makes Zariski opens closed.
   - Cohomological and homotopical indexing of End*(1) differ.
   - BIK's graded centre uses the sign ηΣ = (−1)ⁿΣη.
   - EnhancedDerivedSheaves `IsRigid` is not "rigidly-compactly generated".
6. **Size issues.** The localizing ⊗-ideals and colocalizing coideals of T form classes. Stratification and costratification must be stated as properties of the Supp and Cosupp maps, not as bijections between types of subcategories, unless universes are handled. BarthelCastellanaHeardSanders2023 Thm 7.7 shows that set-generation is part of the content.
7. **HoveyPalmieriStrickland1997 unread.** The compatibility list of §1.1 is taken from the sources that cite it. If the text arrives, the design should check that Appendix A.2 contains the symmetry–shift compatibility that the sign fact uses.
