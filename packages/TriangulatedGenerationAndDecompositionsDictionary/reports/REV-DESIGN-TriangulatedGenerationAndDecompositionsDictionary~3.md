<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36198#issuecomment-7778237643 -->
Review (claude) of 4c25975

Verdict: needs_changes

**Source independence:** 6 passages compared with 5 sources this round (FarguesScholze2021 Props VII.7.2–VII.7.3 with the proof, Neeman2026 Reminder 0.12(xii) and Lemma 0.13, Neeman2017 Thm 2.1, Kuznetsov2008 Defs 3.1–3.4 with Remark 3.3, AiharaIyama2012 Example 2.5), besides the 12 with 9 sources of round 2; none shared beyond what a statement's hypotheses force; largest share Kuznetsov2014, 11 of 83 source citations (the count of round 2 plus the two Fargues–Scholze locators added since); contents compared with Kuznetsov2014 in round 2: independent (its reminder §1.1 and its §3 fall in Layers 2, 3 and 5 among nine layers ordered by their Needs lines).

**Research link:** The notions are those of Kuznetsov–Shinder 2025 (Kuznetsov components, crepant categorical resolutions), Krah 2024 and Gorchinskiy–Orlov 2013 (phantoms), Neeman 2026 (approximability), Fargues–Scholze 2021 (infinite decompositions), Dimitrov–Haiden–Katzarkov–Kontsevich 2014 (entropy) and Ganatra–Pardon–Shende 2024 (generation); rests on the README's sources, read in rounds 2 and 3.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The Witness of the Hom-finiteness convention says D^b(coh X) of a projective scheme over k is Hom-finite, which is false without smoothness, and its own non-example refutes it

   A reader who takes the Witness at its word will apply 3.1(iii), and the headline on exceptional collections, to `D^b(coh X)` of a singular projective variety, where the hypothesis fails; the design itself knows this, since the Remark of 3.2 and the del Pezzo Example of Layer 3 take care to ask only for a right admissible hull in that case.

   The convention (Conventions, "Hom-finiteness", line 120) defines T to be Hom-finite when `⊕ₘ Hom(X, Σᵐ Y)` is finite-dimensional, the sum over all m. Its Witness reads: "`D^b(coh X)` of a projective scheme over k is Hom-finite; `D^b(mod k[ε])` is not, since `Hom(k, Σᵐ k) = k` for every m ≥ 0". But `Spec k[ε]` is finite over `Spec k`, hence a projective scheme over k, and `D^b(coh Spec k[ε]) = D^b(mod k[ε])`. So the two halves of the sentence contradict each other on this instance. The same happens on any singular projective variety: at a singular point p, `Ext^m(k(p), k(p)) ≠ 0` for all m ≥ 0, each group finite-dimensional and the sum infinite.

   The smallest change: "`D^b(coh X)` of a smooth projective scheme over k is Hom-finite" (there Ext groups between coherent sheaves are finite-dimensional and vanish above `dim X`, and bounded complexes have finitely many cohomology sheaves). Tested on the refuting instance: `Spec k[ε]` is not smooth over k, so the repaired sentence no longer covers it, and the second half stands as the non-example. No statement of Layer 3 changes: 3.1(iii) and (vi) assume Hom-finiteness as a hypothesis, and 3.2 already treats the singular case by its own hypothesis. The plan carries no copy of the sentence.

**Summary.** The one finding, the small correction and the format note of round 2 are repaired, and the repairs hold when recomputed, including the two places (1.1(iv) and 1.2(i)) to which the author extended the format note. One finding remains, in a sentence no repair touched: the Witness of the Hom-finiteness convention says that `D^b(coh X)` is Hom-finite for every projective scheme over a field, and this fails for `Spec k[ε]`, which the same sentence gives as its non-example. It is a two-word repair. There are no small corrections and no format notes.

## The repairs of round 2

