# PKG-PresentableNCategories

Package of the accepted design (`design/README.md`, `design/plan.json`, accepted by REV-DESIGN~3 with 0 findings).
Deliverables: `packages/PresentableNCategories/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.CT"`),
`sources.toml`, `additions.json` and three units under `additions/`. `design/plan.json` is unchanged.

## Headline theorems

| headline | README | Lean | what the pins lack |
| --- | --- | --- | --- |
| `Pr^L_κ` is κ-compactly generated, for every regular κ | §2.1 | not statable | κ-compact objects, κ-accessible and presentable quasicategories (EnhancedDerivedSheaves §E0.8), so no `Pr^L_κ` or `Rex_κ` |
| `Pr^L_κ` is a commutative algebra of itself, for every regular κ | §2.2 | not statable | the above, the tensor product of presentable ∞-categories (EnhancedDerivedSheaves §E5:presentability.2) and commutative algebras in an ∞-category |
| `Pr^L_κ` is κ-compact in itself for successor κ | §2.4 | not statable | as for §2.1 |
| Gabriel–Ulmer duality `Pr^L_κ ≃ Rex_κ` | §1.2 | not statable | as for §2.1, and `Ind_κ` (GeneralizedCohomology §2.11) |
| `A ↦ Mod_A(C)` fully faithful, κ-good, right adjoint `End(1)` | §4.1 | not statable | module ∞-categories and commutative algebras in an ∞-category, linear presentable ∞-categories |
| tower embeddings `CAlg(nPr) → CAlg((n+1)Pr)` fully faithful and κ-good | §§5.1–5.2 | not statable | as for §4.1 |
| ambidexterity criterion, n ≥ 3 | §8.2 | not statable | the enrichment of an object of `nPr` and its homotopy bicategories `h₂M`, `h₂^κM`; a statement in an arbitrary bicategory does not express it (the adjoints of η, ε live one level higher) |
| Aoki's `nPr` = Stefanich's, every enlargement | §9.2 | not statable | all of the above, and colimits over the regular cardinals in quasicategories of universe u + 1 |
| the cospan `Fun(Δ[1], Pr^L_st) → Pr^L_st ← 0` has no pullback in `2Pr` | §9.4 | not statable | as for §9.2 |

The first three missing carriers are the objects of EnhancedDerivedSheaves and GeneralizedCohomology that every layer
consumes. Defining a κ-compactness predicate in `Suggested.lean` (it would need a corepresented mapping-space functor,
which the pins also lack) would plan EnhancedDerivedSheaves §E0.8 again, so nothing is defined for the sake of a
statement. `Suggested.lean` is the module docstring (the list above), `namespace TauCetiRoadmap.PresentableNCategories`
and its `end`; the README's Conventions (**Formal statements.**) say the same.

## Elaboration

`lake env lean packages/PresentableNCategories/Suggested.lean` (run from the content checkout; header `module`,
`import Mathlib.SetTheory.Cardinal.Regular`, whose olean exists at the pin): no output at all, so 0 errors, 0 warnings
and 0 `sorry` warnings. The file declares nothing, so the `#check @name` comparison has no declaration to compare; I
did not add one. The import is kept for the docstring's `Cardinal.IsRegular`; no `TauCeti.*` module is imported, so
nothing had to be built.

Full gate on a scratch copy of the three files (`gate <scratch>/gatewt PresentableNCategories`):

    gate PresentableNCategories: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
      git: git status --short: fatal: not a git repository (or any of the parent directories): .git

`git=1` is an artefact of the scratch copy (no repository there); every content check is 0.

## Dependency check

    depcheck: 28 roadmaps, 123 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. Suppliers: EnhancedDerivedSheaves and GeneralizedCohomology (both on main), Mathlib
and Tau Ceti. RationalAnalyticPrismatization and AnalyticStacks appear only under Downstream consumers and in Scope.

## What changed from the design, and why

