<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31357#issuecomment-7635450071 -->
Red team round 2 pass a (claude) of 16ee815

Verdict: accepted

**Source independence:** 11 passages compared with 4 sources (the routes of §§1.1, 2.4, 2.5, 4.1, 6.2, 8.2, 9.3, 9.4, the statement of §5.5, the `Idem` bullet of §1.1 and the added unit E0.9, against Gest, Aok25, HTT and HA), none shared beyond formulas and six consecutive words; largest share Gest, 55 of 180 locators; contents compared with Gest: independent (Layer 1 takes limits and colimits from its Lecture III before Layer 2 takes self-membership from Lecture II; Layer 6 joins Lectures IV and VI; Layer 7 has no counterpart; Layer 9 is from Aok25; the order of Layers 0–5 is forced by the needs lines of §§1.2, 2.1, 3.4, 4.1 and 5.1).

**Research link:** Layers 0–8 are the higher-categorical foundation of Scholze and Stefanich's Gestalten (Scholze, lecture notes 2026) in Aoki's fixed-κ form (Aoki 2025); Layer 9 proves Aoki's comparison with Stefanich (2020) and his counterexample to Stefanich's limit conjecture. RationalAnalyticPrismatization Layer 0 states special cases. Rests on the README and on Gest and Aok25 as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; three small corrections and two format notes, none blocking. The five findings of round 1 are
repaired at this head, the repairs introduce no error that I could find, and the full pass, run again on
all forty sections and the three added supplier units, produced no finding.

## Round 1, finding by finding

- **1a/F01 (§2.4, the successor half rested on a sketch and on its own conclusion): repaired.** §2.4 now
  says "Gest gives only a sketch of proof; the following statements, which this section proves, carry the
  argument" and states five targets (Localizations, `Cat∞`, Colimit shapes, Smaller cardinals, Limit
  cardinals) with routes. I recomputed each. Localizations: the right adjoint of the functor
  `Fun(Δ[1], Ani) → E` classifying `a → b` is `x ↦ (Map(b, x) → Map(a, x))`, the right adjoint of
  `Fun(Δ[1], Ani) → Ani` is the constant-arrow functor with image the equivalences, so the pullback is the
  W-local objects; a pushout of fewer than κ κ-compact objects. Colimit shapes: locality for
  `(K, unmarked) → (K^▷, marked)` says `S_K → Map(K, D)` is an equivalence, and locality for
  `(K^▷, marked) ⊔_K (K^▷) → (K ⋆ Δ[1], K ⋆ {0} marked)` says a marked cocone is initial among cocones; then
  a colimit cocone is equivalent to the marked one and so is marked, `S_K` being a union of components.
  Smaller cardinals at `κ = ν⁺`: `𝒦 = {∅, Λ²₀, ν}`, three shapes, each κ-small; this is the headline.
- **1a/F02 (§2.4, the limit-cardinal half): repaired.** The sentence about exhaustion is replaced by the
  target "every κ-compact object of `Pr^L_κ` is, for some regular λ < κ, κ-compact in `Pr^L_λ`, and every
  κ-good functor between two such objects is λ′-good for some regular λ′ < κ", with the count. Recomputed:
  a κ-compact object of a λ-compactly generated D is a retract of a ν-small colimit of λ-compact objects,
  ν < κ, so `max(ν⁺, λ)`-compact, and `ν⁺ < κ` exactly because κ is a limit cardinal; fewer than κ such
  bounds have supremum below κ by regularity. Non-compactness: `Pr^L_{λ⁺}` is nonzero, κ-compactly
  generated, and has 0 as its only λ-compact object (§2.5), so the inclusion `Pr^L_λ ⊆ Pr^L_κ` is not
  essentially surjective. "A retract of none": each `Pr^L_λ` is `Cat∞(𝒦_λ)` with at most λ < κ shapes, so
  κ-compact.
- **1a/F03 (§1.1, the walking idempotent): repaired.** The new bullet defines `Idem` and states the three
  facts; I read HTT Definition 4.4.5.2 (HTT line 14405), Proposition 4.4.5.12, Corollaries 4.4.5.14 and
  4.4.5.15 (HTT lines 14576–14609) and HA Remarks 4.7.2.3–4.7.2.4 (HA lines 25827–25835): they say what
  the bullet says, and the pages are right. The *Needs:* line lists them "as stated in this section".
- **1b/F01 (Layer 9, Examples, `Dom_{ℵ₁}`): repaired.** The bullet now reads "the fibre product of
  `Fun(Δ[1], Pr^L_{ℵ₁,st})` and the zero ∞-category 0 over `Pr^L_{ℵ₁,st}`, along `cofib` and
  `0 → Pr^L_{ℵ₁,st}`"; on `0 → C`, `C ≠ 0`, the cofibre is C, so it is excluded, as in §9.4.
- **1b/F02 (the needs line of the added unit E0.9): repaired.** It reads "§E0.5 (the supplied `Cat∞`)" and
  "`GeneralizedCohomology` G2.11 (u-small colimits of `Cat∞` computed as homotopy colimits; generation of
  `Cat∞` by `Δ[0]` and `Δ[1]` …), consumed through `BordismFormalGroups` F6.5". GeneralizedCohomology
  §2.11 on main states both (its Checks say `Cat∞` is generated "by Δ[0] and Δ[1]").
