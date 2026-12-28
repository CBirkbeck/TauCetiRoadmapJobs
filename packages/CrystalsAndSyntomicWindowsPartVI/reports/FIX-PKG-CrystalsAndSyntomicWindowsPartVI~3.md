# FIX-PKG-CrystalsAndSyntomicWindowsPartVI~3

Repair of the review REV-PKG-CrystalsAndSyntomicWindowsPartVI~2. It has three findings (F01–F03) and
no small corrections or format notes. Its adversarial table calls them R01–R03; the ids used here are
F01–F03, as in its list. All three are correct, and each is repaired by a local change to the README.
`Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are
unchanged.

## F01 (P2) — applied

0.8, first Check: "every sign statement below (the anticommutation in (a), "no sign" in (b), the
boundary clause of 1.1(j)) changes with it" → the value fixes 1.1(j), which has one fibre connecting
map. The anticommutation and the cup's unsigned law are unchanged under `δ′ = −δ`, because cupMod
has two fibre connecting maps.

## F02 (P2) — applied

2.4(e): "which for `n > 0` is not the identity" → "For `n > 0` this differs from the identity at
every point `a` with `(pⁿ − 1)a ≠ 0`, for instance a point of infinite order, and equals it when
`A(X.r) = 0`". The `n = 0` clause is kept. This corrects filed §4(e) (see `## Filed text`).

## F03 (P2) — applied

3.6, second Check: the nonzero class now assumes `j = 0`, `n > 0` and `I` nonempty, with `g` the
constant `1` in one coordinate. `(g, (ι_0 g, ι_∞ g))` lies in `H⁰(tot F)`, and it is nonzero because
`1 ≠ 0` in `Wₙ`. The Check adds that every group is `0` when `n = 0` or `I = ∅`.

## Pattern search

- **F01.** I searched the README and `Suggested.lean` for other claims that the sign of `δ` decides
  the anticommutation or the cup sign, with the patterns `sign`, `changes with`, `no sign` and
  `every sign`. The Conventions bullet (*The fibre and its sign*) says only that the sign is used
  everywhere and pinned by this Check. The route of 0.8(b) already says that the two `δ` cancel. The
  docstrings of `fibreδ` and `Frame.cup_comp_δ` give the sign `(0, −y)` and the unsigned law, and say
  nothing about the other convention. The 1.1 Check *The sign of the boundary
  clause* is correct: its clause has one `δ` and does flip, to `∂ b = δ z`. Nothing else changed.
- **F02.** I searched for `not the identity`, `differs from` and `≠ 0`. The 2.4 Check (*The first map
  is not the inclusion*) is already qualified by "a point `a` of infinite order". The 2.3 Check is
  qualified by `pⁿa ≠ p^(n+1)a`. The 2.3 square Check says `2x ≠ 0` over `ℤ` for the identity square,
  which needs `x ≠ 0`. In the 3.6 rule Check, `φ_W(x) = a_W(x)` holds in `k` exactly when
  `x^4 = x`, that is for `x ∈ 𝔽_4`, and the Check says this. None of these needs a change.
- **F03.** I searched for `nonzero` and `non-zero`. The other occurrences are in routes, where
  "finitely many nonzero" coefficients is a correct statement, or in 3.5, where
  `Hom(Ẑ, ℤ/p) = ℤ/p ≠ 0` is a fact about `ℤ/p`. None depends on `n > 0` or on `I` being nonempty.

## Checks

**Elaboration.** `lake env lean packages/CrystalsAndSyntomicWindowsPartVI/Suggested.lean`, run from
the content checkout, exits with code 0. It gives seven warnings, all `declaration uses sorry`, at
lines 158, 170, 177, 200, 217, 239 and 316 (`Frame.cup_comp_δ`, `Frame.good_iff`,
`Frame.good_two_out_of_three`, `pointFrame_good_iff`, `fibre_matches_of_shortExact`,
`fibre_matches_shift` and `EulerLift.exists_indEtale`). There are no errors. The file is unchanged in
this round.

**Signatures.** I made a scratch copy of `Suggested.lean` with `#check @name` appended for all 21
declarations and elaborated it once. It gave 0 errors. The elaborated types are the ones recorded in
the worker's signature list, and no binder is lost: for example `cup_comp_δ` keeps `hSar`, `hSgeo`,
`hF`, `hK`, `hn` and its four index equations. No README statement whose Lean counterpart could
change was edited.

**Dependency check** (after the edits):

    depcheck: 168 roadmaps, 1046 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

