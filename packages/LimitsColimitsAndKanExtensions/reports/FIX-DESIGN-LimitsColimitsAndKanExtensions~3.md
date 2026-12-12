# FIX-DESIGN-LimitsColimitsAndKanExtensions~3

Repair of the review REV-DESIGN-LimitsColimitsAndKanExtensions~2 of the design (two findings F01, F02, which its
summary and adversarial table also call R01, R02; three small corrections C01–C03; two format notes N01, N02). Files
changed: `packages/LimitsColimitsAndKanExtensions/design/README.md` and `design/plan.json`; `sources.toml` needed no
change (every locator added is in Kerodon chapter 7, already recorded). A design has no `Suggested.lean`, so no
elaboration or `#check` pass applies.

## F01 (P2) — applied

§8.3.3 (a): "For an essentially `κ`-small left fibration `Ū` …" → "Let `κ` be an uncountable regular cardinal and
`Ū` a left fibration such that `Ū` and `C` are essentially `κ`-small …", plus its forms in `𝒮_{<λ}` and `𝒮`. Closing
sentence → precise form with "`E` essentially `κ`-small". New Check (the instance). Route, Needs, plan rewritten.

## F02 (P2) — applied

§6.2.3 route: "`C ×_{K ⋆_C C} (K ⋆_C C)_{/C} ≅ K_{/C}`" → "`K ×_{K ⋆_C C} (K ⋆_C C)_{/C} ≅ K_{/C}`": the slice objects
lying in `K` are the pairs `(k, δ(k) → C)`. For `K = ∅` both sides are now empty. No other fiber product over a
relative join occurs in the README.

## C01 (small correction) — applied

§10.3.1 route (b): "the same replacement exhibits … as `colim F′` for a projectively cofibrant `F′ → F`" → "the
Joyal homotopy colimit is `colim F′` for a levelwise categorical equivalence `F′ → F` from a projectively cofibrant
`F′` (not `F⁺` …)", with the reviewer's witness `F⁺(1) = Δ[1]` for `𝒞 = [1]`, `F` constant at `Δ[0]`.

## C02 (small correction) — applied

§13.2.1 Needs "§2.2.4" → "AdjointFunctorsAndLocalizations §2.2.4"; the route names it at "adjoint to the
comparison" (postcomposition carries `u_! ⊣ u^*` to an adjunction of functor ∞-categories, its part (1)); the
supplier contract gains §2.2.4; plan prerequisite changed likewise.

## C03 (small correction) — applied

§3.2.5 and §7.1.5 cite CartesianFibrations §2.2.6 (right fibrations; "applied to opposites" for the left fibrations
of §7.1.5) instead of §2.2.3. Pattern: §8.1.2 ("comparison of left fibrations by fibers") had the same citation and
is changed likewise. CartesianFibrations §2.2.3 is then cited nowhere: its contract line is dropped, and Layer 7
Dependencies name §2.2.6. Plan prerequisites of 3.2.5, 7.1.5, 8.1.2 follow.

## N01 (format note) — applied

Layer 12 opening: "`C▷` refers to `K▷` with cone point `1`" → "`K▷` has cone point `1`". §12.4.1 and §12.4.3, which
use `C▷` for a small simplicial set `C`, introduce that `C` themselves.

## N02 (format note) — applied

InfinityCategoryFoundations contract: "§14.1: Κ-small simplicial sets …" → "§14.1: `κ`-small simplicial sets …".

## Evidence and pattern sweep for the smallness repair of §8.3.3

Verified against Kerodon: Cor. 7.4.3.14 asks for an uncountable regular `κ` with `Ū` and `C` essentially `κ`-small
(Kerodon line 61400); Prop. 7.4.3.13 assumes `E` essentially `κ`-small (line 61381); Exercise 7.1.2.12 (line 54940)
gives the instance: `C = K`, `Ū = id_{K▷}`, `F̄` constant at `Δ[0]` is a colimit diagram in `𝒮_{<κ}` while
`K ⊆ K▷` is not a weak homotopy equivalence (`π₁(K) ≠ 1`, `K▷` weakly contractible).

Further edits the repair needed (pattern):
- Route of (a): it cited §5.2.4 for "the fiber over the cone point is weakly equivalent to `Ē`" (§5.2.4 is about
  limits over ∞-categories with an initial object; the fact is §5.3.4, Kerodon Cor. 7.2.3.11, which Kerodon's proof
  uses at line 61410), the unbounded §8.3.1 for a statement in `𝒮_{<κ}`, and §5.1.2 (a), which needs a Kan complex
  target that `Ē` is not. Now Kerodon's route: precise form via §8.2.3, §7.1.7, §1.3.3; (1) ⇔ (3) via §5.3.4 and
  §1.1.2 (b); (2) ⇒ (1) by §5.1.1; (1) ⇒ (2) by Theorem A §5.3.1 after reducing to `C` an ∞-category
  (CartesianFibrations §6.3.1, §6.3.2, §6.3.4).
