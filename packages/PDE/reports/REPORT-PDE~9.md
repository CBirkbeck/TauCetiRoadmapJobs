Triage (claude) of REPORT-PDE~9 at 9ca6df2
Verdict: confirmed

## Evidence

**The statement in place.** `TauCetiRoadmap/PDE/README.md`, Layer 5, §5.4 "De Giorgi–Nash–Moser
(E23)", first bullet after the *In Tau Ceti* paragraph (line 2458 on main; the same wording is at
line 2312 of the revision the reporter read, so the anchor is current). The section opens by
fixing its range, "in every dimension `n ≥ 1`", and repeats it for the pinned theorems and in the
*In Tau Ceti* paragraph. The ball statement is existential: there are `α ∈ (0, 1]` and `C`
depending only on `n` and `Λ/λ` such that every weak solution on `B(x₀, 2r)` has a representative
that is `α`-Hölder on `B(x₀, r)` with constant `C r^{−α} r^{−n/2}‖u‖_{L²(B(x₀,2r))}`. The bullet
then says that this exponent "tends to `0` as `Λ/λ → ∞`", with no restriction on `n`.

The bullet has two possible readings.

- *Some admissible choice of `α(n, Λ/λ)` tends to `0`.* This is empty: on a ball of radius `r`
  an `α`-Hölder bound with constant `C r^{−α}M` gives a `β`-Hölder bound with constant
  `2^{α−β} C r^{−β}M` for every `0 < β ≤ α`, since `|x − y|^α ≤ (2r)^{α−β}|x − y|^β`. So any
  admissible exponent can be replaced by a smaller one, and nothing is asserted.
- *Every admissible exponent is forced to `0`*, that is `sup{admissible α} → 0`. This is the
  reading the section itself takes: its third check concludes `α(2, Λ/λ) ≤ (λ/Λ)^{1/2}`, "the
  exponent genuinely degenerates with the ratio". It is the only reading with content, and it is
  what a formaliser has to prove.

Under the second reading the bullet is false at `n = 1`, and the section's own second check says
so (`n = 1`: "is Lipschitz, so `α = 1`"). The bullet and that check contradict each other within
§5.4.

**Checked by hand: `n = 1`, `α = 1` is admissible for every ratio, in the ball statement's own
form.** Let `u ∈ H¹(I)`, `I = (x₀ − 2r, x₀ + 2r)`, with `∫ a u' v' = 0` for all `v ∈ H¹₀(I)`,
where `a` is measurable and inverse-coercive with constants `λ, Λ`, which for a scalar means
`λ ≤ a ≤ Λ` almost everywhere. By the du Bois-Reymond lemma `a u' = c` almost everywhere for a
constant `c`; take `c ≥ 0`. Then `c/Λ ≤ u' ≤ c/λ`, so the continuous representative is Lipschitz
with constant `c/λ`. It is nondecreasing with slope at least `c/Λ`, so there is `z` in the closed
interval (the zero of `u`, or an endpoint if `u` has no zero) with `|u(x)| ≥ (c/Λ)|x − z|` on
`I`. Hence `‖u‖²_{L²(I)} ≥ (c/Λ)² min_z ∫_I |x − z|² dx = (c/Λ)² · 16r³/3`, the minimum being at
the midpoint. So `c ≤ (√3/4) Λ r^{−3/2}‖u‖_{L²(I)}` and

`|u(x) − u(y)| ≤ (√3/4)(Λ/λ) · r^{−1} · r^{−1/2}‖u‖_{L²(B(x₀,2r))} · |x − y|`.

This is the ball estimate with `α = 1` and `C = (√3/4) Λ/λ`, depending only on the ratio. So on
the line the largest admissible exponent is `1` for every `Λ/λ` and does not tend to `0`.

