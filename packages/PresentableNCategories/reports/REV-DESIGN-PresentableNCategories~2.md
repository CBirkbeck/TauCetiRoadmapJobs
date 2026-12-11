<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31142#issuecomment-7627346617 -->
Review (claude) of 1e468f0

Verdict: needs_changes

**Source independence:** 13 passages compared with 3 sources (Gest, Aok25, HA), none shared beyond formulas and one forced four-step argument; largest share Gest, about 57 of 175 locators; contents compared with Gest: independent.

**Research link:** Layers 0–5 are the fixed-κ presentable n-categories of Aoki (2025) and of Scholze's 2026 lecture notes on joint work with Stefanich, on which Stefanich rings and Gestalten are built; Layer 9 is Aoki's comparison with Stefanich (2020) and his disproof of Stefanich's Conjecture 5.5.1 for n = 2. Rests on the README's sources, read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check of §6.3 "for `R = 1 × 1`, `Mod_R(V) = V × V`" is false for a base that is not semiadditive

   A Check must be true for the object it tests; this one is stated for every commutative algebra V of `Pr^L_κ` (the standing V of §6.3, line 908) and fails for the simplest one. For `V = Ani` with the cartesian product, the product algebra `1 × 1` has underlying object `∗ × ∗ = ∗`, so `R = 1` and `Mod_R(V) = Ani`, which is not `Ani × Ani` (the terminal object of `Ani × Ani` has four subobjects, that of `Ani` two). An implementer who tests the self-duality datum of §6.3 on this Check gets a failure that is not a defect of the datum.

   The identification needs the two idempotents of `1 × 1` to split every module, that is, V semiadditive: then `R = 1 ⊕ 1`, `R ⊗ R = 1^4`, extension along the multiplication keeps the two diagonal factors and restriction to V adds them, so the evaluation `V^4 → V × V → V` is `(a_ij) ↦ a_11 ⊕ a_22`, the diagonal pairing. Smallest change (line 927, and the test `product` of target 6.3 in the plan): "For a semiadditive V (for instance a stable V, or `V = 1Pr`) and `R = 1 × 1`, …". Tested on the refuting instance: `Ani` is not semiadditive (`∅ ≠ ∗`), so it is excluded; for `V = D(k)` the Check reads `D(k × k) = D(k) × D(k)`, which holds.

2. **F02** (P2) In §§9.1–9.2 "large ∞-categories" cannot mean what the Conventions define, and with that definition the first statement of §9.2 fails

   The Conventions (lines 69–70) define a large ∞-category as "a quasicategory in universe u + 1 that is locally small". §9.2 (line 1189) then lets `REX_K` be "the ∞-category of large ∞-categories with small colimits and functors preserving them, regarded in universe v", and §9.1 (line 1174) forms the colimit of the `nPr_κ` "in the ∞-category of large ∞-categories of the next universe". An implementer who follows the defined term builds another object than Stefanich's and Aoki's, whose `REX_K` is made of all categories of the enlarged universe with K-small colimits, with no local smallness (Aok25 lines 226–236, §2.3 and Proposition 2.15).

   How I know the difference matters. (a) §9.1 says that for n = 1 the colimit is *PrL*, and the Conventions say (line 74) that *PrL* is not locally small: the colimit is not an object of the category it is said to be formed in. (b) With local smallness imposed, `REX_K` is not K-compactly generated, because it lacks a v-small colimit. Let G be the free group on a set of cardinality K and take the constant diagram `BG → REX_K` at `Ani`. A colimit L would corepresent `D ↦` (objects of D with a G-action), `Ani` being the free cocompletion of a point. Let x be the universal G-object of L. Since L is locally small, the image of `G → π_0 Aut(x)` is u-small while G is not, so some `g ≠ 1` acts trivially on x. Free groups are residually finite: choose a finite quotient `φ : G → Q` with `φ(g) ≠ 1`, and let G act through φ on the regular Q-anima in `Fun(BQ, Ani)`, whose automorphism group is Q. The classifying functor `L → Fun(BQ, Ani)` sends the action of g on x, which is trivial, to `φ(g) ≠ 1`: a contradiction. So the statement "`REX_K` is K-compactly generated" of §9.2 is false for the object as defined. A third point: v is any universe above u, and for `v > u + 1` "universe u + 1" is not the right size either.

   Smallest change: in §9.2, "let `REX_K` be the ∞-category, in universe v, of v-small ∞-categories that admit u-small colimits, with the functors preserving them; no local smallness is asked"; in §9.1, "formed in the ∞-category of ∞-categories of the next universe (not necessarily locally small)". Tested on the instance: the colimit of the constant `BG`-diagram then exists (the K-compact objects of `Fun(BG, ANI)`, in which the representable has endomorphisms G), and *PrL* is an object of the ambient category of §9.1. The uses of "large" in §§1.4 and 5.3 are limits of small diagrams of locally small ∞-categories and are unaffected.

