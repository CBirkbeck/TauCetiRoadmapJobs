Triage (claude) of REPORT-FirstOrderOptimization~2 at 5006ff2
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is the first item of the **Checks** list of §1.1
(Smooth functions, Layer 1) in `TauCetiRoadmap/FirstOrderOptimization/README.md` (line 96 at
`5006ff2`; the only commit touching the file since the one the reporter read is a pin bump, and
§1.1 reads the same):

> `f x = K/2 ‖x‖²`: both quadratic bounds are equalities, `‖∇f x‖² = 2K (f x − 0)`, and
> sufficient decrease is an equality.

"The two quadratic bounds" are named in the first bullet of §1.1, with the same `K`:

- upper: `f y ≤ f x + ⟪∇f x, y − x⟫ + K/2 ‖y − x‖²`;
- lower: `f x + ⟪∇f x, y − x⟫ − K/2 ‖y − x‖² ≤ f y`.

By the Conventions, `E` is a real Hilbert space, `K : ℝ≥0`, and `∇f` is Mathlib's `gradient`.
Nothing restricts `K` to `0` or `E` to the zero space, so the check asserts both equalities
for every `K ≥ 0` and all `x`, `y`. There is no other reading of "both": the list's second
item ("`f` affine with `K = 0`: every bound is an equality") uses the same wording for the case
where it is true.

**Checked by hand.** Let `f x = K/2 ‖x‖²`, so `∇f x = K x`. Then

`f y − f x − ⟪∇f x, y − x⟫ = K/2 (‖y‖² − ‖x‖²) − K ⟪x, y⟫ + K ‖x‖² = K/2 ‖y − x‖²`.

- Upper bound: `f y = f x + ⟪∇f x, y − x⟫ + K/2 ‖y − x‖²`. Equality, as stated.
- Lower bound: `f y − (f x + ⟪∇f x, y − x⟫ − K/2 ‖y − x‖²) = K ‖y − x‖²`. This is `0` only when
  `K = 0` or `x = y`; for `K > 0` and `x ≠ y` the lower bound is strict. Concretely, `E = ℝ`,
  `K = 2`, `x = 0`, `y = 1`: `f y = 1`, and the lower bound's left side is `0 + 0 − 1 = −1`.
  So "both quadratic bounds are equalities" is false as written.
- Gradient bound with `m = 0`: `‖∇f x‖² = K² ‖x‖² = 2K · K/2 ‖x‖²`. Equality, as stated.
- Sufficient decrease: `f (x − η K x) = K/2 (1 − ηK)² ‖x‖²`, and
  `f x − η (1 − Kη/2) K² ‖x‖² = K/2 ‖x‖² (1 − 2ηK + η²K²)`. Equality for every `η`, as stated.
- The lower bound is attained by `g x = −K/2 ‖x‖²`: `∇g x = −K x` and
  `g y − g x − ⟪∇g x, y − x⟫ = −K/2 ‖y − x‖²`, so `g x + ⟪∇g x, y − x⟫ − K/2 ‖y − x‖² = g y`;
  and `g` is `K`-smooth in the sense of the Conventions, since the remainder has absolute value
  exactly `K/2 ‖y − x‖²`. (For `g` the upper bound is strict by the symmetric computation.)

So one of the four assertions of the check is false; the other three hold. The two bounds are
two-sided forms of one remainder estimate `|f y − f x − ⟪∇f x, y − x⟫| ≤ K/2 ‖y − x‖²`, and a
nonzero remainder cannot equal both `+K/2 ‖y − x‖²` and `−K/2 ‖y − x‖²`.

**Taken from the reporter, read as data.** The diff of TauCeti pull request #66702 adds, in
`TauCeti/Examples/Analysis/Optimization/LipschitzSmooth.lean`, unnamed examples for
`K/2 ‖z‖² + c`: the upper bound as an equality (every real `K`); the lower bound as a strict
inequality under `0 < K`, `x ≠ y`; the lower bound as an equality for `−K/2 ‖z‖² + c` together
with its `K`-smoothness (`K : ℝ≥0`); sufficient decrease as an equality; the gradient bound as
an equality at `m = c`. I read these statements in the diff; they agree with the hand
computation. The verdict rests on the computation, not on the diff.

`TauCetiRoadmap/FirstOrderOptimization/Suggested.lean` pins no statement about this check; the
targets of §1.1 (the two bounds as inequalities, sufficient decrease, the gradient bound) are
unaffected.

## Correction

Layer 1, §1.1 (Smooth functions), **Checks**, first item, in
`TauCetiRoadmap/FirstOrderOptimization/README.md`. The item is restated, not deleted:

- "`f x = K/2 ‖x‖²`: the quadratic upper bound is an equality, `‖∇f x‖² = 2K (f x − 0)`, and
  sufficient decrease is an equality. The lower bound has gap `K ‖y − x‖²`, so it is strict for
  `K > 0` and `x ≠ y`; it is an equality for the `K`-smooth function `x ↦ −K/2 ‖x‖²`."

The second item of the same list (affine `f` with `K = 0`: every bound is an equality) is
correct and stays as it is. `Suggested.lean` needs no change.