- Consumers: §10.2.1 applies (a) in `𝒮` and §12.4.3 in `𝒮` and in `𝒮_{<λ}` for `C` `cf(λ)`-small (`λ` not
  necessarily regular, Kerodon Prop. 7.7.6.6, line 67911). Both used the unrestricted (a). (a) now also states the
  two forms they use: in `𝒮_{<λ}` when `Ū` is essentially `λ`-small and `C` is `cf(λ)`-small, and in `𝒮` when `C`
  and `Ē` are small, by comparison with `𝒮_{<μ}` for a regular `μ ≥ λ` (CartesianFibrations §7.5.8 for the
  smallness of `E`; §8.3.2; InfinityCategoryFoundations §14.1, §14.2). §10.2.1 and §12.4.3 need no textual change.
- Other `𝒮_{<κ}` statements checked for the same omission: §1.3.3 (`K` essentially `κ`-small), §8.1.1
  (`M` essentially `κ`-small), §8.2.3 (`U` essentially `κ`-small, Var. 7.4.2.14 line 61192), §8.3.2 (`E` essentially
  `κ`-small, Prop. 7.4.3.6 line 61279), §8.3.3 (b), §8.3.5 (dual form with `C′`, `C` essentially `κ`-small,
  Cor. 7.4.3.12 line 61345) all carry their source's hypotheses.
- Needs: §5.1.1, §5.1.2, §5.2.4, §6.2.1, §8.3.1 → §1.1.2, §1.3.3, §5.1.1, §5.3.1, §5.3.4, §6.2.1, §7.1.7, §8.1.2,
  §8.2.3, §8.3.1, §8.3.2; CartesianFibrations §6.3.1, §6.3.2, §6.3.4, §7.5.8; InfinityCategoryFoundations §8.2.6,
  §8.2.14, §10.3.2, §14.1, §14.2. Layer 8 Dependencies and the supplier contracts (CartesianFibrations §6.3.2,
  §6.3.4, §7.5.8; InfinityCategoryFoundations §8.2.6) and the plan's CartesianFibrations sections (`§7.5.8`) follow.

## Checks run

- Dependency check (command of the brief), output:

      candidate: LimitsColimitsAndKanExtensions is not in the merge order yet; checked as if placed after AdjointFunctorsAndLocalizations (the intake inserts it when its design is accepted)
      depcheck: 37 roadmaps, 163 edges, 0 problem(s)

  No UPWARD or CYCLE line. Ownership of AdjointFunctorsAndLocalizations, InfinityCategoryFoundations,
  CartesianFibrations and Straightening: open pull requests (new roadmap folders), cited as before; the gate does not
  flag open-pull-request suppliers.
- The worker's plan validator: `validate_plan` returns no problem; "design of LimitsColimitsAndKanExtensions: 13
  layers, 147 targets, 66 tests, 0 gaps" (one Check added, §8.3.3).
- Cycle scan of the plan's `target:` prerequisites: no cycle; the forward references are the eleven the review lists
  (none added). §8.3.3's new prerequisites (§1.1.2 … §8.3.2) all precede it.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.
