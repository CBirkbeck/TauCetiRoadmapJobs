# FIX-DESIGN-PresentableNCategories~2

This repair settles the remarks of `REV-DESIGN-PresentableNCategories`: one finding (F01), seven small corrections
(C01–C07) and four format notes (N01–N04). All of them are applied, C07 in the reviewer's second form (a). The files edited
are `packages/PresentableNCategories/design/README.md`, `packages/PresentableNCategories/design/plan.json` and
`packages/PresentableNCategories/sources.toml`. Nothing was fetched: every locator used is in the cached texts. The
review's "Questions for the author" and "For the human reviewers" list no findings and changed nothing. They are
answered under "For the maintainer".

## F01 (P2) — applied

Change: §9.3, "every object of `T^α_λ` is 2α-nilpotent while the constant diagram `Y(0)` is not α-nilpotent" →
α-nilpotence defined at first use, `Y(α)`, `X(α)` described, bound `2^α`-nilpotent (ordinal exponentiation), witness
`Y(2^α)`, the source's `Y(0)` noted. New Check at α = 0. Plan 9.3 and the Aok25 `version_note` follow.

Verification. The finding is right on both counts. Aok25 Example 4.13 (Aok25 lines 546–558) uses the covariant
Yoneda embedding, so `Y(α)(β) = 𝕊` for `β ≤ α` and 0 otherwise. Then `colim_{β<α} Y(β)` is 𝕊 on `[0, α)` and
`X(α)` is the skyscraper at α, so `X(0) = Y(0)` and it is 1-nilpotent. The source's induction doubles the bound
(`α·2`, line 550), and its remark `|2α| = |α|` (line 556) only makes sense for ordinal exponentiation, so the bound
is `2^α`: `2^0 = 1` matches the 1-nilpotent `X(α)`, and `2^(α+1) = 2^α·2`. `Y(β)` is γ-nilpotent exactly when
γ > β. For α < κ we have `2^α < κ` (finite when κ = ω, and of cardinality at most `max(|α|, ℵ₀) < κ` otherwise), and
`Y(2^α)` is compact. So `T^α_λ(F(C^λ)) ≠ D^λ` for every α < κ, which gives `c_λ(F) ≥ κ`. Since `c_λ(F)` is defined
only for zero cofibre, the README now also states that F has zero cofibre: each `Y(α)` is an extension of `X(α)` by
`colim_{β<α} Y(β)`.

Pattern. "α-nilpotent" occurs in two more places: the Lemma 4.17 sentence of §9.3, now covered by the general-μ
definition (it is applied on κ, γ and κ + γ), and the route of §9.4 ("nilpotence"), which needs nothing more. The
README has no other `2α`, constant-diagram or `Y(0)` text.

## C01 (small correction) — applied

Change: §5.3, "The name and further theory of this colimit belong to StefanichRings" → "This colimit is the
∞-category `StRing` of Stefanich rings of RationalAnalyticPrismatization §0.1, which owns its name and further theory
and states it for an uncountable κ; this section gives its existence and description for every regular κ". Plan 5.3
follows.

Checked on main. RationalAnalyticPrismatization §0.1 defines `StRing` as this colimit in `Pr^L_κ`, equivalently the
limit along `D ↦ End_D(1)`, for its uncountable κ. No roadmap, open pull request or board package is called
StefanichRings (`ls board/packages`, `roadmaps grep`). The citation adds no gate edge: 123 edges before and after.
The other mention, Downstream consumers ("Stefanich rings … build on the colimit of §5.3"), is merged into the
RationalAnalyticPrismatization entry (C02).

## C02 (small correction) — applied

Change: Summary, "use the objects built here" → "state for their own fixed κ … the cases they need of the objects
built here". Downstream consumers, "cites" → "states … the sections here … are the ones it would cite". Scope, "are
consumers" → "state for their κ cases of §§3.3–3.5, 4.1 and 7.4". Plan `consumers` follows.