- **Small corrections and notes of round 1: all applied** (the second Check of §4.1 names Aoki; §2.3 says
  the source has no restriction on κ; §2.4 says "presented by the `Δ[n]`"; §7.4 and Layer 7's Examples say
  "biequivalent"; the first Check of §4.1; §0.1's "proof of HTT Corollary 4.2.3.11" and Remark 5.3.4.16;
  the Check of E5:presentability.8 on `∅ ≠ ∗`; the `CAlg(nPr)` clause now in §5.1; the Conventions on `nPr`
  with and without subscript; §3.1's needs line).

New statement created by the repair, checked for consistency with the rest: "for uncountable κ, `Pr^L_λ`
is κ-compact in `Pr^L_κ` for every regular λ < κ". Against §2.5 (the inclusion `Pr^L_λ ⊆ Pr^L_κ`
preserves κ-compact objects) and the successor case (`Pr^L_λ` is λ-compact, hence κ-compact, in
`Pr^L_λ`) the two agree for successor λ; for `λ = ℵ₀` it is new and is not contradicted by "whether
`Pr^L_{ℵ₀}` is a compact object of itself" being left open (κ-compact in `Pr^L_κ`, κ > ℵ₀, is weaker).

## C01 — The route of §3.3 for "κ-compact as an algebra iff κ-compact underlying object" treats coproducts of algebras as tensor products, which holds for commutative algebras only

The last statement of §3.3 is made for commutative and for associative algebras, and its route (line
683) says that "κ-small colimits of algebras are computed from κ-small coproducts, which are filtered
colimits of finite tensor products, and from geometric realizations". For `CAlg(C)` that is HA Proposition
3.2.4.7; in `Alg(C)` the coproduct is the free product (in `D(k)`, `k[x] ⊔ k[y] = k⟨x, y⟩`, not
`k[x, y]`), so an implementer following the route proves half of the statement. The statement itself is
true in both cases, and one argument covers both: a colimit of algebras `A_i` is the geometric realization
of the free algebras on the colimits in C of the objects `(U Free)^n U A_i`, the free functor being a left
adjoint; a free algebra on a κ-compact object has κ-compact underlying object for uncountable κ
(`⊕_n X^{⊗n}`, respectively `⊕_n (X^{⊗n})_{hΣ_n}`), and the realization is a countable colimit. Either say
"in `CAlg(C)`" in the clause about coproducts and add this sentence for `Alg(C)`, or use it for both.

## C02 — The only Check of §7.2 holds for every assignment that respects identities, so it cannot tell the whiskering pseudofunctors from wrong ones

"The identity morphism of M induces the identity pseudofunctor, and whiskering by an identity 1-cell is
isomorphic to the identity pseudofunctor" (line 1122) is satisfied, for instance, by whiskering on the
wrong side or by any construction that forgets F. One that could fail: for `M = 2Pr` (n = 3) and
`W = X = Y = 1Pr`, a 1-cell F is an object C of `1Pr`, and whiskering by it is `D ↦ C ⊗ D` on the objects
of `h₂(1Pr)`; for `C = Fun(S, Ani)`, S a set of two points, it sends `Ani` to `Ani × Ani` and the identity
1-cell of `Ani` to that of `Ani × Ani`, and for `C = 0` it is constant at 0, so whiskering is not faithful
on 1-cells.

## C03 — §5.1 calls the right adjoints of all the maps `(n−1)Pr → nPr` "the forgetful functors", which is not what the right adjoint of `Ani → 1Pr` is

For n ≥ 1 the right adjoint of `nPr → (n+1)Pr` is restriction of scalars along `(n−1)Pr → nPr`, and "an
object of `nPr` is also one of `kPr` for k ≤ n" is right for k ≥ 1. The right adjoint of the unit
`Ani → 1Pr`, `S ↦ Fun(S, Ani)`, is `C ↦ (C^κ)^≃` (`Map_{1Pr}(Ani, C)`, as the Conventions say), which is
not a forgetful functor, and an object of `1Pr` is not an anima; §7.2 already restricts its use to
`k ≥ 2`. In the sentence at lines 839–840 write "for n ≥ 1 their right adjoints are the forgetful functors
`(n+1)Pr → nPr`, and that of `Ani → 1Pr` is `C ↦ (C^κ)^≃`; so an object of `nPr` is also one of `kPr` for
1 ≤ k ≤ n".

## N01 — The last bullet of the module docstring reads as if the pins lacked the ∞-category of quasicategories of a universe

The docstring first says the pins provide `SSet.catInfty`, then lists among what they do not provide
"the ∞-category of all quasicategories of a universe with its colimits indexed by the regular cardinals".
What is missing is the colimits (of `SSet.catInfty` in a larger universe, over the poset of small regular
cardinals), not the ∞-category. "Colimits in `SSet.catInfty` of a larger universe" would say it.

## N02 — Two citations support less than the sentence they close

