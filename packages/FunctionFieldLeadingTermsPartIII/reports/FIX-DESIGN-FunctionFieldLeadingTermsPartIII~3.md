# FIX-DESIGN-FunctionFieldLeadingTermsPartIII~3

This round repairs the design of FunctionFieldLeadingTermsPartIII after REV-DESIGN-FunctionFieldLeadingTermsPartIII~2.
That review had two findings, two small corrections and no format notes. All four were verified and applied.
Files changed: `packages/FunctionFieldLeadingTermsPartIII/design/README.md` and
`packages/FunctionFieldLeadingTermsPartIII/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

The finding is right: zero columns impose no condition. For `P = V = 0` every `e ∈ {0,1}^I` and every `u` satisfy
`0 = u·0·p^(e_j)`, so the old "only with" was false. Old Check (2.5): "fixes the blocks … only with `e = (0, 1)` …
`u = 1` would need `e = (0, −1)`". New Check: a nonzero `P_ij(k)` forces `p^(e_j) = P_ij(k)/(u·V_ij(k))`. Then
`P = id` on two singleton blocks gives the three computations, and `P = V = 0` is the negative control. Plan:
`columns_blocks` restated, new `columns_zero` (non-example).

## F02 (P2) — applied

The finding is right. At `M = 0` the window trace is `0`, so the discrepancy is `−p^d(1 − p^(−d)) = 1 − p^d`,
which has valuation `0`. At `m = 0, p = 2`, `L(2) = 0`, which has valuation `0` (Conventions). Old Examples
bullet after 2.8: "match at every window … valuation `−1 − m`". New bullet: matching for `M ≥ 1`, the valuation
for `m ≥ 1` (`p − 1 − p^m ≡ −1` mod `p`) with the witness `L(3) = 1/4`, and both boundaries kept as controls.
Plan test `match_constant` now says `M ≥ 1`.

## C01 (small correction) — applied

Mathlib `Matrix.eval_charpolyRev` evaluates only at `0`. Mathlib `LinearAlgebra/Matrix/Charpoly/Coeff.lean`
line 327 gives `eval 0 M.charpolyRev = 1`. The lemma needed is Tau Ceti
`Matrix.eval_charpolyRev_eq_det_one_sub_smul`, at `TauCeti/LinearAlgebra/Matrix/Charpoly/Reverse.lean` line 172
in `namespace Matrix`, with `[Fintype ι] [DecidableEq ι] [CommRing R]`. It states
`A.charpolyRev.eval t = (1 − t • A).det`. That name replaces the old one in:

- the 2.5(e) route;
- the 2.5 `*Needs:*` line, now "Tau Ceti `Matrix.eval_charpolyRev_eq_det_one_sub_smul`";
- the "Already in the library" paragraph of Scope;
- the contracts, removed from `### From Mathlib` and given a new bullet under `### From Tau Ceti`.

In the plan, the prerequisite of 2.5e changed from `mathlib:Matrix.eval_charpolyRev` to
`tauceti:Matrix.eval_charpolyRev_eq_det_one_sub_smul`. No other occurrence remains.

## C02 (small correction) — applied

`TauCeti.Dagger.weakCompletion` exists at the pin: `TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean` line
222, in `namespace TauCeti.Dagger`. The acceptance-test sentence of the Conventions now says that the weak
completion is that declaration. It gives the actual missing pieces for 2.6(c) and 2.8(b): the Laurent
coefficients and the Teichmüller evaluation on it (CrystalsAndSyntomicWindows §1.1, clauses (d), (e)).

Evidence that these are missing at the pin:

- Tau Ceti's extension property `TauCeti.Dagger.weakCompletion.lift` is stated only over the unit ball `K°` of a
  complete ultrametric field (`UniversalProperty.lean`, lines 60–110). `GW` is the weak completion over `ℤ`.
- No file under `TauCeti/RingTheory/Dagger/WeakCompletion` mentions `WittVector` or `LaurentPolynomial`.

