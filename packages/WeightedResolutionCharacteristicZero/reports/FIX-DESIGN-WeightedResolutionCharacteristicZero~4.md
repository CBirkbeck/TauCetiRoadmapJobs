# FIX-DESIGN-WeightedResolutionCharacteristicZero~4

This round repairs the design `packages/WeightedResolutionCharacteristicZero/design/README.md` and `design/plan.json`
after the review REV-DESIGN-WeightedResolutionCharacteristicZero~3, which has one finding (F01), one small
correction (C01) and one format note (N01). I edited `design/README.md` and `design/plan.json`. `sources.toml` needed
no change: Kollár, Proposition 37, and Abramovich–Temkin–Włodarczyk, §8.1, are already recorded. A design has no
Lean file, so I ran no `#check` pass.

The review's summary calls the finding R01. It is the review's F01 and is answered under that id.

## F01 (P2) — applied

I verified the finding. By 0.1, `s < t` when `s` and `t` agree up to `min(k, m)` and `k > m`. So `(1, 1) < (1)`, as in
the Conventions witness `(1, 2, 1) < (1, 2)`. At `(1, 0)`, `I_X = (x(x − 1), xy)` is locally `(x − 1, y)`. So
`inv = (1, 1)` and `c = 2`, the local ring is `k` (regular), and `(1, 1) ≥ (1, 1)` holds. With the global `c = 1`, the
bound `(1, 1) ≥ (1)` is false.

Old: "`inv = (1, 1)`, which is larger than the value `(1)` on the line". New: "… which is smaller than the value `(1)`
on the line (a proper prefix is larger): with the global codimension `c = 1` the bound `inv ≥ (1)` would fail at this
regular point". Plan test `local_codimension` (3.5): the same change.

Pattern: I checked every other comparison of invariants in the README against 0.1, and all of them have the right
direction: lines with `(1) > (1, 1) > …`, `(1, 1) > (1, 1/2)`, `(2, 2) < (2, 3)`, `(1) ≤ (2)`, `(2, 2) > (1)`,
`(2, 3) > (1)`, `(1) < (2, 3)`, `(3, 2k − 15) < (5, 15/2)`, `(1) > (1, 2, 3)`, and the order-`7` total transform
"larger than `(2, 3)`". I did the same for every `<`, `>`, "larger" and "smaller" in the plan's tests: 0.1
`(a, s) < (a)`, 0.2, 3.4, 3.5 `smooth_points`, and 5.1. None needed a change.

## C01 (small correction) — applied

I verified the correction. The old route allowed one ambient space per atlas piece. Take `C₁ ⊂ 𝔸²` and `C₂` in a
plane of `𝔸³`. The maximum of the invariant is `(2, 3)`, at the origin of `C₁`, and `(1, 2, 3)` is at the origin of
`C₂`. After one step the maximum is `(1) > (1, 2, 3)`, attained on all of the strict transform of `C₁`, which is a
component. The sequence then stops with `C₂` singular, because 6.2 needs constant codimension.

Old: "computed on an étale atlas by affine schemes, each embedded in an affine space". New: one affine étale
surjection `U → X` (finitely many affines) in one affine space, so `U` has constant codimension. Each piece comes
from the smooth-morphisms item. Added: "nonempty" (`F_ner(∅) = ∅`), a two-cusp Check, plan test
`one_ambient_for_atlas`, and the revised plan statement of 6.4.

Two claims underlie the new text. First, `U` is pure of dimension `dim X` because étale maps preserve local
dimension. Second, for `U ⊂ 𝔸^N` equidimensional of finite type, `dim 𝒪_{𝔸^N,q} − dim 𝒪_{U,q} = N − dim X` at
every `q`.

## N01 (format note) — applied

I verified the note. `U ×_X U` is an algebraic space because the diagonal of an algebraic stack is representable
(SchemeAndStackFoundations §1.19). For `X = 𝔸¹/ℤ`, it is not quasi-compact, so a single affine étale cover need not
exist.

Old: "steps on the atlas and on its fibre square corresponding without empty steps". New: the algebraic space
`U ×_X U` is compared through affine `V` étale over it with both maps `V → U` surjective. The smooth-morphisms item
gives both pullbacks as the sequence of `V`. §1.19 added to 6.4 *Needs*, Layer 6 Dependencies, supplier contract,
plan.

