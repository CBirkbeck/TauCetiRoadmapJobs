<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35333#issuecomment-7743816564 -->
Review (claude) of 24b55b1

Verdict: needs_changes

**Source independence:** 14 passages compared with 8 sources, none shared beyond short forced definitions; largest share Balmer2010, 27 of 154 citations in the text; contents compared with Balmer2010 (its §§2–7: central ring, graded rings, local categories, comparison maps, ringed spaces, surjectivity): independent, the design spreads that material over 0.1, 2.1, 3.1, 3.2, 4.1 and 4.2 in an order of its own and leaves §7 out.

**Research link:** The vocabulary is that of Balmer (2005, 2010), Balmer–Favi (2011), Benson–Iyengar–Krause (2008–2012), Barthel–Heard–Sanders (2023) and Barthel–Castellana–Heard–Naumann–Pol (2025), whose stratification theorems, and Balmer–Gallauer's (2025) spectrum of permutation modules, are stated in it; this rests on the sources read and on the README's Summary and "Not stated" list.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The radical criterion of 1.3(iii) is about all thick ⊗-ideals at once, not about one ideal J

   In 1.3(iii) (line 289) the design says "J is radical exactly when x ∈ ⟨x ⊗ x⟩ for every x (Prop 4.4)". An implementer would state an equivalence for a fixed J, and that equivalence is false: J = K is radical in every tt-category, so the statement would give x ∈ ⟨x ⊗ x⟩ for every object of every tt-category. Take the additive symmetric monoidal category of pairs (V, W) of finite-dimensional vector spaces with (V, W) ⊗ (V′, W′) = (V ⊗ V′, V ⊗ W′ ⊕ W ⊗ V′) and unit (k, 0), and K its bounded homotopy category. For x = (0, k) one has x ≠ 0 and x ⊗ x = 0, so ⟨x ⊗ x⟩ is the class of zero objects and does not contain x, while J = K is radical. The design itself relies on such objects existing: the Check of 4.2 distinguishes K/√⟨0⟩ from K "for rigid K".

   The source states the equivalence of two global conditions: every thick ⊗-ideal of K is radical, and a ∈ ⟨a ⊗ a⟩ for all a (Balmer2005 Prop 4.4; Balmer2005 line 586). The smallest change: "Every thick ⊗-ideal of K is radical exactly when x ∈ ⟨x ⊗ x⟩ for every x (Prop 4.4)". On the witness both sides are then false (⟨0⟩ is not radical), as they should be. Item (iv) follows from the corrected statement unchanged.

2. **F02** (P2) The characterisation of local tt-categories in 2.1(vi) fails for K = 0

   In 2.1(vi) (line 383): "K is local exactly when Spc(K) has a unique closed point, exactly when x ⊗ y = 0 forces x or y to be ⊗-nilpotent". For K = 0 the third condition holds (every object is zero), while Spc(0) = ∅, as the design's own Check of 2.1 records, so there is no closed point and, with the definition given in 2.1 ("every open cover has a member equal to Spc(K)"), the empty cover shows that ∅ is not local. The design is careful about exactly this case one section later (2.2(ii) assumes K ≠ 0 and its Check explains why), so the omission here would produce a false formal statement.

   The source has the same slip: in Balmer2010 Prop 4.2 the step from "the ideal of ⊗-nilpotent objects is prime" to condition (v) is called a reformulation, which ignores that a prime must be proper (Balmer2010 lines 761–786). The smallest change: "For K ≠ 0, K is local exactly when … exactly when x ⊗ y = 0 forces …", with the zero category added to the Checks of 2.1 as the negative control (third condition true, not local).

