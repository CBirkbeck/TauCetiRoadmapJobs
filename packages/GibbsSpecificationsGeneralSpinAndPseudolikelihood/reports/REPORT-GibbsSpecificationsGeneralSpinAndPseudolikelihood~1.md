Triage (claude) of REPORT-GibbsSpecificationsGeneralSpinAndPseudolikelihood~1 at 13ba3b9
Verdict: rejected

## Evidence

**What the roadmap asserts.** In `TauCetiRoadmap/GibbsSpecificationsGeneralSpinAndPseudolikelihood/Suggested.lean`
(Layer 4, target 4.1) `ChainConfig E` abbreviates `FullShift (Multiplicative ℤ) ℤ E`, where
`FullShift Γ I S` is the coercion to a type of `Subshift.univ Γ I S`, the subshift whose carrier
is `Set.univ`. `IsStationaryMarkovChain P μ` asks for a stationary probability vector `α` of `P`
with the window probabilities of Georgii (3.3), and `existsUnique_isStationaryMarkovChain` says a
stochastic matrix with positive entries on a finite nonempty `E` has exactly one such probability
measure. The file between the reporter's commit `ee5214c45779` and main `13ba3b9` is unchanged
(only `PROGRESS.md` and `STATUS.md` of the folder differ), so the anchor is read as the reporter
read it.

**The pin is not unprovable.** Checked myself:

- The statement is well formed in its own file. `Subshift`, `Subshift.univ`, `FullShift` and
  `toFullShift` are declared in the file's first section, and its header and the README
  (Conventions; Layer 4 preamble; the list of local copies) say they are local copies of the
  conventions of GibbsMeasuresAndTheIsingModel, which takes them from
  DimerModelsAndLozengeTilings 4.4–4.5. Stating prototypes on declared local copies of a
  supplier's definitions is what `Suggested.lean` is for; the prototypes live in the roadmap's
  namespace and are not expected to exist verbatim on Tau Ceti main.
- The statement is true. The coercion `Subtype.val` from `ChainConfig E` to `ℤ → E` is a
  measurable equivalence (the carrier is `Set.univ` and the σ-algebra is the subtype one), so
  `μ ↦ μ.map Subtype.val` is a bijection between measures on `ChainConfig E` and on `ℤ → E`
  that preserves total mass and sends the event `{ω | ∀ k, ω.1 (i + k) = x k}` to
  `{ω | ∀ k, ω (i + k) = x k}`. Hence the pinned theorem is equivalent to the same statement on
  `ℤ → E`, which is the classical one: positivity gives a unique stationary probability vector
  (Perron), the window probabilities (3.3) are consistent and extend to one probability measure,
  and windows form a generating π-system, which gives uniqueness.
- The reporter's own account agrees with this: it says the pinned prototype restated on `ℤ → E`
  is closed by `TauCeti.existsUnique_isStationaryMarkovChain`. The description of
  https://github.com/TauCetiProject/TauCeti/pull/56049 (read as data; the file
  `TauCeti/Probability/Gibbs/MarkovChain.lean` is newer than the pin) says the same and lists the
  change of carrier as a deviation of the implementation, not as a falsity of the statement. So
  nothing named under "refutes" is refuted; the two declarations named are the roadmap's own
  prototypes.

**The premise "main has no full shift" is not accurate.** In the pinned Tau Ceti (`f98bd9c`),
`TauCeti/Dynamics/SymbolicDynamics/Subshift.lean` declares `TauCeti.Subshift Γ I S` with the same
three fields as the local copy and an instance `Top (Subshift Γ I S)` whose carrier is `univ`
(with `mem_top`, `coe_top`, `measurableSet_coe_top`);
`TauCeti/Probability/Gibbs/Specification.lean` declares `TauCeti.Specification X`, and
`TauCeti/Probability/Gibbs/Potential/Specification.lean` already builds
`gibbsSpecification : Specification (⊤ : Subshift Γ I S)`. The roadmap's `Subshift.univ Γ I S`
is `(⊤ : TauCeti.Subshift Γ I S)` and `ChainConfig E` is its type of points, so the pinned
statement can be stated on main word for word, with `ω.1 (i + k)`, on
`Measure (⊤ : Subshift (Multiplicative ℤ) ℤ E)`. Only the names `Subshift.univ`, `FullShift`,
`toFullShift`, `ChainConfig` are absent from the pinned Tau Ceti and Mathlib (grep of both); the
objects are not.

**Conclusion.** The anchor is a correct definition, the two targets typed on it are correct and
provable, and the choice of carrier (points of the full subshift rather than bare functions) is
the roadmap's convention, shared with its suppliers and needed so that 4.2–4.3 speak of
`Specification (Subshift.univ (Multiplicative ℤ) ℤ E)` and Gibbs measures on the same type. The
implementation's choice of `ℤ → E` is a deviation of the Tau Ceti pull request, bridged by the
measurable equivalence above; it does not make the roadmap wrong.

**Note for whoever closes the issue (not part of the verdict).** The local copies in the first
section of `Suggested.lean` now duplicate declarations present in the pinned Tau Ceti
(`TauCeti.Subshift`, its `⊤`, `TauCeti.Specification`). A later refresh of the file could import
them in place of the copies; that is a housekeeping matter the report does not raise and it does
not change any statement.
