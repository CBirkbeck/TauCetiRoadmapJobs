# FIX-DESIGN-PressureLawsAndTaggedPacketsPartII~3

Repair of the review REV-DESIGN-PressureLawsAndTaggedPacketsPartII~2 (of aeeac24). That review has one finding (F01, which its summary also calls R01), one small correction (C01) and two format notes (N01, N02). All four are applied.

Files changed: `packages/PressureLawsAndTaggedPacketsPartII/design/README.md` and `packages/PressureLawsAndTaggedPacketsPartII/design/plan.json`. `sources.toml` is unchanged: no source was fetched, added or dropped. No section id and no name changed.

## F01 (P2) — applied

1.5 API, *Tapes*: "pulling back a tape keeps used(t)" became "the pulled-back used set is contained in used(t) (`MvPolynomial.vars_map`), with equality for surjective g, as for the bijections of pull and the projections of prod (`MvPolynomial.vars_map_of_injective`); a split keeps its row name". There is a new negative-control Check, *Pull-backs can lose variables*. The plan entry `has_mono` and the plan test are updated to match.

### Evidence for F01

- In the library (OAI26lib CH/Syntax.lean; `OAI26lib` cache of that file, lines 54–63), `signalPull g` is `MvPolynomial.map` along the ring map c ↦ c∘g of (α → L) → (β → L). `Extra.pull` keeps the row name of a split, and `used` is the union of `Extra.vars`. The library states no invariance.
- At the pinned Mathlib (`Mathlib/Algebra/MvPolynomial/Variables.lean`), `MvPolynomial.vars_map` (line 256) gives `(map f p).vars ⊆ p.vars`. `MvPolynomial.vars_map_of_injective` (line 261) gives equality for injective f.
- The map c ↦ c∘g is injective exactly when g is surjective (L is a field, so L is nontrivial).
- The prod law of `Engine` (CH/Engine.lean, cache lines 75–81) asks `Disjoint (used t) (used w)` of the tapes *before* pull-back, as the README's law prod states. So no law relied on the false bullet.
- Pattern: no other sentence of the README claims that tapes or signals keep their variables under pull-back.
  - The configuration laws (1.2 API, 1.3 pull, the engine pull) concern validity or costs along bijections. They are unchanged.
  - In `plan.json` the same claim stood in the API entry of 1.5 (`has_mono`), and that entry is repaired.

## C01 — applied

1.3, *Certificates*, now says that the b_i are any bands, and that "the condition b_i ≤ p·a_i of its opening sentence concerns spread families and is not asked here".

The supplier contract for PressureLawsAndTaggedPackets §2.5 now says that the definition uses neither the finite place nor that condition, so 1.3 reads it for any bands. The plan's supplier note says the same.