- plan.json was regenerated from the README with the design's generator and only the changed targets (3.2.5, 7.1.5,
  8.1.2, 8.3.3, 13.2.1) were taken over, so that the hand corrections of 5.2.4, 6.3.3 and 12.1.2 stay.

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.3.3 | CartesianFibrations §6.3.1 | yes (head of its open pull request) | yes: extension of a cocartesian fibration along a monomorphism that is a categorical equivalence | `C▷ → C′▷` inner anodyne |
| §8.3.3 | CartesianFibrations §6.3.2 | yes | yes: the extension of a left fibration is a left fibration (bijective on vertices) | |
| §8.3.3 | CartesianFibrations §6.3.4 | yes | yes: base change along a categorical equivalence is a categorical equivalence | for `Ē ⊆ Ē′`, `E ⊆ E′` |
| §8.3.3 | CartesianFibrations §7.5.8 | yes | yes: `E` essentially `λ`-small for `C` `cf(λ)`-small, `U` essentially `λ`-small, `λ` any uncountable | |
| §8.3.3 | InfinityCategoryFoundations §8.2.6 | yes | yes: categorical pullback over a Kan complex is a homotopy pullback | |
| §8.3.3 | InfinityCategoryFoundations §8.2.14 | yes | yes: pullback along an isofibration is a categorical pullback | |
| §8.3.3 | InfinityCategoryFoundations §10.3.2 | yes | yes: projections of oriented fiber products are isofibrations | |
| §8.3.3 | InfinityCategoryFoundations §14.1, §14.2 | yes | yes: §14.1.8 `Ex^∞` keeps `κ`-smallness for every uncountable `κ`; essential smallness | |
| §13.2.1 | AdjointFunctorsAndLocalizations §2.2.4 | yes (open pull request head) | yes: (1) postcomposition carries adjunctions to adjunctions | |
| §3.2.5, §7.1.5, §8.1.2 | CartesianFibrations §2.2.6 | yes | yes: square over an equivalence with right fibrations; equivalence iff fiberwise homotopy equivalences | left fibrations through opposites |

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §8.3.3 (a), corrected | `C = ∅` (`C▷ = Δ[0]`, `E = ∅`, `Ē` a Kan complex) | (1) `∅ → Ē` weak equivalence iff `Ē = ∅`; (3) `F̄(v) ≃ Ē` initial iff `Ē = ∅`; (2) same | agree | F01 |
| §8.3.3 (a) | `C = Δ[0]`: `Ū = id_{Δ[1]}`; `Ū : {1} ⊆ Δ[1]` | id: `{0} ⊆ Δ[1]` weak eq., initial, `F̄` constant: all hold; `{1}`: `E = ∅`, `F̄(0) = ∅ → Δ[0]` not iso, `∅ ⊆ {1}` not weak eq. | agree | none |
| §8.3.3 (a), old form | `C = K` acyclic, `π₁(K)` simple of size `≥ κ`, `Ū = id_{K▷}` | `F̄ ≡ Δ[0]` a colimit diagram in `𝒮_{<κ}` (Ex. 7.1.2.12); `K ⊆ K▷` not a weak eq. | old false; new hypotheses fail (`C` not ess. `κ`-small) | Check added |
| §8.3.3 (a), `𝒮` form | same `K`, small | colimit in `𝒮` of `Δ[0]_K` is a Kan replacement of `K`, not contractible: `F̄` not a colimit diagram; (1) fails | agree | new sentence |
| §8.3.3 (a), `𝒮_{<λ}` form | `λ = ℵ_ω` (`cf = ℵ₀`), `C = ∂Δ[1]`, fibers `X`, `Y` | colimit `X ⊔ Y` lies in `𝒮_{<ℵ_ω}`; `E = X ⊔ Y ⊆ Ē`, `Ē ≃ F̄(v)` | agree | new sentence |
| precise form (Prop. 7.4.3.13) | `C = Δ[0]`, `E = X₀`; `C = K`, `U = id`, `X = Δ[0]` | `β : X₀ → X` colimit iff weak eq.; without "`E` ess. `κ`-small": `β = id` exhibits `Δ[0]`, `K → Δ[0]` not weak eq. | hypothesis needed | F01 |
| §8.3.3 route (1) ⇒ (2) | `X ∈ E`; `X ∈ Ē_v` | `E ×⃗_Ē {X} ≅ E_{/X}` (E full in `Ē`), final `(X, id)`; fiber of `E ×⃗_Ē Ē_v → Ē_v` over a Kan complex: homotopy fiber of a weak eq. | contractible | route |
| §6.2.3 route | `K = ∅`; `K = C = Δ[0]` | new: `∅ = ∅`; old: `C_{/C} ∋ id_C ≠ ∅`; `Δ[0]`: both one point `(0 → 1)` | new holds | F02 |
| §10.3.1 (b) route | `𝒞 = [1]`, `F ≡ Δ[0]` | `F⁺(1) = Δ[1] → Δ[0]` weak eq., not categorical eq.; `colim F = Δ[0]` = Joyal hocolim = `Δ[1]` localized at `0 → 1` (§10.2.2) | holds | C01 |
| §13.2.1 route | `u = id_A` | `u_! = u^* = id`; the adjoint transformation is the comparison itself | holds | C02 |
| §3.2.5 constant form via §2.2.6 | `K = ∅`, `f̄` at `Y` | fibers `Hom(X, Y) → ∗` over `X`; equivalence iff `Y` final | holds | C03 |
| §7.1.5 via §2.2.6 (opposites) | `U : D → Δ[0]`, `C₀ = ∅` | `D_{F/} → D`, fibers `Hom(F, D) ≃ ∗` for `F` objectwise initial | holds | C03 |
| §8.1.2 via §2.2.6 (opposites) | `C = Δ[0]`, `F = X` | `∫ F ≃ X`, `{Δ[0]} ×⃗_𝒮 {X} = Hom_𝒮(Δ[0], X) ≃ X` | holds | C03 |
| Layer 12 opening | §12.1.2, §12.4.3 | `F̄(1)` the cone point of `K▷`; §12.4.3 `C▷` with `C` introduced there | consistent | N01 |

## For the maintainer

- The review's question for the author (§11.2.1, `SSet.spaces` against `𝒮`) asks no change of the design: the
  Conventions already say that the isomorphisms act by `X ↦ Xᵒᵖ`, existence statements transfer and statements that
  name objects carry the opposite; which form the headline takes is decided when `Suggested.lean` is written.
- Source issue: Kerodon's Cor. 7.4.3.8 (tag 05RT) says "uncountable regular" for `λ` with `κ = cf(λ)`; regularity
  would make it Cor. 7.4.3.10, and Prop. 7.7.6.6 applies it to any uncountable `λ`. The README does not rely on the
  singular case of Cor. 7.4.3.8: the `𝒮_{<λ}` form of §8.3.3 (a) is derived from the regular case and
  CartesianFibrations §7.5.8.
- No section id of this roadmap changed; no new target or Lean name; no supplier addition; `additions` none.
  Ownership against open pull requests: no new object is introduced (the added statements are clauses of §8.3.3),
  so no new ownership question arises.
