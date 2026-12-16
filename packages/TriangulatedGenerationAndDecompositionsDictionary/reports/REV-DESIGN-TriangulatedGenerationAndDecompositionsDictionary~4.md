<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36198#issuecomment-7780195180 -->
Review (claude) of 153fc63

Verdict: accepted

**Source independence:** 12 passages compared with 11 sources this round (Neeman2026 Defs 0.1, 0.25 and Remarks 0.2–0.3; HanlonHicksLazarev2024 Appendix C; Rouquier2008 Section 3.1.1 and Def 3.1; KuznetsovLunts2015 Def 2.1; AiharaIyama2012 Def 2.1; DimitrovHaidenKatzarkovKontsevich2014 Defs 2.1, 2.4; GorchinskiyOrlov2013 Defs 1.8–1.9; KuznetsovShinder2025 Section 3 opening with Lemma 3.1; Kuznetsov2014 Defs 3.1, 3.5, 3.6; BondalVandenBergh2003 Section 2.2; HamannHansenScholze2026 Thm 1.3.2), none shared beyond what a definition's conditions force; largest share Kuznetsov2014, 11 of 83 locators (the count of round 3; no locator changed since); contents compared with Kuznetsov2014: independent (its Sections 1.1–1.2 and 3 fall in Layers 2, 3 and 5 among nine layers ordered by their Needs lines).

**Research link:** The notions are those of Kuznetsov–Shinder 2025 (Kuznetsov components, crepant categorical resolutions), Krah 2024 and Gorchinskiy–Orlov 2013 (phantoms), Neeman 2026 (approximability), Fargues–Scholze 2021 and Hamann–Hansen–Scholze 2026 (decompositions on Bun_G), Dimitrov–Haiden–Katzarkov–Kontsevich 2014 (entropy) and Ganatra–Pardon–Shende 2024 (generation); rests on the README's sources, read this round.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted. The one finding of round 3, the Witness of the Hom-finiteness convention, is repaired, and the repaired sentence holds on every instance I computed. I reread the whole README this round, recomputed its statements and Checks, and reopened the locators of all fifteen sections in the cached texts; nothing false or unsupported remains. There are two small corrections and no format notes, none blocking.

## The repair of round 3

| round 3 | state | the repaired passage |
| --- | --- | --- |
| F01, Witness of the Hom-finiteness convention | repaired | "D^b(coh X) of a smooth projective scheme X over k is Hom-finite, since Ext groups of coherent sheaves on it are finite-dimensional and vanish above dim X. Smoothness matters: Spec k[ε] is projective over k, but D^b(coh Spec k[ε]) = D^b(mod k[ε]) is not Hom-finite, since Hom(k, Σᵐ k) = k for every m ≥ 0" (Conventions, lines 120–125) |

The repaired pattern (a geometric category called Hom-finite, or a hull called admissible, without the hypothesis that gives it) was looked for in the rest of the text. The Summary headline, 3.1(iii) and 3.1(vi) take Hom-finiteness as a hypothesis. The Remark of 3.2 claims only right admissibility for perfect complexes on a projective variety, which needs no smoothness (`Hom(E, Σᵐ F) = H^m(X, E^∨ ⊗ F)` with `E^∨ ⊗ F` bounded coherent). The degree-one del Pezzo Example of Layer 3 asks only for a right admissible hull and says so; the source agrees that the component is not proper there (KuznetsovShinder2025 line 741). The geometric case of 4.1 assumes X smooth projective. The plan has no copy of the sentence.

## C01 — In 3.1(iii) the gloss "Mathlib's `ObjectProperty.IsClassicalTriangulatedGenerator`" fails for the empty collection, which the roadmap allows

An implementer who states the last clause of 3.1(iii) with the Mathlib predicate gets a statement that is false in one case. The roadmap allows n = 0 (the first Check of 3.2 is "The empty collection has Ku = T"). In T = 0 the empty collection is full, and `thick⟨∅⟩` is the class of zero objects, which is T. But `IsClassicalTriangulatedGenerator P` is `P.triangEnvelope = ⊤` (`Mathlib/CategoryTheory/Triangulated/Generators.lean`), and `triangEnvelope ∅` is empty: its innermost class is the retract closure of `binaryProductsClosure`, which is `limitClosure (Discrete WalkingPair)` and has no nullary case. So the predicate fails while fullness holds. The mathematical equivalence in (iii) is true as written, and the Conventions already say that `thick⟨𝒮⟩` is `triangEnvelope 𝒮` for nonempty 𝒮 only, so nothing false is asserted once the item is read with them; but 1.1(i), 1.2 and 9.1(ii) each repeat "for nonempty 𝒢" at the point of use and this item does not.

