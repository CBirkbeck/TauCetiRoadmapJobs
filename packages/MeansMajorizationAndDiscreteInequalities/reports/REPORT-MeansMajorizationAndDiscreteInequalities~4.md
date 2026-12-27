Triage (claude) of REPORT-MeansMajorizationAndDiscreteInequalities~4 at a1887f0
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/MeansMajorizationAndDiscreteInequalities/README.md`,
Layer 5, section 5.1, prose target "Separable functions": `x ↦ ∑ g (x i)` is Schur-convex on
`Iⁿ` exactly when `g` is convex on `I`. The only standing hypotheses are those of the section and
the Conventions: `ι` is any `Fintype` (no lower bound on `card ι`), `Iⁿ = Set.univ.pi fun _ ↦ I`
with `I ⊆ ℝ` (open and order-connected in the preceding target), and `SchurConvexOn s φ` means
`φ x ≤ φ y` for all `x, y ∈ s` with `x ≺ y`. Nothing is assumed about `g : ℝ → ℝ`. The target has
no pin in `TauCetiRoadmap/MeansMajorizationAndDiscreteInequalities/Suggested.lean` (its
`SchurConvex` section pins only `SchurConvexOn` and `schurConvexOn_iff_fderiv`). The only commit to
the roadmap folder between the commit the reporter read (`11ab38367b15`) and main (`a1887f0`)
changes `PROGRESS.md` and `STATUS.md`, so the anchor reads the same at both.

The direction "`g` convex on `I` implies Schur-convex on `Iⁿ`" is true: it is Karamata (4.3,
`Majorizes.sum_le_sum_of_convexOn`) with `s = I`. The direction "Schur-convex implies `g` convex"
is false as written. Checked myself, with `I = ℝ`:

- `card ι ≤ 1`. For `card ι = 1`, `x ≺ y` includes equality of the totals, which is `x = y`; for
  `card ι = 0` there is one vector. So every `φ` is Schur-convex, in particular
  `x ↦ ∑ g (x i)` for `g t = −t ²`, which is not convex on `ℝ`
  (`g 0 = 0 > −1 = (g (−1) + g 1) / 2`).
- `card ι ≥ 2`. Let `g : ℝ → ℝ` be additive and not continuous (a `ℚ`-linear map that is not
  `ℝ`-linear, from a Hamel basis). Then `∑ g (x i) = g (∑ x i)`, and `x ≺ y` gives
  `∑ x = ∑ y`, so `∑ g (x i) = ∑ g (y i)`: the function is Schur-convex (and Schur-concave) on
  `ℝⁿ`. But `g` is not convex on `ℝ`: a convex function on an open interval is continuous
  (Mathlib: `ConvexOn.continuousOn` on an open set), while `g` is discontinuous. No finite
  cardinality rescues the statement, and openness and order-connectedness of `I` do not help.

So the equivalence fails both for small index types and, for every `card ι ≥ 2`, for
non-regular `g`.

The corrected statement, checked myself. Let `I` be order-connected, `2 ≤ card ι`, and `g`
continuous on `I`, with `x ↦ ∑ g (x i)` Schur-convex on `Iⁿ`. Fix `a, b ∈ I` and two indices
`i ≠ j`; let `y` have `y i = a`, `y j = b` and all other entries equal to `a`, and let `x` agree
with `y` except `x i = x j = (a + b) / 2`. Both lie in `Iⁿ` (`I` is an interval), and `x ≺ y`:
`x` is the image of `y` under the doubly stochastic matrix `(1 + P) / 2`, `P` the transposition of
`i` and `j` (4.2). Schur-convexity gives `2 g ((a + b) / 2) ≤ g a + g b` after cancelling the
common terms: `g` is midpoint-convex on `I`. A midpoint-convex function satisfies the convexity
inequality at dyadic weights by induction, and continuity on `I` extends it to all weights in
`[0, 1]`, so `g` is convex on `I`. Without a regularity hypothesis only midpoint convexity (indeed
only the transfer inequality `g (a + δ) + g (b − δ) ≤ g a + g b`) follows, as the additive example
shows.

From the reporter (data, in the pull request body of TauCetiProject/TauCeti#62569): the same two
counterexamples and the same repair (`2 ≤ card ι`, `g` continuous); the pull request leaves the
target unproved and proves the true direction only in the form `ConvexOn.schurConvexOn`. I rely on
none of its declarations for the verdict.

Source. The README cites Marshall–Olkin–Arnold, 3.C.1, p. 92, for the equivalence. The source is
not in this worker's extraction, so I could not read it at the locator. From memory, 3.C.1 is the
one-directional statement (convex `g` gives a Schur-convex sum), and the converse is the separate
item 3.C.1.c on the same pages, stated for continuous `g`; the person correcting the roadmap
should confirm that locator before citing it.

## Correction

`TauCetiRoadmap/MeansMajorizationAndDiscreteInequalities/README.md`, Layer 5, section 5.1, prose
target "Separable functions". Restate it as two statements:

- For `I ⊆ ℝ` order-connected and `g` convex on `I`, `x ↦ ∑ g (x i)` is Schur-convex on `Iⁿ`, on
  every finite index type; this is 4.3 in this vocabulary (Marshall–Olkin–Arnold, 3.C.1, p. 92).
- Conversely, if `2 ≤ card ι`, `I` is order-connected, `g` is continuous on `I` and
  `x ↦ ∑ g (x i)` is Schur-convex on `Iⁿ`, then `g` is convex on `I`. Hence, under these
  hypotheses, Schur-convexity of the sum on `Iⁿ` is equivalent to convexity of `g` on `I`. The
  locator for the converse is to be checked in the source (expected: Marshall–Olkin–Arnold,
  3.C.1.c).

The section's proof route should gain the converse's argument: averaging two coordinates is a
doubly stochastic image, so Schur-convexity gives midpoint convexity, and continuity upgrades it
to convexity. The section's Examples may record the two negative controls: on a one-element index
type every function is Schur-convex (so `g t = −t ²` is admitted), and for `card ι ≥ 2` a
discontinuous additive `g` gives a Schur-convex sum with `g` not convex.

No other item changes: 4.3 (Karamata and its characterisation over all convex `φ`), the
Schur–Ostrowski pin, the entropy targets of Layer 5 and the Examples of Layer 5 use only the true
direction. `Suggested.lean` is unaffected.
