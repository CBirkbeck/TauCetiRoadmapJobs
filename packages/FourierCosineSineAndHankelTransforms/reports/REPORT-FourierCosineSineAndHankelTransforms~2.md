Triage (claude) of REPORT-FourierCosineSineAndHankelTransforms~2 at 12463c7
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/FourierCosineSineAndHankelTransforms/README.md`,
Layer 5, section 5.1, item **The normalized Bessel function** (`besselJNormalized`):
`𝔧_ν(z) = Γ(ν + 1) ₀𝐅₁(; ν + 1; −z²/4)` is entire in `z` and is "equal to
`Γ(ν + 1) (2/z)^ν J_ν(z)` for `z ≠ 0`". The anchor is present on main, word for word. The variable
`z` is complex here: the item says "entire in `z`", the pinned definition in
`TauCetiRoadmap/FourierCosineSineAndHankelTransforms/Suggested.lean` is
`besselJNormalized (ν z : ℂ)`, and the only restriction stated is `z ≠ 0`. The layer's standing
hypothesis is on the order only ("Throughout, `ν > −1/2` is real"). The Conventions fix the reading
of the symbols: `Complex.besselJ ν z` is Mathlib's `J_ν(z)`, "the principal branch", and powers are
principal; they say that "on `(0, ∞)` all powers are principal", which describes positive bases and
does not restrict the `z` of 5.1 to `(0, ∞)`. So the roadmap asserts the identity for every
non-zero complex `z`, with principal powers.

**Declarations read in the pins.**

- Pinned Mathlib, `Mathlib/Analysis/SpecialFunctions/Bessel.lean`:
  `besselJ a x = (x / 2) ^ a * regularizedHGFun 0 {a + 1} (-(x / 2) ^ 2)` (the local notation
  `F₀₁(a + 1)` is `regularizedHGFun 0 {a + 1}`), with Mathlib's principal `cpow`.
- `Suggested.lean`:
  `besselJNormalized ν z = Gamma (ν + 1) * regularizedHGFun 0 {ν + 1} (-(z / 2) ^ 2)`.

Hence, for all complex `ν`, `z`: `Γ(ν + 1) J_ν(z) = (z/2)^ν · 𝔧_ν(z)`, and the roadmap's right side
is `Γ(ν + 1) (2/z)^ν J_ν(z) = (2/z)^ν (z/2)^ν · 𝔧_ν(z)`. The statement is true exactly where
`(2/z)^ν (z/2)^ν = 1` or `𝔧_ν(z) = 0`.

**The factor, computed by hand.** Put `w = z/2 ≠ 0`. With the principal logarithm,
`log(1/w) = −log w` when `arg w ≠ π`, so `(1/w)^ν w^ν = 1` (this is Mathlib's `Complex.inv_cpow`,
whose hypothesis is `x.arg ≠ π`). When `w` is a negative real, `arg w = arg(1/w) = π`, so
`(1/w)^ν w^ν = e^{ν(−log|w| + iπ)} e^{ν(log|w| + iπ)} = e^{2πiν}`. So on the negative real axis the
roadmap's right side is `e^{2πiν} 𝔧_ν(z)`, which differs from `𝔧_ν(z)` unless `ν` is an integer or
`𝔧_ν(z) = 0`.

**Counterexample, checked by hand.** `ν = 1/2` (inside the layer's range `ν > −1/2`), `z = −1`:
`(2/z)^ν = (−2)^{1/2} = i√2`, `(z/2)^ν = (−1/2)^{1/2} = i/√2`, product `−1`. And
`𝔧_{1/2}(z) = sin z / z` (from the series: `Γ(3/2) Σ (−z²/4)^n / (n! Γ(n + 3/2))`), so
`𝔧_{1/2}(−1) = sin 1 ≠ 0`. The roadmap's right side is `−sin 1`, the left side is `sin 1`. This
agrees with the reporter's computation, which I redid rather than took over.

**The failure is inside the roadmap's own use.** `hankelTransformNormalized ν f k` integrates
`besselJNormalized ν (k * r)` for every real `k`, and the product formula 5.2 is stated for every
real `t`; so negative real arguments occur. There the function `𝔧_ν` itself is fine (it is even);
only the displayed relation to `J_ν` is wrong.

**The correction is true.** For `z ≠ 0`, `(z/2)^ν ≠ 0` and `(z/2)^{−ν} = ((z/2)^ν)^{−1}` for the
principal power with no condition on the argument (`Complex.cpow_neg`), so
`Γ(ν + 1) (z/2)^{−ν} J_ν(z) = (z/2)^{−ν} (z/2)^ν 𝔧_ν(z) = 𝔧_ν(z)` for all complex `ν` and all
`z ≠ 0`. The declaration named by the report, read as data in the linked pull request
(`TauCeti/Analysis/SpecialFunctions/Bessel/J/Normalized.lean`), states exactly this:
`besselJNormalized ν z = Gamma (ν + 1) * (z / 2) ^ (-ν) * besselJ ν z` for `z ≠ 0`, with no
hypothesis on `ν`; beside it `cpow_mul_besselJNormalized` states
`(z / 2) ^ ν * besselJNormalized ν z = Gamma (ν + 1) * besselJ ν z` for all `ν`, `z`.

**Scope of the defect.** The pinned definition `besselJNormalized` and every pinned theorem of
Layer 5 are unaffected: none of them uses the relation to `J_ν`. The docstring of the pinned
`besselJNormalized` in `Suggested.lean` repeats the wrong phrase ("equal to
`Γ(ν+1) (2/z)^ν J_ν(z)` for `z ≠ 0` and to `1` at `z = 0` when `Γ(ν+1) ≠ 0`"); there `ν` is an
arbitrary complex number, so the same failure occurs. The qualifier "when `Γ(ν+1) ≠ 0`" in that
docstring is needed only for the value `1` at `z = 0`; the corrected relation to `J_ν` holds for
all `ν` (both sides vanish when `ν + 1` is a pole of `Γ`, where Mathlib's `Gamma` is `0`).

## Correction

Two places, same change; nothing is deleted and no Lean statement changes.

- `TauCetiRoadmap/FourierCosineSineAndHankelTransforms/README.md`, Layer 5, section 5.1, item
  **The normalized Bessel function**: replace the relation to `J_ν` by
  "equal to `Γ(ν + 1) (z/2)^{−ν} J_ν(z)` for `z ≠ 0`, with the principal power, and to `1` at
  `z = 0`". If the familiar form is wanted as well, it may be added with its domain: it equals
  `Γ(ν + 1) (2/z)^ν J_ν(z)` when `z` is not a negative real (in particular for `z > 0`); on the
  negative real axis that expression is `e^{2πiν} 𝔧_ν(z)`.
- `TauCetiRoadmap/FourierCosineSineAndHankelTransforms/Suggested.lean`, Layer 5, docstring of
  `besselJNormalized`: the same replacement, "equal to `Γ(ν+1) (z/2)^{−ν} J_ν(z)` for `z ≠ 0`
  (principal power), and to `1` at `z = 0` when `Γ(ν+1) ≠ 0`". The definition itself stays as it is.
