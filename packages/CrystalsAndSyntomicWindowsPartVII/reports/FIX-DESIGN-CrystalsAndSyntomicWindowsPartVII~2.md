# FIX-DESIGN-CrystalsAndSyntomicWindowsPartVII~2

This round repairs the design of CrystalsAndSyntomicWindowsPartVII after the review
REV-DESIGN-CrystalsAndSyntomicWindowsPartVII. That review has seven findings (all P2), two small
corrections and one format note. Each claim was checked on the mathematics, and all ten hold. The files
edited are `packages/CrystalsAndSyntomicWindowsPartVII/design/README.md` and `design/plan.json`.
`sources.toml` is unchanged. No section id or layer changed.

## F01 (P2) — applied

1.1(a) Check: "`ι_0(T⁻¹)` is not in the image of `R[[X]]`" now holds "for `R` nonzero" (coefficient
`1 ≠ 0` in degree −1); the zero ring is noted as saying nothing. 1.1(f) Check: now "`k` a nonzero
ring"; over the zero ring every gap, 0 included, holds. Plan tests `iota_infty_toLaur_infty` and
`Ga_grid_gap_one` follow. Theorems unchanged.

## F02 (P2) — applied

2.3 Check "…`disk_(ar_v)(γ, j)`, which is not `0`" now reads: for `A` of positive relative dimension
(`I` nonempty, e.g. a constant elliptic family), `γ = slack_v`, `3γ < j`, 2.3(c) gives a disk point with
nonzero signal, which `x − φ^d(x) = 0` misses. For the zero family the map is onto, as noted. Plan test
`arithmetic_path_fails` follows.

## F03 (P2) — applied

3.5(b) Check: "at `n + 1 = 1` the statement would be false" → "The precision must drop by one: in
`W_1 = k̄`, `3·1 = 0` while `1 ≠ 0` … At `n + 1 = 1` the statement holds, its conclusion lying in
`W_0 = 0`." The plan test `correction_p3` follows.

## F04 (P2) — applied

3.5(b) route: "orders add under products" → "lower bounds for orders add under products (order `≥ m`
times order `≥ m′` has order `≥ m + m′`)". New Check and plan test `orders_superadditive`:
`(3 + u)² = 6u + u²` in `W_2((u))`, `p = 3`. Same pattern: "`δ` keeps orders" → "`δ` keeps lower bounds
for orders".

## F05 (P2) — applied

plan.json, targets 2.2.e and 2.8.a: `roadmap:NeronModelsAndHeights §1.1(a)` →
`roadmap:NeronModelsAndHeights (A3)`, as the README routes and contract have it. The same pattern:
the routes of 2.2(e) and 1.1(g) use AbelianDualityAndLifting Addition 8, which the plan left out.
`roadmap:AbelianDualityAndLifting Addition 8` is now a prerequisite of both.

## F06 (P2) — applied

3.7(d) Lang route: "correct by `w` with `w − α^d(w) = f^d(x) − x`" → take `d` with `β^d(y) = y`;
`f^d(x) − x ∈ A′ ∩ ker g` is `i(z)`, `z ∈ B′`; choose `w ∈ B′` with `w − α^d(w) = z`; replace `x` by
`x + i(w)`, fixed by `f^d` as `f^d(i(w)) = i(α^d(w))`. Statement unchanged.

## F07 (P2) — applied

2.2(a): "complete from `i`" is now `TauCeti.IsCompleteFiltration` of `n ↦ F(n + i)`, read as
`ℤ`-modules. The tail clause cites `comp_add_right`. (onto) cites `surjOn`, applied to `F(n+i)` and
`B ∩ G(n+i)`. The cofinal, map and extension lemmas stay targets. The graded-onto theorem leaves the
acceptance list. Needs, Dependencies, Scope, contracts and the plan follow; plan 2.2.a is now
`isCompleteFiltration_of_cofinal`.

## C01 (small correction) — applied

Downstream consumers: "(and 3.9, whose constant depends on no choice)" → "(and 3.9, which removes the
need for a distinguished choice of the slack, its constant depending on the pair chosen)".

