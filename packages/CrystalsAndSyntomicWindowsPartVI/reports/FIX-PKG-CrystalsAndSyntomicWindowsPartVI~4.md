# FIX-PKG-CrystalsAndSyntomicWindowsPartVI~4

Repair of the review REV-PKG-CrystalsAndSyntomicWindowsPartVI~3. It has one finding, F01. Its
adversarial table calls it R01. There are no small corrections or format notes. The finding is
correct and is repaired by changing one sentence of a README Check. `Suggested.lean`,
`metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged.

## F01 (P2) — applied

3.6, second Check: "For `n = 0` or `I = ∅` every group of this section is `0`" → "… the module
coefficient system of (a), the total complex of `mFile(m, n, j)` and `Slot(I, n, j)` are `0`
(`T_0 = 0`, `W₀ = 0`)". The conclusion about (i) at `j = 0` is kept. A final clause now says that the
point coefficients of (c) do not depend on `n` and need not vanish.

## Pattern search

I searched the README and `Suggested.lean` for `every group`, `all groups`, `n = 0` and `I = ∅`.
- **2.4, Check *The first map is not the inclusion*.** At `n = 0` it already gives `Q̄ = A(X.r)` and
  `M̄ = 0`. The point group is not set to zero there.
- **2.4(d), the route and its Check.** The `n = 0` case there (`w = y`, `x = 0`) concerns the power
  upgrade and claims no vanishing.
- **3.6, Check *WinCmp for the empty index set*.** It claims only `Slot(∅, n, m) = 0`, and this is
  true.
- **3.7, Check *The zero group*.** It assumes `A = 0`, so the point groups vanish as well, and its
  claims (`geo = 0`, `Slot = 0`) are true.

None of these needs a change.

## Checks

**Elaboration.** I ran `lake env lean packages/CrystalsAndSyntomicWindowsPartVI/Suggested.lean` from
the content checkout. It exits with code 0. There are seven warnings, all `declaration uses sorry`,
at lines 158, 170, 177, 200, 217, 239 and 316, and no errors. The file is unchanged in this round.

**Signatures.** No README statement that has a Lean counterpart was edited, and `Suggested.lean` is
unchanged. The 21 elaborated types in the worker's signature list therefore stand as they are, and
the `#check @name` comparison from the previous round still applies.

**Dependency check** (after the edit):

    depcheck: 161 roadmaps, 1044 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

**Section check** (after the edit):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 0 finding(s) against 703fe0c9c547 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Gate failures.** The brief lists none.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.6 Check: module system zero at `n = 0` | `T_n = T/pⁿT` (2.3) with `n = 0` | `T_0 = T/T = 0`, so `M̄(X) = I → 0 = 0` at every probe | true | kept |
| 3.6 Check: module system zero at `I = ∅` | `n = 1`, `I = ∅` | `M̄(X) = (∅ → T_1)`, a singleton group, so `0` | true | kept |
| 3.6 Check: `tot(mFile) = 0` | `c = 0` | sheaf `0`, Godement complexes `U = Lᵥ = 0`, `deepᵥ ⊆ 0`, fibre of `0 → 0` is `0` | true | kept |
| 3.6 Check: `Slot = 0` | `n = 0` (`W₀ = W/p⁰ = 0`); `I = ∅` | functions `I × (−j, j) → W₀` form `0`; functions on `∅ × (−j, j) = ∅` form `0` | true | kept |
| 3.6 Check: (i) at `j = 0` when `n = 0` or `I = ∅` | `tot = 0` | `Hⁱ(tot) = 0` for every `i`, in particular `i ≠ 1` | true | kept |
| 3.6 Check, the earlier "every group is `0`" | `p = 2`, `E : y² + y = x³` over `𝔽₂`, constant over `𝔽₂[T, T⁻¹]`, `n = 0` | `M̄ = 0` and `Slot = 0`, but `points(E)(X) = E(X.r) ⊇ {O, (0,0), (0,1)}`; at `x = 1`, `y² + y = 1` has no root in `𝔽₂` | the old sentence is false | replaced (F01) |
| 3.6(c), `points(A)` independent of `n` | definition `X ↦ A(X.r)` | no `n` enters; at `n = 0` the 2.4 Check gives `Q̄ = A(X.r)`, which is consistent | consistent | new final clause |
| 3.6 Check, `j = 0`, `n > 0`, `I ≠ ∅` (unchanged) | `n = 1`, `g = 1` in one coordinate | `ι_0 g`, `ι_∞ g` have no negative coefficient, so they lie in the tail; the class is `1 ≠ 0` in `W₁ = k` | true, and consistent with the new clause | none |

## Beyond the filed text

The changed sentence belongs to a README Check, which is added material and not a filed statement.
The new final clause, saying that the point coefficients do not vanish with `n`, is an added remark.

## Filed text

none touched
