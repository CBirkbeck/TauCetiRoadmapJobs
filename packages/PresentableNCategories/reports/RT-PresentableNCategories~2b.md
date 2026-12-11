<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31357#issuecomment-7635570132 -->
Red team round 2 pass b (claude) of 16ee815

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources (the routes of §§1.1, 2.5, 4.1, 6.2, 8.2 and 9.4, the definitions of §§0.2 and 3.5 and the statement of §1.5, against Gest and Aok25; statements of §§2.4 and 4.1 against HTT and HA), none shared beyond formulas and runs of six words; the closest is the route of §2.5 beside the proof of Aok25 Proposition 2.12 (Aok25 line 221), a three-step argument the mathematics forces; largest share Gest, 68 of 204 source mentions; contents compared with Gest (Lectures II–IV, VI): independent, Layers 0–2 regroup Lectures II–III by dependency, Layer 6 joins Lecture VI's Lemma 6.3 to Lecture IV and its appendix, Layer 7 has no counterpart, Layer 9 is from Aok25, and the order of Layers 0–5 is forced by the needs lines of §§1.2, 2.1, 3.4, 4.1 and 5.1.

**Research link:** Layers 0–8 are the categorical foundations of Scholze–Stefanich's Gestalten (Scholze, lecture notes 2026) in the fixed-κ form of Aoki (2025); Layer 9 is Aoki's comparison with Stefanich (2020) and his disproof of Stefanich's limit conjecture. RationalAnalyticPrismatization Layer 0 and AnalyticStacks state cases. Rests on the README and on Gest and Aok25 as read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; three small corrections and two format notes, none blocking. The five findings of round 1 are
repaired at this head, and the statements the repair added (§1.1's bullet on idempotents, the five statements
and routes of §2.4, the complete Segal half of the unit E0.9) were recomputed and hold. No new finding (S-series
empty).

## Round 1 findings at this head

| round-1 finding | state | witness at 16ee815 |
| --- | --- | --- |
| pass a, F01: §2.4's successor-cardinal headline rested on a sketch and a step that assumed the conclusion | repaired | §2.4 (README lines 493–542) now says "Gest gives only a sketch of proof; the following statements, which this section proves, carry the argument" and states *Localizations*, *`Cat∞`*, *Colimit shapes*, *Smaller cardinals* with routes. Recomputed: `L_W E` is the pushout of `⊔_W Ani ← ⊔_W Fun(Δ[1], Ani) → E` (pullback of right adjoints = objects x with `Map(b, x) → Map(a, x)` invertible); `N(Δ)` has countably many nondegenerate simplices, so `Fun(N(Δ)^op, Ani)` is κ-compact for uncountable κ; for `κ = ν⁺`, `Rex_κ = Cat∞({∅, Λ²₀, ν})`, three κ-small shapes. |
| pass a, F02: the limit-cardinal half cited §0.4 and §2.5 for something neither says; "retract of none" had no argument | repaired | the *Limit cardinals* statement and its route (lines 507–508, 544–559). Recomputed: fewer than κ edges, each bounded by some `μ_e < κ`, sup below κ by regularity; `Pr^L_{λ⁺}` has only 0 as λ-compact object (§2.5), so the identity factors through no `Pr^L_λ`; each `Pr^L_λ` is κ-compact by *Smaller cardinals*, so a retract of one would be κ-compact. |
| pass a, F03: the route of §1.1 at ℵ₀ used unowned facts on the walking idempotent and split realizations | repaired | fourth bullet of §1.1 (lines 276–282) with HTT Definition 4.4.5.2, Proposition 4.4.5.12, Corollaries 4.4.5.14–4.4.5.15 and HA Remarks 4.7.2.3–4.7.2.4, all opened (HTT lines 14405, 14576, 14592, 14605; HA lines 25827, 25833) and saying what the bullet says; the needs line lists them "as stated in this section". |
| pass b, F01: the Example of Layer 9 gave `Dom_{ℵ₁}` as a fibre product of the wrong objects | repaired | lines 1417–1418: "the fibre product of `Fun(Δ[1], Pr^L_{ℵ₁,st})` and the zero ∞-category 0 over `Pr^L_{ℵ₁,st}`, along `cofib` and `0 → Pr^L_{ℵ₁,st}`"; `0 → C`, `C ≠ 0`, has cofibre C and is excluded, as in the first Check of §9.4. |
| pass b, F02: the needs line of E0.9 credited §E0.5 with colimits and generation of `Cat∞` | repaired | the unit's needs line now reads "§E0.5 (the supplied `Cat∞`) … `GeneralizedCohomology` G2.11 (u-small colimits of `Cat∞` computed as homotopy colimits; generation of `Cat∞` by `Δ[0]` and `Δ[1]` …), consumed through `BordismFormalGroups` F6.5"; GeneralizedCohomology §2.11 on main has both ("has all small colimits and is generated under them by Δ[0] and Δ[1]" in its API list). |

The small corrections and notes of round 1 (pass a C01–C04, N01; pass b C01–C04, N01–N03) are all present at
this head: §4.1's Checks name Aoki and read "Taking `1Pr` in place of …"; §2.3 says the source states the
comparison without the restriction; §2.4 says "presented by the `Δ[n]`"; §7.4 and Layer 7's Example say
"biequivalent"; §0.1 cites "the proof of HTT Corollary 4.2.3.11" and Remark 5.3.4.16; the `CAlg(nPr)` clause is a
bullet of §5.1; the Conventions fix the two meanings of `nPr`; §3.1's needs line names §E5:presentability.6. No
repair introduced an error that I could find; the three corrections below are in text that round 1 did not
change.