§2.1 closes "is κ-compactly generated, generated … by `F(Δ[1])`" with HA Lemma 5.3.2.9(2), which states
presentability only (HA line 34018); the other two citations carry the claim. "HA Lemma 5.3.2.9(2) for
presentability" would be exact.

## Dependency check

`depcheck: 28 roadmaps, 123 edges, 0 problem(s)`. No UPWARD and no CYCLE line. RationalAnalyticPrismatization
and AnalyticStacks, earlier in the merge order, occur in no *Needs:* line; §5.3 names the first for the
object `StRing` only.

## Supplier citations

Every section of the package is new, so every cross-roadmap citation is listed. EnhancedDerivedSheaves,
GeneralizedCohomology, RationalAnalyticPrismatization, AnalyticStacks and RefinedTraceMethods were opened
on main; QuasicoherentSheavesOnPrestacks, PresentableInfinityCategories and AccessibleInfinityCategories at
their open heads.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, §§0.1, 0.4, 1.1 | EnhancedDerivedSheaves §E0.8 (*IsKappaCompact*, *IsKappaAccessible*, *IsAccessibleFunctor*, *IsPresentable*, *HasKappaFilteredColimits*, Checks) | yes | yes | presentable there means κ-accessible for some κ with all small colimits, so "presentable and κ-accessible" is HTT Definition 5.5.7.1 |
| Conventions, §1.3, §9.3 | EnhancedDerivedSheaves §E0.4 (*IsFinal*, *isFinal_iff_colimit*; stability) | yes | yes | |
| Conventions, §1.1 | EnhancedDerivedSheaves §E0.5 (`Cat∞`, `Spaces`) | yes | yes | |
| §§0.1, 0.3, 0.4, 2.4, 3.5 | EnhancedDerivedSheaves §E3.2 (*representable_iff_preservesLimits*, *adjointFunctorTheorem*, *IsLocalObject*, *accessibleLocalization*) | yes | yes | *accessibleLocalization*: S-local objects of a presentable C for a small set S; §2.4 adds κ-compact generation, which it proves itself |
| §9.3 | EnhancedDerivedSheaves §E3.1 (Kan extensions) | yes | yes | |
| §§0.1, 1.2 | EnhancedDerivedSheaves §E5:presentability.1 (*compactObjects*, *indCompactComparison*) | yes | yes | the comparison there is at κ = ω, as §1.2 says |
| §§0.2, 0.3, 1.3, 1.4, 2.2, 3.4, 4.1, 4.2, 6.3, 6.4 | EnhancedDerivedSheaves §E5:presentability.2 (*PrL*, *PrR*, *presentableLeftFunctors*, *presentable_limit*, *presentable_limit_right*, *spectra*, *presentableTensor*, *presentableTensorUniversal*, *categoricalModuleBaseChange*, Checks) | yes | yes | base change stated for a presentably monoidal C, a presentable right module and an algebra: covers the uses |
| Conventions, §§0.2, 0.3, 2.1 | EnhancedDerivedSheaves §E5:presentability.3 (*rightAdjoint_preservesKappaFiltered_iff*) | yes | yes | hypothesis: C κ-accessible, both presentable |
| §6.4 | EnhancedDerivedSheaves §E5:presentability.4 (*IsDualizablePresentable*) | yes | yes | dualizable in the stable presentable ∞-categories |
| §3.1 | EnhancedDerivedSheaves §E5:presentability.6 (*kappaFiltered_limit_interchange_spectra*) | yes | yes | used by the Check only, as marked |
| §§2.2, 6.1 | EnhancedDerivedSheaves §E5:abstract.1 | yes | yes | |
| Layer 3, §§3.2–3.5, 4.1 | EnhancedDerivedSheaves §E5:abstract.2 (*operadicAlgebras*, *commutativeAlgebras*, *algebraForget*, *leftModuleObjects*, *moduleObjects*, *extensionScalars*, *moduleUnit*, Checks) | yes | yes | |
| 3.3 | EnhancedDerivedSheaves §E5:abstract.2 (*operadicAlgebras*, *commutativeAlgebras*, *algebraForget*, Checks) | yes | yes | the supplier defines `Alg_O(C)` with `CAlg` and `Alg` as the cases `Comm` and `Ass`, and *algebraForget* as evaluation at the colour; its Check gives commutative monoids for cartesian sets, the case the Check of §3.3 cites; presentability and the forgetful functors' properties are cited to HA, not to the supplier |
| §§1.1, 1.2 | EnhancedDerivedSheaves §E5:abstract.4 (*idemCompletion*) | yes | yes | the `Idem` criterion is now §1.1's own |
| §1.1 | EnhancedDerivedSheaves §E5:abstract.5 (*barrBeckLurie*) | yes | yes | |
| §§1.1, 2.1, 2.2, 2.4 | EnhancedDerivedSheaves §E0.9 | added by this package | yes | Layer E0 ends at E0.8 on main and no text there mentions E0.9 |
| §2.3 | EnhancedDerivedSheaves §E5:presentability.7 | added by this package | yes | the layer ends at .6 on main |
| §6.4 | EnhancedDerivedSheaves §E5:presentability.8 | added by this package | yes | |
| §§0.1, 0.2, 1.1, 1.2, 2.2, 3.2, 7.4, 9.1 | GeneralizedCohomology §2.11 | yes | yes | `Ind_κ` with its universal property and "the compact-representable comparison, and the case κ=ω"; Day convolution; relative adjunctions "over a simplicial base"; nested universes; generation of `Cat∞` |
| §5.3, Consumers, Scope | RationalAnalyticPrismatization §§0.1–0.4, Conventions | yes | yes | §0.1 defines `StRing`; its Conventions fix an uncountable κ; not a supplier |
| Consumers, Scope | AnalyticStacks §0.7, §§7.2–7.3 | yes | yes | `Pr_(D,S) = Mod_(D(S))(Pr^L_κ)` in §7.2, `1Aff_V` in §7.3; not a supplier |
| Scope | RefinedTraceMethods §4.1 | yes | yes | "Dualizable presentable categories" |
| Scope | QuasicoherentSheavesOnPrestacks §§1.2, 1.5 (open) | yes | yes | not a supplier |
| Scope | PresentableInfinityCategories §§5.3–5.5, 5.8, 6.7 (open); AccessibleInfinityCategories §§3.1, 8.4 (open) | yes | yes | named as coincidences, not suppliers |
| addition E0.9 | EnhancedDerivedSheaves §E0.5, §E0.8 (*IsKappaCompact*, *IsKappaAccessible*, *IsPresentable*, *presheaf_isPresentable*) | yes | yes | |
| addition E0.9 | `GeneralizedCohomology` G2.11, `BordismFormalGroups` F6.5 | yes | yes | cited in the supplier's own form (its Layer E5:presentability Dependencies) |
| additions E5:presentability.7, .8 | *PrL*, *presentableTensor*, *presentableTensorUniversal*, *isPresentable_iff_accessibleLocalization*, *spectra*, *stabilization*, *sigmaInfinity*, *commutativeAlgebras*, *leftModuleObjects* | yes | yes | all are names the supplier provides; neither statement is already in the supplier (it has "`Sp` is the unit of the stable tensor product" and `Sp ⊗ C ≃ C`, which .8 cites) |

