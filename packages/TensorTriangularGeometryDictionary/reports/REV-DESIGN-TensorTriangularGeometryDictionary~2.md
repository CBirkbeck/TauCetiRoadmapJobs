<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35333#issuecomment-7745291118 -->
Review (claude) of 056fd52

Verdict: needs_changes

**Source independence:** 16 passages compared with 9 sources, none shared beyond short forced definitions; largest share Balmer2010, 28 of 160 citations in the text; contents compared with Balmer2010 (§§1–7: basics, central ring and actions, graded rings and central localization, local categories, comparison maps, ringed spaces, surjectivity): independent, that material is spread over 0.1, 1.1, 1.2, 2.1, 3.1, 3.2, 4.1 and 4.2 in an order of the design's own, and §7 is left out.

**Research link:** The vocabulary is that of Balmer (2005, 2010), Balmer–Favi (2011), Benson–Iyengar–Krause (2008–2012), Barthel–Heard–Sanders (2023) and Barthel–Castellana–Heard–Naumann–Pol (2025), whose stratification theorems, and Balmer–Gallauer's (2025) spectrum of permutation modules, are stated in it; this rests on the sources read and on the README's Summary and "Not stated" list.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The idempotent completion K^♮ is rigid only when K is rigid

   In the definitions of 4.1 (line 579) the design says that K^♮ is "monoidal and rigid by Tau Ceti's Karoubi envelope", for K an arbitrary essentially small tt-category, and the supplier contract (line 1359) repeats "the monoidal and rigid idempotent completion (4.1)". A reader takes from this that K^♮ is always rigid, and it is not. The design's own negative control in 1.3 is the witness: in the bounded homotopy category K of pairs (V, W), the object x = (0, k) is nonzero with x ⊗ x = 0; K → K^♮ is fully faithful and monoidal (4.1(ii)), so x is still nonzero in K^♮ with x ⊗ x = 0, and a rigid object is a direct summand of x ⊗ D(x) ⊗ x = 0. So K^♮ is not rigid. The library agrees: `CategoryTheory.Idempotents.Karoubi.instRigidCategory` (TauCeti/CategoryTheory/Monoidal/Envelope/Karoubi/Rigid.lean) is, in its own docstring, the statement for the idempotent completion of a rigid category.

   Nothing later depends on the unconditional claim (4.2(ii) and 6.3 assume rigidity where they use it), so the smallest change is: "monoidal by Tau Ceti's Karoubi envelope, and rigid when K is rigid", and in the contract "the monoidal idempotent completion, rigid when K is". On the witness the corrected sentence claims nothing, as it should.

**Summary.** All four findings of the first round are repaired, and the repaired passages, the sampled sources, the supplier citations and the library names hold up under a second pass. One sentence still asserts something false: 4.1 calls the idempotent completion K^♮ rigid for every essentially small tt-category K, and the design's own square-zero example refutes it; four words repair it. There are also four small corrections and two format notes, none blocking.

## Repairs of the first round

- **F01 (radical criterion), repaired.** 1.3(iii) now reads "Every thick ⊗-ideal of K is radical exactly when x ∈ ⟨x ⊗ x⟩ for every x (Prop 4.4)", which is Balmer2005 Prop 4.4 (Balmer2005 line 586). The new negative-control Check (pairs (V, W), x = (0, k)) is correct: x ⊗ x = (0, 0 ⊗ k ⊕ k ⊗ 0) = 0, x ≠ 0, so ⟨0⟩ is not radical and both sides of the criterion fail together.
- **F02 (local categories at K = 0), repaired.** 2.1(vi) now begins "For K ≠ 0, K is local exactly when …", with the zero category as a negative-control Check. Balmer2010 Prop 4.2 read again (Balmer2010 lines 761–788): the step (iv)⇔(v) is the one that needs K ≠ 0.
- **F03 (Bousfield subcategories), repaired.** 5.2 now defines "A thick subcategory S is a *Bousfield subcategory* if the inclusion of S has a right adjoint", and (ii) lists "the inclusion of S^⊥ has a left adjoint and ^⊥(S^⊥) = S". This agrees with BalmerFavi2011 Thm 2.6 and Def 2.8 (BalmerFavi2011 lines 229–247). On D(ℤ) with the perfect complexes the new definition fails, as it must: a right adjoint would give ⊕_ℕ ℤ a triangle s → ⊕_ℕ ℤ → l with l ∈ S^⊥ = 0.
- **F04 (canonical actions), repaired.** 8.1 now reads "θ: R → End*(1) a graded ring homomorphism. The *canonical action* of R through θ is the R-linear structure θ followed by the map End*(1) → Z*(T) of 3.1(iii)", the notion of BensonIyengarKrause2011 §7 (line 944), and 8.1(v), 8.2 and 8.2(iii) speak of "a canonical action". The stable module category with H*(G, k) is now an instance (Example 7.4, line 982).

