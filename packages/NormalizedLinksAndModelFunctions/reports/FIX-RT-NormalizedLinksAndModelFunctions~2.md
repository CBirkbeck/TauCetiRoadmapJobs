# FIX-RT-NormalizedLinksAndModelFunctions~2: repair of red-team round 2

Two passes on the same head: pass a (needs changes: one finding, two small corrections, one format
note) and pass b (accepted: one small correction, two format notes). The format note N01 is the same
in both passes and is settled once. Every item was verified and applied; none is disputed.

## RT-NormalizedLinksAndModelFunctions~2a/F01 (P2) — applied

Route of 5.5: "through Chow's lemma" → `Y = ⊔ Y_α`, each `Y_α → X_α` a modification, an
isomorphism over `X_α ∖ Z`, dominated by an `(X_α ∖ Z)`-admissible blow-up (§4.12
*modification_domination*); the two steps then apply to the union. New Check: the off-`Z` point
blow-up of `𝔸³_ℚ`. The §4.12 contract states this form; Layer 5 Dependencies gains §4.12.

## RT-NormalizedLinksAndModelFunctions~2a/C01 (small correction) — applied

1.7, third bullet: "the space `X^an` of BJ §1.1 and of BFJ16 §2.1 over a trivially valued field" →
"the space `X^an` of BJ §1.1, the analytification for the trivial absolute value of `k`". BFJ16 §2.1
treats a proper scheme over the discretely valued `K` (BFJ16 line 332). `sources.toml`: "1.7" dropped
from BFJ16's `cited_for`.

## RT-NormalizedLinksAndModelFunctions~2a/C02 (small correction) — applied

4.2: added "where in this section `ϖ` is the coordinate of `𝔸¹ = Spec k[ϖ]`, as in BJ, and not the
uniformizer of the Conventions" (BJ line 451 fixes that letter). Same pattern in Layer 4 Examples:
"the flag ideals `𝔟 + (ϖ^m)` of 4.2, with `ϖ` the coordinate of `𝔸¹`". The other 35 occurrences of
`ϖ` are the uniformizer.

## RT-NormalizedLinksAndModelFunctions~2a/N01, RT-NormalizedLinksAndModelFunctions~2b/N01 (format note) — applied

`Suggested.lean`: the second line of the `SameOrbit` docstring and the third line of the
`NormalizedLink.compactSpace` docstring are rewrapped; no line of the file now exceeds 100 characters
(counted in characters, not bytes). Text unchanged.

## RT-NormalizedLinksAndModelFunctions~2b/C01 (small correction) — applied

5.5 definition: "It is *simple* when every nonempty `D_J` is irreducible" → simplicity is read on the
family of irreducible components of `π⁻¹(Z)`, which is always a valid `D_π` with the same stratum
points; equivalently no two stratum points lie on the same set of components, and `Δ(D_π)` is then
simplicial. New Check: `(u(u − 1))` on `𝔸²_ℚ`, both families.

## RT-NormalizedLinksAndModelFunctions~2b/N02 (format note) — applied

5.2 route: "a value group of rank at least two" → "a value group of rational rank at least two (its
height is one)". The other uses of "rank" in the README are "rank-one field", the standard name for
a field with a real-valued absolute value, and were kept.

## Pattern search

- Chow's lemma: also used in 3.1 (replacing a proper `Y` by a normal projective one birational to a
  component); there only birationality is needed, so it is correct and unchanged. 4.3 uses
  *modification_domination* with `𝒳_K` as the open, the form now written in the supplier contract.