The weak completion also gained a bullet under `### From Tau Ceti`. The list of sections that stay in the README
is unchanged.

## Checks run

**Dependency check** (`gate --candidate`):

```text
candidate: FunctionFieldLeadingTermsPartIII is not in the merge order yet; checked as if placed after AbelianDualityOnTori (the intake inserts it when its design is accepted)
depcheck: 161 roadmaps, 1045 edges, 0 problem(s)
```

There are no UPWARD, CYCLE or `moved:` lines.

**Section check** (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 9bc9937); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 64 finding(s) against 703fe0c9c547 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 64 lines read `UNRESOLVED: …README.md:<line>: <supplier> §<id>: no roadmap has that name`. There is no
CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The table below lists every line and id:

| Supplier | line:ids | Count |
| --- | --- | ---: |
| CrystalsAndSyntomicWindowsPartVI | 251:0.8; 286:0.8,1.1; 324:0.8,1.1; 693:2.3,3.6; 694:0.8; 752:3.6; 877:1.1; 974:1.1,3.6,3.7; 1037:3.7 | 14 |
| FunctionFieldLeadingTerms | 324:5.16; 469:1.1,3.10; 530:3.10; 616:1.1,1.2; 693:3.10; 751:1.3; 877:3.10; 972:1.3,1.5,3.10,5.16,5.20; 1039:1.3,2.25,2.7,4.23,5.20 | 19 |
| NeronModelsAndHeightsPartII | 381:3.3; 976:1.1,3.3 | 3 |
| CrystalsAndSyntomicWindows | 530:1.1; 616:1.1; 694:1.1; 751:1.1; 973:1.1 | 5 |
| AbelianDualityOnTori | 878:2.6; 975:2.6 | 2 |
| TransferToTheTorus | 971:1.1,1.2,1.3,1.4,1.5 | 5 |
| FunctionFieldLeadingTermsPartII | 972:3.9,4.13; 1038:3.12,4.21 | 4 |
| CrystalsAndSyntomicWindowsPartIV | 973:3.4; 1036:3.4 | 2 |
| CrystalsAndSyntomicWindowsPartV | 973:2.2; 1037:2.2 | 2 |
| CrystalsAndSyntomicWindowsPartVII | 974:1.1,3.7; 1038:3.7 | 3 |
| AbelianDualityAndLiftingPartII | 975:1.2,3.5; 1038:1.2,3.9 | 4 |
| CrystalsAndSyntomicWindowsPartIII | 1036:1.1 | 1 |

These are the review's 65 lines, shifted by the added lines. The one exception is NeronModelsAndHeights §3.4: that
roadmap now resolves against its open pull request. Every line names a family supplier that is a board design with
no content pull request. The review set these aside as the settled design-stage limitation of the earlier F01.
None comes from a line this round changed: the changed 2.5 *Needs:* line, now line 530, carries the same two
supplier citations as before.

**Plan validation.** `validate_plan(plan, "FunctionFieldLeadingTermsPartIII")` returns `[]`. `design_summary`
reports: "design of FunctionFieldLeadingTermsPartIII: 3 layers, 11 targets, 44 tests, 1 gap (1 for suppliers)".
The extra test is `columns_zero`.

**Citations.** `roadmaps resolve` lists the same 12 family-supplier leads as before and "Lean names found nowhere:
None". It did not check library names (no pinned packages on its host), so I checked both new Tau Ceti names at the
pin by file and line, as above.

**Lean.** There is no `Suggested.lean` at the design stage, so there was nothing to elaborate or `#check`.