3. **F03** (P1) The definition of a Bousfield subcategory in 5.2 admits thick subcategories that are not kernels of localizations, and 5.2(ii) is then false

   In 5.2 (line 671) a thick subcategory S is called a Bousfield subcategory "if the inclusion of S^⊥ has a left adjoint (Def 2.8)", and 5.2(ii) (line 677) asserts that for thick S this is equivalent to: the inclusion of S has a right adjoint; every x has a triangle s → x → l → Σs with s ∈ S and l ∈ S^⊥; S is the kernel of a Bousfield localization functor. Take T = D(ℤ) and S the perfect complexes. S is thick, and S^⊥ = 0 because ℤ ∈ S and Hom(Σⁿℤ, y) = 0 for all n forces y = 0. The inclusion of 0 has a left adjoint (the zero functor), so S is a Bousfield subcategory in the design's sense. But x = ⊕_ℕ ℤ has no triangle s → x → l with l ∈ S^⊥ = 0 and s perfect, and S is not the kernel of any localization (it is not closed under coproducts, while ^⊥(S^⊥) = T). Every later use (smashing ideals in 6.2, "a Bousfield ⊗-ideal" in 6.2(iii)) inherits the definition.

   The sources define it differently: BalmerFavi2011 Def 2.8 calls S a Bousfield subcategory when it satisfies the equivalent conditions of its Thm 2.6 (BalmerFavi2011 line 245), and the adjoint condition on S^⊥ appears in Krause2010 Prop 4.9.1 only together with ^⊥(S^⊥) = S (condition (6), Krause2010 line 899). The smallest change: define a Bousfield subcategory as a thick S whose inclusion has a right adjoint (or: such that the inclusion of S^⊥ has a left adjoint and ^⊥(S^⊥) = S), and keep (ii) as it is. On the witness the corrected definition fails for the perfect complexes, as it must. The pair (D(ℤ), perfect complexes) would make a good negative-control Check for 5.2.

4. **F04** (P2) The "canonical action" of 8.1 is restricted to R = End*(1), which is narrower than the source and leaves the stratification of stable module categories unstatable

   In 8.1 (line 1002) the canonical action is defined, on a rigidly-compactly generated tt-category "with End*(1) Noetherian", as "R = End*(1) acting through 3.1(iii)", with BensonIyengarKrause2011 Section 7 as the source; 8.1(v), the tensor form of stratification in 8.2 (line 1045) and 8.2(iii) are then stated "for the canonical action". The source's notion is wider: any homomorphism of graded rings R → End*(1), with R graded-commutative Noetherian, induces an action, and an action is called canonical when it arises this way (BensonIyengarKrause2011 Section 7, before (7.1); line 943). The difference is not cosmetic. The source's own Example 7.4 (line 982) is the stable module category of a finite group with the canonical action of H*(G, k), where End*(1) is Tate cohomology and R is not End*(1); the unit does not generate there, so the tensor form of 8.2 is the one needed. With the design's definition that theorem, which the "Downstream consumers" section names (classification roadmaps for modular representations citing Layers 2–9), has no carrier: the clause "stratified, in the tensor sense, by the canonical action of H*(G, k)" has no provider.

   The smallest change: in 8.1 define a canonical action as the R-linear structure obtained from a graded ring homomorphism R → End*(1) composed with the map of 3.1(iii), for R graded-commutative Noetherian; state 8.1(v), the tensor form in 8.2 and 8.2(iii) for such actions (this is the generality of BensonIyengarKrause2011 (7.1), Thm 7.2 and Thm 7.3); and keep R = End*(1) with the identity map as the special case that 8.2's last bullet and 8.3 use. Tested on the instance: H*(G, k) → Tate cohomology is then a canonical action on the stable module category.

**Summary.** The design is well organised, its supplier citations and library names all resolve, and the sampled source locators support the statements, but four statements must change before it is accepted. Two are false as written (the radical criterion of 1.3(iii) and the definition of a Bousfield subcategory in 5.2, which contradicts 5.2(ii) on D(ℤ)), one lacks the hypothesis K ≠ 0 (2.1(vi)), and the "canonical action" of 8.1 is narrower than the source's, so the Benson–Iyengar–Krause stratification of a stable module category cannot be stated with it. There are also five small corrections and three format notes, none blocking.

## C01 — 0.2(iv) uses "R-algebra" without defining it, and attributes the calculus of fractions to S rather than to the class S generates

