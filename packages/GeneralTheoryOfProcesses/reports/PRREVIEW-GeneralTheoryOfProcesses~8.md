# Review of GeneralTheoryOfProcesses (pull request #10411 at 84565d7)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 6 changed lines since `48c660c`. The corrected finite-variation statement and its infinite-distance counterexample hold, including in Lean probes against the pins; the dependency and section checks pass, and `Suggested.lean` elaborates. Changes are needed because both fingerprint entries classify a changed hypothesis as editorial. Two small corrections and two format notes concern untouched text only; no additional decision is requested of human reviewers.

## R01 (P2) — Both fingerprint entries must record the changed hypothesis as strengthened

The editorial classification carries completion forward after the statement available to consumers has changed. In `goals/fingerprint-changes/GeneralTheoryOfProcesses-0b5fa8e1.toml`, lines 6 and 14 classify §4.2 and item 4.2.5 as editorial. But `TauCetiRoadmap/GeneralTheoryOfProcesses/README.md`, lines 3254–3258, changes “every process has finite variation” to “every process with values in a pseudometric space has finite variation”. The definition at line 3191 permits pseudo-emetric values. For the two-point space with distinct points at distance ∞, the alternating path has variation ∞ on `[0,1]`; the former claim includes this path and the revised claim excludes it. This is a mathematical correction to a hypothesis, not an unchanged obligation expressed differently.

Keep the mathematical correction and change both entries to `kind = "strengthened"`, with notes recording the restriction and withdrawal of the unrestricted claim, so completion and dependent work are assessed against the corrected statement.

## C01 — Untouched text: README §§1.6–3.2 still contain broad source pointers

The earlier locator correction is not repaired: `TauCetiRoadmap/GeneralTheoryOfProcesses/README.md` still cites “He–Wang–Yan, Chapter 1” at line 1107, “Chapter VIII §2” at line 2062, and “Chapter V” at line 2789; the closed-martingale citation at line 1928 gives Diestel–Uhl without a numbered locator. The other previously identified pointers remain at lines 1434, 1766 and 2330. Exact result locators would make these statements easier to verify. This is for a separate change; no claim about the unavailable books' contents is made here.

## C02 — Untouched text: README §2.4 retains an unused null-augmentation dependency

The earlier dependency correction is not repaired. `TauCetiRoadmap/GeneralTheoryOfProcesses/README.md`, line 2299, still lists `TauCeti.Probability.Martingale.NullAugmentation`, although target 12's route at lines 2279–2292 uses first crossings on finite grids, and the other routes in this section do not augment a filtration. Removing that module from this needs line in a separate change would avoid scheduling an unused prerequisite; §2.6 has its own dependency.

## N01 — Untouched text: Suggested.lean and the README target lists retain their catalogue form

The earlier format note remains: `TauCetiRoadmap/GeneralTheoryOfProcesses/Suggested.lean` contains 144 admitted theorems, including API targets, and the README uses code font for undeclared proposed names. A separate cleanup could keep headline signatures and their necessary definitions in Lean and write undeclared proposals in prose. The naming convention at README lines 131–134 already distinguishes proposals from existing declarations, so the earlier claim of unavoidable name ambiguity is not retained.

## N02 — Untouched text: README's opening and Lean's provenance prose address implementers

The earlier style note remains: “**Take code from it.**” at `TauCetiRoadmap/GeneralTheoryOfProcesses/README.md`, line 58, and the copying directions in `Suggested.lean`, lines 39–44, describe how to work. The provenance section could carry those directions in a separate cleanup.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §4.2.5, finite variation on a locally finite linear order | Interval containing `m` ordered points, pseudometric values | Variation is the sum of `m−1` consecutive finite distances; this sum is `< ∞`. Empty and singleton intervals give `0`. | General Lean proof succeeds using finite intervals and discrete order topology. | Corrected hypothesis holds. |
| §4.2.5, càdlàg paths on the same order | Arbitrary path, including the infinite-distance two-point path | Both strict one-sided neighbourhood filters are `⊥`; right continuity and existence of left limits hold. | General Lean proof succeeds for arbitrary topological values. | No distance restriction needed for this clause. |
| §4.2.5, new counterexample; R01 | `X_n = a` for even `n`, `b` otherwise; `edist(a,b)=∞` | `[0,1]={0,1}`; variation equals `edist(a,b)=∞`; bounded variation requires `∞ ≠ ∞`, which is false. | Counterexample verified by `eVariationOn.pair` and a Lean probe. | Old pseudo-emetric claim is withdrawn. |
| §4.2.5, finite-distance and boundary controls | `X_n=n` in ℝ; horizons `0`, `1`, `2` | Variations are `0`, `1`, `1+1=2`; each is finite. | Horizons `0` and `1` also verified in Lean. | None. |
| §4.2 Checks and Layer 4's discrete-time use | Normed-valued path `0,1,0` | Variation on `[0,2]` is `1+1=2`, agreeing with the sum of increment norms. | Normed and Banach values satisfy the new restriction. | No downstream statement needs a broader value space. |

