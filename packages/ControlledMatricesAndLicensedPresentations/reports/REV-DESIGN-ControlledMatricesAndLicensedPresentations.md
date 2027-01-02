<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/50476#issuecomment-8309886716 -->
Review (claude) of 4970ac6

Verdict: needs_changes

**Source independence:** 10 passages compared with 6 sources, none shared beyond five consecutive words of technical vocabulary; largest share OAI26lib, 15 of 28 distinct locators; contents compared with OAI26lib (its list of files under BSD/Log and BSD/SharedCat): independent (sections and files correspond many to many, and the order is the one the lines of needs force).

**Research link:** Layers 4 and 5 give a sharper form of Definitions 9.1–9.5 of OpenAI, *Synthetic arithmetic cohomology I* (2026, unrefereed), which that programme uses towards leading terms of L-functions of abelian varieties; Layers 1–3 are idempotent completions as in Weibel, *The K-book* (2013), II.7.3. Rests on the README's comparison section and on those texts, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for the OpenAI collection's library, whose 18 cited files I read at commit a2bbc6f (all named declarations present, no `sorry`, no axiom). Field: algebra, passes. Fit: the lowest rung stands directly on pinned Tau Ceti and Mathlib. Weibel, AMS GSM 145 (2013), verified from the text.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The supplier's sections are cited on the lines of needs without a section sign, so the supplier edge of 4.9 and 4.10 is not read

   An implementer, and the schedule built from the lines of needs, would take 4.9 and 4.10 to depend on nothing outside the pinned libraries and this roadmap, although both rest on the growth classes of GrowthBoundsAndRankEstimatesForDepthMatrices. The lines of needs of 4.9 (line 277) and 4.10 (line 307) and the Dependencies paragraph of Layer 4 (line 348) write `GrowthBoundsAndRankEstimatesForDepthMatrices 1.1, GrowthBoundsAndRankEstimatesForDepthMatrices 1.2, GrowthBoundsAndRankEstimatesForDepthMatrices 1.3`, and the Conventions bullet "Citations of other roadmaps" (line 33) announces this form. A bare `1.1` on such a line is an id of this roadmap's own, and this roadmap has sections 1.1, 1.2 and 1.3. I tested it: on the README as it stands the section check prints nothing about the supplier (`sections: 0 finding(s)`); on a copy in which only those three lines read `GrowthBoundsAndRankEstimatesForDepthMatrices §§1.1–1.3` it reads the citation and prints

       UNRESOLVED: TauCetiRoadmap/ControlledMatricesAndLicensedPresentations/README.md:277: GrowthBoundsAndRankEstimatesForDepthMatrices §1.1: no roadmap has that name
       UNRESOLVED: TauCetiRoadmap/ControlledMatricesAndLicensedPresentations/README.md:277: GrowthBoundsAndRankEstimatesForDepthMatrices §1.3: no roadmap has that name
       UNRESOLVED: TauCetiRoadmap/ControlledMatricesAndLicensedPresentations/README.md:307: GrowthBoundsAndRankEstimatesForDepthMatrices §1.1: no roadmap has that name
       UNRESOLVED: TauCetiRoadmap/ControlledMatricesAndLicensedPresentations/README.md:307: GrowthBoundsAndRankEstimatesForDepthMatrices §1.3: no roadmap has that name

   So the clean result of the present text is obtained by a form that hides the dependency, not by the dependency being satisfied.

   The smallest change: write `GrowthBoundsAndRankEstimatesForDepthMatrices §§1.1–1.3` on lines 277, 307 and 348 (the Scope and the supplier contracts already write it so), and delete or reword the Conventions bullet at line 33. The four lines above then appear, and they are true: the supplier is a design under review on the board, it is not on main, not in the merge order and not in an open pull request of the roadmap repository. That is settled by the order in which the two roadmaps are merged (the supplier first), not by rewriting the citation again; I record it for the human reviewers below. I read the supplier's design at its present head on the board and every section cited exists there and states what 4.9 and 4.10 use (see the citation rows under Verified sound).

