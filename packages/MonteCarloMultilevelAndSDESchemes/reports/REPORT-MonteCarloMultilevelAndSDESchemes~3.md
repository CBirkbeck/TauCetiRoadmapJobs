Triage (claude) of REPORT-MonteCarloMultilevelAndSDESchemes~3 at bf45ba1
Verdict: rejected

## Evidence

**What the roadmap asserts.** The anchor is the definition `IsFilteredBrownian` in the section
`LocalCopies` of `TauCetiRoadmap/MonteCarloMultilevelAndSDESchemes/Suggested.lean`:
`IsBrownianReal B P ∧ StronglyAdapted F B ∧` independence of every increment `B t - B s`, `s ≤ t`,
from `F s`. The file header ("Local copies") and
`TauCetiRoadmap/MonteCarloMultilevelAndSDESchemes/README.md` (Conventions; "§1.3:
`IsFilteredBrownian`, copied verbatim") declare it a verbatim copy of the definition of the same
name in the StochasticCalculus roadmap, §1.3. The §3.1 prototype the report concerns is
`integral_isMultipleItoIntegral_eq_zero`: for a probability measure, coordinates `W j` each
satisfying `IsFilteredBrownian F P (W j)`, a strongly progressive `g` with `|g t ω| ≤ C`
everywhere, a multi-index with at least one nonzero component, and `J` a multiple Itô integral of
`g` for it, `∫ J t dP = 0` (Kloeden–Platen, Lemma 5.7.1, p. 190). The folder
`TauCetiRoadmap/MonteCarloMultilevelAndSDESchemes/` is unchanged between the reporter's commit
`65288f1281cd` and main `bf45ba1` (empty diff), so the anchor is read as the reporter read it.

**The name is not stale.** Checked myself:

- The name the anchor copies still exists where the roadmap says it does:
  `TauCetiRoadmap/StochasticCalculus/Suggested.lean` on main declares `IsFilteredBrownian` under
  Layer 0 with the same body, token for token. A local copy that agrees with its supplier
  roadmap is not a stale name. The roadmap imports the vocabulary of its supplier roadmap by name
  and section; it does not claim that a declaration called `IsFilteredBrownian` exists in Tau
  Ceti, and the pinned Tau Ceti has none (grep of the pin: only
  `TauCeti.Probability.IsFilteredPreBrownianReal`, in
  `TauCeti/Probability/BrownianMotion/Filtered.lean`).
- The local definition implies the library's. In the pin, `IsFilteredPreBrownianReal ℱ W P`
  extends `IsPreBrownianReal W P` with `Adapted ℱ W` and independence of `W t - W s` from `ℱ s`
  for `s ≤ t`; Mathlib's `IsBrownianReal` extends `IsPreBrownianReal`
  (`Mathlib/Probability/BrownianMotion/Basic.lean`), strong adaptedness of a real process gives
  adaptedness, and the increment σ-algebra is the same comap. So `IsFilteredBrownian F P B`
  gives `IsFilteredPreBrownianReal F B P`; the roadmap's hypothesis is the stronger one (it adds
  almost sure path continuity), and a theorem proved from the pre-Brownian hypothesis proves the
  prototype.
- The prototype is true as stated. By hand: before the first noise component the integral is an
  iterated time integral of a function bounded by `C`, so bounded by `C s^k` on `[0, t]`; at a
  noise component the predictable representative agrees with a process whose second moment is
  bounded on `(0, t] × Ω`, so the Itô integral is the `L²` one, has mean zero and bounded second
  moment (Itô isometry); a later time integral preserves mean zero by Fubini and the second-moment
  bound by Cauchy–Schwarz; a later noise integral again has mean zero. Induction on the
  multi-index gives the claim once one noise component has occurred.
- The reporter's account agrees and claims no error: it says the prototype "follows from this
  generalisation". The merged theorem (diff of
  https://github.com/TauCetiProject/TauCeti/pull/72776, read as data; newer than the pin)
  is `TauCeti.Probability.integral_isMultipleItoIntegral_eq_zero_of_ae_abs_le`, with hypotheses
  `∀ j, j.succ ∈ α → IsFilteredPreBrownianReal ℱ (W j) P`, `∀ᵐ ω ∂P, ∀ s ≤ t, |g s ω| ≤ C`, a
  nonzero component in `α`, and `IsMultipleItoIntegral ℱ P W g α J`; conclusion `∫ J t dP = 0`.
  Each hypothesis is implied by the prototype's (previous item; the everywhere bound gives the
  almost-everywhere bound up to `t`), and main's `IsMultipleItoIntegral` has the same three
  constructors as the roadmap's. Nothing is listed under "refutes".

**Conclusion.** The differences (pre-Brownian instead of Brownian and only for the coordinates
that occur, no progressive measurability of `g`, an almost-everywhere bound up to the horizon, no
probability instance) are generalisations made by the implementation. Stating a prototype on a
declared local copy of the supplier roadmap's definition, with stronger hypotheses than the
library later needs, is a choice the roadmap may make; the same point was settled for the Layer 5
prototypes in `packages/MonteCarloMultilevelAndSDESchemes/reports/REPORT-MonteCarloMultilevelAndSDESchemes~1.md`.
A person revising the roadmap for another reason may note in §3.1 that only the pre-Brownian part
of `IsFilteredBrownian` is used for Lemma 5.7.1; whether StochasticCalculus §1.3 should itself be
restated on `TauCeti.Probability.IsFilteredPreBrownianReal` is a question for that roadmap, not
an error of this one.