- **Opening.** Rewritten to the shape: summary, the four headlines with their hypotheses, the nearest neighbours
  without section numbers or locators (498 words). The layer guide moved to `## How to read the build`, with the
  dependency structure of the layers added; the paragraph on `Suggested.lean` moved to Conventions.
- **REV-DESIGN~3 C01 (§9.3).** The nilpotence bound is now stated for every ordinal ρ, every regular λ ≥ ρ and every
  α (`T^α_λ(F_ρ(C_ρ^λ))` is `2^α`-nilpotent), with its induction; `F_κ` is kept for the lower bound `c_λ(F_κ) ≥ κ`.
  The route of §9.4 uses the bound for `F_ρ ⊕ F_ρ` and `F_{ρ+ρ}` with `ρ + ρ < κ⁺ ≤ μ`, which this now covers.
- **REV-DESIGN~3 C02 (§9.4).** The last step now takes two sequences, the second starting at `λ_0 = (sup κ_n)⁺`,
  identifies both colimits at `λ_∞ = (sup λ_n)⁺` with `L(λ_∞)`, and concludes that the image of `Dom_{λ_0}` generates
  that of every `Dom_{λ_n}`, against Proposition 4.16 for `λ_0 < λ_1` (Aok25 proof of Theorem 4.14, Aok25 lines
  610–627).
- **REV-DESIGN~3 N01.** Manifest, Aok25 `cited_for`: "Propositions 2.3, 2.7, Lemma 2.4" (Proposition 2.7 at Aok25 line
  172).
- **REV-DESIGN~3 N02 (§8.1).** Locator added: Gest, proof of Proposition 4.4, p. 31 (Gest lines 1095–1099: forming
  right adjoints is compatible with composition).
- **Correction of a Check (§8.2, diagonal of `Mod_V(1Pr)`).** The design said "the components of ε are the
  projections" with right adjoints "the inclusions by 0", and for `V = Ani` "the right adjoint `a ↦ (a, ∗)` of a
  projection". Computed under `End_M(X × X) ≃ X^{2×2}` (M is semiadditive, its forgetful functor to `Pr^L_κ`
  preserving finite products and coproducts), `F^R ≫ F` is the matrix with V in every entry and `𝟙` the matrix with
  V on the diagonal and 0 off it, so the entries of ε are `id_V` and `V → 0`, not projections `V × V → V`. Right
  adjoints: `0 → V` picking the zero object (stable V, colimit-preserving) and `0 → Ani` picking `∗` (`V = Ani`, does
  not preserve the initial object); left adjoint for the dual form `0 → Ani` picking `∅`. The verdicts of the Check
  ((i) for stable V, only the dual form for `Ani`) are unchanged.