In 0.2(iv) (line 174) a homogeneous multiplicative system "admits left and right calculi of fractions in every R-algebra". The term is defined nowhere in the design (in the source it is a symmetric monoidal ℤ-linear category with an additive symmetric monoidal functor from R, DellAmbrogioStevenson2014 Def 2.45), and what satisfies the calculus is the class generated in the algebra by the images of S, the isomorphisms, composition and twists by objects (Notation 2.46, Thm 2.47). 4.1(iv) already says this concretely for K; one defining clause in 0.2 would make (iv) a statement an implementer can write.

## C02 — Two locator slips

In 8.1(iii) (line 1017) the preservation of coproducts by Γ_V is cited to BensonIyengarKrause2008 Prop 4.5; that proposition is the existence of L_V, and the coproduct statement is Cor 6.5 of the same paper (line 1004 of its text), which the reference list also lacks. In the reference entry for Balmer2010 (line 1392) the group "Def 1.2, Def 1.5, Def 2.1, Prop 2.2, Remark 2.7, Prop 2.13, Thm 2.15, Prop 2.16" is given pages 8–10; Def 1.2 and Def 1.5 are on printed page 6 and Def 2.1 to Remark 2.7 on page 7, so the range is 6–10.

## C03 — K_Y is radical in every tt-category, not only when K is rigid

2.1(v) (line 382) says K_Y is "radical when K is rigid". Since supp(x^(⊗n)) = supp(x) by 2.1(i), K_Y is radical for every K; BalmerFavi2011 Def 5.5 says so without hypothesis. The rigidity clause is true but suggests a restriction that is not there; drop it.

## C04 — The last Check of 4.2 repeats 2.1(v) and 4.2(i)

"K_Z is a thick ⊗-ideal, and q_U is a tt-functor with kernel K_Z" (line 627) is the statement of 2.1(v) and of 4.2(i), so it cannot tell the construction from a wrong one. A Check that could fail: for a non-quasi-compact open the same recipe does not give Spc ≅ U (Balmer2010 Remark 6.2), or drop the bullet.

## C05 — 5.1(i) and the DGAInfinity contract point to a statement by a working label instead of a section

5.1(i), its *Needs:* line and the DGAInfinity contract (lines 654, 657, 1335) refer to "the planned addition … (gap compact-objects-thick)". I confirmed the statement is true, is not stated in DGAInfinity (its §5.5 defines compact objects and treats Perf(C) only), in any other roadmap, in Mathlib or in Tau Ceti at the pins, and belongs at the end of DGAInfinity Layer 5. When the unit is written it should be cited as a DGAInfinity section by its id like any other, and the working label and the word "planned" should go. Neeman1992 Def 0.2 remarks the thickness and can serve as its locator.

## N01 — Library declarations in the supplier contracts carry line numbers

The entries under "From Mathlib" and "From Tau Ceti" give a file and a line (for example `…/Pretriangulated.lean:66`). All 42 resolve at the pins today, but a line number drifts with the next commit; the declaration's name and file suffice.

## N02 — Process wording

"not read" in the HoveyPalmieriStrickland1997 reference entry, "a planned dictionary" twice under Downstream consumers (neither roadmap exists on main, in an open pull request or on the board, so "would cite" is the most that can be said), and the working label of C05.

## N03 — 0.1(i) could state that each D(s) is quasi-compact

3.2(ii) concludes that ρ_φ is a spectral map from the preimage of D(s) being U(cone s). That needs the quasi-compact opens of Spec^h(R) to be the finite unions of the D(s), hence D(s) quasi-compact, which 0.1(i) proves only for the whole space. One clause in 0.1(i) closes it.

## Questions for the author