The five small corrections and three format notes of that round are applied as well (0.2(iv) defines R-algebras and S_A; Cor 6.5 for coproducts; K_Y radical without rigidity; the non-quasi-compact Check of 4.2; the DGAInfinity citation by section; no line numbers after library files; D(s) quasi-compact in 0.1(i)). The patterns were looked for elsewhere: no other statement needs K ≠ 0 that lacks it (2.2(ii) and (iv), 3.2(v), the one-point Checks of 7.2 and 9.2 were recomputed), and every later use of "Bousfield subcategory" (5.2(iii), 5.3(ii), 6.2) is true with the corrected definition.

## C01 — Central localization at homogeneous elements of R•_φ is used but only defined for a central 2-ring

4.1 defines J_S and S⁻¹K for a homogeneous multiplicative system S of a central 2-ring R. 4.1(v) then says "likewise with ρ_φ and ρ_K", and 4.2(ii) speaks of "the central localization of 4.1 at the powers of s" for s ∈ R•_φ; for a monoid-indexed family (the ℤ × ℕ^N case of BalmerGallauer2025 Construction 14.12) the values of φ do not form a central 2-ring and the powers of s are not a homogeneous multiplicative system in the sense of 0.2(iv). One sentence in 4.1 would close it: for a set S of homogeneous elements of R•_φ, take the homogeneous multiplicative system it generates in the central 2-ring generated by the values of φ; then J_S = ⟨cone s : s ∈ S⟩. Both readings give the same ideal (cones of composites, twists and isomorphisms lie in the ideal generated by the cones of the generators, by the octahedral axiom), so no statement changes.

## C02 — 6.2(ii) writes e ∧ e′ and f ∨ f′ without saying in which order

"Under it e ∧ e′ = e ⊗ e′ and f ∨ f′ = f ⊗ f′ (Prop 3.11)" uses a meet and a join that the design never introduces. In BalmerFavi2011 Prop 3.11 (line 459) they are taken in the orders on left and on right idempotents that correspond to inclusion of smashing ideals. Saying it on the ideals makes it a statement: S ∩ S′ has left idempotent e ⊗ e′, and the smallest smashing ideal containing S and S′ is the kernel of − ⊗ f ⊗ f′.

## C03 — "The first two items" in 1.1 has no clear referent

After the two bulleted conditions (exactness of x ⊗ − and − ⊗ x; compatibility of associator, unitors and symmetry with the shift), 1.1 says "The first two items are Balmer2005 Def 1.1 and Balmer2010 Def 1.2. The compatibilities are those of HoveyPalmieriStrickland1997 Appendix A.2". The second bullet is the compatibilities, so "the first two items" cannot be the two bullets; what Balmer's definitions contain is the triangulated structure, the symmetric monoidal structure and exactness of the tensor in each variable. Say that.

## C04 — Two locators point one statement short