## C01 — §5.1 calls the right adjoint of `Ani → 1Pr` a forgetful functor and concludes that an object of `nPr` is one of `kPr` for every k ≤ n

For n ≥ 1 the right adjoint of `nPr → (n+1)Pr` (extension of scalars along `(n−1)Pr → nPr`) is restriction of
scalars, which keeps the underlying ∞-category: forgetful, as §5.1 says (lines 839–840). The bottom map
`Ani → 1Pr`, `S ↦ Fun(S, Ani)`, has right adjoint `C ↦ Map_{Pr^L_κ}(Ani, C) ≃ (C^κ)^≃` (§0.2): on `C = Ani` it
gives the anima of κ-compact anima, not `Ani`. So "an object of `nPr` is also one of `kPr` for k ≤ n" holds for
1 ≤ k ≤ n only, and §7.2 already uses it only for k ≥ 2. The sentence follows Gest Remark 4.3 (Gest line 1075),
which has the same looseness. Say "for 1 ≤ k ≤ n", and that the right adjoint of `Ani → 1Pr` is
`C ↦ (C^κ)^≃`.

## C02 — The route for the last statement of §3.3 covers commutative algebras only

The statement (lines 677–680) is for commutative and for associative algebras; its route (lines 682–685) says
that κ-small coproducts of algebras "are filtered colimits of finite tensor products". That is Proposition
3.2.4.7 of HA for `CAlg(C)`; in `Alg(C)` the coproduct is the free product: in `D(ℚ)`, `ℚ[x] ⊔ ℚ[y]` is the
free algebra `ℚ⟨x, y⟩`, not `ℚ[x, y]`. The associative statement is still true (`ℚ⟨x, y⟩` has countable
dimension), by an argument that needs no formula for coproducts: a κ-small colimit of algebras `A_i` is the
geometric realization of the free algebras on the colimits in C of the underlying objects of the
`Free^k(A_i)`, and the free associative algebra `⊕_n X^{⊗n}` on a κ-compact X is a countable colimit of
κ-compact objects. One clause saying that the coproduct step is for `CAlg(C)` and that `Alg(C)` goes by the
monadic resolution would do. Nothing downstream uses the associative case (§§5.5, 6.3 use the commutative one).

## C03 — The second Check of §9.2 invokes §2.5 for an ∞-category §2.5 does not treat

The Check (lines 1309–1311) says that the ∞-category of presentable ∞-categories of universe v has only the
zero ∞-category as K-compact object "by §2.5, applied in universe v with K in the role of κ". The second
statement of §2.5 is about objects of `Pr^L_λ` for a regular λ > κ; the ∞-category in the Check is the union of
all the `Pr^L_λ` of universe v and is `Pr^L_λ` for no λ. The claim is true, and by §2.5's *route*: there all
v-small products are the naive products, which are also the coproducts, so for `|I| = K` the diagonal
`C → ⊕_I C` exists and a K-compact C factors it through fewer than K summands, forcing `C = 0`. Write "by the
argument of §2.5".

## N01 — The module docstring could name the operad maps the pin has

`Suggested.lean` lists among what the pins lack "commutative algebras and module ∞-categories in a symmetric
monoidal ∞-category". The pinned Tau Ceti has maps of ∞-operads (`SSet.InfinityOperad.Hom`) and the ∞-operads of
associative algebras and of left modules (`TauCeti.LM.infinityOperad`), so a single algebra or module object can
be written; what is missing is the ∞-categories `CAlg(C)`, `Mod_A(C)` and `Mod_C(Pr^L_κ)`, which every headline
needs. One clause would keep a reader from thinking the sentence overlooks them.

## N02 — "Downstream consumers" lists two roadmaps that consume nothing here

RationalAnalyticPrismatization and AnalyticStacks are on main and cite nothing from this roadmap; the two
bullets say so honestly ("the sections here … are the ones it would cite"). A heading such as "Roadmaps that
state cases of these results" would match the text; see also the last section.

## Questions for the author

- §1.3, "The bound `max(ℵ₁, κ)` for pullbacks is optimal (Aok25 Remark 3.3)": the remark only refers to a
  paper that is not among the sources. Is a counterexample at `κ = ℵ₀` (a pullback of compactly generated
  ∞-categories along compact-preserving functors that is not compactly generated) meant to become a Check?

## Dependency check

    depcheck: 28 roadmaps, 123 edges, 0 problem(s)

No UPWARD or CYCLE line. The roadmap stands in the merge order after AnalyticStacks and
RationalAnalyticPrismatization, which it names without consuming; its suppliers EnhancedDerivedSheaves and
GeneralizedCohomology are on main.

## Supplier citations of the sections (all sections are new)

