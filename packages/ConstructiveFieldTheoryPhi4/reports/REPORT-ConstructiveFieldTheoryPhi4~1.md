Triage (claude) of REPORT-ConstructiveFieldTheoryPhi4~1 at 3fe6229
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/ConstructiveFieldTheoryPhi4/README.md`, Conventions,
paragraph "Single-site measures": single-site measures are Borel probability measures on ℝ. §7.2
defines a reachability scheme for "a set 𝒞 of single-site measures" with `ρ_n ∈ 𝒞`, and names
`ReachabilityScheme` as the Lean form of that definition. The same paragraph says that 𝒞 is a set of
`MeasureTheory.Measure ℝ` in Lean; it does not say that the members or the `ρ_n` may fail to be
probability measures.

**What `Suggested.lean` pins.** `TauCetiRoadmap/ConstructiveFieldTheoryPhi4/Suggested.lean`,
`structure ReachabilityScheme (d : ℕ) (𝒞 : Set (Measure ℝ))`, has the fields `ρ`, `J`, `L`, `R`,
`mem`, `nonneg`, `one_le`, `tendsto_L`, `le_R`, `tendsto_R`, `isProbabilityMeasure` (of the box
Gibbs measures) and `integrable_sq`. No field and no condition on 𝒞 makes `ρ n` a probability
measure. The roadmap folder's README and `Suggested.lean` are unchanged between the commit the
reporter read (`980cf6c58585`) and main (`3fe6229`); only `PROGRESS.md` and `STATUS.md` differ.

**The counterexample, checked by hand against the pinned definitions.** Take `ρ n = 2 • δ₀` for all
n, any `J n ≥ 0`, any admissible `L`, `R`, and `𝒞 = {2 • δ₀}`. With N the number of sites of a box,
`Measure.pi (fun _ ↦ 2 • δ₀) = 2^N • δ_0` (a finite measure concentrated at the zero
configuration). `gibbsMeasure` is `(Measure.pi …).tilted (−H)`; the normalising integral is
`2^N · exp(0) = 2^N`, finite and nonzero, so the tilt is `δ_0` on `ℝ^V`, and `boxGibbs` (the map
under extension by zero) is the Dirac measure at the zero configuration of `ℝ^{ℤ^d}`. Hence
`isProbabilityMeasure` and `integrable_sq` hold and the structure is inhabited with a `ρ n` that is
not a probability measure. `blockSecondMoment` is then 0 although `ρ n ≠ δ₀`. This scheme is not a
reachability scheme in the sense of README §7.2 (its `ρ_n` is not a single-site measure of the
Conventions), so the structure does not encode the definition it is named for. The same happens for
every `c • ρ` with ρ a probability measure and `0 < c < ∞`, `c ≠ 1`: the Gibbs measures are those of
ρ.

**Extent of the defect.** I did not find that `exists_reachableField` is false as pinned: for a
finite nonzero `ρ n` the box Gibbs measures coincide with those of the normalised measure, and for
σ-finite `ρ n` stability on a box forces finiteness (the Boltzmann factor is at least 1 on the
configurations of constant sign, so `Z ≥ ρ([0,∞))^N` and `Z ≥ ρ((−∞,0])^N`). The defect is that
the pinned structure is strictly wider than the README definition, and that the Layer 1–3 results
which §7.3 cites for a scheme (`griffiths_first`, `griffiths_second`, `fkg_gibbs` and the other
finite-volume statements of `Suggested.lean`) all carry `[IsProbabilityMeasure ρ]`, which a scheme
as pinned cannot supply for `S.ρ n`; for a `ρ n` that is not σ-finite, the symmetry assertions of
`exists_reachableField` are outside what Mathlib's product-measure API (stated for σ-finite
factors) reaches. This is a missing hypothesis in the definition, not a false theorem.

**Taken from the reporter (read as data).** The merged Tau Ceti commit `4cdfd87` (pull request
21832), file `TauCeti/Probability/LatticeFieldTheory/Reachability/Basic.lean`: I read
`TauCeti.LatticeFieldTheory.ReachabilityScheme` there. It has the fields of the pinned structure
(under other field names, and with the coupling written `J n • nearestNeighborCoupling d`) plus
`isProbabilityMeasure_ρ (n : ℕ) : IsProbabilityMeasure (ρ n)`, and the field is used in
`Reachability/Basic.lean` and `Reachability/Structure.lean` to obtain the instance for `S.ρ n`.
The declaration is newer than the pin of `lake-manifest.json` (the pinned Tau Ceti has no
`ReachabilityScheme`). The reporter's sentence that the block second moment vanishing for
`2 • δ₀` is "against §7.1" is imprecise: the §7.1 fact is stated for single-site measures, which
are probability measures by the Conventions, so the README is consistent; the fault is only in
`Suggested.lean`.

## Correction

Layer 7, item 7.2, file `TauCetiRoadmap/ConstructiveFieldTheoryPhi4/Suggested.lean`: the structure
`ReachabilityScheme` should require every single-site measure of the scheme to be a probability
measure, by an additional field `∀ n, IsProbabilityMeasure (ρ n)` (the merged library calls it
`isProbabilityMeasure_ρ`), placed after `mem`; its docstring should say that the `ρ_n` are
single-site measures in the sense of the Conventions, that is, Borel probability measures in 𝒞.
The dependent declarations `ReachabilityScheme.fieldLaw`, `ReachabilityScheme.HasLimitLaw`,
`ReachabilityScheme.Converges` and `exists_reachableField` keep their statements.

Layer 7, item 7.2, file `TauCetiRoadmap/ConstructiveFieldTheoryPhi4/README.md`: no mathematical
change. The sentence explaining that 𝒞 is a set of `MeasureTheory.Measure ℝ` in
`ReachabilityScheme` may add that the structure records separately that each `ρ_n` is a probability
measure, so that members of 𝒞 that are not probability measures never occur in a scheme.