**Summary.** The mathematics of the design is sound: I recomputed every statement, Check and example of the fifteen sections and found no false theorem, and every cited Mathlib and Tau Ceti declaration, every named declaration of the collection's library and every manuscript and textbook locator resolves. One finding blocks: the sections of the one supplier roadmap are written on the lines of needs without a section sign, so the tools that schedule from those lines read no supplier there at all. There are five small corrections and two format notes, none blocking.

Source independence: 10 passages compared with 6 sources, none shared beyond five consecutive words of technical vocabulary; largest share OAI26lib, 15 of 28 distinct locators; contents compared with OAI26lib (its list of files under BSD/Log and BSD/SharedCat): independent (sections and files correspond many to many, and the order is the one the lines of needs force).

Research link: Layers 4 and 5 give a sharper form of Definitions 9.1–9.5 of OpenAI, *Synthetic arithmetic cohomology I* (2026, unrefereed), which that programme uses towards leading terms of L-functions of abelian varieties; Layers 1–3 are idempotent completions as in Weibel, *The K-book* (2013), II.7.3. Rests on the README's comparison section and on those texts, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for the OpenAI collection's library, whose 18 cited files I read at commit a2bbc6f (all named declarations present, no `sorry`, no axiom). Field: algebra, passes. Fit: the lowest rung stands directly on pinned Tau Ceti and Mathlib. Weibel, AMS GSM 145 (2013), verified from the text.

## C01 — The Summary states the swap, associativity and unit isomorphisms under the single hypothesis that (C, D) multiplies into E

In the second headline (line 10) the sentence "The swap, associativity and unit comparisons are natural isomorphisms given by permutations of indices" follows a hypothesis on one triple (C, D, E) only. Under that hypothesis alone Y ⊠ X is not defined: 2.6(c) asks in addition that (D, C) multiplies into E for the swap, four multiplication conditions for the associativity, and compatibility of E with C or D along the identity for the units. A reader of the Summary alone would take the three isomorphisms to exist whenever ⊠ does. Add "whenever the products concerned are defined" or name the extra conditions in a clause.

## C02 — The first Check of 1.1 needs a nonempty index set

"Every m_i has at most one element is not closed under m + n" (line 53) fails for I empty: there is one shape family, the property holds of it vacuously, and it is closed under sums, so it is then the allowed property of a size control. Say "over a nonempty index set" or "over one index", as the two Checks after it do.

## C03 — The Check of 2.4 that T = 0 is a transform holds from C to itself, not between arbitrary C and D

With sh the identity (so J = I), T(a) = 0 ∈ M_S(m, n) is D-good only if m and n are D-allowed (line 133). Take I infinite, C with every shape family allowed and D with allowed the shape families of bounded cardinality (this contains 0 and 1 and is closed under sums): for unbounded m the zero family of M(m, m) is not D-good, so T = 0 is no transform from C to D. The Check is right for D = C; say so.

## C04 — 3.8(a) calls the whole compatibility with reindexing a deduction, although the collection's library has the case of columns reindexed by bijections

The filed text of §8(a) (board issue 50376) excepts reindexing of columns by bijections from the deduction, and the README's own locator for 3.8 names that declaration (reCol, which I found in Log/Entrywise.lean). By the Conventions a clause marked as a deduction is one the library does not declare, so line 236 says slightly less than is true. Write "apart from reindexing of columns by bijections, a deduction from Mathlib `Matrix.submatrix_map`".

## C05 — The later part and the consumer roadmaps are spoken of in the present tense, but none of them exists yet as a text