EnhancedDerivedSheaves and GeneralizedCohomology were both read on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | EnhancedDerivedSheaves §E0.8 (*IsKappaCompact*, *IsKappaAccessible*, *IsPresentable*) | yes | yes | κ-accessible = κ-filtered colimits and a small generating subcategory of κ-compact objects; presentable = accessible with small colimits |
| 0.1 | EnhancedDerivedSheaves §E3.2 (*representable_iff_preservesLimits*) | yes | yes | "presentable categories admit all small limits" |
| 0.1 | EnhancedDerivedSheaves §E5:presentability.1 (*compactObjects*) | yes | yes | `C^κ` |
| 0.1 | GeneralizedCohomology §2.11 (`Ind_κ`, universal property) | yes | yes | `Ind_κ(C)` inside presheaves, universal property, compact-representable comparison |
| 0.2 | EnhancedDerivedSheaves §E5:presentability.2 (*PrL*, *presentableLeftFunctors*) | yes | yes | |
| 0.2 | EnhancedDerivedSheaves §E5:presentability.3 (*rightAdjoint_preservesKappaFiltered_iff*) | yes | yes | adjunction of presentable ∞-categories with κ-accessible source |
| 0.2 | GeneralizedCohomology §2.11 (universal property of `Ind_κ`) | yes | yes | |
| 0.3 | EnhancedDerivedSheaves §E5:presentability.2 (*PrR*, `PrL ≃ PrRᵒᵖ`), §E5:presentability.3 | yes | yes | |
| 0.3 | EnhancedDerivedSheaves §E3.2 (*adjointFunctorTheorem*) | yes | yes | accessible limit-preserving functors have left adjoints |
| 0.4 | EnhancedDerivedSheaves §E0.8 (*IsAccessibleFunctor*), §E3.2 | yes | yes | |
| 1.1 | EnhancedDerivedSheaves §E0.5 (`Cat∞`) | yes | yes | `Cat∞` with core mapping spaces |
| 1.1 | EnhancedDerivedSheaves §E5:abstract.4 (*idemCompletion*) | yes | yes | `Idem(C)` as retracts of representables |
| 1.1 | EnhancedDerivedSheaves §E5:abstract.5 (*barrBeckLurie*) | yes | yes | conservative G and G-split realizations |
| 1.1 | EnhancedDerivedSheaves §E0.8 | yes | yes | |
| 1.1 | GeneralizedCohomology §2.11 (`Cat∞` has small colimits, generated by `Δ[0]`, `Δ[1]`) | yes | yes | in its API list |
| 1.1 | EnhancedDerivedSheaves §E0.9 | added by this package | yes | unit *catInfty_kappaCompact*, *catInfty_compactlyGenerated* |
| 1.2 | GeneralizedCohomology §2.11 (`Ind_κ`, compact-representable comparison) | yes | yes | |
| 1.2 | EnhancedDerivedSheaves §E5:presentability.1 (*indCompactComparison*), §E5:abstract.4 | yes | yes | the case κ = ω |
| 1.3 | EnhancedDerivedSheaves §E5:presentability.2 (*presentable_limit*) | yes | yes | limits in *PrL* computed in `Cat∞` |
| 1.3 | EnhancedDerivedSheaves §E0.4 (*IsFinal*, *isFinal_iff_colimit*) | yes | yes | |
| 1.4 | EnhancedDerivedSheaves §E5:presentability.2 (*presentable_limit_right*) | yes | yes | limits in *PrR* computed in `Cat∞` |
| 2.1 | EnhancedDerivedSheaves §E0.9, §E5:presentability.3 | added; yes | yes | |
| 2.2 | EnhancedDerivedSheaves §E0.9 (`Δ[1] × Δ[1]` compact) | added | yes | named among the finite simplicial sets of the unit |
| 2.2 | EnhancedDerivedSheaves §E5:presentability.2 (*presentableTensor*, *presentableTensorUniversal*), §E5:abstract.1–.2 | yes | yes | |
| 2.2 | GeneralizedCohomology §2.11 (monoidal Ind by Day convolution) | yes | yes | |
| 2.3 | EnhancedDerivedSheaves §E5:presentability.7 | added by this package | yes | `FunL(C, D)` presentable, exponential of D by C |
| 2.4 | EnhancedDerivedSheaves §E0.9 (κ-compact objects; complete Segal presentation) | added | yes | *catInfty_completeSegal*: fully faithful, filtered colimits, local for countably many maps between `ω₁`-compact presheaves |
| 2.4 | EnhancedDerivedSheaves §E3.2 (*accessibleLocalization*) | yes | yes | S-local objects of a presentable C, accessible left adjoint |
| 3.1 | EnhancedDerivedSheaves §E5:abstract.2; §E5:presentability.6 (Check only) | yes | yes | *kappaFiltered_limit_interchange_spectra* |
| 3.2 | EnhancedDerivedSheaves §E5:abstract.2 (*leftModuleObjects*, *moduleObjects*, *extensionScalars*, *moduleUnit*) | yes | yes | |
| 3.2 | GeneralizedCohomology §2.11 (relative adjunctions) | yes | yes | stated there for lax monoidal right adjoints over a simplicial base; the lax linear case is the same construction over the module operad |
| 3.3 | EnhancedDerivedSheaves §E5:abstract.2 (*operadicAlgebras*, *commutativeAlgebras*, *algebraForget*) | yes | yes | |
| 3.4 | EnhancedDerivedSheaves §E5:presentability.2 (*presentableTensor*, *categoricalModuleBaseChange*), §E5:abstract.2 | yes | yes | `M ⊗_C RMod_A(C) ≃ RMod_A(M)` |
| 3.5 | EnhancedDerivedSheaves §E3.2 (*adjointFunctorTheorem*), §E5:abstract.2 | yes | yes | |
| 4.1 | EnhancedDerivedSheaves §E5:abstract.2 (*moduleObjects*), §E5:presentability.2 (*categoricalModuleBaseChange*) | yes | yes | |
| 4.2 | EnhancedDerivedSheaves §E5:presentability.2 (*categoricalModuleBaseChange*) | yes | yes | |
| 6.1 | EnhancedDerivedSheaves §E5:abstract.1 | yes | yes | symmetric monoidal ∞-categories |
| 6.3 | EnhancedDerivedSheaves §E5:presentability.2 (*categoricalModuleBaseChange*) | yes | yes | |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.2 (*spectra*, *presentableTensor*), §E5:presentability.4 (*IsDualizablePresentable*) | yes | yes | |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.8 | added by this package | yes | `Sp` idempotent; `Sp`-modules = stable; every colimit-preserving functor of stable ones is `Sp`-linear |
| 7.4 | GeneralizedCohomology §2.11 (relative adjunctions) | yes | yes | as for §3.2 |
| 9.1 | GeneralizedCohomology §2.11 (colimits in `Cat∞`, universe u + 1) | yes | yes | nested universes are part of §2.11 |
| 9.3 | EnhancedDerivedSheaves §E3.1 (Kan extensions), §E0.4 (stability) | yes | yes | |
| 5.3 (prose) | RationalAnalyticPrismatization §0.1 (`StRing`) | yes | yes | defined there as the same colimit, for its uncountable κ |
| unit E0.9 | EnhancedDerivedSheaves §E0.5, §E0.8 (*IsKappaCompact*, *IsKappaAccessible*, *IsPresentable*, *presheaf_isPresentable*) | yes | yes | |
| unit E0.9 | GeneralizedCohomology G2.11, through BordismFormalGroups F6.5 | yes | yes | the form in which EnhancedDerivedSheaves already cites it |
| unit E5:presentability.7 | *PrL*, *presentableTensor*, *presentableTensorUniversal*, *isPresentable_iff_accessibleLocalization* | yes | yes | all in EnhancedDerivedSheaves §§E0.8, E5:presentability.2 |
| unit E5:presentability.8 | *spectra*, *stabilization*, *sigmaInfinity*, *commutativeAlgebras*, *leftModuleObjects* | yes | yes | all in EnhancedDerivedSheaves §§E5:presentability.2, E5:abstract.2 |