- **§6.1.** The duality datum is identified with an exact pairing of Mathlib (`CategoryTheory.ExactPairing`, coevaluation
  `1 → X ⊗ X^∨`, evaluation `X^∨ ⊗ X → 1`, the README's c and e) in the symmetric monoidal homotopy category; added to
  the Mathlib contracts and the Layer 6 Dependencies. The sentence naming QuasicoherentSheavesOnPrestacks §1.5 inside
  §6.1 was an ownership remark in a layer; it now points to Scope and ownership, which already had it.
- **§1.1.** Locator made exact: HTT Proposition 5.5.7.11 and its proof, printed pp. 504–505 (the reduction to a
  filtered colimit of quasicategories is on p. 505, HTT lines 23677–23686); EnhancedDerivedSheaves §E0.9 uses it.
- **Supplier contracts.** The three EnhancedDerivedSheaves sections are listed like the others, with their target
  names and locators, without "adds" wording.

No target, Check or worked example of the design was dropped. No layer id or section id changed.

## Supplier additions

The three `gaps` of the plan are realised as additions to EnhancedDerivedSheaves (on main, not completed, no open pull
request of it adds these ids: `roadmaps grep 'E0\.9|E5:presentability\.[78]'` finds nothing at the 351 heads or on
main). EnhancedDerivedSheaves on main (`roadmaps show`, index of 18:12) is identical to the content checkout: Layer E0
ends at `### E0.8`, Layer E5:presentability at `### E5:presentability.6`; neither README sentence names E0.9, .7 or .8.

| slug | unit | id | placement |
| --- | --- | --- | --- |
| `kappa-small-simplicial-sets-compact-in-catinfty` | `additions/kappa-small-simplicial-sets-compact-in-catinfty.md` | E0.9 | end of Layer E0, after `### E0.8`, a `###` heading like it |
| `presentable-internal-hom` | `additions/presentable-internal-hom.md` | E5:presentability.7 | end of Layer E5:presentability, after `### E5:presentability.6` |
| `spectra-idempotent-in-prl` | `additions/spectra-idempotent-in-prl.md` | E5:presentability.8 | after .7 (records in that order in `additions.json`) |

Each unit is in the supplier's style (bold-labelled targets with italic names, `Provide …`, Checks, *Proof route.*,
*Needs:*), carries no record line, no gap wording and no HTML comment, and cites only HTT and HA, both already in the
supplier's References, with locators this README also gives (HTT Propositions 5.4.1.2, 5.5.3.8, 5.5.7.11 and its
proof; HA Remarks 4.8.1.18, 4.8.1.24, proof of Proposition 4.8.1.17, Example 4.8.1.23, Proposition 4.8.2.18). Their
*Needs:* lines cite only sections of EnhancedDerivedSheaves, BordismFormalGroups F6.5 (already in Layer E0's
Dependencies) and Tau Ceti `SSet.IsCardinalFiltered` (already there), so no list line of the supplier needs an entry.
EnhancedDerivedSheaves' `Suggested.lean` carries no signature for Layers E0 or E5:presentability (its docstring says
they lack carriers), so no `.lean` unit is written. The design's E0.9 cited Aok25 Lemma 2.4 for `κ = ℵ₀`; Aok25 is
not in the supplier's References, so the unit proves the `ℵ₀` case in its route instead (maps out of a finite
simplicial set and cores commute with filtered colimits of quasicategories).

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 2.1, 2.2, 2.4 | EnhancedDerivedSheaves §E0.9 | addition (this package) | yes | κ-small simplicial sets κ-compact; `Δ[1] × Δ[1]`, `Λ²₀`, discrete λ compact; `Cat∞` compactly generated by `Δ[1]` |
| 2.3 | EnhancedDerivedSheaves §E5:presentability.7 | addition (this package) | yes | `Fun^L(C, D)` presentable, internal Hom of *PrL* |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.8 | addition (this package) | yes | `Sp` idempotent, `Mod_{Sp}(PrL) → PrL` fully faithful onto stable |
| 6.1 | EnhancedDerivedSheaves §E5:abstract.1 | yes (main) | yes | symmetric monoidal ∞-categories |
| E0.9 (unit) | EnhancedDerivedSheaves §E0.5, §E0.8; BordismFormalGroups F6.5 | yes (main) | yes | `Cat∞`, its colimits (consumed by F6.5 from GeneralizedCohomology G2.11, which also states generation by `Δ[0]`, `Δ[1]` "by spines, finite cell attachment and filtered unions"); *IsKappaCompact* |
| E5:presentability.7 (unit) | *PrL*, *presentableTensor*, *presentableTensorUniversal*, *isPresentable_iff_accessibleLocalization* | yes (main, §§E5:presentability.2, E0.8) | yes | |
| E5:presentability.8 (unit) | *spectra*, *stabilization*, *sigmaInfinity*, *commutativeAlgebras*, *leftModuleObjects* | yes (main, §§E5:presentability.2, E5:abstract.2) | yes | |

## Duplication sweep and ownership (by object)

Nothing was deleted: no definition or theorem of the design is stated by Mathlib, Tau Ceti or another roadmap in its
generality. Checked:

