# Repair report: FIX-RT-ArithmeticTensorPrices~1

There were two red-team reviews: `RT-ArithmeticTensorPrices~1a` (needs changes: F01, C01–C04, N01–N02) and `RT-ArithmeticTensorPrices~1b` (accepted: C01–C03, N01–N02). Where the two overlap, a section names both items. Nothing is disputed.

## RT-ArithmeticTensorPrices~1a/F01 (P2) — applied

2.3 locator: "GlobalFields 3.3 states … without this constant" → strict form = last item of GlobalFields 4.2 (with D_K = |d_K|, an earlier item there); 3.3 has an unspecified constant; 2.3 adds equality and a Mathlib route. Scope paragraph, ownership list ("small scalars with the closed bound") and downstream line corrected likewise. Statement, route, *Needs:* unchanged.

## RT-ArithmeticTensorPrices~1a/C01 (small correction) — applied

`IsFlexiblePrice` gets the field `nonarchimedean : IsNonarchimedean v`, as in README 8.3, and 8.3's "Lean:" sentence says so. The hypothesis `hv` of `IsLocalPrice.apply_ofMatrix` now follows from `hF` and is dropped; its docstring is adjusted. Every theorem stays true: the trivial absolute value is nonarchimedean, and `hu` bounds u on ℤ.

## RT-ArithmeticTensorPrices~1a/C02, RT-ArithmeticTensorPrices~1b/C01 (small correction) — applied

`exists_isSample_cutPrice_self` is deleted from `Suggested.lean`. It is `exists_isSample_cutPrice` at `RingHom.id K` with u = pinned `AbsoluteValue.nonarchRpow` of `adicAbv`, using `nonarchRpow_apply`, `normAbs_inl` and `Real.rpow_mul`. README 12.1 keeps its sentence for A = K. The "Lean:" line of 12.1 and the module docstring now name one declaration.

## RT-ArithmeticTensorPrices~1a/C03 (small correction) — applied

`hN : 1 ≤ N` is dropped from `le_rank_of_add_add_eq_one`. At N = 0 both sides are 0, and q + b ≥ 1. So that README and Lean have equal generality, 3.3, the Summary bullet and the docstring change "N ≥ 1" → "N ≥ 0". 3.3(a) and (b) hold at N = 0 (pass below).

## RT-ArithmeticTensorPrices~1a/C04 (small correction) — applied

3.5(b): "agrees with I_N on the diagonal, lies in p^c·ℤ below it and has entries of absolute value at most p^(−c) above it" → "has the entry 1 at (i, i), a multiple of p^c at (i, j) for i > j, and an entry of absolute value at most p^(−c) at (i, j) for i < j".

## RT-ArithmeticTensorPrices~1a/N01, RT-ArithmeticTensorPrices~1b/N02 (format note) — applied

`IsPClose`, `IsDyadic` and `IsDyadicOfHeight` are moved, with their text unchanged, from under the Layer 4 comment to directly after `/-! ## Layer 3: Integral determinants under two errors -/`, before `le_rank_of_add_add_eq_one`. This follows the README order (3.1 before 3.3).

## RT-ArithmeticTensorPrices~1a/N02, RT-ArithmeticTensorPrices~1b/N01 (format note) — applied

1.1: "which is Tau Ceti `AddSubgroup.dense_iff_forall_dual_eq_zero`" → that theorem "read through the inner product", which is about real linear functionals with integer values on Γ; y ↦ ⟨y, ·⟩ identifies Γ* with them. The same pattern in 1.2 gets "read through the inner product as in 1.1".

## RT-ArithmeticTensorPrices~1b/C02 (small correction) — applied

11.3 *Needs:* "2.1, 10.2(c), 11.1, 11.2" → adds "SpectralPointsOfPlacedTensors 8.1 (V₁ is monotone, and its value on a triangle)". The Layer 11 Dependencies sentence for 11.3 names it too. The supplier contracts already listed 8.1 for 11.3.

## RT-ArithmeticTensorPrices~1b/C03 (small correction) — applied

1.5 locator: "ATG Section 16 (pp. 75–79)" → "ATG Section 16 (pp. 75–85) … (Section 16.3, p. 80)". The ATG `locator` in `sources.toml` is updated the same way.

## Evidence for the sections above