Scope notes, opened at the heads: PresentableInfinityCategories §§5.3–5.5, 5.8 and 6.7.1 and
AccessibleInfinityCategories §8.4 (one open pull request), QuasicoherentSheavesOnPrestacks §§1.2, 1.5 (open),
AnalyticStacks §§0.7, 7.2–7.3 and RefinedTraceMethods §4.1 (main) exist with the subjects the README gives them.

## The supplier additions

The three units (`additions/`, ids E0.9, E5:presentability.7 and .8) were reviewed like the rest. Each stands in
the layer whose subject it is, after that layer's last unit on main (E0.8; E5:presentability.6), in the form of
those units (a `###` heading, bold statements with their proposed names, Checks, route, needs line); none of
the three ids occurs in the supplier on main; no unit carries a record line, a gap or hidden text. Every source
locator in them is one this roadmap's README gives (HTT Propositions 5.4.1.2, 5.5.3.8, 5.5.7.11; HA Proposition
A.7.10, Remark A.7.11, Example 4.8.1.23, Remarks 4.8.1.18 and 4.8.1.24, Proposition 4.8.2.18), and each was
opened and says what the unit says. The supplier's `Suggested.lean` carries no signature for the sections of
these layers, so no declaration is owed. Their eleven Checks were recomputed (table below).

## Suggested.lean

The file declares nothing: a module docstring and an empty namespace, one import, no `set_option`, no `sorry`.
There is therefore no table of elaborated signatures to compare.

| headline (README Summary) | sections | statable at the pins? | what is missing (checked by grep at the pins) |
| --- | --- | --- | --- |
| `Pr^L_κ` is κ-compactly generated, a commutative algebra in itself, κ-compact in itself for successor κ; Gabriel–Ulmer duality | §§1.2, 2.1, 2.2, 2.4 | no | no κ-compact object, accessible or presentable quasicategory, no `Ind_κ`, no *PrL* under the quasicategory files of the pinned Tau Ceti (which stop at `SSet.HasCardinalFilteredColimits`, `SSet.PreservesCardinalFilteredColimits`, `SSet.IsLocallySmall`) |
| the module-category embedding and the tower | §§4.1, 5.1–5.2 | no | no quasicategory of algebras or modules (only `SSet.InfinityOperad.Hom`, N01) |
| the ambidexterity criterion | §8.2 | no | the bicategories `h₂M`; in Mathlib's `CategoryTheory.Bicategory` alone the adjoints of unit and counit have no home |
| comparison with Stefanich; the missing pullback | §§9.2, 9.4 | no | the above, and colimits of large quasicategories over the regular cardinals |

