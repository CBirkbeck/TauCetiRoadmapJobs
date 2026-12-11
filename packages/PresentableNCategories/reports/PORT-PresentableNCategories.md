# PORT-PresentableNCategories

**Branch:** `roadmap/presentable-n-categories`, head `cf1c2564e3e9f86678f78df772d0023ab51bfbd5`
(`PresentableNCategories: roadmap (README, Suggested.lean, metadata)`), on top of `d051489` (the supplier
additions to EnhancedDerivedSheaves, E0.9, E5:presentability.7 and E5:presentability.8, which this port does not
touch). Files: `TauCetiRoadmap/PresentableNCategories/{README.md,Suggested.lean,metadata.toml}`; nothing outside the
folder.

**Build:** `lake build TauCetiRoadmap.PresentableNCategories.Suggested`

    ✔ [2025/2026] Built TauCetiRoadmap.PresentableNCategories.Suggested (651ms)
    Build completed successfully (2026 jobs).

Warnings: 0 (the file declares nothing, so there is no `sorry` either).

**Gate:**

    gate PresentableNCategories: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

**Dependency check** (`gate --depcheck … --movable`):

    depcheck: 28 roadmaps, 123 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. Suppliers: EnhancedDerivedSheaves and GeneralizedCohomology (both on main), Mathlib,
Tau Ceti.

## Draft pull request body

Adds the roadmap **PresentableNCategories**: a theory of presentable (∞, n)-categories that needs no enlargement of
the universe and no model of (∞, n)-categories. Fix a regular cardinal κ. The ∞-category `Pr^L_κ` of κ-compactly
generated ∞-categories and κ-good functors (colimit-preserving and κ-compact-preserving) is, unlike `PrL`, locally
small, and it is κ-compactly generated itself; the roadmap proves this together with Gabriel–Ulmer duality, limits
and colimits, the tensor product and internal Hom of `Pr^L_κ`, that `Pr^L_κ` is a commutative algebra in itself for
every κ and a κ-compact object of itself for successor κ, and then builds the tower `0Pr = Ani`, `1Pr = Pr^L_κ`,
`(n+1)Pr = Mod_{nPr}(1Pr)`. Its headline results are the fully faithful, κ-good module-category embedding
`A ↦ Mod_A(C)` with right adjoint `End(1)` and the resulting embeddings `CAlg(nPr) → CAlg((n+1)Pr)`; dualizable objects
and the self-duality of module categories; the homotopy bicategories `h₂M` and `h₂^κM` of an object of `nPr` (as
Mathlib bicategories) and the ambidexterity criterion for a 1-morphism whose unit and counit have adjoints (n ≥ 3);
and, without a fixed cardinal, Aoki's comparison with Stefanich's universe-enlarged definition and the cospan of
presentable 2-categories with no pullback, which disproves Stefanich's conjecture for n = 2. These are the
foundations on which Stefanich rings and Gestalten (RationalAnalyticPrismatization Layer 0) and the categorical
statements of AnalyticStacks §§7.2–7.3 rest; both state for their own κ the cases they use, and this roadmap proves
them for every regular κ. It builds on EnhancedDerivedSheaves (presentable ∞-categories, `PrL`, the tensor product,
operadic algebras and modules, and the three sections the same change adds there: κ-compact objects and the complete
Segal presentation of `Cat∞`, the internal Hom of `PrL`, and `Sp` as an idempotent algebra of `PrL`) and on
GeneralizedCohomology §2.11 (`Cat∞`, `Ind_κ`, relative adjunctions). `Suggested.lean` states no theorem: no headline
is statable at the pins, which have no κ-compact objects or presentable quasicategories, and its docstring says which
carrier each headline lacks.

## Roadmaps this one depends on that are still pull requests