Evidence:
- PressureLawsAndTaggedPackets §2.5 at its head (#7656 at 4300cfd) opens with "a finite place v = (p, ι_v) … b_i bands with b_i ≤ p·a_i".
- The library's `Cert` (CF/Cost.lean, cache lines 60–85) takes `b : I → Band` with no place and no condition.

## N01 — applied

1.5 API, *Bills are finite under goodness*: the citation of PressureLawsAndTaggedPackets §1.2 now gives the step:

> "in a space of dimension m ≥ 1 with an orthonormal basis e_1, …, e_m, the points at distance more than ρ > 0 from 0 lie in the 2m half-spaces {±⟨e_j, ·⟩ > ρ/√m}, of total mass 2m·√m/ρ"

The plan entry `tapBill_finite` now reads the same.

I wrote m for the dimension because n is the level index of 1.5. M_F = ℝ ⊕ E has dimension m ≥ 1.

## N02 — applied

The Numbering paragraph (Conventions) changed in three places:
- The opening now reads "The other parts of the family cite the sections of this roadmap by the numbers §1–§12. Here the minor id is that number".
- The column head is now "Family".
- "The filed clause labels are kept; the added clauses are …" became "The clause labels follow that numbering; 1.4(c), 2.8(b), 3.11(c) and the API bullets extend it".

Pattern: the README has no other mention of the filed text.

Two strings in `plan.json` still say "filed": the 2.8(b) locator "from the filed Classification" and the gap detail "The filed route of 1.4(b) uses it". Both are provenance for the package lane, which has the filed text. They are not README text, and I left them as they are.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.5 API, used under pull-back (old) | α = {1, 2}, β = {1}, g(1) = 1, z = 1_{2}·X_r | used(t) = {r}; c∘g = 0, pulled used = ∅ | old bullet false | F01 |
| 1.5 API, ⊆ (new) | same instance; split(r, 1_{2}·X_r′, s) | ∅ ⊆ {r}; split: {r, r′} → {r} ⊆ {r, r′} | holds | none |
| 1.5 API, equality for surjective g | g : {1, 2, 3} → {1, 2}, 1 ↦ 1, 2, 3 ↦ 2; c = 1_{2} | c∘g = (0, 1, 1) ≠ 0, used {r} = {r} | holds; c ↦ c∘g injective | none |
| 1.5 API, projections | pr₁ : α × β → α with β = {1}; β = ∅ | surjective for nonempty β; for β = ∅, α × ∅ = ∅ and pr₁ not surjective | "product of nonempty sets" needed, as written; the laws take finite nonempty label sets | none |
| 1.5 law prod against the API | disjoint used(t), used(w) before pull-back | library hypothesis `Disjoint (used t) (used w)` on the unpulled tapes | law as stated; no use of invariance | none |
| 1.5 Check, constant engines | E ≡ 0 and ∞ under prod with the new bullet | 0 = 0 + 0; real hypotheses fail for ∞ | Check unaffected | none |
| 1.5 API, half-space masses, m = 1 | M_F = ℝ, ρ = 1 | {k > 1} ∪ {−k > 1}, mass 1 + 1 = 2 = 2·1·√1/1; with density 1/k², ∫_1^∞ dk/k² = 1 per side | agrees with the tap-bill Check's density | N01 |
| 1.5 API, half-space masses, m = 2 | ρ = 1 | ‖k‖ > 1 ⟹ max abs(k_j) > 1/√2 ≈ 0.707107; 4 half-planes of mass √2 each, total 4√2 ≈ 5.656854 = 2·2·√2/1 | holds | N01 |
| 1.5 API, complement of a ball of radius ρ | open ball, boundary points | complement {‖k‖ ≥ ρ} ⊆ {‖k‖ > ρ/2}, mass ≤ 4m·√m/ρ | finite, as stated | none |
| 1.3 certificates, any bands | band (1, 3) at p = 2 | spread condition 3 ≤ 2·1 fails; `Cert` has no p; certificate with g_i = h_i = 0 has bound θ (E_a(0) = 0) | certificate defined, cert law applies | C01 |
| 1.3 certificates, place independence | two primes p = 2, 3 for the same family | definition at σ ∈ Arch K uses σ, the bands' ends a_i, b_i, d and u only | no p enters | C01 |
| Numbering table | §§1–5 ↦ 1.1–1.5, …, — ↦ 1.13 | row contents unchanged; only header and prose | consistent with Downstream consumers ("§n" = minor id n) | N02 |

There is no `Suggested.lean` at the design stage, so nothing was elaborated and there was no `#check` comparison to make. The plan validator (`design.validate_plan`) returns `[]`. The design summary reads "3 layers, 13 targets, 29 tests, 1 gap (1 for suppliers)". The new test is the negative control of F01.

## Checks

Dependency check, after the edits:

```
candidate: PressureLawsAndTaggedPacketsPartII is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 89 roadmaps, 367 edges, 0 problem(s)
```

The unedited README gives the same output on today's corpus: 89 roadmaps and 367 edges. The difference from the 353 edges the review reports is corpus drift, not this change. There is no UPWARD and no CYCLE line.

Section check, after the edits:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 0 finding(s) against 403931f3ad68 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citation resolver: its only lead is `AmenableGroups §9.7: AmenableGroups has no 9.7 (checked main)`. That is the planned addition (gap `amenable-commutative-semigroup-means`). On main (403931f3a), Layer 9 of AmenableGroups still ends at §9.6, so §9.7 is still the next free id, and no board package's `additions.json` claims it.

Ownership against open pull requests: this round adds no construction, so there was nothing new to check. The new names are the pinned Mathlib declarations `MvPolynomial.vars_map` and `MvPolynomial.vars_map_of_injective`.

## For the maintainer

- The review's notes for the human reviewers are unchanged by this round:
  - the two-way ownership of sites, steps, mixes and modular prices with the board design of ArithmeticTensorProductFormulaPartX;
  - the Part II assignments in PressureLawsAndTaggedPackets;
  - the licence of openai/math.
- No name that other roadmaps cite changed. The section ids and the Numbering table rows are as before.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §3 | 1.3 | reworded: the filed sentence "Certificates at σ and their bound are those of Part I §5(d), with a map u : α → B …" is kept, and a clause says that the bands are arbitrary and the spread-family condition b_i ≤ p·a_i is not asked (C01). This is no departure: the filed text asks no condition on the bands. |
| §5 | 1.5 | same: the filed definitions ("tapes pull back along maps of labels", the sixteen laws) are unchanged. The API bullet on used under pull-back, which is the design's and not filed, is corrected (F01). The bills bullet now cites the half-space masses (N01), and a Check is added. |

No other filed section is touched. The Numbering paragraph of the Conventions is not a filed section.

## Beyond the filed text

- The Check *Pull-backs can lose variables* in 1.5.
- The Mathlib names `MvPolynomial.vars_map` and `MvPolynomial.vars_map_of_injective`, in 1.5 (its API and its `*Needs:*` line) and in the supplier contracts.
- The half-space computation in the 1.5 API.

## Doubts about the filed text

None.