The docstring names each of the four with its missing carrier. Nothing is stated in their place, so there is no
stand-in and no padding. Library declarations the README names, all found at the pins: `SSet.Quasicategory`,
`SSet.QCat.bicategory`, `CategoryTheory.Bicategory.Adjunction` and its `comp` (`f₁ ≫ f₂ ⊣ g₂ ≫ g₁`),
`CategoryTheory.Pseudofunctor.mapAdjunction`, `CategoryTheory.ExactPairing` (coevaluation `𝟙 ⟶ X ⊗ Y`,
evaluation `Y ⊗ X ⟶ 𝟙`, as §6.1 uses it), `Cardinal.IsRegular`, `Cardinal.univ` (with
`Cardinal.IsInaccessible.univ`, so K of §9.2 is regular), `SSet.spaces`, `SSet.catInfty`, `SSet.IsLocallySmall`,
`SSet.IsCardinalFiltered`, `SSet.HasCardinalFilteredColimits`, `SSet.PreservesCardinalFilteredColimits`,
`SSet.HasColimitsOfSize`, `SSet.SymmetricMonoidal`, `SSet.InfinityOperad`, `TauCeti.Biequivalence`.

## The adversarial pass

One row per section; "result" is against the README's statement.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, adjunction witness | `p : Δ[1] → Δ[0]`, `t₀`, `t₁` | `Hom(p i, ∗) = Hom(i, 1)`: both one point, so `p ⊣ t₁`; `Hom(0, i) = Hom(∗, p i)`, so `t₀ ⊣ p`; `p ⊣ t₀` would need `1 ≤ 0` | holds | none |
| §0.1 equivalences and Checks | `Ani`; discrete ℕ at ℵ₀ and ℵ₁ | identity of ℕ factors through no finite subset; ℕ is a countable coproduct of points | holds | none |
| §0.2 `Pr^L_κ`, mapping anima | `X ↦ X × A`, A infinite | point ↦ A, compact only if A finite; κ-good iff `|A| < κ` | holds; faithful, not full | none |
| §0.3 `Pr^R_κ` | `Ab → Set`; `∏_ℕ` on `D(ℤ)` | free functor keeps finite generation; `∏_ℕ` fails on `⊕` (π₀: `⊕_ℕ` against `∏_ℕ`) | holds | none |
| §0.4 change of cardinal | κ = ℵ₀, λ = ℵ₁, `X × ℕ` | ℵ₁-good, not ℵ₀-good | inclusion not full | none |
| §1.1 `Rex_κ`, monadicity, `Idem` | finite sets; nonempty finite sets; `Δ[0] ⊔ Δ[0]` | coproduct in `Rex_{ℵ₀}` is `0 × 0 = 0 = Δ[0]`; in `Cat∞` two points, no initial object | G does not preserve coproducts | none |
| §1.2 Gabriel–Ulmer | finite spectra of even Euler characteristic | χ(𝕊) = 1; `X ⊕ ΣX` has χ = 0; `Ind` of the inclusion an equivalence | idempotent completeness needed at ℵ₀ | none |
| §1.3 limits | empty limit; `∏_I Ani`, `|I| < κ`; HTT Lemma 5.4.6.5 with its τ = κ, its κ = ℵ₀ | `Δ[0]`; generators point at one coordinate; the lemma needs τ > its κ, that is κ uncountable | holds, uncountable where stated | none |
| §1.4 colimits | `C_n = Ani^n` along extension by ∅ | limit of restrictions `∏_ℕ Ani`; union misses `(∗)_i` | colimit is not the union | none |
| §1.5 products, coproducts | `|I| ≥ κ`, object `(∗)_i` | `Map` into the colimit of the `x_J`: ∅ in `Ind_κ(∏ Ani^κ)`, ∗ in `∏_I Ani` | comparison not fully faithful | none |
| §2.1 κ-compact generation | `F(Δ[0])` | `Ani^κ`; `Map(F(Δ[0]), D) ≃ D^≃` | holds | none |
| §2.2 tensor product | S, T three points | `Ani^9` against `Ani^6` | tensor is not the product | none |
| §2.3 internal Hom | `C = ⊔_I Ani`, `|I| ≥ κ`; `C = Fun(Bℕ, Ani)` at ℵ₀; `Fun(N(A), Ani)` | `Ind_κ(∏ Ani^κ)` against `∏_I Ani`; `Ind Fun(Bℕ, Ani^{ℵ₀}) → Fun(Bℕ, Ani)` fully faithful (Bℕ finite) but misses the free ℕ-anima, compact with infinitely many components; HTT Proposition 5.3.5.15 holds for every κ and finite posets | comparison needs κ uncountable or a finite poset | none |
| §2.4 Localizations | W = ∅; one arrow `a → b` | pushout is E; pullback of right adjoints = x with `Map(b, x) ≃ Map(a, x)` | holds for every κ, `|W| < κ` | none |
| §2.4 `Cat∞` | ℵ₀ against ℵ₁ | `N(Δ)` countable, not finite; Segal and completeness maps countably many | κ-compact for uncountable κ only, as stated | none |
| §2.4 Colimit shapes | 𝒦 = {∅}; one K | marked objects = initial objects; the two maps: `K → K^▷` marked, and `K ⋆ ∂Δ[1] → K ⋆ Δ[1]` with the first cone marked, both κ-small; locality = unique marked extension, which is initial among cocones | local objects are `Cat∞(𝒦)` with the right morphisms | none |
| §2.4 Smaller cardinals | λ = ℵ₀, ℵ₁; λ weakly inaccessible below κ | shapes: countably many with `Idem`; three; λ many cardinals below λ, fewer than κ | holds | none |
| §2.4 Limit cardinals | κ = ν⁺ (should fail); κ inaccessible | for ν⁺ the bound `μ⁺ < κ` fails at μ = ν; for inaccessible κ, sup of fewer than κ cardinals below κ is below κ | holds for limit κ only | none |
| §2.5 compactness under change of cardinal | `Ani` in `Pr^L_λ`, κ < λ; 0 | diagonal `C → ⊕_I C`, `|I| = κ`, composed with the projection at `i ∉ I₀` is both the identity and constant at the initial object | only 0 is κ-compact | none |
| §3.1 choice of κ | `D(R)`; `Fun(BC_p, Sp)` | π₀ of fixed points of `⊕_n Σ^n Hℤ/p`: `∏_ℕ ℤ/p` against `⊕_ℕ ℤ/p` | unit not compact; ℵ₁ works | none |
| §3.2 modules | `k[ε]/ε²` and k; `k[x]` over k | k has no finite free resolution; `k[x] ↦ ⊕_ℕ k` | uncountability needed in the last statement | none |
| §3.3 algebras | free commutative algebra on 𝕊; `ℚ[x] ⊔ ℚ[y]` in `Alg` | `⊕_n Σ^∞_+ BΣ_n`, infinitely many summands; `ℚ⟨x, y⟩ ≠ ℚ[x, y]` | statement holds; route commutative only | C02 |
| §3.4 linear categories | `C = Ani` | `Mod_Ani(Pr^L_κ) = Pr^L_κ`, not full in *PrL* | holds | none |
| §3.5 enrichment | `C = Ani`; `D = Mod_A(C)`, `X = A` | mapping anima; underlying object, `End = A` | holds | none |
| §4.1 embedding | `CAlg(D(ℚ))` with ⊔; `R_m = ℤ[x_1..x_m]` | three variables against four; ℤ with `x_i = 0` is extended from no `D(R_m)` (`x_{m+1}` acts injectively on any `N[x_{m+1}, …]`) | Aoki's "morphism of `CAlg(Pr_κ)`" (Aok25 lines 190, 202) cannot be literal; README's "morphism of `Pr^L_κ`" holds | none |
| §4.2 relative tensor | `k[x]`, `k[x]` over k; `B′ = A` | `D(k[x, y])` against `D(k[x] × k[x])` | holds | none |
| §5.1 tower | n = 0, 1; right adjoint of `Ani → 1Pr` | `End_{nPr}(1) = (n−1)Pr`; `C ↦ (C^κ)^≃` | holds except the wording at k = 0 | C01 |
| §5.2 embeddings | M = ℤ | unit of `Mod_ℤ(Ani)` is the free ℤ-anima, `End = ℤ`; ∅ ≠ ∗ in every `Mod_M(Ani)` | holds; not essentially surjective | none |
| §5.3 colimit of the tower | initial, terminal | `(∗, Ani, 1Pr, …)`; `(∗, 0, 0, …)`, agreeing with RationalAnalyticPrismatization §0.1's fourth Check | holds | none |
| §5.4 change of cardinal | unit of `2Pr_κ` | `1Pr_κ ↦ 1Pr_λ`, a different ∞-category; `Fun(Δ[1], Ani) ⊠ m = Ani ⊠ (Fun(Δ[1], Ani) ⊗ m)` | base change, dominant | none |
| §5.5 compact objects of the tower | n = 0; `k[x_i : i ∈ I]`, `|I| ≥ ℵ₁` | dimension `|I|`, not ℵ₁-compact in `D(k)` | hypothesis on the algebra needed | none |
| §6.1 dualizable objects | `Ani` cartesian; `Ani^S` | first triangle composite constant at `c₁`; indicator of the diagonal κ-compact iff `|S| < κ`; Mathlib's `ExactPairing X Y` has the same directions | holds | none |
| §6.2 full faithfulness | `Sp → Mod_{𝕊[1/p]}` | `G(1) = 𝕊[1/p]`, π₀ of endomorphisms ℤ against `ℤ[1/p]` | unit hypothesis needed | none |
| §6.3 self-duality | `R = 1`; `R = 1 × 1`; `k[x]` at ℵ₀ | identity; `V × V` with diagonal pairing (semiadditive V), `Ani` for `V = Ani`; evaluation sends `k[x, y]` to `k[x]` over k, not compact | holds; for κ = ℵ₀ the datum is not κ-good | none |
| §6.4 stable case | `∏_I Sp`, `|I| ≥ κ` and `< κ`; `D(ℚ)` | not κ-compact (identity would kill generators outside J); self-dual; `Hℚ = colim(𝕊 →2 𝕊 →3 ⋯)` countable | agrees with Gest Theorem 4.19 (ii) ⇔ (iii) (Gest line 1388) | none |
| §7.1 `h₂M`, `h₂^κM` | `M = 1Pr`; `M = 2Pr`, `X = Y = 1Pr`, `f = g = 𝟙` | `Map_E(f, g) = Map(unit, Hom_E(f, g)) = (Hom_E(f, g)^κ)^≃`; 2-cells: all anima against κ-compact anima | locally full for n = 2 only | none |
| §7.2 functoriality | forgetful `nPr → kPr`, k = 2, n = 3 | same 1-cells, same `π₀ Map`; for `h₂` the 2-cells differ | stated for `h₂^κ` and k ≥ 2, correctly | none |
| §7.3 adjunctions in the two bicategories | n ≥ 3 | `α ↦ (εF)∘(Fα)` and `β ↦ (Gβ)∘η` inverse by the triangle identities; `η ↦ id_F`, κ-compact as a point of `Map(F, F)` | holds | none |
| §7.4 linear adjoints | `D(ℤ) → D(ℤ[T])`; `Fun(Δ[1], Ani)` | `ℤ[T] ↦ ⊕_ℕ ℤ`; `ev₁ ⊣ const ⊣ ev₀`, images of `p ⊣ t₁`, `t₀ ⊣ p` with order reversed | holds | none |
| §8.1 adjoints of 2-cells | Mathlib `Adjunction.comp` | `f₁ ≫ f₂ ⊣ g₂ ≫ g₁` | holds | none |
| §8.2 criterion | identity; diagonal `X → X × X` for V stable and `V = Ani`; `D(k) → D(k[x])` at n = 2 and one level up | (i) ⇒ `F^R ⊣ F` with unit `ε^R`, counit `η^R`, whose left adjoints are ε, η, which is (ii); V stable: adjoints `a ⊕ b`, identities, `0 → V`; `V = Ani`: `a × b` does not preserve coproducts, left adjoints `a ⊔ b` and ∅ exist; `k[x] ⊗ ∏_ℕ k ≠ ∏_ℕ k[x]` | both forms hold and cannot be mixed | none |
| §9.1 colimit over κ | n = 0, 1 | constant at `Ani`; *PrL* | holds | none |
| §9.2 Stefanich's definition | free group on K generators; presentable ∞-categories of universe v | representable has endomorphisms G, not u-small; regular Q-anima with G acting through a finite quotient; diagonal into a K-fold coproduct | holds | C03 (reference only) |
| §9.3 complexity | `Y(β)`, `X(α)`; `F_ρ` for ρ > λ; Lemma 4.17 for (ρ, γ) | `Y(β)` γ-nilpotent iff γ > β; `Map(X(λ), E) = fib(E(λ) → lim_{β<λ} E(β))`: 0 on each `Y(j)`, `Σ^{-1}𝕊` on their colimit; both Kan extensions are extension by zero, and `lim E = 0` for α-nilpotent E when ρ is closed under adding α, so the gluing vanishes | holds, with the README's two replacements of Aoki's steps | none |
| §9.4 missing pullback | `ρ = 2^{κ+ω+2}·ω` | `2^κ = κ` (ordinal exponentiation), so `|ρ| = κ` and `δ + 2^{κ+ω+2} < ρ` for δ < ρ; `F_{ρ+ρ}` is κ⁺-good; `Y(ρ)` has an identity transition map across the cut, so it is not in the image | holds | none |
| unit E0.9 | `Δ[0]`; discrete ℕ; nerve of the monoid ℕ; nerve of the walking isomorphism; `G(Δ[1])` | compact; `ω₁`-compact only; equivalent to `Δ[1]/∂Δ[1]`; 2 objects against 4 invertible edges, image `Δ[0]`; 2 points at [0], 3 at [1] | holds; HTT Proposition 5.4.1.2 (4) ⇔ (5) is for uncountable κ, as the unit says | none |
| unit E5:presentability.7 | `C = Spaces`; `C = Δ[0]`; `D = Δ[0]` | D; contractible, since `Δ[0]` is initial and terminal in *PrL*; `Δ[0]` | holds | none |
| unit E5:presentability.8 | `Sp ⊗ Sp`; `Δ[0]`; `Spaces` | equivalence; `Δ[0]`; ∅ ≠ ∗, so not stable | holds | none |