The Conventions (line 32: what ControlledMatricesAndLicensedPresentationsPartII "calls" the objects), the Downstream consumers (line 467: it "uses 1.2(d), 1.3(a), …") and the Scope (line 484: "which ControlledMatricesAndLicensedPresentationsPartII treats") describe a roadmap as if it could be opened. I looked for it and for the twelve other roadmaps named in the Summary and the consumers (LeadingTermsOfLFunctionsOfAbelianVarieties, ArithmeticModelsForRestriction, BettiAndKummerColumns, CoefficientSystemsAndLocalConditions and its Parts IV and V, MatrixSheavesAndScalarExtensionPartII, RankTestsAndFrameConditions, ProjectiveFramesAndHighTwistsPartII, IntegralDescentAndPrimeWindowsPartIV, LatticeRealizationsAndTheProductFormulaPartII, LegMotionsJetPairingsAndInvariantCoefficientsPartIV) on main, in the merge order, among the open pull requests and among the board's packages: none is there. The names are the filed ones and stay; say that these roadmaps are planned ("the planned ControlledMatricesAndLicensedPresentationsPartII is to treat …"), so that a reader does not search for a text.

## N01 — The plan lists as prerequisites two declarations the README calls nearest forms

`design/plan.json` gives target 2.4.b the prerequisite Mathlib `CategoryTheory.Idempotents.functorExtension₂` and target 2.6.c Tau Ceti `Matrix.reindex_finProdFinEquiv_kroneckerMap_swap`; the lines of needs of 2.4 and 2.6 do not list them, and the supplier contracts describe them as the nearest form and as special cases. Make the two agree.

## N02 — In 1.3(d) the free objects are named as objects of Q(C)

"F(n_X + n_Y) is a biproduct of F(n_X) and F(n_Y) and F(0) a zero object in Q(C)" (line 91): the objects of Q(C) are shape families, and F(m) is the object (m, 1) of P(C). "n_X + n_Y is a biproduct of n_X and n_Y, and 0 a zero object, in Q(C)" says what is meant.

## Verified sound

**Principles.** No route-specific shortcut, no re-planned roadmap, no copied passage, no algorithm; no Lean file at this stage, so no `sorry`'d data and no `set_option`. The layers are the filed ones and each is named by its mathematics; the README nowhere says it follows a source. `gaps` of the plan is empty and the README has no "must provide" line.

**Sources, sampled targets (all fifteen sections).** Each section's locator names files and declarations of OAI26lib. I opened the 18 files at commit a2bbc6f and looked up every declaration the fifteen locators name, by the last component of its name, in the file the locator gives (ControlDefs, Ideal, Category, Additive, Transform, Kronecker, Kronecker/KronBiAdd, Relabel, ControlRaw, RawOver, Entrywise, LogDefs, Basic, Support, VP, Virtual, VPTensor and SharedCat/BiAdd): all are present, and no file contains `sorry` or an axiom. I compared the defining structures with the README's definitions field by field: the size control and ideal (Bounds, Control: OAI26lib ControlDefs lines 73–96), idempotents modulo an ideal (Proj, lines 129–133), the Kronecker condition (Kronecker lines 78–84), transforms and reindexing (Transform lines 29–34, 126–129), permutation similarities (Relabel lines 30–32, 56–57), the entrywise relation (Entrywise lines 35–38), budgets, domination, bump and fitting (LogDefs lines 25–57), matrix functions, closed sets and completeness (lines 64–85, 112–116), tame structures with rules (i)–(v) (lines 87–103), good families (lines 119–124), local nets (Support lines 15–18), licensed families with (L1)–(L4) (VP lines 99–111) and the size control of 4.10(d) (Virtual lines 36–59). They agree; the universe parameter w of Layers 4 and 5 is the README's widening of the library's lowest universe, as it says.