- Mathlib at the pin: `CategoryTheory.Bicategory.Adjunction.comp` (`Bicategory/Adjunction/Basic.lean:161`),
  `Pseudofunctor.mapAdjunction` (`:376`), `SSet.QCat.bicategory` (`Quasicategory/StrictBicategory.lean:65`),
  `Cardinal.IsRegular` (`SetTheory/Cardinal/Regular.lean:40`), `Cardinal.univ` (`SetTheory/Ordinal/Univ.lean`, with
  `Cardinal.IsInaccessible.univ` at `Regular.lean:340`), `CategoryTheory.ExactPairing` (`Monoidal/Rigid/Basic.lean:77`)
  are cited, not restated. Mathlib has no uniqueness of adjoints in a bicategory beyond `conjugateIsoEquiv`
  (`Adjunction/Mate.lean:608`), so §8.1's uniqueness stays (it can use that equivalence).
- Tau Ceti at the pin: `SSet.spaces`, `SSet.catInfty`, `SSet.IsLocallySmall`, `SSet.IsCardinalFiltered`,
  `SSet.HasCardinalFilteredColimits`, `SSet.PreservesCardinalFilteredColimits`, `SSet.HasColimitsOfSize`,
  `SSet.SymmetricMonoidal`, `SSet.InfinityOperad` (all in namespace `SSet`), `TauCeti.Biequivalence`; no κ-compact
  object, Ind, presentability or module ∞-category for quasicategories (the only Ind file is 1-categorical,
  `TauCeti/CategoryTheory/Presentable/Ind.lean`).
- Dualizable objects of a symmetric monoidal ∞-category (§6.1): no roadmap on main defines them (no README on main
  cites HA 4.6.1.6, 4.6.1.7 or 4.6.1.10; VStackSheavesAndLisseCategoriesPartII uses Mathlib's 1-categorical
  `ExactPairing` in bicategories; EnhancedDerivedSheaves §E5:presentability.4 defines dualizable presentable stable
  categories only). QuasicoherentSheavesOnPrestacks (open, earlier in the order) §1.5 uses dualizable objects and
  states detection in limits (HA 4.6.1.11) without defining them; neither consumes the other, as Scope says.
- The three additions: not stated on main or at the open heads, except the coincidence below.
- **New coincidence recorded in Scope:** AccessibleInfinityCategories §§3.1.3–3.1.4 (open, InfinityCategoryTheory
  family, not in the merge order) plans HTT Proposition 5.4.1.2's characterization of κ-compact objects of `Cat∞` and
  the ω-compactness of finite simplicial sets, i.e. the content of EnhancedDerivedSheaves §E0.9. A roadmap on main is
  earlier than every open one, so the addition goes to EnhancedDerivedSheaves and that Part would cite it.
- Ownership against open pull requests was checked with `roadmaps grep`/`show` at the heads of the index (351 open
  roadmap pull requests), including QuasicoherentSheavesOnPrestacks and the InfinityCategoryTheory family; no
  declaration of `Suggested.lean` exists, so none takes another roadmap's qualified name.

Notions moved down from later roadmaps: none. Ids cited that an open pull request drops: none (overlaps report).

## Adversarial pass