- 0.1 proves that Spec^h(R) is quasi-compact with a basis D(s), but not that it is sober; the Summary calls the comparison map for a monoid-graded family "a continuous spectral map". Is spectrality of Spec^h(R) for a general commutative monoid M intended as a target (it is 0.2(iii) only when the companion 2-ring exists, that is for M a group with ±1 signs), or is "spectral map" meant in the sense of Mathlib's `IsSpectralMap`, which asks nothing of the spaces?
- AroneBarthelHeardSanders2025 Def 2.34 and Prop 2.36 (cited in 6.1 and 6.2) could not be located in the text I have by their numbers; are they numbered so in arXiv v2?

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 Spec^h, Checks | k[t], deg t = 2; k[t, t⁻¹], deg t = 1, char 2 and char ≠ 2; zero ring; R₀-only grading | homogeneous ideals of k[t] are (tⁿ), primes (0), (t); Laurent ring: every nonzero homogeneous element a unit, one point; char ≠ 2: t² = −t² with t a unit gives 2 = 0; R = 0: no proper ideal | true | none |
| 0.1(iii) surjectivity of p ↦ p ∩ R₀ | (qR)₀ for q ⊂ R₀ prime | (qR)₀ = q·R₀ = q since q has degree 0; after localizing at R₀ ∖ q a maximal homogeneous ideal over qR meets R₀ in q | true (Balmer2010 Remark 5.5) | none |
| 1.1(ii) ε_(Σ1) = −1 | zero category; K₁ × K₂; graded k-spaces with unsigned symmetry | 0: −1 = 1 in End(1) = 0; product: (−1, −1); unsigned symmetry gives +1 ≠ −1 when char k ≠ 2 | true | none |
| 1.2 Checks | ℤ/p in D(ℤ); ⊕_ℕ ℤ | RHom(ℤ/p, ℤ) = [ℤ →p ℤ] in degrees 0, 1, cohomology ℤ/p in degree 1; ⊕_ℕ ℤ not compact, rigid ⇒ compact as 1 is compact | true | none |
| 1.3(iii) radical criterion | J = K in K^b of the square-zero category, x = (0, k) | x ⊗ x = 0, ⟨x ⊗ x⟩ = zero objects ∌ x; J = K radical | false | R01 |
| 1.4 Checks, (iv) | torsion complexes in D(ℤ); L^⊥ for an ideal L | ∏ ℤ/n contains (1, 1, …) of infinite order; Hom(l, hom(x, y)) = Hom(l ⊗ x, y) = 0 | true | none |
| 2.1(i)–(v), Checks | K = 0; K₁ × K₂; Perf(k), Perf(k × k) | Spc(0) = ∅; (1, 0) ⊗ (0, 1) = 0 so each prime contains a factor; one point, two points | true | C03 |
| 2.1(vi) local | K = 0 | third condition true; Spc = ∅ has no closed point and the empty cover has no member | false at K = 0 | R02 |
| 3.2(i) ρ(P) is a homogeneous prime | f, g of one degree; f·h; products | (f + g)^(⊗3) ⊗ id on cone f ⊗ cone g: each monomial contains f² or g², zero by 3.1(ii); (fh)² ⊗ id_(cone f) = 0; octahedron for products | true | none |
| 3.2(ii), 4.1(v) | P with cone(s) ∈ P | s ∉ ρ(P) ⇔ cone(s) ∈ P ⇔ P ∈ U(cone s); {P ⊇ J_S} = {P : cone(s) ∈ P for all s} = {P : S ∩ ρ(P) = ∅} | true, directions consistent | none |
| 3.2 Check, field | Perf(k), P = 0 | ρ_K(0) = {a : cone(a) ≠ 0} = non-units = {0} | true | none |
| 4.1 Checks | S = isomorphisms; 0 ∈ S; Perf(ℤ), S prime to p | J_S = 0; cone(0: x → y) = Σx ⊕ y generates K; End(ℤ) = ℤ_(p) | true | none |
| 4.2(i) Spc K(U) ≅ U without rigidity | P ∈ U; P ∈ Z = supp(x) | x ∈ K_Z ⇒ supp(x) ⊆ Z ⇒ x ∈ P; for P ∈ Z, x ∈ K_Z ∖ P | true | none |
| 5.2 definition and (ii) | T = D(ℤ), S = perfect complexes | S^⊥ = 0, inclusion of 0 has a left adjoint; ⊕_ℕ ℤ has no triangle with s perfect and l = 0 | definition admits S; (ii) false for it | R03 |
| 5.3(iv) Loc⟨R⟩ ∩ T^c = thick(R) without compact generation of T | Loc⟨R⟩ as its own ambient category | R generates Loc⟨R⟩ (Loc⟨R⟩ ∩ R^⊥ = 0) and is compact there; Neeman1992 Lemma 2.2 applies inside Loc⟨R⟩ | true | none |
| 6.1 Check | ∏_ℕ D(k) | 1 = ⊕ eᵢ; the identity of 1 does not factor through a finite subsum | true | none |
| 6.2 Checks | − ⊗ ℤ[1/p]; derived p-completion | L(1) ⊗ ℚ = ℤ_p ⊗ ℚ = ℚ_p ≠ 0 = L(ℚ) | true | none |
| 6.3(i)–(iii), Checks | A = ∅, {1}; D(ℤ), A = {ℤ/p} | identity, zero; e = Σ⁻¹(ℤ[1/p]/ℤ), f = ℤ[1/p] | true | none |
| 6.4 Remark, Check | p-local spectra | BurklundHahnLevySchlank2023 Theorem A: T(n+1)-local ≠ K(n+1)-local for n + 1 ≥ 2; equivalence with the property is BarthelHeardSanders2023Strat Remark 11.6 | true; agrees with the worked example "not finite for n ≥ 2" | none |
| 7.1(iii)–(iv), Checks | D(ℤ); one-point spectrum; p-local spectra | g((0)) = ℚ, g((p)) = Σ⁻¹ℤ/p^∞; ℚ ⊗ ℤ/p^∞ = 0; closed point C_∞ lies in every non-empty closed set, so Y₂ = ∅ and Y₁ = {C_∞} is not Thomason | true | none |
| 7.2 definition and (i)–(iv) | injectivity versus condition (c) | L ⊆ L′ = {t : Supp t ⊆ Supp L}, Supp L′ = Supp L, so injectivity gives L = L′; converse immediate | the two forms agree | none |
| 8.1 T_V and (ii) | V = ∅, V = Spec^h R; route of (ii) | T_∅ = {x : Hom*(c, x) = 0} = 0; minimal q in the support exists (primes of a Noetherian ring satisfy DCC), Hom*(c, l)_q is q-torsion, c//q is among the generators because V is specialization closed | true | C02 |
| 8.1 canonical action | stable module category of kG with R = H*(G, k) | End*(1) is Tate cohomology, R ≠ End*(1); not an instance of the design's definition | too narrow | R04 |
| 9.1 Checks, (iii) | ℤ/p, ℚ in D(ℤ) | RHom(ℤ[1/p], ℤ/p) = holim(ℤ/p ←0 ℤ/p ←0 …) = 0, so hom(Σ⁻¹ℤ/p^∞, ℤ/p) = ℤ/p; RHom(ℚ, ℤ/p) = 0; hom(g ⊗ g, g) = hom(g, g) ≠ 0 | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 (Check) | EnhancedDerivedSheaves §E5:abstract.4 | yes, main | yes | stable monoidal comparison; its Check has the sign −1 on degree-one classes |
| 1.1 (Check) | SchemeAndStackFoundations §2.18 | yes, main | yes | derived tensor and internal hom on D(O_X) |
| 3.1, 8.1 | LocalizationOfDGCategories §0.3 | yes, at the head of its open pull request (a new roadmap folder) | yes | Z*(T) for a triangulated category and its action on graded Homs |
| 3.1 (Check) | HopfologicalAlgebra §2.2 | yes, main | yes | stable category with descended tensor product |
| 4.1, 5.3 | GeneralAlgebraicKTheory §11.4a | yes, main | yes | pretriangulation, octahedral axiom, universal property, cofinality for Verdier quotients |
| 4.1 (Check) | LocalizationOfDGCategories §5.1 | yes, open head | yes | J_S and localized graded Homs, without tensor product |
| 5.1 | DGAInfinity §5.5 | yes, main | yes | definition of compact objects |
| 5.1 | DGAInfinity §6.4 | yes, main | yes | generation as vanishing of right orthogonals |
| 5.1 | DGAInfinity, addition at the end of Layer 5 | not yet written | — | C05; planned by the design, true and unowned elsewhere |
| 5.3, 6.3 (Checks) | EnhancedDerivedSheaves §E5:presentability.3 | yes, main | yes | kernel and compact objects of the Ind quotient |
| 6.1 (Remarks) | EnhancedDerivedSheaves §E5:presentability.1, §E5:presentability.4 | yes, main | yes | compact generation; dualizable and rigid presentable categories |
| 6.2 (Remark), Conventions | AnalyticStacks §2.5 | yes, main | yes | idempotent algebras as closed subsets; its Check has R[1/f] idempotent |
| 6.2 (Remark) | BordismFormalGroups §6.1 | yes, main | yes | spectral Bousfield localization |
| 6.4 (Remark) | BordismFormalGroups §6.4 | yes, main | yes | Hopkins–Ravenel smashing theorem |
| 6.2 (Remark) | GeneralAlgebraicKTheoryPartII §4.5 | yes, main | yes | finite chromatic localizations, smashing interface |
| 6.3 (Check), 6.4 (Remark) | GeneralAlgebraicKTheoryPartII §4.6 | yes, main | yes | kernel generated by finite p-primary spectra of type ≥ n + 1 |

