# FIX-PKG-CrystalsAndSyntomicWindowsPartVII~3

The review REV-PKG-CrystalsAndSyntomicWindowsPartVII~2 has one finding (F01). It lists no small
corrections and no format notes.

## F01 (P2) — applied

The finding is right. Take the 1.1(f) grid of `𝔾_a` over `k[[u]]` with `e = u⁻¹·id`. A tangent
vector at depth `γ = 1` is `u²a`, and `Matches w x t` for `𝔾_a` reads `x − wt ∈ w²R` (the 1.1(e)
Check). So `x` hits `(1, j)` exactly when `x ∈ u^(j−1)·u²O + u^(2(j−1))O`, which gives
`cell_1(j) = u^(j+1)O + u^(2j−2)O`. At `j = 2` this is `u²O`, not `u³O`. For example, `x = u²` matches
`t = 0` (at depth `1` with vector `0`) at `w = u` through the path `uω`, whose ends are `(0, u²)` and
whose direction `u` is `0` modulo `u`. So `u² ∈ cell_1(2)` but `u² ∉ u³O`, and the Layer 2 example,
which states the formula with no bound on `j`, is false at `j = 2`.

Change, README Layer 2 `### Examples`: "The grid `e = u⁻¹` of `𝔾_a`: levels `uⁿk[[u]]`, cells
`u^(j+1)k[[u]]`, the sandwich attained" → "The grid `e = u⁻¹` of `𝔾_a`, with gap `1`: levels
`uⁿk[[u]]`; for `j ≥ 4` (that is `j > 3γ`), cells `u^(j+1)k[[u]]`, attaining the lower bound of the
sandwich."

The bound is `j ≥ 4` and not the sharp `j ≥ 3` because 2.2(f) states the sandwich only for `3γ < j`.

Pattern search: every other statement of this cell formula already carries a bound, and each bound
is right, so none changes:
- the 1.1(f) Check (README lines 307–311) gives the full formula `u^(j+1) + u^(2j−2)` together with
  its `j ≥ 3` and `j = 2` cases;
- the Layer 1 Examples (line 421) say "for `j ≥ 3`", which is true;
- the 2.2(f) Check (lines 628–629) says "for `j ≥ 4`" together with the sandwich.

The Summary (line 29) and the guide (line 51) state the sandwich under `j > 3γ`.
`Suggested.lean` does not state the cells, so it does not change.

## Adversarial pass on the changed example

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Layer 2 example, cells of `e = u⁻¹` on `𝔾_a`, `γ = 1` | `k = 𝔽₂`, `O = k[[u]]`, `j = 0, 1, 2, 3, 4, 5` | `w = u^(j−1)` (truncated): `1, 1, u, u², u³, u⁴`; cell `u^(j+1)O + u^(2j−2)O` = `O, O, u²O, u⁴O, u⁵O, u⁶O`; claimed `u^(j+1)O` = `uO, u²O, u³O, u⁴O, u⁵O, u⁶O` | the unrestricted claim fails for `j = 0, 1, 2` and holds for `j ≥ 3` | restricted to `j ≥ 4` |
| same, the sandwich `level(j+γ) ≤ cell_γ(j) ≤ level(j−γ)` (2.2(f)) | `j = 4, 5` | `j = 4`: `u⁵O ≤ u⁵O ≤ u³O`; `j = 5`: `u⁶O ≤ u⁶O ≤ u⁴O` | lower end attained, upper strict | "attaining the lower bound" stated |
| same, `j = 3` (formula holds, sandwich hypothesis fails) | `j = 3`, `3γ = 3` | cell `u⁴O` = `level(4)`; `3γ < j` is false | outside 2.2(f); the example does not claim it | bound `j ≥ 4` |
| gap `1` (recomputed) | `t = u²a`; `u·t` | every `a` is the depth-1 vector of `u²a`; `coord(u·t) = t ∈ O`, so `u·t` is at depth `0`; `t = 1` gives `coord = u⁻¹ ∉ O` (no gap `0`) | gap `1`, not `0` | none |
| levels `uⁿk[[u]]` (recomputed) | `n = 0, 1, 2` | points of `𝔾_a(k[[u]])` that vanish modulo `uⁿ`: `O`, `uO`, `u²O` | agrees | none |
| zero ring `k = 0` | `O = 0` | all modules are `0`; cell `0 = u^(j+1)·0` | holds trivially | none |

## Checks

- Elaboration: `lake env lean packages/CrystalsAndSyntomicWindowsPartVII/Suggested.lean`, run from the
  content checkout, exited 0. Its only message is the `sorry` warning of `level_lang` (line 86).
  `Suggested.lean` is unchanged in this round, so the `#check @name` comparison is not repeated: the
  elaborated signatures are those in the worker's `signatures.md`.
- Dependency check:

```text
depcheck: 157 roadmaps, 1031 edges, 0 problem(s)
```

- Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 974480aa8d8b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The edge count fell from 1043 in the last round to 1031. The repository state the check reads has
changed (it now counts 157 roadmaps instead of 160). This round touched no `*Needs:*` line or
Dependencies paragraph.

No section's `*Needs:*` line or supplier citation changed, so there is no table of supplier
citations.

## For the maintainer

This round changed one example line of the README and nothing else. No name in `Suggested.lean`,
no section id and no supplier citation changed. `plan.json`, `additions.json` and the addition unit
are unchanged. No other roadmap is affected.

## Filed text

none touched (the corrected line is an added example, not a filed statement).