Rows for every statement written or changed here, the headlines, and the design statements re-computed while writing.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §9.3 bound, every ρ | α = 0; α = 1; limit α; `Y(1)` | α = 0: `⊕ E_β ⊗ X(β)` has value `E_γ` at γ and zero transitions, 1 = `2^0`; α = 1: `Y(1) = cofib(Σ^{-1}X(1) → X(0))` lies in `T^1` and is 2-nilpotent, not 1-nilpotent (`Y(1)(1) → Y(1)(0)` is the identity); cofibre Q of γ-nilpotents: `Q(β+γ+γ) → Q(β+γ)` factors through `B(β+γ)`, then `B(β+γ) → B(β)` is 0, so γ·2; `2^α·2 = 2^{α+1}` | holds | stated for every ρ (C01) |
| §9.3 `c_λ(F_κ) ≥ κ` | α finite; α infinite < κ | `Y(β)` γ-nilpotent iff γ > β (δ = 0 gives `Y(β)(γ) → Y(β)(0)`, the identity for γ ≤ β); `\|2^α\| = \|α\| < κ` for infinite α; `Y(2)` is 3- not 2-nilpotent, so not in `T^1` | holds | none |
| §9.4 two sequences | `λ_0 = (sup κ_n)⁺`, `λ_1 > λ_0` | base changes of the interleaved `L(κ_n)`, `L(λ_n)` to `λ_∞` are `L(λ_∞)` with identity transitions, so both colimits are `L(λ_∞)`; the comparison is induced by `Dom_{κ_n} → Dom_{λ_m}`, which factor through `Dom_{λ_0}` as `κ_n < λ_0`; Prop 4.16 with `(κ, λ, μ) = (λ_0, λ_1, λ_∞)` | contradiction reached | rewritten (C02) |
| §9.4 ρ | κ = ℵ₁ | `ρ = 2^{κ+ω+2}·ω = κ·ω²`, `\|ρ + ρ\| = ℵ₁ < ℵ₂ ≤ μ`, so `F_ρ`, `F_{ρ+ρ}` are μ-good and the bound of §9.3 applies (ρ + ρ ≤ μ) | holds | none |
| §8.2 Check, diagonal | stable V; `V = Ani`; `V = 0` | `End(X × X) ≃ X^{2×2}`; `F^R ≫ F ↦ [[V,V],[V,V]]`, `𝟙 ↦ [[V,0],[0,V]]`; ε entries `id_V`, `V → 0`; right adjoint of `V → 0` picks the terminal object: 0 in stable V (preserves the empty colimit), `∗` in `Ani` (does not); right adjoint of the diagonal `(a,b) ↦ a × b`: `(∗ ⊔ ∅) × (∅ ⊔ ∗) = ∗` against `∗×∅ ⊔ ∅×∗ = ∅`; left adjoints `⊔` and `0 → Ani` at ∅ preserve colimits; V = 0: all entries 0, (i) holds | verdicts unchanged, description corrected | rewritten |
| §8.2 Example `k → k[x]` | η, ε; dual form | η ↔ `D(k) → D(k[x])`, right adjoint restriction (κ-good for κ > ℵ₀, `k[x] = ⊕_ℕ k`); ε ↔ `D(k[x,y]) → D(k[x])`, `k[x] = k[x,y]/(x − y)` perfect, so restriction has a right adjoint and is κ-good; dual form needs a right adjoint of `η^R` = restriction `D(k[x]) → D(k)`, which is `∏_ℕ`, not colimit-preserving | (i) holds, dual form fails, as stated | none |
| §8.1 locator | Gest p. 31 | Gest lines 1095–1099, page marker 32 at line 1101 | locator correct | added (N02) |
| §6.1 orientation | X = ∗ and ∅ in `Ani`; Mathlib `ExactPairing X Y` | coevaluation `𝟙 → X ⊗ Y`, evaluation `Y ⊗ X → 𝟙`, Y = `X^∨`: matches c, e and HA Lemma 4.6.1.6 (e : B ⊗ C → 1, c : 1 → C ⊗ B with B = `X^∨`); ∗: c = e = id; ∅: no c : ∗ → ∅ | holds | ExactPairing added |
| §6.1 Check, `Ani` | X = two points | first triangle composite `x ↦ (c₁, c₂, x) ↦ c₁` is constant, not the identity | only ∗ dualizable | none |
| E0.9 statement | `Δ[0]`; discrete ℕ at ω and ω₁; `Bℕ` | `Map(Δ[0], colim C_i) = core(colim C_i) = colim core(C_i)`; `Map(ℕ, colim_F F) = colim_F F^ℕ` = maps with finite image, the identity of ℕ is not one; ℕ has ℵ₀ < ω₁ simplices; `Δ[1]/∂Δ[1]` has one nondegenerate edge and its free category is the monoid ℕ | holds; κ-small means up to equivalence | new unit |
| E0.9 converse | κ = ω | `Bℕ` compact; the five conditions of HTT 5.4.1.2 are stated for uncountable κ only, and the converse is stated for uncountable κ | holds as scoped | none |
| E5:presentability.7 | `C = Spaces`; `C = Δ[0]`; `D = Δ[0]` | `FunL(Spaces, D) ≃ D`; `FunL(Δ[0], D)` = initial objects of D, contractible, while `Fun(Δ[0], D) = D`; `Map(E, Hom(Δ[0], D)) ≃ Map(E ⊗ Δ[0], D) = Map(Δ[0], D) = ∗`, so the internal Hom out of `Δ[0]` is terminal; `FunL(C, Δ[0]) = Δ[0]` | holds; all-functors variant fails | new unit |
| E5:presentability.8 | `C = Sp`, `Δ[0]`, `Spaces` | `Sp ⊗ Sp ≃ Sp`; `Sp(Δ[0]_∗) = Δ[0]`; `Spaces ⊗ Sp = Sp(Spaces_∗) = Sp`; `Spaces` not stable (`ΩS¹ = ℤ ≠ S⁰`) | holds | new unit |
| headline: self-membership | κ = ℵ₀, ℵ₁, weakly inaccessible | §2.1 for every κ; §2.4 needs κ = λ⁺ (shapes ∅, `Λ²₀`, discrete λ, each κ-small, κ-compact by E0.9); ℵ₀ not stated | hypotheses match §§2.1, 2.2, 2.4 | none |
| headline: module categories | `C = Ani`; `CAlg(D(ℚ))` | hypotheses = `C ∈ CAlg(Pr^L_κ)`; `ℚ[t] ⊗ (ℚ[t] ⊔ ℚ[t])` has 3 variables against 4, so "κ-good functor", not a morphism of `CAlg(Pr^L_κ)` | matches §4.1, §5.2 | none |
| headline: ambidexterity | n = 2; n ≥ 3 | at n = 2 η is a morphism of an ∞-category with no adjoints defined (§8.2 Check); n ≥ 3 in `h₂M` | matches §8.2 (i) ⇒ `F^R ⊣ F` | none |
| headline: size | n = 1; fixed κ | both definitions give *PrL*; `2Pr_κ` κ-compactly generated, so complete (§9.1 Check) | matches §§9.2, 9.4 | none |
| §0.1 Check ℕ | κ = ℵ₀, ℵ₁ | filtered union of finite subsets, identity factors through none; countable coproduct of the ω-compact point is ℵ₁-small | holds | none |
| §1.1 Check coproduct | two copies of `Δ[0]` | `Ind(Δ[0]) = 0`, `0 ⊔ 0 = 0 × 0 = 0` in `Pr^L`; `Cat∞` coproduct two points, no initial object | G does not preserve coproducts | none |
| §1.2 Check `C′` | finite spectra with even χ | χ additive on cofibres (even − even); `χ(X ⊕ ΣX) = 0`; `χ(𝕊) = 1`, so `𝕊 ∉ C′` but Ind agrees | holds | none |
| §1.5 Check | `\|I\| ≥ κ`, `∏_I Ani` | `Map((∗)_I, e_J) = ∏_i Map(∗, e_J(i)) = ∅` for `J ≠ I` | not κ-compact | none |
| §2.2 Check | `\|S\| = \|T\| = 3` | `Ani^S ⊗ Ani^T = Fun(S × T, Ani) = Ani^9`; product = coproduct = `Ani^6` | holds | none |
| §2.3 Check ℵ₀ | `C = Fun(Bℕ, Ani)` | free ℕ-anima ℕ is compact in `Fun(Bℕ, Ani)`, has infinitely many components, a retract of a finite anima has finitely many | comparison not an equivalence | none |
| §3.1 Check | `Fun(BC_p, Sp)` | `⊕_n Σ^n Hℤ/p = ∏_n Σ^n Hℤ/p`; `π_0` of fixed points `∏_ℕ ℤ/p` against `⊕_ℕ ℤ/p`; `BC_p` has countably many nondegenerate simplices | unit ℵ₁- not ℵ₀-compact | none |
| §3.2 Checks | `k[ε]/ε²`; `k[x]` | k has no finite free resolution over the dual numbers; restriction sends `k[x]` to `⊕_ℕ k` | ℵ₁ needed | none |
| §4.1 Check | `R_m = ℤ[x_1..x_m]` | `M ⊗_{R_m} R_∞ = M[x_{m+1}, …]`, on which `x_{m+1}` is injective for `M ≠ 0`, but acts by 0 on ℤ | ℤ extended from no stage | none |
| §5.3 Checks | initial, terminal | `∗` initial in `CAlg(Ani)`; terminal sequence `(∗, 0, 0, …)`: `End_0(1) = ∗` in `Ani`, `= 0` at level ≥ 1 | holds | none |
| §6.2 Check | `Sp → Mod_{𝕊[1/p]}(Sp)` | `G(1) = 𝕊[1/p]`, `π_0 End(𝕊) = ℤ → ℤ[1/p]` | unit hypothesis needed | none |
| §7.4 Check | `Fun(Δ[1], Ani)`; `p ⊣ t₁`, `t₀ ⊣ p` | colim = ev₁ ⊣ const ⊣ ev₀ = lim; `Fun(−, Ani)` reverses 1-cells and keeps 2-cells, so `p ⊣ t₁ ↦ t₁^* ⊣ p^*` = ev₁ ⊣ const; generators `(∗ → ∗)`, `(∅ → ∗)` compact | holds | none |
| Conventions witness | `p ⊣ t₀` | unit `𝟙 ⟶ p ≫ t₀` needs `i ≤ 0` at i = 1 | fails, `t₀ ⊣ p` holds | none |