**Summary.** All twelve remarks of the first round are repaired, and the repaired §9.3 is now correct against Aoki's text. Reading in full the sections the first round had only summarised, I found two things that block: a Check of §6.3 that is false for a non-additive base (`V = Ani`), and the use in §§9.1–9.2 of "large ∞-categories", which the Conventions define as locally small, for objects that cannot be locally small, so that the first statement of §9.2 fails for the object as defined. Besides these there are three small corrections and two format notes, none blocking. The sampled locators (15 targets) and the locators the repair added all agree with the texts.

## Repairs of the first round, one by one

| remark | status | repaired passage (design/README.md) |
| --- | --- | --- |
| F01 (§9.3, nilpotence) | repaired | "call a functor `E : μ^op → Sp` α-nilpotent when `E(β + α) → E(β)` is zero for every ordinal β with `β + α < μ`"; "every object of `T^α_λ(F(C^λ))` is `2^α`-nilpotent (ordinal exponentiation …)"; "the compact object `Y(2^α)`, where `2^α < κ`, is not in `T^α_λ(F(C^λ))`"; new Check at α = 0. Recomputed below. |
| C01 (§5.3, StefanichRings) | repaired | "This colimit is the ∞-category `StRing` of Stefanich rings of RationalAnalyticPrismatization §0.1, which owns its name and further theory and states it for an uncountable κ" |
| C02 (consumers "cite") | repaired | Summary: "state for their own fixed κ, uncountable in the first, the cases they need"; consumers: "the sections here … are the ones it would cite" |
| C03 (headline hypothesis) | repaired | "whose tensor product preserves small colimits in each variable and carries pairs of κ-compact objects to κ-compact objects" |
| C04 (HA 3.4.1.9) | repaired | "HA Corollaries 3.4.1.7 and 3.4.1.9, p. 402" (HA lines 15269, 15293, both on p. 402) |
| C05 (§5.5 indices) | repaired | "`nPr ≃ Ind_κ(nRex^κ_κ)` for n = 1, 2" |
| C06 (§5.3 adjoint) | repaired | "by the functor `A_n ↦ (…, A_n, Mod_{A_n}(nPr), …)`, left adjoint to the projection `A ↦ A_n`" |
| C07 (gap wording) | repaired | no "gap" wording remains; §§1.1, 2.1, 2.2, 2.4 cite EnhancedDerivedSheaves §E0.9, §2.3 cites §E5:presentability.7, §6.4 cites §E5:presentability.8; the duplicate bullet of §1.1 is gone; the compactness statement is planned for EnhancedDerivedSheaves Layer E0 |
| N01 (Prop 4.1 page) | repaired | §7.1: "Proposition 4.1, pp. 29–30" |
| N02 (`t₀ ⊣ p`) | repaired | Conventions: "instead `t₀ ⊣ p` holds, its unit being the identity of `Δ[0]` and its counit `p ≫ t₀ ⟶ 𝟙` …" |
| N03 (κ-good in Lemma 4.2) | repaired | "functors preserving κ-small colimits, the morphisms of `Rex_κ`, carry `T^α_κ(S)` into `T^α_κ` of the essential image of S" |
| N04 (idempotents at ℵ₀) | repaired | route of §1.1: "apply it in the same way to the walking idempotent `Idem` and `Idem^▷` … (HTT Corollary 4.4.5.15, printed p. 308)" |

The repaired patterns were searched for in the rest of the text: no other term is used in a statement without a definition except the one of R02; no other pointer names a roadmap that exists nowhere; no other sentence says a roadmap on main cites this one; no `2α`, `Y(0)` or "for these n" remains outside the corrected passages.

## C01 — §5.4 states dominance for the functor `2Pr_κ → 2Pr_λ`, while Aok25 Example 4.5, cited for it, is the statement for each object, and that one is what §9.4 uses

§5.4 (lines 815–816) asks to prove that "`M ↦ Pr^L_λ ⊗_{Pr^L_κ} M` is dominant, its image generating `2Pr_λ` under colimits (Aok25 Example 4.5)". Example 4.5 (Aok25 lines 480–481) says something else: for each object C of `2Pr_κ`, the functor of underlying ∞-categories `C → Pr_λ ⊗_{Pr_κ} C` is dominant. The README's statement is true by the same reason (`2Pr_λ` is generated by the free modules `Pr_λ ⊗ E`, and `Pr_λ` by `Fun(Δ[1], Ani)`, which comes from `Pr_κ`), but the object-wise statement is the one the route of §9.4 needs: Aoki's proof of Proposition 4.16 reduces to comparing the images of `Dom_κ` and `Dom_λ` in `Dom_μ` "by Example 4.5" (Aok25 line 571), with `C = Dom_κ`.

State both, or the object-wise one: "for every object M of `2Pr_κ` the functor `M → Pr^L_λ ⊗_{Pr^L_κ} M`, `m ↦ Ani ⊠ m`, is dominant (Aok25 Example 4.5); in particular so is `2Pr_κ → 2Pr_λ`". The plan's target 5.4 ("is dominant at n = 2") follows.

