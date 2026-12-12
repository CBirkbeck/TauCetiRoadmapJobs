# FIX-DESIGN-LimitsColimitsAndKanExtensions~4

Repair of the review REV-DESIGN-LimitsColimitsAndKanExtensions~3 of the design: one finding F01 (its adversarial
table calls it R01), two small corrections C01, C02 and three format notes N01–N03. Files changed:
`packages/LimitsColimitsAndKanExtensions/design/README.md` and `design/plan.json`; `sources.toml` needed no change
(every locator touched is in Kerodon chapter 7, already recorded). A design has no `Suggested.lean`, so no
elaboration or `#check` pass applies.

## F01 (P2) — applied

Layer 13 Example: "its left adjoint is the homotopy orbits" → "its left adjoint is induction, `X ↦ ⊔_{g ∈ G} X`,
`G` permuting the summands" (value via §6.1.1), plus: base change along `BG → Δ[0]` (trivial action) has the
homotopy orbits as left adjoint (§13.2.2, §13.4.1); witness `G = ℤ/2`, `X = Δ[0]`: two points against `B(ℤ/2)`.

## C01 (small correction) — applied

§8.3.1 route now reduces to `C` an ∞-category: CartesianFibrations §6.3.2 (`U′` over `C′`, inner anodyne `C ⊆ C′`),
§6.3.4 (`E ⊆ E′` categorical equivalence), extension of `F`, `α` (InfinityCategoryFoundations §7.7.3), right
cofinality (§5.1.1, §5.2.3 (b)). The precise form of §8.3.3 gets the same reduction; §8.3.2 refers to it.

## C02 (small correction) — applied

§8.3.2: "For an uncountable regular cardinal `λ`, `𝒮_{<λ}` admits `λ`-small colimits" → "For an uncountable cardinal
`λ`, `𝒮_{<λ}` admits `cf(λ)`-small colimits, preserved by the inclusions …; for `λ` regular these are the `λ`-small
colimits", route through CartesianFibrations §7.5.8 (replacing §2.1.10, which needs regularity); locator notes that
Kerodon's Cor. 7.4.3.8 assumes regularity its proof does not use.

## N01 (format note) — applied

