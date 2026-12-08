# Review of DimensionalStability3Plus1 (pull request #3910 at 3308720)

**Verdict:** accepted

**Summary.** Accepted: the four changed lines only add Martini–Shcherba (2013) as the place where Gołąb's bounds `6` and `8` are stated, keeping the survey as a second pointer, and no finding remains. The new paper's bibliographic data agree with the DOI record, but its text could not be read (the publisher's site did not answer), so "§1, p. 70" is unchecked; the bounds and equality cases that 2.1 uses were read again in the survey at §7.4. One format note carried over, not blocking; the scope and licence questions stay with the human reviewers.

## N01 — The title given for Gołąb's paper is not the one the cited survey lists

The reference list still gives a French title; the survey's reference [74] lists the paper under an English rendering of its title, as written in Polish with a French summary. "(in Polish, French summary)" after the title would let a reader match the two entries. Nothing in 2.1 depends on it.

## Questions for the author

- Does Martini–Shcherba state both bounds, `6` and `8`, with their equality cases, in §1 on printed page 70? The paper's subject is the minimal self-perimeter, and I could not open it: the publisher's page returned a server error on three attempts.
- Which source states the `d`-dimensional classification of 3.2 and 3.3 (Tangherlini §3?); Landau–Lifshitz §35 treats, as far as I recall, `−β/r²` in three dimensions. I could read neither text.
- Which year does the printed volume 20 of the Amsterdam Proceedings carry (1917 or 1918)? I could not read it.

## Previous findings

- N01 — not repaired: "S. Gołąb, *Quelques problèmes métriques de la géométrie de Minkowski*, Trav. Acad. Mines Cracovie (Prace Akademii Górniczej w Krakowie) 6 (1932), 1–79"; written again as N01 above (a format note, not blocking).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1, hexagonal norm `max(|x|, |y|, |x−y|)` has unit circle of self-perimeter 6 (its citation changed) | consecutive vertices `(1,0), (1,1), (0,1), (−1,0)` | side vectors `(0,1), (−1,0), (−1,−1)`: norms `1, 1, max(1,1,0) = 1`; by symmetry `6 × 1 = 6` | true; equals the survey's lower bound and equality case (affine regular hexagon) | none |
| 2.1, sup-norm square has self-perimeter 8 | vertices `(±1, ±1)` | four sides, each of sup-norm length 2; `4 × 2 = 8` | true; equals the survey's upper bound (parallelogram) | none |
| 2.1, parallelogram law fails for the hexagonal norm | `u = (1,0)`, `v = (0,1)` | `‖u+v‖ = max(1,1,0) = 1`, `‖u−v‖ = max(1,1,2) = 2`; left `1 + 4 = 5`, right `2(1+1) = 4` | true | none |

The rows for the untouched statements stand as in the previous review, of `fac992d`; the diff changes no statement.

- Source locators checked against the text: 1 of the 2 in the changed lines. Martini–Swanepoel–Weiß, arXiv:0708.2900v1, §7.4 on printed page 40 (MartiniSwanepoelWeiss line 1543: at least 6, equality for an affine regular hexagon; at most 8, equality for a parallelogram); reference [74] at line 1876. Martini–Shcherba §1, p. 70: text not read.
- Bibliographic data of the new citation checked against the DOI's Crossref record: title, authors Horst Martini and Anatoly Shcherba, Colloquium Mathematicum 131 (2013), issue 1, pages 69–87, DOI `10.4064/cm131-1-7`: all as the README gives them.
- Cross-roadmap citations: none in the changed lines; the tools report none unresolved, no dropped id, no other open pull request changing this folder.
- Dependency check: `depcheck: 45 roadmaps, 192 edges, 0 problem(s)`; no UPWARD or CYCLE line (the roadmap is not in the merge order yet and is placed after its last supplier).
- Automatic checks: all passed at this head. `Suggested.lean` elaborates with `sorry` as the only warning (15 warnings, no other message); the change touches no Lean file, so the signatures and the one-tactic probe stand as before.
- Changes outside the folder: none. Title and description read against the head: they still describe it; the added citation changes nothing they state.
- Overlap check: read HardyAndRellichInequalitiesInSeveralVariables, NBodyProblemAndCentralConfigurations, BertrandsTheoremAndTheKeplerProblem (the main and results lists are empty); stability at a minimum of the effective potential: SymplecticGeometry IntegrableSystems §4.2; instability at a maximum: BertrandsTheoremAndTheKeplerProblem 1.2; several-variable Hardy: HardyAndRellichInequalitiesInSeveralVariables 1.1; the stability predicate: LyapunovStabilityOfODEs 1.2; nothing else shared.

Source independence: changed passages only; 2 passages compared with 1 source (the Martini–Swanepoel–Weiß survey, §7.4 and its reference [74]), none shared; Martini–Shcherba, Ehrenfest, Tangherlini, Gołąb and Landau–Lifshitz could not be read; largest share Ehrenfest and Tangherlini, 5 each of 15 locators; contents not compared (no layer added, removed or reordered).

Research link: none found. The README calls the results classical (Ehrenfest 1917, Tangherlini 1963, Landau–Lifshitz §35) and names no later research that uses its targets. Rests on the README.

## Not verifiable

- Martini–Shcherba, Colloq. Math. 131 (2013), §1 at p. 70: the publisher's page returned a server error on three attempts and no other legal copy was looked for; only the bibliographic record was checked. The statement cited was verified in the survey.
- Landau–Lifshitz, 3rd ed. (1977), §35 at p. 114 and the ISBN: no legal copy found, as in the previous review.
- Ehrenfest 1917 and Tangherlini 1963 (paywalled) and Gołąb 1932 itself (no legal copy found): locators not checked against the texts, as in the previous review.
- The external formalization named under Provenance was not opened; no statement of the review relies on it.

## Source issues

- none

## For the human reviewers

- **Scope.** Most Lean statements are elementary calculus on real scalars; the sources are two physics papers (1917, 1963), a textbook section and a 1932 paper used for two examples. No later theory using the targets is named.
- **Scope.** "3 + 1" is a physical reading: the README takes the temporal axis "by construction" (Summary, Conventions, Scope and ownership); the mathematical content is `d = 3` among `d ≥ 3`.
- **Licence.** The README's Provenance section says the scalar layers were formalized in an outside repository of the author's; its licence was not read and the Lean file was not compared with it.
- **Not tested.** Martini–Shcherba, Ehrenfest, Tangherlini, Gołąb and Landau–Lifshitz could not be read, so wording and arrangement were compared only with the survey cited in 2.1.