## Suggested.lean

The file declares nothing: a module docstring and an empty namespace, so the table of declarations is
empty, there is no signature to compare, and I ran no Lean. Headline theorems of the README: (1) `Pr^L_κ`
is κ-compactly generated and a commutative algebra of itself, and κ-compact in itself for successor κ
(§§2.1, 2.2, 2.4), with Gabriel–Ulmer duality (§1.2); (2) the module-category embedding and the tower
(§§4.1, 5.1–5.2); (3) the ambidexterity criterion (§8.2); (4) the comparison with Stefanich and the missing
pullback (§§9.2, 9.4). The docstring names each and the carrier it lacks. At the pins I found, under the
quasicategory files of Tau Ceti, cardinal-filtered colimits and their preservation, local smallness,
`SSet.spaces`, `SSet.catInfty`, `SSet.SymmetricMonoidal`, `SSet.InfinityOperad`, and no
κ-compact object, no corepresentable functor, no Ind-completion, no algebra or module ∞-category. A
κ-compact object needs `Map(c, −)` as a functor to `SSet.spaces`, which is not a simple definition on
these carriers. So none of the four is statable, nothing is stated through a stand-in, and nothing is
padding.

## The pass: targets and computed instances

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, adjunction witness | `p : Δ[1] → Δ[0]`, `t₀`, `t₁` | `p ≫ t₁` constant at 1, unit `i ≤ 1` exists; `p ≫ t₀` constant at 0 would need `1 ≤ 0` | agrees with Mathlib's `Adjunction` (unit `𝟙 a ⟶ f ≫ g`) | none |
| §0.1 | `Ani`; ℕ; κ = ℵ₀, ℵ₁ | point ω-compact; identity of ℕ factors through no finite subset; ℕ a countable coproduct of points | ℕ κ-compact iff κ > ℵ₀ | none |
| §0.2 | `X ↦ X × A`, A infinite | point ↦ A, κ-compact iff `\|A\| < κ` | morphism of `Pr^L_κ` iff `κ > \|A\|` | none |
| §0.3 | `∏_ℕ` on `D(ℤ)`; `Ab → Set` | right adjoint of `− ⊗ ⊕_ℕ ℤ` is `∏_ℕ`; free group on a finite set is compact | both sides excluded, resp. included, at ℵ₀ | none |
| §0.4 | `X ↦ X × ℕ` | ℵ₁-good, not ℵ₀-good | inclusion not full | none |
| §1.1 | `Δ[0] ⊔ Δ[0]`; finite nonempty sets; `Idem` | in `Rex_{ℵ₀}`: `0 × 0 = 0`, one object; in `Cat∞`: two; `Idem` = nerve of the monoid `{1, e}`, one nondegenerate simplex per dimension | G does not preserve coproducts; `Idem` is ℵ₁-small, not finite | none |
| §1.2 | finite spectra of even χ | `χ(X ⊕ ΣX) = 0`, `χ(𝕊) = 1` | not idempotent complete, same `Ind` | none |
| §1.3 | empty limit; `∏_I Ani`, `\|I\| < κ`; HTT Lemma 5.4.6.5 with its (τ, κ) = (κ, ℵ₀) | `Δ[0]`; needs κ > ℵ₀, which is the hypothesis | consistent with Aok25 Propositions 3.1–3.2 | none |
| §1.4 | `C_n = ∏_{i<n} Ani` | limit along projections `∏_ℕ Ani`; union lacks `(∗)_i` | colimit ≠ union | none |
| §1.5 | `(∗)_I` in `∏_I Ani`, `\|I\| ≥ κ` | colimit of the `e_J`, J κ-small, coordinatewise `∗`; `Map((∗)_I, e_J) = ∅` for `J ≠ I` | not κ-compact, so the comparison is not fully faithful (it preserves κ-filtered colimits) | none |
| §2.1 | `F(Δ[0])`, `F(Δ[1])` | `Ani^κ`, `Fun(Δ[1], Ani)^κ`; `Δ[0]` a retract of `Δ[1]` | one generator suffices | N02 |
| §2.2 | S, T of 3 points | `Ani^9` against `Ani^6` | tensor ≠ product | none |
| §2.3 | `Fun(Bℕ, Ani)` at ℵ₀ | objects of `Fun(Bℕ, Ani^{ℵ₀})` are compact in `Fun(Bℕ, Ani)` (an equalizer of two maps of mapping anima), so the comparison is fully faithful and an equivalence iff every compact object has finite underlying anima; the free one has underlying ℕ | fails at ℵ₀ for a compact C | none |
| §2.4 Localizations | `E = Fun(Δ[1], Ani)`, W = the fold map `(∗ ⊔ ∗ → ∗) → (∗ → ∗)` | local objects: `S → S ×_X S` an equivalence; `2 → 1` gives 4 against 2 | `Mono(Ani)` | none |
| §2.4 `Cat∞`, shapes, smaller cardinals | κ = ℵ₁; λ = ℵ₀; λ weakly inaccessible < κ | `N(Δ)` countable; 𝒦 = {∅, `Λ²₀`, ℕ}; countably many finite sets and `Idem`; at most λ cardinals below λ | fewer than κ shapes, each κ-small | none |
| §2.4 Limit cardinals | κ = ν⁺ against κ weakly inaccessible | bound `ν⁺ < κ` fails at the top for a successor, holds for a limit; regular cardinals below κ form a set of size κ | holds for limit κ only, as stated | none |
| §2.5 | `Ani` in `Pr^L_λ`, κ < λ; 0 | diagonal `C → ⊕_I C` through `⊕_{I₀} C` forces every c initial; `Map(0, −) = ∗` | only 0 is κ-compact | none |
| §3.1 | `Fun(BC_p, Sp)` | `π_0` of fixed points of `⊕_n Σ^n Hℤ/p`: `∏_ℕ ℤ/p`; of the sum of fixed points: `⊕_ℕ ℤ/p` | unit not compact | none |
| §3.2 | `k[ε]/ε²`, `k[x]` | k not perfect over the dual numbers; `k[x] ↦ ⊕_ℕ k` | uncountable κ needed; right adjoint of the forgetful functor is `Hom_C(A, −)` | none |
| §3.3 | free algebra on 𝕊; `k[x] ⊔ k[y]` in `Alg` and `CAlg` | `⊕_n Σ^∞_+ BΣ_n`; `k⟨x, y⟩` against `k[x, y]` | statement true, route commutative only | C01 |
| §3.4 | C = `Ani` | `Mod_Ani(Pr^L_κ) = Pr^L_κ` | not full in `Mod_C(PrL)` | none |
| §3.5 | C = `Ani`; `D = Mod_A(C)`, X = A | mapping anima; underlying object, `End = A` | consistent | none |
| §4.1 | `D(k)`; `ℤ[x_1, x_2, …]`; `ℚ[t] ⊗ (ℚ[t] ⊔ ℚ[t])` | `End(1) = D(k)`; `R_∞ ⊗_{R_m} M = M[x_{m+1}, …]`, on which `x_{m+1}` is injective in homology; 3 variables against 4 | consistent; Aoki's "`CAlg(Pr_κ)`" cannot be literal | none |
| §4.2 | `k[x] ⊗_k k[x]` | `k[x, y]` against `k[x] × k[x]` | not the product | none |
| §5.1 | n = 0, 1; `End_{nPr}(1)` | right adjoint of `Ani → 1Pr` is `C ↦ (C^κ)^≃`; `End` of the unit of `1Pr` in `1Pr` is `Ani = 0Pr` | bullets hold; one sentence loose at n = 0 | C03 |
| §5.2 | M = ℤ; `Sp` | `Fun(Bℤ, Ani)`, unit ℤ, `End = ℤ`; `∅ ≠ ∗` | not essentially surjective | none |
| §5.3 | initial, terminal | `(∗, Ani, 1Pr, …)`; `(∗, 0, 0, …)`, `End_0(1) = 0`, then `∗` | consistent | none |
| §5.4 | unit of `2Pr_κ` | `1Pr_κ ↦ 1Pr_λ` | base change | none |
| §5.5 | `k[x_i : i ∈ I]`, `\|I\| ≥ ℵ₁` | dimension `\|I\|` over k | hypothesis needed | none |
| §6.1 | `Ani`; `Ani^S` | first triangle composite constant at `c₁`; Mathlib `ExactPairing X Y`: coevaluation `𝟙 ⟶ X ⊗ Y`, evaluation `Y ⊗ X ⟶ 𝟙` | orientation agrees | none |
| §6.2 | `Sp → Mod_{𝕊[1/p]}` | `π_0 End(𝕊)`: ℤ to `ℤ[1/p]` | unit hypothesis needed; only Y dualizable is used | none |
| §6.3 | R = 1; `1 × 1`; `k[x]` at ℵ₀ | identities; `M = e₁M ⊕ e₂M` uses sums only, so semiadditive suffices; restriction not ℵ₀-good | consistent | none |
| §6.4 | `∏_I Sp`; `D(ℚ)`; coevaluation | not κ-compact for `\|I\| ≥ κ`; `Hℚ = colim(𝕊 →2 𝕊 →3 ⋯)`; `id_C` κ-compact in `Fun^L(C, C)`, κ-compactness being intrinsic to the ∞-category | agrees with Gest Theorem 4.19 (ii) ⇔ (iii) | none |
| §7.1 | `M = 2Pr`, `X = Y = 1Pr`, `f = g = Ani` | 2-cells: all anima against κ-compact anima; `Map_E(f, g) = Map_{(n−2)Pr}(1, Hom_E(f, g))` | not locally full for n ≥ 3 | none |
| §7.2 | forgetful `nPr → kPr`; whiskering by `C ∈ 1Pr` | same underlying ∞-category of `Hom`; `D ↦ C ⊗ D` | statement holds; Check tests nothing | C02 |
| §7.3 | n ≥ 3 | `ΨΦ(α) ≃ (GεF)(ηGF)α ≃ α` by interchange and one triangle identity; `η ↦ id_F` | consistent | none |
| §7.4 | `D(ℤ) → D(ℤ[T])`; `Fun(Δ[1], Ani)` | `ℤ[T] ↦ ⊕_ℕ ℤ`; `ev_1 ⊣ const ⊣ ev_0` = images of `p ⊣ t₁`, `t₀ ⊣ p` reversed | consistent with the Conventions | none |
| §8.1 | composite | Mathlib: `f₁ ≫ f₂ ⊣ g₂ ≫ g₁` | consistent | none |
| §8.2 | Gest Proposition 4.4 transcribed to diagrammatic order; diagonal `X → X × X` for V stable and V = `Ani` | `η : 𝟙X ⟶ F ≫ F^R` is `id → F^R F`; `ε^R : 𝟙Y ⟶ F^R ≫ F` is a unit for `F^R ⊣ F`; stable: right adjoints `⊕`, `0 → V`; `Ani`: `×` does not preserve coproducts, left adjoints `⊔`, `∅` | (i) for stable V, dual form for `Ani` | none |
| §9.1 | n = 0, 1 | `Ani`; *PrL* | consistent | none |
| §9.2 | free group on K generators, finite quotient | `End` of the representable is G; g acts on the regular Q-anima by `φ(g) ≠ 1` | local smallness cannot be asked | none |
| §9.3 objects | `Y(α)`, `X(α)`, `X(λ)` in `Fun((λ+λ)^op, Sp)` | `Y(α)` = 𝕊 on `[0, α]`; `X(α)` = 𝕊 at α; `Map(X(λ), E) = fib(E(λ) → lim_{β<λ} E(β))`: 0 for `E = Y(j)`, `Σ^{-1}𝕊` for their colimit | `F_ρ` λ-good iff `ρ ≤ λ` | none |
| §9.3 nilpotence | α = 0, 1; cofibre; `Y(β)` | `2⁰ = 1`; `D″(β+2γ) → D″(β+γ)` lifts to `D′(β+γ)`, which dies in `D′(β)`; `Y(β)` γ-nilpotent iff γ > β (test at δ = 0) | bound `2^α`; witness `Y(2^α)`, with `2^α < κ` for α < κ | none |
| §9.3 Lemma 4.17 generalized | (ρ, γ, α) with ρ closed under `+ α` | `j_!` and `i_*` are both extension by zero; `lim_{ρ^op} E = 0` for α-nilpotent E, so `j_! = j_*` on them; `Map(i_*E, j_*D) = Map(j^*i_*E, D) = 0` | equivalence on α-nilpotent objects | none |
| §9.4 Proposition 4.16 | `ρ = θ·ω`, `θ = 2^{κ+ω+2}`; μ = λ = κ⁺ | `δ < θ·n ⇒ δ + θ ≤ θ·(n+1) < ρ`; `\|ρ + ρ\| = κ`, so `F_{ρ+ρ}` is κ⁺-good; `i_*Y(α′)` is a κ-indexed colimit of compacts, κ⁺-compact; `Y(ρ)` has a nonzero map from its value at ρ to its value at 0 | the morphism lies in `Dom_{κ⁺}` and is not an equivalence; a section argument shows `Dom_κ` does not generate it | none |
| §9.4 Theorem 4.14 | `λ_0 < λ_1 ≤ λ_∞` | the image of `Dom_{λ_0}` in `Dom_{λ_∞}` would generate that of `Dom_{λ_1}` | contradicts the previous row | none |
| addition E0.9 | `Δ[0]`, discrete ℕ, nerve of the monoid ℕ, walking isomorphism | core; not ω-compact; equivalent to `Δ[1]/∂Δ[1]`; 2 objects against 4 invertible edges | converse for uncountable κ only, as HTT Proposition 5.4.1.2 | none |
| addition E5:presentability.7 | `C = Δ[0]` | `FunL(Δ[0], D)` contractible, `Fun(Δ[0], D) = D` | excludes all functors as internal Hom | none |
| addition E5:presentability.8 | `Spaces`, `Δ[0]` | `∅ ≠ ∗`; `Δ[0] ⊗ Sp = Δ[0]` | consistent | none |

