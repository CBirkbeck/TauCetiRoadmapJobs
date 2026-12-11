<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31142#issuecomment-7629738269 -->
Review (claude) of 50127b1

Verdict: accepted

**Source independence:** 15 passages compared with 5 sources (Gest, Aok25, Ste20, HA, HTT), none shared beyond formulas and one five-word run forced by the statement; largest share Gest, 51 of 159 locators by my count; contents compared with Gest: independent.

**Research link:** Layers 0–5 are the fixed-κ presentable n-categories of Aoki (2025) and of Scholze's 2026 lecture notes on joint work with Stefanich, on which Stefanich rings and Gestalten are built; Layer 9 is Aoki's comparison with Stefanich (2020) and his disproof of Stefanich's Conjecture 5.5.1 for n = 2. Rests on the README's sources, read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: both findings of the second round (the product Check of §6.3 and the
ambient categories of §§9.1–9.2) are repaired, and so are its three small corrections and two format notes. The
repair of §§9.3–9.4 departs from Aoki's proof of Proposition 4.16 on purpose; I recomputed it and it is right, and the
defect it avoids in the source is real. The fifteen sampled targets agree with the texts at their locators. There
are two small corrections and two format notes, none blocking.

No finding (P1 or P2) is raised in this round.

## Repairs of the second round, one by one

| remark | status | repaired passage (`packages/PresentableNCategories/design/README.md`) |
| --- | --- | --- |
| F01 (§6.3, `R = 1 × 1`) | repaired | "For a semiadditive V (a stable V, or `V = 1Pr`, §1.5) and `R = 1 × 1 = 1 ⊕ 1`, `Mod_R(V) = V × V`, the idempotents of R splitting every module, and the evaluation `V^4 → V × V → V` is `(a_ij) ↦ a_11 ⊕ a_22` … Semiadditivity is needed: for `V = Ani` with the cartesian product, `1 × 1 = ∗ × ∗ = ∗` is the unit". The plan's test `product` of target 6.3 says the same. Recomputed below. |
| F02 (§§9.1–9.2, "large") | repaired | §9.1: "formed in the ∞-category of all ∞-categories of universe u + 1, which need not be locally small"; §9.2: "Let `REX_K` be the ∞-category of the ∞-categories of universe v that admit u-small colimits, with the functors preserving them; no local smallness is asked (Ste20 Notation 5.1.1; Aok25 §2.3)"; `REX_κ` is now defined; Conventions: "Layer 9 also uses ∞-categories of universe u + 1 that are not locally small, such as *PrL*, which are not called large"; a new Check gives the `BG` counterexample. |
| C01 (§5.4, dominance) | repaired | "for every object M of `2Pr_κ` the functor `M → Pr^L_λ ⊗_{Pr^L_κ} M`, `m ↦ Ani ⊠ m`, is dominant … In particular the image of `2Pr_κ → 2Pr_λ` generates `2Pr_λ` under colimits"; §2.1 added to its *Needs*. |
| C02 (§6.4, route) | repaired | "by §3.4 for the commutative algebra `Sp`, the internal Hom of `Pr^L_{κ,st} = Mod_{Sp}(Pr^L_κ)` out of the κ-compact C is the ∞-category of `Sp`-linear colimit-preserving functors"; *Needs* now lists §3.4 and no longer §2.3. |
| C03 (§9.4, `λ + λ`) | repaired, differently from the suggestion and correctly | §9.3 defines `F_ρ` for every ordinal ρ and states "`F_ρ` is λ-good if and only if `ρ ≤ λ`"; Lemma 4.17 is stated "for ordinals ρ, γ and α with `δ + α < ρ` for every `δ < ρ`"; the route of §9.4 takes "an ordinal ρ of cardinality κ with `δ + 2^{κ+ω+2} < ρ` for every `δ < ρ`". The suggestion of the second round ("the ordinal `λ + λ`, of cardinality λ") was wrong, as the repair says: see the rows on §9.3 and §9.4 below. |
| N01 (HA locator) | repaired | supplier contracts: "HA Remark 4.8.1.18 and the proof of Proposition 4.8.1.17, p. 714, and Remark 4.8.1.24, p. 715" (HA lines 27197, 27215, 27247). |
| N02 (Layer 1 Dependencies) | repaired | "Layer 0; EnhancedDerivedSheaves §§E0.4, E0.5, E0.8, E0.9, E5:abstract.4–.5, E5:presentability.1–.2; GeneralizedCohomology §2.11". |

