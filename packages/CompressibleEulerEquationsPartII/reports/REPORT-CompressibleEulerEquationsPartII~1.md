Triage (claude) of REPORT-CompressibleEulerEquationsPartII~1 at 17c6c1f
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/CompressibleEulerEquationsPartII/README.md`, §3.3,
second paragraph: for a wedge domain D (a relatively open subset of `K_φ`, Conventions) and the
data set `({t₀} × S₀) ∪ C` of a characteristic data set of §3.2, the statements of
CompressibleEulerEquations §3.3 hold, among them *Compact pasts* (`J⁻_D(p)` is compact for p in the
domain of dependence of the data set) and *Openness* (that domain of dependence is relatively open
in `K_φ`). §3.2 and the Conventions take `φ` of class `C¹` on an arbitrary open `W`, with `dφ`
future null only on C (condition 2), and put no condition on `K_φ` at the frontier of W. The anchor
is present unchanged at `17c6c1f`. `Suggested.lean` does not pin these statements, and `STATUS.md`
lists §3.3 as not yet covered, so only the README is affected.

**Checked by hand: compact pasts and openness fail for `C¹` functions `φ`.** I worked the
reporter's first example through; it is consistent with every clause of §3.2.

- State. `n = 2`, coordinates `(t, x, y)`, `t₀ = 0`, `Λ = 0`, `v = 0`,
  `g(y) = max(−y, 0)^{2/3}`, `c(y) = (1 + g²)^{−1/2}`. `g² = max(−y, 0)^{4/3}` is `C¹`, so c is `C¹`
  with values in `(0, 1]`. For the ideal gas `P = ρ^γ e^s` at constant pressure `p₀`,
  `ρ = γp₀/c²` and `s = log(p₀ρ^{−γ})` are `C¹` functions of y, and `(ρ, 0, s)` is a stationary
  classical solution (`div(ρv) = 0`, `∇P = 0`, `Bs = 0`).
- `φ = t − x − G(y)`, `G(y) = ∫₀^y g`, is `C¹` with `∂_tφ = 1` and `∇φ = (−1, −g)`, so
  `c|∇φ| = 1 = ∂_tφ + v·∇φ`: `dφ` is future null everywhere, φ is a global acoustical function,
  and φ is not `C²` (g is only Hölder of exponent 2/3 at `y = 0`).
- Causal curves in `{φ = 0}`. φ is nondecreasing along causal curves, so a past causal curve in
  `{φ ≥ 0}` from a point with `φ = 0` stays in `{φ = 0}`; there `ẋ·(1, g) = 1 = c|(1, g)|` with
  `|ẋ| ≤ c` forces, by the equality case of Cauchy–Schwarz, `ẋ = (1, g)/(1 + g²)` almost
  everywhere. On `{φ = 0}`, parametrized by `(t, y)`, these are the solutions of
  `y′ = g/(1 + g²)`: for `y ≥ 0`, y is constant; for `y < 0` the equation is locally Lipschitz,
  y increases and reaches 0 in finite time (`w = −y` has `w′ ≈ −w^{2/3}`). With Y the solution on
  `(−∞, 0]` that is negative before time 0 and has `Y(0) = 0`, the curves through a point with
  `y = 0` into the past are `y ≡ 0` and, for each earlier time b, `y = 0` on `[b, ·]` and
  `y(t) = Y(t − b)` for `t < b`. Generators branch into the past.
- Data. Fix `0 < s < t₁`, let Z be the compact piece `{y = Y(t − t₁), s ≤ t ≤ t₁}` of `{φ = 0}`,
  ending at `q₀` (`t = t₁`, `y = 0`), and `W = 𝔐 ∖ Z` (open). Then `K_φ = {t ≥ 0, φ ≥ 0}`
  (φ vanishes on Z), `C = {t ≥ 0, φ = 0} ∖ Z`, the edge is `{x = −G(y)}`, a `C¹` curve,
  `S₀ = {x < −G(y)}`, and the traces of the stationary state are data satisfying 1–4 (it is a
  classical solution on a set containing C). Condition 5: the curve through a point `(t, y)` of C
  into the past is `y ≡ const` for `y > 0`, and `Y(· − b)` with `b ≠ t₁`, or `b = t₁` and `t < s`,
  for `y < 0`; none meets Z, since at a common time `Y(t − b) ≠ Y(t − t₁)` for `b ≠ t₁`. A point
  with `y = 0` before `q₀` runs back along `y = 0`; one after `q₀` runs along `y = 0` back to a
  time `b ∈ (t₁, t)` and then along `Y(· − b)`, which misses Z. All these reach `t = 0` inside C.
- `D = K_φ ∖ Z` is relatively open in `K_φ`, contains `({0} × S₀) ∪ C`, and carries the
  stationary solution with the prescribed values. Let `p = q₀ + (τ, τ, 0)`, `τ > 0`, a point of
  C on `y = 0` (where `c = 1`).
  - *Compact pasts fail.* `p ∈ C`, so p lies in the domain of dependence of the data set.
    `J⁻_D(p)` contains the points `q₀ + (σ, σ, 0)`, `0 < σ ≤ τ`, and is contained in D, which
    does not contain their limit `q₀`. So `J⁻_D(p)` is not closed in `𝔐`, hence not compact.
  - *Openness fails.* For `δ > 0`, `p_δ = p + (δ, 0, 0)` has `φ = δ > 0`, so `p_δ ∈ D`. The
    segment from `q₀` to `p_δ` at `y = 0` has speed `τ/(τ + δ) < 1 = c` and `φ > 0` off `q₀`, so
    without `q₀` it is a past causal curve in D ending at `p_δ`, on `(t₁, t₁ + τ + δ]`. Any
    extension would pass through `q₀ ∉ D` by continuity, so it is past-inextendible in D; it meets
    neither C (`φ > 0`) nor `Σ₀` (`t > t₁ > 0`). Hence `p_δ` is outside the domain of dependence
    of the data set, while `p_δ → p`, which is in it: it is not a neighbourhood of p in `K_φ`.

  The branching is what allows condition 5 to hold at p although the generator `y ≡ 0` through p
  is cut by Z. If `dφ` and the acoustical field are Lipschitz near C, the generator into the
  past is unique and this cannot happen.

**Checked by hand: openness also fails for smooth `φ`, at the frontier of W.** Constant state
`(c₀, v₀)`; `p` a point with `t_p > t₀`; W a union of disjoint open Euclidean balls `B_k` in
`{t > t₀}` with centres tending to p and radii to 0, none meeting the closed past cone of p, and
none containing p; `φ = (v₀¹ + c₀)(t − t₀) − x¹ − M` with M so large that `φ < 0` on W. Then
`dφ ≠ 0`, C and the edge are empty, conditions 1–5 hold vacuously with `N = ∅` and `S₀ = E`, and
`K_φ = H_{t₀} ∖ W` is a wedge domain of itself. At the last point `q_k` of `closure B_k` (radius
r, greatest t), a causal curve at time `t_{q_k} − σ` is at `q_k − σ(1, w)` with
`|w| ≤ |v₀| + c₀`, whose squared distance to the centre is `r² − 2σr + σ²(1 + |w|²) < r²` for
small `σ > 0`: the curve enters `B_k`. So the only past causal curve in `K_φ` ending at `q_k` is
the one-point curve, which is past-inextendible and misses `Σ_{t₀}`, and `q_k` is outside
`D⁺(Σ_{t₀} ∩ K_φ)`. The past causal curves from p lie in its past cone, which is in `K_φ`, and
reach `Σ_{t₀}`. So p is in the domain of dependence and `q_k → p` are points of `K_φ` outside it.
The conditions of §3.2 do not restrict `K_φ` at points of `frontier W`; §3.3 describes D only
"near C and near the corner".

**Read in the merged pull request (as data; the declarations are newer than the pin).**
`TauCeti/Analysis/PDE/CompressibleEuler/Characteristic/Causality.lean` at commit `9d8f8f9` of
Tau Ceti. `IsCharacteristicData.isCompact_causalPast` assumes `ContDiffOn ℝ 2 φ W`, a solution U
on `D ⊆ K_φ` equal to `Ū_C` on C, D locally closed and a neighbourhood within `K_φ` of each point
of C, and concludes compactness of `causalPast` for p in the domain of dependence of
`({t₀} × S₀) ∪ C`. `IsCharacteristicData.futureDomainOfDependence_mem_nhdsWithin` assumes in
addition `C ⊆ D`, D relatively open in `K_φ`, the slice condition
`D ∩ Σ_{t₀} ⊆ {t₀} × (S₀ ∪ 𝓔)`, and `∀ p ∈ D, p ∉ W → t₀ < p.1 → D ∈ 𝓝 p`, and concludes that
the domain of dependence is a neighbourhood of each of its points within `K_φ`. Idempotence
(`futureDomainOfDependence_idem`) and the equality with the domain of dependence of the initial
slice (`futureDomainOfDependence_union`) are there under the `C²` hypothesis without the condition
at `frontier W`. These are the §3.3 statements with exactly the two added hypotheses; I did not
elaborate them (they are not in the pinned Tau Ceti), and take from the pull request only that
they were merged.

**Taken from the reporter.** The idea of both examples. I did not take the claim that `C²`
suffices on trust beyond the merged statements; the mechanism is clear (for `φ ∈ C²` and U of
class `C¹` within D, `v − cN` is Lipschitz on D near C, past causal curves from C stay in C and
are the unique generator, which condition 5 continues to `Σ_{t₀}`), and the first example shows
`C¹` (even `C^{1,2/3}`) does not.

## Correction

Layer 3, §3.3 of `TauCetiRoadmap/CompressibleEulerEquationsPartII/README.md` (the paragraph
"Prove the causal theory of CompressibleEulerEquations §3.3 for wedge domains …"); nothing in
`Suggested.lean` changes, and §3.2's definition may stay at `C¹` (its statement on traces of
developments on `C¹` pieces of characteristic boundaries needs that generality).

1. State the causal theory for a characteristic data set whose `φ` is of class `C²` on W, and a
   classical solution U on a wedge domain `D ⊇ C` with `U = Ū_C` on C. Under these hypotheses:
   the causal past in D of a point of C lies in C; every past-inextendible causal curve in D
   ending on C reaches `Σ_{t₀}`; if `D ∩ Σ_{t₀} ⊆ {t₀} × (S₀ ∪ 𝓔)`, the domain of dependence in D
   of `({t₀} × S₀) ∪ C` equals that of the initial slice and is idempotent; and `J⁻_D(p)` is
   compact for p in it. Say that the route is uniqueness into the past of the null generators
   of C (`v − cN` is Lipschitz on D near C), which is what lets the limit-curve statement of
   CompressibleEulerEquations §3.2 apply, and that it replaces "curves leave a wedge domain to
   the past only through `Σ_{t₀}` or C" as the justification.
2. State openness relative to `K_φ` with the further hypothesis that every point of D with
   `t > t₀` outside W is an interior point of D in `𝔐` (automatic when `D ⊆ W`).
3. Add two Checks to §3.3: the `C¹` example above (branching generators; neither compactness
   nor openness), and the shrinking-balls example (smooth `φ`; openness fails at `frontier W`).
4. The later statements of §3.3 that use compact pasts and openness (order and compatibility of
   developments, maximal common development, unions, maximal developments) and §3.5's
   "uniqueness (§3.3 with two null faces)" inherit the hypotheses: `φ` (and `φ̲` in §3.5) of
   class `C²`, and the condition at `frontier W` wherever openness is used, or, alternatively,
   the definition of a development in §3.3 takes both as standing assumptions. Which of the two
   places carries them is the author's choice. §3.4's data are smooth, so only the condition at
   `frontier W` can matter there, for the wedge domain it produces; I did not check that section.

The argument uses only that `dφ` is locally Lipschitz; stating `C²` matches what has been proved.