## C02 — The route of §6.4 takes the internal Hom of `Pr^L_{κ,st}` from §2.3, which is about `Pr^L_κ` and asks for κ-compactness there; the statement that applies is the last one of §3.4

The route (line 944) says "by §2.3 the dual `Fun^L(C, Sp)` is the internal Hom of `Pr^L_{κ,st}`". §2.3 computes the internal Hom of `Pr^L_κ` for an object κ-compact in `Pr^L_κ`; the hypothesis of §6.4 is κ-compactness in `Pr^L_{κ,st} = Mod_{Sp}(Pr^L_κ)`. §3.4 already has what is needed: "for uncountable κ and M κ-compact in `Mod_C(Pr^L_κ)` it is the ∞-category of C-linear colimit-preserving functors", with `C = Sp`, and Sp-linear colimit-preserving functors between stable ∞-categories are all colimit-preserving functors. Cite §3.4 in the route and add it to the `*Needs:*` line of §6.4 (and to the prerequisites of target 6.4 in the plan). The first round put this as a question; this is the answer I could verify.

## C03 — In the route of §9.4, "`λ + λ = λ`" is true of cardinals, but the objects it is applied to use the ordinal sum, for which it is false, and the functor of §9.3 is defined only for a regular cardinal

The route (lines 1263–1264) builds a morphism `X ⊕ X → X` of `Dom_λ` "from Example 4.13 and Lemma 4.17 with `λ + λ = λ`". Lemma 4.17, as §9.3 states it, is about `Fun((κ + γ)^op, Sp)` with the ordinal sum, and `λ + λ ≠ λ` as ordinals. What the argument uses is that the ordinal `λ + λ` has cardinality λ, so that the functor of Example 4.13 formed for the ordinal `λ + λ` (source `Fun((λ + λ)^δ, Sp)`, target `Fun((λ + λ)^op, Sp)`) is still an object of `Dom_λ`; and §9.3 defines F only "for a regular κ". Say "the ordinal `λ + λ`, of cardinality λ", and let §9.3 define F for an ordinal μ in place of κ (the definition of `Y(α)` and `X(α)` does not use regularity; the bound `c_λ(F) ≥ κ` keeps its regular cardinal). The source has the same slip (Source issues).

## N01 — For "`Fun^L(C ⊗ D, E) ≃ Fun^L(C, Fun^L(D, E))`" (supplier contracts, §E5:presentability.7, line 1401) the statement of HA Proposition 4.8.1.17 is `C ⊗ D ≃ RFun(C^op, D)`; the adjunction formula stands in its proof and in Remark 4.8.1.24, p. 715. Cite "HA proof of Proposition 4.8.1.17, p. 714, and Remark 4.8.1.24, p. 715".

## N02 — The Dependencies of Layer 1 (line 384) list EnhancedDerivedSheaves §E3.1, which no `*Needs:*` line of the layer cites, and omit §E0.4, which §1.3 cites for *IsFinal*.

## Questions for the author

- §7.3: for n ≥ 3 the route shows that `id_F` is κ-compact for every 1-cell F, so the unit and counit of any adjunction of `h₂M` seem to be κ-compact 2-cells, the hypothesis on F and G serving only to place the 1-cells in `h₂^κM`. Is the weaker statement intended? I did not prove the stronger one.

## Verified sound

**Dependency check** (output): `candidate: PresentableNCategories is not in the merge order yet; checked as if placed after WeakFactorizationOfBirationalMaps (the intake inserts it when its design is accepted)`; `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`. No UPWARD or CYCLE line. Suppliers: EnhancedDerivedSheaves and GeneralizedCohomology, both on main. Nothing is consumed from RationalAnalyticPrismatization (§5.3 names its `StRing`, an identification and no supply), AnalyticStacks, QuasicoherentSheavesOnPrestacks or PresentableInfinityCategories.

**Elaboration.** not available (this lane does not elaborate; a design has no `Suggested.lean`, so there is no one-tactic probe and no `#check` comparison). The README says no headline is statable at the pins; at the pinned Tau Ceti I found no compact-object, Ind-completion or presentability declaration for quasicategories (search by name under `TauCeti/AlgebraicTopology`).

