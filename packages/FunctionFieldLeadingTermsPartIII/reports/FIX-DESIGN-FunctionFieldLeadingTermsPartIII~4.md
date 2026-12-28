# FIX-DESIGN-FunctionFieldLeadingTermsPartIII~4

This round repairs the design of FunctionFieldLeadingTermsPartIII after REV-DESIGN-FunctionFieldLeadingTermsPartIII~3.
That review raised one finding (F01, P2; its summary also calls it R01), with no small corrections and no format
notes. The finding is right and was applied. Files changed: `packages/FunctionFieldLeadingTermsPartIII/design/README.md`
and `packages/FunctionFieldLeadingTermsPartIII/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

The finding is right. The definition of a Gauss bound and the theorems of 2.4(b) use precision, but the gloss
and the route applied the ordinary valuation, with `v(0) = 0`, to values and terms that can be zero.

Old gloss: "a lower bound `n` for the valuations of the values of `P` on the disc". New: every value on that disc has
precision `n`; equivalently, every nonzero value has valuation `≥ n`.

Old route: "`min_j(v(a_j) − j)`" and "`v(a_j x^j) ≥ n + j`". New: the minimum is taken over the support, every
integer is a bound of `P = 0`, and each term has precision `n + j` (precision `n` at points of precision `−1`).

Evidence:

- Mathlib `Padic.valuation_zero` (`Mathlib/NumberTheory/Padics/PadicNumbers.lean`, line 1062) gives `v(0) = 0`,
  as the Conventions say.
- `P = 4(X − 1)` at `p = 2` has bound `1`, and `P(1) = 0`. The old gloss asked for `0 ≥ 1`.
- For `P = 1`, the old unrestricted `v(a_j) − j` takes the values `0, −1, −2, …` and has no minimum.
- At `n = 0`, `x = 1`, `j = 1`, the old term inequality read `v(0) = 0 ≥ 1`.
- The source states it in precision form. OAI26lib, `DworkTrace/Poly.lean`: `Bound` asks for `Prec (n+j)` of each
  coefficient (OAI26lib file line 23). `exists_bound` bounds `valuation − j` over `P.support` only (lines 75–77).
  `eval` concludes `Prec n` of the value (lines 84–85).

As the review asked, the root example is kept as a negative-control Check, *Zero values*, at the head of the 2.4
Checks. That Check also records that the disc statement does not reverse. `Q = 4X² − 2X` at `p = 2` has every value
on `v(x) ≥ −1` of precision `1`, but its best Gauss bound is `0`. So the gloss is a consequence of the definition,
not a second definition. Plan: target `2.4b` gained the test `gauss_bound_zero_value` (non-example). Its
statement field already used precision and is unchanged.

Pattern. The same "lower bound for valuations" reading of a bound stood in two more places, and both were repaired.

- The Conventions bullet *Valuations and precision* said "Every bound of Layer 2 is a lower bound for valuations".
- The opening sentence of Layer 2 said "every bound is a lower bound for valuations".

Each now says the bound is a lower bound in the sense of precision (2.4(a)). It bounds the valuations of nonzero
elements from below, and `0` meets every bound. Every other `v(·)` in Layers 2 and 3 is applied to a quantity the
text has made nonzero:

- `y ≠ 0` and `x ≠ 0` in 2.4(a);
- `det A ≠ 0` in 2.4(e);
- `fred(V, M, u)(z) ≠ 0` in 2.5(e);
- `x ≠ 0` in 2.6(d);
- `num(x) ≠ 0` and `fred(V, N, 1)(x) ≠ 0` in the 2.8 steps;
- `D ≠ 0` and `a ≠ 0` in Layer 3.

## Checks run

**Dependency check** (`gate --candidate`):

```text
candidate: FunctionFieldLeadingTermsPartIII is not in the merge order yet; checked as if placed after AbelianDualityOnTori (the intake inserts it when its design is accepted)
depcheck: 157 roadmaps, 1034 edges, 0 problem(s)
```

There are no UPWARD, CYCLE or `moved:` lines.

**Section check** (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartIV (#9807 at c26df87); NeronModelsAndHeights (#9780 at f376c6a); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); CrystalsAndSyntomicWindowsPartIII (#9802 at bf267df)
sections: 61 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 61 lines read `UNRESOLVED: …README.md:<line>: <supplier> §<id>: no roadmap has that name`. There is no CYCLE,
HELD, NO-NEEDS or UNSECTIONED line. Every line and id:

| Supplier | line:ids | Count |
| --- | --- | ---: |
| CrystalsAndSyntomicWindowsPartVI | 252:0.8; 287:0.8,1.1; 325:0.8,1.1; 704:2.3,3.6; 705:0.8; 763:3.6; 888:1.1; 985:1.1,3.6,3.7; 1048:3.7 | 14 |
| FunctionFieldLeadingTerms | 325:5.16; 473:1.1,3.10; 541:3.10; 627:1.1,1.2; 704:3.10; 762:1.3; 888:3.10; 983:1.3,1.5,3.10,5.16,5.20; 1050:1.3,2.25,2.7,4.23,5.20 | 19 |
| NeronModelsAndHeightsPartII | 382:3.3; 987:1.1,3.3 | 3 |
| CrystalsAndSyntomicWindows | 541:1.1; 627:1.1; 705:1.1; 762:1.1; 984:1.1 | 5 |
| AbelianDualityOnTori | 889:2.6; 986:2.6 | 2 |
| TransferToTheTorus | 982:1.1,1.2,1.3,1.4,1.5 | 5 |
| FunctionFieldLeadingTermsPartII | 983:3.9,4.13; 1049:3.12,4.21 | 4 |
| CrystalsAndSyntomicWindowsPartV | 984:2.2; 1048:2.2 | 2 |
| CrystalsAndSyntomicWindowsPartVII | 985:1.1,3.7; 1049:3.7 | 3 |
| AbelianDualityAndLiftingPartII | 986:1.2,3.5; 1049:1.2,3.9 | 4 |

These are the review's 64 lines, moved down by the lines this round added (one in the Conventions, ten in 2.4),
less three. CrystalsAndSyntomicWindowsPartIV §3.4 (two lines) and CrystalsAndSyntomicWindowsPartIII §1.1 (one line)
now resolve against the open pull requests that add those roadmaps. Every remaining line names a family supplier
that has a board design but no content pull request yet. The review set these lines aside as the settled
design-stage limitation of the earlier F01.

One remaining line comes from a section this round changed: line 473, the 2.4 *Needs:* line (FunctionFieldLeadingTerms
§§1.1 and 3.10). Its two citations are as before. I opened both in that supplier's package README on its board
branch (table below).

**Supplier citations of the changed section.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.4 | FunctionFieldLeadingTerms §1.1 | yes, board package README (board-only, no content pull request) | yes | clause (b) states Newton's recurrence `(n + 1)·s_(n+1) = Σ_(i+j=n) gh_(i+1)(L)·s_j` over any commutative ring; with `gh_0 = 0` this is the form used in the 2.4(c) route |
| 2.4 | FunctionFieldLeadingTerms §3.10 | yes, board package README (board-only, no content pull request) | yes | inversion cost `A·B = B·A = ℓ^t·1` over `ℤ_ℓ`, used at `ℓ = p` in 2.4(e) |

**Plan validation.** `validate_plan(plan, "FunctionFieldLeadingTermsPartIII")` returns `[]`. `design_summary`
reports: "design of FunctionFieldLeadingTermsPartIII: 3 layers, 11 targets, 45 tests, 1 gap (1 for suppliers)".
The extra test is `gauss_bound_zero_value`.

**Lean.** There is no `Suggested.lean` at the design stage, so there was nothing to elaborate or `#check`.