Dependency check output:

    candidate: TensorTriangularGeometryDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
    note: supplier LocalizationOfDGCategories of TensorTriangularGeometryDictionary is not in the merge order; it must be inserted before TensorTriangularGeometryDictionary
    depcheck: 32 roadmaps, 126 edges, 0 problem(s)

No UPWARD or CYCLE line. LocalizationOfDGCategories is an open pull request that adds a new roadmap folder, which a new roadmap may consume; the other eight suppliers are on main. None of the roadmaps that may not be cited is cited.

Overlap check: read LocalizationOfDGCategories, ChromaticHomotopyTheory, GeneralAlgebraicKTheoryPartII, StablePeriodicCurved, RealizationAndSimpleMindedCollections; nothing shared. LocalizationOfDGCategories owns the graded centre and central localization without tensor product and the Bousfield description of localizations of DG modules (its §3.2), all cited or disjoint; finite chromatic localizations stay with GeneralAlgebraicKTheoryPartII and the thick tensor closure for stable ∞-categories with EnhancedDerivedSheaves, both entering here through Checks and Remarks. Searches of all roadmaps on main and at the open heads for the Balmer spectrum, thickness of compact objects, the telescope property and smashing ideals found no other owner.

## Verified sound

- Principles: no route-specific shortcut, no re-planned roadmap, single direction of supply, no algorithm; the layers are named by their mathematics and their order is forced by the dependency lines (Layer 5 before 6, 6.3 before 7.1, 7.1 before 9.1). No Lean file exists at the design stage, so the Lean form, the one-tactic probe and elaboration do not apply (elaboration is not available in this lane in any case).
- Library names: all 29 Mathlib and 13 Tau Ceti declarations of the supplier contracts opened at the pins, each at the file named, among them `CategoryTheory.Functor.CommShift₂Int` (Mathlib/CategoryTheory/Shift/CommShiftTwo.lean), `CategoryTheory.Localization.Monoidal.LocalizedMonoidal`, `CategoryTheory.ObjectProperty.isLocal_trW`, `CategoryTheory.ObjectProperty.localizingClosure` and `colocalizingClosure` (TauCeti/CategoryTheory/Triangulated/LocalizingClosure.lean), `CategoryTheory.ObjectProperty.TrWLocalization.isZero_obj_iff`, `CategoryTheory.Idempotents.Karoubi.instPretriangulated`, `TauCeti.PicardGroupoid`. Neither library has tensor-triangulated categories, the Balmer spectrum, compact objects of triangulated categories or their thickness.
- Sources, the sampled targets (1.1–1.4, 2.1, 3.2, 4.1, 4.2, 5.1, 5.2, 6.3, 6.4, 7.1, 7.2, 8.1) and beyond: about 120 locators read in 16 texts. Balmer2005 Defs 1.1, 1.2, Notation 1.3, (2.1)–(2.3), Prop 2.3, Cors 2.4, 2.5, Prop 2.14, Cor 2.15, Remark 3.10, Prop 3.11, Remark 3.12, Cor 3.14, Def 4.1, Lemma 4.2, Remark 4.3, Prop 4.4, Notation 4.7; Balmer2010 Defs 1.2, 1.5, Remark 2.7, Prop 2.13, Thm 2.15, Prop 2.16, Remark 3.4, Construction 3.5, Thm 3.6, Prop 3.7, Def 4.1, Prop 4.2, Example 4.4, Thm 4.5, Def 5.1, Thms 5.3, 5.4, Remark 5.5, Cor 5.6, Remark 5.7, Construction 6.1, Remark 6.2, Lemma 6.9, Construction 6.10, with their printed pages; DellAmbrogioStevenson2014 Defs 2.1, 2.3, Example 2.4, Defs 2.12, 2.21, 2.27, Prop 2.43, Thms 2.44, 2.47, Def 3.1, Example 3.2, Thms 3.3, 3.6, Prop 3.7, Thm 3.10, Lemma 4.1 with pages 26–29; BalmerFavi2011 Hypotheses 1.1, Defs 2.4, 2.5, Thm 2.6, Def 2.8, Thm 2.13, Def 2.15, Remark 2.16, Prop 3.1, Def 3.2, Thm 3.5, Prop 3.11, Thm 4.1, Def 4.2, Remark 4.3, Defs 5.5, 5.7, 5.12, 5.16, Thm 5.18, Lemma 7.4, Cor 7.5, Def 7.9, Example 7.11, Prop 7.13, Def 7.16, Prop 7.17; BarthelHeardSanders2023Strat Terminology 1.1, Remark 1.3, Notation 1.4, Remark 1.23, Lemma 1.27, Defs 2.1, 2.3, Remark 2.4, Def 2.7, Remark 2.10, Def 2.11, Remark 2.12, Lemma 2.13, Def 2.15, Lemma 2.18, Lemma 3.4, Def 3.8, Remark 3.9, Thms 3.22, 4.1, Def 4.4, Cors 7.11, 7.14, Def 9.1, Remarks 9.2, 9.3, Conjecture 11.5, Remarks 11.6, 11.11; Neeman1992 Def 0.1, Construction 1.6, Lemma 1.7, Prop 1.9, Thm 2.1, Lemma 2.2 with printed pages 548–555; Krause2010 Props 4.9.1, 4.10.1, Remark 5.1.2, Prop 5.5.1, Thm 5.6.1; BensonIyengarKrause2008 Notation 4.1, Lemma 4.3, Prop 4.5, Def 4.6, §5, Thm 8.2, Cor 8.3; BensonIyengarKrause2011 Lemma 2.6, Prop 2.7, §4, Example 4.6, §5 p. 16, Thms 7.2, 7.3; BensonIyengarKrause2012 Lemmas 8.4, 8.5, p. 23; BarthelCastellanaHeardSanders2023 Def 2.2, Notation 2.3, Def 2.9, Notation 4.20, Def 4.23, Prop 4.25, Lemma 4.29, Def 5.5, Cor 5.10, Def 6.1, Thm 6.4, Def 7.1, Thm 7.7, Terminology 7.9, Thm 7.19, Examples 8.15, 8.17; BarthelCastellanaHeardNaumannPol2025 Remark 2.6, Defs 2.7, 2.9, Prop 2.10, Remarks 2.18, 2.20, Def 2.21, Example 2.22 with pages 10–13; BalmerGallauer2025 Def 12.3, Remark 12.8, Def 12.16, Prop 13.4, Construction 14.12; Vishik2024 Prop 5.2, Thm 5.3, Cor 5.4, Thm 5.13; ClausenMathew2021 Lemma 2.23, Def 2.24; BurklundHahnLevySchlank2023 Theorem A; BarthelHeardSanders2023Comp Def 2.1, Examples 2.6, 2.10. Apart from the points raised above, each supports the statement as written.
- Headline statements of the Summary against the layers: comparison maps (3.2(i)–(iii)), central localization (4.1(iii)–(v)), localization at compact objects (5.3(ii), (iv), 6.3(i)), Balmer–Favi support (7.1(iii)–(iv)); same hypotheses in both places.
- Downstream use: comparison map to a multi-graded ring (BalmerGallauer2025 Prop 13.4), 5 clauses: essentially small tt-category → 1.1, 2.1; family of invertible objects over ℤ × ℕ^N and its graded ring → 3.1; homogeneous spectrum → 0.1; the map and its continuity → 3.2(i)–(ii); characterisation by supports of cones → 3.2(ii).
- Downstream use: "T is stratified" (BarthelHeardSanders2023Strat Def 4.4), 6 clauses: rigidly-compactly generated → 6.1; Spc(T^c) → 2.1 with 6.1(iii); weakly noetherian → 7.1; Supp → 7.1; localizing ⊗-ideals → 1.4; injectivity of Supp → 7.2.
- Downstream use: "the stable module category is stratified by H*(G, k)" (BensonIyengarKrause2011 Example 7.4), 5 clauses: compactly generated tt-category → 5.1, 6.1; R-linear structure → 8.1; Γ_p → 8.1; minimality among localizing ⊗-ideals → 8.2; canonical action of a ring mapping to End*(1) → no provider (R04).
- Downstream use: cohomological stratification (BarthelCastellanaHeardNaumannPol2025 Def 2.21), 3 clauses: Noetherian → 8.2; canonical action of End*(1) → 8.1; tensor stratification → 8.2.
- Wording: the definitions of 0.2, 1.3, 5.2, 5.3(ii), 7.1, 8.2 and the Check of 9.1 on discrete valuation rings set beside their sources; nothing reproduced beyond what a short definition forces.

