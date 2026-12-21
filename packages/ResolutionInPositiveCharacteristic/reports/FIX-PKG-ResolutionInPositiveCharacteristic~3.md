# FIX-PKG-ResolutionInPositiveCharacteristic~3

This round repairs the review REV-PKG-ResolutionInPositiveCharacteristic~2, which has one finding (F01), one small correction (C01) and no format notes. One file changed: `packages/ResolutionInPositiveCharacteristic/additions/stable-large-powers.md`, the last Check of the supplier addition IntegralClosureOfIdealsAndReductionsPartII §6.9. These files are unchanged: `README.md`, `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json`, the other seven units and `design/plan.json`.

## F01 (P2) — applied

Old: "For `𝔦 = (x, y)` the charts are polynomial rings and every power is integrally closed."

New:
- the charts at `x` and `y` are the polynomial rings `k[x, y/x]` and `k[x/y, y]`;
- any other chart is the ring of the open set of the blow-up where `g` generates the pulled-back ideal, so it is the intersection inside `k(x, y)` of those two charts with `g/x` and `g/y` inverted;
- such a chart is integrally closed but need not be a polynomial ring (at `x²` it is `k[x, x⁻¹, y]`), so (b) applies.

**Verified.** The reviewer's computation is right:
- `A[𝔦/x²] = A[1/x, y/x²] = k[x, x⁻¹, y]`, because `y = (y/x²)·x²` and `y/x² = y·x⁻²`.
- Its unit group contains `x`, but a polynomial `k`-algebra has only the units `k×`. So the old sentence was false for the chart at `x²`.
- The same holds at `xy`: there the chart is `k[x^±, y^±]`.

**Why the extra clause.** The reviewer's wording names only the two standard charts. Hypothesis (b) of §6.9, however, is about every chart `A[𝔦/g]` with `g ∈ 𝔦` nonzero. The added clause shows that every chart satisfies it, so the Check really tests (b).

**Proof of the clause.**
- Let `R = A[𝔦t]` be the Rees algebra. Its degree-zero part of `R[(gt)⁻¹]` is `⋃_m 𝔦^m/g^m = A[𝔦/g]`, so `A[𝔦/g]` is the ring of the affine open `D₊(gt)` of `Proj R`.
- `D₊(xt)` and `D₊(yt)` cover `Proj R`. Their intersections with `D₊(gt)` have rings `k[x, y/x][x/g]` and `k[x/y, y][y/g]`; note that `g/x ∈ k[x, y/x]` because `g ∈ 𝔦`.
- The scheme is integral, so `A[𝔦/g]` is the intersection of these two rings in `k(x, y)`. Each is a localisation of a polynomial ring with fraction field `k(x, y)`, so the intersection is integrally closed.

**Same pattern elsewhere.** I grepped the README, `Suggested.lean` and all eight units for "polynomial ring" and "charts are". The other chart claims are correct as they stand:
- README 3.3 Check: on the cusp, `A[a/t²] = k[t]` and `A[a/t³] = k[t, t⁻¹]`, which is correctly not called a polynomial ring.
- README 5.3 route and multi-Rees §6.8(b): `R[g_j t_j]` is a polynomial ring over `R` after each module becomes principal, which is the statement of (b) there.
- Blow-up-points §2.6 Checks: only the charts at `x`, `y` and `x²` (for `M²`) are named, and each value is right. For example, `k[x, y, y/x, y²/x²] = k[x, y/x]`.
- README 5.6 step 2 argues that every chart is normal through its localisations, not through polynomial rings.

## Checks

**Elaboration.** `lake env lean packages/ResolutionInPositiveCharacteristic/Suggested.lean`, run from the pinned content checkout, exited 0. It gave 12 warnings, all `declaration uses sorry`, and no targeted build was needed. The file did not change in this round, so the `#check @name` pass of the previous round still holds: 35 declarations, no section binder lost.

**Dependency check** (`gate --depcheck … --movable`):

```text
depcheck: 66 roadmaps, 234 edges, 0 problem(s)
```

**Section check** (`gate --sections`):

```text
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No gate failures were listed for this round.

## Adversarial pass (the changed Check)

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| chart at `x` is `k[x, y/x]` | `A[x/x, y/x]` | `= A[y/x] = k[x, y/x]`, since `y = x·(y/x)` | polynomial | F01 |
| chart at `x²` | `A[x/x², y/x²]` | `= k[x, x⁻¹, y]`; units `k×·x^ℤ` ≠ `k×` | not polynomial, normal | F01 |
| intersection clause at `g = x²` | `k[x, y/x][x/x²]` and `k[x/y, y][y/x²]`, with `u = x/y` | first `= k[x^±, y]`; second `= k[u^±, y^±] = k[x^±, y^±]`; intersection `k[x^±, y]` | equals the chart | none |
| intersection clause at `g = x` | `k[x, v]`, `v = y/x`; `k[u, y][y/x] = k[v^±, x]` | intersection `k[x, v]` | equals the chart at `x` | none |
| intersection clause at `g = xy` | `A[1/y, 1/x]`; the two localisations | all three are `k[x^±, y^±]` | equal | none |
| intersection clause at `g = x + y` | `s = x + y`, `a = x/s` | the chart is `k[s, a]`: polynomial, normal | consistent with "need not be" | none |
| powers of `(x, y)` integrally closed | `(x, y)^d` | monomials `x^a y^b` with `a + b ≥ d`, the whole Newton region | closed for every `d ≥ 1` | none |
| (b) at this instance | `N` from (a); `d ≥ N` | conclusion `𝔦^d` integrally closed agrees with the row above | consistent | none |

## Small corrections

C01 (SchemeAndStackFoundations §0.32 is also used by an open revision's G-ring section) is correct and needs no edit here.
- On main (c1c913c), Layer 0 of SchemeAndStackFoundations ends at `### 0.31`, so `0.32` is the next free id and the one the unit must carry.
- The second of the two to merge renumbers its addition and its citations.

## Anything the maintainer should know

- **No names changed.** Neither `Suggested.lean` nor the README changed, so no name another roadmap cites has changed. The only change is a Check inside the unit added to IntegralClosureOfIdealsAndReductionsPartII §6.9.
- **The design copy still has the old sentence.** `design/plan.json` (the `detail` of the `stable-large-powers` gap entry) and `design/README.md` keep the old wording, as the record of the accepted design. This round may only add `gaps` entries to `plan.json` and may not edit `design/README.md`. The worker ports the corrected unit, `additions/stable-large-powers.md`.
- **Open revision.** SchemeAndStackFoundations revision #4629 also adds an id `0.32` (C01).

## Beyond the filed text

The extended Check on the charts of the blow-up of the plane at the origin: the clause that every chart is an intersection of localisations of the two standard charts, and the example at `x²`.

## Doubts about the filed text

None.

## Filed text

None touched.
