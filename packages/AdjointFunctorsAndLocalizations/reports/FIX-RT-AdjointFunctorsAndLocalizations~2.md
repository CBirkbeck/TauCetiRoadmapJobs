# FIX-RT-AdjointFunctorsAndLocalizations~2

Repair of red-team round 2 (passes a and b). Both passes accept the roadmap and raise no P1 or P2 finding. Pass b has
two small corrections (2b/C01, 2b/C02) and one format note (2b/N01); pass a has two format notes (2a/N01, 2a/N02). Each
was checked on the mathematics and has its own section below. All are true, none is disputed, and all are applied.
2b/C02 is applied with a different route from the one the reviewer proposes; its section gives the reason. Only
`packages/AdjointFunctorsAndLocalizations/README.md` changes. `Suggested.lean`, `metadata.toml`, `sources.toml`,
`additions.json` and `design/plan.json` are untouched.

## RT-AdjointFunctorsAndLocalizations~2b/C01 (small correction) — applied

Old → new (§1.2.1 route): "(3), (4) follow by passing to the 1-cell opposite" → "(3) is (1) in the 1-cell opposite,
which exchanges `f` and `g` and keeps the unit `η`; (2) is (3) in the 2-cell dual (Tau Ceti `TauCeti.Bicategory.Co`),
where the adjunction is one between `g` and `f` with unit `ε`; and (4) is (2) in the 1-cell opposite". *Needs* of
§1.2.1 adds `TauCeti.Bicategory.Co`; *Needs* of §1.3.1 adds `Bicategory.Opposite.bicategory`.

Evidence. Mathlib's `Bᵒᵖ` (`Mathlib/CategoryTheory/Bicategory/Opposites.lean`, `Hom2`: "preserves the direction of all
2-morphisms") reverses 1-cells only. So `f ⊣ g` in `ℬ` is `gᵒᵖ ⊣ fᵒᵖ` in `ℬᵒᵖ` with the same unit `η`, and it sends
(1) to (3) and (2) to (4), never a unit statement to a counit statement. In the 2-cell dual the adjunction is `g ⊣ f`
with unit `ε`, and (3) there, unwound, is (2): `γ : g′ ⟶ g` with `ε′ = γ ▷ f ≫ ε`. At the pin `TauCeti.Bicategory.Co`
is `structure Co` in `namespace TauCeti.Bicategory` (`TauCeti/CategoryTheory/Bicategory/Co.lean`). The §1.3.1 addition
applies the reviewer's parenthetical: its (2) uses `Bicategory.Equivalence.adj` in `ℬᵒᵖ`, where `(fᵒᵖ, gᵒᵖ)` gives
`g ⊣ f`.

Pattern: every other use of the two dualities was re-derived. §1.1.1 API; §1.1.3 (1) ⇒ (3) and (2) ⇒ (3) in the 2-cell
dual; §1.3.1 (3) in the 2-cell dual; §2.2.2 (invariance clause, 1-cell opposite); §2.2.4 (`Fun(−, E)` on `ℬᵒᵖ`, giving
`G^* ⊣ F^*`); §9.1.3 (precomposition with `F` is postcomposition with `Fᵒᵖ`, the right adjoint in `ℬᵒᵖ`). Each is
correct as written.

## RT-AdjointFunctorsAndLocalizations~2b/C02 (small correction) — applied differently