Checked on main: no README mentions PresentableNCategories. RationalAnalyticPrismatization §0.1 cites only
EnhancedDerivedSheaves, and AnalyticStacks §7.3 defines `Pr_V = Mod_V(Pr^L_κ)`, `1Aff_V` and `Pr_X` itself.

## C03 (small correction) — applied

Change: the second headline of the Summary, "whose tensor product is κ-good in each variable" → "whose tensor product
preserves small colimits in each variable and carries pairs of κ-compact objects to κ-compact objects". This is the
standing hypothesis of Layer 3.

Checked: the old wording fails for `C = Ani` at ℵ₀ (`c × −` with c an infinite set sends ∗ to c, not compact), and
the new one holds there. No other "κ-good in each variable" occurs in the README or the plan.

## C04 (small correction) — applied

Change: §3.4, "HA Corollaries 3.4.1.7 and 3.4.1.8, p. 402" → "HA Corollaries 3.4.1.7 and 3.4.1.9, p. 402". The plan
3.4 locator and statement (now naming `Mod_B(Mod_A(C)) ≃ Mod_B(C)`) and the HA `locator` and `cited_for` in
`sources.toml` follow.

Checked: HA line 15289 (Corollary 3.4.1.8) is the fibre-product description, and line 15293 (Corollary 3.4.1.9) is
`Mod_B(Mod_A(C)) ≃ Mod_B(C)`. Both are on p. 402 (marker at line 15267), as is 3.4.1.7 (line 15269).

## C05 (small correction) — applied

Change: §5.5, "`nPr ≃ Ind_κ(nRex^κ_κ)` for these n" → "for n = 1, 2". The plan 5.5 statement follows.

Checked: the statement treats `((n+1)Pr)^κ` for n = 0, 1, that is levels 1 and 2. Level 1 gives
`(1Pr)^κ ≃ Rex_κ^κ = 1Rex^κ_κ`, and level 2 gives `Mod_{Rex_κ^κ}(Rex_κ^κ) = 2Rex^κ_κ`. `0Rex^κ_κ` is undefined.

## C06 (small correction) — applied