## Verified sound

- Declarations read: 0 (none declared). The docstring's list of what the pins provide was checked name by
  name at the pinned Tau Ceti and Mathlib; `SSet.QCat.bicategory`, `Bicategory.Adjunction` with `comp`,
  `Pseudofunctor.mapAdjunction`, `ExactPairing`, `Cardinal.IsRegular`, `Cardinal.univ` (inaccessible by
  `Cardinal.IsInaccessible.univ`) and `TauCeti.Biequivalence` exist.
- Targets read: 40 sections of the README and 3 added units, every line.
- Locators verified in this pass, by opening the text: 75, and Aok25 whole. HTT 18 (Definitions 1.2.13.4, 4.4.5.2;
  Remarks 1.2.13.5, 5.3.4.16, 5.5.7.9; Corollaries 4.2.3.11, 4.4.5.14, 4.4.5.15, 4.4.5.21; Propositions
  4.4.2.6, 4.4.2.7, 4.4.5.12, 5.3.5.15, 5.4.1.2, 5.5.3.8, 5.5.7.11; Lemmas 5.4.2.4, 5.4.6.5; all printed
  pages are the file's page less 18). HA 23 (Remarks 4.6.1.12, 4.7.2.3, 4.7.2.4, 4.8.1.18, 4.8.1.24,
  4.8.4.8, A.7.11; Definitions 4.6.1.7, 4.8.1.1; Lemmas 4.6.1.6, 4.6.1.10, 5.3.2.9, 5.3.2.11, 5.3.2.12;
  Propositions 4.2.1.33, 4.8.1.17, 4.8.2.18, A.7.10; Corollaries 3.4.1.7, 3.4.1.9, 4.8.5.21, 7.3.2.7;
  Example 4.8.1.23). Aok25: the paper read whole, every cited statement found. Gest 18 statements with
  their pages (Definitions 1.15, 3.9; Remarks 2.8, 3.10, 3.16; Propositions 2.11, 3.3, 3.8, 4.4;
  Theorems 3.11, 4.19, 7.1; Examples 3.5, 3.12; Corollaries 4.6, 4.7; Lemma 6.3; footnote 9). Ste20 12.
  Ara26 4 (Theorem B.8 is an equivalence for uncountable κ; §2.2 cites it beside HA Lemma 5.3.2.11(3),
  which covers every κ).
