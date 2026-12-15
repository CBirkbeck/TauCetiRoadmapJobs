# Review of MonteCarloMultilevelAndSDESchemes (pull request #6410 at 579fa0f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 63 changed lines since `a253abd`. Accepted: the rewritten local `IsItoIntegral` is, term for term, the predicate it replaces (the grid data are now quantified directly and the sums are Tau Ceti's `Finance.simpleHolding` and `Finance.simpleGains`), it is word for word the definition of StochasticCalculus §3.2 at this head, and the file elaborates with `sorry` as its only warning. No finding; three small corrections (the supplier list does not name the two Tau Ceti declarations now used, the pinned Tau Ceti has a predicate of the same name that the copy does not mention, and the description does not say that three declarations leave the Lean file) and one format note. Nothing new is left for a human to decide.

## C01 — The list of what is taken from Tau Ceti does not name the two declarations the rewritten `IsItoIntegral` is built on

A reader of "From Tau Ceti" in the supplier contracts (line 562) sees only `finiteMean` and `integral_finiteMean_sub_sq`, while the definition every statement of Layers 3 and 4 rests on now unfolds to `TauCeti.Finance.simpleHolding` and `TauCeti.Finance.simpleGains`, and `Suggested.lean` gains the import `TauCeti.Probability.Finance.SimpleStrategy.Basic` for them. Both are declared in `TauCeti/Probability/Finance/SimpleStrategy/Basic.lean` at the pin, as the sums `∑ j < n, 1_(τ j, τ (j+1)](t) · a j` and `∑ j < n, a j · (X (τ (j+1) ∧ t) − X (τ j ∧ t))`.

One more bullet under "From Tau Ceti" would do: the two names, their file, and that the local copy of `IsItoIntegral` is written with them.

## C02 — The pinned Tau Ceti declares a predicate `TauCeti.Probability.IsItoIntegral`, and the local copy does not say how it relates to it

The rewritten definition now differs from the library's only in three clauses, so an implementer cannot tell from the file which one the theorems of Layers 3 and 4 are to be proved against. At the pin, `TauCeti.Probability.IsItoIntegral` (`TauCeti/Probability/BrownianMotion/Integral/Ito/Basic.lean`) has the same three parts with the same `simpleHolding` and `simpleGains`, but asks the grid to be monotone only on `{0, …, n k}`, the heights to be measurable only for `i < n k`, and no bound on the heights. The local predicate therefore implies the library's (drop the bound, restrict the two conditions). In the other direction the same file proves, for a finite measure, `isItoIntegral_iff_exists_elementaryIntegrand_approx`: the library's predicate is equivalent to approximation by bounded elementary integrands, which is the local form.

The definition is the copy of StochasticCalculus §3.2 that the README says it is, so nothing is wrong in it. A sentence in the docstring, or in the Conventions bullet, saying that for a probability measure it agrees with the library's predicate of the same name (and by which declaration) would settle the question for a reader.

## C03 — The description does not say that three declarations leave this roadmap's `Suggested.lean`, nor that it gains a Tau Ceti import

The description's sentence on this roadmap is "its verbatim local copy of `IsItoIntegral` follows the StochasticCalculus change, since `ElementaryIntegrand` is replaced by simple processes". At this head the change also removes the local `ElementaryIntegrand`, `ElementaryIntegrand.toProcess` and `ElementaryIntegrand.integral`, adds the import `TauCeti.Probability.Finance.SimpleStrategy.Basic`, and edits two README lines (the Conventions bullet and the §3.2 line of the supplier contracts) to drop `ElementaryIntegrand`. The local definition is not written with the simple processes of GeneralTheoryOfProcesses either: it quantifies over the grid, the number of steps and the heights and uses Tau Ceti's `simpleHolding` and `simpleGains`.

Text that would be right: "its local copy of `IsItoIntegral` follows the StochasticCalculus change: the local `ElementaryIntegrand`, `toProcess` and `integral` are removed, and the predicate is written with Tau Ceti's `Finance.simpleHolding` and `Finance.simpleGains` (one new import); two README lines drop `ElementaryIntegrand`. No statement changes."

