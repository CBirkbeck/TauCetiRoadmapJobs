Triage (claude) of REPORT-GeometricTopology~1 at ba9855c
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is unchanged on main: `TauCetiRoadmap/GeometricTopology/README.md`, Layer 1, §1.1, item *Uniqueness as a diffeotopy*. The layer's standing hypotheses are "real, finite-dimensional, Hausdorff and second countable, smooth", with the half-space model; §1.1 defines a smooth collar as a smooth embedding `c : ∂M × [0, 1) → M` with open image restricting to the inclusion on `∂M × {0}`. No compactness of `∂M` is assumed in the item, and §1.1 treats non-compact boundaries on purpose (existence for every second-countable `M`, the *Non-compact boundary* check). So the item asserts, for every pair of smooth collars of every such `M`, a diffeotopy `Φ` fixing `∂M` with `Φ.final ∘ c = c'` on all of `∂M × [0, 1/2)`. `Suggested.lean` does not pin this item.

**The statement is false; checked by hand.** I verified the reporter's example myself.

- `M = ([0, ∞) × ℝ) ∖ {(0, 0)}` is an open subset of the closed half-plane, so a Hausdorff, second-countable smooth manifold with boundary `∂M = {0} × (ℝ ∖ {0})`.
- `c((0, y), t) = (t, y)` is a smooth collar: it is a diffeomorphism onto `[0, 1) × (ℝ ∖ {0})`, which is open in `M`, and `c((0, y), 0) = (0, y)`.
- `c'((0, y), t) = (t·g(y), y)` with `g(y) = |y| / √(1 + y²)` is a smooth collar: `g` is smooth and positive on `ℝ ∖ {0}`, the map is a diffeomorphism onto `{(u, y) : y ≠ 0, 0 ≤ u < g(y)}` (inverse `(u, y) ↦ ((0, y), u / g(y))`), that set is open in `M`, and `c'((0, y), 0) = (0, y)`.
- Suppose a homeomorphism `φ` of `M` had `φ ∘ c = c'` on `∂M × [0, 1/2)`. Then `φ(1/8, y) = (g(y)/8, y)` for `y ≠ 0`. As `y → 0`, `(1/8, y) → (1/8, 0)`, a point of `M`, so `φ(1/8, y) → φ(1/8, 0) ∈ M`; but `(g(y)/8, y) → (0, 0) ∉ M`, and `M` is Hausdorff as a subspace of the plane, so the limit cannot be a point of `M`. Contradiction. (Equivalently, as the reporter puts it: `c(∂M × [0, 1/4])` is not closed in `M`, `c'(∂M × [0, 1/4])` is, and `φ` would carry one onto the other.)

No diffeotopy is needed for the contradiction, only that `Φ.final` is a homeomorphism, so no reading of "relative to `∂M`" or "identity outside a neighbourhood of `∂M`" rescues the item.

**The same example defeats shrinking by a constant.** The item just before the anchor ("Any two smooth collars of `M` agree after shrinking up to a diffeomorphism of `M` isotopic to the identity…") is read against the only shrinking §1.1 defines, restriction to `∂M × [0, ε)` for a constant `0 < ε ≤ 1`. With `c_ε((0, y), t) = (εt, y)` and `c'_ε((0, y), t) = (εt·g(y), y)` the argument above applies verbatim (use the point `(ε/8, 0)`), so for non-compact `∂M` that item is true only with shrinking by a positive function on `∂M`. The reporter did not name this item; I add it because the correction must touch it.

**The corrected statements; read as data in the merged commit.** The pinned Tau Ceti has no collar-uniqueness file. I read `TauCeti/Geometry/Manifold/Boundary/Collar/Uniqueness.lean` and `Shrink.lean` at the merged commit `2b2802f0e0fe6cdd660e61416d32316a48edfa30` (pull request 20773); neither contains `sorry` or an axiom. The statements, as I read them:

- `TauCeti.SmoothCollar.exists_diffeotopy_final_apply_eq_of_isClosed`: `M` Hausdorff over `𝓡∂ (n + 1)` with σ-compact boundary, `c, c'` `C^k` collars, `1 ≤ k ≤ ∞`, with `c(∂M × [0, 3/4])` and `c'(∂M × [0, 3/4])` closed in `M`; then a `C^k` diffeotopy `Φ` fixes `∂M` pointwise at all times, fixes every point outside the union of those two sets, and `Φ.final (c p) = c' p` for every `p` of depth `< 1/2`.
- `TauCeti.SmoothCollar.exists_diffeotopy_final_comp_shrinkBy_eq`: `M` Hausdorff and σ-compact, `U` any neighbourhood of `∂M`; then there are a smooth `ε : ∂M → (0, 1]` and a `C^k` diffeotopy `Φ` fixing `∂M` pointwise and every point outside `U`, with `Φ.final ∘ c.shrinkBy ε = c'.shrinkBy ε`, where `c.shrinkBy ε` is `(x, t) ↦ c(x, ε(x) t)`.
- `TauCeti.SmoothCollar.exists_diffeotopy_final_apply_eq` (compact `∂M`) is deduced from the first: the depth-`≤ 3/4` parts are compact, hence closed. So the roadmap's wording is right for compact boundary, as the reporter says.

