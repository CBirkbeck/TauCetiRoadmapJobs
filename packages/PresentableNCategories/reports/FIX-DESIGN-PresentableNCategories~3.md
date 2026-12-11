# FIX-DESIGN-PresentableNCategories~3

This repair settles the review `REV-DESIGN-PresentableNCategories~2`: two findings (F01, F02), three small
corrections (C01–C03) and two format notes (N01–N02). Both findings are applied. C01, C02, N01 and N02 are applied.
C03 is applied differently: its suggested repair is itself false (the functor built on the ordinal `λ + λ` is not
λ-good), and the route of §9.4 is repaired another way. Files edited: `packages/PresentableNCategories/design/README.md`,
`packages/PresentableNCategories/design/plan.json`, `packages/PresentableNCategories/sources.toml`. Nothing was
fetched: every locator used is in the cached texts. The review's "For the human reviewers" section and its question
for the author changed nothing; the question is answered under "For the maintainer".

## F01 (P2) — applied

Change: §6.3 Check "For `R = 1 × 1`, `Mod_R(V) = V × V` is self-dual with the diagonal pairing" → stated for a
semiadditive V (stable, or `V = 1Pr`), with `R = 1 ⊕ 1`, the evaluation `(a_ij) ↦ a_11 ⊕ a_22`, the instance
`D(k × k) = D(k) × D(k)`, and `V = Ani` as negative control. Plan test 6.3 `product` follows.

Verification. The finding is right. In `CAlg(Ani)` (cartesian), the product of two copies of the unit is `∗ × ∗ = ∗`,
the unit itself, so `Mod_{1×1}(Ani) = Ani ≠ Ani × Ani`. For a semiadditive V the identification holds: the two
projections make `1_1`, `1_2` into R-algebras, `R → 1_1 × 1_2 = 1_1 ⊕ 1_2` is an R-linear equivalence (it is one on
underlying objects), so every R-module M is `(1_1 ⊗_R M) ⊕ (1_2 ⊗_R M)`; `1_1 ⊗_R 1_2` is an algebra in which
the idempotent acts as 1 and as 0, so its identity is zero and it vanishes; hence `1_i ⊗_R 1_i = 1_i` and
`Mod_R(V) ≃ V × V`. `R ⊗ R = 1^4`, and extension along the multiplication keeps the factors `(1,1)`, `(2,2)`, so the
evaluation is `a_11 ⊕ a_22`, the analogue of `F ↦ ⊔_s F(s, s)` for `Ani^S` in §6.1. `V = 1Pr` is semiadditive by §1.5.

Pattern. No other statement or Check of the README forms a product algebra of a non-additive V: the Checks of §6.4
use `∏_I Sp` (stable), and the diagonal Check of §8.2 is a product in `2Pr`, not an algebra of V.

## F02 (P2) — applied

Change: §9.1 "formed in the ∞-category of large ∞-categories of the next universe" → "formed in the ∞-category of all
∞-categories of universe u + 1, which need not be locally small", with *PrL* noted not locally small and
GeneralizedCohomology §2.11 added to *Needs*. §9.2 "`REX_K` … large ∞-categories with small colimits … regarded in
universe v" → "∞-categories of universe v that admit u-small colimits, with the functors preserving them; no local
smallness is asked (Ste20 Notation 5.1.1; Aok25 §2.3)", `REX_κ` defined likewise, both large relative to v. New
Check (the `BG` counterexample). One Conventions sentence; plan 9.1, 9.2 and Layer 9 Dependencies follow.

Verification. The finding is right. Ste20 Notation 5.1.1 (Ste20 lines 3139–3142) defines the category of large
categories admitting small colimits, "large" meaning the second universe (Ste20 §1.6, lines 259–261), with no local
smallness; Aok25 §2.3 (Aok25 lines 226–236) builds `REX_K` from the enlarged universe in the same way, and Remark 2.16
and the proof of Theorem 2.18 form the colimit of §9.1 in `CAT`. With local smallness imposed: (a) for n = 1 the
colimit is *PrL*, which the Conventions show is not locally small, so it could not be formed where the README said;
(b) the review's argument is correct, and I checked it step by step: the constant `BG`-diagram at `Ani` corepresents
`D ↦ Fun(BG, D)^≃` (`Map_{REX_K}(Ani, D) = D^≃`, Ani being the free cocompletion of a point under u-small colimits);
in a locally small colimit `G → π_0 Aut(x)` has u-small image, so it kills some `g ≠ 1`; residual finiteness gives
`φ : G → Q` finite with `φ(g) ≠ 1`, and the regular Q-anima, whose automorphism group in `Fun(BQ, Ani)` is the
discrete Q, with G acting by right multiplication through φ, receives a functor sending the trivial action of g to
`φ(g) ≠ 1`. Without local smallness the colimit is the u-small-colimit closure of the representable in
`Fun(BG, ANI)` (endomorphisms G), essentially v-small. (c) For `v > u + 1` the objects must be v-small, as now stated.

