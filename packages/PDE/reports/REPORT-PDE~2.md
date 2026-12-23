Triage (claude) of REPORT-PDE~2 at ec2ce9d
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/PDE/README.md`, Layer 2, §2.3 (Calderón–Zygmund
theory), defines a standard kernel with a single constant `A` serving both estimates:
`|K(x,y)| ≤ A/|x−y|ⁿ`, and
`|K(x,y) − K(x,y')| + |K(y,x) − K(y',x)| ≤ A|y−y'|^δ/|x−y|^{n+δ}` for `|y−y'| ≤ |x−y|/2`.
`TauCetiRoadmap/PDE/Suggested.lean` pins the same shape in `CalderonZygmundOperator`: one field
`bound` used in both `size` and `smooth`, the smoothness field bounding the sum of the two
differences under `dist y y' ≤ dist x y / 2`. The second item of §2.3's **Checks** then says that
the Hilbert transform on `ℝ`, kernel `1/(π(x−y))`, has `‖H‖_{L²→L²} = 1`, `A = 1/π`, `δ = 1`, and
is an instance. The anchor is still present at main (`ec2ce9d`), unchanged from the commit the
reporter read. Read with §2.3's own definition, the item asserts that the pair `A = 1/π`, `δ = 1`
satisfies both kernel estimates.

**Checked by hand: the smoothness estimate fails with `A = 1/π`.** With `K(x,y) = 1/(π(x−y))`,
`n = 1`:

- `|K(x,y) − K(x,y')| = |y−y'| / (π |x−y| |x−y'|)`, and `|K(y,x) − K(y',x)|` is the same number,
  so the left side of the smoothness estimate is `2|y−y'| / (π |x−y| |x−y'|)`.
- Counterexample: `x = 0`, `y = 2`, `y' = 1`. Then `|y−y'| = 1 = |x−y|/2`, so the triple is
  admissible. `K(0,2) = −1/(2π)`, `K(0,1) = −1/π`, `K(2,0) = 1/(2π)`, `K(1,0) = 1/π`; the left
  side is `1/(2π) + 1/(2π) = 1/π`. The right side with `A = 1/π`, `δ = 1` is
  `(1/π)·1/2² = 1/(4π)`. `1/π ≤ 1/(4π)` is false.
- Best constant for `δ = 1`: when `|y−y'| ≤ |x−y|/2`, `|x−y'| ≥ |x−y|/2`, so the left side is
  at most `4|y−y'|/(π|x−y|²)`, with equality when `y'` lies between `y` and `x` at distance
  `|x−y|/2` from `y` (the triple above). So the estimate holds exactly when `A ≥ 4/π`, and
  `4/π` also covers the size estimate (which alone needs only `1/π`).
- No other exponent rescues `A = 1/π`: at the same triple shape (`|y−y'| = |x−y|/2`, `y'`
  between) the left side is `2/(π|x−y|)` and the right side is `A·2^{−δ}/|x−y|`, so any `δ > 0`
  needs `A ≥ 2^{1+δ}/π > 2/π`.

The conclusion "it is an instance" is true; the constant given for it is not. `‖H‖_{L²→L²} = 1`,
`δ = 1`, and the rest of the item (`H 1_{[0,1]}`, sharpness of weak `(1,1)`) are unaffected.

**From the reporter (read as data).** The commit `705ee405d3c4` on `TauCetiProject/TauCeti`
(not an ancestor of the pinned Tau Ceti) adds to `TauCeti/Analysis/Fourier/RieszTransform/Hilbert.lean`
the statements `TauCeti.hasStandardKernel_rieszTransform_real_iff` (the kernel `v/(π(x−y))` is a
standard kernel with constant `C` and exponent `1` iff `4|v|/π ≤ C`) and
`TauCeti.isLeast_hasStandardKernel_rieszTransform_real` (least constant `4|v|/π`). Its
`HasStandardKernel` uses the strict condition `2|y−y'| < |x−y|`, the roadmap the non-strict one;
the least constant is `4/π` under either (attained in the non-strict case, a supremum in the
strict one). This agrees with the hand computation above; the verdict rests on that computation,
not on the commit.

## Correction

Layer 2, §2.3, **Checks**, second item, in `TauCetiRoadmap/PDE/README.md`: restate the constants
of the Hilbert transform. The item should say that `H` on `ℝ`, multiplier `−i sign ξ`, kernel
`1/(π(x−y))`, has `‖H‖_{L²→L²} = 1` and is an instance with `δ = 1` and `A = 4/π`, and that this
`A` is the least possible for `δ = 1`: the size estimate alone holds with `1/π`, but the
smoothness estimate bounds the sum of the differences in both variables, which equals
`2|y−y'|/(π|x−y||x−y'|)` and reaches `4|y−y'|/(π|x−y|²)` when `y'` lies between `y` and `x` with
`|y−y'| = |x−y|/2` (e.g. `x = 0`, `y = 2`, `y' = 1`: both sides equal `1/π`). The remainder of the
item (`H 1_{[0,1]}(x) = (1/π) log|x/(x−1)|`, not in `L¹`, sharpness of the weak `(1,1)` endpoint)
stays as written.

No change is needed to `TauCetiRoadmap/PDE/Suggested.lean`: the docstring of
`CalderonZygmundOperator` says only that the Hilbert transform is an instance, which is true, and
states no constant. The definition of a standard kernel in §2.3 and the structure's fields stay
as they are; a single constant for both estimates is the roadmap's convention, and the correction
is to the value quoted for the example, not to the definition.