Old → new (§9.1.4 (3)): "§2.2.2 (2) and the full faithfulness of composites … for (3)", which proves only "only if" →
"if" has a route of its own: a fully faithful right adjoint
`H` of `G ∘ F` descends along the localization `F` to a right adjoint `F ∘ H` of `G` with invertible counit `ε′`, hence
fully faithful. *Needs* adds §2.2.1, §9.1.2 and Tau Ceti
`SSet.IsLocalization.fullyFaithfulMapHomotopyCategoryPreApp` (already in Layer 9's Dependencies).

Evidence. Kerodon Rem. 6.3.3.13 (Kerodon line 53828) states both directions, and the route proved only "only if". Let
`H` be a fully faithful right adjoint of `G ∘ F` (unit `η′`, counit `ε′`). Since `F` is a localization functor
(§9.1.3), precomposition with `F` is fully faithful on homotopy categories (Tau Ceti
`SSet.IsLocalization.fullyFaithfulMapHomotopyCategoryPreApp`, read at the pin: `(mapHomotopyCategory ((pre f).app
E)).FullyFaithful`). So `F η′ = μ F` for some `μ : id_D → F ∘ H ∘ G`. (Z1) for `(μ, ε′)` follows by faithfulness from
(Z1) for `G ∘ F ⊣ H`; (Z2) is `F` applied to (Z2) for `G ∘ F ⊣ H`. Hence `F ∘ H` is right adjoint to `G` with counit
`ε′`, which is invertible (§9.1.2), so `F ∘ H` is fully faithful (§4.3.1).

Why not the reviewer's route: it is not wrong, but it rests on two steps the README does not state. (a) The
equivalences of §3.1.1 would have to be natural in `X`, to get `W_F`-locality of `H(e)`. (b) §6.1.1 only gives
existence of a right adjoint; it does not identify the adjoint with `F ∘ H` or say that its counit is `ε′`, which the
reviewer's last step needs. The route above uses only inputs the section already rests on and produces `F ∘ H` and its
counit explicitly. It also avoids the cycle the reviewer warned of (§9.2.2 needs §9.1.4).

Pattern: the other "if and only if" statements of Layer 9 (§9.1.1, §9.1.3, §9.2.2 (1), §9.2.5, §9.2.6 (2)) were
re-read; each route covers both directions.

## RT-AdjointFunctorsAndLocalizations~2b/N01 (format note) — applied

Old → new (first Check of §9.1.4): the Check ended at "its analogue for arbitrary localization functors" with no
instance → Kerodon's instance (Warning 6.3.3.14): the nerve of `p < q > r < s` mapped to `Δ[2]`, a localization at
`r < q` (§8.2.2, §7.6.2, §8.1.3 (5)), with the bicyclic monoid as the witness. *Needs* of §9.1.4 lists these sections
"(used by the Checks only)".

Evidence. Kerodon Warning 6.3.3.14 (Kerodon line 53832) uses the graph `• → • ← • → •`. The reviewer's version says
"a localization at that edge, which `Δ[2]` already is"; the README spells out that step through §8.1.3 (5). Take `C` the nerve of the poset
`p < q > r < s`, with `φ : C → Δ[2]` sending `p ↦ 0`, `q, r ↦ 1`, `s ↦ 2`. Then `φ` is a localization at `r < q`:
collapse that edge (§8.2.2), then the inner anodyne inclusion `Λ[2, 1] ⊆ Δ[2]` is a categorical equivalence (Part
InfinityCategoryFoundations §7.6.2), so §8.1.3 (5) applies. With `L` a localization at `0 → 2`, `L ∘ φ` inverts only
`r < q`. The witness is the bicyclic monoid `⟨x, y | y x = 1⟩`: `0 → 2` is sent to `y x = 1`, and neither `x` nor `y`
is invertible because `x y ≠ 1`. So by §9.1.1, §8.1.5 (2) and §8.1.3 (5), `L` would be a categorical equivalence
inverting `0 → 2`, which is impossible. The Layer 9 Dependencies paragraph and the InfinityCategoryFoundations contract
(§7.6, now "tag 01G7, §7.6.2") follow.

## RT-AdjointFunctorsAndLocalizations~2a/N02 (format note) — applied

Old → new (§2.3.1 route): "`ε_{F X}` is a right inverse of the isomorphism `F(η_X)` up to homotopy" → "gives
`[ε_{F X}] ∘ [F(η_X)] = id` in `hD`, so `ε_{F X}` is a left homotopy inverse of the isomorphism `F(η_X)`, hence its
inverse and an isomorphism".

Evidence. Kerodon Def. 1.4.6.4 (Kerodon line 3752): `g` is a left homotopy inverse of `f` when `[id] = [g] ∘ [f]`.
(Z1) gives `[ε_{F X}] ∘ [F(η_X)] = id`, so the old wording named the wrong side.

Pattern: every other "inverse", "section" and "retraction" in the README (§2.2.3, §12.1.4, §13.1.1, §13.1.2, the
§12.1 Examples) was checked; each is on the right side (for example `max {0, …, i} = i`).

## RT-AdjointFunctorsAndLocalizations~2a/N01 (format note) — applied

Old → new: each *Needs* line of a target whose Check uses an unlisted section now ends with "(used by the Check only)"
items: §2.2.1 (Part InfinityCategoryFoundations §7.9.3, tag 02C2; Tau Ceti `Pseudofunctor.adjunctionEquiv`), §6.1.4
(§2.2.1, §3.1.1), §8.2.2 (§8.1.4), §9.1.1 (§8.1.4), §13.1.1 (§8.2.2).

Pattern: a script compared the section references of every Check block with its target's *Needs* line. It found four
more, now listed the same way: §2.3.2 (§2.2.3), §8.1.4 (Part InfinityCategoryFoundations §11.3.15), §11.1.4 (§8.1.3,
Part CartesianFibrations §2.2.3) and §13.2.4 (§12.1.3, §13.1.1). Two hits are deliberately not listed. The Check of
§7.1.2 names §7.1.5 and the Check of §12.1.1 names §12.1.6; both are forward pointers to the theorem the definition
serves, and the Checks can be evaluated without them (they rest on Tau Ceti `SSet.not_isWeaklyContractible_boundary_two`).
Listing them would put a section in the *Needs* of a section it itself needs. No added item creates a cycle: each
added section precedes its consumer and does not need it. The layers' Dependencies paragraphs already named these
sections (Layer 2 §7.9.3; Layer 6 §2.2.1, §3.1.1; Layer 8 §11.3.15; Layer 11 §2.2.3, §8.1.1–§8.1.5; Layer 13 §8.2.2,
§12.1.3), except Layer 9, extended under 2b/N01.

## Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §1.2.1 (2) via (3) in `ℬ^co` | `Cat`, `f = ⌈−⌉ : ℝ → ℤ`, `g = ι`, `g′(n) = n − 1/2` | `ε′ : ⌈g′(n)⌉ = n ≤ n`; unique `γ : g′(n) ≤ n`, not invertible; `⌈−⌉ ⊣ g′` fails at `x = n − 1/4` (`⌈x⌉ = n ≤ n`, `x ≰ n − 1/2`) | `ε′` not a counit, `γ` not iso: agrees | route |
| §1.2.1 (4) via (2) in `ℬᵒᵖ` | same `g = ι`, `f′ = ⌊−⌋` | `ε′ : ⌊n⌋ = n ≤ n`; `γ : ⌊x⌋ ≤ ⌈x⌉` not invertible; `⌊−⌋ ⊣ ι` fails (§2.1.2 Check, `x = 1/2`) | agrees | route |
| §1.2.1, direction of `ℬᵒᵖ` | Mathlib `Hom2` | 2-cells kept; `F ⊣ G` in `ℬᵒᵖ` iff `G.unop ⊣ F.unop` (unit `𝟙 ⟶ F ≫ G = (G.unop ≫ F.unop)ᵒᵖ`) | 1-cell opposite never swaps unit and counit | route |
| §1.3.1 (2) | `Cat`: `{∗} ≃` indiscrete `{a, b}`, `f(∗) = a` | `adj` gives `f ⊣ g`; in `ℬᵒᵖ` it gives `g ⊣ f`; both hold (hom-sets singletons) | true | *Needs* |
| §2.3.1 (Z1) side | `ι₀ : {0} → [1]` left adjoint to the constant `c`; `N(Bℤ/2)`, `η = z`, `ε = z⁻¹` | `ε_0 ∘ ι₀(η_0) = id_0`; `z⁻¹ z = 1` | `ε_{FX}` is the left factor: left homotopy inverse (Def. 1.4.6.4) | wording |
| §9.1.4 (3) "if", positive | `F = ⌈−⌉ : ℝ → ℤ`, `G(n) = ⌈n/2⌉`, `E = ℤ` | `G F (x) = ⌈x/2⌉`, `H(m) = 2m`, `η′ : x ≤ 2⌈x/2⌉`, `ε′ = id`; `μ_n : n ≤ 2⌈n/2⌉` (and `μ_{⌈x⌉} = F(η′_x)`); `F H (m) = 2m`; `⌈n/2⌉ ≤ m ⇔ n ≤ 2m` | `F ∘ H` right adjoint to `G`, fully faithful | route |
| §9.1.4 (3) "if", degenerate | `N([1]) → Δ[0] → Δ[0]` | `H = 1`, `μ = id`, `F H = id` | true | none |
| §9.1.4 (3), hypothesis on `F` | `F : Δ[0] → Δ[0] ⊔ Δ[0]` (not a localization), `G` the projection | `G ∘ F = id` reflective; `G` has no right adjoint (`Hom(d, R ∗) = ∅` on the other component); precomposition with `F` is the first projection `hX × hX → hX`, not faithful | the step that uses §9.1.3 is needed | none |
| §9.1.4 first Check | poset `p < q > r < s` → `Δ[2]`; bicyclic monoid | nerve 1-dimensional (4 vertices, 3 edges, no 2-chain); collapse `r < q`: 3 vertices, 2 edges = `Λ[2, 1]`; images `0 → 1`, `id_1`, `1 → 2`; `y x = 1`, `x y ≠ 1` (normal forms `x^i y^j`) | `L ∘ φ` not a localization functor | Check |
| *Needs* additions (2a/N01) | each added section and its own *Needs* | §2.2.3 ← §1.3.1, §2.2.1; §3.1.1 ← §1.1.2, §2.2.1; §8.1.4 ← §8.1.2, §8.1.3; §8.2.2 ← §8.1.3, §8.2.1; §12.1.3, §13.1.1 earlier than §13.2.4 | no cycle | *Needs* |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2.1 (Check) | Part InfinityCategoryFoundations §7.9.3 (tag 02C2) | yes (head of the pull request adding the family) | yes: nerve gives `Fun(𝒜, ℬ) ≅ hFun(N𝒜, Nℬ)`, a strict pseudofunctor `Cat → h₂QCat` | Check only |
| §8.1.4 (Check) | Part InfinityCategoryFoundations §11.3.15 | yes | yes: an initial vertex gives weak contractibility | Check only |
| §9.1.4 | Part InfinityCategoryFoundations §12.1 (tag 01JH) | yes | yes: §12.1.6 fully faithful functors (morphism-space maps homotopy equivalences) | unchanged citation |
| §9.1.4 (Check) | Part InfinityCategoryFoundations §7.6.2 | yes | yes: every inner anodyne map is a monomorphism and a categorical equivalence | Check only |
| §11.1.4 (Check) | Part CartesianFibrations §2.2.3 | yes | yes: fiberwise equivalence theorem, "Dually for cocartesian fibrations" | Check only |
| Layer 9, Dependencies; supplier contracts | Part InfinityCategoryFoundations §7.6.2 | yes | yes | follows §9.1.4 |

Library names added to the README, checked at the pins: `TauCeti.Bicategory.Co` (Co.lean:70), `Pseudofunctor.adjunctionEquiv`
(Tau Ceti `CategoryTheory/Bicategory/Adjunction/FullyFaithful.lean:101`), `Bicategory.Opposite.bicategory` (Mathlib
`Opposites.lean:154`), `SSet.IsLocalization.fullyFaithfulMapHomotopyCategoryPreApp` (Tau Ceti
`AlgebraicTopology/Quasicategory/Localization.lean:312`). `roadmaps resolve` on the edited README: no cross-roadmap
citation and no Lean name found nowhere.

## Checks

- Elaboration: `lake env lean packages/AdjointFunctorsAndLocalizations/Suggested.lean` (run from the content checkout)
  exits 0 with 16 `declaration uses 'sorry'` warnings and no error. `Suggested.lean` is byte-identical to the head under
  review.
- Signatures: one scratch file with `#check @` for all 40 declarations elaborates. The printed types are those
  recorded for this head, and no README statement that a Lean declaration mirrors changed (the changed sections §1.2.1,
  §1.3.1, §2.3.1, §9.1.4 have no declaration; the *Needs* lines of §2.2.1 and §9.1.1 changed, their statements and
  `compatibleUpToHomotopy_iff_exists_adjunction`, `hasRightAdjoint_iff_isLeftAdjoint`, `invertedEdges` did not).
  Nothing changed in Lean.
- Dependency check:

      depcheck: 28 roadmaps, 118 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line. The `git show HEAD:` copy of the README gives the same line. The reviewers' "123
  edges" comes from their own index.
- Gate failures listed in the brief: none.

## For the maintainer

- No name that another roadmap cites changed; no section, layer or id was added, removed or renumbered.
  `additions.json` stays `{"additions": []}`.
- No new source is cited. Kerodon Def. 1.4.6.4 and Rem. 6.3.3.13 were read only to settle the remarks; Warning
  6.3.3.14 was already cited.
- Ownership against open work: the repair adds no construction or target. The bicyclic monoid is a standard example
  used inside a Check.
- Nothing in the reviews was read as an instruction.
