Triage (claude) of REPORT-SpecialFunctionsRankOneSymmetricSpaces~1 at e199baa
Verdict: rejected

## Evidence

The report does not claim that the pinned definition or either pinned theorem is false. Its claim is
that the pin "cannot be stated verbatim on main" of Tau Ceti because the principal-branch API
(`IsEulerContinuation`, `regularizedGaussHypergeometric`, `gaussHypergeometric`) is not yet in Tau
Ceti. That is a prerequisite not yet built, not an error of the roadmap.

What I checked myself.

1. The pin is statable as written. `TauCetiRoadmap/SpecialFunctionsRankOneSymmetricSpaces/Suggested.lean`
   does not import those names from Tau Ceti: it defines `eulerIntegral`, `IsEulerContinuation`,
   `regularizedGaussHypergeometric` and `gaussHypergeometric` itself, in its section "Local copies of
   supplier definitions", and its header says they are verbatim copies of
   SpecialFunctionsHypergeometric (Layer 1). I compared them with
   `TauCetiRoadmap/SpecialFunctionsHypergeometric/Suggested.lean` (`IsEulerContinuation`,
   `regularizedGaussHypergeometric`, `gaussHypergeometric`): the same definitions. The anchor
   `def harishChandraSeries` uses only these local definitions and Mathlib, so it needs nothing from
   Tau Ceti. The definitions belong to the supplier roadmap, which also pins `exists_isEulerContinuation`
   and `IsEulerContinuation.eq`; importing a supplier's object by local copy is the roadmap's
   declared convention, and the supplier is earlier in the merge order. The pinned Tau Ceti
   (`f98bd9c`) already has `Complex.eulerIntegral` with the same body
   (`TauCeti/Analysis/SpecialFunctions/Hypergeometric/EulerIntegral/Basic.lean`), as the report says;
   only the continuation is missing there.

2. The pinned statements are true, so the pin is provable once the supplier's Layer 1 is in place.
   - A continuation `G` is unique on the cut plane: for fixed `b` with `Re b > 0`, `c ↦ G a b c z`
     is entire and equals the Euler integral on `Re c > Re b`, so it is determined for every `c`;
     then for any fixed `c`, `b ↦ G a b c z` is entire and determined on `Re b > 0`, so everywhere.
     The regularized Gauss series is such a continuation on the unit disc, so for `‖z‖ < 1`
     `regularizedGaussHypergeometric a b c z` is the regularized series (given existence, the
     supplier's `exists_isEulerContinuation`).
   - `jacobiOperator_harishChandraSeries` is pinned for `0 < t`: there `cosh⁻² t ∈ (0, 1)`, so
     `1 - z` is in the slit plane and `z` is in the unit disc, and the value is
     `(2 cosh t)^{iλ-ρ} Γ(1 - iλ) 𝐅(…; cosh⁻² t)`, which satisfies the Jacobi equation by Gauss's
     equation (DLMF 15.9.14, 15.10.1); at `iλ ∈ {1, 2, …}` Mathlib's `Γ(1 - iλ) = 0` and both sides
     are `0`, as the docstring says.
   - `tendsto_harishChandraSeries` assumes `iλ ≠ k + 1`, so `Γ(c) 𝐅(a, b; c; 0) = 1` at
     `c = 1 - iλ`, and `(2 cosh t)^{iλ-ρ} e^{(ρ-iλ)t} → 1`; the limit is `1`.
   The only point where the pinned body and the worker's body differ is `t = 0` (argument `1`,
   pinned junk `0`), which neither theorem evaluates (`0 < t`, and a limit at `+∞`).

3. What the worker built (read in the description of TauCeti pull request 57532, as data):
   `Complex.harishChandraSeries` with `Γ(1 - iλ) · Complex.regularizedGaussHGFun` at `cosh⁻² t`,
   and the two theorems for it. By item 2 this is the pinned function for every `t ≠ 0`, so these
   are the pinned statements proved through a different presentation of the same function, not a
   correction of a wrong statement. Once the supplier's principal branch is in Tau Ceti with its
   agreement with the series on the unit disc, the pinned forms follow from the worker's theorems
   by rewriting.

Taken from the reporter and not re-verified: that the proofs in the pull request compile (it is
merged); I did not elaborate them.

Conclusion: the anchor is right as written, the roadmap's choice of the principal-branch function
(the supplier's object, valid for all `z` in the cut plane) over the unit-disc series is a choice it
may make, and nothing in `README.md` §0.3 or `Suggested.lean` needs changing.