## N01 — Three changed lines run past 100 characters

`Suggested.lean` lines 28 (124 characters) and 64 (133), and README line 66 (152), were joined when `ElementaryIntegrand` was taken out; rewrap them.

## Previous findings

The previous review (of an earlier pull request, at `194c313`) had no finding and no small correction of its own to repair. Its question on the page of the two step-size examples in §2.4 concerns untouched text the change does not affect and is not raised again.

## Supplier citations of the changed passages

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, Brownian bullet (README line 66); module docstring of `Suggested.lean` | StochasticCalculus, Conventions | yes, README line 99 at this head | yes: `nnvolume` as the comap of Lebesgue measure, `timeMeasure T` its restriction to `(0, T]` | bodies identical in the two Lean files |
| same | StochasticCalculus §1.3 | yes, line 732 | yes: `IsFilteredBrownian F P B` | body identical |
| same; supplier contracts, §3.2 line (README line 571) | StochasticCalculus §3.2 | yes, lines 1297–1385 | yes: `IsItoIntegral` (line 1312), existence, uniqueness and isometry (lines 1321–1332), local congruence (line 1343) | body of `IsItoIntegral` identical to this head's StochasticCalculus `Suggested.lean`, binder names included |
| same | StochasticCalculus §6.4 | yes, line 2155 | yes: `IsBrownianVector P B` | body identical |
| docstring of `IsItoIntegral` (`Suggested.lean` lines 68–69) | GeneralTheoryOfProcesses §1.12 | yes, README line 1552 of the folder this pull request adds | yes: `SimpleProcess.ofGridSeq τ n a` (line 1591), with its process and elementary integral equal to `simpleHolding` and `simpleGains` (line 1671; `coe_ofGridSeq`, `integral_ofGridSeq` in its Lean file) | a description in a docstring, not a `*Needs:*` item; the local hypotheses (grid monotone, every height bounded and measurable) imply those of `ofGridSeq` |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `IsItoIntegral` (changed): same predicate as at the merge base | `n = 1`, `s = (0, 1, 1, …)`, `ξ 0 = c`, at `t = 1/2` and `u = 0, 1/2, 1, 2` | holding: old `toProcess` and `simpleHolding` both `0, c, c, 0`; integral: old `c·(B(1/2) − B(0))`, `simpleGains` `c·(B(1 ∧ 1/2) − B(0 ∧ 1/2))`, equal | same sums term by term (`min` commuted); hypotheses `Monotone`, measurable, bounded carried over unchanged | none |
| `IsItoIntegral`: degenerate grids | `n k = 0`; `H = 0`, `I = 0`; `H = 0`, `I t = t`, `B` Brownian | empty sums: holding 0, gains 0; first pair satisfies all three clauses; for the second, energy → 0 forces gains → 0 in probability, not `t` | not vacuous; excludes a wrong `I` | none |
| `IsItoIntegral`: non-integrable error | `H u = u^(−1/2)` on `(0, t]`, `K = 0` | `∫⁻ ‖0 − H‖² = ∫ du/u = ∞ ≥ ε` for every ε; a Bochner integral would give 0 | lower integral keeps the clause from holding by junk value, as the docstring says | none |
| `IsItoIntegral` against the pinned `TauCeti.Probability.IsItoIntegral` | the three clauses side by side | local: `Monotone (s k)`, all `i`, bounded; library: `MonotoneOn … (Iic (n k))`, `j < n k`, no bound | local ⇒ library; converse for finite `P` by `isItoIntegral_iff_exists_elementaryIntegrand_approx` | C02 |
| "These five definitions are verbatim local copies" (README line 66) | the five bodies against StochasticCalculus `Suggested.lean` at this head | `nnvolume`, `timeMeasure`, `IsFilteredBrownian`, `IsItoIntegral`, `IsBrownianVector`: 5 of 5 identical | true; the count five is right with `ElementaryIntegrand` gone | none |
| Supplier contracts, §3.2 line (README line 571) | StochasticCalculus §3.2 at this head | existence line 1321, uniqueness 1326, isometry 1331, congruence 1343 | all four present | none |

