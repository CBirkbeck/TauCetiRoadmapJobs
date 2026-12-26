Triage (claude) of REPORT-FiniteVolumeSchemesAndHyperbolicSystems~1 at ba9855c
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/FiniteVolumeSchemesAndHyperbolicSystems/Suggested.lean`
(section `Barriers`, item 5.1, unchanged between `32130821b21a` and `ba9855c` in this declaration)
pins

    theorem isBigO_hhl_defect (hF : ContDiff ℝ 3 F) (hcons : IsConsistentFlux F f) {u : ℝ → ℝ → ℝ}
        (hu : ContDiff ℝ 3 (Function.uncurry u))
        (hsol : ∀ t x, deriv (fun s => u s x) t + deriv f (u t x) * deriv (u t) x = 0) (t x : ℝ) : …

so `u` is `C³` on all of `ℝ × ℝ` and solves `∂ₜu + f'(u) ∂ₓu = 0` at every point of the plane,
negative times included. The README bullet **The defect** of §5.1 (Layer 5) says "a `C³` classical
solution" without a domain; the pin fixes the domain as the whole plane.

**The pin is true but its hypotheses leave almost nothing.** Checked by hand:

1. `f` is `C³`, because `f u = F (fun _ => u)` by `IsConsistentFlux` and `F` is `C³`. So
   `a := f' ∘ u` is `C¹` on the plane, and the characteristic equation `X' = a(s, X)` has a unique
   local solution through every point.
2. Along a characteristic, `d/ds u(s, X(s)) = ∂ₜu + a ∂ₓu = 0`, so `u`, hence the speed `a`, is
   constant on it: the characteristic is a straight line, and it exists for all `s ∈ ℝ`.
3. Take the characteristics through `(0, x₀)` and `(0, x₁)`, `x₀ < x₁`, with speeds `c₀`, `c₁`. If
   `c₀ ≠ c₁` the two lines meet at time `s = (x₁ − x₀)/(c₀ − c₁)` (positive if `c₀ > c₁`, negative
   if `c₀ < c₁`), and by uniqueness at the meeting point they coincide, contradicting
   `x₀ ≠ x₁`. So `c₀ = c₁`: `f'(u)` is one constant `c` on the plane.
4. Hence `u(t, x) = u₀(x − ct)` with `f' ≡ c` on the interval `u₀(ℝ)`: the pin covers only
   travelling waves on an interval where the flux is affine, and constants. For Burgers' flux
   `f(u) = u²/2`, `f'(u) = u` constant forces `u` constant, where both sides of the expansion are
   trivially zero. For any flux with `f'' ≠ 0` the pin has no nonconstant instance.

The reporter's sketch (nondecreasing for `t > 0`, nonincreasing for `t < 0`) is the same argument;
I take nothing from it beyond what steps 1–4 prove.

**The roadmap's own check is outside the pin.** The first **Checks** bullet of Layer 5 in the
README uses Lax–Friedrichs on Burgers' equation with `u(t, x) = x/(1 + t)`. I verified
`∂ₜu + u ∂ₓu = −x/(1+t)² + x/(1+t)² = 0` for `t ≠ −1`; the function is unbounded near `t = −1`
for `x ≠ 0`, so `Function.uncurry u` is not continuous on the plane and `hu` fails; by step 4 no
other global `C³` solution agrees with it near a point. The check the roadmap offers for this
bullet is therefore not an instance of the pinned theorem.

**The statement only needs local hypotheses.** The conclusion is a `=O[𝓝 0]` statement in `Δx`
that samples `u` only at `(t + μΔx, x)` and `(t, x + (i − p − 1)Δx)`, and `F` only near the
constant state `u(t, x)`. The route of the README bullet (Taylor expansion to second order,
`∂ₜ²u = ∂ₓ(f'(u)² ∂ₓu)`, conservation form) uses the equation only in a neighbourhood of `(t, x)`.