None. Every supplier section the README cites is on main or in this branch's base commit `d051489` (EnhancedDerivedSheaves
§E0.9, §E5:presentability.7, §E5:presentability.8, the package's supplier additions applied by the worker). The citation
resolver, which checks origin/main `415a258`, still lists "EnhancedDerivedSheaves §E0.9" as found nowhere; the section is
at `TauCetiRoadmap/EnhancedDerivedSheaves/README.md` line 282 in this branch, and §E5:presentability.7/.8 at lines 1875
and 1889. The PresentableInfinityCategories and AccessibleInfinityCategories sections named in Scope and ownership are
comparisons only (not suppliers); their ids were checked at the head of the open pull request that adds them.

## What moved from the Lean file to the README

Nothing. The package's `Suggested.lean` declares nothing, and I kept it unchanged (module docstring, namespace, one import
`Mathlib.SetTheory.Cardinal.Regular`). I re-checked at the pins of this worktree's manifest (Tau Ceti `f98bd9c`, Mathlib
`9a422c5`) that no headline is statable. Tau Ceti's quasicategory folder has `CardinalFilteredColimit.lean`
(`SSet.HasCardinalFilteredColimits`, `SSet.PreservesCardinalFilteredColimits`), `LocallySmall.lean`, `CatInfty.lean`,
`SymmetricMonoidal.lean` and `InfinityOperad/`. It has no κ-compact object predicate, no accessible or presentable
quasicategory, no `Ind_κ`, no ∞-category of algebras or modules and no dualizable object. A κ-compact object needs a
corepresented mapping-space functor, and the pins do not have one. Mathlib's `CategoryTheory.Presentable` is
1-categorical and is not the carrier. So every headline lacks its carrier, as the docstring says, and no stand-in is
stated.

**Mechanical check.** There are no declarations, so there are no elaborated signatures to compare. Instead, I
temporarily appended the Tau Ceti and Mathlib imports and `#check @name` for all 23 library names that the README and
the docstring cite, built with the brief's command, and then restored the file byte for byte. The build succeeded with
no errors, so every name elaborates at the pins. The names checked: `SSet.Quasicategory`, `Cardinal.IsRegular`,
`Cardinal.univ`, `CategoryTheory.Bicategory`, `CategoryTheory.Pseudofunctor`, `CategoryTheory.Bicategory.Adjunction`
and `.comp`, `CategoryTheory.Pseudofunctor.mapAdjunction`, `SSet.QCat.bicategory`, `CategoryTheory.ExactPairing`,
`SSet.spaces`, `SSet.catInfty`, `SSet.IsLocallySmall`, `SSet.IsCardinalFiltered`, `SSet.HasCardinalFilteredColimits`,
`SSet.PreservesCardinalFilteredColimits`, `SSet.HasColimitsOfSize`, `SSet.SymmetricMonoidal`, `SSet.InfinityOperad`,
`SSet.InfinityOperad.Hom`, `TauCeti.Assoc.infinityOperad`, `TauCeti.LM.infinityOperad`, `TauCeti.Biequivalence`.
Nothing changed.

## Supplier replacements and duplication removals

None needed; nothing was deleted. The sweep, by object, against main and the open roadmap pull requests (through
`roadmaps grep` over all 337 heads, the 30 listed checkouts, and `roadmaps show` for the family that holds
PresentableInfinityCategories and AccessibleInfinityCategories) found the following.

- **`Pr^L_κ`, Gabriel–Ulmer duality, the module-category embedding, the tower, the ambidexterity criterion.**
  - RationalAnalyticPrismatization §§0.1–0.4 (on main) state these for its uncountable κ.
  - This roadmap states them for every regular κ. That follows the operator decision recorded in the package's
    target, which the accepted review kept and put to the human reviewers.
  - Scope and ownership records the coincidence (table), and the name `StRing` stays that roadmap's.
- **AnalyticStacks §§7.2–7.3** (on main) state cases for its κ; Scope records them. Its §0.7 kernel bicategory is a
  different object.