- Source locators checked against the text: none; the changed passages cite no source, and no target of the seeded sample (§§1.1–5.2) lies in a changed or affected passage.
- Library declarations opened at the pin: `TauCeti.Finance.simpleHolding`, `TauCeti.Finance.simpleGains` (`TauCeti/Probability/Finance/SimpleStrategy/Basic.lean`); `TauCeti.Probability.IsItoIntegral`, `isItoIntegral_iff_exists_elementaryIntegrand_approx` (`TauCeti/Probability/BrownianMotion/Integral/Ito/Basic.lean`); `TauCeti.ElementaryIntegrand` (`TauCeti/Probability/StochasticIntegral/Elementary.lean`).
- Cross-roadmap citations resolved: 5 (the table above); the citation and overlap listings report nothing missing and no dropped id.
- Dependency check: `depcheck: 30 roadmaps, 120 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside its four roadmap folders.
- Elaboration of `Suggested.lean`: exit 0, 22 `sorry` warnings, no other warning or error. Elaborated type of `IsItoIntegral`: `Filtration ℝ≥0 mΩ → Measure Ω → (ℝ≥0 → Ω → ℝ) → (ℝ≥0 → Ω → ℝ) → (ℝ≥0 → Ω → ℝ) → Prop`, unchanged; it uses no section variable beyond `Ω` and `mΩ`. The two declarations listed as having lost a binder lost only `mΩ`, in untouched statements that mention no measurable structure.
- Record: the README at the merge base and at this head have the same 5 layers and the same headings; no layer, item or id is removed or renamed. The three removed Lean declarations were local copies of a supplier's vocabulary, not items of this roadmap.
- Headline theorems and padding: the change adds, removes and restates no theorem; the 22 theorems are those of the merge base, so the one-tactic probe of the earlier reviews stands.
- Downstream use: not repeated (a review of a change); every statement that names `IsItoIntegral` still elaborates against the rewritten definition.

Overlap check: read ImportanceSamplingAndVarianceReduction, MarkovChainMonteCarloGuarantees, DysonBrownianMotion (and StochasticCalculus, GeneralTheoryOfProcesses §1.12 at this head); nothing shared: `IsItoIntegral` is owned by StochasticCalculus §3.2 and copied here by name, the change adds no object, and the other open pull request that touches this folder merges cleanly with this one.

Source independence: changed passages only; 3 passages compared (the Conventions bullet, the §3.2 line of the supplier contracts, the docstring of `IsItoIntegral`) with 0 sources, since none cites a source and the docstring is that of StochasticCalculus §3.2 in the same pull request; largest share KP, 24 of 66 locators, unchanged; contents not compared, the change adds, removes or reorders no layer.

Research link: Layer 2 is the multilevel complexity theorem of Giles (2008, 2015) in the form of Cliffe–Giles–Scheichl–Teckentrup (2011); Layers 3–4 are the Itô–Taylor expansion and the Milstein strong order of Kloeden–Platen (1992), which Giles's Milstein multilevel method uses; rests on the README and [G].

## Not verifiable

- No locator of the seeded sample lies in the change, so none was read again; the earlier report's list ([KP], [LPS], [AG], [DKS] unread, the printed pagination of [G]) stands for the untouched text.
- The converse in C02 (library's predicate ⇒ local one, for a finite measure) rests on the pinned equivalence with bounded elementary integrands and on extending a finite grid to a monotone sequence; it was read, not elaborated.

Automatic checks set aside as false positives: the rule that a section comment in the Lean file must have a declaration under it flags the last section, which holds only the `#check` pins of library declarations and is untouched by this change.

## Source issues

- none

## For the human reviewers

- none