**The replacement, read as data.** The declaration is newer than the pin (no hit for
`isBigO_hhl_defect` in the pinned Tau Ceti), so I read it in the merged commit `eeb11833` of
TauCeti pull request 20841, file
`TauCeti/NumericalAnalysis/ConservationLaws/LocalTruncationError.lean`:

    theorem isBigO_hhl_defect_of_contDiffAt {u : ℝ → ℝ → ℝ} {t x : ℝ}
        (hF : ContDiffAt ℝ 3 F fun _ ↦ u t x) (hcons : IsConsistentFlux F f)
        (hu : ContDiffAt ℝ 3 (Function.uncurry u) (t, x))
        (hsol : ∀ᶠ z in 𝓝 (t, x),
          deriv (fun s ↦ u s z.2) z.1 + deriv f (u z.1 z.2) * deriv (u z.1) z.2 = 0) : …

with the same conclusion as the pin, proved without `sorry` in that diff; the pinned
`isBigO_hhl_defect` is derived there in two lines from it (`hF.contDiffAt`, `hu.contDiffAt`,
`.of_forall`). So the local statement implies the pin and is strictly more general: it applies to
`x/(1 + t)` at every `(t, x)` with `t ≠ −1` (smooth there, equation holds on the open half-planes),
to solutions that exist only up to shock formation, and to fluxes that are `C³` only near the
diagonal. I did not re-elaborate the Tau Ceti proof; I rely on its statement and on the fact that
the commit is merged.

**Why this is `confirmed` and not a permitted choice.** The pin is not false, and the report's
kind `missing-hypothesis` fits loosely (hypotheses are too strong, not missing). But the global
hypotheses are not a convention: they exclude every nonconstant solution of a genuinely nonlinear
law, which is the case the Harten–Hyman–Lax defect expansion is about and the case the roadmap's
check exercises. The acceptance test as pinned accepts a theorem with no content for nonlinear
fluxes, against the principle that the roadmap states the general result.

## Correction

Layer 5, §5.1, bullet **The defect**, in
`TauCetiRoadmap/FiniteVolumeSchemesAndHyperbolicSystems/README.md` and its pin in
`TauCetiRoadmap/FiniteVolumeSchemesAndHyperbolicSystems/Suggested.lean`:

- **README.** Restate the bullet pointwise: for a numerical flux `F` consistent with `f` and of
  class `C³` at the constant state `u(t, x)`, and a function `u` that is `C³` at `(t, x)` and
  satisfies `∂ₜu + f'(u) ∂ₓu = 0` on a neighbourhood of `(t, x)`, the one-step defect at `(t, x)`
  is `−(Δx²/2) ∂ₓ(β(u) ∂ₓu) + O(Δx³)` as `Δx → 0`. Add one sentence that the hypotheses are local
  because a global `C³` solution on the plane has `f'(u)` constant (crossing characteristics), so
  that the statement must cover solutions defined on a time interval or up to shock formation.
  Locators, route and the *Needs* line are unchanged. The Burgers check `u(t, x) = x/(1 + t)`
  should say it is taken at points with `t ≠ −1` (for instance `t = 0`).
- **Suggested.lean.** Replace the three hypotheses of the 5.1 defect pin by the local ones:
  `hF : ContDiffAt ℝ 3 F fun _ => u t x`,
  `hu : ContDiffAt ℝ 3 (Function.uncurry u) (t, x)`,
  `hsol : ∀ᶠ z in 𝓝 (t, x), deriv (fun s => u s z.2) z.1 + deriv f (u z.1 z.2) * deriv (u z.1) z.2 = 0`,
  with `t x` implicit and the conclusion unchanged; update the docstring accordingly ("`C³` at the
  point, solving the equation near it"). Name it `isBigO_hhl_defect_of_contDiffAt`, matching the
  declaration now in Tau Ceti. The global form `isBigO_hhl_defect` is already proved in Tau Ceti
  as a corollary; it is not deleted: the README bullet may keep its name as the whole-plane
  corollary of the pointwise statement, while the pointwise statement becomes the pinned headline.

No other item of the roadmap changes: `hhlBeta_nonneg`, `affine_of_hhlBeta_eq_zero`, `schemeMap`
and `hhlBeta` do not mention the solution `u`.