| round 2 | state | the repaired passage |
| --- | --- | --- |
| F01, second Check of 2.3 | repaired | "If s₂ precedes s₁, the data are C = ⟨ker r_U, l(C_U)⟩, which always exists by 2.2(ii). If s₁ precedes s₂, they are C = ⟨l(C_U), ^⊥l(C_U)⟩, which exists exactly when l(C_U) is also left admissible" (line 427), with the negative-control Check on the quiver 1 → 2 (line 435); the plan's test of the same name says the same |
| C01, Scope bullet on TiltingTheory | repaired | "6.1 recalls the definition of a tilting object of a triangulated category only to state 6.1(ii), and develops no theory of tilting objects: such a theory is outside this roadmap and belongs with TiltingTheory" (line 1081) |
| N01, octahedral axiom in 4.1 | repaired | "Prove, with the octahedral axiom for (i):" (line 591); extended by the author to 1.1(iv), "With the octahedral axiom, for nonempty 𝒢" (line 179), and 1.2(i), "For nonempty 𝒢, and with the octahedral axiom" (line 227) |
| question on the order of the strata | answered | the order stays free; the Check now says what each order gives |

The repaired patterns were looked for in the rest of the text. No other passage identifies two-strata data with one decomposition (the Layer 2 Example only asserts that `⟨ker r_U, l(C(U))⟩` exists, which is 2.2(ii)). The remaining "Prove:" sections without the axiom (2.3, 5.1, 6.1, 7.1, 7.2, 7.3, 9.1) were reread: 7.1(i) uses closure of Coprod(A) under extensions and Σ only, 6.1(ii) gets `thick = T` from fullness directly, and the others compose no triangles.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Hom-finiteness Witness | `X = Spec k[ε]`; a nodal curve at its node; X smooth projective | `D^b(coh X) = D^b(mod k[ε])`, `⊕ₘ Hom(k, Σᵐ k)` infinite-dimensional; `Ext^m(k(p), k(p)) ≠ 0` for all m ≥ 0; Ext vanishes above `dim X` | fails as stated | R01 |
| 2.3 second Check, s₂ first | `C_U = 0`; `r_U = id`; general l | `⟨C, 0⟩` with `ker r_U = C`; `⟨0, C⟩`; `Hom(Σᵐ l c, Y) = Hom(Σᵐ c, r_U Y)`, so `l(C_U)^⊥ = ker r_U`, and `l r_U` is right adjoint to the inclusion (counit `l r_U Y → Y`, `r_U` of its cone is 0 since `r_U l ≅ id`) | holds | none |
| 2.3 second Check, s₁ first, and the Fargues–Scholze form | proof of Prop VII.7.3 (FarguesScholze2021 lines 10590–10604), Prop VII.7.2 (line 10563), Prop VII.3.1(iii) (line 9980) | the two subcategories there are `j_♮ D_lis(V)` and the image of the left adjoint L of `i^(b*)`; `Hom(L a, j_♮ M) = Hom(a, i^(b*) j_♮ M) = 0`; in the order of the Conventions (`Hom(A₂, A₁) = 0`) the image is second, `l(C_U) = j_♮ D_lis(V)` first | holds | none |
| 2.3 negative control | quiver 1 → 2, `C = D(A)`; `S₁ = (k → 0)` | `Hom(N ⊗ P₁, Σᵐ N′ ⊗ P₂) = Hom(N, Σᵐ (N′ ⊗ P₂)₁) = 0`; cone of `M₁ ⊗ P₁ → M` has vertex-1 part 0, so is `N′ ⊗ P₂`; `r_U(S₁) = (S₁)₂ = 0`; `N ⊗ P₁` has vertex values (N, N), `S₁` has (k, 0) | holds | none |
| 2.3(i) | i, j with s in both, k ≥ i, j | `l_(ik)` and `l_(jk)` are fully faithful and onto `C_(k,s)`, so `C_(i,s) ≃ C_(k,s) ≃ C_(j,s)` | holds | none |
| 4.1(i), (ii) | `A = tri⟨P₂⟩` in the quiver example; `A = 0`; `Y = Spec k` | `K₀(T) = ℤ² = K₀(A) ⊕ K₀(^⊥A)` with `K₀(A) = ℤ`, not a phantom; excluded by the nonzero object; `thick⟨a ⊗ V⟩ = A` as A is thick | holds | none |
| 1.1(iii), (iv) | `m = 0`; X at level a, Y at level b; `𝒢 = ∅` | `{0} ⋆ P` is the isomorphism closure of P; an extension lies at level `a + b` with shifts in `[−max, max] ⊆ [−(a+b), a+b]`; every level of ∅ is the zero objects, as is `thick⟨∅⟩` | holds; Neeman2026 Lemma 0.13 uses this union in its proof (line 395) | none |
| 1.1(i) | Mathlib definition; `𝒢 = ∅` | `IsStrongTriangulatedGenerator := ∃ n, P.triangEnvelopeIter n = ⊤`, `triangEnvelope := ⨆ n, P.triangEnvelopeIter n`; a summand X of a, Y of b and a triangle `X → Z → Y` give `a → Z ⊕ X′ ⊕ Y′ → b`, so summand closures move outward with no additivity assumed; the empty class has no retracts, the zero objects are missing | holds | none |
| 1.1(v) | `𝒢[−∞, B]` | equals `{Σʲ g : j ≥ −B}`, closed under Σ, so the swindle of 7.1(i) applies; Neeman2026 Reminder 0.12(xii) says the same (line 377) | holds | none |
| 1.2, Rouquier dimension of `D^b(mod k[ε])` | `X_n`, n ≥ 2; `0 → εX → X → X/εX → 0` | cohomology of `X_n` is k in the two end degrees (kernel of ε at one end, cokernel at the other, exact between); a proper summand has one-dimensional cohomology in one degree, so is a shift of k, not perfect; both ends of the sequence are killed by ε | dimension 1 | none |
| 1.2 Remark | Neeman2017 Thm 2.1 (line 1138) | quasi-compact, separated, affines of finite global dimension, `D_qc(X) = Coprod_n(G(−∞, ∞))` with G perfect | agrees | none |
| Conventions, extension product order | `P₁ ∈ {P₂} ⋆ {S₁}`; `{S₁} ⋆ {P₂}` | `0 → P₂ → P₁ → S₁ → 0`; a map `S₁ → P₁` has `f₁ = 0` by commutation with the identity arrow, so the triangle `S₁ → P₁ → P₂` would give `P₂ ≅ P₁ ⊕ ΣS₁` | holds | none |
| Conventions, orthogonals; Mathlib | `A = {Σⁿ R : n ≥ 0}` | `Hom(Σⁿ R, Y) = H^(−n)(Y)`, zero for n ≥ 0 iff `Y ∈ D^(≥1)`; Mathlib `rightOrthogonal Y := ∀ X (f : X ⟶ Y), P X → f = 0`, no shifts | holds | none |
| 2.1, order, (i), (iii) | quiver 1 → 2; n = 2 | `Hom(P₁, Σᵐ P₂) = (P₂)₁ = 0`, `Hom(P₂, P₁) = (P₁)₂ = k`; connecting map of `a_i → X → a_j`, i < j, lies in `Hom(A_j, ΣA_i) = 0`; `A₁ = A₂^⊥`, `A₂ = ^⊥A₁` | holds | none |
| 2.2(i), (ii), negative control | `X ∈ ^⊥(A^⊥)`; `Perf(ℤ)` in `D(ℤ)` | `a ≅ X ⊕ Σ⁻¹b`, the projection lies in `Hom(A, A^⊥) = 0`, so `b = 0`; `Perf(ℤ)^⊥ = 0`, so a triangle would make `⊕_ℕ ℤ` perfect | holds | none |
| 3.1(iv), (v), (vi) | full collection; extension F | objects reached by finitely many cones from countably many shifts; `F ∈ ^⊥T = 0` contradicts `F ≠ 0`; `ℤ^(n+1)` a summand of a group of rank n | holds | none |
| 3.1 Checks | `ℙⁿ`; ℍ over ℝ; `k[ε]` | `H^m(O(j − i)) = 0` for all m when `−n ≤ j − i ≤ −1`; `End_ℍ(ℍ) = ℍᵒᵖ`; `End(k[ε]) = k[ε]` has the nilpotent ε | hold | none |
| 3.2 Checks, (iii) | `(P₂)`; `(P₁)`; empty | `{M : M₂ acyclic} = tri⟨S₁⟩`; `{M : M₁ acyclic} = tri⟨P₂⟩`; `Ku = T` | hold | none |
| 5.1(i), (ii), Checks | `D̃ = 0`; proper p with `Rp_*O = O` | `F ≅ π_*π*F = 0`; `Rp_*Lp*F ≅ F ⊗ Rp_*O ≅ F` for perfect F; Kuznetsov2008 Defs 3.2, 3.4 (lines 422–445) have the same adjunctions and the unit condition | holds | none |
| 6.1(ii), Checks | `P₂ ⊕ ΣP₁`; `A ⊕ ΣA` | `Hom(ΣP₁, ΣP₂) = Hom(P₁, P₂) = 0`, `Hom(P₂, Σ⁻¹ΣP₁) = k`; `Hom(ΣA, Σ¹A) = A` | hold | none |
| 7.1(i)–(iii) | swindle; `A = {0}`; `D(R)` | cone of `W → X ⊕ W` is X; `Hom(Σa, Y) = 0` gives `Σ⁻¹Y ∈ A^⊥`; t-structure `(0, T)`; `le 0 ⊆ le 1` from closure under Σ | holds | none |
| 7.2, `D(R)` | `A = 1` | `Hom(Σ⁻¹R, F) = H¹(F) = 0`; a free P onto `H⁰(F)` leaves a cone in `D^(≤−1)`; P lies in `Add(R)`, level 1 | holds; Facts 0.27 (line 533) is the Remark's source | none |
| 8.1(ii), (iii) | both factors finite; `a_N = −∞` for one N | towers concatenate with sums multiplied; `a_(N+M) ≤ a_N + a_M` with `a_M < ∞` gives `−∞` from N on, limit `−∞` | holds | none |
| 8.1 Checks | `D^b(k)`; stable category of `k[ε]` | each cone `Σⁿ k` adds one dimension in degree −n, so `δ_t(k, E) = Σ dim Hⁿ(E) e^(−nt)`; `Σk ≅ k` gives `δ_t(k, k) ≤ inf_n e^(nt) = 0` for t ≠ 0 | hold | none |
| 9.1 Check | `{k ⊕ Σk}` | Euler characteristic 0 on everything built, 1 on k | holds | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.3 (both Checks) | EnhancedDerivedSheaves §E1.3 | yes (main) | yes | "The enhanced derived category", heading opened this round |
| 2.3 | EnhancedDerivedSheaves §§E0.4, E0.5, E0.7, E5:presentability.2 | yes (main) | yes | headings opened this round |
| 2.3 | MotivicHomotopyAndCobordismDictionary §6.5(ii) | yes (open head) | yes | "Triangulated homotopy categories and generated t-structures" |
| 2.3, by 2.2(ii) | TensorTriangularGeometryDictionary §5.2 | yes (open head) | yes | §5.2(ii) read this round: the triangle form and the right adjoint |
| 2.3 Remark | VStackSheavesAndLisseCategories §VS4.3 | yes (main) | yes | heading opened this round |
| 4.1 | DGAInfinity §§5.4, 8.1 | yes (main) | yes | §8.1's text includes the Hochschild chain complex and `HH_*` of DG and A∞ categories |
| 4.1 | EnhancedDerivedSheaves §E1.3 | yes (main) | yes | as above |
| 4.1 | SchemeAndStackFoundations §2.18 | yes (main) | yes | "Derived categories of quasi-coherent complexes" |
| Scope bullet | TiltingTheory §T2.1 | yes (main) | yes | "Tilting and cotilting modules", classical tilting modules |

