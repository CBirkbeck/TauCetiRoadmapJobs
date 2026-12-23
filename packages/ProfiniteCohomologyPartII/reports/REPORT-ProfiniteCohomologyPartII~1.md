Triage (claude) of REPORT-ProfiniteCohomologyPartII~1 at a35ad16
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is the last sentence of the statement of §2.2 (Layer 2,
"The action formula") of `TauCetiRoadmap/ProfiniteCohomologyPartII/README.md`, still present on main.
The layer opens with "Throughout, `p` is prime, `R = 𝔽_p`, `n ≥ 2` and `U = Uₙ₊₁(𝔽_p)`", and §2.2
adds no further restriction on `n`. So the sentence asserts, for every `n ≥ 2`, that the action of
`A = U/U¹` on `B = U¹/U³` induced by conjugation is not the trivial action. Other items of the
roadmap restrict `n` when they need to (§2.3 says "For `n ≥ 3`"; the Conventions impose `n ≥ 3` only
in Layers 7–10), so the layer's `n ≥ 2` is the range that applies here.

**The case `n = 2`, checked by hand.** Two independent arguments, both mine.

- By the roadmap's own items: §1.4 proves that the corner subgroup `{e₀ₙ(t)} = U^{n−1}` is the centre
  of `U`. For `n = 2` this is `U¹`, and `U³ = 1`, so `B = U¹ = Z(U₃(𝔽_p))` (the first check of §2.1
  says the same: "`U¹` is the corner and `B = 𝔽_p`, spanned by `e₀₂`"). Conjugation by any element
  of `U` fixes a central element, so every `a ∈ A` acts as the identity on `B`.
- By the formula of §2.2 itself: the adjacent generators are `e₀₁` and `e₁₂` (`i ∈ {0, 1}`), and the
  only basis vector is `e_kl = e₀₂`. The first case needs `i + 1 = k = 0`, the second needs
  `i = l = 2`; neither index is an adjacent generator, so both generators fall in the "otherwise"
  case and fix `e₀₂`. The generators generate `A`, so the action is trivial.

Hence the sentence is false at `n = 2`, a value the layer includes.

**The case `n ≥ 3`, checked by hand.** The position `(0, 3)` exists, `e₀₃` has distance three and is
a nonzero basis vector of `B`, and the second case of the formula gives `e₂₃ · e₀₂ = e₀₂ − e₀₃`
(the roadmap's own check in §2.2); equally the first case gives `e₀₁ · e₁₃ = e₁₃ + e₀₃`. Since
`1 ≠ 0` in `𝔽_p`, the action is not trivial. So the action is nontrivial exactly when `n ≥ 3`.

**Scope of the defect.** The displayed formula of §2.2, its three checks, and §§2.1, 2.3–2.5 are
unaffected: the formula is correct at `n = 2` (it gives the trivial action there). `Suggested.lean`
has no declaration stating nontriviality of this action (no match for `stabilizerRep`, "not trivial"
or "nontrivial"), so no pinned statement changes. No later item that I read in Layers 1–2 uses
nontriviality at `n = 2`; the layers that use the action in earnest (7–10) assume `n ≥ 3`.

**Taken from the reporter, as data.** The linked pull request (TauCeti #60251) states
`TauCeti.UpperUnitriangularGroup.stabilizerRep_eq_trivial_iff`: with `[Nontrivial R]`,
`stabilizerRep R n = Representation.trivial R _ _ ↔ n ≤ 2`. I read the statement and its proof
sketch in the pull request's diff (it is newer than the pin; the name is not in the pinned Tau
Ceti); the nontriviality direction uses `e₀₁(1) · e₁₃ = e₁₃ + e₀₃`, the same witness as above. It
agrees with the hand computation; the verdict rests on the hand computation, not on the name.

## Correction

Layer 2, §2.2 of `TauCetiRoadmap/ProfiniteCohomologyPartII/README.md`: restate the final sentence of
the statement so that it is true over the layer's range `n ≥ 2`. In substance:

> The action of `A` on `B` is trivial for `n = 2`, where `B` is the central corner `⟨e₀₂⟩` and no
> adjacent generator moves it, and is not trivial for every `n ≥ 3`, although `B` is abelian:
> `e₂₃ · e₀₂ = e₀₂ − e₀₃` (equivalently `e₀₁ · e₁₃ = e₁₃ + e₀₃`), and `e₀₃ ≠ 0` in `B`.

Optionally add to the checks of §2.2 the boundary case: for `n = 2` both `e₀₁` and `e₁₂` fix `e₀₂`,
so the action is trivial. The item may name the library statement
`TauCeti.UpperUnitriangularGroup.stabilizerRep_eq_trivial_iff` (trivial exactly when `n ≤ 2`, over a
nontrivial ring) once the pin contains it. Nothing else changes: the action formula, the other
items of Layer 2, and `Suggested.lean` stay as they are.
