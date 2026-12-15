### 8.4 full support of Wiener measure

Prove `brownian_fullSupport`: for a probability measure on `C(ℝ≥0, ℝ)`, with the compact-open
topology (uniform convergence on compact sets), whose coordinate process satisfies
`IsBrownianReal`, every open set of paths that contains a path ω with ω(0) = 0 has positive
measure. The paths starting at 0 form a closed set of full measure, so the topological support of
Wiener measure is exactly that set.

Route. First the tube around the zero path: for ε, T > 0 choose δ > 0 with
`4P(B_δ ≥ ε/4) < 1`. The restart of §6.1 at the deterministic times jδ makes the increment path on
[jδ, (j + 1)δ] a Brownian motion independent of the path up to jδ. By reflection (§6.2) it stays
within ε/4 of its start with probability at least `1 − 4P(B_δ ≥ ε/4)`, and by the symmetry
B ↦ −B it does so with an end increment of either prescribed sign with at least half that
probability. Choosing the sign against the current position keeps |B| < ε/2 at the grid times and
|B| < 3ε/4 between them, so

    P(sup over [0, T] of |B| < ε) ≥ (½(1 − 4P(B_δ ≥ ε/4)))^⌈T/δ⌉ > 0.

The strictly positive Cameron–Martin density of §8.2 and §8.3 carries this bound to every tube
{sup over [0, T] of |ω − h| < ε} around a Cameron–Martin path h. Polygonal paths from 0 are
Cameron–Martin paths and are dense, uniformly on [0, T], among continuous paths from 0, and every
compact-open neighbourhood of a path from 0 contains such a tube. Through the continuous map
ω ↦ (t ↦ ω(t) − tω(1)) of §1.4 from based paths on [0, 1] onto the paths vanishing at both ends,
the standard Brownian bridge law has full support in that closed set of paths as well.

**Checks.**

- The open set {ω(0) > 1} has measure 0, so the support is not all of `C(ℝ≥0, ℝ)`: the
  hypothesis that the open set meets the paths starting at 0 cannot be dropped.
- With ε = 1, T = 1 and δ = 1/16, `P(B_δ ≥ ε/4) = P(N ≥ 1)` for N standard normal, about 0.159,
  so `4P(B_δ ≥ ε/4) ≈ 0.635 < 1` and the bound is (½ · 0.365)^16 > 0.
- The standard Brownian bridge law on C([0, 1], ℝ) gives the tube {sup over [0, 1] of |X| < ε}
  around the zero path positive measure for every ε > 0, since |ω(t) − tω(1)| < ε whenever
  sup over [0, 1] of |ω| < ε/2; but the open set {X(1) > 0} has measure 0. So its support is the
  closed set of paths vanishing at both ends, not all of C([0, 1], ℝ).

*Needs:* §1.2 (Wiener space), §1.4 (the bridge map), §6.1 (restart at deterministic times),
§6.2 (reflection), §8.2 and §8.3 (the Cameron–Martin density and polygonal interpolation).
