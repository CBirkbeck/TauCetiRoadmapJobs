Triage (claude) of REPORT-PDE~7 at cf496e3
Verdict: confirmed

## Evidence

**The statement in place.** `TauCetiRoadmap/PDE/README.md`, Layer 1, §1.7 "Hölder and Campanato
spaces (A7)" (the anchor is unchanged on main, line 1053). The section defines, "for an open
`Ω ⊆ ℝⁿ`, integer `k ≥ 0` and `0 < α ≤ 1`", the space `C^{k,α}(Ω)` of `Cᵏ` functions with
bounded derivatives through order `k` and finite `α`-Hölder seminorm of the `k`-th derivative
*over `Ω`* (a global seminorm: the supremum runs over all pairs of points of `Ω`), and then asks,
with no further hypothesis on `Ω`, to "prove completeness, the continuous inclusions between
consecutive orders, restriction to smaller open sets and the product and bounded-multiplication
estimates", the product target being "the order-`k` Leibniz estimate in the sum norm". The second
bullet below repeats it: "the `C^{k,α}` norm is submultiplicative up to a constant depending on
`k`". So the roadmap asserts, for every open `Ω`, (a) `C^{k+1,α}(Ω) ⊆ C^{k,α}(Ω)` continuously
and (b) `‖fg‖_{C^{k,α}(Ω)} ≤ C(k)‖f‖‖g‖` for every `k`. The pinned definition
`TauCeti.CkHolderSpaceOn` is this space, with the global seminorm on `Ω`.

**Checked by hand: both fail on the slit annulus.** Let
`Ω = {z ∈ ℂ : 1 < |z| < 2} ∖ (−∞, 0]`, open and connected (the image of the rectangle
`(1,2) × (−π,π)` under polar coordinates), and `θ = arg` on `Ω`, smooth with `|θ| < π`.

- `θ ∈ C^{1,α}(Ω)` for every `0 < α ≤ 1`. Its gradient is the restriction to `Ω` of the field
  `G(z) = (−y, x)/|z|²`, which is smooth on the whole plane minus the origin. On `{|z| ≥ 1}`,
  `|G| = 1/|z| ≤ 1`, and `G` is globally Lipschitz there: in complex notation `G(z) = i/z̄`, so
  `|G(z) − G(w)| = |z − w|/(|z||w|) ≤ |z − w|`. Hence on `Ω` (diameter `≤ 4`)
  `|G(z) − G(w)| ≤ min(2, |z − w|) ≤ 2|z − w|^α`, and the seminorm of the first derivative over
  `Ω` is finite although the segment from `z` to `w` may cross the slit.
- `θ ∉ C^{0,α}(Ω)` for every `α > 0`. At `z_± = −3/2 ± it`, `0 < t < 1`, both in `Ω`,
  `θ(z_+) − θ(z_−) = 2θ(z_+) > π` while `|z_+ − z_−| = 2t → 0`; the quotient
  `|θ(z_+) − θ(z_−)|/(2t)^α` is unbounded. So inclusion (a) fails at `k = 0`.
- `θ² ∉ C^{1,α}(Ω)` for every `α > 0`, although `θ ∈ C^{1,α}(Ω)`. `D(θ²) = 2θ G`, and at `z_±`
  the field `G` is continuous across the slit with `|G| → 2/3` while `θ(z_±) → ±π`, so
  `|D(θ²)(z_+) − D(θ²)(z_−)| → 2 · 2π · 2/3 > 0` as `|z_+ − z_−| → 0`. So the product does not
  even map `C^{1,α}(Ω) × C^{1,α}(Ω)` into `C^{1,α}(Ω)`, and estimate (b) fails at `k = 1`.

**The roadmap's own check already contradicts (a).** §1.7 **Checks**, bullet
"`C^{k,α}(Ω)` against `C^{k,α}_loc(Ω)`": on `Ω = (−1, 0) ∪ (0, 1)` the function `sign x` has all
derivatives zero and `sign x ∉ C^{0,α}(Ω)`. With all derivatives zero it lies in `C^{1,α}(Ω)`
(sup norms `1, 0`, seminorm of the derivative `0`), so `C^{1,α}(Ω) ⊄ C^{0,α}(Ω)` there; and
`sign x · x = |x|` has derivative `sign x`, so that product leaves `C^{1,α}(Ω)` too. The pin
proves the first half as `TauCeti.exists_ckHolderSpaceOn_eq_sign` with
`TauCeti.not_exists_ckHolderSpaceOn_zero_eq_sign` (`TauCeti/Analysis/Holder/Examples.lean`; I
read both statements, and the docstring of the former draws exactly this conclusion). The slit
annulus shows that connectedness does not repair it.