§6.1.2 (b): "isomorphic diagrams `F₀ ≅ F₁ : K → C`" → "isomorphic diagrams `δ ≅ δ′ : K → C`" (Kerodon Cor. 7.3.1.15
is about two isomorphic diagrams into the source of the extended functor, the layer's `δ`).

## N02 (format note) — applied

Scope and ownership: "`Bicategory.LeftExtension`" → "`CategoryTheory.Bicategory.LeftExtension`" (pinned Mathlib,
`Mathlib/CategoryTheory/Bicategory/Extension.lean`, `abbrev LeftExtension` inside `namespace CategoryTheory`,
`namespace Bicategory`).

## N03 (format note) — applied

§11.2.2 (a) now defines its terms: a `U`-pullback is a square `Δ[1] × Δ[1] ≅ Λ[2, 2]◁ → C` that is a `U`-limit diagram
(§3.2.1), a `U`-pushout a square `Δ[1] × Δ[1] ≅ Λ[2, 0]▷ → C` that is a `U`-colimit diagram; §3.2.1 added to its
*Needs:* line and to the plan.

## Evidence and pattern sweep

- F01. The left adjoint of `u^*` corresponds to `u_!` (§13.2.2); for `u : Δ[0] → BG` the value of `u_! X` at `∗` is
  the colimit over `Δ[0] ×_{BG} BG_{/∗}`, whose `n`-simplices are the strings `(e, …, e, g)`: the discrete set `G`. So
  `u_! X = ⊔_G X`, `G` acting by left multiplication on the index; adjunction check with `X = Δ[0]` and the trivial
  action on a point: `Hom_G(⊔_G ∗, ∗) = ∗ = Hom(∗, ∗)`. The homotopy orbits are the left adjoint of `BG → Δ[0]` (the
  Check of §13.2.2 computes it for `u : A → Δ[0]`); for the trivial action on `Δ[0]` they are `BG` localized at all
  edges, `B(ℤ/2)`, by §13.4.1. Pattern: every other place that names a left or right adjoint (§1.2.2, §2.2.1, §2.2.4,
  §3.1.3, §5.3.3, §6.6.3, §8.3.4, §12.3.1, §13.2.2) and the other group-action passages (Layer 9 second Example: the
  colimit over `BG` is the homotopy orbits; Layer 8 first Example; Check of §12.4.3) were reread: correct, unchanged.
- C01. Kerodon's own proofs make this reduction: Prop. 7.4.3.6 "using Proposition 5.6.7.2" (Kerodon line 61283),
  Prop. 7.4.3.13 "by virtue of Corollary 5.6.7.3 (and Remark 5.6.7.4)" (line 61387). CartesianFibrations §6.3.2 (at
  the head of its open pull request) states Cor. 5.6.7.3 with the left-fibration clause; §6.3.4 gives
  `C″ ×_C E → C′ ×_C E` a categorical equivalence for a categorical equivalence `C″ → C′` over `C`, here
  `E = C ×_{C′} E′ → E′`. The inclusion `C ⊆ C′` is bijective on vertices (inner horns contain every vertex), so the
  fibers and the condition of §8.1.2 (on vertices) are unchanged. The extension of `F` and of the edge `α` is lifting
  `∂Δ[1] ⊆ Δ[1]` (and `{1} ⊆ Δ[1]` for `β`, and the partial 2-simplex for the precise form) against the trivial Kan
  fibrations `Fun(C′, 𝒮_{<κ}) → Fun(C, 𝒮_{<κ})`, `Fun(E′, 𝒮_{<κ}) → Fun(E, 𝒮_{<κ})` of InfinityCategoryFoundations
  §7.7.3 (API: "a trivial Kan fibration when `i` is a categorical equivalence", `i` a monomorphism; `E ⊆ E′` is one,
  as a pullback of `C ⊆ C′`). The reviewer's sketch left the relation between `F` and the representation over `C′`
  implicit; the repair states it. "Same colimits" is §5.2.3 (b) ("with the same limits", dually), which is more exact
  than §5.2.2 for the existence form; the precise form (a cocone `β`) uses §5.2.2. Pattern: the reductions of a
  simplicial set to an ∞-category in §7.1.1, §7.1.2, §8.3.3 (a), §9.2.3 were already present; §8.3.2 (first statement)
  now refers to the reduction of §8.3.1 and notes that `E′` stays essentially `κ`-small (InfinityCategoryFoundations
  §14.2.2). No other route applies §8.2.3 or a section stated for ∞-categories to a simplicial set without it (§8.1.3,
  §8.1.4 are stated over simplicial sets through §8.1.1, which needs no ∞-category).
- C02. Kerodon Cor. 7.4.3.8 (line 61294) says "uncountable regular" with `κ = cf(λ)`; its proof (lines 61297–61308)
  uses only Prop. 4.9.8.10 and Prop. 7.4.3.6, and with regularity it would coincide with Cor. 7.4.3.10 (line 61322).
  CartesianFibrations §7.5.8 (its head) is Prop. 4.9.8.10 for any uncountable `λ`. The README already records a slip
  of this kind in its locator (§5.2.4, Cor. 7.2.2.14); §8.3.2 follows that form, and the plan's locator stays clean as
  for 5.2.4. Pattern: §12.3.4 uses `K`-indexed colimits and `L`-indexed limits in `𝒮_{<μ}` (cofinality `≥ κ`,
  exponential cofinality `≥ λ`) without citing where they exist; its route now ends "`𝒮_{<μ}` admits these colimits
  and limits by §8.3.2 and §8.1.3" and its *Needs:* line and plan prerequisites gain §8.1.3, §8.3.2. §12.4.3 already
  cites §8.3.2. The `QC` analogue §9.2.5 is already stated for any uncountable `λ`; §8.3.3 (a) derives its `𝒮_{<λ}` form
  from the regular case with §7.5.8 and needs no change.
- N01–N03: no other occurrence (the letters `F₀`, `F₁` denote diagrams into `D` everywhere else in Layer 6; no other
  unqualified Mathlib bicategory name; "`U`-pullback"/"`U`-pushout" occur only in §11.2.2).

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.3.1 | CartesianFibrations §6.3.2 | yes (head of its open pull request) | yes: a cocartesian fibration is a pullback of one of ∞-categories along an inner anodyne map; left fibrations stay left fibrations | `U` from `U′`, `C ⊆ C′` |
| §8.3.1 | CartesianFibrations §6.3.4 | yes | yes: base change of a categorical equivalence over the base along a cocartesian fibration is a categorical equivalence | `E ⊆ E′` |
| §8.3.1 | InfinityCategoryFoundations §7.7.3 | yes | yes (its API): for an ∞-category `C`, `Fun(B, C) → Fun(A, C)` is a trivial Kan fibration when `A → B` is a monomorphism and a categorical equivalence | extends `F`, `α` |
| §8.3.3 | InfinityCategoryFoundations §7.3.3 | yes | yes: every categorical equivalence is a weak homotopy equivalence | `E ⊆ E′` |
| §8.3.2 | CartesianFibrations §7.5.8 | yes | yes: `λ` uncountable, `C` `cf(λ)`-small, `U` essentially `λ`-small inner fibration ⇒ `E` essentially `λ`-small | replaces §2.1.10 there (regular `κ` only) |
| §8.3.2, §8.3.3 | InfinityCategoryFoundations §14.2 | yes | yes: §14.2.2 invariance of essential `κ`-smallness under categorical equivalence | `E′` |

The InfinityCategoryFoundations contract gains the lines §7.3.3 and §7.7.3; CartesianFibrations §6.3.2, §6.3.4,
§7.5.8 were already in its contract (§2.1.10 stays, cited by §8.1.3). Layer 8 Dependencies name §7.3.3, §7.7.3.

## Checks run

- Dependency check (command of the brief), output:

      candidate: LimitsColimitsAndKanExtensions is not in the merge order yet; checked as if placed after AdjointFunctorsAndLocalizations (the intake inserts it when its design is accepted)
      depcheck: 37 roadmaps, 163 edges, 0 problem(s)

  No UPWARD or CYCLE line.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.
- The worker's plan validator: `validate_plan` returns no problem; "design of LimitsColimitsAndKanExtensions: 13
  layers, 147 targets, 66 tests, 0 gaps".
- plan.json was regenerated from the README with the design's generator, compared target by target with a
  regeneration of the README before this round, and only the changed targets (6.1.2, 8.3.1, 8.3.2, 8.3.3, 11.2.2,
  12.3.4) were copied, so that the hand corrections of 5.2.4, 6.3.3, 12.1.2 and the supplier list stay; 8.3.2's
  locator kept without the remark on the source (as 5.2.4), 11.2.2's `hypotheses` kept empty. New prerequisites all
  precede their target (no new forward reference).

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Layer 13 Example, induction | `G = ℤ/2`, `u : Δ[0] → BG`, `X = Δ[0]` | `Δ[0] ×_{BG} BG_{/∗}` = strings `(e,…,e,g)` = discrete `{e, σ}`; `u_! X(∗) = Δ[0] ⊔ Δ[0]`, `σ` swaps | two points; old text said `B(ℤ/2)` | F01 |
| Layer 13 Example, homotopy orbits | trivial action on `Δ[0]`, `u : BG → Δ[0]` | colimit (§13.4.1) = `BG` localized at all edges = `BG` (a Kan complex) = `B(ℤ/2)`, `π₁ = ℤ/2` | holds | F01 |
| adjunction direction | `Hom_G(Ind ∗, ∗)` vs `Hom(∗, Res ∗)`; `Hom(∗_{hG}, Z)` vs `Hom_G(∗, triv Z)` | `∗ = ∗`; `Map(B(ℤ/2), Z) = Map(∗, Z)^{h(ℤ/2)}` with trivial action | both adjunctions hold | F01 |
| §8.3.1 reduction | `C = ∂Δ[2]`, `U = id`, `F ≡ Δ[0]` | `C′ = ∂Δ[2] ∪_{Λ[2,1]} Δ[2] ∪ …` (inner anodyne), `E′ = C′`; colimits over `C` and `C′`: Kan replacement of `C′` ≃ `S¹` | circle, as the Check of §8.3.1 | C01 |
| §8.3.1 reduction | `C = ∂Δ[1]` (an ∞-category) | `C′ = C`, trivial extension; colimit `X ⊔ Y` | holds | none |
| precise form, reduced | `C = ∂Δ[2]`, `U = id`, `α = id`, `X = Δ[0]`; `X` a Kan model of `S¹` | `γ : ∂Δ[2] → ∗` not a w.h.e., `β` not a colimit; `γ` w.h.e. and `β` a colimit | (1) ⇔ (2) both instances | C01 |
| vertices of `C ⊆ C′` | `Λ[n, i] ⊆ Δ[n]`, `0 < i < n` | `Λ[n, i]` contains all `n + 1` vertices for `n ≥ 2` | bijective on vertices, fibers equal | C01 |
| §8.3.2, singular `λ` | `λ = ℵ_ω`, `cf = ℵ₀`, `C = ∂Δ[1]`, `|X|, |Y| < ℵ_ω` | `|X ⊔ Y| < ℵ_ω`: colimit in `𝒮_{<ℵ_ω}`, same in every `𝒮_{<μ}` | holds; old label silent | C02 |
| §8.3.2, hypothesis needed | `λ = ℵ_ω`, `C` the discrete `ℕ`, `F(n)` of size `ℵ_n` | `C` not `ℵ₀`-small (infinite); `|⊔ F(n)| = ℵ_ω` not `< ℵ_ω` | excluded by `cf(λ)`-small | C02 |
| §8.3.2, regular `λ` | `λ = ℵ₁` | `cf(ℵ₁) = ℵ₁`: countable diagrams of countable Kan complexes, colimit countable | agrees with Cor. 7.4.3.10 | none |
| §12.3.4 in `𝒮_{<μ}` | `μ = ℵ_ω`, `K = ∂Δ[1]` | `K` is `cf(μ)`-small, coproducts exist by §8.3.2 (not by the old regular form) | now cited | C02 |
| §11.2.2 (a) definition | `U : C → Δ[0]`; cone points | `Λ[2,2]◁ ≅ Δ[1] × Δ[1]` with cone point `(0,0)`, cospan `(0,1) → (1,1) ← (1,0)`: a limit square, as `SSet.IsPullbackSquare`; `Λ[2,0]▷` cone point `(1,1)`, span from `(0,0)` | ordinary pullback/pushout squares | N03 |
| §6.1.2 (b) | `K = Δ[0]`, `δ, δ′` objects `X ≅ X′` of `C` | right Kan extension of `Y` along `X` composed with the iso is one along `X′` (Cor. 7.3.1.15) | holds | N01 |

## For the maintainer

- No section id, target id or proposed Lean name changed; nothing other roadmaps cite changed. No supplier addition
  (`additions` none) and no gap.
- Ownership against open pull requests: no new object is introduced (the repairs are routes, one generality and
  definitions of two words), so no new ownership question arises; the new citations go to the suppliers already
  named (CartesianFibrations, InfinityCategoryFoundations at the head of the family's open pull request).
- Source issue, unchanged from the last round: Kerodon Cor. 7.4.3.8 (tag 05RT) prints "regular" for `λ`; §8.3.2 now
  states the general form and says so in its locator.
