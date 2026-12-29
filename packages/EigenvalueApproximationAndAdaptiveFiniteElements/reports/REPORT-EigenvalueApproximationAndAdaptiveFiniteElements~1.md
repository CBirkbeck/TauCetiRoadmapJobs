Triage (claude) of REPORT-EigenvalueApproximationAndAdaptiveFiniteElements~1 at 6aef57d
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/EigenvalueApproximationAndAdaptiveFiniteElements/README.md`,
Layer 4, §4.2, item **Local efficiency** (`exists_residual_efficiency`), states
`η_K² ≤ C Σ_{K' ∈ ω_K} (‖∇(u - u_h)‖²_{K'} + |K'|^{2/d} dataOsc (k - 1) K' f)` for every piecewise
polynomial `u_h ∈ H¹₀(Ω)` of degree at most `k`, with no restriction on the dimension. The
Conventions quantify `C` before meshes and functions. The pin in
`TauCetiRoadmap/EigenvalueApproximationAndAdaptiveFiniteElements/Suggested.lean` is stated under
`variable {d : ℕ} [NeZero d]`, so it includes `d = 1`; `C` depends only on `σ lam Lam k` (and `d`),
and the only mesh hypothesis is `cellDiam (M.cell i) ≤ σ * cellInball (M.cell i)` for every cell.
The Checks of §4.2 treat `d = 1` as an intended case (the `(0, 1)` experiment and the item
"`residualIndicatorSq` for `d = 1`"). Between `bf9de10230f2` and `6aef57d` only one line of
`Suggested.lean` changed (pin bump); the README item is the same.

**Counterexample, checked by me against the pinned definitions** (`d = 1`, `k = 1`, so `hk` holds).

- Mesh: cells `K₁ = [-1, 0]`, `K₂ = [0, ε]`, `0 < ε`, `Ω = (-1, ε)`. It satisfies the two fields
  of `SimplicialMesh 1`: disjoint interiors, and the intersection `{0}` is the hull of a common
  vertex.
- Shape regularity: `cellDiam` and `cellInball = 2 * inradius` both scale linearly under
  similarities, and all 1-simplices are similar, so one `σ` serves every interval and every `ε`.
- Data: `A = D = 1` (so `lam = Lam = 1`), `f = 0`, `u = 0` (the weak solution), `u_h` the hat
  function with `u_h(-1) = u_h(ε) = 0`, `u_h(0) = 1`, which is in `H¹₀(Ω)`, with `q₁ = 1 + x`,
  `q₂ = 1 - x/ε` of degree `1`.
- Left side for `i = K₁`: in `residualIndicatorSq` the cell term is
  `cellSize² ∫ (f + div(∇q₁))² = 0`. `SimplicialMesh.neighbor` gives `some K₂` on the facet `{0}`
  (it lies in the closed cell `K₂`) and `none` on `{-1}`, so `normalFluxJump` is
  `1 · (q₁' - q₂') = 1 + 1/ε` at `0` and `0` at `-1`. With `μHE[0]` the counting measure (as the
  README's own `d = 1` check says) and `cellSize K₁ = 1`, `η_{K₁}² = (1 + 1/ε)²`.
- Right side: `facetPatch M K₁ = {K₁, K₂}`; `dataOsc 0 K f = 0` for `f = 0` (the infimum of
  nonnegative values, attained at `p = 0`); `∫_{K₁} |u_h'|² = 1`, `∫_{K₂} |u_h'|² = ε · ε⁻² = 1/ε`.
  The bound reads `(1 + 1/ε)² ≤ C (1 + 1/ε)`, i.e. `1 + 1/ε ≤ C`, which fails as `ε → 0`.

So the pinned statement, and the README item it formalizes, are false for `d = 1`.

**Why `d ≥ 2` is unaffected.** The proof of the cited results (Ern–Guermond II, Theorem 34.19;
Verfürth, Theorem 1.5) uses that cells sharing a facet have comparable sizes. For `d ≥ 2` this
follows from shape regularity and conformity: the shared facet contains an edge of both cells, and
an edge of a shape-regular simplex is comparable to its diameter. For `d = 1` a facet is a point
and carries no length, so shape regularity (vacuous for intervals) gives no comparison; the
standard one-dimensional estimate weights the jump by the smaller neighbouring length, whereas
`residualIndicatorSq` weights it by `cellSize` of the cell itself. This is my own reading of the
mathematics; the sources state the theorem for shape-regular families in the dimensions where
neighbour comparability holds.

**From the reporter (data).** The pull request TauCetiProject/TauCeti#71009 describes a proof of
the statement with the extra hypothesis `2 ≤ d` and without `1 ≤ k`; I read its description, not
its Lean files, and the verdict does not rest on it. The remark that `1 ≤ k` is not needed is not
an error of the roadmap: a stronger hypothesis is a choice the roadmap may make (at `k = 0` the
term `dataOsc (k - 1)` is `dataOsc 0` by truncated subtraction, so dropping it is harmless but
not required).

**Not reported, noted for the person correcting.** Reliability (`exists_residual_reliability`) is
not touched by this example. §6.2 lists 4.2 (efficiency) among its needs and its pin is also
stated for every `d` with `[NeZero d]`; whether its statement survives in `d = 1` was not examined
here, but its proof route through efficiency does not cover `d = 1` once 4.2 is corrected.

## Correction

Layer 4, §4.2, item **Local efficiency** (`exists_residual_efficiency`), in
`TauCetiRoadmap/EigenvalueApproximationAndAdaptiveFiniteElements/README.md` and the theorem of the
same name in `TauCetiRoadmap/EigenvalueApproximationAndAdaptiveFiniteElements/Suggested.lean`:

- Restate the item with a hypothesis that makes facet neighbours comparable. The form covering
  every dimension: for a shape-regular mesh in which `cellSize K ≤ κ · cellSize K'` whenever `K`
  and `K'` share a facet, the bound holds with `C` depending on `d`, `k`, `σ`, `κ` and the
  ellipticity constants; for `d ≥ 2` such a `κ` exists depending only on `d` and `σ`, so the
  hypothesis is dropped there and the statement is the present one under `2 ≤ d`. If only one
  theorem is pinned, pin the present statement with the added hypothesis `2 ≤ d` (the form the
  linked pull request reports proving) and say in the README that `d = 1` needs the grading
  constant `κ`.
- Add to the Checks of §4.2 the negative control above: cells `[-1, 0]`, `[0, ε]`, `u = f = 0`,
  hat function `u_h`, `η² = (1 + 1/ε)²` against `C (1 + 1/ε)`.
- The existing `d = 1` checks stay as they are: the uniform-mesh experiment on `(0, 1)` has
  `κ = 1` and remains valid, and the formula for `residualIndicatorSq` in `d = 1` is a statement
  about the definition, not about efficiency.
- §6.2 "Needs" line: record that the use of 4.2 there is under the same hypothesis (`2 ≤ d`, or the
  grading constant in `d = 1`), and check the pinned statement of 6.2 for `d = 1` accordingly.