Change: §5.3, "with left adjoint `A_n ↦ (…, A_n, Mod_{A_n}(nPr), …)`" → "by the functor `A_n ↦ (…, A_n,
Mod_{A_n}(nPr), …)`, left adjoint to the projection `A ↦ A_n`". The plan 5.3 statement follows.

Checked: the colimit in `Pr^L_κ` is the limit along the right adjoints. Its insertion functors are left adjoints of
the projections, and the projection of the insertion is the identity, so each insertion is fully faithful. At n = 0
it sends ∗ to `(∗, Ani, 1Pr, …)`, the first Check of §5.3.

## C07 (small correction) — applied

Change: the seven "gap: …" / "the gap(s) on …" citations become supplier citations by id: EnhancedDerivedSheaves
§E0.9 (compactness in `Cat∞`, moved there from GeneralizedCohomology), §E5:presentability.7 (internal Hom of *PrL*)
and §E5:presentability.8 (`Sp` idempotent). The duplicate fourth bullet of §1.1 is deleted. Supplier contracts and
plan `gaps` follow.

Details. (a) GeneralizedCohomology §2.11 defines `Cat∞`, its colimits and `Ind_κ`, but no κ-compact objects.
EnhancedDerivedSheaves defines both `Cat∞` (§E0.5) and κ-compactness (§E0.8), and already consumes GeneralizedCohomology
Layer 2. So the planned section now goes at the end of EnhancedDerivedSheaves Layer E0, as §E0.9 after §E0.8. The
plan gap `kappa-small-simplicial-sets-compact-in-catinfty` now names that supplier and layer. Its needs are §§E0.5
and E0.8 and GeneralizedCohomology §2.11, with HTT Proposition 5.4.1.2 for uncountable κ and Aok25 Lemma 2.4 for ℵ₀,
extended to finite simplicial sets by pushouts along boundary inclusions. (b) The roadmap keeps the supplier section.
§1.1's bullet is deleted, and its later uses now cite §E0.9: the route of §2.4 (shapes `∅`, `Λ²₀`, λ), §2.2
(`Δ[1] × Δ[1]`) and the Needs of §§1.1, 2.1, 2.2 and 2.4. `neededBy` is now 1.1, 2.1, 2.2 and 2.4, and §2.3 reaches
it through §2.1 (added to its Needs and prerequisites).

Ids. EnhancedDerivedSheaves on main ends Layer E0 at §E0.8 and Layer E5:presentability at §E5:presentability.6. No
README on main or in an open pull request mentions `E0.9` or `E5:presentability.7`; the resolver checked main and
the 11 open pull requests that change EnhancedDerivedSheaves. No board package has an `additions.json`. The three
statements are in no roadmap on main or open (searches for the internal Hom of *PrL*, `Mod_{Sp}(PrL)` and idempotent
algebras of *PrL* found nothing). The compactness statement has an overlap, described under "For the maintainer".

## N01 (format note) — applied

Change: §7.1, "Proposition 4.1, p. 30" → "Proposition 4.1, pp. 29–30". The plan 7.1 locator follows.

Checked: Gest Proposition 4.1 begins at line 1018 on p. 29 and runs onto p. 30 (marker at line 1023). The three §3.2
and §3.3 citations read "Gest proof of Proposition 4.1, p. 30" and cite the proof, which is on p. 30, so they stay.

## N02 (format note) — applied

Change: Conventions, after "`p ⊣ t₀` fails …", added "instead `t₀ ⊣ p` holds, its unit being the identity of `Δ[0]`
and its counit `p ≫ t₀ ⟶ 𝟙` the transformation from the constant functor at 0 to the identity of `Δ[1]`". The last
Check of §7.4 now cites a stated adjunction.

## N03 (format note) — applied

Change: §9.3, "κ-good functors carry `T^α_κ(S)` into `T^α_κ` of the image" → "functors preserving κ-small colimits,
the morphisms of `Rex_κ`, carry `T^α_κ(S)` into `T^α_κ` of the essential image of S". Aok25 Lemma 4.2 (line 458)
is stated for a morphism of `Rex_κ`.

## N04 (format note) — applied

Change: the route of §1.1 gains "At `κ = ℵ₀`, where `Rex_{ℵ₀}` also asks for idempotent completeness, apply it in
the same way to `Idem` and `Idem^▷`: an ∞-category is idempotent complete exactly when every diagram indexed by `Idem`
has a colimit (HTT Corollary 4.4.5.15, printed p. 308)". Plan api `monadic` and `sources.toml` follow.

Checked: HTT Corollary 4.4.5.15 is at line 14605, (a) ⇔ (b), on printed p. 308 (running head at line 14596).

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| α-nilpotence of `E : μ^op → Sp` | α = 0; γ ≤ γ′; μ = 0 | α = 0: `E(β) → E(β)` is the identity, zero only if `E = 0`. `E(β+γ′) → E(β)` factors through `E(β+γ)`, defined since `β+γ ≤ β+γ′ < μ`. μ = 0: vacuous | holds | F01 |
| `Y(α)`, `X(α)` | α = 0, 1, ω | `Y(0)`: 𝕊 at 0. `Y(1)`: 𝕊 at 0, 1, identity transition. `colim_{β<ω} Y(β)`: 𝕊 on `[0, ω)`. `X(ω)`: 𝕊 at ω only. `X(0) = Y(0)` | holds | F01 |
| objects of `T^α_λ(F(C^λ))` are `2^α`-nilpotent | α = 0, successor, limit | α = 0: `F((M_β)) = (M_β)` with zero transitions, 1-nilpotent, and `2^0 = 1`. Successor: a pushout is the cofibre of `D₀ → D ⊕ D′`, `2^α·2 = 2^(α+1)`. Limit: union, monotone bound. Reading "2α" at α = 0: zero, refuted by `X(0) ≠ 0` | holds with `2^α` | F01 |
| `Y(β)` is γ-nilpotent exactly for γ > β | β = 1, γ = 1, 2 | γ = 1: `Y(1)(1) → Y(1)(0)` is `id_𝕊 ≠ 0`. γ = 2: `Y(1)(β′+2) = 0` | holds | F01 |
| `c_λ(F) ≥ κ` | κ = ω, λ = ℵ₁; κ = ℵ₁ = λ | ω: `2^n` finite, `Y(2^n)` compact, outside `T^n`. ℵ₁: `2^α` countable for countable α, so `Y(2^α) ∈ D^{ℵ₁}`, outside `T^α` | holds | F01 |
| F has zero cofibre | `Y(0)`, `Y(1)` | `Y(0) = X(0)`; `X(0) → Y(1) → X(1)` is a cofibre sequence | holds | F01 |
| §9.3, Lemma 4.2 for morphisms of `Rex_κ` | the identity; `Fun(Bℕ, −)` evaluation | κ-small coproducts and pushouts preserved, unions at limit stages: `T^α(S) ↦ T^α(S′)` | holds | N03 |
| §5.3 insertion left adjoint to projection | n = 0, `A_0 = ∗`; the terminal sequence | `ins_0(∗) = (∗, Ani, 1Pr, …)` and its projection is ∗, so the unit is an equivalence. Terminal `(∗, 0, 0, …)` has projection ∗ | holds | C06 |
| §5.5 notation for n = 1, 2 | level 1; level 2; level 0 | `(1Pr)^κ ≃ Rex_κ^κ = 1Rex^κ_κ`; `(2Pr)^κ ≃ Mod_{Rex_κ^κ}(Rex_κ^κ) = 2Rex^κ_κ`; `0Rex^κ_κ` undefined | holds | C05 |
| Summary headline hypothesis | `Ani` at ℵ₀; `D(R)` at ℵ₀; `Fun(BC_p, Sp)` at ℵ₀ | `Ani`: × preserves colimits, finite × finite finite, ∗ compact (the old wording fails: `ℕ × ∗` not compact). `D(R)`: perfect ⊗ perfect perfect. `Fun(BC_p, Sp)`: unit not compact (§3.1 Check), excluded | holds | C03 |
| Conventions, `t₀ ⊣ p` | unit, counit, triangles | unit `𝟙_{Δ[0]} ⟶ t₀ ≫ p = id`. Counit `const_0 ⟶ id`, component `0 → i`. Triangles hold in the poset. Under `Fun(−, Ani)`: `const ⊣ ev_0`, the §7.4 Check | holds | N02 |
| §E0.9 as planned | ℵ₀ with `Λ²₀`, `Δ[1] × Δ[1]`, `Bℕ = Δ[1] ⊔_{∂Δ[1]} Δ[0]`; ℵ₀ with ℕ discrete; ℵ₁ with a countable set | finite simplicial sets are finite colimits of compact simplices, so compact (the §2.3 Check uses `Bℕ`). ℕ has infinitely many nondegenerate simplices and is not compact (§0.1 Check, in `Ani ⊆ Cat∞`). Countable set ℵ₁-compact (HTT 5.4.1.2 (4) ⇒ (5)) | holds | C07 |
| §1.1 at ℵ₀, idempotent completeness of the realization | HTT 4.4.5.15 | `Idem`-colimits exist termwise and the face maps preserve them (absolute colimits), so `Fun(Idem, −)` and `Fun(Idem^▷, −)` give them in the realization | holds | N04 |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 2.1, 2.2, 2.4 | EnhancedDerivedSheaves §E0.9 | not on main; planned addition (plan gap `kappa-small-simplicial-sets-compact-in-catinfty`) | yes, as planned | next free id of Layer E0 on main |
| 2.3 | EnhancedDerivedSheaves §E5:presentability.7 | not on main; planned addition (gap `presentable-internal-hom`) | yes, as planned | next free id of Layer E5:presentability |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.8 | not on main; planned addition (gap `spectra-idempotent-in-prl`) | yes, as planned | the id after .7 |
| 5.3 | RationalAnalyticPrismatization §0.1 | yes (main) | yes: `StRing` as this colimit, equivalently the limit along `End(1)` | identification of a name only, not a supply; no gate edge |
| Downstream consumers, Scope | RationalAnalyticPrismatization §§0.1–0.4; AnalyticStacks §§7.2–7.3 | yes (main) | the statements quoted are there | they do not cite this roadmap; the text says so |

## Checks

- Dependency check on the edited README:

  ```
  candidate: PresentableNCategories is not in the merge order yet; checked as if placed after WeakFactorizationOfBirationalMaps (the intake inserts it when its design is accepted)
  depcheck: 28 roadmaps, 123 edges, 0 problem(s)
  ```

  There is no UPWARD or CYCLE line. The unedited README gives the same output.
- `roadmaps resolve` on the edited README lists one lead, "EnhancedDerivedSheaves §E0.9: EnhancedDerivedSheaves has no
  E0.9". That is the planned addition (C07), not a missing section. No Lean name is unresolved.
- `plan.json` parses, and the worker's `design.validate_plan` returns no problems before or after. The plan counts are
  10 layers, 40 targets, 85 tests (one new, `nilpotence_at_zero`) and 3 gaps, all 3 for suppliers.
- `sources.toml` parses (tomllib). The HA locator now has 3.4.1.9, the HTT locator has 4.4.5.15, and the Aok25
  `version_note` records the correction to Example 4.13.
- The changed text has no LaTeX delimiters, no machine paths, no "gap" wording and no process words.
- This is a design, so there is no `Suggested.lean`: nothing was elaborated and no `#check` comparison applies.