In 0.2(i), "a basis of quasi-compact opens, closed under finite intersections (Lemma 2.22)": DellAmbrogioStevenson2014 Lemma 2.22 gives the basis (line 764); quasi-compactness of the D_r and closure under finite intersections are in Prop 2.43 and its proof (lines 1081–1090). In 1.4(iv), BarthelCastellanaHeardSanders2023 Def 2.9 defines the orthogonal with the internal hom (line 584); the form with Hom groups used here, for a ⊗-ideal, is Remark 2.10 (line 589). Add the second locator in each place.

## N01 — Nine reference-list locators are cited nowhere in the text

Balmer2010 Example 4.3; BalmerFavi2011 Remark 5.11; BarthelHeardSanders2023Strat Remark 1.22; BalmerGallauer2025 Notation 13.7; BensonIyengarKrause2011 Thm 4.2; AroneBarthelHeardSanders2025 Def 2.32, Def 2.34, Remark 2.35; HoveyPalmieriStrickland1997 Def 3.3.2. Cite them where they are used or drop them from the list.

## N02 — 8.2(i) should say that the generator c is compact

"If c generates, T is Noetherian exactly when End*(c) is a Noetherian R-module" is the source's statement for a compact generator (BensonIyengarKrause2011 §5, line 765); the sentence before it fixes c as compact only by its letter.

## Questions for the author