**Library names opened at the pins (15, all found).** Mathlib: `CategoryTheory.Bicategory.Adjunction` (`Mathlib/CategoryTheory/Bicategory/Adjunction/Basic.lean`, a structure on `f : a ⟶ b`, `g : b ⟶ a`), `Adjunction.comp` there with type `f₁ ≫ f₂ ⊣ g₂ ≫ g₁`, `Pseudofunctor.mapAdjunction` there, `SSet.QCat.bicategory` (`Mathlib/AlgebraicTopology/Quasicategory/StrictBicategory.lean`), `Cardinal.IsRegular` (`Mathlib/SetTheory/Cardinal/Regular.lean`), `Cardinal.univ` (used in `Mathlib/SetTheory/Cardinal/Aleph.lean`). Tau Ceti: `TauCeti.Biequivalence` (`TauCeti/CategoryTheory/Bicategory/Biequivalence.lean`), `SSet.IsLocallySmall` (`…/Quasicategory/LocallySmall.lean`), `SSet.IsCardinalFiltered` (`…/SimplicialSet/CardinalFiltered.lean`), `SSet.HasCardinalFilteredColimits` and `SSet.PreservesCardinalFilteredColimits` (`…/Quasicategory/CardinalFilteredColimit.lean`), `SSet.HasColimitsOfSize` (`…/Quasicategory/HasLimits.lean`), `SSet.SymmetricMonoidal`, `SSet.InfinityOperad`, `SSet.spaces`, `SSet.catInfty`.

**Supplier citations of the changed sections** (resolved on main).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 2.1, 2.2, 2.4 | EnhancedDerivedSheaves §E0.9 | not on main: a section the design plans to add (plan entry `kappa-small-simplicial-sets-compact-in-catinfty`) | as planned, yes | Layer E0 on main ends at §E0.8 and no sentence of that README names E0.9, so the id is the next free one; §E0.5 (`Cat∞`) and §E0.8 (*IsKappaCompact*) exist; the statement is in no roadmap on main (searched EnhancedDerivedSheaves and GeneralizedCohomology for compactness in `Cat∞`) |
| 2.3 | EnhancedDerivedSheaves §E5:presentability.7 | not on main: planned addition (`presentable-internal-hom`) | as planned, yes | the layer ends at §E5:presentability.6; *presentableTensor* there states the universal property of `C ⊗ D` and no internal Hom |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.8 | not on main: planned addition (`spectra-idempotent-in-prl`) | as planned, yes | *spectra* on main says `Sp` is the unit of the stable tensor product and cites HA 4.8.2.18, but states neither idempotence nor `Mod_{Sp}(PrL) ≃` stable |
| 1.1 | EnhancedDerivedSheaves §E0.5, §E0.8, §E5:abstract.4 (*idemCompletion*), §E5:abstract.5 (*barrBeckLurie*) | yes | yes | |
| 1.1 | GeneralizedCohomology §2.11 | yes | yes | |
| 2.1 | EnhancedDerivedSheaves §E5:presentability.3 (*rightAdjoint_preservesKappaFiltered_iff*) | yes | yes | |
| 2.2 | EnhancedDerivedSheaves §E5:presentability.2 (*presentableTensor*, *presentableTensorUniversal*), §E5:abstract.1–.2 | yes | yes | |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.2 (*spectra*, *presentableTensor*), §E5:presentability.4 (*IsDualizablePresentable*) | yes | yes | |
| 5.3 | RationalAnalyticPrismatization §0.1 (`StRing`) | yes | yes: the colimit of `CAlg(Ani) → CAlg(1Pr) → ⋯` formed in `Pr^L_κ`, equivalently the limit along `End(1)`, for a fixed uncountable κ | a name, not a supply |
| 9.3 | EnhancedDerivedSheaves §E3.1, §E0.4 | yes | yes | |
| Consumers, Scope | RationalAnalyticPrismatization §§0.1–0.4; AnalyticStacks §0.7, §§7.2–7.3; QuasicoherentSheavesOnPrestacks §§1.2, 1.5 (open); RefinedTraceMethods §4.1 | yes | yes | no README on main names PresentableNCategories, as the text now says |

The three planned sections are the design's own record of what it will add to its supplier; at this stage they are not findings. All 32 italic EnhancedDerivedSheaves names of the README occur in that roadmap on main, each in the section it is cited from.

**Sources: the seeded sample (15 targets) and the locators the repair added.** No locator was flagged by the author as unverified. Read at the locator:

- 1.2: HTT Propositions 5.5.7.8 (HTT line 23637, PDF 521–522, printed 503–504) and 5.5.7.10 (line 23652, printed 504); HTT Lemma 5.4.2.4 (line 20018, printed 424); HA Lemma 5.3.2.9(1) and Remark 5.3.2.10 (HA lines 34014, 34020, p. 900); Ara26 Corollary B.6 (Ara26 line 1848); Gest proof of Theorem 2.9 and footnote 9 (Gest lines 584–588, 616, p. 19).
- 1.4: HTT Theorem 5.5.3.18 (line 22180, printed 472), Proposition 5.5.7.6 (line 23611, printed 503), Corollary 5.5.3.4 (line 21976, printed 467); HA Lemma 5.3.2.9(3); Gest Theorem 3.4 (line 742, p. 23).
- 2.3: Gest Proposition 3.8 (lines 879–895, p. 26); HTT Proposition 5.3.5.15 (line 19399, printed 410: finite partially ordered sets, every regular κ; Warning 5.3.5.16 for other finite shapes).
- 2.5: Aok25 Remark 2.9 (line 184), Proposition 2.12 and its proof (lines 219–223).
- 3.4: Gest Definition 3.9 (line 920, p. 27) and the identification on p. 26 (lines 912–917); HA Corollaries 3.4.1.7, 3.4.1.9 (p. 402).
- 4.1: HA Corollary 4.8.5.21 (line 28674, pp. 754–755, conditions (b)–(e) as the README lists them); Theorem 4.8.5.11 and Remark 4.8.5.12 (pp. 749–750); Gest Theorem 3.11 (line 930, p. 27); Aok25 Lemma 2.11 (line 200).
- 4.2: Gest Example 3.12 (line 936, p. 27); HA Proposition 3.2.4.7 (p. 371).
- 5.1: Gest Definition 1.15 (p. 12), the paragraph after Example 3.12 (lines 945–954, p. 27), Remark 4.3 (line 1075, p. 31), Definition 6.1 (line 1712, p. 47); Aok25 Definition 1.2.
- 5.2: Gest Definition 6.1 and footnote 17 (p. 47); Aok25 Remark 2.10 (line 188).
- 5.5: Gest Remark 3.16 (lines 973–982, p. 28).
- 6.2: Gest Lemma 6.3 and its proof (lines 1791–1803, p. 49).
- 7.2: Gest Remark 4.3 (p. 31).
- 8.2: Gest Proposition 4.4, Remark 4.5 and the proof (lines 1081–1099, p. 31); Corollary 4.6 and its proof (p. 32).
- 9.1: Aok25 Definition 1.2 (lines 51–57), Remarks 1.14, 2.9.
- 9.3: Aok25 Definition 4.1 to Example 4.13 (lines 442–558), Lemma 4.17 and its proof (lines 591–609).
- Added by the repair: HTT Corollary 4.4.5.15 (line 14605, PDF 326, printed 308); HTT Proposition 5.4.1.2 (line 19800, printed 419, (4) ⇔ (5) for uncountable κ); Aok25 Lemma 2.4 (lines 139–152); HTT Proposition 5.5.3.8 (printed 468); HA Proposition 4.8.2.18 (p. 722), Example 4.8.1.23 (p. 715); HA Proposition 4.8.1.17 (p. 714; see N01).

All pages agree with the README. Every cited work is in the manifest (6 entries, all certified).

