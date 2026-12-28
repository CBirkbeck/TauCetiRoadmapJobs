# Report: FIX-DESIGN-FunctionFieldLeadingTermsPartII~3

This round repairs the design of `FunctionFieldLeadingTermsPartII` after the review
REV-DESIGN-FunctionFieldLeadingTermsPartII~2. The review has one finding (F01; its table calls it R01), no small corrections
and no format notes. Files changed: `packages/FunctionFieldLeadingTermsPartII/design/README.md` (the
zero-family Check of 1.26) and `packages/FunctionFieldLeadingTermsPartII/design/plan.json` (the test
`zero family` of target 1.26). `sources.toml` is unchanged.

## F01 (P2) — applied

The finding is right. In the zero family `A = D = 0`, so `y = 0`. Every extension `E` of `B^t` at `y` is
then an exact sequence `0 → GM → G_E → 0 → 0`, so `i_E` is an isomorphism. Hence
`G_E(𝕋_p) ≅ G_p^× = 𝔽_p^× × T^ℤ`, which contains `T ≠ 1` for every `p` (including `p = 2`, where
`𝔽_2^×` is trivial). The README's 2.7 Check and the Layer 2 Examples already say `G_E = GM`.

Old → new, in the 1.26 Check and in the plan test: "every group of Layer 2 is `0`" → "the groups of sections
and of rational points of 2.6 are `0` (`A(𝕋_p) = D(𝕋_p) = A_η(K) = D_η(K) = 0`); the row extensions of 2.7
are not: `i_E` is an isomorphism, `G_E(𝕋_p) ≅ 𝔽_p^× × T^ℤ ∋ T ≠ 1`, and by (toric) the only calibration
is `val_v = ord`".

This follows the review's wording, with two additions:
- **The explicit group of units.** It gives the instance that refutes the old clause.
- **"Only calibration".** Since `i_E` is bijective on points, (toric) fixes `val_v` everywhere.

**The same pattern elsewhere.** I searched the README and the plan for other "every group … is `0`" and
zero-family claims:
- 2.7 Checks (README) and the plan test at 2.7: both say `G_E = GM`. Correct.
- Layer 2 Examples: `G_E = GM`, `val_v = ord`. Correct.
- 3.9 Examples, "the zero package: `F = 0`, all groups `0`": every group there is a variable of the
  package and is set to `0`. Correct.
- The Checks of the planned Néron Layer 6 addition, "for `A = 0`, every group is `0`": `G = M = 0`, so
  `H¹(U, G)`, `A(K)`, `Φ_v` and `Ш` all vanish. Correct.

No other occurrence needed a change.

## Adversarial pass (changed statement)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.26 zero family, groups of 2.6 | `A = D = 0`, any `p` | `A(𝕋_p) = Hom(𝕋_p, 𝕋_p)` over `𝕋_p` is one point, so `0`; `A_η(K) = (Spec K)(K)`, one point, so `0`; the same for `D` | zero | kept in the new clause |
| 1.26 zero family, `G_E` | `p = 2` and `p = 3`; `y = 0` (the only point of `D(𝕋_p)`) | `0 → GM → G_E → 0` gives `i_E` iso; `G_E(𝕋_p) ≅ 𝔽_p[T,T⁻¹]^× = {cT^i}`: for `p = 2` this is `T^ℤ ≅ ℤ`, for `p = 3` it is `{±1} × T^ℤ`; `T ≠ 1` in both | nonzero, so the old clause is false | clause replaced |
| 1.26 zero family, calibration | `e = cT^i`, `h = 0` on `0 × 0` | (toric) forces `val_v(i_E w) = ord(w)` on all of `G_E(L_p^g)`; (add) holds because `ord` is additive; (frob) holds because `φ` acts on coefficients and fixes `u`, so `ord(φ a) = ord(a)`; (height): `ord(ι_0(cT^i)) + ord(ι_∞(cT^i)) = i + (−i) = 0 = h(0, 0)` | `val_v = ord` exists and is unique | added "only calibration" |
| 1.26 zero family, strips of 2.8 | `cond(c).geo_v` with `val_v = ord` | `{a ∈ (L_p^g)^× : ord a = 0} = k_p[[u]]^×`, which contains `1 + u ≠ 1` | nonzero (the review's instance) | covered by "row extensions are not `0`" |
| agreement with 2.7 Check / Layer 2 Examples | the same family | 2.7: `G_E = GM`, sum of orders `i − i = 0`; Examples: `val_v = ord` | consistent | — |

## Checks

Plan validation (`validate_plan`, the worker's interpreter): `[]`. `design_summary`: "design of
FunctionFieldLeadingTermsPartII: 4 layers, 25 targets, 43 tests, 2 gaps (2 for suppliers)". Neither the
test count nor the gaps changed: one test's text was edited.

Dependency check, output exactly:

```text
candidate: FunctionFieldLeadingTermsPartII is not in the merge order yet; checked as if placed after CrystalsAndSyntomicWindows (the intake inserts it when its design is accepted)
depcheck: 178 roadmaps, 1066 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. The totals differ from the review's (179 roadmaps, 1076 edges)
because the content checkout differs. This round changed no `*Needs:*` line and no Dependencies
paragraph.

Section check: 76 findings, all `UNRESOLVED: … : no roadmap has that name`. There is no CYCLE, HELD,
NO-NEEDS or UNSECTIONED line. Final lines:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 76 finding(s) against e90604222bc3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The 76 lines name the same nine board-only family suppliers as last round, with these counts:

| supplier | UNRESOLVED lines |
|---|---|
| AbelianDualityAndLifting | 6 |
| AbelianDualityOnTori | 11 |
| AbelianDualityOnToriPartII | 1 |
| CrystalsAndSyntomicWindows | 3 |
| CrystalsAndSyntomicWindowsPartVI | 12 |
| CrystalsAndSyntomicWindowsPartVII | 19 |
| FunctionFieldLeadingTerms | 7 |
| NeronModelsAndHeights | 14 |
| NeronModelsAndHeightsPartII | 3 |

Each is a design on the board and not yet a roadmap on main, which the review also recorded. The edit
adds three lines after README line 458, so later line numbers move by 3. No citation changed.

`Suggested.lean`: none at the design stage. Nothing was elaborated.

## For the maintainer

- No name, id or citation changed.
- The review's verification of the earlier F01, F02 and C01 stands.
- The row "all Layer 2 groups `0`" in the previous round's adversarial table (report `~2`) was the source of
  this error. It is superseded by the rows above.

## Beyond the filed text

The change touches only a Check of 1.26 (families over the torus window), a section added beyond the
filed text in the previous round. The Check now also records the groups of sections and rational points
of the zero family, the isomorphism `i_E` and the uniqueness of its calibration.

## Filed text

none touched