- The printed page "p. 16" for AroneBarthelHeardSanders2025 Def 2.32 to Prop 2.36: the statements are in the text I have (Prop 2.36(a) supports 6.2(iii)), but I could read no printed page number near them. Was the page read from the running head?
- Downstream consumers names TriangulatedGenerationAndDecompositionsDictionary as citing 5.1–5.3. I found that roadmap neither on main, nor among the open pull requests, nor in the merge order, so nothing can be compared; is it intended that compact generation and Bousfield localization of plain triangulated categories are owned here?

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 definition, (i) | k[t], deg t = 2; R = 0; M = ℤ/2, R = k[x]/(x² − 1), deg x = 1; ε(0, n) | homogeneous ideals of k[t] are (tⁿ), primes (0), (t); R = 0: D(1) = ∅; in k[x]/(x² − 1) homogeneous elements are a and bx, products nonzero, so (0) is a point of Spec^h although (x − 1)(x + 1) = 0: the definition by homogeneous elements is the right one for general M; ε(0, n) = ε(0, n)² gives ε(0, n) = 1, so R₀ is central | true | none |
| 0.1(i) radical and generic point | a, b ∉ p maximal missing powers of x | x^(m+n) ∈ (p + Ra)(p + Rb) ⊆ p + RaRb = p + Rab; (x + y)ⁿ reorders to monomials xⁱyʲ up to units, so the homogeneous elements with a power in I span an ideal | true | none |
| 0.1(iii) | q ⊂ R₀ prime, general monoid M | (qR)₀ = q·R₀ = q since q·R_m lies in degree m; a maximal homogeneous ideal m is prime: a, b ∉ m gives 1 ∈ m + Rab | true (Balmer2010 Remark 5.5, line 937) | none |
| 0.2(iv) | A = R, F = id | S_A is S itself | true (DellAmbrogioStevenson2014 Def 2.45, Notation 2.46, Thm 2.47) | none |
| 1.1(ii), Checks | zero category; unsigned graded k-spaces, char k ≠ 2; K₁ × K₂ | −1 = 1 in End(1) = 0; ε of k[1] is +1 ≠ −1; (−1, −1) | true | C03 |
| 1.2 Checks | ℤ/p, ⊕_ℕ ℤ in D(ℤ) | RHom(ℤ/p, ℤ) = [ℤ →p ℤ] in degrees 0, 1, cohomology ℤ/p in degree 1; rigid ⇒ compact as 1 is compact | true | none |
| 1.3(iii)–(iv), new Check | square-zero pairs; Perf(k); K = 0 | x = (0, k): x ⊗ x = 0, x ≠ 0, both sides false; Perf(k): x a summand of x ⊗ Dx ⊗ x, both true; K = 0: both true | true | none |
| 1.4(iv) | L a localizing ⊗-ideal | Hom(l, hom(x, y)) = Hom(l ⊗ x, y) = 0; ∏ ℤ/n ∋ (1, 1, …) of infinite order | true | C04 |
| 2.1(v), (vi), new Check | K = 0; Perf(k); Perf(k × k) | K = 0: nilpotence condition true, Spc = ∅ not local, now excluded; one point, all three true; two closed points, (1, 0) ⊗ (0, 1) = 0, all three false | true | none |
| 3.1(i) | constant family on M = ℕ; n ↦ Σⁿ1 | R_K[t], ε = 1; ε(m, n) = (−1)^(mn) by 1.1(ii) and bimultiplicativity | true | none |
| 3.1(ii) | f with cone(f)^(⊗n) = 0 | ⟨cone f⟩ = ⟨cone(f)^(⊗n)⟩ = 0, so f is invertible (Balmer2010 Prop 2.13, Thm 2.15, Prop 2.16, lines 434–501) | true | none |
| 3.2(i)–(ii) | f + g; f·h; products | (f + g)³ ⊗ id on cone f ⊗ cone g: every monomial has f² or g²; (fh)² ⊗ id_(cone f) = 0; ρ⁻¹(D(s)) = {P : cone s ∈ P} = U(cone s) | true | none |
| 3.2(v) | Perf(k) with the constant family on M = ℕ, R• = k[t] | t is an isomorphism of K but not a unit of k[t]; the non-units span (t), the unique maximal homogeneous ideal; in general f, g non-units of degree m with f + g a unit force fh or gh a unit of the local ring R_K | true, read with units of the ring | none |
| 4.1 definitions | K the square-zero category | x = (0, k) nonzero in K^♮ with x ⊗ x = 0, so not rigid | "rigid" false for non-rigid K | R01 |
| 4.1(iii), (v), Checks | S = isomorphisms; 0 ∈ S; Perf(ℤ), S prime to p | J_S = 0; cone(0: x → y) = Σx ⊕ y generates K; End(ℤ) = ℤ_(p); {P ⊇ J_S} = {P : s ∉ ρ(P) for all s} | true | C01 |
| 4.2(i), Checks | U = ∅; U = Spc K; K₁ × K₂; k[x₁, x₂, …] ∖ {m} | K_Z = K, K(∅) = 0; K_∅ = √⟨0⟩; K_Z = 0 × K₂, K(U) = K₁^♮; V(f₁, …, f_r) ∋ (x₁, …, x_N) ≠ m, so K_Z = 0 and the recipe returns Spec A ≠ U (Balmer2010 Remark 6.2, line 1018) | true | none |
| 5.2 definition, (ii) | S = 0, S = T; p-torsion in D(ℤ); perfect complexes | right adjoints 0, id, Σ⁻¹(ℤ[1/p]/ℤ) ⊗ −; for perfect complexes S^⊥ = 0 and ^⊥0 = D(ℤ) ≠ S | true | none |
| 5.3(ii)–(vi) | R = ∅; R generating; D(ℤ), R = {Σⁿℤ/p} | l = x; Hom(r, hocolim X_k) = colim Hom(r, X_k) = 0 as each map dies one step later, l ∈ R^⊥ = 0; local objects are those with p invertible | true (Neeman1992 Construction 1.6, Lemma 1.7, Prop 1.9, Thm 2.1, Lemma 2.2) | none |
| 6.1 Check | ∏_ℕ D(k) | 1 = ⊕ eᵢ, Hom(1, ⊕eᵢ) = ∏ k ≠ ⊕ k | true | none |
| 6.2(iii), Checks | S a ⊗-ideal, x rigid; p-completion on D(ℤ) | x ⊗ S^⊥ ⊆ S^⊥ because hom(Dx, −) preserves S^⊥, so x ⊗ L(1) is local; L(ℚ) = 0 while L(1) ⊗ ℚ = ℚ_p | true | C02 |
| 6.4 Remark | p-local spectra | Ker L_n ∩ compacts = type ≥ n + 1, Loc of it = Ker L_n^f; T(n + 1) ≠ K(n + 1) for n + 1 ≥ 2 (BurklundHahnLevySchlank2023 Theorem A); the equivalence with the property is BarthelHeardSanders2023Strat Remark 11.6 (line 2221) | true | none |
| 7.1(v), Checks | profinite X; D(ℤ); p-local spectra | X ∖ {P} is a union of clopens, so {P} = X ∩ (X ∖ Y₂); g((0)) = ℚ, g((p)) = Σ⁻¹ℤ/p^∞; Y₂ ∌ C_∞ forces Y₂ = ∅ and {C_∞} is not Thomason | true | none |
| 7.2 definition, (iii) | Supp(t) = ∅ | Supp(Loc⊗⟨t⟩) = Supp(0), injectivity gives t = 0 | true (BarthelHeardSanders2023Strat Thm 4.1(c), Def 4.4) | none |
| 8.1 T_V, (ii) | V = ∅, V = Spec^h R; q minimal in supp Hom*(c, l) | T_∅ = 0; M_q is q-power torsion over Noetherian R, multiplication by r ∈ q has nonzero kernel, so Hom*(c//q, l)_q ≠ 0 | true | none |
| 8.1 canonical action | θ = id; G = ℤ/2, k = 𝔽₂; R = 0 | the End*(1) case; 𝔽₂[t] → 𝔽₂[t, t⁻¹], Ĥ⁻¹ = ker(N)/0 = k as N = |G| = 0; unital θ forces T = 0 | true | none |
| 8.2 definitions, (i)–(iii), Checks | D(k); T = 0; D(kA₂) | supp(x ⊗ y) is the point iff x, y ≠ 0; 0 stratified by any R; D(kA₂) has 5 localizing subcategories, not a power of 2 (BensonIyengarKrause2011 Example 4.6) | true | N02 |
| 9.1 (i)–(iii), Checks | ℤ/p, ℚ in D(ℤ); a DVR A | RHom(ℤ[1/p], ℤ/p) = 0 so hom(Σ⁻¹ℤ/p^∞, ℤ/p) = ℤ/p; RHom(ℚ, ℤ/p) = 0; RHom(ℤ/q^∞, ℤ/p) = 0 as p is invertible on one side and zero on the other; (0) ∉ Cosupp(A) iff RHom(Frac A, A) = 0 iff A complete | true (BarthelCastellanaHeardSanders2023 Def 4.23, Prop 4.25, Lemma 4.29, Cor 5.10, Examples 8.15, 8.17) | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.1 | DGAInfinity §5.5 | yes, main | yes | defines compact objects of a triangulated category with coproducts; its Check has ⊕ₙ k not compact |
| 5.1(i) | DGAInfinity §5.6 | not on main | — | the design plans it as an addition at the end of DGAInfinity Layer 5, whose last unit is §5.5; §5.5 does not state thickness for a general triangulated category, and no other roadmap, Mathlib or Tau Ceti does; the only occurrences of "5.6" in DGAInfinity follow the name GrothendieckEulerForms |
| 5.1 | DGAInfinity §6.4 | yes, main | yes | generation as vanishing of right orthogonals to all shifts |
| 3.1, 8.1 | LocalizationOfDGCategories §0.3 | yes, at the head of its open pull request (a new roadmap) | yes | Z*(T) with s_(X⟦1⟧) = (−1)ⁿ(s_X)⟦1⟧ (its Convention 5), the sign of the Conventions here |
| 4.1 (Check) | LocalizationOfDGCategories §5.1 | yes, open head | yes | J_S and localized graded Homs, without tensor product |
| 1.1 (Check) | EnhancedDerivedSheaves §E5:abstract.4 | yes, main | yes | sign −1 on two classes of degree one |
| 1.1 (Check) | SchemeAndStackFoundations §2.18 | yes, main | yes | derived tensor and internal hom on D(O_X) |
| 3.1 (Check) | HopfologicalAlgebra §2.2 | yes, main | yes | stable category with descended tensor product, symmetric for cocommutative H |
| 4.1, 5.3 | GeneralAlgebraicKTheory §11.4a | yes, main | yes | triangulated idempotent completion |
| 5.3, 6.1, 6.3 | EnhancedDerivedSheaves §E5:presentability.1, .3, .4 | yes, main | yes | Checks and Remarks only |
| 6.2, Conventions | AnalyticStacks §2.5 | yes, main | yes | idempotent algebras as closed subsets; R[1/f] idempotent |
| 6.2, 6.4 | BordismFormalGroups §6.1, §6.4 | yes, main | yes | Remarks only |
| 6.2, 6.3, 6.4 | GeneralAlgebraicKTheoryPartII §4.5, §4.6 | yes, main | yes | Remarks and a Check |

Dependency check output:

    candidate: TensorTriangularGeometryDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
    note: supplier LocalizationOfDGCategories of TensorTriangularGeometryDictionary is not in the merge order; it must be inserted before TensorTriangularGeometryDictionary
    depcheck: 33 roadmaps, 132 edges, 0 problem(s)

No UPWARD or CYCLE line. LocalizationOfDGCategories is an open pull request adding a new roadmap folder; the other suppliers are on main. No roadmap on the list of those never to be cited is cited.

Overlap check: read LocalizationOfDGCategories, RealizationAndSimpleMindedCollections, GeneralAlgebraicKTheoryPartII, ChromaticHomotopyTheory, BordismFormalGroups; nothing shared. LocalizationOfDGCategories owns the graded centre and central localization without tensor product, both cited; finite chromatic localizations stay with GeneralAlgebraicKTheoryPartII and BordismFormalGroups; the thick tensor closure of stable ∞-categories stays with EnhancedDerivedSheaves. A search of every roadmap on main and at the open heads for the Balmer spectrum, Bousfield subcategories, idempotent triangles, thick ⊗-ideals of triangulated categories, the telescope property, cosupport and the homogeneous spectrum of a graded ring found no other owner.

## Verified sound

- Principles: no route-specific shortcut, no re-planned roadmap, one direction of supply, no algorithm, no gap token or "must provide" line in the README. The layers are named by their mathematics, and their order is forced by the dependency lines (5.3 before 6.1 and 6.3, 6.3 before 7.1, 7.1 before 9.1, 3.1 and 6.1 before 8.1). There is no Lean file at the design stage; this lane does not elaborate, so the Lean form, the one-tactic probe and elaboration do not apply.
- Library names: the 29 Mathlib and 13 Tau Ceti declarations of the supplier contracts were found again at the pins in the files named. Mathlib's `SpectralSpace` (Mathlib/Topology/Spectral/Basic.lean) extends `T0Space`, `CompactSpace`, `QuasiSober`, `QuasiSeparatedSpace` and `PrespectralSpace`; 0.1(i) and 2.1(iii) supply each of the five. `CategoryTheory.ShiftedHom` is an abbreviation for X ⟶ Y⟦m⟧. Neither library has tensor-triangulated categories, the Balmer spectrum or compact objects of triangulated categories.
- Sources, the fifteen sampled targets (0.1, 1.1, 1.2, 1.3, 3.1, 4.1, 4.2, 5.1, 5.3, 6.1, 6.2, 6.4, 7.2, 8.2, 9.1) and the locators the repairs added, about 95 locators in 14 texts read at their places: Balmer2005 Notation 1.3, Props 2.3, 2.9, 2.14, 2.18, Cors 2.4, 2.5, 2.15, Remark 3.10, Prop 3.11, Remark 3.12, Cor 3.14, Def 4.1, Lemma 4.2, Remark 4.3, Prop 4.4, Notation 4.7; Balmer2010 Def 2.1, Prop 2.2, Prop 2.13, Thm 2.15, Prop 2.16, Notation 3.1, Def 3.2, Remark 3.4, Thm 3.6, Prop 3.7, Def 4.1, Prop 4.2, Example 4.4, Remark 5.5, Cor 5.6, Construction 6.1, Remark 6.2, Lemma 6.9, Construction 6.10, with printed pages 7–20; DellAmbrogioStevenson2014 Def 2.1, Def 2.12, Def 2.21, Lemma 2.22, Cor 2.25, Prop 2.43, Def 2.45, Notation 2.46, Thm 2.47, Def 3.1, Examples 3.2, Thm 3.3, Thm 3.6, Prop 3.7, Thm 3.10; BalmerFavi2011 Hypotheses 1.1, Thm 2.6, Def 2.8, Thm 2.13, Def 2.15, Remark 2.16, Prop 3.1, Def 3.2, Thm 3.5, Prop 3.11, Def 4.2, Remark 4.3; BalmerGallauer2025 Def 12.3, Remark 12.8, Def 12.16, Prop 13.4, Construction 14.12 (printed p. 54); Neeman1992 Defs 0.1, 0.2 (p. 548), Def 1.4, Lemma 1.5 (p. 552), Construction 1.6, Lemma 1.7 (p. 553), Prop 1.9 (p. 554), Thm 2.1, Lemma 2.2 (p. 555); Krause2010 Remark 5.1.2; BarthelHeardSanders2023Strat Defs 2.1, 2.3, Remark 2.4, Lemma 3.4, Def 3.8, Remark 3.9, Thm 4.1, Def 4.4, Def 9.1, Remarks 9.2, 9.3, Conjecture 11.5, Remarks 11.6, 11.11 (p. 45); BensonIyengarKrause2008 Notation 4.1, Lemma 4.3, Prop 4.5, Def 4.6, Cor 6.5 (p. 21), §8; BensonIyengarKrause2011 §4 (stratification), Example 4.6, §5 (p. 16), §7 (p. 19), (7.1), Thms 7.2, 7.3, Example 7.4 (p. 20); BarthelCastellanaHeardSanders2023 Def 2.2, Notation 2.3, Def 2.9, Notation 4.20, Def 4.23, Prop 4.25, Lemma 4.29, Def 5.5, Cor 5.10, Examples 8.15, 8.17; BarthelCastellanaHeardNaumannPol2025 Remark 2.6, Def 2.7 (p. 10), Def 2.9, Prop 2.10 (p. 11), Remark 2.20, Def 2.21, Example 2.22; AroneBarthelHeardSanders2025 Def 2.34, Prop 2.36; BurklundHahnLevySchlank2023 Theorem A. Apart from C04, each supports the statement as written. The setting of 8.1's canonical actions (compact unit, compact objects rigid) is that of BensonIyengarKrause2008 §8 (line 1188), so nothing is narrowed.
- For the layers no repair touched and outside the sample (2.2, 3.2, 6.3, 7.1, 8.3, 9.2), the first round's table rows carry computed values; the rows above recompute those a finding or correction touches.
- Headline statements of the Summary against the layers: comparison maps (3.2(i)–(iii)), central localization (4.1(iii)–(v)), localization at compact objects (5.3(ii), (iv), 6.3(i)), Balmer–Favi support (7.1(iii)–(iv)); the hypotheses agree.
- Downstream use: comparison map to a multi-graded ring (BalmerGallauer2025 Prop 13.4), 5 clauses: essentially small tt-category → 1.1, 2.1; family of invertible objects over ℤ × ℕ^N and its graded ring → 3.1; homogeneous spectrum for a commutative monoid → 0.1; the map and its continuity → 3.2(i)–(ii); preimage of a principal open → 3.2(ii).
- Downstream use: central localization at a multiplicative set of the multi-graded ring (BalmerGallauer2025 Construction 14.12), 3 clauses: Verdier quotient by the cones → 4.1(i); fractions with twisted denominators → 4.1(iv); the multiplicative set inside R•_φ → 4.1 through the generated central 2-ring (C01).
- Downstream use: "T is stratified" (BarthelHeardSanders2023Strat Def 4.4), 6 clauses: rigidly-compactly generated → 6.1; Spc(T^c) → 2.1 with 6.1(iii); weakly noetherian → 7.1; Supp → 7.1; localizing ⊗-ideals → 1.4; injectivity of Supp → 7.2.
- Downstream use: "the stable module category is stratified by H*(G, k)" (BensonIyengarKrause2011 Example 7.4), 5 clauses: rigidly-compactly generated tt-category → 6.1; Noetherian graded-commutative R with θ: R → End*(1) → 8.1; Γ_p → 8.1 with 5.3; minimality among localizing ⊗-ideals → 8.2; tensor local-global principle → 8.2 Remark.
- Downstream use: cohomological stratification (BarthelCastellanaHeardNaumannPol2025 Def 2.21), 3 clauses: Noetherian → 8.2; canonical action of End*(1) → 8.1 with θ = id; tensor stratification → 8.2.
- Wording: the definitions of 0.2(iv), 2.1 (local), 5.2, 6.2, 7.1 (weakly visible), 7.2, 8.1 (canonical action), 8.2 (Noetherian) and the route of 6.2(iii) set beside their sources. The closest are 0.2(iv) against DellAmbrogioStevenson2014 Notation 2.46 and 8.2(i) against BensonIyengarKrause2011 §5: each a list of conditions that can be written in one way only, at most 7 consecutive words shared.

Source independence: 16 passages compared with 9 sources, none shared beyond short forced definitions; largest share Balmer2010, 28 of 160 citations in the text; contents compared with Balmer2010 (§§1–7: basics, central ring and actions, graded rings and central localization, local categories, comparison maps, ringed spaces, surjectivity): independent, that material is spread over 0.1, 1.1, 1.2, 2.1, 3.1, 3.2, 4.1 and 4.2 in an order of the design's own, and §7 is left out.

Research link: The vocabulary is that of Balmer (2005, 2010), Balmer–Favi (2011), Benson–Iyengar–Krause (2008–2012), Barthel–Heard–Sanders (2023) and Barthel–Castellana–Heard–Naumann–Pol (2025), whose stratification theorems, and Balmer–Gallauer's (2025) spectrum of permutation modules, are stated in it; this rests on the sources read and on the README's Summary and "Not stated" list.

## Not verifiable

- HoveyPalmieriStrickland1997 (Thm 2.1.3(d), Thm 3.3.3, Appendix A.2): recorded as uncertified, no text; each use is doubled by a source that was read (BalmerFavi2011 Hypotheses 1.1 and Remark 2.16, BarthelCastellanaHeardNaumannPol2025 Def 2.7).
- The printed page of AroneBarthelHeardSanders2025 Def 2.32 to Prop 2.36: the statements were read, the page number could not be (see the question above).
- Vishik2024 and ClausenMathew2021 were not reopened this round; their sections are outside the sample and were read in the first round.
- Whether another package on the board also plans an addition to DGAInfinity Layer 5: no such package's text was available to me. If one does, the second to merge renumbers its addition and its citations.

## Source issues

- **Gap** in Balmer2010 at Proposition 4.2, printed p. 14: the source says primality of the ideal of ⊗-nilpotent objects merely reformulates "a ⊗ b = 0 forces a or b nilpotent"; it should be assumed that K ≠ 0, since for K = 0 the latter holds and the former fails; affects a stated result.

## For the human reviewers

- Licence: Balmer2010, BalmerFavi2011 and BalmerGallauer2025 are read from an author's page (`sources.toml`, licence class author-page) and cited as "author's version"; the manifest notes that the arXiv deposit of BalmerGallauer2025 is withdrawn. Numbering was not compared with the published versions.
- Not tested: HoveyPalmieriStrickland1997 has no text (`sources.toml`, status uncertified); its four locators are taken from the papers that cite it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "056fd52ef7d6adbd16f26c3ddc979889687be862", "job": "REV-DESIGN-TensorTriangularGeometryDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