Dependency check output:

```
candidate: TriangulatedGenerationAndDecompositionsDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
depcheck: 37 roadmaps, 146 edges, 0 problem(s)
```

No UPWARD or CYCLE line. No supplier addition and no gap: the plan's list of gaps is empty. No open pull request changes this roadmap or drops an id it cites, and it cites no id that only an open revision defines.

Overlap check: read RealizationAndSimpleMindedCollections, TensorTriangularGeometryDictionary, TiltingTheory (main and its open revision), LocalizationOfDGCategories, DGAInfinity, BridgelandStability (the scope comparisons of round 2, which no change of this round touches; TensorTriangularGeometryDictionary §5.2 was reread); shared: right admissible = Bousfield subcategories, owner TensorTriangularGeometryDictionary §5.2 (cited); tilting objects of a triangulated category, left to TiltingTheory by the Scope bullet as repaired; nothing else shared.

Source independence: 6 passages compared with 5 sources this round (FarguesScholze2021 Props VII.7.2–VII.7.3 with the proof, Neeman2026 Reminder 0.12(xii) and Lemma 0.13, Neeman2017 Thm 2.1, Kuznetsov2008 Defs 3.1–3.4 with Remark 3.3, AiharaIyama2012 Example 2.5), besides the 12 with 9 sources of round 2; none shared beyond what a statement's hypotheses force; largest share Kuznetsov2014, 11 of 83 source citations (the count of round 2 plus the two Fargues–Scholze locators added since); contents compared with Kuznetsov2014 in round 2: independent (its reminder §1.1 and its §3 fall in Layers 2, 3 and 5 among nine layers ordered by their Needs lines).