## C02 (small correction) — applied

2.2(a) Check: "(onto) with `f = id` and `F = G` is the identity, and with `B = 0` the conclusion is
empty" → multiplication by `3` on `ℤ_3` with `F = G = 3ⁿℤ_3`. It is `0` on every graded piece, and
`1 ∈ G(0)` is not `3x`. Plan test `identity` → `times_three_not_graded_onto` (non-example).

## N01 (format note) — applied

Conventions, Numbering: "Filed `§N` is the section…" → "In the family's numbering of this part, `§N`
is the section…", and "are new" → "have no such counterpart". The same pattern in "Citations of other
roadmaps": "the ids their plans give to the filed sections (filed `§N(x)`…)" → "the ids of their
sections (`§N(x)` in the family's numbering…)".

## Checks

Dependency check (`gate --candidate`), after the edits:

```text
candidate: CrystalsAndSyntomicWindowsPartVII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1068 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The totals are the same as the review's.

Section check (`gate --sections`), after the edits:

```text
sections: 0 finding(s) against 9844615b46ec (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Plan validator (`design.validate_plan`): `[]`. Design summary: 3 layers, 31 tests (30 before; one test
added, one replaced), 1 gap (1 for suppliers). The gap entry `gap:congruence-filtration-smooth-group` is
unchanged.

`roadmaps resolve` on the README reports the same 8 leads as before this round. Each is a family
supplier that exists only on the board (CrystalsAndSyntomicWindows, its Parts III, IV and VI,
NeronModelsAndHeights, TransferToTheTorus, AbelianDualityAndLifting and its Part II). These citations
come from the filed text, so they stay. It reported no Lean name as missing. Names outside the roadmap
repository were not checked on this host, so I checked the new ones by hand at the pins:

- `TauCeti.IsCompleteFiltration`: TauCeti/LinearAlgebra/Submodule/CompleteFiltration.lean:104
- `TauCeti.IsCompleteFiltration.comp_add_right`: same file, :120
- `TauCeti.IsCompleteFiltration.surjOn`: same file, :174
- `AddSubgroup.toIntSubmodule`: Mathlib/Algebra/Module/Submodule/Lattice.lean:412
- `AddMonoidHom.toIntLinearMap`: Mathlib/Algebra/Module/LinearMap/Defs.lean:708

Elaboration: a design has no `Suggested.lean`, so no `#check @` pass was run.

## Pattern searches

- Negative Checks that silently assume a nonzero ring or a nonzero object. I grepped for "is not `0`",
  "which is not", "not onto", "is false", "would be false" and "not gap". Two other hits remain:
  1.1(b) (`k` a field) and 2.2(b) (`R = k[s,t]_(s,t)/(st)`, `k` a field). Both are over nonzero rings,
  so they are unchanged.
- The claims "orders add" and "keep(s) orders":
  - 3.5(b) has both, and both are repaired.
  - 3.4(b) "coordinate maps keep orders" is true under the README's predicate "has order `≥ j`". A
    coordinate of a vanishing coefficient vanishes. Unchanged.
  - 3.6(c) multiplies by `u^(h_i)`, which shifts orders exactly. Unchanged.
- Uses of 2.2(a) (onto) in 2.2(f), 2.3(d), 2.3(e), 2.8, 3.5(a), 3.5(b) and 3.7(c). They now rest on
  the cited `surjOn`. The clause keeps its id and its statement, so no citation changes.
- The Lang correction pattern (`w − α^d(w)`): 3.7(d) is the only occurrence.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) Check (end map) | `R = 𝔽_2`; `R = 0` | `ι_0(T⁻¹) = T⁻¹`, coefficient 1 in degree −1, not in `R[[X]]`; over `0`, `T⁻¹ = 0 = image of 0` | holds for `R ≠ 0` only | Check restricted (F01) |
| 1.1(f) Check (grid of `𝔾_a`, `e = u⁻¹`) | `k` a field; `k = 0`; `j = 0,1,2,3,4` | gap 0 needs `u⁰·1 = u·a`, `a = u⁻¹ ∉ O(k)`; cells `O, O, u²O, u⁴O, u⁵O`; `2j − 2 ≥ j + 1` iff `j ≥ 3`; over `0` all modules `0`, gap 0 holds | formula correct; "not gap 0" needs `k ≠ 0` | Check restricted (F01) |
| 2.3 Check (arithmetic Lang) | zero family; constant elliptic family over `𝔽_p`, `I` = one point, `γ = slack_v`, `j = 3γ + 1` | zero family: disk `0`, map `0 → 0` onto; elliptic: signal `z = 1 ∈ 𝔽_p` gives `x ∉ disk(j+1)`, so `x ≠ 0`; `x − φ^d x = 0 ≠ x` | false claim only for `I` nonempty | Check rewritten (F02) |
| 3.5(b) Correction Check | `p = 3`: `n = 1`, `n = 0` | `W_2`: `3r ∈ 9W` gives `r ∈ 3W`, reduction 0 in `W_1`; `n = 0`: target `W_0 = W/W = 0`; same precision: `3·1 = 0` in `W_1 = k̄`, `1 ≠ 0` | theorem holds at `n = 0` | Check corrected (F03) |
| 3.5(b) route: order bounds | `p = 3`, `W_2((u))`, `a = 3 + u` | `a² = 9 + 6u + u² = 6u + u²`, `6 ≢ 0 (mod 9)`; order `≥ 0` but not `≥ 1`, square has order `≥ 1 > 0 + 0`; bound `1 ≥ 0` | equality false, lower bound true | route corrected, Check added (F04) |
| 3.5(b) `δ` on bands | `δ_0(u^m) = m u^m`, `p ∣ m` | `δ_0(u³) = 3u³ = 0` in `W_1((u))` | exact order not kept; lower bound kept | wording "keeps lower bounds" |
| 3.7(d) (Lang) route | review's ℚ example (`i = 2·`, `f = α = 2·`, `g = 0`, `x = 1`, `d = 1`); shear on `ℤ²` unchanged | `f(x) − x = 1 = i(1/2)`; `w − 2w = 1/2` gives `w = −1/2`; `x + i(w) = 0`, `f(0) = 0`. The old equation gives `w = −1`, `x + w·2 = −1`, `f(−1) = −2 ≠ −1` | corrected route closes | route corrected (F06) |
| 3.7(d) (Lang) route, general | any `x ∈ A′`, `g(x) = y`, `β^d y = y` | `g(f^d x − x) = β^d y − y = 0`; `f^d(x + i w) − (x + i w) = i(z) + i(α^d w − w) = i(z) − i(z) = 0`; `g(i w) = 0` since `i(B′) ⊂ ker g` | holds | — |
| 2.2(a) "complete from `i`" = `IsCompleteFiltration (n ↦ F(n+i))` | `F(n) = 3ⁿℤ_3`, `i = 0, 2`; `F(n) = ℤ` constant on `ℤ`; `X = 0` | shift at `i = 2`: `9ℤ_3, 27ℤ_3, …`, complete; constant `ℤ`: not separated on both sides; `X = 0`: complete on both sides | equivalent (antitone ⟺ `F(n+1) ≤ F(n)` for `n ≥ i`; sequences reindexed by `n ↦ n + i`) | definition cited (F07) |
| 2.2(a) (onto) via `surjOn` | diagonal `f : ℤ_3 → ℤ_3²`, `B` = diagonal, `G(n) = (3ⁿℤ_3)²`; `B = Y` | on `B ∩ G(n)` the residual `(y, y) − f(y) = 0`, conclusion: `(y, y) = f(y)`; with `B = Y`, `(1, 0)` has no `x` with `(1, 0) − (x, x) ∈ G(1)` | relative form needed, derived from `surjOn` on `B ∩ G(n+i)` | cited (F07) |
| 2.2(a) graded hypothesis Check | `3·` on `ℤ_3`, `F = G = 3ⁿℤ_3` | `3ⁿ − 3x ∈ 3ⁿ + 3^(n+1)ℤ_3`, not in `G(n+1)`; `1 ≠ 3x` (valuation 0 vs ≥ 1) | hypothesis genuine | Check replaced (C02) |
| 2.2(a) tail clause | `i = 1`, `j = 4`, `d = 3` | `comp_add_right 3` on `n ↦ F(n+1)` gives `n ↦ F(n+4)` | equals "complete from 4" | cited (F07) |
| 3.9 consumer wording | gaps `γ = 1` vs `γ = 2`, least gap 1 | depth condition starts at `j = 4` vs `j = 7`; the constant `C ≥ 3·max γ_v + 1` depends on `γ` | "depends on no choice" was wrong | reworded (C01) |

## Ownership

- The pinned Tau Ceti owns the complete-filtration carrier, the tail shift and the graded-onto theorem
  (2.2(a)). This roadmap now cites them.
- I searched the roadmaps on main and at the open heads (`roadmaps grep`) for "IsCompleteFiltration"
  and for cofinality or extension lemmas of complete filtrations. Two roadmaps mention complete
  filtrations: DGAInfinity (a perturbation-lemma use) and TangentialBordism (a spectral-sequence
  remark). Neither states those lemmas, so the cofinal, map and extension lemmas stay targets here.
- No ownership changed otherwise.

## Notes for the maintainer

- Plan target 2.2.a is renamed from `exists_eq_of_isCompleteFrom` to `isCompleteFiltration_of_cofinal`.
  The onto theorem the old name described is now cited from Tau Ceti. The name appears only in the
  plan; no README text and no other roadmap cites it.
- No section id, layer or README-visible name that other roadmaps cite changed.
- The planned addition to NeronModelsAndSemistableAbelianVarieties and its `gaps` entry are unchanged.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1(a) Charts | 1.1(a) | same. Only its Check, which is beyond the filed text, is restricted to `R` nonzero (F01). |
| §1(f) Grids and cells | 1.1(f) | same. Only its Check is restricted to `k` nonzero (F01). |
| §2(a) Complete filtrations | 2.2(a) | partly cited: `TauCeti.IsCompleteFiltration` (the definition), `TauCeti.IsCompleteFiltration.comp_add_right` ("complete from `i` implies from every `j ≥ i`") and `TauCeti.IsCompleteFiltration.surjOn` ((onto)). (cofinal) between two filtrations, (map) and (extension): same. How the cited forms differ: Tau Ceti works with modules indexed from 0, read here as `ℤ`-modules shifted by `i`. `surjOn` needs only a separated target, has no subgroup `B`, and gives the filed (onto) when applied to `B ∩ G(n+i)`. Check replaced (C02). |
| §3(e) Lang on disks | 2.3(e) | same. Only its Check changed (F02). |
| §5(b) Estimates | 3.5(b) | statement same. Route: corrected: F04. The filed route says "orders add under products"; the roadmap now says "lower bounds for orders add under products". Checks corrected or added (F03, F04). |
| §7(d) Periodic subgroups | 3.7(d) | statement same. Route: corrected: F06. The filed route says "correct by w with w − a^d(w) = f^d(x) − x"; the roadmap now takes `i(z) = f^d(x) − x` with `z ∈ B′`, solves `w − α^d(w) = z` and replaces `x` by `x + i(w)`. |
| Conventions (numbering) | Conventions | reworded (N01); the correspondence of ids is the same. |

## Beyond the filed text

- 3.5(b): a Check that orders over `W_n` are only superadditive, with the plan test
  `orders_superadditive`.
- 2.2(a): the multiplication-by-3 Check.
- 2.2(a): the `ℤ`-module and index-shift dictionary to Tau Ceti, with the matching Mathlib and Tau Ceti
  supplier-contract entries.
- plan.json: AbelianDualityAndLifting Addition 8 as a prerequisite of 1.1.g and 2.2.e.

## Doubts about the filed text

- Two filed route sentences were false as written, and both are corrected:
  - §5(b): orders do not add over `W_n` (F04).
  - §7(d): the correction equation mixed the groups `Z` and `X` (F06).

  The statements and statuses of those sections are unaffected.

## Suspicious text

None. The review and the files read contain no instruction addressed to the reader.
