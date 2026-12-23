Triage (claude) of REPORT-FourierCosineSineAndHankelTransforms~1 at 1370df6
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/FourierCosineSineAndHankelTransforms/README.md`,
Layer 3, section 3.1, item **Recurrence** (prose): if the integrands of `H_{ν−1} f(k)` and
`H_{ν+1} f(k)` are integrable, then `H_{ν−1} f(k) + H_{ν+1} f(k) = (2ν/k) H_ν(r⁻¹ f)(k)`. The item
puts no condition on `k`. This is not an implicit convention of the layer: the neighbouring items
state their range of `k` themselves (**Derivative** and **The Bessel operator** say `k > 0`, 2.1
says "every `k > 0`"), and the Conventions define `hankelTransform ν f k` for every real `k`, as a
Bochner integral that is `0` when the integrand is not integrable. The item even discusses the
degenerate order `ν = 0` ("both sides are `0`") but not the degenerate frequency `k = 0`. The item is
identical at the commit the reporter read and on main (only `STATUS.md` and `PROGRESS.md` of the
folder changed in between).

**Counterexample, worked by hand.** Take `ν = 1`, `k = 0`, `f = 1_(0,1)`.

- Pinned Mathlib, `Mathlib/Analysis/SpecialFunctions/Bessel.lean`, `Complex.besselJ_zero`:
  `J a 0 = if a = 0 then 1 else 0`. So `J_0(0) = 1`, `J_1(0) = 0`, `J_2(0) = 0`.
- The integrand of `H_0 f(0)` is `r` on `(0, 1)` and `0` beyond, and that of `H_2 f(0)` is `0`: both
  are integrable, so the item's hypotheses hold.
- Left side: `H_0 f(0) + H_2 f(0) = ∫₀¹ r dr + 0 = 1/2`.
- Right side: the factor `2ν/k` is `2/0`, which is `0` in Lean, and in any case
  `H_1(r⁻¹ f)(0) = ∫₀¹ r⁻¹ J_1(0) r dr = 0`. So the right side is `0` in the formal reading and
  the undefined product `∞ · 0` in the ordinary one. In neither reading is it `1/2`.

The same failure occurs for every `f` with `∫₀^∞ f(r) r dr` absolutely convergent and non-zero (for
instance `f = e^{−r}`, left side `1`), always at `ν = 1`, `k = 0`; at `ν = −1`, `k = 0` likewise,
through `H_0 = H_{ν+1}`.

**Why `k ≠ 0` is the right and only missing condition.** The item's route is DLMF 10.6.1 under the
integral: `J_{ν−1}(z) + J_{ν+1}(z) = (2ν/z) J_ν(z)`, which needs `z = kr ≠ 0`. For `k ≠ 0` and
`r > 0` it gives, pointwise,
`f(r) J_{ν−1}(kr) r + f(r) J_{ν+1}(kr) r = (2ν/k) · (r⁻¹ f(r)) J_ν(kr) r`, and integrating the left
side as a sum of two integrable functions gives the identity. No integrability of the right-hand
integrand has to be assumed (for `ν ≠ 0` it follows; for `ν = 0` the right side is `0` whatever the
junk value). Negative `k` is covered: 10.6.1 holds on the principal branch for every `z ≠ 0`. I
checked this argument myself; it is also what the declaration in the linked pull request does, read
there as data: `TauCeti.hankelTransform_sub_one_add_hankelTransform_add_one` in
`TauCeti/Analysis/SpecialFunctions/Bessel/HankelTransform/Operational.lean` carries `hk : k ≠ 0`
and the two integrability hypotheses, with conclusion
`hankelTransform (ν - 1) f k + hankelTransform (ν + 1) f k = 2 * ν / k * hankelTransform ν (fun r ↦ f r / r) k`
(the declaration is newer than the pinned Tau Ceti; I read its statement and proof in the pull
request diff, and did not elaborate it).

**From the reporter.** The counterexample `ν = 1`, `k = 0`, `f = 1_(0,1)` is the reporter's; I
recomputed it above against the pinned `Complex.besselJ_zero`. Nothing else is taken on trust.

**Scope.** The item is prose, so `Suggested.lean` pins no statement for it and is unaffected. The
item's check (`ν = 0.6`, `k = 1.3`) is at `k ≠ 0` and stays valid. I did not open Sneddon
(5-2-3), p. 300, for this triage: the verdict rests on the counterexample and on the roadmap's own
convention that `hankelTransform ν f k` is defined for every real `k`, not on the source's range of
the transform variable.

## Correction

`TauCetiRoadmap/FourierCosineSineAndHankelTransforms/README.md`, Layer 3, section 3.1, item
**Recurrence** (prose): add the hypothesis `k ≠ 0`. The item should read, in substance:

- **Recurrence** (prose): for real `k ≠ 0`, if the integrands of `H_{ν−1} f(k)` and `H_{ν+1} f(k)`
  are integrable, then `H_{ν−1} f(k) + H_{ν+1} f(k) = (2ν/k) H_ν(r⁻¹ f)(k)` (Sneddon (5-2-3),
  p. 300, for `ν ≠ 0`), from DLMF 10.6.1 (SpecialFunctionsBessel §1.5) under the
  integral; at `ν = 0` both sides are `0`, since `J_{−1} = −J_1`. At `k = 0` the identity fails:
  for `ν = 1` and `f = 1_(0,1)` the left side is `1/2` while `J_1(0) = 0`.

The last sentence is optional; it could instead go into the section's **Checks** as a boundary check.
No other item changes: the scaling, derivative and order-one items of 3.1, the checks, and
`TauCetiRoadmap/FourierCosineSineAndHankelTransforms/Suggested.lean` stay as they are. The item is
completed in Tau Ceti with exactly this hypothesis, so the correction restates it and removes
nothing.