The comparison section: OAI26SAC1 Definitions 9.1 and 9.2 (lines 2711–2733, printed p. 54, running onto p. 55), 9.3–9.5 (lines 2734–2768, p. 55), the remark after 9.3 on subadditivity, composition and faithfulness (lines 2742–2744), Lemma 10.6 (line 2911, p. 58); OAI26SAC2 Definition 8.12 (line 2283, p. 46), Corollary 8.13 (line 2296, p. 47), Definition 8.14 (lines 2339–2346, pp. 47–48); OAI26SAC3 Definition 7.8 (line 1740, pp. 37–38). Claims (a)–(f) agree with these texts. weibel-kbook-I 2.1.2 (lines 345–360, pp. 7–8) and weibel-kbook-II 7.3 (lines 2817–2832, p. 62) and Example 7.3.1 (lines 2835–2839, p. 63) support what 1.2(a) and 3.7(a) cite them for. The author flagged no locator as unverified.

**Library names at the pins.** All 21 Tau Ceti declarations resolve in the files the supplier contracts name, with the namespaces written (`TauCeti.MorphismIdeal` Basic.lean 89, `TauCeti.MorphismIdeal.Quotient` 230, `quotientFunctor_map_eq_zero_iff` 258; `TauCeti.MorphismIdeal.map₂` Bifunctor.lean 70 with hypotheses h₁, h₂, `map₂_unique` 149; `Matrix.mul_kronecker_mul_of_commute` Kronecker/Basic.lean 116 over `NonUnitalSemiring`, `Matrix.map_kronecker` 108; `Matrix.IdempotentEquivalent` Idempotent/Basic.lean 202, `IsIdempotentElem.matrix_map` 106; `CategoryTheory.Mat_.singleObjHomEquiv` Preadditive/Mat.lean 1093; `Karoubi.homOfMatrix` and `nonempty_iso_iff_idempotentEquivalent` MatSingleObj.lean 70, 87; `TauCeti.ModCat.nonempty_projEquivKaroubiMat` Proj.lean 403; `TauCeti.FiniteProjectiveRight` KZero/Defs.lean 32, `exists_biprod_iso_free` Free.lean 122; `TauCeti.FiniteProjectiveModules.extendScalarsOfIdempotentIso` KZero/Idempotent.lean 252; `additive_of_flip_obj`, `additive_flip_obj`, `TauCeti.hasFiniteBiproducts_of_hasBinaryBiproducts`, the two `reindex_finProdFinEquiv` lemmas). The Mathlib names of the supplier contracts (some 75) all resolve in the files named there; `AddGroupNorm.toNormedAddCommGroup` is the additive form generated from `GroupNorm.toNormedCommGroup` (Analysis/Normed/Group/Defs.lean 495), as the README says. `Matrix.mul_submatrix_one` and `Matrix.one_submatrix_mul` take an equivalence on one side and an arbitrary map on the other, which is what the selection identities of 1.3(c) need for non-injective φ. Tau Ceti's header of ModCat/Basic.lean confirms that modules over the one-object category of R are right R-modules.