## For the maintainer

- Supplier additions for the package stage. The plan's three gaps are to be written as EnhancedDerivedSheaves
  §E0.9 (end of Layer E0: *κ-small simplicial sets are κ-compact in `Cat∞`*), §E5:presentability.7 (*The internal Hom
  of PrL*) and §E5:presentability.8 (*Spectra as an idempotent algebra of PrL*). The README already cites those ids.
  The compactness section moved from GeneralizedCohomology Layer 2 to EnhancedDerivedSheaves Layer E0, for the
  reason in C07 (a).
- Overlap with open work. The open InfinityCategoryTheory family (AccessibleInfinityCategories §3.1.4, the case
  κ = ω for finite simplicial sets) states the ω-case of §E0.9. It is outside the merge order and not among the
  open roadmaps this brief lists, so it cannot supply this roadmap. If both merge, one statement should cite the
  other. This is the same family as the PresentableInfinityCategories coincidence that the review put to the human
  reviewers.
- No Lean name, layer id or section number of this roadmap changed. §1.1 loses one bullet, which is now the supplier
  section §E0.9. No other roadmap cites this one.
- The reviewer's questions (not findings; no edit made):
  - §7.3: for n ≥ 3 the route's equivalence `Hom(id, GF) ≃ Hom(F, F)` carries η to `id_F`. `id_F` is κ-compact for
    every F, being the image of the κ-compact unit under a morphism of `(n−2)Pr`. So the unit and counit of any
    adjunction in `h₂M` are κ-compact objects of their Homs, and the hypothesis on F and G only places the 1-cells
    in `h₂^κM`. The author may want to add this as a remark.
  - §6.4: going from κ-compactness in `Pr^L_{κ,st}` to κ-compactness in `Pr^L_κ` can go through §3.2 with
    `A = Sp`, which needs `Sp` κ-compact in `Pr^L_κ` for uncountable κ. It can also go through
    `Map_{Pr^L_κ}(C, E) ≃ Map(C, Sp ⊗ E)` for stable C, which needs `Sp ⊗ −` to preserve κ-goodness. Either way it is
    one more sentence and one more statement to check; it was left to the author.