**Adversarial table** (repaired passages, sampled targets, headlines and the targets of the remarks; rows of the first round with computed values are relied on for the rest).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 9.3 α-nilpotence, `Y`, `X` | α = 0; `Y(0)`, `Y(1)`; limit α | `Y(α)(β) = 𝕊` for β ≤ α, else 0; `colim_{β<α} Y(β)` is 𝕊 on `[0, α)`, so `X(α)` is 𝕊 at α only and `X(0) = Y(0)`; 0-nilpotent forces `E(β) = 0` | holds | none |
| 9.3 bound `2^α` | α = 0, successor, limit | α = 0: zero transition maps, 1-nilpotent, `2^0 = 1`; successor: `C(β + γ·2) → C(β + γ)` lifts to the first term and dies one step later, `2^α·2 = 2^(α+1)`; limit: union and monotonicity | holds | none |
| 9.3 witness `Y(2^α)` | β = 1, γ = 1, 2; κ = ω and κ = ℵ₁ | `Y(β)(γ) → Y(β)(0)` is the identity iff γ ≤ β, so γ-nilpotent iff γ > β; `2^n` finite, `2^α` countable for countable α, so `2^α < κ` | holds | none |
| 9.3 F is λ-good, zero cofibre | limit α | `X(α)` is a cofibre of an α-indexed colimit of compacts, λ-compact for λ ≥ κ uncountable; `Y(α)` is an extension of `X(α)` by `colim_{β<α} Y(β)` | holds | none |
| 9.3 Lemma 4.17 | Kan extensions; D α-nilpotent, α < κ | both extensions are by zero; `lim_{κ^op} D = 0` since D is a product of one-point diagrams, each with zero limit; gluing map zero | holds | none |
| Conventions `t₀ ⊣ p` | unit, counit | `t₀ ≫ p = id`; `p ≫ t₀ = const_0 → id` since `0 ≤ i`; under `Fun(−, Ani)`: `const ⊣ ev_0`, and `p ⊣ t₁` gives `ev_1 ⊣ const` | holds; matches the last Check of §7.4 | none |
| 1.1 idempotents at ℵ₀ | `Idem`, `Idem^▷` | `Fun(Idem, −)` preserves split realizations; HTT 4.4.5.15 (a) ⇔ (b) | holds | none |
| 1.2 Gabriel–Ulmer | κ = ℵ₀ without idempotent completeness | finite spectra of even Euler characteristic: X is a retract of `X ⊕ ΣX`, same `Ind` | holds | none |
| 1.4 colimit as limit | `C_n = Ani^n` | limit `Ani^ℕ` contains `(∗)_i`; the union does not | holds | none |
| 1.5 product against coproduct | `∏_I Ani`, `\|I\| ≥ κ` | `(∗)_I = colim_J e_J`, maps `(∗)_I → e_J` empty for `J ≠ I`; a fully faithful comparison would factor the identity through some `e_J` | holds | none |
| 2.3 comparison | `Fun(Bℕ, Ani)` at ℵ₀; `⊔_I Ani`, `\|I\| ≥ κ` | free ℕ-anima: compact, underlying anima ℕ not compact; `Ind_κ(∏_I Ani^κ) ≠ ∏_I Ani` | both hypotheses needed, as stated | none |
| 2.5 compactness across cardinals | `Ani`, κ < λ; generators | `Fun(Δ[1], Ani)` is the free object at both cardinals; μ-compact = retract of μ-small colimit of these; diagonal `C → ⊕_I C` with `\|I\| = κ` | holds | none |
| 3.3 compact algebras | `k[x_i : i ∈ I]`, `\|I\| ≥ ℵ₁`; free algebra on 𝕊 at ℵ₀ | uncountable dimension and not countably presented; `⊕_n Σ^∞_+ BΣ_n` not compact | holds for uncountable κ; fails at ℵ₀ as the Check says | none |
| 3.4 linear categories | `C = Ani`; `C = Sp` | `Mod_Ani(Pr^L_κ) = Pr^L_κ`; internal Hom for κ-compact M is `Fun^L_{Sp}(M, N) = Fun^L(M, N)` | holds | C02 uses it |
| 4.1 embedding | `CAlg(D(ℚ))`; `D(ℤ[x_1, x_2, …])` | 3 variables against 4, so the coproduct is no algebra structure of `Pr^L_κ`; ℤ with all `x_i = 0` is extended from no `D(R_m)` (on an extended module `x_{m+1}` is injective on homology) | holds | none |
| 4.2 relative tensor | `B = B′ = k[x]`; `B′ = A` | `D(k[x, y])` against `D(k[x] × k[x])`; both sides `Mod_B(C)` | holds | none |
| 5.1 tower | n = 0, 1; unit | `Ani → 1Pr`, `S ↦ Fun(S, Ani)`; `Mod_{(n−1)Pr}(nPr) = nPr`, so `End_{nPr}(1) = (n−1)Pr` by full faithfulness | holds | none |
| 5.2 embeddings | `M = ℤ`; `Sp` | `Mod_ℤ(Ani) = Fun(Bℤ, Ani)` with unit the free ℤ-anima, endomorphisms ℤ; `∅ ≠ ∗` in every `Mod_M(Ani)` | holds | none |
| 5.3 colimit | initial and terminal sequences | `(∗, Ani, 1Pr, …)`; `(∗, 0, 0, …)` with `End_0(1) = ∗` at level 1 and 0 above | holds | none |
| 5.4 dominance | free modules | `2Pr_λ` generated by `Pr_λ ⊗ Fun(Δ[1], Ani)`; object-wise: `E ⊠ m = Ani ⊠ (E_0 ⊗ m)` for E from `Pr_κ` | true; the cited example is the object-wise form | C01 |
| 5.5 compact objects | levels 1, 2; `k[x_i]`, `\|I\| ≥ ℵ₁` | `(1Pr)^κ = 1Rex^κ_κ`, `(2Pr)^κ = Mod_{1Rex}(Rex_κ^κ) = 2Rex^κ_κ`; unit ℵ₁-compact, underlying space of dimension `\|I\|` | holds | none |
| 6.1 dualizable objects | `Ani`; `Ani^S` in `Pr^L_κ` | first triangle composite constant; coevaluation `∗ ↦` indicator of the diagonal is κ-compact iff `\|S\| < κ` | holds | none |
| 6.2 full faithfulness | X arbitrary, Y dualizable; `Sp → Mod_{𝕊[1/p]}` | `Map(FX, FY) = Map(X ⊗ Y^∨, G1)`: only Y needs a dual; ℤ against `ℤ[1/p]` | holds, slightly more general than the source | none |
| 6.3 Check `R = 1 × 1` | `V = Ani`; `V = D(k)` | `∗ × ∗ = ∗`, `Mod = Ani ≠ Ani × Ani`; `D(k × k) = D(k)²`, pairing `a_11 ⊕ a_22` | false for `Ani` | R01 |
| 6.4 route | C κ-compact in `Mod_{Sp}(Pr^L_κ)` | §2.3 asks κ-compactness in `Pr^L_κ`; §3.4 with `C = Sp` gives the internal Hom directly | statement holds; route cites the wrong section | C02 |
| 7.1 2-cells of `h₂^κ` | n = 3, `M = 2Pr`, `X = Y = 1Pr` | `Map_E(f, g) = Map_{1Pr}(Ani, Hom_E(f, g)) = (Hom_E(f, g)^κ)^≃`; all anima against κ-compact anima | holds | none |
| 7.2 functoriality | `Φ = − ⊗ E`, E not κ-compact; forgetful `nPr → kPr` | `Ani → Hom(E, E)` sends `∗` to `id_E`, a κ-good functor, so the induced map is a morphism of `1Pr`; underlying ∞-categories of the internal Homs agree, so objects and 1-cells do | holds | none |
| 8.2 criterion | Gest's applicative form; diagonal for V stable and `V = Ani`; `D(k) → D(k[x])` at n = 2 | `η : 𝟙 X ⟶ F ≫ F^R` is `id → F^R F`; stable: right adjoints `a ⊕ b`, `(a, 0)`; `Ani`: `a × b` fails coproducts, `(a, ∗)` fails `∅`, left adjoints `a ⊔ b`, `(a, ∅)` are κ-good; `(∏_ℕ k) ⊗ k[x] ≠ ∏_ℕ k[x]` | holds | none |
| 9.1 colimit over κ | n = 0, 1 | constant at `Ani`; *PrL*, which is not locally small | holds, but not in the ambient category named | R02 |
| 9.2 `REX_K` | constant `BG`-diagram at `Ani`, G free on K generators | with local smallness: no colimit (a `g ≠ 1` acts trivially on the universal object, a finite quotient separates it); without: the K-compact objects of `Fun(BG, ANI)` | false for the object as defined | R02 |
| 9.4 route | ordinal against cardinal sum | `ω₁ + ω₁ ≠ ω₁` as ordinals; `\|ω₁ + ω₁\| = ℵ₁` | unclear as written | C03 |
| headline: module categories | `Ani`, `D(R)` at ℵ₀; `Fun(BC_p, Sp)` | hypothesis holds for the first two; unit not compact for the third (`∏_ℕ ℤ/p` against `⊕_ℕ ℤ/p`) | holds | none |
| headline: self-membership | κ = ℵ₁; κ weakly inaccessible | shapes `∅`, span, countable set; index poset of size κ, κ-filtered | holds | none |

