Triage (claude) of REPORT-WrappedFukayaCategoriesDictionary~1 at cd30b8a
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/WrappedFukayaCategoriesDictionary/README.md` §2.3,
first Check (the anchor is at line 458; the README is unchanged between the commit the reporter read
and `cd30b8a`, only `PROGRESS.md` and `STATUS.md` differ). For the open book of `S³ ⊂ ℂ²` with
binding `{z₂ = 0}`, the Check takes the closed page `P = {(z₁, t) : |z₁|² + t² = 1, t ≥ 0}` at
`θ = 0`, with the standard form `α = ½ Σ (x_j dy_j − y_j dx_j)` (named in the third Check), and
says: on `P`, `α = ½(x₁ dy₁ − y₁ dx₁)`, `dα = dx₁ ∧ dy₁`, the Liouville field is radial in `z₁` and
outward at `|z₁| = 1`, "so" `P` is a Liouville hypersurface. By the definition opening §2.3, that
means `(P, α|_P)` is a Liouville domain: `dα|_P` nondegenerate on all of `P`, boundary included,
with Liouville field outward along `∂P`. The pinned `TauCeti.IsLiouvilleDomain`
(`TauCeti/Geometry/Symplectic/Liouville/Domain.lean`) asks the same: `ω.IsNondegenerate` on the
ambient open hypersurface containing `W`, and a smooth `Z` with `ι_Z ω = α` and `df(Z) > 0` on the
boundary level.

**Checked by hand: the deduction fails for the stated `α`.** `P` is a closed hemisphere of the
round `S² ⊂ ℂ × ℝ`; `z₁` is a chart of its interior only, since the projection `(z₁, t) ↦ z₁` has
rank `1` along the equator `t = 0`. In smooth coordinates `(φ, θ₁)` of `P` near its boundary,
`z₁ = cos φ · e^(iθ₁)`, `t = sin φ`, `φ ∈ [0, π/2)`:

- `α|_P = ½ cos²φ dθ₁` and `dα|_P = −cos φ sin φ dφ ∧ dθ₁`. Against the area form
  `cos φ dφ ∧ dθ₁` of the hemisphere this is `−sin φ = −t` times it, so `dα|_P` vanishes at every
  point of `∂P = {t = 0}`. Equivalently: at a binding point, `T P` is spanned by `∂_(θ₁)` and
  `∂_(x₂)`, and `dx₁ ∧ dy₁ + dx₂ ∧ dy₂` vanishes on that pair. (The Reeb field
  `2(∂_(θ₁) + ∂_(θ₂))` equals `2∂_(θ₁)` on the binding, so it is tangent to `P` there, and a
  hypersurface on which `dα` is nondegenerate must be transverse to the Reeb field.)
- The Liouville field `½ r ∂_r` of the `z₁`-chart is `−½ cot φ ∂_φ` on `P`: unbounded as `φ → 0`,
  so it does not extend to `∂P`, and "outward at `|z₁| = 1`" has no meaning in the smooth
  structure of `P`.

So `(P, α|_P)` is not a Liouville domain and the Check's argument is wrong. The same degeneracy
occurs for the normal form of GPS20 Definition 2.17 quoted in §2.3: on a page of `B × D²`,
`α = (1 + ½r²)^(−1) α|_B`, and for `m = 1` its differential is `−r (1 + ½r²)^(−2) dr ∧ α|_B`, zero
at `r = 0`. A Liouville hypersurface obtained from a page is a page truncated away from the
binding, or the page with a different contact form.

**Checked by hand: what is true.**

- Truncated page. For `0 < ρ < 1`, `P_ρ = {|z₁| ≤ ρ} ⊂ P` lies in the `z₁`-chart, where
  `α = ½ r² dθ₁`, `dα = r dr ∧ dθ₁ = dx₁ ∧ dy₁` is nondegenerate (origin included), and
  `Z = ½ r ∂_r` has `dr(Z) = ρ/2 > 0` on `r = ρ`. So `P_ρ` is a Liouville hypersurface for the
  standard `α`.
- Whole page, other contact form. With `f = 3 − x₂ > 0` and `s = sin φ`,
  `(fα)|_P = ½ (3 − s) cos²φ dθ₁` and
  `d(fα)|_P = ½ (3s² − 6s − 1) cos φ dφ ∧ dθ₁`, that is `½(3s² − 6s − 1)` times the area form;
  `3s² − 6s − 1 ≤ −1 < 0` on `[0, 1]`, so the form is nondegenerate on all of `P` (smooth at the
  pole, being `f dx₁ ∧ dy₁ + df ∧ α` there). Its Liouville field is `a ∂_φ` with
  `a = (3 − s) cos φ / (3s² − 6s − 1) < 0` for `φ < π/2`, so along `∂P` (`φ = 0`, `a = −3`) it
  points in the direction of decreasing `φ`, out of `P`. Hence `(P, (3 − x₂)α)` is a Liouville
  domain, and since §2.3's definition asks only for some contact form near `F₀`, the closed page is
  a Liouville hypersurface in `∂∞ℂ²`. The Check's conclusion is therefore true; its stated
  justification and the contact form it uses are not.

**From the reporter.** The reporter's account (the commit message of TauCeti
`025ed1b980ccb291b47ab7718826f98b83f4ed36`, read as data) makes the same three claims: degeneracy
of `dα` on `∂P`, the discs `{|z₁| ≤ ρ}`, and the rescaled form `(3 − x₂)α`. All three were
recomputed above; nothing rests on the reporter's statement. The merged declarations
(`TauCeti.IsLiouvilleHypersurface` and its files) are newer than the pin and were not needed for
the verdict.

**Scope.** Nothing else in the README or in `Suggested.lean` uses the first Check: the third Check
(orientations) and the definition of a supported contact form speak of the open pages
`θ⁻¹(pt) ⊂ M ∖ B`, where `dα > 0` holds, and are unaffected; `Suggested.lean` has no statement on
open books or Liouville hypersurfaces. The layer's Examples line ("the trivial open book on `S³`")
stands.

## Correction

One item changes: `TauCetiRoadmap/WrappedFukayaCategoriesDictionary/README.md`, Layer 2, §2.3,
first Check. It should be restated, not deleted, along these lines:

- For the open book of `S³ ⊂ ℂ²` with binding `{z₂ = 0}` and pages `{arg z₂ = θ}`, the closed page
  at `θ = 0` is the hemisphere `P = {(z₁, t) : |z₁|² + t² = 1, t ≥ 0}`, and `z₁` is a chart of its
  interior only. With `α = ½ Σ (x_j dy_j − y_j dx_j)`, on the interior `α = ½(x₁ dy₁ − y₁ dx₁)`,
  `dα = dx₁ ∧ dy₁` and the Liouville field is `½ r ∂_r`. So for `0 < ρ < 1` the disc
  `{|z₁| ≤ ρ} ⊂ P` is a Liouville hypersurface in `∂∞ℂ²` for `α`. The closed page itself is not one
  for `α`: with `z₁ = cos φ · e^(iθ₁)`, `t = sin φ`, `dα|_P = −cos φ sin φ dφ ∧ dθ₁` vanishes along
  `∂P` (the Reeb field is tangent to `P` on the binding) and the Liouville field
  `−½ cot φ ∂_φ` is unbounded there. It is one for the contact form `(3 − x₂)α` of the same
  contact structure: `d((3 − x₂)α)|_P = ½(3s² − 6s − 1) cos φ dφ ∧ dθ₁` with `s = sin φ` is
  nondegenerate on `P`, and its Liouville field is `−3 ∂_φ` on `∂P`, outward.

Optionally, one sentence after the quotation of GPS20 Definition 2.17 in the definition paragraph of
§2.3 may record that, for a supported `α`, `dα` restricted to a closed page can degenerate along
the binding (it does in that normal form when `m = 1`), so the Liouville hypersurface attached to an
open book is a page truncated away from the binding, or the closed page for a rescaled contact
form. No other layer, no `Needs` line and nothing in
`TauCetiRoadmap/WrappedFukayaCategoriesDictionary/Suggested.lean` changes.