- **PresentableInfinityCategories and AccessibleInfinityCategories** (open pull request, family roadmap):
  - PresentableInfinityCategories §§5.3–5.5, 5.8 and §6.7.1, and AccessibleInfinityCategories §§3.1.3–3.1.4 and §8.4,
    plan `Pr^L_κ`, its duality, `Cat∞(𝒦)` and the κ-compact objects of `Cat∞` on other carriers.
  - The ids exist at that head with the content the README describes. I confirmed §3.1.3 (HTT Proposition 5.4.1.2)
    and §3.1.4 (finite simplicial sets compact in `Cat∞`).
  - This roadmap states these objects on main's carriers and cites neither way, per the target's record. Ownership
    can move by a citation if that family lands first.
- **Dualizable objects of a symmetric monoidal ∞-category (§6.1).** No roadmap on main or in the listed open pull
  requests defines them in general.
  - EnhancedDerivedSheaves §E5:presentability.4 uses the notion only for presentable stable ∞-categories.
  - GeneralizedCohomology G5.1 uses it only for spectra.
  - VStackSheavesAndLisseCategoriesPartII §8.1 uses it for symmetric monoidal 2-categories.
  - QuasicoherentSheavesOnPrestacks (listed open pull request, read at its head) uses dualizability in its §1.5 but
    defines no target for it.
  - No `Suggested.lean` on main and no Tau Ceti declaration defines it.
  - So this roadmap is the owner, as its Scope says.
- **`CAlg(C)` presentable, forgetful functors preserving sifted colimits, coproducts as tensor products (§3.3).**
  EnhancedDerivedSheaves §E5:abstract.2 does not state them, so they stay targets here.
- **No backticked name of this roadmap's own** appears in the README. Names of other roadmaps are italic, and every
  backticked Lean name is a library name checked above.

## Edits made in the port

1. **N01 of the accepted review (format note) — applied.** §7.3 now says: "This comparison of the two bicategories
   is not stated in the sources; it is what lets an adjunction with κ-good 1-cells, in the sense of Gest Definition
   4.2, be read in either of them."
2. **N02 (format note) — applied.** AnalyticStacks' object is written `Pr_(D,S)`, in its own spelling, "which is
   `Mod_{D(S)}(Pr^L_κ)`".
3. **Shape: "Roadmaps that state cases of these results" moved into Scope and ownership.**
   - The package had this as a `##` section between Layer 9 and Scope and ownership. Its two bullets say what
     RationalAnalyticPrismatization and AnalyticStacks state. In the TauCetiRoadmap form, Scope and ownership is the
     only place for such text.
   - The section now stands inside Scope and ownership, after the coincidences list, as a bold-labelled block with
     the same two bullets.
   - The bullets' "here … the ones it would cite" became "above … prove them". That roadmap is earlier in the merge
     order, so a sentence about what it would cite was speculative.
   - The forward reference in the AnalyticStacks bullet of Scope now says "below".
4. **§5.3.** I dropped the ownership clause "which owns its name and further theory and states it for an uncountable
   κ". The same fact now stands in Scope and ownership ("`StRing` being the colimit of §5.3, whose name and further
   theory are that roadmap's"). The layer keeps the mathematics: the colimit is `StRing`, and this section gives its
   existence and its description by sequences for every regular κ.

The C01 and C02 corrections of the accepted review concern the supplier units. They are already in EnhancedDerivedSheaves
as applied in `d051489`. E0.9's needs line cites GeneralizedCohomology G2.11 for the colimits and the generation of
`Cat∞`. The third Check of E5:presentability.8 argues from `∅ ≠ ∗`. The port edits nothing there.

**Upstream reread.** I reread the whole README as an upstream reviewer would.
- I found nothing false, vacuous or unsourced beyond the four edits above.
- §7.3 was the one target with no locator. It is now marked as the roadmap's own.
- The overview runs to 498 words, within the limit for a long roadmap, and makes no claim the layers do not make.
- Every layer ends with Examples and Dependencies.
- There is no LaTeX and no process wording.