## Verified sound

- Read in full: the README (1571 lines, 40 sections, each with its needs line, 91 Check bullets and 18
  Examples), `Suggested.lean` (0 declarations), `additions.json` and the three units (5 statements, 11 Checks).
- Checks tested: 91 of the README and 11 of the units were read against their sections; those that carry a
  computation (rows above) were recomputed; none is false, and none is a restatement of its definition.
- Locators verified by opening the text: 89 (HTT 15, HA 18, Gest 19, Aok25 37). Among them all the locators
  the round-1 repair added: HTT Definitions 1.2.13.4 and 4.4.5.2, Propositions 4.4.2.6, 4.4.2.7, 4.4.5.12,
  Corollaries 4.4.5.14, 4.4.5.15; HA Definition 4.8.1.1 (p. 707), Remarks 4.7.2.3–4.7.2.4 (pp. 677–678),
  Proposition A.7.10 and Remark A.7.11 (p. 1440).
- Sibling and supplier citations checked: 44 rows of needs-line citations and 4 of the units' (table above),
  7 scope citations of roadmaps on main or open; 20 library declarations at the pins.
- Ownership: no roadmap on main states `Pr^L_κ` for every regular κ, κ-compactness of `Pr^L_κ` in itself, the
  homotopy bicategories of §7.1 or Layer 9; the cases RationalAnalyticPrismatization §§0.1–0.4 and AnalyticStacks
  §§7.2–7.3 state are listed in the README's table. `Suggested.lean` declares no name, so none collides.
