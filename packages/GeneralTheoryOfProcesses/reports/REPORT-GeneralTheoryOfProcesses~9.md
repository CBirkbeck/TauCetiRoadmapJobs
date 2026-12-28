Triage (claude) of REPORT-GeneralTheoryOfProcesses~9 at eb05099
Verdict: confirmed

## Evidence

What the roadmap asserts. The anchor is still on main, in `TauCetiRoadmap/GeneralTheoryOfProcesses/README.md`,
Layer 4, §4.2 target 5 (*Basic API of the classes*): "On a locally finite order with its order
topology (for example `ℕ`), every path is càdlàg and every process has finite variation
(`isCadlag_of_locallyFiniteOrder`, `hasFiniteVariation_of_locallyFiniteOrder`)." The sentence puts
no condition on the values. The class it speaks of is fixed by the Definitions of the same section:
"*Finite variation* (`HasFiniteVariation X`, a structure). `X : ι → Ω → E`, `E` a pseudo-emetric
space: every path is right-continuous and has locally bounded variation on `ι`". The pin agrees:
`TauCetiRoadmap/GeneralTheoryOfProcesses/Suggested.lean`, section `FiniteVariationDefs`, declares
`HasFiniteVariation` under `[PseudoEMetricSpace E]` with fields `isRightContinuous` and
`locallyBoundedVariationOn : ∀ ω, LocallyBoundedVariationOn (X · ω) univ`. So target 5, read with
its own definitions, claims finite variation for every process with values in any pseudo-emetric
space. `Suggested.lean` does not state `hasFiniteVariation_of_locallyFiniteOrder`, so only the
README is affected.

What I checked myself.

- Pinned Mathlib, `Mathlib/Topology/EMetricSpace/BoundedVariation.lean`: `eVariationOn f s` is the
  supremum over monotone sequences `u` in `s` of `∑ edist (f (u (i+1))) (f (u i))`;
  `BoundedVariationOn f s` is `eVariationOn f s ≠ ∞`; `LocallyBoundedVariationOn f s` is bounded
  variation on `s ∩ Icc a b` for all `a, b ∈ s`.
- The counterexample, by hand. Let `E = {x, y}` with `edist x x = edist y y = 0` and
  `edist x y = edist y x = ∞`. This is an extended metric: symmetry is clear and the triangle
  inequality `edist p r ≤ edist p q + edist q r` holds because, when `p ≠ r`, one of the two terms
  on the right is `∞`. Take `ι = ℕ`, any nonempty `Ω`, and `X_0 = x`, `X_1 = y` (any values after).
  The sequence `u_0 = 0`, `u_i = 1` for `i ≥ 1` is monotone in `Icc 0 1`, and its sum with one term
  is `edist (X_1) (X_0) = ∞`. So `eVariationOn (X · ω) (univ ∩ Icc 0 1) = ∞`,
  `LocallyBoundedVariationOn (X · ω) univ` fails, and `HasFiniteVariation X` is false. The
  statement of target 5 is false as written.
- The half about càdlàg paths is not affected: a locally finite linear order with its order
  topology is discrete, so every path is right-continuous and has left limits, whatever the values.
- The exact condition. On a locally finite order every `Icc a b` is finite, so the variation of a
  path `f` on `[a, b]` is the sum of `edist (f s) (f s')` over consecutive points `s < s'` of
  `[a, b]` (the triangle inequality shows that the full chain is the largest sum). It is finite if
  and only if these distances are finite, and it is at least `edist (f a) (f b)`. Hence a process
  on a locally finite order has finite variation if and only if, for every `ω`, any two values of
  the path `t ↦ X_t(ω)` are at finite distance. In a pseudometric space this always holds.
- The other two sentences of Layer 4 with the same wording are in a normed context and are true
  there: the layer introduction ("On `ℕ`, every process has finite variation, the Stieltjes integral
  is the discrete martingale transform `∑ B(V_k, A_k − A_{k−1})`") and the first Check of §4.2
  (`Var(X)_n = ∑ ‖X_k − X_{k−1}‖`). They need no change beyond, at most, saying "normed values".

What I take from the reporter (read as data in the merged commit `fd99a11` of
`TauCetiProject/TauCeti`, newer than the pin; the pinned Tau Ceti has no `HasFiniteVariation`):
the declaration `TauCeti.hasFiniteVariation_of_locallyFiniteOrder` in
`TauCeti/Probability/Process/FiniteVariation.lean` is stated for `{F : Type*} [PseudoMetricSpace F]`,
with a docstring that gives the same counterexample. I did not elaborate it; the verdict rests on
the hand computation above, not on that declaration.

## Correction

`TauCetiRoadmap/GeneralTheoryOfProcesses/README.md`, Layer 4, §4.2 (*Processes of finite
variation*), target 5 (*Basic API of the classes*). Restate the sentence on locally finite orders
so that the two claims carry their own hypotheses:

- On a locally finite order with its order topology (for example `ℕ`), every path, with values in
  any topological space, is càdlàg (`isCadlag_of_locallyFiniteOrder`).
- On such an order, a process with values in a pseudo-emetric space has finite variation if and
  only if, for every `ω`, any two values of its path are at finite distance; in particular every
  process with values in a pseudometric space (so every process with values in a seminormed group)
  has finite variation (`hasFiniteVariation_of_locallyFiniteOrder`, stated for a pseudometric
  space, as Tau Ceti now has it).

The pseudometric statement alone is enough for the roadmap's uses (the layer introduction, the
first Check of §4.2, and the discrete-time statements downstream, all with normed values); the
equivalence is the general form and may be added as a remark or a second name. The definition of
`HasFiniteVariation` for pseudo-emetric values stays as it is, and
`TauCetiRoadmap/GeneralTheoryOfProcesses/Suggested.lean` needs no change. Optionally, in the same
file, the layer introduction of Layer 4 and the first Check of §4.2 can say "every process with
normed values" in place of "every process".