- BFJ16 §2.1: also cited in 2.4, for the discretely valued case, which is its setting; unchanged.
- "Simple": also used in 5.6 (simple log resolutions, BFJ08's simple modifications, whose vertices are
  exceptional primes) and 5.4 (BFJ16's SNC models, `E_i` the components of `𝒳_k`): both already use
  the irreducible-component family. 5.1's last bullet is a conditional statement and stays true.
- A scripted comparison of each layer's `*Needs:*` supplier sections with its Dependencies line
  found that Layer 5 lacked §4.12 (already in 5.5's `*Needs:*`); added. The one other hit (Layer 2,
  `PA.1.7`) is a line break inside the Dependencies list, not a missing section.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result |
|---|---|---|---|
| 5.5 route, cofinality | the identity on `𝔸³_ℚ`, `𝔞 = (u)`; blow-up of `𝔪` on `𝔸²_ℚ`; `X = V(xy) ⊆ 𝔸³`, `𝔞 = (x, y)`, `Y` the two planes | `Y_α = X_α`, trivial blow-up, output the identity; `X′ = Bl_𝔪`, centre `{0} ⊆ Z`; `C_α = P_α ∖ L`, `X_α = P_α`, `X′ = Y`, closed immersions | each output is projective, an isomorphism over `X ∖ Z`, factors through `π` |
| 5.5 route, the old step | blow-up of a closed point `q ∉ V(u)` of `𝔸³_ℚ` | regular; `(u)·𝒪` cuts out the strict transform `≅ V(u)`, regular; the fibre over `q` is a `ℙ²_ℚ` | satisfies the Chow conclusion, fails "isomorphism over `X ∖ Z`": the finding holds; now a Check |
| 5.5 route, `Y_α` meets `π⁻¹(X ∖ Z)` | `𝔞·𝒪_Y = 𝒪(−Σ a_i D_i)` invertible | its zero set contains no generic point of `Y` | holds; `Z = X` excluded by density (third Check) |
| §4.12 contract form | Stacks Lemma 38.31.4 (081T) | proper `φ`, iso over quasi-compact `U` ⇒ `U`-admissible blow-up dominates | the supplier's integral form suffices componentwise |
| 5.5 "simple" | blow-up of `𝔪` on `𝔸²`; two curves meeting twice; `(u(u − 1))`; `Z = ∅` | one component, simple; `D_{12}` two points, not simple, simple after barycentric blow-ups; `D_{{1}}` reducible for the one-member family, simple for `(V(u), V(u − 1))`; no nonempty `D_J`, simple | agrees with the first two Checks and the third bullet |
| refinement to components is SNC | two components `C, C′` of one regular `D_i` | `C ∩ C′ = ∅`; other intersections open and closed in `D_J`, regular of codimension `|J|` | valid `D_π`, multiplicities `a_i` inherited |
| 1.7 third bullet | BJ §1.1 (BJ line 470: trivial absolute value on `k`) | `X = ℙ¹_k`: `i_X` bijective, compact to Hausdorff | true; citation now in its setting |
| 4.2 `ϖ` | `𝔟 + (ϖ^m)` as a fractional ideal of `X × 𝔸¹` | coefficient of `ϖ^j`: `𝔟` for `j < m`, `𝒪` for `j ≥ m`; `𝔞_λ = 𝒪` (`λ ≤ −m`), `𝔟` (`−m < λ ≤ 0`), `0`; `φ = max(log|𝔟|, −m)` | agrees with the route and BJ Example 2.5 at `m = 1` |
| 5.2 rational rank | `α = (1, √2)` | `ℤ + ℤ√2 ⊆ ℝ`: rational rank 2, height 1 | the corrected wording is the true one |

## Checks run

- `lake env lean packages/NormalizedLinksAndModelFunctions/Suggested.lean` (from the content
  checkout): no error; 9 `declaration uses 'sorry'` warnings, one per theorem; about 4 s on cached oleans.
  The file imports only `Mathlib`.
- `#check @name` for all 23 declarations (and the two structure fields) in one scratch copy of the
  file, elaborated once: no error, and all 23 elaborated types are identical to the recorded
  signatures. No binder changed; only two docstrings were rewrapped.
- Dependency check (the brief's command):

      depcheck: 46 roadmaps, 172 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.
- Package gate on a scratch repository whose base commit is the unedited package: every count 0, `OK`.

## For the maintainer

- No Lean name, layer id, section id or target changed; no roadmap that cites this one is affected.
- The repaired route uses SchemeAndStackFoundations §4.12 *modification_domination* in the form "a
  modification of a Noetherian integral scheme that is an isomorphism over a dense open `U` is
  dominated by a `U`-admissible blow-up", as stated on main (and as Stacks 081T gives, for `U`
  quasi-compact). The supplier contract now says so. No supplier gap is needed; `plan.json` is unchanged.
- Ownership: nothing new is stated. The edits are a route, a definition clause and Checks inside this
  roadmap's own 5.5, and no construction another roadmap could own was added.
- The three "For the human reviewers" questions of each pass (LogCalabiYauPairs overlap, the two
  proposed roadmap names, licences) list no finding and were left unchanged.
