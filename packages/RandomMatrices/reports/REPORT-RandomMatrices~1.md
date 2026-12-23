Triage (claude) of REPORT-RandomMatrices~1 at 339c022
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/RandomMatrices/Suggested.lean`, Layer 6, theorem
`wigner_asymptotically_free` (unchanged between `e9b523001976` and `339c022`; only `PROGRESS.md`
and `STATUS.md` of the roadmap differ). Its hypotheses on the entries `ξ l ij : Ω → ℂ` and
`η l i : Ω → ℝ` are: `hindep` (`iIndepFun` of the whole family), `hint` (integrability of
`‖ξ l ij‖ ^ p` and `|η l i| ^ p` for every `p : ℕ`), `hbound` (uniform bounds on these integrals),
`hmean` (`∫ ξ = 0`, `∫ η = 0`) and `hvar` (`∫ ‖ξ‖ ^ 2 = 1`, `∫ η ^ 2 = 1`). No hypothesis mentions
measurability of `ξ l ij` or `η l i` themselves.

**Checked in the pinned Mathlib.**

- `ProbabilityTheory.iIndepFun` (`Mathlib/Probability/Independence/Basic.lean`, unfolding through
  `Kernel.iIndepFun`, `Kernel.iIndep`, `Kernel.iIndepSets` in
  `Mathlib/Probability/Independence/Kernel/IndepFun.lean` and `.../Kernel/Indep.lean`) says only:
  for every finite set `s` of indices and sets `f i` in the comap σ-algebra of the `i`-th function,
  `P (⋂ i ∈ s, f i) = ∏ i ∈ s, P (f i)`. The sets need not be measurable in `Ω`; `P` is then the
  outer measure. No measurability of the functions is imposed.
- `MeasureTheory.Integrable f μ` is `AEStronglyMeasurable f μ ∧ HasFiniteIntegral f μ`
  (`Mathlib/MeasureTheory/Function/L1Space/Integrable.lean`), so `hint` gives a.e. strong
  measurability of the norms only.
- `MeasureTheory.integral_non_aestronglyMeasurable`
  (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`): the integral of a function that is not
  a.e. strongly measurable is `0`. So `hmean` holds for free for such entries.
- The two other Wigner pins of the same file (`wigner_semicircle_ae`,
  `wigner_extreme_eigenvalues_ae`) do carry measurability, through `HasLaw` (its field
  `aemeasurable`). The omission is particular to `wigner_asymptotically_free`. The README's own
  convention (Conventions, item on random matrices: public random matrices are measurable maps,
  a.e. measurability where it suffices) is the one the pin fails to state.

**The pin is false as written, not only underivable (my own counterexample; the reporter claims
only that it cannot be derived).** Take `k = 1`, `Ω = [0,1]` with Lebesgue measure `P`. Let `I` be
the countable index set `StrictUpper ⊕ ℕ` and `D ⊆ {±1}^I` the countable set of sign patterns with
only finitely many `-1`. By the usual transfinite construction (enumerate the continuum many closed
sets of positive measure, each of cardinality continuum, and pick from the `α`-th one new points
`x_{α,d}`, one for each `d ∈ D`; put `x_{α,d}` into `W_d` and all remaining points into one fixed
`W_{d₀}`) there is a partition `Ω = ⨆_{d ∈ D} W_d` in which every `W_d` meets every closed set of
positive measure, hence has outer measure `1`. Define `Φ : Ω → D` by `Φ ω = d` on `W_d`, and let
each entry `ξ ij`, `η i` be the corresponding coordinate of `Φ`, a function with values in `{±1}`.

- `hint`, `hbound`, `hvar`: `‖ξ ij‖ ^ p = 1`, `|η i| ^ p = 1`, `η i ^ 2 = 1` are constants; take
  `C = 1`.
- `hindep`: a set in the comap σ-algebra of one entry is `∅`, `Ω`, `{entry = 1}` or
  `{entry = -1}`. For a finite set of distinct indices and such sets, if one is `∅` both sides are
  `0`; otherwise the intersection is the preimage under `Φ` of a nonempty cylinder, which contains
  some `d ∈ D` (finitely many prescribed signs, the rest `+1`), so it contains `W_d` and has outer
  measure `1`; each factor is `1` for the same reason. Both sides are `1`.
- `hmean`: `{ξ ij = 1}` and `{ξ ij = -1}` are complementary sets both of outer measure `1`, so
  `ξ ij` is not a.e. equal to a measurable function (a measurable `g` would give
  `P (g = 1) = P (g = -1) = 1`). Hence `ξ ij`, and likewise `η i`, is not a.e. strongly measurable
  and its integral is `0` by `integral_non_aestronglyMeasurable`.
- Conclusion fails at every `ω`: for `Φ ω = d` with all `-1` at positions inside the top-left
  `m × m` corner, the Wigner matrix `X` of size `N = n + 1 > m` is `N^{-1/2}` times the all-ones
  matrix changed in at most `m²` entries of the corner. With `u = N^{-1/2}(1,…,1)`, the vector
  `√N · X u · √N` has at least `N - m` coordinates equal to `N`, so `‖X u‖² ≥ N - m`, and
  `tr(X⁴) = ‖X²‖_F² ≥ (uᵀX²u)² = ‖X u‖⁴ ≥ (N - m)²`. The normalized-trace moment of the word
  `[0,0,0,0]` is therefore at least `(N - m)²/N → ∞`, so it converges to no `ψ (s 0 ^ 4)`. The
  exceptional set is all of `Ω`, of measure `1`.
- The remaining hypotheses are satisfiable: a standard semicircular element exists (the polynomial
  algebra `ℂ[X]` with the functional integrating against the semicircle law), and a one-element
  family is free. I did not elaborate this instance in Lean; it is the only part of the
  counterexample taken as standard rather than checked against a pinned declaration.

**Taken from the reporter, read as data.** The merged commit `23b08af` of `TauCetiProject/TauCeti`
contains `ae_tendstoInMoments_wignerMatrix`
(`TauCeti/Probability/RandomMatrix/Wigner/AsymptoticFreeness.lean`). I read its statement: it
replaces the integrability of the norms by `MemLp (ξ a ij) k P` and `MemLp (η a i) k P` for every
`k : ℕ`, keeps `iIndepFun` of the same family, the centring of `ξ` and the uniform moment bounds,
and concludes `TendstoInMoments` for the normalized traces. This confirms that the statement with
measurability is provable. (It is also more general than the pin: a countable family, variances
`s a`, no centring or variance condition on the diagonal. That is not part of this report.)

## Correction

`TauCetiRoadmap/RandomMatrices/Suggested.lean`, Layer 6, `wigner_asymptotically_free`: the entries
must be assumed a.e. strongly measurable. Restate `hint` as membership in every `L^p`:

    (hint : ∀ (p : ℕ) l ij i, MemLp (ξ l ij) p P ∧ MemLp (η l i) p P)

(equivalently, keep `hint` and add `∀ l ij, AEStronglyMeasurable (ξ l ij) P` and
`∀ l i, AEStronglyMeasurable (η l i) P`). The other hypotheses and the conclusion stay as they are.
The docstring's "with moments of every order" then reads "in `L^p` for every `p`, with moments
bounded uniformly in the matrix and the position".

`TauCetiRoadmap/RandomMatrices/README.md`, §6.5: the sentence introducing
`wigner_asymptotically_free` "with per-entry hypotheses" should say that the entries are a.e.
measurable random variables (in `L^p` for every `p`), in line with the roadmap's convention on
measurable random matrices. No other item changes; the completed item stays, restated.