Both are consistent with the counterexample: there `c(∂M × [0, 3/4])` is not closed in `M`, so the first does not apply, and the second only asserts agreement after shrinking by a function (here any `ε` with `ε(y) → 0` as `y → 0` is needed). I did not elaborate these files; I rely on them only for the form of the correction, and the verdict rests on the hand-checked counterexample.

**Consumers on main.** The uses I found of §1.1 uniqueness are in compact settings, where the item holds as written: *Exterior collars* in Layer 1 ("For `M` with compact boundary"), *Straightening compact families at the boundary* in Layer 3 (`M` compact, the only place that quotes `Φ.final ∘ c = F(k) ∘ c` on `∂M × [0, 1/2)`), and the later citations "uniqueness of collars (Layer 1.1)" for discs and compact surfaces. None needs restating beyond the §1.1 items below.

**Taken from the reporter, not re-derived.** That the corrected theorems are proved (I read the statements and proof scripts in the merged commit but ran no Lean).

## Correction

All in Layer 1, §1.1 of `TauCetiRoadmap/GeometricTopology/README.md`; `Suggested.lean` is unaffected.

1. **Shrinking item** ("For every `0 < ε ≤ 1`, the restriction of a collar…"). Keep, and add shrinking by a function: for a smooth `ε : ∂M → (0, 1]`, `(x, t) ↦ c(x, ε(x) t)` is a smooth collar (`TauCeti.SmoothCollar.shrinkBy`), the constant case being the existing one; and for σ-compact `M` a collar can be shrunk by such an `ε` into any prescribed neighbourhood of `∂M`, with its part of depth at most `a < 1` closed in `M`.

2. **"Any two smooth collars of `M` agree after shrinking…"** Restate: for σ-compact `M`, any two smooth collars agree after shrinking both by a common smooth function `ε : ∂M → (0, 1]`, up to a diffeomorphism of `M` isotopic to the identity through diffeomorphisms fixing `∂M` pointwise and supported in a prescribed neighbourhood of `∂M`; for compact `∂M` the function `ε` may be taken constant, and any constant `ε ≤ 1/2` works (Hirsch, Chapter 4, Section 6).

3. **Uniqueness as a diffeotopy** (the anchor). Restate as two statements, for `C^k` collars `c, c'`, `1 ≤ k ≤ ∞`, and a diffeotopy `Φ` of `M` (`TauCeti.Diffeotopy`) fixing `∂M` pointwise at all times:
   - *Closed collars.* If `∂M` is σ-compact and the sets `c(∂M × [0, 3/4])` and `c'(∂M × [0, 3/4])` are closed in `M`, then `Φ` can be chosen to fix every point outside their union and with `Φ.final ∘ c = c'` on `∂M × [0, 1/2)`. This covers every compact `∂M`, where the two sets are compact; that case is the statement as previously written.
   - *General boundary, after shrinking.* If `M` is σ-compact and `U` is a neighbourhood of `∂M`, there are a smooth `ε : ∂M → (0, 1]` and `Φ`, the identity outside `U`, with `Φ.final ∘ c_ε = c'_ε` on `∂M × [0, 1)`, where `c_ε(x, t) = c(x, ε(x) t)`; in particular `Φ.final ∘ c = c'` on a neighbourhood of `∂M × {0}`.
   - Add that some such condition is necessary: a homeomorphism of `M` carrying `c` to `c'` on `∂M × [0, 1/2)` carries `c(∂M × [0, 1/4])` onto `c'(∂M × [0, 1/4])`, so these are both closed in `M` or both not.

4. **Checks.** Add a check *Uniqueness needs shrinking*: on `M = ([0, ∞) × ℝ) ∖ {(0, 0)}` the collars `((0, y), t) ↦ (t, y)` and `((0, y), t) ↦ (t|y|/√(1 + y²), y)` are not related on `∂M × [0, 1/2)` by any homeomorphism of `M`, since `(1/8, y) → (1/8, 0) ∈ M` while the images `(|y|/(8√(1 + y²)), y)` leave every compact subset of `M` as `y → 0`. In the *Non-compact boundary* check, limit the closing remark to existence: compactness of `∂M` serves only to make the cover by local collars finite in the existence theorem; for uniqueness it is what makes the depth-`≤ 3/4` parts closed without shrinking.

5. **Consumers.** No change needed: *Exterior collars* (Layer 1) and *Straightening compact families at the boundary* (Layer 3) are stated for compact boundary, respectively compact `M`, and use the *Closed collars* case.