Research link: The notions are those of Kuznetsov–Shinder 2025 (Kuznetsov components, crepant categorical resolutions), Krah 2024 and Gorchinskiy–Orlov 2013 (phantoms), Neeman 2026 (approximability), Fargues–Scholze 2021 (infinite decompositions), Dimitrov–Haiden–Katzarkov–Kontsevich 2014 (entropy) and Ganatra–Pardon–Shende 2024 (generation); rests on the README's sources, read in rounds 2 and 3.

## Verified sound

- The three repairs of round 2, each recomputed (table above), and the plan's and the manifest's matching changes: the plan's two-strata test carries both orders and the quiver control; the manifest's FarguesScholze2021 entry lists Prop VII.3.1(iii) and Prop VII.7.2.
- Sources read at their locators this round: FarguesScholze2021 Prop VII.3.1(iii), Prop VII.7.2, Prop VII.7.3 with its proof, Prop VII.7.4 (located); Neeman2026 Reminder 0.12(xi)–(xii), Lemma 0.13 with its proof, Facts 0.27; Neeman2017 Thm 2.1; Kuznetsov2008 Defs 2.2, 3.1, 3.2, 3.4, Lemma 2.3 (located), Remark 3.3 and the paragraph after it; AiharaIyama2012 Example 2.5(a); Kuznetsov2014 Thm 1.1 (Beilinson's collection); Rouquier2008 Def 3.1 (located). For the other locators of the 15 sampled sections I rely on round 2, which lists what it read in full; no repair touched them.
- Library, opened at the pins: `ObjectProperty.triangEnvelopeIter_add`, `IsStrongTriangulatedGenerator`, `triangEnvelope`, `IsClassicalTriangulatedGenerator` (`Mathlib/CategoryTheory/Triangulated/Generators.lean`); `ObjectProperty.rightOrthogonal`, `leftOrthogonal` (`Mathlib/CategoryTheory/ObjectProperty/Orthogonal.lean`); `CategoryTheory.ObjectProperty.isStableUnderRetracts_of_isClosedUnderCoproducts_nat`, which assumes `IsTriangulatedClosed₁` as 7.1(i) says, and `localizingClosure` (`TauCeti/CategoryTheory/Triangulated/LocalizingClosure.lean`); `TauCeti.DGTwistedObject.isLeast_isoClosure_oneSided`; `TauCeti.TriangulatedK0`; `SSet.IsStable`. The remaining names of the supplier contracts were opened in round 2 and the automatic resolution of this round finds every one.
- No `Suggested.lean` at the design stage; this lane does not elaborate, and nothing was elaborated. The headline theorems of the Summary agree with 2.1(i), (ii), (v) and 2.2(ii); 3.1(iii), (iv) and 3.2(i), (iii); 7.1(iii); 8.1(iii), with the same hypotheses.
- Organisation: nine layers named by their mathematics, ordered only as the Needs lines force (2 → 3 → 4, 3 → 6, 1 → 7, 8, 9); the README does not say it follows a source.
- No gap, no supplier addition, no machine path, no LaTeX delimiters; the manifest has 23 entries, all certified, none with a local path.
- Downstream use: residual component of a Fano threefold (KuznetsovShinder2025 eq. (1)), 5 clauses: `D^b(coh X)` → SchemeAndStackFoundations §2.18; exceptional pair → 3.1; right admissible hull → 3.2 Remark with 3.1(ii), 2.2(iii); `T = ⟨Ku, …⟩` → 3.2(i); Mukai bundle → MinimalModelProgramDictionary §7.4.
- Downstream use: `K₀` of a phantom's complement (Krah2024 Section 2), 4 clauses: admissible → 2.2; `⟨A, ^⊥A⟩` → 2.2(ii); additivity of `K₀` → 2.1(v) with `TauCeti.TriangulatedK0`; phantom → 4.1(i).
- Downstream use: split generation of a wrapped Fukaya category (the consumer WrappedFukayaCategoriesDictionary), 3 clauses: twisted complexes → DGAInfinity §5.2 and `TauCeti.DGTwistedObject`; generation → 9.1(i); summands → 9.1(ii) with Mathlib `ObjectProperty.triangEnvelope`.

## Not verifiable

- The journal volumes and years the References give for the published versions (for instance of HamannHansenScholze2026 and Neeman2026) were not checked; the arXiv versions named are the ones read.
- GanatraPardonShende2024 footnote 7, Section A.3 and Lemma A.4 were located by number in round 2 and not read in full in either round.
- Ownership against open pull requests rests on the search of their heads by object in round 2 and on the list of closest roadmaps of this round; this round added no construction, and I did not read every open roadmap.

## Source issues

- **Gap** in DimitrovHaidenKatzarkovKontsevich2014 at Proposition 2.2(a), printed page 5: the source says complexity is submultiplicative for all three objects; it should assume both factors finite, as its proof picks a tower for each; affects nothing.
- **Gap** in KuznetsovShinder2025 at equation (1), printed page 2: the source says the Mukai bundle of Definition 1.2 gives the decomposition for genus 7 and 9 too; it should refer there to the bundles of the earlier work, Definition 1.2 covering even genus only; affects nothing.

## For the human reviewers

- Scope: tilting objects of a triangulated category are left by this design to RepresentationTheory/TiltingTheory, where only the open revision (§T0.0a) states them; main's TiltingTheory does not. Which roadmap owns them is a maintainer's decision.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4c25975854864fc08ff98741bc4cafbd858e9303", "job": "REV-DESIGN-TriangulatedGenerationAndDecompositionsDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