- Sources: 0 new literature locators; the seeded sample intersects the change only in §4.2.5, whose correction follows directly from the pinned variation definition and finite-set theorem. Other sampled targets are unchanged and unaffected.
- Pinned declarations opened: `eVariationOn`, `BoundedVariationOn`, `LocallyBoundedVariationOn`, `eVariationOn.pair`, `BoundedVariationOn.of_finite` in `Mathlib/Topology/EMetricSpace/BoundedVariation.lean`, lines 61, 66, 71, 441 and 493; `IsCadlag` and `Continuous.isCadlag` in `Mathlib/Topology/Order/Cadlag.lean`, lines 234 and 239; `DiscreteTopology.of_predOrder_succOrder` in `Mathlib/Topology/Order/OrderClosed.lean`, line 632.
- Relevant signatures: independently elaborated `#check @HasFiniteVariation` and `#check @HasFiniteVariation.mk`; the predicate retains its pseudo-emetric binder and requires right continuity and locally bounded variation. Three library signatures and five proof probes also elaborate; no declaration was changed.
- Automatic checks: the reported targeted build and supplier-gap check have no failure; direct elaboration exits successfully with exactly 144 `sorry` warnings and no other message. Dependency output: `depcheck: 158 roadmaps, 1088 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against 48c660cd03f8 (CYCLE, UNRESOLVED and HELD block)`.
- Citations and ownership: §4.2's needs line contains 14 internal section references and no supplier-roadmap citation; its library inputs and downstream normed-value uses remain compatible. Main and open scopes were compared as recorded below; no new object or supplier is introduced.
- Record and description: all five layers, all item ids and the entire Lean file are preserved; no unrelated file changes. The two fingerprint transitions are read as editorial and require R01. The pull request's title and description accurately describe the mathematical correction; `core = true` is present.
- Earlier review: no blocking findings to repair. C01 and C02 remain as quoted above; N01 remains in its catalogue aspect but its name-ambiguity rationale is not sustained; N02 remains. These are outside the six-line change and do not block it.
- Filed text: none found.

The unchanged headline targets are section theorems, predictable-time characterizations and jump exhaustion, Doob–Meyer decompositions, projections and martingale identities at predictable times, compensators, and the small-jump decomposition of local martingales. No headline or Lean theorem is added, removed or restated by this change; no new admitted theorem requires a padding probe.

Downstream use: the discrete-time finite-variation application, 3 clauses: locally finite time → §4.2.5; normed/Hilbert values → the standing conventions of SemimartingaleIntegration; bounded variation on each finite interval → the corrected §4.2.5. SemimartingaleIntegration's discrete-time Check at line 1347 uses norm increments, so finite distances are available.

Overlap check: read SemimartingaleIntegration, StochasticCalculus, BanachValuedMartingales, OptimalStopping and StochasticDifferentialEquationsWithJumps on main; also the first four at #6810 and BanachValuedMartingales at #10191. GeneralTheoryOfProcesses owns finite variation and the general process theory; SemimartingaleIntegration and StochasticCalculus explicitly consume it. BanachValuedMartingales owns discrete-time Banach-valued convergence and inequalities, cited by this roadmap; OptimalStopping owns finite-horizon optimization, and StochasticDifferentialEquationsWithJumps owns jump equations and consumes general martingale tools. Neither adds a competing finite-variation construction. The GeneralTheoryOfProcesses READMEs at #6810 and #10191 equal main's text, so neither contains a competing correction of this passage; no ids are dropped.

Source independence: changed passages only; 2 passages compared with 1 pinned source, Mathlib's bounded-variation definitions and finite-set result, with no copied exposition found. The changed passages contain 0 literature locators, so no literary source has a largest share within this change. No layer is added, removed or reordered; arrangement comparison is outside this change.

Research link: from the README's motivation and references, Dellacherie–Meyer (1978, 1982), He–Wang–Yan (1992) and Métivier (1982) supply the general theory of processes used by SemimartingaleIntegration for stochastic integration and Itô's formula. The correction preserves its discrete-time applications with Banach and Hilbert values.

Scope: mainstream mathematics — Dellacherie–Meyer, Probabilities and Potential B (North-Holland, 1982), He–Wang–Yan (Science Press and CRC Press, 1992), Métivier (de Gruyter, 1982) and Beiglböck–Schachermayer–Veliyev (Stochastic Processes and their Applications 122, 2012) state the headline targets; venues verified on journal, publisher and library catalogue pages.

The Scope line is retained from the preceding review: this revision corrects a hypothesis and adds its counterexample, with no new section, target or source.

## Not verifiable

- The implementation linked from the pull request description, [Tau Ceti pull request 22356](https://git.taucetiproject.org/TauCetiProject/TauCeti/pulls/22356), could not be opened. The claimed mathematical statement was independently proved against the pinned APIs; its proposed theorem name is absent at the pin.
- The generated all-declaration signature transcript contains malformed qualified names and parsing errors. It was not used as evidence of a binder audit; the relevant structure and constructor were checked independently.
- The inherited book locators discussed in C01 were not re-certified; no changed statement depends on reading them.

Automatic checks set aside as false positives: “the sections built so far” in §1.7 describes successive measurable sections in a mathematical construction; the seven choice-expression hits select witnesses of specified existence statements or nonempty types and do not supply missing data with `sorry`.

## Source issues

- none

## For the human reviewers

- none