Source independence: 14 passages compared with 8 sources, none shared beyond short forced definitions; largest share Balmer2010, 27 of 154 citations in the text; contents compared with Balmer2010 (its §§2–7: central ring, graded rings, local categories, comparison maps, ringed spaces, surjectivity): independent, the design spreads that material over 0.1, 2.1, 3.1, 3.2, 4.1 and 4.2 in an order of its own and leaves §7 out.

Research link: The vocabulary is that of Balmer (2005, 2010), Balmer–Favi (2011), Benson–Iyengar–Krause (2008–2012), Barthel–Heard–Sanders (2023) and Barthel–Castellana–Heard–Naumann–Pol (2025), whose stratification theorems, and Balmer–Gallauer's (2025) spectrum of permutation modules, are stated in it; this rests on the sources read and on the README's Summary and "Not stated" list.

## Not verifiable

- HoveyPalmieriStrickland1997 (Thm 2.1.3(d), Def 3.3.2, Thm 3.3.3, Appendix A.2): recorded as uncertified, no text; each use is doubled by a read source (BalmerFavi2011 Hypotheses 1.1 and Remark 2.16, BarthelHeardSanders2023Strat Terminology 1.1, BarthelCastellanaHeardNaumannPol2025 Def 2.7).
- AroneBarthelHeardSanders2025 Def 2.32, Def 2.34, Remark 2.35, Prop 2.36: the numbered statements could not be located in the text extraction; not in the sample (see the question above).
- That Tate cohomology differs from H*(G, k) is used in R04 as a standard fact; the finding itself rests on the source's definition and its Example 7.4, which were read.
- The step from BurklundHahnLevySchlank2023 Theorem A to "E(n)-localization is not finite for n ≥ 2" (6.4 Remark) is the standard Bousfield-class argument; I checked its two ends in the sources, not a written proof of the step.

## Source issues

- **Gap** in Balmer2010 at Proposition 4.2, printed p. 14: the source says primality of the ideal of ⊗-nilpotent objects merely reformulates "a ⊗ b = 0 forces a or b nilpotent"; it should be assumed that K ≠ 0, since for K = 0 the latter holds and the former fails; affects a stated result.

## For the human reviewers

- Licence: Balmer2010, BalmerFavi2011 and BalmerGallauer2025 are read from an author's page (`sources.toml`, licence class author-page), and the README cites them as "author's version"; the numbering was not compared with the published versions.
- Not tested: AroneBarthelHeardSanders2025 (2 citations) could not be matched to its numbering; HoveyPalmieriStrickland1997 has no text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "24b55b1af2962b0f73c447705de14a6371a16897", "job": "REV-DESIGN-TensorTriangularGeometryDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