**Adversarial pass.** Values are mine.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, arrows | a = (1, 0)ᵀ, b = (0, 1) over ℤ | b·a = (0); a·b = [[0, 1], [0, 0]] | rows at the target | none |
| Conventions, ⊗ | (i) ⊗ (j), (j) ⊗ (i) in ℍ | (ij) = (k); (ji) = (−k) | left factor on the left | none |
| 1.1(a), Check 1 | I = ∅; I one point | I = ∅: one shape family, closed under +; one point: 1 + 1 has 2 elements | false for I = ∅ | C02 |
| 1.1(b) | C₂ on ℤ; zero ideal; non-allowed shapes | 3 − 1 = 2 ∈ C₂; a − a = 0 ∈ C only for allowed shapes | reflexive only on allowed shapes, as stated | none |
| 1.2(a), (c) (headline 1) | (1, (3)), (1, (2)) mod C₂; F(0) | 9 − 3 = 6; [3] = [1]; 4 − 2 = 2, [2] = 0; End F(0) = {empty matrix} | X ≅ F(1), X′ zero; e·e = e would lose X | none |
| 1.2(b) | envelope object (m, [a]); Karoubi arrows | preimage (m, a); e_Y·a·e_X ≡ a ⇔ a·e_X ≡ a ≡ e_Y·a | equivalence, surjective on objects | none |
| 1.3(b) | F(2) over ℚ, f = [[1, 1], [0, 0]] | f² = f; (1 − f)² = [[0, −1], [0, 1]] = 1 − f | splits through (2, f) | none |
| 1.3(c) | φ : {1} → {1, 2} injective; φ constant {1, 2} → {∗} | i = (1, 0)ᵀ, p·i = (1), E = diag(1, 0); constant: p·i = [[1, 1], [1, 1]] | injectivity needed and sufficient | none |
| 1.3(d) | (1, (1)) ⊕ (1, (0)) | diag(1, 0); E + E′ = e, E·E′ = 0 | biproduct | N02 |
| Layer 1 example | [[3, 1], [0, 2]] | square [[9, 5], [0, 4]]; difference [[6, 4], [0, 2]] | idempotent mod 2 | none |
| 2.4(a), Check | T = 0; D with bounded shapes only | 0 ∈ M(m, m) not D-good for unbounded m | transform only when C-allowed shapes are D-allowed | C03 |
| 2.4(b) | semifunctor F, arrow a : (X, e) → (Y, f) | F(f)F(a)F(e) = F(f·a·e) = F(a); F(e) is the identity of (FX, F(e)) | functor on envelopes | none |
| 2.4(c) | f(∗) = 2; g : K → J | g*(f*a)_k = a_(f(g(k))) | contravariant, strict | none |
| 2.5(a) | a = d = (1), b = (i), c = (j); Tau Ceti with A = a, B = c, C = b, D = d | (i)(j) = (k) against (j) ⊗ (i) = (−k) | commutation needed; same equation as Tau Ceti's | none |
| 2.5(c) (headline 2) | hypotheses of `map₂`; 1 ⊗ 1 | F(a, 1), F(1, b) ∈ 𝔠 ⇔ filed hypothesis via F(a, b) = F(a, 1)∘F(1, b); 1 ⊗ 1 = 1 | descent applies; m·m′ allowed | none |
| 2.5(d) | 1 × 1 integers | (2) ⊗ (2) = (4) ≠ (2) | biadditive, not additive on the product | none |
| 2.6(a) | X = (2, diag(1, 0)), Y = (2, diag(0, 1)), r the transposition | (e_Y·P_r)(x, y) = e_Y(x, r y) = (P_r·e_X)(x, y); = [[0, 0], [1, 0]] | represents h_r | none |
| 2.6(b) | u∘e = f∘u; square | (e∘u⁻¹)(u∘e) = e; (u∘e)(e∘u⁻¹) = f; both sides of the square = v∘a | isomorphism, square criterion | none |
| 2.6(c), pentagon | swap under (C, D) → E only; index bijection | Y ⊠ X undefined without (D, C) → E; both composites are h of (((x, y), z), w) ↦ (x, (y, (z, w))) | true as stated in 2.6(c); Summary abbreviates | C01 |
| 2.6 Check 2 | e = [[1, 1], [0, 0]], e′ = [[1, 0], [1, 0]] | e′² = e′; transposed e = [[0, 0], [1, 1]] ≠ e′ | isomorphic, not permutation similar | none |
| 3.7(a) | (2, diag(1, 0)) in Idem(ℤ); ℍ | x = (1, 0)ᵀ, y = (1, 0): x·y = diag(1, 0), y·x = (1); (v·i)·j = v·k, j·(i·v) = −k·v | X ≅ F(1); right modules | none |
| 3.7(b) | (2, [[1, 1/2], [0, 0]]) over ℚ, S = ℤ | idempotent; x = (1, 0)ᵀ, y = (1, 1/2) give x·y = e, y·x = (1) | support is not isomorphism invariant | none |
| 3.7(c), (d) | ℤ → 𝔽₂; ℝ[i], ℝ[j] | (2) ↦ 0; ji = −ij | faithfulness needs injectivity; no U | none |
| 3.8(b) | φ : ℤ → 𝔽₂, X′ = (1, (0)); f = (3) | (1)·(0) = (0) ≠ (1); (3) ↦ (1) only | hypothesis on identities needed; uniqueness | C04 (status only) |
| 4.9(a), (b) | v = −2, T = 3, j = 4 | u_b = 9; bump: v = 6, u = 3·7 = 21 = 9 + 3·4 | formula for the bump holds | none |
| 4.9(a) domination | (i, 0), (i, i); (0, 0), (0, i) on ℕ | ratios max(1, i) and ≤ 1, polynomial in i; unbounded against v = 0 in both directions | mutually dominated; incomparable | none |
| 4.9(c) | b ≤ b′ | u_b = (sc T/sc T′)(1 + \|v\|)·sc T′ ≤ P(u_b′)·u_b′ | polynomial in u_b′ | none |
| 4.9(d) | sizes 2^(2^i), T′_i = 2^i | ℓ/sc = 1.0986 at i = 0, → log 2 | fits (v, T′), not (v, 0) | none |
| 4.10(a), Check 1 | moderate size at scale T on ℤ | (iv) is the supplier's §1.3(a) with #J moderate at scale T; (v) its §1.3(b) with #J polynomial | a tame structure | none |
| 4.10(b) | zero extension; A ⊆ I | n_i a point on A, empty off A; card ≤ 1; (b∣A)∘(bijection) = b∘pr₁ | rule (iv) applies | none |
| 4.10(d) | allowed = fits | 0, 1 constant; sums by 4.9(d); entries of products in S_i as finite sums | a size control | none |
| 4.11(a) | rank; min(1, rank); zero ring | x = diag(1, 0), y = diag(0, 1): ν(x + y) = 1 ≤ 2, ν(x·y) = 0; ν(diag(1, 1)) = 1 ≠ 2; 0 = 1 in the zero ring | axioms hold; not block additive; none on the zero ring | none |
| 4.11(a) inner rank | A = B·C, k inner indices; k = 0 | each B_t·(1)·C_t has value ≤ 1; k = 0 gives A = 0, value 0 | ν(A) ≤ k | none |
| 4.11(c) | moderate structure on ℤ, rank over ℚ | increments < 1 for j ≥ 1 vanish; b⁺∘(i ↦ (i, 1)) has v = \|v_i\| + 1 ≤ b | complete | none |
| 4.11(d) | s = ∅ | ∅ ∩ t = ∅ for every t | R_∅ central in R_A | none |
| 5.12(a)–(c) | F(1) over ℚ, ι = (1, 1)ᵀ, π = (1, 0) | π·ι = (1); e_β = [[1, 0], [1, 0]]; e_β·ι = ι, π·e_β = π; mat_(τ,β)(1) = (1, 1)ᵀ | dual basis; u_β, v_β mutually inverse | none |
| 5.13(a)–(d) | I = ∅; pullback (L1) | every Lic(r, c) is forced to hold the empty family by (L1) and (L4); α∘r ∈ Lic_X(r, c) | one object, one arrow; r*X is an object | none |
| 5.14 (headline 3) | size controls with the stated good families | 0 ∈ M(m, m) good ⇔ m fits b, so "allowed" is forced to be "fits" | C is determined; Φ well defined | none |
| 5.15 (headline 4) | β ⊗ β on F(1) ⊠ F(1); ℝ[i], ℝ[j] | (π ⊗ π)(ι ⊗ ι) = (1); (i) ⊗ (j) = (k) against (j)(i) = (−k) | dual basis; commuting supports needed | none |
| Layer 5 example | [[1, 2^i], [0, 0]] | idempotent for every i; Kronecker entries 0, 1, 2^i, 4^i | object of V(L, b, S) | none |

