Triage (claude) of REPORT-SpecialFunctionsRankOneSymmetricSpaces~2 at fd583c7
Verdict: confirmed

## Evidence

What the roadmap asserts. In `TauCetiRoadmap/SpecialFunctionsRankOneSymmetricSpaces/README.md`,
§2.1, the fourth "Prove" bullet reads: every `g ∈ G` is `k₁ a_t k₂` with `k₁, k₂ ∈ K` and
`t = d(o, g o) ≥ 0`. The bullet carries no restriction on `n`, and §2.1 states none. The
Conventions ("Real hyperbolic space") fix `ℍⁿ` for `n ≥ 1` and say "most theorems take `n ≥ 2`",
and the roadmap marks `n ≥ 2` or `n ≥ 1` on each statement where it matters (§2.2 polar
coordinates `n ≥ 1`, §5.2 parametrization `n ≥ 1`, §5.1 negative controls separating `n = 1` from
`n ≥ 2`). So the bullet, as written, is asserted for every `n ≥ 1`. The text is the same at main
(`fd583c7`) as the reporter quoted. `TauCetiRoadmap/SpecialFunctionsRankOneSymmetricSpaces/Suggested.lean`
pins no Cartan decomposition, so only the README is concerned.

What I checked myself.

1. The counterexample at `n = 1`, by hand. With the Conventions' definitions, `G = SO₀(1, 1)` is
   the set of real `2 × 2` matrices of determinant one that preserve `[x, y] = x₀ y₀ − x₁ y₁` and
   the upper sheet; these are exactly the boosts `a_t` (rows `(cosh t, sinh t)`, `(sinh t, cosh t)`),
   `t ∈ ℝ`, with `a_s a_t = a_{s+t}` and `a_t = a_s` only for `t = s`. `K` is the stabilizer of
   `o = (1, 0)`: `a_t o = (cosh t, sinh t) = o` forces `t = 0`, so `K = {1}` (consistent with
   `K ≅ SO(1)`). Take `g = a_{−1}`. Then `g o = (cosh 1, −sinh 1)` and
   `d(o, g o) = arcosh [o, g o] = arcosh (cosh 1) = 1`. The bullet would give
   `a_{−1} = k₁ a_1 k₂ = a_1`, which is false. So the bullet is false at `n = 1`: there `K A⁺ K`
   is only the half `{a_t | t ≥ 0}` of `G`.

2. The statement is true for `n ≥ 2`. Given `g`, write `g o = (cosh t, (sinh t) u)` with
   `t = d(o, g o) ≥ 0` and `u` a unit vector of `ℝⁿ` (any unit vector if `t = 0`). For `n ≥ 2`,
   `SO(n)` is transitive on `S^{n−1}`, so some `k₁ ∈ K` has `k₁ a_t o = g o`; then
   `k₂ = (k₁ a_t)⁻¹ g` fixes `o`, so `k₂ ∈ K` and `g = k₁ a_t k₂`. At `n = 1` the step that fails
   is transitivity: `SO(1)` is trivial and `S⁰ = {±1}`. Equivalently, for `n ≥ 2` the rotation
   `r = diag(1, −1, −1, 1, …, 1) ∈ K` satisfies `r a_t r⁻¹ = a_{−t}`, which has no analogue at
   `n = 1`. The roadmap itself records this in a check of §5.1 ("for `n ≥ 2` … `a_{−t} ∈ K a_t K`").

3. The form valid for all `n ≥ 1`: every `g` is `k₁ a_t k₂` with `t ∈ ℝ`, and for any such
   expression `d(o, g o) = d(o, k₁ a_t o) = d(o, a_t o) = arcosh (cosh t) = |t|`, since `k₂` and
   `k₁` fix `o` and `d` is `G`-invariant. At `n = 1` this is `g = a_t`; for `n ≥ 2` it follows
   from item 2.

4. The declarations named in the report, read in the diff of TauCeti pull request 64689 (file
   `TauCeti/Geometry/Hyperbolic/Hyperboloid/CartanDecomposition.lean`; newer than the pin, where
   no `exists_eq_mul_boost*` exists). Their statements match items 2 and 3:
   `exists_eq_mul_boost_hyperbolicDist_mul (n) (g : lorentzGroup (n + 1 + 1))` gives
   `g = k₁ * boost (n + 1) (hyperbolicDist (basePoint _) (orbitMap _ g)) * k₂` (dimension `≥ 2`);
   `exists_eq_mul_boost_mul (n) (g : lorentzGroup (n + 1))` gives `∃ t : ℝ, g = k₁ * boost n t * k₂`
   (dimension `≥ 1`); `hyperbolicDist_basePoint_orbitMap_mul_boost_mul` gives distance `|t|`.

5. Effect on the rest of the roadmap. No later statement needs the false case. The §2.1 proof
   route ("rotate `(x₁, …, xₙ)` onto the `x₁`-axis by `K`") is the `n ≥ 2` argument of item 2 and
   reaches only the positive half-axis at `n = 1`. §5.1's `G = K P` uses
   `k₁ a_t k₂ = (k₁ k₂)(k₂⁻¹ a_t k₂)`, which works with `t ∈ ℝ`, so it holds for `n ≥ 1` from the
   corrected form. §5.2's bi-`K`-invariance uses only `d(o, k₁ g k₂ o) = d(o, g o)`. The cited
   source locator (Vilenkin–Klimyk Vol. 2 §9.1.5 (13), the decomposition `KA'K`) I did not reopen;
   the verdict rests on items 1–3, not on the source.

Taken from the reporter and not re-verified: that the proofs in the pull request compile. I did
not elaborate them. (The pull request showed as open when I read it; the job issue records the
merge commit `7814caa`. This does not affect the verdict.)

## Correction

Layer 2, §2.1 of `TauCetiRoadmap/SpecialFunctionsRankOneSymmetricSpaces/README.md`, fourth "Prove"
bullet (the Cartan decomposition in coordinates). Restate it as two parts:

- for `n ≥ 1`, every `g ∈ G` is `k₁ a_t k₂` with `k₁, k₂ ∈ K` and `t ∈ ℝ`, and in any such
  expression `|t| = d(o, g o)`;
- for `n ≥ 2`, `t` can be taken nonnegative, that is `t = d(o, g o)`.

Add the reason in the same subsection: at `n = 1`, `K` is trivial and `G = {a_t | t ∈ ℝ}`, so
negative `t` are needed (`a_{−1}` has `d(o, a_{−1} o) = 1` but is not `a_1`); this also serves as a
negative control among the Checks of §2.1. The names
`exists_eq_mul_boost_mul`, `hyperbolicDist_basePoint_orbitMap_mul_boost_mul` and
`exists_eq_mul_boost_hyperbolicDist_mul` may be attached to the two parts.

In the same subsection's proof route, the sentence "rotate `(x₁, …, xₙ)` onto the `x₁`-axis by
`K`" should say that `K` moves `(x₁, …, xₙ)` onto the `x₁`-axis, and onto its nonnegative half
when `n ≥ 2`.

No other item changes: §5.1 (`G = K P`, through `k₁ a_t k₂ = (k₁ k₂)(k₂⁻¹ a_t k₂)`) and §5.2 use
only the `t ∈ ℝ` form and the identity `|t| = d(o, g o)`, and `Suggested.lean` pins none of this.