The smallest change, in 3.1(iii) (line 493): "(for n ≥ 1, Mathlib's `ObjectProperty.IsClassicalTriangulatedGenerator`)". Tested on the instance: n = 0 is then outside the gloss, and for n ≥ 1 the class is nonempty and the Conventions' identification applies.

## C02 — The Downstream consumers line says WrappedFukayaCategoriesDictionary uses split generation, which that roadmap does not mention

A reader who follows the pointer finds generation only. At its open head, WrappedFukayaCategoriesDictionary cites generation by cocores and linking disks (its lines 1081 and 1280, from GanatraPardonShende2024 Thm 1.13 and Cors 1.17, 1.27) and never uses the words "split generation" or "split-generates". The line under "Downstream consumers" (line 1029) would read truly as "uses generation of wrapped Fukaya categories, a notion of 9.1"; the plan's `consumers` entry has the same phrase.

## Adversarial table

Values computed this round. Rows of round 3 that carry computed values (2.3, 4.1, 5.1, 8.1(ii)–(iii), 9.1) were recomputed where the row says so and are otherwise relied on.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Hom-finiteness Witness (repaired) | `X = ℙ¹`, `F = O`, `G = O(−2)`; `X = Spec k[ε]`; `X = A¹`; `X = ∅` | `Ext⁰ = 0`, `Ext¹ = H¹(O(−2)) = k`, `Ext^m = 0` for m ≥ 2; `Ext^m(k, k) = k` for all m ≥ 0 from the resolution with every differential ε, and `Spec k[ε]` is the closed subscheme x² = 0 of `ℙ¹`; `Hom(O, O) = k[x]`; all Hom spaces 0 | holds; the non-example is projective and not smooth | none |
| Conventions, extension product order | `P₁ ∈ {P₂} ⋆ {S₁}`, `{S₁} ⋆ {P₂}` | `0 → P₂ → P₁ → S₁ → 0`; a map `S₁ → P₁` has first component 0 by commutation with the identity arrow, so `S₁ → P₁ → P₂` would give `P₂ ≅ P₁ ⊕ ΣS₁`, dimension vectors (0,1) against (1,1) + shift | holds | none |
| Conventions, orthogonals in Layer 7 | `A = {Σⁿ R : n ≥ 0}` | `Hom(Σⁿ R, Y) = H^(−n)(Y)`, zero for all n ≥ 0 iff `Y ∈ D^(≥1)`; for all n ∈ ℤ iff Y = 0 | holds | none |
| 1.1(i), empty class | `𝒢 = ∅` | `⟨∅⟩₁ = smd(add(∅)) = {0}`; `triangEnvelopeIter ∅ 0` is the retract closure of the limit closure of the empty class, empty | holds | none |
| 1.1(iii) | m = 0; m = n = 0 | `smd({0} ⋆ P) = smd(P) = P`; `{0} ⋆ {0}` is the zero objects | holds | none |
| 1.1(v) | `𝒢[−∞, B]`; summand X of W | `{Σʲ g : j ≥ −B}` is closed under Σ, and `{X : ΣX ∈ Coprod}` contains it and is closed under coproducts and extensions; `X ⊕ W^(ℕ) ≅ W^(ℕ)` and X is the cone of the split inclusion | holds | none |
| 1.1 Checks | `k[ε] ∈ ⟨k⟩₂ ∖ ⟨k⟩₁`; `⟨k⟩^[0,0]` in D(k) | extension `0 → k → k[ε] → k → 0`; `k[ε]` indecomposable with 2-dimensional cohomology, objects of `⟨k⟩₁` are sums of shifts of k; `Hom(kᵃ, Σkᵇ) = 0` so every extension splits and `Σk` is not reached | hold | none |
| 1.2, Rouquier dimension of `D^b(mod k[ε])` | `X_n`, n ≥ 2; `0 → εX → X → X/εX → 0`; `T = 0` | cohomology of `X_n` is `ker ε = k` at one end and `coker ε = k` at the other, n − 1 apart; a proper summand has 1-dimensional cohomology, so is a shift of k, not perfect; both ends killed by ε, so `X ∈ ⟨k⟩₂`; `⟨0⟩₁ = T` gives dimension 0, as Rouquier2008 Def 3.1 (d ≥ 0, line 250) | dimension 1 | none |
| 1.2 indexing | HanlonHicksLazarev2024 Appendix C | `⟨G⟩₀` closed under shifts, sums, summands, `⟨G⟩_k = ⟨⟨G⟩ ∗ ⟨G⟩_(k−1)⟩`, time the least k (lines 2625–2632, footnote 10 at 2633) | agrees with levels k + 1 here | none |
| 2.1, definition and (i) | n = 2; quiver 1 → 2 | tower `0 → X₁ → X` with `X₁ ∈ A₂` and cone in `A₁`, so `X ∈ A₂ ⋆ A₁` with `Hom(A₂, A₁) = 0`, as KuznetsovLunts2015 Def 2.1 (line 291); `Hom(P₁, Σᵐ P₂) = (P₂)₁ = 0`, `Hom(P₂, P₁) = (P₁)₂ = k`; connecting map of `a_i → X → a_j`, i < j, in `Hom(A_j, ΣA_i) = 0` | holds | none |
| 2.1(iii), last Check | n = 2; `A₁ = A₂ = D^b(k)` | `A₁ = A₂^⊥`, `A₂ = ^⊥A₁`; k has the towers `X₁ = k` (cones k, 0) and `X₁ = 0` (cones 0, k) | holds | none |
| 2.2(i), (iii), (iv) | `X ∈ ^⊥(A^⊥)`; m = 2; `B₁ = ⟨A₁..A_k⟩`, `B₂ = ⟨A_(k+1)..A_m⟩` | `a ≅ X ⊕ Σ⁻¹b` with projection in `Hom(A, A^⊥) = 0`, so b = 0; from `a₂ → X → b`, `a₁ → b → c`: `Hom(A₂, b) = 0` and `Hom(A₂, Σa₁) = 0` give `c ∈ A₂^⊥`; for `X ∈ ^⊥B₁` the `B₂`-triangle `a → X → b` has `a ∈ B₂ ⊆ ^⊥B₁`, so `b ∈ ^⊥B₁ ∩ B₂^⊥` | holds; (iv) is Kuznetsov2014 eq. (4) (line 64) | none |
| 2.3(ii) | I with largest element | `Iᵒᵖ` has an initial object, so the limit is `C_(i₀)` | holds | none |
| 3.1(iii), gloss | n = 0, T = 0 | fullness holds, `thick⟨∅⟩ = T`, `triangEnvelope ∅ = ⊥ ≠ ⊤` | the equivalence holds, the gloss does not | C01 |
| 3.1(iv)–(vi), Checks | full collection; `(P₂, P₁)` and `(P₁, P₂)`; `ℙⁿ`; `k[ε]` | `F ∈ ^⊥T = 0`; `ℤ^(n+1)` a summand of a group of rank n; `Hom(P₁, P₂) = 0`, `Hom(P₂, P₁) = k`; `H^m(O(j − i)) = 0` for `−n ≤ j − i ≤ −1`; `End(k[ε]) = k[ε]` has the nilpotent ε | hold | none |
| 3.2(i), (iii), Checks | `(P₂)`, `(P₁)`, empty | `{M : M₂ acyclic} = tri⟨S₁⟩`; `{M : M₁ acyclic} = tri⟨P₂⟩`; `Ku = T` | hold | none |
| 4.1, Conventions on phantoms | Krah's surface; `A = tri⟨E⟩`; `Y = Spec k` | Hodge numbers 1 + 11 + 1 = 13 = number of exceptional objects; `K₀ = ℤ`; `thick⟨a ⊗ V⟩ = A`; GorchinskiyOrlov2013 Def 1.8 has HH = 0 and K₀ finite, Def 1.9 the product with every smooth projective Y (lines 164–170) | hold | none |
| 5.1 | `D̃ = 0`; Kuznetsov2014 Defs 3.1, 3.5, 3.6 | `F ≅ π_*π*F = 0`; `π_* π* ≅ id` on perfect complexes, weakly crepant = both adjoints, strongly crepant by the relative Serre functor (lines 392, 459, 467) | holds | none |
| 6.1(ii), Checks | `P₂ ⊕ ΣP₁`; `A ⊕ ΣA`; `k × 0` | the four components of `Hom(M, Σⁿ M)`, n > 0, are `Hom(P₂, Σⁿ P₂)`, `Hom(P₂, Σ^(n+1) P₁)`, `Hom(P₁, Σ^(n−1) P₂)`, `Hom(P₁, Σⁿ P₁)`, all 0 (`Hom(P₁, P₂) = 0` at n = 1); `Hom(P₂, P₁) = k` at n = −1; `Hom(ΣA, ΣA) = A`; thick closure of `k × 0` misses `0 × k` | hold; AiharaIyama2012 Def 2.1 (line 158), Krah2024 lines 58–64 for the Example | none |
| 7.1(i)–(iv) | swindle; `A = {0}`; D(R) | `X ⊕ W ≅ W` for `W = ∐_ℕ (X ⊕ Y)`; t-structure (0, T); `le 1 = {X : ΣX ∈ D^(≤0)} = D^(≤1)`, `ge n = {X : Σ^(n−1) X ∈ D^(≥1)}` | holds | none |
| 7.2, definition, (ii), Check | D(R), A = 1; A′ ≥ A | `Hom(Σ⁻¹R, F) = H¹(F) = 0`; free P onto `H⁰(F)` with cone in `D^(≤−1)`, `P ∈ Add(R)`; `Hom(Σ^(−A′) G, F) = Hom(Σ^(−A) G, Σ^(A′−A) F) = 0`; Neeman2026 Def 0.25 (lines 503–517) has the same three conditions | holds | none |
| 7.3(iii), third Check | `H = ⊕_(i ≤ 0) Hⁱ` on Perf(k) | `H(Σʲ k) = k` iff `−j ≤ 0`; on the opposite category the shift is `Σ⁻¹`, so the values are nonzero for all i ≤ 0 | locally finite and not finite; not locally finite on the opposite; Neeman2026 Def 0.1, Remarks 0.2–0.3 (lines 81–112) | none |
| 8.1, Checks | `D^b(k)`; zero functor; t = 0 | each cone `Σ^(nᵢ) k` adds at most one dimension in degree `−nᵢ`, so `δ_t(k, E) = Σ dim Hⁿ(E) e^(−nt)` and `h_t(Σ) = t`; `δ_t(G, 0) = 0`, `h_t = −∞`; `δ₀(G, G) = 1` | hold; DimitrovHaidenKatzarkovKontsevich2014 Defs 2.1, 2.4, Lemma 2.5 (lines 165, 246, 252) | none |
| 9.1 Check | `{k ⊕ Σk}` | Euler characteristic 0 on everything built, 1 on k; k a summand | holds | none |