**Section check** (after the edits):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 0 finding(s) against 53449259719a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Gate failures.** The brief lists none.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.8 Check, sign of `δ` | `f : 0 → ℤ[0]` | fibre `ℤ` in degree `1`; `δ(1) = −1`; with the convention `y ↦ (0, y)`, `+1` | the two normalisations differ | kept |
| anticommutation 0.8(a) under `δ′ = −δ` | general; the 0.8(a) route with `db` the image of `e` | `∂(δ c) = [(0, e)] = −δ(∂_Y c)`; `∂(δ′c) = −∂(δ c) = δ(∂_Y c) = −δ′(∂_Y c)`; directly with `δ′ c = [(0, c)]`: lift `(0, b)`, `d(0, b) = (0, −db)`, so `∂(δ′ c) = [(0, −e)] = −δ′(∂_Y c)` | law unchanged | Check's old claim removed (F01) |
| "no sign" 0.8(b) under `δ′ = −δ` | cupMod `= H(hs ⫽ n)⁻¹ ∘ δ₂ ∘ δ₁ ∘ H(res)` | `(−δ₂)(−δ₁) = δ₂δ₁`, so cupMod and cup are unchanged; `∂∘cup = cup∘∂` in both conventions | unchanged | Check's old claim removed (F01) |
| 1.1(j) boundary under `δ′ = −δ` | the 1.1 Check: `ℤ[−1] → fibre(id_ℤ) → ℤ`, `b = y = z = 1` | `∂ b = [(0, 1)]`, `δ z = [(0, −1)]`, so `−∂ b = δ z`; with `δ′`, `∂ b = δ′ z` | one `δ`: the sign flips | stated in the 0.8 Check (F01) |
| 2.4(e), `point̄∘liftP = pⁿ` | `A(X.r) = 0`, `p = 2`, `n = 1`; `A(X.r) = ℤ/3`, `p = 2`, `n = 2`; a point of infinite order; `n = 0` | `0 → 0`: `2·id = id`; on `ℤ/3`: `4a = a`, since `(4 − 1)a = 3a = 0`; infinite order with `n > 0`: `(pⁿ − 1)a ≠ 0`, so `pⁿa ≠ a`; `n = 0`: `p⁰ = id` | equal to `id` exactly when `(pⁿ − 1)A(X.r) = 0` | sentence qualified (F02) |
| 2.4 Check, *first map is not the inclusion* | the same instances | the Check claims `pⁿa ≠ a` only for `a` of infinite order and `n > 0` | true as written | none |
| 3.6 Check, `j = 0` | `n = 1`, `I = {i}`; `n = 0`; `I = ∅`; `n = 2`, `|I| = 2` | `n = 1`: `g = 1 ∈ k[T, T⁻¹]`, `ι_0 g = ι_∞ g = 1`, of order `0 ≥ 0`, so it is deep; `(ι_0 g − e_0, ι_∞ g − e_∞) = (0, 0)` and `H^(−1)(∏ L) = 0`, so `H⁰(tot F) ∋ (g, e) ≠ 0`. `n = 0`: `W₀ = 0` and `M̄ = 0`. `I = ∅`: `M̄ = T_n^∅ = 0`. `n = 2`, `|I| = 2`: `g = (1, 0)` reads with coefficient `1 ≠ 0` in `W₂` | nonzero exactly in the first and last cases; `(i)` holds at `j = 0` in the zero cases | hypotheses added; zero cases recorded (F03) |
| 3.6(b)(i) with `j > 0` against the new Check | `j = 1`, `n = 1`, one coordinate | if `ι_v g ∈ deep_v` for both `v`, the coefficients vanish at `k ≤ 0` (at `0`, order `≥ 1`) and at `k ≥ 0` (at `∞`), so `g = 0`; the constant `1` has order `0 < 1` and is not deep | the Check does not contradict (i) | none |

## Filed text

| filed section | where | status |
|---|---|---|
| §4(e) (the first map of the local resolution) | 2.4(e), last sentence | corrected: C02 of REV-DESIGN-CrystalsAndSyntomicWindowsPartVI~2 and F02 of REV-PKG-CrystalsAndSyntomicWindowsPartVI~2. Filed: "its composite with point̄ is pⁿ, not the identity". Now: "is multiplication by `pⁿ`. For `n > 0` this differs from the identity at every point `a` with `(pⁿ − 1)a ≠ 0`, for instance a point of infinite order, and equals it when `A(X.r) = 0` (for `n = 0`, `liftP` is the inverse of `point̄`)" |

The Checks changed for F01 (0.8) and F03 (3.6) are not in the filed text. They were added at the
package stage and touch no filed section.

## Beyond the filed text

- 0.8, first Check: it now says which sign laws the normalisation of `δ` fixes (1.1(j)) and which it
  does not (the anticommutation of (a), the cup sign of (b)).
- 3.6, second Check: the hypotheses `n > 0` and `I` nonempty, and the zero cases `n = 0` and `I = ∅`
  as a negative control.

## Doubts about the filed text

- Filed §4(e) says "not the identity" without qualification. This is false at `n = 0`, which the
  earlier design round already corrected. It is also false for `n > 0` whenever
  `(pⁿ − 1)A(X.r) = 0`, for example `A = 0`. It is carried as corrected (F02, above).

## For the maintainer

- No Lean name, section id or layer changes, and no citation that another roadmap uses changes.
- The settled C03 limitation of the earlier round still holds. The family suppliers' ids are signed
  only at the port, and the additions to SchemeAndStackFoundations Layer 2 and to ReductiveGroupsPartII
  Layer RG2.3 are cited by title until they have ids.
- This round's edits added no new construction, so ownership was not checked again.