The repaired patterns were looked for in the rest of the text. No other Check forms a product algebra in a base
that is not semiadditive. The remaining uses of "large ∞-category" (Conventions, §§0.1, 1.4, 2.1, 5.3, and
"large relative to v" in §9.2) are all of locally small objects. No other route cites §2.3 for an internal Hom of a
module category. No other ordinal sum is read as a cardinal sum.

## C01 — §9.3 proves the bound "`2^α`-nilpotent" only for `F = F_κ`, and the route of §9.4 uses it for `F_ρ ⊕ F_ρ` and `F_{ρ+ρ}`, where ρ is not a cardinal

§9.3 says "For a regular κ let `F = F_κ` … every object of `T^α_λ(F(C^λ))` is `2^α`-nilpotent" (lines
1253–1255). The route of §9.4 then says of the functors built on the auxiliary ordinal ρ that the objects of the
`T^α_μ` are `2^α`-nilpotent (line 1300). An implementer who formalises §9.3 as stated has the bound for the
cardinal κ only and must prove it again for ρ and `ρ + ρ`.

The bound holds for every ordinal, by the same argument, which I checked: the image of `F_ρ` consists of sums of
the `E_α ⊗ X(α)`, whose transition maps are zero, so it is 1-nilpotent; a cofibre of a map of γ-nilpotent objects
is `γ·2`-nilpotent, and `2^α·2 = 2^{α+1}`; at a limit ordinal one uses that γ-nilpotent implies γ′-nilpotent for
γ′ ≥ γ. State it in §9.3 for `F_ρ` with ρ any ordinal ("for every ordinal ρ and every regular λ ≥ ρ, every object
of `T^α_λ(F_ρ(C^λ))` is `2^α`-nilpotent"), and keep `F_κ` for the lower bound on the complexity.

## C02 — The last sentence of the route of §9.4 describes one sequence of cardinals, and one sequence gives no contradiction

The route ends: "A pullback in `2Pr` would give alternating comparison maps through `Dom_{κ_i}` along an increasing
sequence of cardinals, contradicting this at the successor of their supremum" (lines 1302–1304). With one sequence
`κ_0 ≤ κ_1 ≤ ⋯` one only learns that the colimit of the `Pr_μ ⊗ Dom_{κ_n}` is the value of the pullback at μ. Aoki's
proof of Theorem 4.14 (Aok25 lines 610–627) takes the sequence twice: a second sequence `λ_0 ≤ λ_1 ≤ ⋯` starts at
`λ_0 = (sup κ_n)⁺`, the two colimits agree at `(sup λ_n)⁺`, so the image of `Dom_{λ_0}` generates the colimit of the
`Dom_{λ_n}` there, and that contradicts the non-dominance statement for `λ_0 < λ_n`. Say "along two successive
increasing sequences of cardinals, the second starting above the supremum of the first".

## N01 — In the manifest, the Aok25 entry's `cited_for` reads "Proposition 2.3, Lemmas 2.4, 2.7"; 2.7 is a Proposition (Aok25 line 172), as §1.1 of the README correctly writes.

## N02 — §8.1 gives no source locator in the README, while the plan records "Gest, proof of Proposition 4.4, p. 31" for it (the sentence there that passing to right adjoints is compatible with composition, Gest line 1098). Adding that locator to §8.1 would match the other sections; §7.3 is the roadmap's own lemma and its route is complete without one.

## Verified sound

**Dependency check** (output):

    candidate: PresentableNCategories is not in the merge order yet; checked as if placed after WeakFactorizationOfBirationalMaps (the intake inserts it when its design is accepted)
    depcheck: 28 roadmaps, 123 edges, 0 problem(s)

No UPWARD or CYCLE line. Suppliers: EnhancedDerivedSheaves and GeneralizedCohomology, both on main. Nothing is
consumed from RationalAnalyticPrismatization, AnalyticStacks, RefinedTraceMethods, QuasicoherentSheavesOnPrestacks
or PresentableInfinityCategories; each is named for a coincidence or as a reader of these sections.

**Elaboration.** not available (this lane does not elaborate; say so in the report). A design has no
`Suggested.lean`, so there is no one-tactic probe and no `#check` comparison. The README says that no headline is
statable at the pins. At the pinned Tau Ceti the only compact-object and Ind-completion files I found are
1-categorical (`TauCeti/CategoryTheory/Presentable/Ind.lean`); nothing of the kind exists for quasicategories
under `TauCeti/AlgebraicTopology`.

**Library names opened at the pins.** Mathlib: `Cardinal.univ` with `Cardinal.IsInaccessible.univ`
(`Mathlib/SetTheory/Cardinal/Regular.lean`), which gives the regularity that §9.2 asserts of K;
`CategoryTheory.Bicategory.Adjunction.comp`, with type `f₁ ≫ f₂ ⊣ g₂ ≫ g₁`, `Adjunction.id` and
`Pseudofunctor.mapAdjunction` (`Mathlib/CategoryTheory/Bicategory/Adjunction/Basic.lean`); `SSet.QCat.bicategory`
(`Mathlib/AlgebraicTopology/Quasicategory/StrictBicategory.lean`). That file has no uniqueness of adjoints, so §8.1
asks for something. Tau Ceti: `TauCeti.Biequivalence`
(`TauCeti/CategoryTheory/Bicategory/Biequivalence.lean`), `SSet.IsLocallySmall`
(`TauCeti/AlgebraicTopology/Quasicategory/LocallySmall.lean`), `SSet.HasCardinalFilteredColimits` and
`SSet.PreservesCardinalFilteredColimits` (`…/Quasicategory/CardinalFilteredColimit.lean`), `SSet.HasColimitsOfSize`
(`…/Quasicategory/HasLimits.lean`), `SSet.SymmetricMonoidal` (`…/Quasicategory/SymmetricMonoidal.lean`),
`SSet.InfinityOperad` (`…/Quasicategory/InfinityOperad/Basic.lean`), `SSet.catInfty`
(`…/Quasicategory/Spaces/CatInfty.lean`). The other names were opened in the second round and no changed passage
adds one.

**Supplier citations of the changed sections** (resolved on main).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.1 | GeneralizedCohomology §2.11 | yes | yes | works "in explicit nested universes" and constructs the colimits of `Cat∞`; used here one universe up |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.8 | not on main: a section the design adds at the end of the layer | as planned, yes | the layer ends at §E5:presentability.6 on main; no sentence of that README names .7 or .8; *spectra* there does not state idempotence or `Mod_{Sp}(PrL) ≃` stable |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.2 (*spectra*, *presentableTensor*), §E5:presentability.4 (*IsDualizablePresentable*) | yes | yes | |
| 5.4 | none outside this roadmap | | | §2.1 added, an internal citation |
| 9.2, 9.3, 9.4 | EnhancedDerivedSheaves §E3.1, §E0.4 (from §9.3) | yes | yes | Kan extensions and stability |
| Layer 1 Dependencies | EnhancedDerivedSheaves §E0.4, §E0.9 | §E0.4 yes; §E0.9 a section the design adds | yes | Layer E0 ends at §E0.8 on main and nothing there names E0.9 |
| Supplier contracts | EnhancedDerivedSheaves §E5:presentability.7 | a section the design adds | as planned, yes | locator only changed |
| Consumers, Scope | RationalAnalyticPrismatization §§0.1–0.4; AnalyticStacks §0.7, §§7.2–7.3; RefinedTraceMethods §4.1; QuasicoherentSheavesOnPrestacks §§1.2, 1.5 (open); PresentableInfinityCategories §§5.3–5.5, 5.8 (open) | yes, each heading exists | yes | no README on main names PresentableNCategories |

The three sections for EnhancedDerivedSheaves are the design's record of what the package will add to its supplier,
written as sections with their ids, statements and locators; no "must provide" wording is in the README. The ten
italic EnhancedDerivedSheaves names I reopened (*rightAdjoint_preservesKappaFiltered_iff*,
*categoricalModuleBaseChange*, *IsDualizablePresentable*, *presentable_limit_right*,
*kappaFiltered_limit_interchange_spectra*, *indCompactComparison*, *barrBeckLurie*, *idemCompletion*, *spectra*,
*presentableTensorUniversal*) are all in that README on main.

**Sources: the seeded sample (15 targets) and the changed locators.** The author flagged no locator as unverified.
Read at the locator, all agreeing with the README in number, page and hypotheses:

- 0.2: Gest Definition 2.7 and Remark 2.8 (Gest lines 561–572, p. 18); HTT Notation 5.5.7.7 (HTT line 23628, printed
  503); HA Notation 5.3.2.8 (HA line 34005, p. 900).
- 0.3: HTT Definition 5.5.7.5 (line 23608, printed 503), Proposition 5.5.7.2 (line 23526, printed 501), Notation
  5.5.7.7; Gest Corollary 3.2 (line 673, p. 21).
- 1.1: HA Remark 5.3.2.10 (line 34020, p. 900); HTT Remark 5.5.7.9 and Proposition 5.5.7.11 (lines 23649, 23663,
  printed 504), Corollaries 4.4.5.15 and 4.4.5.21 (lines 14605, 14721, printed 308 and 310); Aok25 Propositions 2.3
  and 2.7, Lemmas 2.4–2.5 (lines 129–177); Gest proof of Theorem 2.9 (lines 584–600, p. 19).
- 1.5: Gest Example 3.5 (1κ), (2κ) (lines 751–796, p. 23).
- 3.1: HA Lemma 5.3.2.12 (line 34077, p. 902), with its four conclusions.
- 3.4: Gest Definition 3.9 (line 920, p. 27), the identifications on p. 26 (lines 912–917), Proposition 3.8 (lines
  879–895, p. 26); HA Corollaries 3.4.1.7, 3.4.1.9 (lines 15269, 15293, p. 402).
- 3.5: Gest Remark 3.10 (line 925, p. 27); HA Proposition 4.2.1.33 (line 19535, p. 511), Theorem 4.8.5.11 (line
  28504, p. 749), Remark 4.8.5.12 (line 28517, p. 750); Aok25 Example 1.11 (line 84).
- 5.1: Gest Definition 1.15 (lines 307–313, p. 12), the paragraph after Example 3.12 (lines 945–954, p. 27), Remark
  4.3 (line 1075, p. 31), Definition 6.1 (line 1712, p. 47); Aok25 Definition 1.2 (lines 51–57).
- 5.5: Gest Remark 3.16 (lines 973–982, p. 28).
- 6.4: HA Proposition 4.8.2.18 (line 27483, p. 722); Gest Theorem 4.19 and its proof (lines 1388–1422, pp. 38–39).
- 7.2: Gest Remark 4.3 (p. 31). 7.3: the roadmap's own lemma; the plan's locator, Gest Definition 4.2 (line 1052,
  p. 30), is the definition of adjoints it refines.
- 8.1: Mathlib declarations, above; Gest proof of Proposition 4.4 (lines 1095–1099, p. 31).
- 9.2: Ste20 Notation 5.1.1 and Proposition 5.1.4 (lines 3139–3175), Definitions 1.1.1 and 5.2.2 (lines 104, 3312);
  Aok25 §2.3, Proposition 2.15, Remark 2.16, Definition 2.17, Theorem 2.18, Lemmas 2.19–2.20 (lines 224–272),
  Theorem A (line 59).
- 9.4: Aok25 Definition 4.15, Proposition 4.16, Lemma 4.17, Theorem 4.14 and their proofs (lines 559–627), Theorem B
  (line 72); Ste20 Conjecture 5.5.1 (line 3566).
- Changed by the repair: Aok25 Example 4.5 (lines 480–481), Example 4.13 (lines 534–558), Lemmas 4.3, 4.7,
  Proposition 4.10 (lines 461–532); HA Remarks 4.8.1.18 and 4.8.1.24, Remark 4.8.4.8 (line 28044, p. 737), Corollary
  4.8.5.21 (line 28674, pp. 754–755).

Every cited work is in the manifest (6 entries, all certified, from author pages or arXiv).

**Adversarial table** (changed passages, sampled targets and headlines; for sections no repair touched, the rows of
the second round that carry computed values are relied on).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 6.3 Check `R = 1 ⊕ 1` | `V = Ani`; `V = D(k)`; `V = 1Pr`; general semiadditive V | `∗ × ∗ = ∗`, modules `Ani`; `D(k × k) = D(k)²`; `Ani × Ani = Ani ⊕ Ani` in `1Pr`; `e_1 + e_2 = 1` acts as the sum of two orthogonal idempotents since `Map(1, R) → Map(M, M)` is additive, so `M = e_1M ⊕ e_2M`; pairing `V^4 → V² → V`, `(a_ij) ↦ (a_11, a_22) ↦ a_11 ⊕ a_22` | holds; fails for `Ani`, as now stated | none |
| 9.1 ambient category | n = 0, 1 | constant `Ani`; *PrL* with `Map(Ani, Ani) = Ani^≃`, not essentially small, an object of the ambient category; index poset of regular cardinals lies in universe u + 1 | holds | none |
| 9.2 `REX_K` | `v = u + 1`, `v > u + 1`; unit; constant `BG`-diagram, G free on K generators | free object on `Δ[0]` is `Ani` of universe u for every v; `Mod^pr(Ani) = (REX_K)^K = PrL`, essentially v-small (at most K classes of pairs (κ, small category)); colimit corepresents `D ↦ Fun(BG, D)^≃`, the closure of the representable in `Fun(BG, ANI)` with endomorphisms G; with local smallness a `g ≠ 1` acts trivially and `φ(g) ≠ 1` in a finite quotient acts nontrivially on the regular Q-anima | holds as stated; the Check is true | none |
| 9.2 K regular | Mathlib | `Cardinal.IsInaccessible.univ` | holds | none |
| 5.4 object-wise dominance | `M = 0`; E from `Pr_κ`; general E | `0 → 0`; `E ⊠ m = Ani ⊠ (E ⊗ m)`; `Pr_λ` generated by `Fun(Δ[1], Ani)`, so every `E ⊠ m` is a colimit of objects of the image | holds | none |
| 6.4 route | `C = Sp`; `∏_I Sp`, `\|I\| < κ`, `≥ κ` | `Fun^L(Sp, Sp) = Sp`; the canonical map `C ⊗ C^∨ → Hom(C, C)` is κ-good and an equivalence of underlying ∞-categories, hence an equivalence of `Pr^L_κ`, so the coevaluation is κ-good; for `\|I\| ≥ κ` the identity does not factor through `∏_J Sp` | holds | none |
| 9.3 `X(α)`, `Y(α)` on an ordinal ρ | α = 0, successor, limit | `colim_{β<α} Y(β)` is 𝕊 on `[0, α)` (the poset `[γ, α)` has a least element), so `X(α)` is 𝕊 at α only; `X(0) = Y(0)` | holds | none |
| 9.3 `F_ρ` λ-good iff `ρ ≤ λ` | `ρ = λ`; `ρ = λ + 1`; `λ = ω` | for α < λ the colimit is λ-small; `Map(X(λ), E) = fib(E(λ) → lim_{β<λ} E(β))`: 0 for `E = Y(j)`, j < λ (the limit is computed above j), and `fib(0 → 𝕊) = Σ^{-1}𝕊` for their λ-filtered colimit; same at `λ = ω` | holds; the functor on `λ + λ` is not λ-good | none |
| 9.3 nilpotence bound | α = 0, successor, limit; `Y(β)` | image objects have zero transition maps (1-nilpotent, `2^0 = 1`); cofibre of γ-nilpotents is `γ·2`-nilpotent, `2^α·2 = 2^{α+1}`; `Y(β)` is γ-nilpotent iff γ > β (take δ = 0 when γ ≤ β) | holds for every ordinal, stated for κ only | C01 |
| 9.3 Lemma 4.17 for ρ closed under `+α` | `ρ = ω`, α = 1; `ρ = ω + 1`, α = 1; α = 0; γ ≤ α | both Kan extensions along the two segments are extension by zero; `j_*D` is `lim_{ρ^op} D` above ρ; under the closure D is zero as a pro-object (cofinally many transition maps null), so the limit is 0 and `j_! = j_*`; `ω + 1` is not closed and `E(ω)` can be nonzero; the four mapping spectra: `Map(j_!D, i_*E) = 0`, `Map(i_*E, j_*D) = 0`, the two diagonal ones full; sums stay α-nilpotent because `β < ρ` gives `β + α < ρ` | holds | none |
| 9.4 route, the ordinal ρ | κ = ℵ₁; general uncountable κ | `2^κ = κ` (ordinal power: `\|2^α\| < κ` for α < κ), `2^{κ+ω+2} = κ·ω·4`, `ρ = κ·ω²`, `\|ρ\| = κ`; `δ < θ·n` gives `δ + θ ≤ θ·(n+1) < θ·ω` | holds | none |
| 9.4 route, the morphism | `F_ρ`, `F_{ρ+ρ}`; `Y(ρ)` | `ρ + ρ < κ⁺`, so both are κ⁺-good; `i_*Y(α) = cofib(colim_{β<ρ} Y(β) → Y(ρ + α))`, a colimit of size κ, κ⁺-compact; in the image the map from ρ down to β < ρ is zero, in `Y(ρ)` it is the identity | a morphism of `Dom_{κ⁺}`, not an equivalence | none |
| 9.4 route, maps out of `Dom_κ` | F in `Dom_κ`, μ ≥ λ > κ | `c_κ(F) ≤ κ`, `c_μ(F) ≤ κ + ω + 2`; a morphism to F′ sends `D^μ` into `T^{κ+ω+2}_μ(F′(C′^μ))`; on `2^α`-nilpotent objects, `2^α ≤ 2^{κ+ω+2}`, Lemma 4.17 for ρ is fully faithful, and by induction on α essentially surjective onto `T^α_μ` | `Map(F, −)` does not see the morphism; non-dominance follows by closure under colimits | C01 |
| 9.4 `Dom_κ` | `0 → 0`, `0 → C`, identities | `End(0) = ∗` in `Pr^L_st`, so the fibre over 0 is the full subcategory of arrows with zero cofibre | holds | none |
| 0.2 morphisms | `X ↦ X × A` on `Ani` | point ↦ A, κ-compact iff `\|A\| < κ` | holds | none |
| 0.3 adjoints | free abelian group; `− ⊗ ⊕_ℕ ℤ` on `D(ℤ)` | finite sets ↦ finitely generated free groups; right adjoint `∏_ℕ` does not commute with the filtered colimit of finite sums | holds | none |
| 1.1 forgetful functor | finite sets; two copies of `Δ[0]` | pushouts and finite coproducts in a 1-category give all finite colimits of its nerve; coproduct in `Rex_{ℵ₀}` is `Δ[0]`, in `Cat∞` two points | holds | none |
| 1.5 product against coproduct | `∏_I Ani`, `\|I\| ≥ κ` | `Map_{Ind}(y(∗_I), "colim" e_J) = colim_J Map(∗_I, e_J) = ∅`, while both have image `(∗)_I` with `Map = ∗` | not fully faithful, as stated | none |
| 3.1 choice of κ | `D(R)`; `Fun(BC_p, Sp)` | `⊕_n Σ^n Hℤ/p = ∏_n Σ^n Hℤ/p`; `π_0` of fixed points `∏_ℕ ℤ/p` against `⊕_ℕ ℤ/p`; `𝕊[C_p] ⊗ 𝕊[C_p] = ⊕_p 𝕊[C_p]`, so ℵ₁-compacts are closed under ⊗ | holds | none |
| 3.4 linear categories | `C = Ani`; generators `C ⊗ Fun(Δ[n], Ani)` | `Mod_Ani = Pr^L_κ`; relative tensor is a colimit, preserved by `Pr^L_κ → PrL`; on generators the comparison is `Ind_κ Fun(Δ[n], N^κ) → Fun(Δ[n], N)` | holds | none |
| 3.5 enrichment | `C = Ani`; `D = Mod_A(C)`, `X = A`; X κ-compact | `Hom = Map`; `Hom(A, Y) = Y`; `V ⊗ X` κ-compact, so `Hom(X, −)` commutes with κ-filtered colimits | holds | none |
| 5.1 tower | n = 0, 1; unit | `S ↦ colim_S Ani = Fun(S, Ani)`; `nPr = Mod_1(nPr)`, so `End_{nPr}(1) = (n−1)Pr` by full faithfulness | holds | none |
| 5.5 compact objects | n = 0, 1; `k[x_i]`, `\|I\| ≥ ℵ₁` | `(1Pr)^κ`; `(2Pr)^κ = Mod_{1Pr}((1Pr)^κ)` when `1Pr` is κ-compact; unit ℵ₁-compact, underlying space of dimension `\|I\|` | holds | none |
| 7.2 functoriality | forgetful `nPr → kPr`; whiskering by a non-compact F | underlying ∞-category of `Hom_M(X, Y)` unchanged, so objects, κ-compact objects and `π_0 Map` agree; `F ⊠ −` is linear and colimit-preserving, κ-good iff F is κ-compact | holds | none |
| 7.3 adjunctions | n = 2; n ≥ 3 | locally full; `α ↦ (εF)∘(Fα)` has inverse `β ↦ (Gβ)∘η` and sends η to `id_F`, the image of the unit; `F ≫ G` is κ-compact | holds | none |
| 8.1, 8.2 directions | identity; unit and counit of `F^R ⊣ F` | `(Fη^R)∘(ε^R F)` is right adjoint to `(εF)∘(Fη) ≅ id`; unit `ε^R : 𝟙 Y ⟶ F^R ≫ F`, counit `η^R : F ≫ F^R ⟶ 𝟙 X`, matching Gest (ii) in applicative order | holds | none |
| headline: self-membership | κ = ℵ₁; κ weakly inaccessible | three shapes; `Rex_κ = lim_λ Rex_λ` since a κ-small diagram is λ-small for some regular λ < κ | holds | none |
| headline: module categories | `Ani`, `D(R)`; `CAlg(D(ℚ))` | hypotheses hold; `ℚ[t] ⊗ (ℚ[t] ⊔ ℚ[t])` has 3 variables against 4, so "morphism of `Pr^L_κ`", not of `CAlg(Pr^L_κ)` | holds | none |
| headline: size | n = 1; `μ = λ` | both sides *PrL*; `Pr_λ ⊗_{Pr_κ} Dom_κ → Dom_λ` not dominant, so not an equivalence | holds | none |

**Downstream use.** The statements were taken from the Summary and the Downstream consumers section, which name
RationalAnalyticPrismatization Layer 0 and AnalyticStacks §§7.2–7.3.

- Downstream use: the module-category embedding as RationalAnalyticPrismatization §0.1 states it, 5 clauses: C a
  commutative algebra of `Pr^L_κ` → Layer 3 standing hypothesis and §3.1; `CAlg(C)` → §3.3; `CAlg(Mod_C(Pr^L_κ))` →
  §3.4; fully faithful with right adjoint `End_D(1)` → §4.1 with §3.5; a morphism of `Pr^L_κ` → §4.1 with §1.1.
- Downstream use: "f has a right adjoint in `A_{m+1}`" of RationalAnalyticPrismatization §§0.3–0.4 and "adjoint in
  `Pr_X`" of AnalyticStacks §7.3, 4 clauses: an object of `(m+1)Pr` → §5.1; its 1-morphisms and 2-morphisms → §7.1
  (`h₂^κ`) with §7.3; adjunction → Mathlib `CategoryTheory.Bicategory.Adjunction`; a V-linear colimit-preserving
  right adjoint at level two → §7.4.
- Downstream use: the ambidexterity criterion as RationalAnalyticPrismatization §0.4 applies it, 4 clauses: an
  object of `nPr`, n ≥ 3 → §5.1; F with a right adjoint → §7.1; unit and counit with right adjoints in the
  endomorphism objects → §8.2 (i) with §8.1; conclusion `F^R ⊣ F` → §8.2, in `h₂` and in `h₂^κ`.

**Headline theorems.** Four, from the Summary: self-membership (§§2.1, 2.2, 2.4), module categories and the tower
(§§4.1, 5.2), ambidexterity (§8.2), size (§§9.2, 9.4). Each is stated in its layer with the hypotheses of the
Summary. None is statable at the pins, for the reason the Summary gives; there is no Lean file to hold padding.

**Completeness and style.** Every layer ends with Examples and Dependencies; the *Needs* lines of the changed
sections list what their statements and routes use (§5.4 now §2.1, §6.4 now §3.4, §9.1 now GeneralizedCohomology
§2.11). I found no process words, pull-request numbers, LaTeX delimiters or machine paths in the README, and no
executable procedure.

**Duplication audit.** By object: κ-compact objects, *PrL*, *PrR*, the tensor product, algebras and modules are
cited from EnhancedDerivedSheaves; `Ind_κ` and `Cat∞` from GeneralizedCohomology §2.11; bicategories, adjunctions
and their composition from Mathlib. The three sections for EnhancedDerivedSheaves are stated in no roadmap on main
(searched that README for an internal Hom of *PrL*, for `Sp`-modules in *PrL* and for compactness in `Cat∞`). No
other open pull request changes this roadmap, none drops an id it cites, it cites no id that only an open revision
defines, and it is not a second copy of a roadmap on main.

Overlap check: read EnhancedDerivedSheaves, RationalAnalyticPrismatization, AnalyticStacks (main) and QuasicoherentSheavesOnPrestacks (open); `Pr^L_κ`, Gabriel–Ulmer duality, `A ↦ Mod_A(C)`, the tower and the ambidexterity criterion are stated here and in RationalAnalyticPrismatization §§0.1, 0.4 for its uncountable κ (the triage of this roadmap records the operator's decision that this roadmap states them in general; put to the human reviewers); `StRing` is RationalAnalyticPrismatization's and §5.3 says so; `A ↦ Mod_A` over `D(ℤ)` is QuasicoherentSheavesOnPrestacks §1.2, a special case not consumed; AnalyticStacks §§7.2–7.3 state cases for their κ and own nothing shared; EnhancedDerivedSheaves owns *PrL*, the tensor product and dualizable presentable stable ∞-categories, all cited.

**Copyright and arrangement.** Fifteen passages set beside the source: §5.4 against Aok25 Example 4.5; §9.1
against Definition 1.2; §9.2 against §2.3 and Definition 2.17 and against Ste20 Notation 5.1.1; the statement of
Lemma 4.17 in §9.3 against Aoki's; the route of §9.4 against the proofs of Proposition 4.16 and Theorem 4.14; §0.2
against Gest Definition 2.7 and Remark 2.8; §0.3 against Gest Corollary 3.2 and HTT Definition 5.5.7.5; §1.5
against Gest Example 3.5; §3.1 against HA Lemma 5.3.2.12; §3.4 against Gest pp. 26–27; §3.5 against Remark 3.10;
§5.1 against Definition 1.15 and Remark 4.3; the route of §6.4 against the proof of Theorem 4.19; §8.2 against
Proposition 4.4; the route of §1.1 against the proof of Theorem 2.9. All are the README's own sentences. The
closest is §5.4, which shares with Example 4.5 the two facts the mathematics forces and a run of five words. The
route of §9.4 is no longer Aoki's at its central step. Arrangement: the layers are those of the second round, which
set them beside Gest's lectures and found no one-to-one run (Layer 1 joins the proof of Theorem 2.9 with Lecture
III; Layer 6 draws on Lectures IV and VI; Layers 7–8 split one subsection; Layer 9 is Aoki's §§2.3 and 4); I
reread Gest's section headings in the pages sampled and agree.

Source independence: 15 passages compared with 5 sources (Gest, Aok25, Ste20, HA, HTT), none shared beyond formulas and one five-word run forced by the statement; largest share Gest, 51 of 159 locators by my count; contents compared with Gest: independent.

Research link: Layers 0–5 are the fixed-κ presentable n-categories of Aoki (2025) and of Scholze's 2026 lecture notes on joint work with Stefanich, on which Stefanich rings and Gestalten are built; Layer 9 is Aoki's comparison with Stefanich (2020) and his disproof of Stefanich's Conjecture 5.5.1 for n = 2. Rests on the README's sources, read.

## Not verifiable

- Elaboration and the one-tactic probe: no `Suggested.lean` at the design stage.
- Campion's note, cited by Gest for Theorem 2.9 and Proposition 2.11, is not a source of the README and was not
  read; the README rests on Aok25 Proposition 2.3 and on Gest's sketch. The claim of §2.4 that for a weakly
  inaccessible κ no `Pr^L_λ`, λ < κ, has `Pr^L_κ` as a retract rests on that sketch; I checked the colimit
  description and not the non-retraction.
- Henry's paper, which Aok25 Remark 3.3 cites for the optimality of the bounds repeated in §1.3, was not read.
- The coherence of the bicategories of §§3.5, 7.1–7.3 and 8.1 was checked on cells, directions and the instances
  above, not as a construction.
- The three sections for EnhancedDerivedSheaves exist as the design's description; their text is reviewed when the
  package writes it.

## Source issues

- **Error** in Aok25 at the proof of Proposition 4.16, printed p. 12: the source says the functor of Example 4.13 built on the ordinal sum of λ with itself is a morphism of λ-compactly generated categories; it should be built on an ordinal below λ, since the skyscraper at λ is not λ-compact; affects the proof.
- **Misprint** in Aok25 at Example 4.13, printed p. 12: the source says the constant diagram at 0 is not nilpotent for any bound below κ; it should be a representable at an ordinal at least the bound, the one at 0 being supported at 0; affects the proof.
- **Error** in Aok25 at Remark 2.10 and Lemma 2.11, printed p. 5: the source says the module-category functor is a morphism of commutative algebras of the κ-compactly generated categories; it should be a coproduct-preserving morphism there, since algebras with their coproduct are no such algebra; affects nothing.
- **Gap** in Gest at Proposition 3.8, p. 26: the source says the two internal Homs agree for every κ-compact source; its proof uses that κ-small limits agree, which needs κ uncountable, and at the countable cardinal anima with an endomorphism give a counterexample; affects a stated result.
- **Misprint** in Gest at Remark 3.16, p. 28: the source says the κ-compact objects of the n-th level are the Ind-completion of the small n-th level; it should be the small n-th level itself, the whole level being its Ind-completion; affects nothing.

## For the human reviewers

- Scope: the source with the largest share of locators, Gest, is unpublished lecture notes (author page, February 2026, no arXiv version); the results taken from it are also in Aok25 (arXiv, 2025), HTT and HA.
- Scope: §§9.3–9.4 replace a step of Aoki's proof of Proposition 4.16 (arXiv v1, not yet refereed) by the roadmap's own argument with another ordinal; I checked the argument, and no published source states it.
- Ownership: RationalAnalyticPrismatization §§0.1 and 0.4 on main state `Pr^L_κ`, the embedding, the tower and the ambidexterity criterion as their own targets; this design states them in general (Scope table of `design/README.md`), following the operator decision recorded in `target.md`.
- Ownership: PresentableInfinityCategories §§5.3–5.5 and 5.8 (an open pull request) plan `Pr^L_κ`, `Pr^R_κ` and their duality on other carriers; the design names the coincidence and cites neither way.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "50127b1832c51f6e32a36cde1159d1147f1ace49", "job": "REV-DESIGN-PresentableNCategories~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