- Policy: no pull-request number, process word, machine path, `set_option`, `lemma` keyword, gap or "must
  provide" in the README, the Lean file, the units or `sources.toml`; the diff of the pull request is confined to
  the package folder.

## Not verifiable

- The optimality of `max(ℵ₁, κ)` in §1.3 (Aok25 Remark 3.3 refers to a paper outside the sources); see the
  question above.
- Ste20 and Ara26 were not reopened in this pass; round 1 verified their locators, and no sentence citing them
  changed.
- HA's proof behind E0.9's essential-image clause is by reference (HA Remark A.7.11 sends the reader to the
  comparison of quasicategories with complete Segal spaces); the unit says so.
- Whether the units pass the placement rule line by line was judged by reading the supplier on main, not by
  running a tool.
- Ownership against open pull requests was checked for those whose heads were given or searchable; packages of
  other pull requests of the board were not read.
- No Lean was elaborated: the file declares nothing and is unchanged since round 1.

Source independence: 9 passages compared with 3 sources (the routes of §§1.1, 2.5, 4.1, 6.2, 8.2 and 9.4, the definitions of §§0.2 and 3.5 and the statement of §1.5, against Gest and Aok25; statements of §§2.4 and 4.1 against HTT and HA), none shared beyond formulas and runs of six words; the closest is the route of §2.5 beside the proof of Aok25 Proposition 2.12 (Aok25 line 221), a three-step argument the mathematics forces; largest share Gest, 68 of 204 source mentions; contents compared with Gest (Lectures II–IV, VI): independent, Layers 0–2 regroup Lectures II–III by dependency, Layer 6 joins Lecture VI's Lemma 6.3 to Lecture IV and its appendix, Layer 7 has no counterpart, Layer 9 is from Aok25, and the order of Layers 0–5 is forced by the needs lines of §§1.2, 2.1, 3.4, 4.1 and 5.1.

