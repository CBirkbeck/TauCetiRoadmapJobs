# Review of DimensionalStability3Plus1 (pull request #3910 at f3c8100)

**Verdict:** accepted

**Summary.** Accepted: the one changed line adds "Vol. 3" to the overview's Landau–Lifshitz citation, which applies the previous review's only format note and makes the description's "Vol. 3, §35, pp. 114–116 throughout" true of the head. No statement changed, there is no finding, no small correction and no format note. The scope and licence questions stay with the human reviewers.

## Questions for the author

- Does Martini–Shcherba state both bounds, `6` and `8`, with their equality cases, in §1 on printed page 70? The publisher's page could not be opened in an earlier review and was not tried again.
- Does §35 of the 1977 edition end on page 116? The book could not be read; the content attributed to it (critical `γ = 1/4` for `−β/r²` in three dimensions) agrees with the Hardy constant `(3 − 2)²/4` in the units `ħ = 2m = 1`.

## Previous findings

The previous report had no finding (no R item); its one format note is accounted for here.

- N01 — repaired: the overview reads "Landau–Lifshitz (1977), Vol. 3, §35"; the Source lines of 3.1, 3.2, 3.4 and 4.2 and the References entry carry the same volume and section.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.2 Source line, the statement the changed citation points to: critical `γ = 2mβ/ħ² = 1/4` for `U = −β/r²`, `d = 3`; `dilationEnergy_four_bddBelow_iff` | Hardy constant at `d = 3`; `E(λ) = λ²T − kλ²W` at `d = 4`, `T = W = 1`, `k = 1/2, 1, 2` | `(3−2)²/4 = 1/4`, so `−Δ − β/r² ≥ 0` iff `β ≤ 1/4` (`ħ = 2m = 1`); `E = (1−k)λ²`: `λ²/2 ≥ 0`, `0`, `−λ² → −∞` | consistent with the cited §35 and with 3.2 | none |
| Overview citation against the other citations of the same work | lines of 3.1, 3.2, 3.4, 4.2 and References | all six read "Vol. 3, §35"; the References entry gives *Quantum Mechanics: Non-Relativistic Theory*, Vol. 3, 3rd ed. (1977) | uniform | none |

The rows for the untouched statements stand as in the previous review, of `42ad187`; the diff changes no statement.

- Source locators: none opened this round; the change adds a volume number that the References entry already states. Landau–Lifshitz itself remains unread (below).
- Library declarations opened at the pin: none; the change names none.
- Cross-roadmap citations resolved: none changed; the dependency check resolves all of them.
- Dependency check: `depcheck: 50 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` (unchanged since the previous head) elaborates with `sorry` as the only warning (15 warnings, no other message).
- Changes outside the folder: none. Title and description read against the head: accurate; the word "throughout" for the Landau–Lifshitz citation now holds.
- Overlap check: read HardyAndRellichInequalitiesInSeveralVariables, BertrandsTheoremAndTheKeplerProblem, RigidBodyAndTheEulerTop, NBodyProblemAndCentralConfigurations (the results list is empty); several-variable Hardy: HardyAndRellichInequalitiesInSeveralVariables 1.1; instability at a maximum: BertrandsTheoremAndTheKeplerProblem 1.2; stability at a minimum: IntegrableSystems §4.2; the stability predicate: LyapunovStabilityOfODEs 1.2; nothing else shared.

Source independence: changed passages only; 1 changed passage (a volume number in a citation), compared with 0 sources: it has no wording to compare and Landau–Lifshitz could not be read; largest share Ehrenfest, 5 of 15 locators; contents not compared (no layer added, removed or reordered).

Research link: none found. The README calls the results classical (Ehrenfest 1918, Tangherlini 1963, Landau–Lifshitz §35) and names no later research that uses its targets. Rests on the README.

## Not verifiable

- Martini–Shcherba, Colloq. Math. 131 (2013), §1 at p. 70: not readable in an earlier review (publisher's server error); untouched by this change.
- Landau–Lifshitz, 3rd ed. (1977), Vol. 3, §35 at pp. 114–116: no legal copy found.
- Tangherlini 1963 beyond its abstract (paywalled), and Gołąb 1932 itself (no legal copy found; the README says its page range is taken from indexes).
- The external formalization named under Provenance was not opened; no statement of the review relies on it.

## Source issues

- none

## For the human reviewers

- **Scope.** Most Lean statements are elementary calculus on real scalars; the sources are two physics papers (1918, 1963), a textbook section and a 1932 paper used for two examples. No later theory using the targets is named.
- **Scope.** "3 + 1" is a physical reading: the README takes the temporal axis "by construction" (Summary, Conventions, Scope and ownership); the mathematical content is `d = 3` among `d ≥ 3`.
- **Licence.** The README's Provenance section says the scalar layers were formalized in an outside repository of the author's; its licence was not read and the Lean file was not compared with it.
- **Licence.** Ehrenfest was read in the digital library of the Royal Netherlands Academy, the Proceedings' publisher; the sources service puts that host in no licence class.
- **Not tested.** Tangherlini is cited from its abstract only (the README says so in 3.3, 4.1, 4.2); Martini–Shcherba, Gołąb and Landau–Lifshitz could not be read, so wording was compared with Ehrenfest and that abstract alone.