**Duplication audit.** By object, in the pinned libraries: no semifunctor and no biadditive-functor interface in Mathlib or Tau Ceti; Tau Ceti's files on idempotent completions (corners of endomorphism rings, functor extension for functors, sums of orthogonal split idempotents, biproducts in the envelope) do not state the corner description for two retracts, the uniqueness of splittings, the intertwining isomorphisms or the extension of a bifunctor, so these stay as the general statements the README lists. What the libraries have is cited and not restated: the mixed product (2.5(a)), descent to quotients (2.5(c)), matrices as the envelope and projective modules (3.7(a)), equivalence of idempotents, extension of scalars (3.7(c)). Across roadmaps: NoncommutativeFlatness owns `proj C ≌ Karoubi (Mat_ C)` (its Layer 0), AlgebraicKTheory §0.4 equivalence of idempotent matrices and the comparison with images; 3.7(a) cites the Tau Ceti declarations that realise both and the Scope names AlgebraicKTheory §0.4. ContinuousRankLatticesAndFiltrations compares with Sylvester rank functions of submodule systems, a different object from the matrix functions of 4.11. The supplier's tame systems (its §1.6) are category-level at one parameter, and its own Scope says ring-level tame structures are not treated there. The overlap report lists no other pull request changing this roadmap and no dropped id.