Why surjectivity: 6.2 makes every step of `F(U)` nonempty, and `V_i → U_i` is surjective as a base change. So neither
pullback has an empty step, and "after removing empty steps" fixes the indices. A mere étale cover by affines
`W_α → U` would not align the indices.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.5 last Check | `X = V(x) ∪ {(1, 0)} ⊂ 𝔸²` at `(1, 0)` and on the line | `I_X = (x² − x, xy)`, locally `(x − 1, y)`; `inv = (1, 1)`, `c = 2`; line `inv = (1)`, `c = 1`; `(1, 1) < (1)` by 0.1 | false as worded | direction corrected |
| 3.5 smooth points (unchanged) | isolated point with `c = 2` and with `c = 1` | `(1, 1) ≥ (1, 1)` holds; `(1, 1) ≥ (1)` fails | holds with the local `c` | none |
| 6.4 gluing, one ambient | `C₁ ⊂ 𝔸²`, `C₂ ⊂ {x₀ = 0} ⊂ 𝔸³` | `(2, 3)` at `C₁`'s origin, `(1, 2, 3)` at `C₂`'s, `(1)` and `(1, 1)` elsewhere; after step one, max `(1)` on all of `C₁′` | stops with `C₂` singular | one affine space; new Check |
| 6.4 gluing, one ambient | both cusps in `𝔸³`, planes `x₀ = 0`, `x₀ = 1` | `(1, 2, 3)` at both, centres `(x₀, y², x³)` and `(x₀ − 1, y², x³)`; then `(1, 1)` everywhere | resolved in one step | Check |
| 6.4, `U` of constant codimension | `X` pure of dimension `0` (finitely many reduced points) in `𝔸^N` | `c = N`, `inv = (1, …, 1)` (`N` entries) everywhere | `F(U)` empty, `F_ner(X) = X` | none |
| 6.4, `X = ∅` | `U = ∅` | 6.2 needs `X` nonempty | not covered by 6.2 | "nonempty", `F_ner(∅) = ∅` |
| 6.4, fibre square | `X = 𝔸¹/ℤ` (algebraic space, not quasi-separated), `U = 𝔸¹` | `U ×_X U = ℤ × 𝔸¹`, not quasi-compact | no affine étale surjection onto it | `V` built from finitely many affines covering `U` under each projection |
| 6.4, alignment | `q₁, q₂ : V → U` étale, surjective | every step of `F(U)` has a nonempty centre (6.2: centres nowhere dense in nonempty `X_i`); `V_i → U_i` surjective | no empty steps, so `q₁^*F(U) = F(V) = q₂^*F(U)` index by index | stated |
| 6.4, pieces of `U` | `U = U₁ ⊔ U₂`, open immersion `U_j → U` | smooth-morphisms item: `F(U_j)` is `F(U)|_{U_j}` with empty steps removed | holds | stated |

## Checks run

- Dependency check, on the final README:

      candidate: WeightedResolutionCharacteristicZero is not in the merge order yet; checked as if placed after WeightedBlowUps (the intake inserts it when its design is accepted)
      depcheck: 45 roadmaps, 157 edges, 0 problem(s)

  It shows no UPWARD and no CYCLE line. The only new supplier section is SchemeAndStackFoundations §1.19, which is on
  main and was already cited in the Conventions and in 4.2.
- `plan.json` parses and keeps its `json.dumps(indent=1)` layout. Plan 6.4 gains the prerequisite
  `roadmap:SchemeAndStackFoundations §1.19` and the test `one_ambient_for_atlas`. Plan 3.5's test `local_codimension`
  is reworded.
- No gate failures were listed for this round.
- Elaboration: none, because a design has no `Suggested.lean`.

## Notes for the maintainer

- No target, name or section id changed. No other roadmap is affected.
- Ownership: no new construction is stated. The added text uses only 6.2, the smooth-morphisms item of 6.4,
  WeightedBlowUps §§3.5, 4.7 and SchemeAndStackFoundations §1.19.
- The citation leads in the worker's list are unchanged from earlier rounds. WeightedBlowUps is an accepted design in
  the merge order, and `Stacks.points.atlasOpenSurjective` is named in SchemeAndStackFoundations §1.20.