- Checks tested: every Check bullet of the README and of the additions read; those that compute something
  recomputed (table above). None false; one tests nothing (C02).
- Sibling and supplier citations checked: 26 rows above; all resolve.
- Supplier additions: three units, ids E0.9, E5:presentability.7, E5:presentability.8, each the next free
  id of its layer on main, each in the form of the layer's units (heading, bold label, "Provide", Checks,
  route, needs line), with no record line, no gap wording and no source locator that the README does not
  give. Neither Mathlib nor Tau Ceti states them; among roadmaps only two open pull requests plan the
  first, on other carriers, as the README says.
- Policy: no `set_option`, no `lemma`, no pull-request number, no process narrative, no extraction line
  number and no machine path in the README, the Lean file, the additions or the manifest. The pull request
  changes nothing outside the package folder.
- Layer order: the *Needs:* lines force 0 < 1 < 2 < 3 < 4 < 5; §2.4 lists its forward use of §2.5, whose
  own needs stop at §2.2, so there is no cycle.

Source independence: 11 passages compared with 4 sources (the routes of §§1.1, 2.4, 2.5, 4.1, 6.2, 8.2,
9.3, 9.4, the statement of §5.5, the `Idem` bullet of §1.1 and the added unit E0.9, against Gest, Aok25,
HTT and HA), none shared beyond formulas and six consecutive words; largest share Gest, 55 of 180
locators; contents compared with Gest: independent (Layer 1 takes limits and colimits from its Lecture III
before Layer 2 takes self-membership from Lecture II; Layer 6 joins Lectures IV and VI; Layer 7 has no
counterpart; Layer 9 is from Aok25; the order of Layers 0–5 is forced by the needs lines of §§1.2, 2.1,
3.4, 4.1 and 5.1).