## Supplier citations

No section changed this round cites another roadmap (the repair is in a Conventions bullet). The citations of the README were resolved again at the suppliers' current text.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2, 7.1 | TensorTriangularGeometryDictionary §§5.1, 5.2, 5.3 | yes (open head) | yes | §5.2(ii) read: the right adjoint, the triangle `s → x → l → Σs`, and the D(ℤ) negative control |
| 2.1, 2.3, 7.1 | MotivicHomotopyAndCobordismDictionary §6.5 | yes (open head) | yes | "Triangulated homotopy categories and generated t-structures" |
| 3.2, 5.1 | MinimalModelProgramDictionary §§1.1, 7.2, 7.4 | yes (open head) | yes | §7.4 read: rank-two Mukai bundles on prime Fano threefolds of even genus |
| 4.1, 5.1, 9.1 | DGAInfinity §§3.5, 5.2, 5.4, 5.5, 8.1, 9.1 | yes (main) | yes | §8.1's text states the Hochschild chain complex and `HH_*` of DG and A∞ categories |
| 2.3, 4.1 | EnhancedDerivedSheaves §§E0.4, E0.5, E0.7, E1.3, E5:presentability.2 | yes (main) | yes | headings opened |
| 3.1, 3.2, 4.1, 5.1 | SchemeAndStackFoundations §§2.6, 2.18, 2.19, 2.20 | yes (main) | yes | headings opened |
| 3.1 | StratifiedAlgebras §S7.4 | yes (main) | yes | strictly full exceptional sequences |
| 6.1 | TiltingTheory §T2.1 | yes (main) | yes | its scope excludes silting, as the Scope bullet says |
| 2.3 Remark | VStackSheavesAndLisseCategories §VS4.3 | yes (main) | yes | heading opened |