**Downstream use.**

- Downstream use: the module-category embedding as RationalAnalyticPrismatization §0.1 states it, 5 clauses: C a commutative algebra of `Pr^L_κ` → Layer 3 standing hypothesis, §3.1; `CAlg(C)` → §3.3; `CAlg(Mod_C(Pr^L_κ))` → §3.4; fully faithful with right adjoint `End_D(1)` → §4.1 (EnhancedDerivedSheaves §E5:abstract.2 for `Mod_A`); a morphism of `Pr^L_κ` → §4.1 with §§1.1, 3.5.
- Downstream use: "f has a right adjoint in `A_{m+1}`" of RationalAnalyticPrismatization §§0.3–0.4 and "adjoint in `Pr_X`" of AnalyticStacks §7.3, 4 clauses: `A_{m+1}` an object of `(m+1)Pr`, m ≥ 1 → §5.1; its 1-morphisms and 2-morphisms, in the source's sense (morphisms of the ∞-categories, so κ-compact cells) → §7.1 (`h₂^κ`) with §7.3; adjunction → Mathlib `CategoryTheory.Bicategory.Adjunction`; a V-linear colimit-preserving right adjoint at level two → §7.4.
- Downstream use: the ambidexterity criterion as RationalAnalyticPrismatization §0.4 applies it, 4 clauses: an object of `nPr`, n ≥ 3 → §5.1; F with a right adjoint → §7.1; unit and counit with right adjoints in the endomorphism objects → §8.2 (i) with §7.1 for `h₂(End_M(X))`; conclusion `F^R ⊣ F` → §8.2, in `h₂` and in `h₂^κ`.

**Headline theorems.** Four, from the Summary: self-membership (§§2.1, 2.2, 2.4), module categories and the tower (§§4.1, 5.2), ambidexterity (§8.2), size (§§9.2, 9.4). Each is stated in its layer with the hypotheses of the Summary. None is statable at the pins, for the reason the Summary gives; there is no Lean file to hold padding.

**Duplication audit.** By object: κ-compact objects, *PrL*, *PrR*, the tensor product, algebras and modules are cited from EnhancedDerivedSheaves; `Ind_κ` and `Cat∞` from GeneralizedCohomology §2.11; bicategories and adjunctions from Mathlib. The three planned supplier sections are stated in no roadmap on main. No id this README cites is dropped by an open pull request, no other open pull request changes this roadmap, and it is not a second copy of a roadmap on main.

Overlap check: read EnhancedDerivedSheaves, RationalAnalyticPrismatization, AnalyticStacks (main) and QuasicoherentSheavesOnPrestacks (open); `Pr^L_κ`, Gabriel–Ulmer duality, `A ↦ Mod_A(C)`, the tower and the ambidexterity criterion are stated here and in RationalAnalyticPrismatization §§0.1, 0.4 for its uncountable κ (the triage of this roadmap records an operator decision that this roadmap takes them over; put to the human reviewers); `StRing` is RationalAnalyticPrismatization's and §5.3 now says so; `A ↦ Mod_A` over `D(ℤ)` is QuasicoherentSheavesOnPrestacks §1.2, a special case not consumed; AnalyticStacks §§7.2–7.3 state cases for their κ and own nothing shared.