**What is true, read in the pin.** In the pinned Tau Ceti the two items are proved only under
hypotheses on `Ω`: `TauCeti.CkHolderSpaceOn.inclusionSuccL` takes `Convex ℝ Ω` and `α ≤ 1`
(`TauCeti/Analysis/Holder/OpenSet/Basic.lean`); `ContinuousLinearMap.compCkHolderOn₂` takes
`Convex ℝ Ω` (`TauCeti/Analysis/Holder/Product.lean`);
`TauCeti.CkHolderSpaceOn.inclusionSuccLOfIsLipschitzDomain` and
`ContinuousLinearMap.exists_norm_compCkHolderOn₂OfIsLipschitzDomain_apply_le` take a bounded
`Set.IsLipschitzDomain` (`TauCeti/Analysis/Holder/LipschitzDomain.lean`). The mechanism is the
one needed mathematically: a lower derivative is `α`-Hölder over `Ω` once nearby points are joined
inside `Ω` by a path of length comparable to their distance (mean value inequality), plus
boundedness of that derivative for distant points.

**From the reporter (data, read in the merged commit's diff, newer than the pin).** The three
declarations `TauCeti.exists_ckHolderSpaceOn_one_eq_arg`,
`TauCeti.not_exists_ckHolderSpaceOn_zero_eq_arg`,
`TauCeti.not_exists_ckHolderSpaceOn_one_eq_arg_sq` in
`TauCeti/Analysis/Holder/OpenSet/SlitAnnulus.lean` state what the report says (membership for
`α ≤ 1` on any open subset of the slit plane outside the closed unit disc; the two
non-memberships for `α > 0` on `slitPlane ∩ {1 < ‖z‖ < 2}`). They agree with the hand computation
above, which is what the verdict rests on.

**Not affected.** Completeness and restriction to smaller open sets hold for every open `Ω`. The
first bullet (`C^{k,α}(Ω) ⊆ C^{k,β}(Ω)` for `β ≤ α` on bounded `Ω`) is at fixed `k` and is
correct. At `k = 0` the product estimate holds on every `Ω` (pinned normed ring
`TauCeti.HolderSpace`). The same phrase in §6.4 concerns the parabolic spaces on the convex slab
`ℝⁿ × [a,b]` and the `C_b^{k,α}(ℝⁿ)` of §1.7 is on a convex set; neither is touched.

## Correction

`TauCetiRoadmap/PDE/README.md`, Layer 1, §1.7, three places; nothing is deleted.

1. Body sentence (the anchor). Keep completeness and restriction to smaller open sets for every
   open `Ω`. Restate the other two items with a hypothesis on `Ω`: for `Ω` convex, or a bounded
   Lipschitz domain in the sense of §1.6 (more generally any open set in which two points at
   distance `d` are joined by a path in `Ω` of length at most `C·d`, i.e. uniformly quasiconvex),
   and `0 < α ≤ 1`, prove the continuous inclusion `C^{k+1,α}(Ω) ⊆ C^{k,α}(Ω)` and the order-`k`
   Leibniz estimate `‖B(f,g)‖_{C^{k,α}(Ω)} ≤ C‖B‖‖f‖‖g‖` for bounded bilinear `B` (with it the
   product and bounded-multiplication estimates), the constant depending on `k`, `α` and `Ω`.
   State that for `k = 0` the product estimate needs no hypothesis on `Ω` (the pinned normed-ring
   structure of `TauCeti.HolderSpace`), and that on a general open set, even a connected one, both
   items fail for `k ≥ 1` because the seminorm is global on `Ω` while lower derivatives are
   controlled only along paths inside `Ω`.
2. Second bullet. Replace "the `C^{k,α}` norm is submultiplicative up to a constant depending on
   `k`" by: on a convex `Ω` or a bounded Lipschitz domain the `C^{k,α}(Ω)` norm is
   submultiplicative up to a constant depending on `k`, `α` and `Ω`; for `k ≥ 1` this fails on
   general open sets.
3. **Checks.** Extend the `sign x` bullet, or add one: on `(−1, 0) ∪ (0, 1)`, `sign x` is in
   `C^{1,α}(Ω)` and not in `C^{0,α}(Ω)`, and `x · sign x = |x|` is not in `C^{1,α}(Ω)`; on the
   connected slit annulus `{1 < |z| < 2} ∖ (−∞, 0]` the angle function is in `C^{1,α}` for
   `0 < α ≤ 1`, not in `C^{0,α}`, and its square is not in `C^{1,α}`. A statement of the
   consecutive-order inclusion or of the order-`k` Leibniz estimate for an arbitrary open set is
   refuted by these.

The *Needs* line of §1.7 should add, for these two items, the §1.6 Lipschitz-domain predicate
(pinned `Set.IsLipschitzDomain`) and the mean value inequality on convex sets. I did not audit
the later sections that use the inclusion or the Leibniz estimate on a domain; the person
correcting should confirm that each such use names a domain class the corrected hypotheses cover.
