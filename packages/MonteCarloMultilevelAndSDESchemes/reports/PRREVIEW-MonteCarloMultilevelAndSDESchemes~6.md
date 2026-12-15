# Review of MonteCarloMultilevelAndSDESchemes (pull request #6410 at 4a630a4)

**Verdict:** accepted

**Summary.** An incremental re-review of the 37 lines changed since `579fa0f`. Accepted: the three small corrections and the format note of the previous review are all repaired, and the one new mathematical sentence the repair adds (for a finite measure the local `IsItoIntegral` is equivalent to Tau Ceti's `TauCeti.Probability.IsItoIntegral`) is true, checked by a complete Lean proof against the pin. No finding, no small correction and no format note; nothing new is left for a human to decide.

## Previous findings

The previous review had no finding (R); its small corrections and its format note are accounted for here.

- C01 — repaired: "From Tau Ceti" now lists "`TauCeti.Finance.simpleHolding` and `TauCeti.Finance.simpleGains` (TauCeti/Probability/Finance/SimpleStrategy/Basic.lean) … with which the local copy of `IsItoIntegral` is written"; both are declared in that file at the pin.
- C02 — repaired: the Conventions bullet now says "For a finite measure, `IsItoIntegral` is equivalent to Tau Ceti's `TauCeti.Probability.IsItoIntegral`, which asks no bound on the heights", naming the pinned equivalence; the sentence is true (table below).
- C03 — repaired: the description now states that the local `ElementaryIntegrand`, `toProcess` and `integral` are removed, the new import, the two README lines, the two added README passages, and "No statement changes"; each agrees with this head.
- N01 — repaired: no line of `README.md` or `Suggested.lean` exceeds 100 characters; the two docstrings and the Conventions bullet are rewrapped with no change of wording.

## Supplier citations of the changed passages

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, Brownian bullet (README lines 63–71); module docstring of `Suggested.lean` | StochasticCalculus, Conventions | yes, README line 97 at this head | yes: `nnvolume` as the comap of Lebesgue measure, `timeMeasure T` its restriction to `(0, T]` | bodies identical in the two Lean files |
| same | StochasticCalculus §1.3 | yes, line 731 | yes: `IsFilteredBrownian F P B` | body identical |
| same | StochasticCalculus §3.2 | yes, line 1299 | yes: `IsItoIntegral` | body identical to this head's StochasticCalculus `Suggested.lean`, binder names included |
| same | StochasticCalculus §6.4 | yes, line 2156 | yes: `IsBrownianVector P B` | body identical |
| docstring of `IsItoIntegral` (rewrapped only) | GeneralTheoryOfProcesses §1.12 | yes, README line 1554 of the folder this pull request adds | yes: `SimpleProcess.ofGridSeq τ n a` (line 1593), its process and elementary integral being `simpleHolding` and `simpleGains` (line 1673) | a description in a docstring, not a `*Needs:*` item |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions (new sentence): for finite `P`, local `IsItoIntegral F P B H I` ⇔ `TauCeti.Probability.IsItoIntegral F P B H I` | full statement, proved in a scratch file importing both modules | ⇒: drop the bound, restrict `Monotone` to `MonotoneOn (Iic (n k))`; ⇐: pinned equivalence gives bounded `ElementaryIntegrand`s, take `dates`, `positions` (0 beyond `n`); axioms: `propext`, `Classical.choice`, `Quot.sound` | true; the two `timeMeasure`s agree by unfolding | none |
| same, "asks no bound on the heights" | one step `(1, 2]` with height `B 1` (unbounded) | library: constant sequence, error 0; local: heights clipped at ±k, energy `(|B 1| − k)₊² → 0`, gains differ only on `{|B 1| > k}`, probability → 0 | witnesses differ, predicates agree | none |
| same, degenerate grid | `n k = 0`, `H = 0`, `I = 0` | both sides: holding 0, gains 0, all clauses hold | agree | none |
| "These five definitions are verbatim local copies" | the five bodies against StochasticCalculus `Suggested.lean` at this head | `nnvolume`, `timeMeasure`, `IsFilteredBrownian`, `IsItoIntegral`, `IsBrownianVector`: 5 of 5 textually identical | true | none |
| "From Tau Ceti", new bullet | `simpleHolding`, `simpleGains` at the pin | `∑ j < n, 1_(τ j, τ (j+1)](t) · a j` and `∑ j < n, a j · (X (τ (j+1) ∧ t) − X (τ j ∧ t))`, in the file named | "the process and the elementary integral of a grid strategy" is right | none |

The rows for the untouched statements stand as in the previous review, of `579fa0f`.

- Source locators checked against the text: none; the changed passages cite no source and no target of the seeded sample (§§1.1–5.2) lies in a changed or affected passage.
- Library declarations opened at the pin: `TauCeti.Finance.simpleHolding`, `TauCeti.Finance.simpleGains` (`TauCeti/Probability/Finance/SimpleStrategy/Basic.lean`); `TauCeti.Probability.IsItoIntegral`, `IsItoIntegral.exists_elementaryIntegrand_approx`, `isItoIntegral_iff_exists_elementaryIntegrand_approx` (`TauCeti/Probability/BrownianMotion/Integral/Ito/Basic.lean`); `TauCeti.ElementaryIntegrand`, `dates`, `positions`, `monotone_dates`, `measurable_positions` (`TauCeti/Probability/StochasticIntegral/Elementary.lean`); `TauCeti.Probability.timeMeasure` (`TauCeti/Probability/Process/TimeMeasure.lean`).
- Cross-roadmap citations resolved: 5 (the table above); the citation and overlap listings report nothing missing and no dropped id.
- Dependency check: `depcheck: 32 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside its four roadmap folders.
- Elaboration of `Suggested.lean`: exit 0, 22 `sorry` warnings, no error and no other warning. The diff changes no Lean code, only the wrapping of the module docstring and of the docstring of `IsItoIntegral`.
- Record: no heading, layer or item is added, removed or renamed by the change; the README at the merge base and at this head have the same 5 layers.
- Headline theorems and padding: the change adds, removes and restates no declaration; the earlier probe stands.
- The pull request's text: the paragraph on this roadmap was read against this head, sentence by sentence; none is contradicted and no change of the folder is left unstated.

Overlap check: read ImportanceSamplingAndVarianceReduction, MarkovChainMonteCarloGuarantees, DysonBrownianMotion (and StochasticCalculus, GeneralTheoryOfProcesses §1.12 at this head); nothing shared: `IsItoIntegral` is owned by StochasticCalculus §3.2 and copied here by name, the change adds no object, and the other open pull request that touches this folder merges cleanly with this one.

Source independence: changed passages only; 3 passages compared (the Conventions bullet, the new "From Tau Ceti" bullet, the rewrapped docstring of `IsItoIntegral`) with 0 sources, since none cites a source; largest share KP, 24 of 66 locators, unchanged; contents not compared, the change adds, removes or reorders no layer.

Research link: Layer 2 is the multilevel complexity theorem of Giles (2008, 2015) in the form of Cliffe–Giles–Scheichl–Teckentrup (2011); Layers 3–4 are the Itô–Taylor expansion and the Milstein strong order of Kloeden–Platen (1992), which Giles's Milstein multilevel method uses; rests on the README and [G].

## Not verifiable

- No locator of the seeded sample lies in the change, so none was read again; the earlier reports' list ([KP], [LPS], [AG], [DKS] unread, the printed pagination of [G]) stands for the untouched text.

Automatic checks set aside as false positives: the rule that a section comment in the Lean file must have a declaration under it flags the last section, which holds only the `#check` pins of library declarations and is untouched by this change.

## Source issues

- none

## For the human reviewers

- none