**Copyright and arrangement.** Thirteen passages set beside the source: the route of §2.5 against the proof of Aok25 Proposition 2.12; the definition of `T_κ(S)` against Aok25 Definition 4.1; the nilpotence passage of §9.3 against Example 4.13; the route of §4.1 against the proof of Aok25 Lemma 2.11; §8.2 against Gest Proposition 4.4 and its proof; §6.2 against Lemma 6.3; §5.1 against Remark 4.3; the route of §1.1 against the proof of Theorem 2.9; the route of §2.4 against the sketch of Proposition 2.11; §5.3 against Definition 3.13 and Remark 3.14; the route of §1.3 against the proof of Proposition 3.3; the route of §9.4 against the proof of Theorem 4.14; the conditions of §4.1 against HA Corollary 4.8.5.21. All are the README's own statements. The closest is the route of §2.5, which has the same four steps as Aoki's five-line proof (a set of cardinality κ, coproduct equals product, the diagonal, the factorization); the longest run shared is six words and the argument has no other order, so I do not count it as copying. Arrangement: Gest's Lectures II, III, IV and VI do not map onto the layers (Layer 1 joins the proof of Theorem 2.9 with Lecture III's limits and colimits; Layer 2 places Theorem 2.9 after them, as §2.1 needs §1.4; Layer 6 draws on Lectures IV and VI; Layers 7–8 split §4.2 of Lecture IV; Layer 9 is Aoki's §§2.3 and 4).

Source independence: 13 passages compared with 3 sources (Gest, Aok25, HA), none shared beyond formulas and one forced four-step argument; largest share Gest, about 57 of 175 locators; contents compared with Gest: independent.

Research link: Layers 0–5 are the fixed-κ presentable n-categories of Aoki (2025) and of Scholze's 2026 lecture notes on joint work with Stefanich, on which Stefanich rings and Gestalten are built; Layer 9 is Aoki's comparison with Stefanich (2020) and his disproof of Stefanich's Conjecture 5.5.1 for n = 2. Rests on the README's sources, read.

## Not verifiable

- Elaboration and the one-tactic probe: no `Suggested.lean` at the design stage.
- Campion's note, cited by Gest for Theorem 2.9 and Proposition 2.11, is not a source of the README and was not read; the README rests on Aok25 Proposition 2.3 and on Gest's sketch.
- Henry's paper, which Aok25 Remark 3.3 cites for the optimality of the bounds repeated in §1.3, was not read; the README cites the remark, which says so.
- The coherence of the bicategories of §§3.5, 7.1–7.3 and 8.1 (built from enrichment up to homotopy) was checked on cells, directions and the instances above, not as a construction.
- The three planned supplier sections exist only as the design's description; their text is reviewed when it is written.

## Source issues

- **Misprint** in Aok25 at Example 4.13, printed p. 12: the source says the constant diagram `Y(0)` is not α-nilpotent; it should be a representable `Y(β)` with β at least the bound, since `Y(0)` is supported at 0; affects the proof.
- **Misprint** in Aok25 at the proof of Proposition 4.16, printed p. 12: the source says that as ordinal addition `λ + λ = λ`; it should be that the ordinal `λ + λ` has cardinality λ; affects nothing.
- **Error** in Aok25 at Remark 2.10 and Lemma 2.11, printed p. 5: the source says `Mod_(−)(C)` is a morphism in `CAlg(Pr_κ)`; it should be a morphism of `Pr_κ` preserving coproducts, `CAlg(C)` with its coproduct being no algebra of `Pr_κ`; affects nothing.
- **Gap** in Gest at Proposition 3.8, p. 26: the source says the two internal Homs agree for every κ-compact C; its proof uses that κ-small limits agree, which needs κ uncountable, and at `ℵ₀` it fails for `Fun(Bℕ, Ani)`; affects a stated result.
- **Misprint** in Gest at Remark 3.16, p. 28: the source says the κ-compact objects of `nPr` are `Ind_κ(nRex^κ_κ)`; it should be `nRex^κ_κ`, with `nPr` its `Ind_κ`; affects nothing.

## For the human reviewers

- Scope: the source with the largest share of locators, Gest, is unpublished lecture notes (author page, February 2026, no arXiv version); the results taken from it are also in Aok25 (arXiv, 2025), HTT and HA.
- Ownership: RationalAnalyticPrismatization §§0.1 and 0.4 on main state `Pr^L_κ`, the embedding, the tower and the ambidexterity criterion as their own targets; this design restates them in general (`design/README.md`, Scope table), following the operator decision recorded in `target.md`.
- Ownership: PresentableInfinityCategories §§5.3–5.5 (an open pull request, not among the pull requests whose files I was given) plans `Pr^L_κ`, `Pr^R_κ` and their duality on other carriers; the design names the coincidence and cites neither way.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1e468f0a6d32247e4c76ed82bfcb86cd7702c997", "job": "REV-DESIGN-PresentableNCategories~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
