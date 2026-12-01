# Review of AsymptoticExpansions (pull request #3391 at 344f8b7)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `7e07ecc`, so this round reads the pull request's title and description against the head. What they say about this roadmap is right: one clause of the scope boundary now attributes `laplace` and `LaplaceConvergent` to Mathlib pull request #40582, and no target, heading or Lean declaration is added, removed or restated. Accepted with no findings; two small corrections, neither blocking (the description's diff totals are out of date, and one sentence of untouched text carried from the previous review), and nothing for a human to decide.

## C01 — The description's diff totals are those of an earlier head

The description asks a human to "read the diff (20 files, 88 insertions, 59 deletions) before approving". Against the merge base `e4921d5` this head changes 20 files with 94 insertions and 69 deletions, so a reader who checks the size of what they were asked to read finds a different diff. The text that would be right: "(20 files, 94 insertions, 69 deletions)". The file count, "18 roadmap READMEs" and the two `Suggested.lean` files named agree with the head. For this folder the description is otherwise accurate: the E4 row describes the one changed clause (3 lines of `TauCetiRoadmap/AsymptoticExpansions/README.md`, 2 insertions and 1 deletion), and "It does not add, remove or restate any target of a README" holds here.

## C02 — Untouched text: the Mathlib supplier contract says the layers' Laplace integrand has "exactly" the shape of the pull request's `laplace`, but the two differ by `neg_mul`

Carried from the previous review; the passage is unchanged. In `## Exact supplier contracts`, under "From Mathlib" (README lines 1590–1595), `laplace` is quoted with the integrand `Complex.exp ((−s) * t) • f t`, and the next sentence says the layers write their integrals "in exactly this shape, `∫ t in Ioi 0, cexp (−(z * t)) • q t`", so that adopting the API is "a rewrite by definition". An implementer who expects an unfolding will not get one: at the pins, `rfl` between the two integrals times out in `whnf`, while `simp only [neg_mul]` closes the goal. A wording that would be right: "… in this shape up to `neg_mul`, so that adopting that API when it lands is one rewrite." This passage is outside the pull request's change and can go in a separate one.

## Previous findings

- none: the review of `7e07ecc` had no finding (R). Its one small correction, on untouched text, is not repaired and is kept as C02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed clause (scope boundary, README lines 1508–1513): `laplace` and `LaplaceConvergent` are of Mathlib pull request #40582, not of Mathlib | pinned Mathlib and Tau Ceti; the Mathlib pull request's state | 0 occurrences of `LaplaceConvergent`, `def laplace`, `HasLaplace` at the pins; no `Laplace` line in `Mathlib.lean`; the pull request is open at 90482cd | holds | none |
| Check of 3.3 cited by the clause: `q = (1+t)⁻¹` gives `∑ (−1)^s s! x^{−s−1}` | `x = 10`, four terms | integral 0.0915633 (Simpson); partial sum 0.0914; difference 1.63·10⁻⁴ ≤ next term 2.4·10⁻⁴ | holds | none |
| Contract's "exactly this shape … by definition" (untouched) | `−(z·t)` against `(−z)·t`, Lean probe at the pins | `rfl`: `whnf` heartbeat timeout; `simp only [neg_mul]`: closes | equal by one rewrite, not definitionally | C02 |
| Description: "(20 files, 88 insertions, 59 deletions)" | the diff of the head against the merge base `e4921d5` | 20 files, 94 insertions, 69 deletions; 18 READMEs and 2 `Suggested.lean` | file count right, line counts stale | C01 |
| Description, E4 row and "does not add, remove or restate any target" | the folder's diff against the merge base | 1 file, 2 insertions, 1 deletion, all in the scope-boundary clause; 0 headings and 0 Lean declarations changed | holds | none |

The rows of the previous review for untouched statements stand as in the previous review, of `7e07ecc`.

- Change since `7e07ecc`: 0 lines in the folder. Record: 13 layers at the merge base, 13 at the head, same titles; no heading, item, id or Lean declaration removed.
- Source locators: none in the changed passage; no target of the seeded sample lies in a changed or affected passage (there is none since `7e07ecc`); the README flags no locator as unverified. The Mathlib pull request's state and head (open, 90482cd) were read again.
- Library declarations: the pinned Mathlib and Tau Ceti searched for `LaplaceConvergent`, `def laplace`, `HasLaplace` (none); `Mathlib.lean` has no `Laplace` module, as the description says.
- Cross-roadmap citations: the changed clause cites none; the citation resolver reports no cross-roadmap citation of the README as unresolved. The two Lean names it lists (`Asymptotics.IsAsymptoticScale`, `Asymptotics.HasAsymptoticExpansion`, README lines 1425–1426) are this roadmap's own pinned definitions (README lines 69–72), not library claims.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AsymptoticExpansions/Suggested.lean` gives 39 `sorry` warnings and nothing else. The file is unchanged, so no declaration was probed for padding.
- Pull request text: title and description read against the head. For this folder: the E4 row, the statement on targets, the merge-base hash `e4921d58` and the shared-folder order (this pull request before the other open pull request on the folder) agree with the head; the diff totals do not (C01). The other roadmap folders the pull request changes are its own; nothing is changed outside roadmap folders.
- Other open pull request on this folder: an order is stated in the description. Its copy of this folder was not among the checkouts available, so its text of the clause was not compared.

Overlap check: read SpecialFunctionsAiry, SpecialFunctionsParabolicCylinder, SpecialFunctionsStruve and ArithmeticDirichletSeriesPartII (all on `main`), as in the previous review; nothing shared. The special-function roadmaps consume Watson's lemma from this roadmap; ArithmeticDirichletSeriesPartII owns `HasLaplace`, and this roadmap defines no Laplace transform. Ownership against the open pull requests was not checked beyond this: the change introduces no object.

Source independence: changed passages only; no passage changed since `7e07ecc`; the one clause the pull request changes was compared with 1 source (the declarations of Mathlib pull request #40582), nothing shared beyond the two declaration names; largest share DLMF Chapter 2, named on 116 README lines against 16 for the other references; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: the methods of DLMF Chapter 2 (Watson's lemma, Laplace's method, stationary phase, Euler–Maclaurin; Olver 1974, Wong 1989, Bleistein–Handelsman 1975 in the README's references) are what SpecialFunctionsAiry, SpecialFunctionsParabolicCylinder and SpecialFunctionsStruve consume for large-argument expansions. Rests on the README's references and those roadmaps' text.

## Not verifiable

- The sentence "DLMF assumes for 2.3.8 only that the integral converges for large `x`" (untouched): DLMF §2.3 is not among the texts held for this roadmap, and it was not fetched since no change touches it.
- The other open pull request's version of this folder: its files were not available here.
- The parts of the description about the other roadmap folders: each has a review of its own; only the totals and what concerns this folder were checked.

## Source issues

- none

## For the human reviewers

- none