## Adversarial pass on the changed text

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| 2.4(b) gloss: values on `v(x) ≥ −1` have precision `n` | `p = 2`, `P = 4(X − 1)`, `n = 1`; `x = 1, 1/2, 0` | `P(1) = 0` (precision 1, every precision); `P(1/2) = −2`, `v = 1 ≥ 1`; `P(0) = −4`, `v = 2 ≥ 1` | holds; old gloss gave `v(0) = 0 ≥ 1`, false |
| same | `P = X`, `n = −1`, `x = 1/p` | `P(x) = 1/p`, `v = −1 ≥ −1`; term `a_1 x` has precision `(−1 + 1) + (−1) = −1` | holds at the disc's edge |
| gloss does not reverse | `p = 2`, `Q = 4X² − 2X`; `x = 0, 1/2, 1, 3/2` | values `0, 0, 2, 6`, all of precision 1; `Q(y/2) = y(y − 1) ∈ 2ℤ_2` for `y ∈ ℤ_2`; bound 1 needs `v(−2) ≥ 2`, false; bound 0 holds | best bound 0 below value precision 1 |
| route: minimum over the support | `P = 1`, `X`, `4(X − 1)` at `p = 2`, `0` | `v(1) − 0 = 0`; `v(1) − 1 = −1`; `min(2 − 0, 2 − 1) = 1`; `P = 0` has empty support and every bound | 0, −1, 1, every integer, as 2.4(b) and the new Check say |
| old unrestricted minimum | `P = 1` | `v(a_j) − j = 0, −1, −2, …` (zero tail) | no minimum; repaired |
| route: term precision at `x` of precision 0 | `P = 1`, `n = 0`, `x = 1`, `j = 1` | `a_1 x = 0`, precision `n + j = 1` holds (zero); old `v(0) = 0 ≥ 1` false | repaired |
| Compatibility bullet on the new examples | `P = 4(X − 1)`, `Q = 4X² − 2X` at `p = 2` | Gauss norms `max(1/4, (1/4)·2) = 1/2 = 2^(−1)` and `max((1/2)·2, (1/4)·4) = 1 = 2^0` | best bounds 1 and 0, as the Check says |
| Conventions / Layer 2 opening: `0` meets every bound | `x = 0`, any `n`; `P = 0`, any `n` | precision is "`x = 0` or `v(x) ≥ n`"; every coefficient of `0` is `0` | holds |
| Check, "fails at every root" for `n > 0` | `n = 1`, root `x = 1` of `4(X − 1)`; `n = 0` | `v(0) = 0 < 1`; at `n ≤ 0`, `v(0) = 0 ≥ n` | hypothesis `n > 0` needed, and stated |

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §4(b) | 2.4(b) | corrected: F01. Filed: "(a lower bound n for the valuations of P on the disc v(x) ≥ −1, of radius p; …)". New: every value of `P` on that disc has precision `n`; equivalently, every nonzero value there has valuation at least `n`. The definition, the theorems and the examples `P = 1`, `X` are as filed. |
| Layer 2 opening ("all bounds are lower bounds for valuations") | Layer 2 opening sentence; Conventions, *Valuations and precision* | corrected: F01 (same pattern). New: every bound is a lower bound in the sense of precision, for the valuations of nonzero elements, and `0` meets every bound. |

## Beyond the filed text

- The 2.4 Check *Zero values*: the root example of the review as a negative control, and `4X² − 2X` showing that
  value precision on the disc does not give a Gauss bound.
- The plan test `gauss_bound_zero_value` that mirrors it.

## Notes for the maintainer

- No id, heading, Lean name or supplier citation changed. The plan's targets and gaps are unchanged; it gained one
  test.
- Ownership: this round adds no construction.
- The section check now resolves CrystalsAndSyntomicWindowsPartIII and CrystalsAndSyntomicWindowsPartIV against
  their open pull requests. The 61 remaining lines are the design-stage limitation of the board-only family
  suppliers.