Pattern. The other uses of "large ∞-category" (§§0.1, 1.4, 2.1, 5.3, the Conventions' `Rex_κ`, the poset of §9.1)
are limits of small diagrams of locally small ∞-categories, presentable ∞-categories, or posets, all locally small;
they are unchanged. The README writes `REX_κ` in the route of §9.2 and never defined it; it is now defined, with
idempotent completeness at `ℵ₀` to match §1.1.

## C01 (small correction) — applied

Change: §5.4 "`M ↦ Pr^L_λ ⊗_{Pr^L_κ} M` is dominant, its image generating `2Pr_λ`" → "for every object M of
`2Pr_κ` the functor `M → Pr^L_λ ⊗_{Pr^L_κ} M`, `m ↦ Ani ⊠ m`, is dominant (Aok25 Example 4.5); in particular the
image of `2Pr_κ → 2Pr_λ` generates `2Pr_λ`", with the reasons (§§2.1, 3.2). §2.1 added to *Needs*; plan 5.4
follows. Aok25 Example 4.5 (Aok25 lines 480–481) is object-wise, as the review says. The route of §9.4 now cites
§5.4 for the reduction Aoki takes from Example 4.5 (Aok25 line 571).

## C02 (small correction) — applied

Change: §6.4 route "by §2.3 the dual `Fun^L(C, Sp)` is the internal Hom of `Pr^L_{κ,st}`" → "by §3.4 for the
commutative algebra `Sp`, the internal Hom of `Pr^L_{κ,st} = Mod_{Sp}(Pr^L_κ)` out of the κ-compact C is the
∞-category of `Sp`-linear colimit-preserving functors, which are all colimit-preserving functors (§E5:presentability.8)".
*Needs* and plan 6.4: §2.3 replaced by §3.4 (§2.3 is no longer used by the route or the statement). Checked: §3.4
states the internal Hom of `Mod_C(Pr^L_κ)` for M κ-compact in `Mod_C(Pr^L_κ)` and uncountable κ, which is the
hypothesis of §6.4; with `C = Sp` and `M = Sp` it gives `Fun^L(Sp, Sp) = Sp`. The other places that cite §2.3
(§§3.5, 5.1, 7.1, 7.4 and their Checks) concern `Mod_{Ani}(Pr^L_κ) = Pr^L_κ` or cite §3.4 as well, and are right.

## C03 (small correction) — applied differently

The review is right that `λ + λ ≠ λ` as ordinals and that §9.3 defined F only for a regular cardinal. Its repair,
"the ordinal `λ + λ`, of cardinality λ", is false as a justification: the functor formed for the ordinal `λ + λ` is
not λ-good, so it is no object of `Dom_λ`. Proof: in `Fun((λ + λ)^op, Sp)`,
`Map(X(λ), E) = fib(E(λ) → lim_{β<λ} E(β))`. For `E = Y(j)`, `j < λ`, both terms are 0 (the limit over `λ^op` is
computed on the β > j, where `Y(j)` is 0). For their λ-filtered colimit Z, which is 𝕊 on `[0, λ)` with identity maps
and 0 at λ, it is `fib(0 → 𝕊) = Σ^{-1}𝕊 ≠ 0`. So `X(λ)` is not λ-compact. The same holds for every ordinal ρ > λ,
so Aoki's proof of Proposition 4.16 (Aok25 lines 572–590) has this gap too, and not only the misprint.

Change: §9.3 defines `F_ρ` for every ordinal ρ and states that it is λ-good if and only if `ρ ≤ λ`, with a new Check
(the computation above). Lemma 4.17 is stated for ordinals ρ closed under adding α. Aoki's proof uses only that an
α-nilpotent `E : ρ^op → Sp` has zero limit. Under that closure the diagram is zero as a pro-object: for each δ the
map `E(δ + α) → E(δ)` is zero, so `colim_j Map(E(j), E(δ)) = 0`. The route of §9.4 now uses an ordinal ρ of
cardinality κ closed under adding `2^{κ+ω+2}` (for example `ρ = 2^{κ+ω+2}·ω`). The morphism `F_ρ ⊕ F_ρ → F_{ρ+ρ}`
then has κ⁺-good functors, so it lies in `Dom_{κ⁺}` and hence in `Dom_λ` for every λ > κ, including `λ = κ⁺`. It is
not an equivalence (`Y(ρ)` is not in the image of Lemma 4.17's functor). On `2^α`-nilpotent objects, `α ≤ κ + ω + 2`,
Lemma 4.17 for ρ is an equivalence. The statement of §9.4 keeps Aoki's generality (`μ ≥ λ > κ > ℵ₀`). Plan 9.3
(statement, new test `not_good_above`) and the Aok25 `version_note` follow.

## N01 (format note) — applied

Change: supplier contract §E5:presentability.7 and plan gap `presentable-internal-hom`, "HA Proposition 4.8.1.17,
p. 714" → "HA Remark 4.8.1.18 and the proof of Proposition 4.8.1.17, p. 714, and Remark 4.8.1.24, p. 715". The review
proposed the proof of 4.8.1.17 and Remark 4.8.1.24. Remark 4.8.1.18 (HA lines 27215–27219, p. 714) states the closed
structure with internal Hom `LFun(C, D)` directly, so it is cited first. Manifest updated.

## N02 (format note) — applied

Change: Layer 1 Dependencies "§§E0.5, E0.8, E0.9, E3.1, …" → "§§E0.4, E0.5, E0.8, E0.9, …". I compared every
layer's *Needs* lines with its Dependencies by script. Layer 1 had the only mismatch. §E3.1 stays in Layer 9, where
§9.3 cites it.

## Checks run

**Dependency check** (exact output):

    candidate: PresentableNCategories is not in the merge order yet; checked as if placed after WeakFactorizationOfBirationalMaps (the intake inserts it when its design is accepted)
    depcheck: 28 roadmaps, 123 edges, 0 problem(s)

No UPWARD or CYCLE line. The new citation (GeneralizedCohomology §2.11 from §9.1) names a supplier already cited.

**Plan validation** (the worker's `design.validate_plan`): no errors; `design of PresentableNCategories: 10 layers,
40 targets, 87 tests, 3 gaps (3 for suppliers)`.

**Citations** (`roadmaps resolve`): one lead, EnhancedDerivedSheaves §E0.9, which is the planned supplier section of
gap `kappa-small-simplicial-sets-compact-in-catinfty` (Layer E0 on main ends at §E0.8), as before.

**Suggested.lean.** None at the design stage, so there was nothing to elaborate and no `#check @` comparison.

**Form.** No line of the README has an odd number of backticks (no code span split across lines), and no added line
contains process words or LaTeX.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.1 | GeneralizedCohomology §2.11 | yes (main) | yes | works in explicit nested universes and constructs `Cat∞` colimits over small simplicial sets, here at universe u + 1 |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.8 | planned addition (gap `spectra-idempotent-in-prl`) | as planned, yes | `Mod_{Sp}(PrL) → PrL` fully faithful onto stable ∞-categories, used for `Sp`-linearity |
| Supplier contracts | EnhancedDerivedSheaves §E5:presentability.7 | planned addition (gap `presentable-internal-hom`) | as planned, yes | locator only changed |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §6.3 Check, `R = 1 × 1` | `V = Ani`; `V = D(k)`; `V = 1Pr`; `V = 0` | `∗ × ∗ = ∗`, `Mod = Ani`; `D(k × k) = D(k)²`, pairing `a_11 ⊕ a_22`; `Ani × Ani = Ani ⊕ Ani` in `Pr^L_κ` (§1.5), modules `1Pr × 1Pr`; `0 = 0 × 0` | holds for semiadditive V, fails for `Ani` | restated, `Ani` as control |
| §9.1 ambient category | n = 0, 1 | constant `Ani`; *PrL* with `Map(Ani, Ani) = Ani^≃` not essentially small | holds in `Cat∞` of universe u + 1 | restated |
| §9.2 `REX_K` | `v = u + 1`, `v > u + 1`; constant `BG`-diagram, `\|G\| = K` | objects v-small, maps v-small, so locally v-small; colimit the closure of the representable, `End = G`; with local smallness `φ(g) ≠ 1` contradiction | holds without local smallness | restated, new Check |
| §9.2 `REX_κ` at `ℵ₀` | idempotent completeness | K-compact part = `Rex_{ℵ₀}` of §1.1 only with idempotent complete objects | holds as defined | defined |
| §5.4 object-wise dominance | `M = 0`; `M = Pr^L_κ`; free modules | `Pr^L_λ ⊗ 0 = 0`; `Fun(Δ[1], Ani)` generates `Pr^L_λ` (§2.1); `Pr^L_λ ⊗ E` a colimit of `Pr^L_λ ⊗ Fun(Δ[1], Ani)` | holds | restated |
| §6.4 route | `C = Sp`; `C = ∏_I Sp`, `\|I\| < κ` and `≥ κ` | `Fun^L(Sp, Sp) = Sp`; dual `∏_I Sp`; for `\|I\| ≥ κ` C is not κ-compact and the "if" is not applied | holds | §3.4 cited |
| §9.3 `F_ρ` λ-good iff `ρ ≤ λ` | `ρ = λ`; `ρ = λ + 1`; `ρ = λ + λ` | `X(α)` a λ-small colimit for α < λ; `Map(X(λ), Y(j)) = 0`, `Map(X(λ), Z) = Σ^{-1}𝕊` | holds; the review's `λ + λ` fails | new Check |
| §9.3 Lemma 4.17 for ρ closed under +α | `ρ = ω`, α = 1; `ρ = ω + 1`, α = 1; α = 0 | ω: transitions zero, limit 0; `ω + 1`: `(ω+1)^op` has initial object ω, limit `E(ω)`, which can be nonzero, and `ω + 1` is not closed under +1; α = 0: zero objects | hypothesis needed and sufficient for the route | generalised |
| §9.4 route, ρ | κ = ℵ₁ | `2^{ω₁} = ω₁` (ω₁ is an epsilon number), `2^{ω₁+ω+2} = ω₁·ω·4`, `ρ = ω₁·ω²`, `\|ρ + ρ\| = ℵ₁ < ℵ₂`, so `F_ρ`, `F_{ρ+ρ}` are ℵ₂-good; for `λ = κ⁺ = ℵ₂`, `Dom_{κ⁺} = Dom_λ` | holds for every λ > κ | route repaired |
| §9.4 route, non-equivalence | `Y(ρ)` in `Fun((ρ+ρ)^op, Sp)` | restriction to `[0, ρ)` forces `D = 𝕊` constant, to `[ρ, ρ+ρ)` the skyscraper; sum has zero transition from ρ down, `Y(ρ)` has the identity | not in the image | stated |
| N01 locator | HA p. 714 | Remark 4.8.1.18 (closed, `LFun` exponential) and Proposition 4.8.1.17 before the page-715 marker; 4.8.1.24 after it | pages agree | cited |

## For the maintainer

- **Source issue in Aok25, Proposition 4.16.** The review lists `λ + λ = λ` as a misprint that "affects nothing".
  It affects the proof: the functor of Example 4.13 formed for the ordinal `λ + λ` is not λ-good (C03), so Aoki's
  morphism `X ⊕ X → X` does not lie in `Dom_λ`. The roadmap uses an auxiliary ordinal of cardinality κ instead. This
  keeps Proposition 4.16 for every `μ ≥ λ > κ > ℵ₀` and hence Theorem 4.14 and Theorem B. The Aok25 `version_note`
  records it.
- **Question of the review on §7.3.** Yes. For n ≥ 3 the route shows that `id_F` is κ-compact for every 1-cell F,
  since it is the image of the unit under the unit morphism. So the unit and counit of any adjunction of `h₂M` are
  κ-compact objects of their internal Homs. The hypothesis that F and G are κ-compact only places the 1-cells
  `𝟙`, `F ≫ G`, `G ≫ F` in `h₂^κM`, which the "hence" clause needs. The statement is true as written and nothing
  uses the stronger form, so it is unchanged.
- **Names other roadmaps cite.** No section, target or layer id changed. The plan's target names are unchanged. §9.3
  now writes `F_ρ`, with `F = F_κ` kept for the complexity bound.
- **Ownership.** The repair adds no new object: `REX_K`, `F_ρ` and Lemma 4.17 were already this roadmap's §§9.2–9.3,
  and the dominance of §5.4 is Aoki's change of cardinal. So no new ownership search against main, the board's
  packages or the 30 open pull requests was needed.