Unused hypotheses: none found to remove. Context: `Suggested.lean` has no declaration, so no `variable` scoping issue.

## Sources

No new source was fetched; the six manifest entries (Gest, Aok25, Ste20, HA, Ara26, HTT, all certified) cover every
locator of the README and of the three units (checked by extracting every `<key> <kind> <number>` from the files
against the manifest `locator` fields). One manifest edit: N01. No `needs-references.toml` was written. Locators read
for the new text: HTT Proposition 5.4.1.2 (HTT line 19800, printed p. 419), Proposition 5.5.3.8 (line 22012, printed
p. 468), Proposition 5.5.7.11 and proof (lines 23663–23693, printed pp. 504–505); HA Proposition 4.8.1.17 and Remark
4.8.1.18 (lines 27197–27219, p. 714), Example 4.8.1.23 and Remark 4.8.1.24 (lines 27241–27252, p. 715), Proposition
4.8.2.18 (line 27483, p. 722), Lemma 4.6.1.6 and Definition 4.6.1.7 (lines 23581–23618, pp. 617–619); Gest Proposition
2.11 and sketch (lines 615–635, pp. 19–20), Proposition 4.4 proof (lines 1095–1099, p. 31); Aok25 Lemma 2.4 (lines
139–152), Proposition 4.16, Lemma 4.17, Theorem 4.14 (lines 559–627).

## Not verifiable here, and for the human reviewers

- §2.4's claim that for weakly inaccessible κ, `Pr^L_κ` is a retract of no `Pr^L_λ`, λ < κ, rests on Gest's sketch of
  Proposition 2.11 (p. 20); I checked the colimit description, not the non-retraction (as REV-DESIGN~3 did).
- Carried from REV-DESIGN~3: Gest is unpublished lecture notes (author page); §§9.3–9.4 replace a step of Aoki's
  (unrefereed) proof by the roadmap's own argument; RationalAnalyticPrismatization §§0.1 and 0.4 (on main, earlier in
  the order) state `Pr^L_κ`, the embedding, the tower and the ambidexterity criterion for their uncountable κ, and this
  roadmap states them for every κ following the operator decision recorded in `target.md` (its Layer 0 "is to be
  replaced or cited by a separate change"); PresentableInfinityCategories and now AccessibleInfinityCategories (open)
  plan coinciding statements on other carriers.
- Suspicious passages in fetched or read text: none.