Dependency check output:

```
candidate: TriangulatedGenerationAndDecompositionsDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
depcheck: 37 roadmaps, 146 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The plan's list of gaps is empty; there is no supplier addition, no "must provide" line. No open pull request changes this roadmap or drops an id it cites, and it cites no id that only an open revision defines.

Duplication, by object: the pinned Mathlib and Tau Ceti have no semiorthogonal decomposition, admissible subcategory, exceptional object of a triangulated category, silting, phantom, Rouquier dimension, approximability or categorical entropy (searched by those words; the hits are unrelated uses). Among the roadmaps on main and the open heads, RealizationAndSimpleMindedCollections lists silting objects among what it does not build; VStackSheavesAndLisseCategories, RefinedTraceMethods and MinimalModelProgramDictionary use semiorthogonal decompositions without defining the general notion; no roadmap states Rouquier dimension, phantoms, approximability or categorical entropy.

Overlap check: read RealizationAndSimpleMindedCollections, TensorTriangularGeometryDictionary, TiltingTheory, LocalizationOfDGCategories, DGAInfinity, BridgelandStability (the scope comparisons of rounds 2 and 3, with TensorTriangularGeometryDictionary §5.2, RealizationAndSimpleMindedCollections' scope paragraph and TiltingTheory's scope sentence reread this round); shared: right admissible = Bousfield subcategories, owner TensorTriangularGeometryDictionary §5.2 (cited); tilting objects of a triangulated category, left to TiltingTheory by the Scope bullet; nothing else shared.

Source independence: 12 passages compared with 11 sources this round (Neeman2026 Defs 0.1, 0.25 and Remarks 0.2–0.3; HanlonHicksLazarev2024 Appendix C; Rouquier2008 Section 3.1.1 and Def 3.1; KuznetsovLunts2015 Def 2.1; AiharaIyama2012 Def 2.1; DimitrovHaidenKatzarkovKontsevich2014 Defs 2.1, 2.4; GorchinskiyOrlov2013 Defs 1.8–1.9; KuznetsovShinder2025 Section 3 opening with Lemma 3.1; Kuznetsov2014 Defs 3.1, 3.5, 3.6; BondalVandenBergh2003 Section 2.2; HamannHansenScholze2026 Thm 1.3.2), none shared beyond what a definition's conditions force; largest share Kuznetsov2014, 11 of 83 locators (the count of round 3; no locator changed since); contents compared with Kuznetsov2014: independent (its Sections 1.1–1.2 and 3 fall in Layers 2, 3 and 5 among nine layers ordered by their Needs lines).

Research link: The notions are those of Kuznetsov–Shinder 2025 (Kuznetsov components, crepant categorical resolutions), Krah 2024 and Gorchinskiy–Orlov 2013 (phantoms), Neeman 2026 (approximability), Fargues–Scholze 2021 and Hamann–Hansen–Scholze 2026 (decompositions on Bun_G), Dimitrov–Haiden–Katzarkov–Kontsevich 2014 (entropy) and Ganatra–Pardon–Shende 2024 (generation); rests on the README's sources, read this round.

## Verified sound

- The repair of round 3, recomputed (first row of the table), and its pattern searched in the README and the plan.
- The whole README reread: every "Prove" item, Check, Remark and Example of the fifteen sections recomputed or checked against its source; the table above gives the values. The headline theorems of the Summary agree with 2.1(i), (ii), (v) and 2.2(ii); 3.1(iii), (iv) and 3.2(i), (iii); 7.1(iii); 8.1(iii), with the same hypotheses.
- Sources opened at their locators this round, for the sampled sections 1.1–9.1: Rouquier2008 Section 3.1.1, Def 3.1; Orlov2009 Defs 1–2; BondalVandenBergh2003 eq. (2.1), Lemma 2.2.1, Def 2.2.3, Prop 2.2.4; HanlonHicksLazarev2024 Appendix C with footnote 10 (printed pp. 59–60); Neeman2026 Def 0.1, Remarks 0.2–0.3, Def 0.14, Observation 0.15, Example 0.17, Def 0.25, Facts 0.26; Neeman2024Acta Thm 3.2(iv) with its reference to Def 0.21 of the earlier version, Remark 8.1; AlonsoJeremiasSouto2003 Lemma 1.3, Cor 1.4, Prop 3.2, Thm A.1; KuznetsovLunts2015 Defs 1.1, 2.1; BondalOrlov1995 Defs 2.1–2.4 (located); Kuznetsov2014 eq. (4)–(5), Defs 3.1, 3.5, 3.6; GorchinskiyOrlov2013 Defs 1.1, 1.8, 1.9, Thms 1.12, 1.14 (as announced in its introduction); Krah2024 Section 1 (the tilting and presilting objects) and Section 2 (maximal length, universal phantoms); KuznetsovShinder2025 eq. (1)–(2), Def 1.2, Section 3 opening, Lemma 3.1 with eq. (22), Remark 3.2; AiharaIyama2012 Def 2.1, Example 2.2, Prop 2.4; AcharHardesty2024 Section 1.4; DimitrovHaidenKatzarkovKontsevich2014 Def 2.1, Lemma 2.3, Def 2.4, Lemma 2.5; Kartal2025 Cor 1.11, Def 2.4; GanatraPardonShende2024 the paragraph before Cor 1.18, Example 1.21, Section A.3 (located); HamannHansenScholze2026 Thm 1.3.2 with the definitions before it; FarguesScholze2021 Thm I.5.1(i). The author flagged no locator as unverified; the manifest has 23 entries, all certified, one per work in the References, none with a local path.
- Library, opened at the pins: `ObjectProperty.triangEnvelopeIter`, `triangEnvelopeIter_zero`, `IsClassicalTriangulatedGenerator` (`Mathlib/CategoryTheory/Triangulated/Generators.lean`); `ObjectProperty.shiftClosure` (`Mathlib/CategoryTheory/ObjectProperty/Shift.lean`); `ObjectProperty.binaryProductsClosure` (`Mathlib/CategoryTheory/ObjectProperty/BinaryProductsClosure.lean`); `ObjectProperty.extensionProductIter` and `retractClosure_extensionProduct_retractClosure_retractClosure` (`Mathlib/CategoryTheory/Triangulated/Subcategory.lean`); `CategoryTheory.ObjectProperty.isStableUnderRetracts_of_isClosedUnderCoproducts_nat`, which assumes `IsTriangulatedClosed₁` as 7.1(i) says (`TauCeti/CategoryTheory/Triangulated/LocalizingClosure.lean`); `TauCeti.DGTwistedObject.isLeast_isoClosure_oneSided` (`TauCeti/CategoryTheory/DG/Twisted/OneSided.lean`); `TauCeti.TriangulatedK0.of_distTriang` (`TauCeti/CategoryTheory/GrothendieckGroup/Triangulated/Basic.lean`). The other names of the supplier contracts were opened in rounds 2 and 3, and every backticked name of the README resolves.
- No `Suggested.lean` at the design stage; this lane does not elaborate, and nothing was elaborated.
- Organisation: nine layers named by their mathematics, ordered only as the Needs lines force (2 → 3 → 4, 3 → 6, 1 → 7, 8, 9); the README does not say it follows a source. No machine path, no LaTeX delimiters, no process words.
- Downstream use: residual component of a Fano threefold (KuznetsovShinder2025 eq. (1)), 5 clauses: `D^b(coh X)` → SchemeAndStackFoundations §2.18; exceptional pair → 3.1; right admissible hull → 3.2 Remark with 3.1(ii), 2.2(iii); `T = ⟨Ku, …⟩` → 3.2(i); Mukai bundle → MinimalModelProgramDictionary §7.4.
- Downstream use: `K₀` of a phantom's complement (Krah2024 Section 2), 4 clauses: admissible → 2.2; `⟨A, ^⊥A⟩` → 2.2(ii); additivity of `K₀` → 2.1(v) with `TauCeti.TriangulatedK0`; phantom → 4.1(i).
- Downstream use: generation of a wrapped Fukaya category by cocores (the consumer WrappedFukayaCategoriesDictionary), 3 clauses: twisted complexes → DGAInfinity §5.2 and `TauCeti.DGTwistedObject`; generation → 9.1(i); summands → 9.1(ii) with Mathlib `ObjectProperty.triangEnvelope`.

## Not verifiable

- The journal volumes and years the References give for the published versions were not checked; the arXiv versions named are the ones read.
- GanatraPardonShende2024 footnote 7 and Lemma A.4 were not read in full (the extraction does not mark the footnote; Section A.3 was located in the contents).
- Krah2024's printed page numbers ("p. 2", "pp. 2–3") were checked only as far as the passages standing in Sections 1 and 2.
- Ownership against open pull requests rests on a search of their heads by object this round and on the list of closest roadmaps; I did not read every open roadmap.

## Source issues

- none

## For the human reviewers

- Scope: this design leaves tilting objects of a triangulated category to RepresentationTheory/TiltingTheory, whose README on main (line 140) excludes "general tilting-object theory in arbitrary exact categories". Which roadmap owns them is a maintainer's decision.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "153fc631397bd82eb5ee05746d7395c1d8dcf311", "job": "REV-DESIGN-TriangulatedGenerationAndDecompositionsDictionary~4", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
