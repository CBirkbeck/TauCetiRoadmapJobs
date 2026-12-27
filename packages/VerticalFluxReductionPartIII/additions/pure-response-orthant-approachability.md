### 1.6 Approaching the nonpositive orthant with pure responses

Let `X` be finite and nonempty with `n = Fintype.card X`, `C` any type of responses (no
finiteness, no mixing), and `u : C → X → ℝ` with `|u c x| ≤ R` for all `c`, `x`. Prove:

- **approachability with pure responses** (`pureResponse_approach`): if every weight
  `w : X → ℝ` with `0 ≤ w` has a response `c` with `Σ_x w x · u c x ≤ 0`, then for every
  `K : ℕ` there are responses `c : Fin K → C` with `Σ_x ((Σ_k u (c k) x)⁺)² ≤ K n R²`;
- **histograms suffice** (`pureResponse_of_histogram`): for `M : ℕ` with `M ≥ 1`, if every
  `h : X → ℕ` with `Σ_x h x = M` has a response `c` with `Σ_x h x · u c x ≤ −n R`, then every
  weight `w ≥ 0` has a response `c` with `Σ_x w x · u c x ≤ 0`. The hypothesis `M ≥ 1` makes
  the scaling `μ` of the route positive; at `M = 0` the implication holds only trivially (last
  Check).

The first is proved by induction on `K`, choosing the next response for the weight
`w = (S_K)⁺` with `S_K = Σ_{k<K} u (c k)`: coordinatewise
`((a + y)⁺)² ≤ (a⁺)² + 2 a⁺ y + y²`, the cross terms sum to `2 Σ_x w x · u c x ≤ 0`, and
`Σ_x (u c x)² ≤ n R²`. For the second, the hypothesis at any `h` of total `M` (one exists, `X`
being nonempty) gives a response that serves for `w = 0`; for `w ≠ 0` put `μ = M / Σ_x w x`,
round `μ w` down coordinatewise and add `1` at `M − Σ_x ⌊μ w x⌋ < n` points, which gives `h` with
`Σ_x h x = M` and `|h x − μ w x| ≤ 1`, so that `μ Σ_x w x · u c x ≤ Σ_x h x · u c x + n R ≤ 0`
for the response `c` of `h`. This is the halfspace strategy of 1.5 for the nonpositive orthant,
as in its Check on regret matching (the projection of `g` is `min g 0`, and `g − π = g⁺`), played
with one pure response per round from an arbitrary set: the squared distance `Σ_x ((S_K x)⁺)²` of
the cumulative payoff to the orthant grows at most linearly in `K`, and the rounding of the second
statement is absorbed in the slack `−n R`. Neither 1.5 nor this section is a special case of the
other: 1.5 mixes over a finite action set and controls expected payoffs, while this section picks
responses from any set and controls the realised sum. (Proved here.)

**Checks.**

- `K = 0`: both sides of the first inequality are `0`.
- `n = 1`, `R = 1`, `u c x ∈ {−1, 1}`: at `w = 1` the hypothesis asks a response with
  `u c x = −1`; playing it `K` times gives `((−K)⁺)² = 0 ≤ K`.
- `C = {c}` and `u c = 1`, with `R = 1`: the hypothesis of the first statement fails at `w = 1`,
  where `Σ_x w x · u c x = n > 0`, that of the second fails for every `M`, and the conclusion of
  the first fails for every `K ≥ 2`, as `K² n ≤ K n` is false.
- Rounding: `X = Fin 2`, `M = 3`, `w = (1, 1)`: `μ w = (3/2, 3/2)`, the floors are `(1, 1)`, one
  point is raised, and `h = (2, 1)` has total `3` and `|h x − μ w x| = 1/2`.
- The slack `−n R` is needed: for `X = Fin 2`, `M = 1`, `R = 1` and two responses with payoffs
  `(0, 1)` and `(1, 0)`, each `h` of total `1` has a response with `Σ_x h x · u c x = 0`, yet at
  `w = (1, 1)` both responses give `1 > 0`; with the slack the hypothesis asks `≤ −2` and fails.
- `M = 0`: the second implication still holds, but only trivially: its hypothesis at `h = 0` asks
  `0 ≤ −n R`, which forces `R = 0` and `u = 0`.

*Needs:* Mathlib `Nat.floor`, `Finset.sum`; Tau Ceti `TauCeti.max_add_sq_sub_bounds`.
