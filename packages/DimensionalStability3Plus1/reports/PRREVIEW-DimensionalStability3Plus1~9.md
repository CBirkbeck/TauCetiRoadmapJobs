# Review of DimensionalStability3Plus1 (pull request #3910 at fac992d)

**Verdict:** accepted

**Summary.** Accepted: the change since the previous review only completes the Gołąb and Landau–Lifshitz citations, and no finding remains. The Gołąb result is now cited through the Martini–Swanepoel–Weiß survey, and I read that survey at the locator given: it states the bounds `6` and `8` with the equality cases that 2.1 uses. The Landau–Lifshitz edition and page could not be checked against the book. One format note, not blocking; the scope and licence questions stay with the human reviewers.

## N01 — The title given for Gołąb's paper is not the one the cited survey lists

The reference list gives a French title and adds "as stated in" the survey's reference [74]; the survey lists the paper under an English rendering of its title, as written in Polish with a French summary. A reader matching the two entries would be helped by "(in Polish, French summary)" after the title. Nothing in 2.1 depends on it.

## Questions for the author

- Which source states the `d`-dimensional classification of 3.2 and 3.3 (Tangherlini §3?); Landau–Lifshitz §35 treats, as far as I recall, `−β/r²` in three dimensions. I could read neither text.
- Which year does the printed volume 20 of the Amsterdam Proceedings carry (1917 or 1918)? I could not read it.

## Previous findings

- N01 — repaired: "Gołąb (1932), Trav. Acad. Mines Cracovie 6, 1–79 (… as stated in H. Martini, K. J. Swanepoel, G. Weiß, … §7.4, p. 40, `arXiv:0708.2900`)"; "Landau–Lifshitz (1977), §35, p. 114", edition and ISBN in the reference list.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1, hexagonal norm `max(|x|, |y|, |x−y|)` has unit circle of self-perimeter 6 | consecutive vertices `(1,0), (1,1), (0,1), (−1,0)` | side vectors `(0,1), (−1,0), (−1,−1)`: norms `1, 1, max(1,1,0) = 1`; by symmetry `6 × 1 = 6` | true; agrees with the survey's lower bound and equality case | none |
| 2.1, sup-norm square has self-perimeter 8 | vertices `(±1, ±1)` | four sides, each of sup-norm length 2; `4 × 2 = 8` | true; agrees with the survey's upper bound (parallelogram) | none |
| 2.1, parallelogram law fails for the hexagonal norm | `u = (1,0)`, `v = (0,1)` | `‖u+v‖ = max(1,1,0) = 1`, `‖u−v‖ = max(1,1,2) = 2`; left `1 + 4 = 5`, right `2(1+1) = 4` | true | none |
| 3.2, `d = 3` bound (its citation changed) | minimiser `lam = kW/(2T)`, `T > 0` | `lam²T − k·lam·W = k²W²/(4T) − k²W²/(2T) = −(kW)²/(4T)`; a quadratic in `lam` with leading coefficient `T > 0` | true | none |

The rows for the untouched statements stand as in the previous review, of `b773258`.

- Source locators checked against the text: 1. Martini–Swanepoel–Weiß, arXiv:0708.2900v1, §7.4 on printed page 40 (MartiniSwanepoelWeiss line 1543: at least 6, equality for an affine regular hexagon; at most 8, equality for a parallelogram); reference [74] gives volume 6 (1932), pages 1–79 (line 1876).
- Cross-roadmap citations in the changed lines: unchanged from the previous review (IntegrableSystems §4.2, LyapunovStabilityOfODEs 1.2, BertrandsTheoremAndTheKeplerProblem 1.2, QuantumFoundations §8.1, HardyAndRellichInequalitiesInSeveralVariables §1.1, §1.3); the tools report none unresolved and no dropped id.
- Dependency check: `depcheck: 45 roadmaps, 192 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. `Suggested.lean` elaborates with `sorry` as the only warning (15 theorems); the change touches no Lean file, so signatures and the one-tactic probe stand as before.
- Changes outside the folder: none. Title and description read against the head: they still describe it; the completed citations change nothing they state.
- Overlap check: read HardyAndRellichInequalitiesInSeveralVariables, NBodyProblemAndCentralConfigurations, BertrandsTheoremAndTheKeplerProblem (the main and results lists are empty); stability at a minimum of the effective potential: SymplecticGeometry IntegrableSystems §4.2; instability at a maximum: BertrandsTheoremAndTheKeplerProblem 1.2; several-variable Hardy: HardyAndRellichInequalitiesInSeveralVariables 1.1; the stability predicate: LyapunovStabilityOfODEs 1.2; nothing else shared.

Source independence: changed passages only; 3 passages compared with 1 source (the Martini–Swanepoel–Weiß survey, §7.4 and its reference [74]), none shared; Ehrenfest, Tangherlini, Gołąb and Landau–Lifshitz could not be read; largest share Ehrenfest and Tangherlini, 5 each of 15 locators; contents not compared (no layer added, removed or reordered).

Research link: none found. The README calls the results classical (Ehrenfest 1917, Tangherlini 1963, Landau–Lifshitz §35) and names no later research that uses its targets. Rests on the README.

## Not verifiable

- Landau–Lifshitz, 3rd ed. (1977), §35 at p. 114 and the ISBN: no legal copy found, so the page, the section title and what the section supports for 3.1, 3.2, 3.4 and 4.2 were not checked against the book.
- Ehrenfest 1917 and Tangherlini 1963 (paywalled) and Gołąb 1932 itself (no legal copy found): locators not checked against the texts, as in the previous review; Gołąb's result was checked in the survey only.
- The external formalization named under Provenance was not opened; no statement of the review relies on it.

## Source issues

- none

## For the human reviewers

- **Scope.** Most Lean statements are elementary calculus on real scalars; the sources are two physics papers (1917, 1963), a textbook section and a 1932 paper used for two examples. No later theory using the targets is named.
- **Scope.** "3 + 1" is a physical reading: the README takes the temporal axis "by construction" (Summary, Conventions, Scope and ownership); the mathematical content is `d = 3` among `d ≥ 3`.
- **Licence.** The README's Provenance section says the scalar layers were formalized in an outside repository of the author's; its licence was not read and the Lean file was not compared with it.
- **Not tested.** Ehrenfest, Tangherlini, Gołąb and Landau–Lifshitz could not be read, so wording and arrangement were compared only with the survey cited in 2.1.
