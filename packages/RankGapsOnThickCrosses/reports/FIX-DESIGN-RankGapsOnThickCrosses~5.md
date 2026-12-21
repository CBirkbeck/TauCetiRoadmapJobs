# FIX-DESIGN-RankGapsOnThickCrosses~5

Repair of the design (round 5) against the review REV-DESIGN-RankGapsOnThickCrosses~4 (one finding
F01; no small corrections; no format notes). The review's adversarial table calls the finding R01;
it is F01 below. Files changed: `packages/RankGapsOnThickCrosses/design/README.md` and
`packages/RankGapsOnThickCrosses/design/plan.json`. `sources.toml` is unchanged (no new source).

## F01 (P2) — applied

The finding is right. In §1.3 a tilt is the triple `(T, φ_x, φ)`. Two choices of `φ_x` on the same
`T` differ by a global unit `c` with `c·x^r = x^r`. On `X = Spec 𝔽₃` with `H_x = H = O`, `x = 0`,
`y = 1`, `w = 0` and marks 0 (a flag: `y` has no zero; `z = 1`, so `U_z = X`), take `T = id`,
`r = 1`, `φ = id`. Then `φ_x = id` and `φ_x = 2·id` both send `0` to `0`. Every other condition holds:
`1 = 1`, `0 = 0`, `1 = 1`, `T` fixes every point, finite flat radicial of rank `1 = 1²`. The two
differ (`1 ≠ 2` in `𝔽₃`). So "`φ` is determined, so being a tilt is a property of `T`" was a
non sequitur.

Old → new (§1.3 API): "…agree on the dense open where `y` or `w` generates `H`), so being a tilt is a
property of `T`" → "…generates `H`). If also `x ≠ 0`, `φ_x` is determined as well (two choices agree
on the dense open where `x` generates `H_x`), so the tilt data on `T`, when they exist, are unique.
This holds on a panel…". Added §1.3 Check "Uniqueness of `φ_x` needs `x ≠ 0`" and plan test
`phi_x_unique_needs_x_nonzero`.

Proof of the new clause: on integral `X`, `x ≠ 0` gives `x_η ≠ 0` at the generic point. The locus
where `x` generates `H_x` is then a nonempty, hence dense, open. There `x^r` generates `H_x^{⊗r}`, so
`c = 1`. A unit of an integral scheme that is 1 on a nonempty open is 1, because `O(X) → K(X)` is
injective. On a panel, `x` is a nonzerodivisor in every local ring of the nonempty `X`, so `x ≠ 0`.
Also `y|_D ≠ 0`, since `(π, [y : w]) : D → ℙ¹_k` is finite flat of rank `d ≥ 2`, hence surjective.

Source check: OAI26lib `SurfaceFlags/Board.lean` at 25d68c0, `Panel.Tilt`, is on a panel and stores
no isomorphisms, only normalised raw-stalk equations. The README's general-flag definition with
`φ_x`, `φ` as data is the design's own. Keeping the definition general is consistent with the
review's repair.

Pattern search: the README has no other statement that treats tilt data as determined by `T`.
Composites and iterates (§1.3) compose the data explicitly. §1.4(i) names the canonical
isomorphisms `F^*L ≅ L^{p^e}`. §§2.8(ii), 3.3, 6.1–6.3 and 7.2 use tilts only on panels or boards,
where uniqueness now holds as stated. plan.json has no "property of `T`" sentence; only the new test
was added there.

### Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.3: `φ_x` determined when `X` integral, `x ≠ 0` | `Spec 𝔽₃`, `x = 1`, `T = id`, `r = 1` | `c·1 = 1` gives `c = 1` | determined | new clause |
| same, `x = 0` | `Spec 𝔽₃`, `y = 1`, `w = 0`, `T = id`, `r = 1` | `c ∈ {1, 2}`: `c·0 = 0` for both | two tilt data | new negative-control Check |
| same, over `𝔽₂`, `x = 0` | `Spec 𝔽₂` | units `{1}`, so `c = 1` | unique, so a larger field is needed for the control | Check uses `𝔽₃` |
| §1.3: `φ` determined when `y ≠ 0` | `Spec 𝔽₃`, `y = 1`, `w = 0`; `ℙ²` coordinate flag | `c·1 = 1` gives `c = 1`; on `ℙ²`, `c ∈ k^×`, `c·y = y` gives `c = 1` | unchanged clause holds | none |
| panel has `x ≠ 0`, `y ≠ 0` | conic flag on `ℙ²` of §1.2 (`d = 4`) | `x` nonzerodivisor at every point; `[y : w] : D → ℙ¹` has rank 4, so `y|_D ≠ 0` | uniqueness applies on every panel | none |
| existing char-3 Check vs new Check | point flags `x = 1` and `x = 0` over `𝔽₃`, `y = 1`, `w = 0` | squaring equations `1 = 1²`, `0 = 0²`, `1 = 1²` in both; rank 1 ≠ 4 in both | consistent; new Check placed after it so its "point flag above" still means `x = 1` | ordering |

## Checks

Dependency check:

    candidate: RankGapsOnThickCrosses is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 62 roadmaps, 222 edges, 0 problem(s)

No UPWARD or CYCLE line.

Section check:

    sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No gate failures were listed for this round. The design stage has no `Suggested.lean`, so no `#check`
comparison was run. No `*Needs:*` line, supplier citation or section number changed.

## For the maintainer

- No name that other roadmaps cite changed. No supplier addition (`additions.json` absent; the plan
  declares no gaps). No ownership change, so the open-pull-request ownership search of earlier rounds
  stands.
- At the package stage, a Lean tilt structure on a general flag must carry `φ_x` and `φ` as data, or
  be stated on a panel as the source does. Only on an integral `X` with `x, y ≠ 0` may it be treated
  as a predicate on `T`.