**Checked by hand: for `n ≥ 2` the bullet is true.** On `ℝ^m`, `m ≥ 2`, take
`a = x̂ ⊗ x̂ + κ(I − x̂ ⊗ x̂)` and `u = |x|^{μ−1}x₁ = r^μ ω₁` with `0 < μ ≤ 1`. Since `ω₁` is a
spherical harmonic of degree one, `Δ_S ω₁ = −(m − 1)ω₁`, and
`div(a∇u) = r^{1−m}∂_r(r^{m−1}∂_r u) + κ r^{−2}Δ_S u = [μ(μ + m − 2) − κ(m − 1)] r^{μ−2}ω₁`,
which vanishes exactly for `κ = μ(μ + m − 2)/(m − 1) ≤ 1`. The field is symmetric with
eigenvalues `κ` and `1`, so the ratio is `1/κ`. `|∇u| ≈ r^{μ−1}` is square integrable near `0`
because `2μ − 2 + m > 0`, and the flux through a sphere of radius `ε` is of order `ε^{μ+m−2} → 0`,
so `u` is a weak solution across the origin. `u(t e₁) = t^μ`, so `u` is not `α`-Hölder near `0`
for `α > μ`. Therefore every admissible exponent satisfies
`α(α + m − 2) ≤ (m − 1) λ/Λ`, in particular `α ≤ ((m − 1)λ/Λ)^{1/2} → 0`. For `m = 2` this is
`α ≤ (λ/Λ)^{1/2}`, agreeing with the half-disk check of §5.4.

**Read in the pinned Tau Ceti.** `TauCeti/Analysis/PDE/Regularity/DeGiorgiExponent.lean` is in
the pin. Its two theorems,
`TauCeti.PDE.mul_add_le_mul_div_of_forall_exists_holderOnWith` and
`TauCeti.PDE.mul_add_le_mul_div_of_forall_holderOnWith_preciseRepresentative`, are stated on
`EuclideanSpace ℝ (Fin (n + 2))` and conclude `α (α + n) ≤ (n + 1) (λ/Λ)` from the hypothesis
that `α` is admissible (for all measurable uniformly elliptic `a` and all weak solutions, the
precise representative is `α`-Hölder near the origin, respectively with the De Giorgi constant on
every `K` with `cthickening R K ⊆ Ω`). This is the bound computed above with `m = n + 2`, and it
makes no claim in dimension one. I read the statements and the proof outline (Meyers' solution for
`Λ · meyersCoefficient μ`); I did not re-elaborate the file.

**Taken from the reporter.** Only the pointer to the module and that the restriction was adopted
there. The linked pull request was not needed: the declarations are at the pin. The mathematics
above is my own check.

**Outside the report, for the person correcting.** `TauCetiRoadmap/PDE/PROGRESS.md` (line 333)
already describes the result as holding "in `ℝ^{n+2}`", so only the README bullet is out of step.
The parallel bullet of §5.2, "The Meyers exponent `ε(n, Λ/λ)` tends to `0` as `Λ/λ → ∞`", has the
same shape: on the line `−(au')' = F'` gives `u' = (c − F)/a`, in `Lᵖ_loc` whenever `F` is, for
every `p`, so the admissible range does not shrink there either. §5.2 does not state its range of
dimensions, and that bullet was not reported; it is noted so that the correction can treat both
together if §5.2 is meant to include `n = 1`.

## Correction

Layer 5, §5.4, `TauCetiRoadmap/PDE/README.md`, the first bullet after the *In Tau Ceti*
paragraph. Restate it so that it says what is forced and where:

- The exponent `α` and the constant depend only on `n` and `Λ/λ`. In every dimension `n ≥ 2` the
  exponent necessarily degenerates: every exponent for which the ball statement holds for all
  coefficient fields of ratio `Λ/λ` satisfies `α(α + n − 2) ≤ (n − 1) λ/Λ`, so the largest
  admissible exponent tends to `0` as `Λ/λ → ∞` (in the plane `α ≤ (λ/Λ)^{1/2}`); the witness is
  Meyers' radial field with solution `|x|^{μ−1}x₁`, pinned as
  `TauCeti.PDE.mul_add_le_mul_div_of_forall_exists_holderOnWith` and
  `TauCeti.PDE.mul_add_le_mul_div_of_forall_holderOnWith_preciseRepresentative`. For `n = 1`
  there is no degeneration: `α = 1` is admissible for every ratio, with constant a multiple of
  `Λ/λ` (the `n = 1` check below).

Nothing else in §5.4 changes: the theorem, the `n ≥ 1` range of the pinned Hölder and Harnack
statements, and the three checks stand; the `n = 1` and half-disk checks are then consistent with
the bullet instead of contradicting it. `TauCetiRoadmap/PDE/Suggested.lean` pins no statement
about the exponent's limit and needs no change.