## Adversarial mathematics pass (values computed)

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, adjunction witness in `SSet.QCat.bicategory` | `p : Δ[1] → Δ[0]`, `t₀`, `t₁` | `p ≫ t₁` is const at 1, unit `id ⇒ const₁` exists since `i ≤ 1`, counit `t₁ ≫ p = id`; for `p ⊣ t₀` the unit needs `1 ≤ 0`, fails; `t₀ ⊣ p`: counit `const₀ ⇒ id` from `0 ≤ i` | diagrammatic order and direction pinned, agree with Mathlib's `Adjunction` (unit `𝟙 a ⟶ f ≫ g`) | none |
| §7.4 Check, image of the witness under `Fun(−, Ani)` | `ev₁ ⊣ const ⊣ ev₀` on `Fun(Δ[1], Ani)` | precomposition sends `f ⊣ g` to `g^* ⊣ f^*`: `p ⊣ t₁ ↦ ev₁ ⊣ const`, `t₀ ⊣ p ↦ const ⊣ ev₀`; colimit over `Δ[1]` is the value at the terminal 1, limit the value at the initial 0 | consistent, order reversed as stated | none |
| §0.1, κ-compactly generated | discrete ℕ in `Ani` at ℵ₀, ℵ₁; free cocompletion of a proper class | `id_ℕ` factors through no finite subset; ℕ is a countable coproduct of points, so ℵ₁-compact; the class example has no terminal object (the constant ∗ family is not small) | consistent | none |
| §0.2, `Pr^L_κ` not full in *PrL* | `X ↦ X × A`, A infinite | colimit-preserving (cartesian closed); `∗ ↦ A`, not ω-compact; for `|A| < κ` a κ-small X gives κ-small `X × A` | κ-good iff `κ > |A|` | none |
| §0.3, `Pr^R_κ` | forgetful `Ab → Set`; `− ⊗ ⊕_ℕ ℤ` on `D(ℤ)` | forgetful preserves limits and filtered colimits, left adjoint sends finite sets to `ℤ^n`, compact; right adjoint of `M ↦ ⊕_ℕ M` is `∏_ℕ`, which does not commute with filtered colimits, and `ℤ ↦ ⊕_ℕ ℤ` is not compact | consistent | none |
| §1.1, `Rex_κ` and G | finite sets; finite nonempty sets; `Δ[0] ⊔ Δ[0]` | finite sets have ∅ and pushouts; nonempty finite sets have no initial object (two maps `{∗} → {a, b}`); coproduct in `Rex_{ℵ₀}` is `Ind⁻¹(0 × 0) = Δ[0]`, in `Cat∞` two points | G preserves no coproducts | none |
| §1.2, Gabriel–Ulmer at ℵ₀ | finite spectra with even χ | `χ(X ⊕ ΣX) = χ(X) − χ(X) = 0`; `χ(𝕊) = 1`, so 𝕊 ∉ C′ but is a retract of `𝕊 ⊕ Σ𝕊 ∈ C′`; `Ind(C′) = Sp` | idempotent completeness needed | none |
| §1.4, colimit not the union | `C_n = ∏_{i<n} Ani` along extension by ∅ | limit along restrictions is `∏_ℕ Ani`, containing `(∗)_i`; the union contains only eventually-∅ sequences and has no terminal object | consistent | none |
| §1.5, product and coproduct | `(∗)_{i∈I}`, `|I| ≥ κ`; `|S| = |T| = 3` | `(∗)_I = colim_J (∗ on J)` over κ-small J, κ-filtered, and `Map((∗)_I, ∗ on J) = ∅` for `J ≠ I`; `Ani^S ⊗ Ani^T = Ani^9` against `Ani^{3+3} = Ani^6` | product ≠ coproduct at `|I| ≥ κ`; tensor ≠ product | none |
| §2.3, comparison at ℵ₀ | `C = Fun(Bℕ, Ani)` | `Fun^L(C, Ani) = Fun(Bℕ^op, Ani)`; free ℕ-anima on a point is representable, compact, underlying anima ℕ with infinitely many components; `Fun^{rex}(C^ω, Ani^ω) = Fun(Bℕ, Ani^ω)` has only finite underlying anima | uncountable κ needed | none |
| §2.4, localizations | `W` with `|W| < κ`, `a → b` in W | pushout of `⊔_W Ani ← ⊔_W F(Δ[1]) → E` = pullback of right adjoints `E → Fun(Δ[1]^op, Ani)`, `x ↦ (Map(b,x) → Map(a,x))`, against constant diagrams (equivalences) | gives exactly the W-local objects | none |
| §2.4, `Cat∞` κ-compact | complete Segal presentation | `N(Δ)` has countably many nondegenerate simplices, so `F(N(Δ)) = Fun(N(Δ)^op, Ani)` is ℵ₁-compact; W = spine inclusions (finite colimits of representables) and `J → Δ[0]` (J countable), countably many | κ-compact for κ > ℵ₀ | none |
| §2.4, successor shapes | κ = ℵ₁ | `{∅, Λ²₀, ℕ}`: initial object, pushouts, countable coproducts give all countable colimits (HTT 4.4.2.6–7) | consistent | none |
| §2.4, limit cardinal | κ weakly inaccessible, λ < κ | `Pr^L_{λ⁺}` is κ-compactly generated but its only λ-compact object is 0 (§2.5), so `id` of `Pr^L_κ` cannot factor as `r ∘ s` through `Pr^L_λ` (that would make every object λ-compactly generated) | consistent | none |
| §2.5, only 0 is κ-compact in `Pr^L_λ` | `|I| = κ < λ`, `I₀` κ-small, `i ∉ I₀` | diagonal `C → ⊕_I C` (product = coproduct since `|I| < λ`) factors through `⊕_{I₀} C`; composite with projection at i is constant at ∅, equal to `id_C` | `C = 0`; `Ani` not κ-compact in `Pr^L_λ` | none |
| §3.1 Check, `Fun(BC_p, Sp)` | unit 𝕊 against `⊕_n Σ^n Hℤ/p` | `π_0 (∏_n Σ^n Hℤ/p)^{hC_p} = ∏_n H^n(BC_p; ℤ/p) = ∏_ℕ ℤ/p` against `⊕_n H^n = ⊕_ℕ ℤ/p` | unit not compact; ℵ₁-compact (countable limit) | none |
| §3.2, compact modules | `A = k[ε]/ε²`, module k; `k[x]` over k | k has the periodic free resolution, not perfect, so not compact in `D(A)`, ℵ₁-compact; restriction sends `k[x]` to `⊕_ℕ k`, not compact | uncountable κ needed in the iff; restriction ℵ₁-good, not ℵ₀-good | none |
| §3.3, compact algebras | `Sym(𝕊)`; `ℚ[t] ⊔ ℚ[t]` in `CAlg` and `Alg` | `⊕_n Σ^∞_+ BΣ_n`: infinitely many summands with `π_0 = ℤ`, not compact; `ℚ[t₁, t₂]` (`t₁t₂ = t₂t₁`) against `ℚ⟨t₁, t₂⟩` (`t₁t₂ ≠ t₂t₁`), countable dimension | iff only for uncountable κ; coproduct = tensor in `CAlg` only | none |
| §3.4, not full | `C = Ani` | `Mod_Ani(PrL) = PrL` contains `X ↦ X × A`, `|A| ≥ κ`, absent from `Pr^L_κ` | consistent | none |
| §3.5, enrichment | `D = Mod_A(C)`, `X = A` | right adjoint of `V ↦ V ⊗ A` is the forgetful functor, so `Hom_D(A, Y) = Y`, `End_D(A) = A` | consistent | none |
| §4.1, not a map of `CAlg(Pr^L_κ)` | `ℚ[t]` against `ℚ[t] ⊔ ℚ[t]` | `ℚ[t] ⊗ (ℚ[t] ⊔ ℚ[t])` has 3 variables, `(ℚ[t]⊗ℚ[t]) ⊔ (ℚ[t]⊗ℚ[t])` has 4; `ℚ[t] ⊗ ℚ = ℚ[t]` is not initial | coproduct tensor not cocontinuous in each variable | none |
| §4.1, endomorphisms of units | `Mod_{D(k)}(1Pr)`, `1Pr` | `End = D(k)`; `Ind_κ Fun^{κ-rex}(Ani^κ, Ani^κ) = Ind_κ(Ani^κ) = Ani` | linearity matters | none |
| §4.2, relative tensor | `k[x] ⊗_k k[x]` | `End` of the unit `k[x, y]` against `k[x] × k[x]` for the product | not the product | none |
| §5.1, right adjoint of `Ani → 1Pr` | `S ↦ Fun(S, Ani)` | `Map_{1Pr}(Fun(S, Ani), C) = Fun(S, C^κ)^≃ = Map(S, (C^κ)^≃)`; at `C = Ani` gives `(Ani^κ)^≃ ≠ Ani` | not forgetful, as stated | none |
| §5.2, n = 0 | ℤ as commutative monoid | `Mod_ℤ(Ani) = Fun(Bℤ, Ani)`, unit ℤ, `End = ℤ`; `Sp` has `∅ = ∗` | fully faithful, not essentially surjective | none |
| §5.3, sequences | initial and terminal | `(∗, Ani, 1Pr, …)`; `(∗, 0, 0, …)` with `End_0(1) = 0` for n ≥ 1 and `Map_0(∗, ∗) = ∗` | consistent | none |
| §5.5 Check | `A = k[x_i : i ∈ I]`, `|I| ≥ ℵ₁` | A is ℵ₁-compact in `Mod_A(D(k))` (free on k) but `dim_k A = |I|`, not ℵ₁-compact in `D(k)` | κ-compactness of the algebra needed | none |
| §6.1, dualizable | `Ani` (cartesian); `Ani^S` in `Pr^L_κ` | triangle composite `x ↦ (c₁, c₂, x) ↦ c₁`, identity only for contractible X; for `|S| ≥ κ` the coevaluation `∗ ↦` diagonal indicator in `Ani^{S×S}` is not κ-compact | definition matches `ExactPairing` (`coevaluation' : 𝟙 ⟶ X ⊗ Y`, `evaluation' : Y ⊗ X ⟶ 𝟙`) | none |
| §6.2, full faithfulness | `Sp → Mod_{𝕊[1/p]}(Sp)` | `G(1) = 𝕊[1/p]`, `π_0 End(𝕊)` goes `ℤ → ℤ[1/p]`; for Y dualizable `Map(FX, FY) = Map(X ⊗ Y^∨, G1)` | unit hypothesis needed | none |
| §6.3, self-duality | `R = 1 × 1` in semiadditive V and in `Ani`; `k[x]` at ℵ₀ | `Mod_R(V) = V × V`, evaluation `(a_ij) ↦ a_11 ⊕ a_22`; in `Ani`, `∗ × ∗ = ∗` gives `Mod_R = Ani`; restriction `D(k[x]) → D(k)` not ℵ₀-good | semiadditivity and uncountable κ needed | none |
| §6.4, stable case | `∏_I Sp`, `|I| ≥ κ`; `Hℚ` | identity cannot factor through `∏_J Sp`, J κ-small; `colim(𝕊 →2 𝕊 →3 ⋯) = 𝕊_ℚ = Hℚ`, countable colimit of compacts | dualizable in *PrL*, not in `Pr^L_{κ,st}`; `D(ℚ)` self-dual for κ > ℵ₀ | none |
| §7.1, local fullness | `M = 2Pr`, `X = Y = 1Pr`, `f = g = Ani` | `Hom_{2Pr}(1Pr, 1Pr) = 1Pr`, 2-cells are classes of objects of `Hom_{1Pr}(Ani, Ani) = Ani` against κ-compact anima | locally full only for n = 2 | none |
| §7.2, whiskering depends on F | `C = Fun(S, Ani)`, `|S| = 2`; `C = 0` | `D ↦ C ⊗ D`: `Ani ↦ Ani × Ani`; `0 ⊗ D = 0` | a construction ignoring F fails | none |
| §7.4 Check | `− ⊗ ℤ[T]` on `D(ℤ)` | right adjoint sends `ℤ[T]` to `⊕_ℕ ℤ`: ℵ₁-compact, not compact | right adjoint in `h₂^κ` iff κ > ℵ₀ | none |
| §8.2, diagonal | V stable; `V = Ani` | η is `V → V × V`, right adjoint `(a, b) ↦ a × b`, which is `a ⊕ b` (cocontinuous) if V is stable; ε has entries `id_V` and `V → 0`, whose right adjoint picks the terminal object: 0 in stable V, ∗ in `Ani` (does not preserve ∅); left adjoints `⊔` and `∅` exist in `Ani` | (i) for stable V; only the dual form for `Ani` | none |
| §8.2 Example | `k → k[x]` | η is `D(k) → D(k[x])`, right adjoint restriction (ℵ₁-good), no left adjoint since `k[x] ⊗ ∏_ℕ k = ⊕_n ∏_ℕ k ≠ ∏_ℕ k[x]`; ε is `D(k[x,y]) → D(k[x])`, right adjoint restriction, κ-good since `k[x]` is perfect over `k[x,y]` (Koszul) | (i) holds; the dual form fails | none |
| §9.3, nilpotence | `X(β)`, `Y(β)`; `F_ρ`, `ρ > λ` | `X(β)` has zero transitions, 1-nilpotent; `Y(β)` γ-nilpotent iff γ > β (for γ ≤ β the map at positions γ → 0 is `id_𝕊`); `2^α < κ` for α < κ, κ uncountable regular; `Map(X(λ), E) = fib(E(λ) → lim_{β<λ} E(β))` is 0 on each `Y(j)` and `Σ^{-1}𝕊` on their colimit | bound `2^α` and witness `Y(2^α)` consistent; `F_{λ+λ}` not λ-good | none |
| §9.4, ordinal | `ρ = 2^{κ+ω+2}·ω` | `2^κ = κ` (ordinal), so `2^{κ+ω+2} = κ·2^ω·4 = κ·ω·4`, of cardinality κ; ρ is closed under adding it; `ρ + ρ < κ⁺` | morphism is κ⁺-good | none |

## Unresolved (for the human reviewers, carried from the accepted review)

- **Ownership against RationalAnalyticPrismatization (on main).** Its §§0.1 and 0.4 state `Pr^L_κ`, the embedding,
  the tower and the ambidexterity criterion for an uncountable κ. This roadmap states them for every regular κ, by
  the recorded operator decision. That roadmap is earlier in the merge order, so it cannot cite this one without a
  reordering or a separate revision of it.
- **Coincidences with PresentableInfinityCategories and AccessibleInfinityCategories (open pull request).** They are
  recorded in Scope and ownership with neither roadmap citing the other. Ownership moves by a citation if that family
  lands first.
- **Gest is unpublished lecture notes.** The results taken from it are also in Aok25, HTT and HA.
- **§§9.3–9.4 replace a step of Aok25's proof of Proposition 4.16** (arXiv v1) by the roadmap's own argument with
  another ordinal. No published source states it.

No suspicious instruction was found in any text read (reviews, reports, other roadmaps, the package).


Pull request: #5451 (roadmap/presentable-n-categories at cf1c256)