Research link: Layers 0–8 are the higher-categorical foundation of Scholze and Stefanich's Gestalten
(Scholze, lecture notes 2026) in Aoki's fixed-κ form (Aoki 2025); Layer 9 proves Aoki's comparison with
Stefanich (2020) and his counterexample to Stefanich's limit conjecture. RationalAnalyticPrismatization
Layer 0 states special cases. Rests on the README and on Gest and Aok25 as read.

## Not verifiable

- HA Theorem 4.8.5.11, Remark 4.8.5.12, Propositions 3.2.3.1 and 3.2.4.7, Corollaries 3.2.3.5 and 4.2.3.7;
  HTT Theorem 5.5.3.18, Propositions 5.5.7.2, 5.5.7.6, 5.5.7.8, 5.5.7.10, Corollary 5.3.4.15: cited at
  numbers the first round located; not reopened in this pass.
- Gest Definition 4.2 with footnote 10, Definition 6.1 with footnote 17, Remark 4.3: not reopened.
- Whether `Suggested.lean` elaborates: not run (no Lean in this pass); it has no declaration.
- The placement of the three units line by line in the supplier: compared by reading with the layers on
  main; no placement check was run.
- Ownership against open pull requests other than those readable through the roadmap search and the
  listed checkouts was not checked.