Research link: Layers 0–8 are the categorical foundations of Scholze–Stefanich's Gestalten (Scholze, lecture notes 2026) in the fixed-κ form of Aoki (2025); Layer 9 is Aoki's comparison with Stefanich (2020) and his disproof of Stefanich's limit conjecture. RationalAnalyticPrismatization Layer 0 and AnalyticStacks state cases. Rests on the README and on Gest and Aok25 as read.

## Source issues

- **Error** in Aok25 at Example 4.13, printed pp. 11–12: the source says the representable at 0, called a constant diagram, is α-nilpotent for no α below κ; it should be that this object is concentrated at 0 and 1-nilpotent, the witness being the representable at an index at least 2^α; affects the proof.
- **Error** in Aok25 at the proof of Proposition 4.16, printed p. 12: the source says λ + λ equals λ as ordinals and treats the functor for that ordinal as an object over λ; it should use an ordinal of cardinality κ closed under adding 2^{κ+ω+2}, since the generator at index λ is not λ-compact; affects the proof.
- **Error** in Aok25 at Remark 2.10 and Lemma 2.11, printed p. 5: the source says the module-category functor is a morphism of commutative algebras of Pr_κ and forms the colimit there; it should be a morphism of Pr_κ, the coproduct of commutative algebras not preserving colimits in each variable; affects a stated result.
- **Misprint** in Aok25 at the proof of Lemma 2.11, printed p. 5: the source says the full faithfulness is Corollary 4.8.5.21 of its reference for Higher Topos Theory; it should be Higher Algebra; affects nothing.
- **Misprint** in Aok25 at the proof of Proposition 4.10, printed p. 11: the source says the partial realizations lie in the classes built with κ-small coproducts; it should be λ-small coproducts; affects nothing.
- **Error** in Gest at Proposition 3.8, p. 26: the source says the two internal Homs agree for every κ-compact object and every regular κ; it should assume κ uncountable, the presheaves on the free monoid on one generator being a counterexample at ℵ₀; affects a stated result.
- **Gap** in Gest at Proposition 2.11, pp. 19–20: the source says the κ-compactness for successor κ and the colimit over smaller cardinals can be seen from a description by operations; it should give the presentation and the count of κ-compact objects; affects the proof.
- **Gap** in Gest at Remark 4.3, p. 31: the source says the right adjoints of all the unit maps of the tower are forgetful functors; it should except the bottom one, whose right adjoint takes the core of the κ-compact objects; affects nothing.

## For the human reviewers

- Scope: RationalAnalyticPrismatization §§0.1–0.4 (main, earlier in the merge order) already plans `Pr^L_κ`, the tower, `StRing` and the ambidexterity criterion for its κ; this roadmap proves them for every regular κ and is cited by nothing yet (README lines 1426–1436, 1463–1476).
- Scope: one open pull request of another author plans `Pr^L_κ`, `Cat∞(𝒦)` and the complete Segal presentation on other carriers (PresentableInfinityCategories §§5.3–5.5, 6.7.1; AccessibleInfinityCategories §8.4); the package adds the last to EnhancedDerivedSheaves as §E0.9.
- Scope: the source with most locators, Gest, is unpublished lecture notes on its author's page (February 2026); §§2.4 and 8.2 rest on it, and §2.4's proof is the roadmap's own, replacing a sketch.
- Scope: Layer 9 rests on Aok25 (arXiv preprint, October 2025) and replaces two steps of its proofs (README lines 1348–1350, 1386–1395); the replacements were recomputed in both rounds, but no published text contains them.
- Not tested: nothing; Gest's text and contents were read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "16ee815ba23b04362dc7876086a0f889d55103d0", "job": "RT-PresentableNCategories~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