- **F01.** On main, the last item of `TauCetiRoadmap/GlobalFields/README.md` §4.2 says: every idele with |a| > (2/π)^(r₂)·D_K^(1/2) has x ∈ K^× with ‖x‖_v ≤ ‖a_v‖_v. An earlier item gives D_K = |d_K| for number fields. Take the idele with normalised value 2^(R_v·n_v·[K:ℚ]) at v; it exists exactly under 2.3's value-group and almost-all-zero hypotheses. Its norm is 2^([K:ℚ]·Σ n_v R_v), so the item is 2.3 with > in place of ≥.
- **Where the suggested repair is not copied.** The review says D_K = |d_K| is "the item before" the last one; in GlobalFields 4.2 the local-decomposition item stands between them. Also, GlobalFields 4.2 is not added to 2.3's *Needs:*. Steps 1–3 use Mathlib's strict bound for ideals, and requiring 4.2 would hold 2.3 back behind GlobalFields Layer 4 (Haar and self-dual measures). GlobalFields is on main, so the direction of supply is unchanged. 2.5 has no second owner: GlobalFields 3.3 gives strong approximation without radii.
- **C03.** At N = 0, with q ≥ 1, the left side is (q·0 − 0·log_p e)/(q + b) = 0, and the 0 × 0 matrix Z has rank 0.
- **C04.** ATG, the example after Theorem 6.1, p. 19 (ATG line 901), describes its matrix with the same three clauses in the same order. The new wording states the entries directly.
- **C03 (~1b), page numbers.** Section 17 begins on printed p. 85 (ATG line 4281). The trace is taken in Section 16.3 on p. 80 (ATG line 4044). The running heads agree with the page markers.
- **Question in ~1b.** The question about Ban93 "(2.2), p. 632" is not a finding. Ban93 is settled as uncertified, and the locator is unchanged.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 (locator) | GlobalFields 4.2 (last item; the D_K = \|d_K\| item) | yes (main; ids unchanged at the head of the meta pull request touching GlobalFields) | yes | names the owner of the strict form; not used by the route |
| 2.3 (locator), scope | GlobalFields 3.3 | yes (main) | n/a | neighbour, not used |
| 11.3 | SpectralPointsOfPlacedTensors 8.1 | yes (open head) | yes | V₁ monotone; triangle value, degenerate triangles included |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.3 against GlobalFields 4.2 | ℚ, R_2 = −3, R_∞ = 3.01; ℚ, R_∞ = 3; ℚ(i) | idele norm 2^0.01 > 1, x = ±8; at R_∞ = 3 the norm is 1, so 4.2 does not apply while 2.3 gives ±8; ℚ(i) constant (2/π)·4^(1/2) = 4/π ≈ 1.273 in both | 4.2 = strict 2.3 | F01 sentences |
| `le_rank_of_add_add_eq_one` without `hN` | N = 0; N = 1; worked I₂ | N = 0: 0 ≤ 0; N = 1: Z = 0 would need \|1 − p^q k\| < 1, impossible, so rank 1 ≥ q/(q + b); I₂: 0.639 ≤ 1 | true | hN dropped, N ≥ 0 |
| 3.3(b) at N = 0 | ε = 1/2 | ‖E‖_F² ≤ 0, bound (1 − ε²)·0·(…) = 0 ≤ R = 0 | true | none |
| `IsFlexiblePrice` with `nonarchimedean` | trivial v; \|·\|₃ on ℚ; usual \|·\| on ℚ | trivial: v(x + y) = 1 ≤ max = 1 when x + y ≠ 0; entry size for \|·\|₃ satisfies every law; usual \|·\| excluded, and on one site the laws fail anyway (ones₂ ≤ 1 gives F ≤ 0, 2 ≤ ones₂ gives F ≥ 1) | matches 8.3 | field added |
| `IsLocalPrice.apply_ofMatrix` without `hv` | diag(1, 3), v = \|·\|₃^0.7, W = 1; r = 0 | log₂(1 + 3^(−0.7)) = log₂ 1.4634 = 0.549; r = 0: F(0) = ⊥ = softMax of the empty family | true | hv dropped |
| `exists_isSample_cutPrice` (u nonarchimedean via `IsSample`) | ℚ, v = 3, e = 1, diag(1, 3) | u(n) = \|n\|₃ ≤ 1 on ℤ; P_u = log₂(4/3) = 0.415 ≤ H = 1 | true | none |
| 3.5(b) reworded | p = 2, c = 1, N = 3 | diagonal 1; (1,0) = 2 and (2,0) = 4, multiples of 2; (0,1) = 1/2 and (0,2) = 1/4 ≤ 1/2; outer product of (2^i) and (2^(−j)), rank 1 | true | wording |
| 1.1 Riesz clause | Γ = ℤ + √2ℤ ⊂ ℝ | t ↦ yt integral on Γ ⇔ y ∈ ℤ and √2y ∈ ℤ ⇔ y = 0, which is Γ* | true | wording |
| 1.5 locator | ATG pages 75, 80, 85 | running heads 75, 80, 85; §17 heading on p. 85 | true | pages |

## Checks run

- **Elaboration.** `lake env lean packages/ArithmeticTensorPrices/Suggested.lean`, run from the content checkout, gives no errors. It prints only 10 "declaration uses `sorry`" warnings, one per theorem. No `TauCeti.*` object file was missing.
- **Signatures.** I put `#check @name` for all 31 declarations, and for the new field `IsFlexiblePrice.nonarchimedean`, in one scratch copy and elaborated it once. Every type agrees with its README statement. The changes: `le_rank_of_add_add_eq_one` no longer has `1 ≤ N`, and `IsLocalPrice.apply_ofMatrix` no longer has `IsNonarchimedean v`, which now comes from `IsLocalPrice`. The definitions that drop a section instance (`pad`, `ofMatrix`, `archNorm`, `HasArchObstruction`, `cutWidth`) do not need it.
- **Dependency check.** Output:

```
depcheck: 38 roadmaps, 136 edges, 0 problem(s)
```

No UPWARD or CYCLE line.
- **Citation resolver** (`roadmaps resolve`): no cross-roadmap citation and no Lean name found nowhere.
- **Package gate, scratch run** (README, `Suggested.lean`, `metadata.toml`): every count is 0, `OK`.

## For the maintainer

- Ownership: GlobalFields (on main) owns the strict explicit adelic Minkowski bound, in §4.2. This roadmap keeps only the closed form, as 2.3. Nothing moved between roadmaps.
- Declarations changed in `Suggested.lean`: `exists_isSample_cutPrice_self` is removed; `IsFlexiblePrice` has a new first field; two hypotheses are dropped. Nothing else cites them: ArithmeticTensorPricesPartII is a target only.
- `additions.json` stays empty, and `design/plan.json` is unchanged.
- I could not run `roadmaps overlaps` on this board package. An open meta pull request touches GlobalFields; at its head §3.3 and §4.2 keep their ids and the cited item. Ownership against open pull requests was checked for the changed citations only (GlobalFields, SpectralPointsOfPlacedTensors).