Overlap check: read NoncommutativeFlatness, TemperleyLieb, ArtinAlgebras (under RepresentationTheory), AbelianDualityAndLifting; shared objects: the equivalence of finitely generated projectives with the envelope of matrices, owner NoncommutativeFlatness (cited here through Tau Ceti); ideals of preadditive categories, owner Tau Ceti `TauCeti.MorphismIdeal` (used by ArtinAlgebras and here); nothing else shared.

**Supplier-order audit.** The dependency check:

    candidate: ControlledMatricesAndLicensedPresentations is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
    depcheck: 158 roadmaps, 1110 edges, 0 problem(s)

The section check:

    sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. Both results leave out the one supplier, for the reason of R01. The citations of the supplier, resolved against its design at its present head on the board:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | GrowthBoundsAndRankEstimatesForDepthMatrices Conventions | yes | yes: ℓ, sc, natural cardinality | |
| 4.9 | GrowthBoundsAndRankEstimatesForDepthMatrices §1.1 | yes | yes: allowances, the four classes, rules (b)(ii), (iv), (v) | |
| 4.9 | GrowthBoundsAndRankEstimatesForDepthMatrices §1.2 | yes | yes: moderate size at a scale, (b) closure, (c) change of parameter and scale | (c) asks one scale ratio; domination gives both |
| 4.9 | GrowthBoundsAndRankEstimatesForDepthMatrices §1.3 | yes | yes: (a) sums over fibres at scale T, (d) finite covers | |
| 4.10 | GrowthBoundsAndRankEstimatesForDepthMatrices §§1.1–1.3 | yes | yes; §1.3(b) (products, #J polynomial) is used by a Check only | |
| Scope | GrowthBoundsAndRankEstimatesForDepthMatrices §1.6 | yes | yes: tame systems on a category at one parameter | |
| Scope | AlgebraicKTheory §0.4 | yes, on main | yes: rectangular equivalence and images as right modules | |

Every section has a line of needs; own ids on them are signed; no forward pointer or remark stands in one. The run of layers is forced by those lines except the place of 4.9, which the README says could stand first.

**Completeness.** Every statement has its hypotheses in its sentence and a locator; every layer ends with Examples and Dependencies; every Check is true except as C02 and C03 say, and each tests something (each names the wrong variant it excludes). No backticked name is presented as this roadmap's own; the README says so of the library's names in the Conventions. No pull-request number, date, machine path or HTML anchor in the README; no LaTeX delimiters. Elaboration: not available (this lane does not elaborate); the design has no Lean file, so the headline and padding checks on `Suggested.lean` do not apply at this stage.

**Headline theorems.** Four, from the Summary: idempotents modulo an ideal (1.2(b), 1.3(b), (d)); external products (2.5(c), 2.6(c)); licensed families as idempotents modulo zero (5.14); tensor products over commuting supports (5.15(b), (c)). Each is a statement of the layers with the same hypotheses, C01 apart.

Downstream use: the equivalence P(C(L, b, S)) ≃ V(L, b, S) (filed Scope), 9 clauses: ring R → Conventions; tame structure L → 4.10(a); budget b → 4.9(a); subrings S_i → Mathlib `Subring`; fitting and goodness → 4.9(a), 4.10(c), resting on the supplier's §§1.1–1.3 (a design on the board, not on main); size control and zero ideal → 4.10(d), 1.1(a); P(C) → 1.2(a); licensed families and V → 5.12(a), 5.13(a), (b); Φ and the equivalence → 5.14(a), (b).

Downstream use: the external product ⊠ : P(C) × P(D) → P(E) (filed Scope), 6 clauses: family of rings and size controls → 1.1(a); ideals → 1.1(a) with Tau Ceti `TauCeti.MorphismIdeal`; multiplies into → 2.5(b); Kronecker product and mixed product → Mathlib `Matrix.kronecker`, Tau Ceti `Matrix.mul_kronecker_mul_of_commute`; descent → Tau Ceti `TauCeti.MorphismIdeal.map₂`; functor, additive in each variable → 2.5(c), (d).

Downstream use: the tensor product V(L, b, S) × V(L, b, T) → V(L, b, U) (filed "Why it matters"), 5 clauses: commuting inside U → 3.7(d); the two categories → 5.13(b); product of dual bases → 5.15(a); functor → 5.15(b); compatibility with pullback → 5.13(c), 5.15(c).

The Summary opens with the end goal and the roadmaps through which it is reached, as filed.

Filed text: 16 sections compared (§§1–16 of board issue 50376, with its Scope, conventions and "Why it matters"); departures: none. §5(a) and the quotient half of §5(c) are carried as citations of Tau Ceti (`Matrix.mul_kronecker_mul_of_commute`, which is stated over non-unital semirings; `TauCeti.MorphismIdeal.map₂`, whose two hypotheses are equivalent to the filed one); the filed citations of the supplier's §§1–3 follow that text to the ids 1.1–1.3 its design gives those sections; statuses are as filed, C04 apart.

## Not verifiable

- Elaboration: this lane does not elaborate, and a design has no `Suggested.lean`.
- ControlledMatricesAndLicensedPresentationsPartII and the other named consumers: no text of them exists where I could read (main, the merge order, the open pull requests, the board's packages), so the clauses the README says Part II uses, and the names it is said to give the objects, could not be checked.
- The supplier's section numbers: read from a design still under review on the board; they can change before it is accepted.
- Ownership against the open pull requests was checked through the search of their READMEs for the objects (semifunctors, dual bases, Karoubi envelopes, inner rank, biadditive functors) and by reading the four closest roadmaps, not by reading every open roadmap.

Automatic checks set aside as false positives: the citation resolver's lead that no roadmap GrowthBoundsAndRankEstimatesForDepthMatrices exists (it exists as a design on the board; see R01 for what is true of it).

## Source issues

- none

## For the human reviewers

- **Order.** The only supplier roadmap, GrowthBoundsAndRankEstimatesForDepthMatrices, is a design under review on the board: not on main, not in the merge order. This roadmap cannot be placed or merged before it (README lines 277, 307, 348, 520).
- **Scope.** Two clauses of the headlines are the design's own deductions and have no declaration in the collection's library: the equivalence of P(C) with Mathlib's Karoubi envelope (1.2(b)) and the pentagon (2.6(c)); the README says so in its Conventions.
- **Licence.** The collection's repository is under the Apache License 2.0 with the copyright owner left unfilled (as the filed text reports); the README names its declarations in plain type and copies none.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4970ac62566820d4a319b8316e6cfd068ebfc8af", "job": "REV-DESIGN-ControlledMatricesAndLicensedPresentations", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