## Adversarial pass on the changed text

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| 2.5 Check, nonzero column fixes `e_j` | `P_ij(k) ≠ 0` | `u·V_ij(k)·p^(e_j) ≠ 0`, so `u ≠ 0`, `V_ij(k) ≠ 0` and `p^(e_j) = P_ij(k)/(u·V_ij(k))`; `e ↦ p^e` is injective on `ℕ` | holds |
| 2.5 Check, `P = id`, `V = P·diag(1, p)`, `u = p⁻¹` | `p = 2` | `1 = ½·1·2^(e₁)` gives `e₁ = 1`; `1 = ½·2·2^(e₂)` gives `e₂ = 0`; `diag = (2, 1)` | `e = (1, 0)` |
| same with `V = P·diag(p, 1)` | `p = 2` | `1 = ½·2·2^(e₁)` gives `e₁ = 0`; `1 = ½·1·2^(e₂)` gives `e₂ = 1` | `e = (0, 1)` |
| same with `u = 1`, `V = P·diag(1, p)` | `p = 2, 3` | `1 = 2^(e₁)` gives `e₁ = 0`; `1 = p^(e₂+1) ≥ p` | no `e₂ ∈ ℕ` |
| 2.5 Check, zero control | `P = V = 0`, `e ∈ {0,1}²`, `u ∈ {½, 1}` | `0 = u·0·p^(e_j)` in all 8 cases | every `e` satisfies it |
| 2.8 Example, matching for `M ≥ 1` | `M = 1, 2`, `d = 1, 2` | window `{0}` or `{−1, 0, 1}`; `e_b ↦ e_(pb)`, only `b = 0` returns, so `tr(W^d) = 1`; `(p^d − 1) − p^d(1 − p^(−d)) = 0` | precision `n` for every `n` |
| 2.8 Example, `M = 0` | `p = 2, 3`, `d = 1, 2` | `tr = 0`; discrepancy `1 − p^d` is `−1, −3, −2, −8`, of `v_p = 0` | matches only at `n = 0` |
| 2.8 Example, `m ≥ 1` | `p = 2, m = 1, 2`; `p = 3, m = 1` | `L(3) = (−½)/(−2) = ¼`, `v = −2`; `L(5) = (−3/2)/(−4) = 3/8`, `v = −3`; `L(4) = (−1/3)/(−3) = 1/9`, `v = −2` | `−1 − m` holds |
| 2.8 Example, `m = 0` | `p = 2`; `p = 3` | `L(2) = 0/(−1) = 0`, `v = 0` (Conventions); `L(2) = (1/3)/(−1) = −1/3`, `v = −1` | needs `m ≥ 1` (or `p` odd), as stated |
| C01 lemma | `A = (2)`, `t = 3` over `ℤ` | `charpolyRev = 1 − 2X`, at `3` is `−5 = det(1 − 3·A)`; Mathlib's lemma gives only `1` at `0` | Tau Ceti name is the right one |
| C02 sentence | `GW` over `ℤ` | `weakCompletion π S` takes any commutative `O`; `lift` needs `O = K°` | weak completion present, evaluation absent |

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §5(e) | 2.5(e) route and the 2.5 `*Needs:*` line | reworded: the evaluation lemma cited for `det H` is now the Tau Ceti one (C01); the statement is unchanged |

The §5 Check (F01), the §8 Examples (F02) and the Conventions acceptance-test sentence (C02) are the design's own
text, not filed statements.

## Beyond the filed text

- A negative-control Check in 2.5: zero columns do not determine their weights.
- Boundary controls in the Layer 2 Examples: the empty window and `m = 0`, `p = 2`.
- Two entries under `### From Tau Ceti`: `Matrix.eval_charpolyRev_eq_det_one_sub_smul` and
  `TauCeti.Dagger.weakCompletion`.

## Notes for the maintainer

- No id, heading or name that another roadmap cites changed. The plan's targets and gaps are unchanged; it gained
  one test.
- Ownership: this round adds no construction. The two new contract entries are library declarations, checked at
  the Tau Ceti pin `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`.
- The 64 section-check lines remain the design-stage limitation of the board-only family suppliers. They should
  clear as those suppliers reach content pull requests.