## Source issues

- **Error** in Aok25 at Example 4.13, p. 12: the source says the object Y(0) is a constant diagram that is α-nilpotent for no α below κ; it should be that Y(0) is concentrated at 0 and 1-nilpotent, the witness against α being Y(2^α); affects the proof.
- **Error** in Aok25 at the proof of Proposition 4.16, p. 12: the source says λ + λ = λ for ordinals and treats the functor on the ordinal λ + λ as an object of Dom_λ; it should use an ordinal of cardinality κ closed under adding 2^{κ+ω+2}, the generator at λ not being λ-compact; affects the proof.
- **Error** in Aok25 at Lemma 2.11 and Remark 2.10, p. 5: the source says the module-category functor is a morphism of commutative algebras of Pr_κ and takes the colimit there; it should be a morphism of Pr_κ, the coproduct tensor on commutative algebras not preserving colimits in each variable; affects a stated result.
- **Misprint** in Aok25 at the proof of Proposition 3.2, p. 7: the source says the cofinality is Lemma 5.4.5.6 of Higher Topos Theory; it should be Lemma 5.4.6.5; affects nothing.
- **Misprint** in Aok25 at the proof of Lemma 2.11, p. 5: the source says Corollary 4.8.5.21 of its reference [7]; it should be reference [8], Higher Algebra; affects nothing.
- **Misprint** in Aok25 at the proof of Proposition 4.10, p. 11: the source says the partial realizations lie in the classes built with κ-small coproducts; it should be λ-small coproducts; affects nothing.
- **Error** in Gest at Proposition 3.8, p. 26: the source says the two internal Homs agree for every κ-compact object and every regular κ; it should assume κ uncountable, anima with an endomorphism being a counterexample at ℵ₀; affects a stated result.
- **Gap** in Gest at Proposition 2.11, pp. 19–20: the source says the κ-compactness of Rex_κ for successor κ and the statements for limit κ can be seen from a description of operations; it should give the presentation and the comparison of κ-compact objects; affects the proof.
- **Misprint** in Gest at Remark 3.16, p. 28: the source says the κ-compact objects of the n-th level equal the κ-Ind-completion of the finitary model; it should be that these objects are the finitary model, the level itself being the completion; affects nothing.
- **Misprint** in Gest at the proof of Corollary 4.7, pp. 32–33: the source says the evaluation ends in the level over B; it should end in the level over A; affects nothing.
- **Misprint** in HTT at Definition 4.4.5.2, printed p. 304: the source says Idem⁺ is the nerve of a category J and Idem a full subcategory of Idem; it should be the nerve of the category R just defined, and a full subcategory of Idem⁺; affects nothing.

## For the human reviewers

- Scope: the source with the largest share, Gest (55 of 180 locators), is unpublished lecture notes (author copy, February 2026); Aok25, Ste20 and Ara26 are arXiv preprints; HA is an author's manuscript. §8.2 rests on Gest alone.
- Scope: §2.4 now proves, with its own five statements, what Gest Proposition 2.11 only sketches, and §§9.3–9.4 replace two steps of Aoki's proof; I recomputed both and they hold, but no published text contains either argument.
- Ownership: RationalAnalyticPrismatization §§0.1–0.4, on main and earlier in the merge order, state Layers 0–5 and §8.2 for their κ and cite nothing here; the README lists that roadmap under "Downstream consumers" (README lines 1426–1433, 1463–1476).
- Ownership: PresentableInfinityCategories §§5.3–5.5, 5.8, 6.7 and AccessibleInfinityCategories §§3.1, 8.4 (open pull requests) plan `Pr^L_κ`, `Cat∞(𝒦)` and the statements of the added unit E0.9 on other carriers (README lines 1449–1456).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "16ee815ba23b04362dc7876086a0f889d55103d0", "job": "RT-PresentableNCategories~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
