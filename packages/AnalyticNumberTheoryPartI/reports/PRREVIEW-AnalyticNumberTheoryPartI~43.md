# Review of AnalyticNumberTheoryPartI (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 41 lines changed since `9b33c79`. Accepted: the change is confined to the two generated status files of the folder (`STATUS.md` and `PROGRESS.md`), which arrived with the merge of `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, so every statement stands as previously reviewed. There are no findings and no small corrections; the one format note of the previous review is carried over, not blocking, and one licence question remains for a human.

## N01 — The README cites one supplier section under two labels

The `*Needs:*` line of §0.7 (line 165) says "ImaginaryQuadraticClassNumber §2.2", while the statement of §0.7 (line 159), the Check of §2.7 (line 1438), the merge-order paragraph (line 3530) and the subsection `### From ImaginaryQuadraticClassNumber` (line 3584) still say H2.2. Both resolve (that roadmap's conventions map H2.1–H2.4 to §§2.1–2.4, and its §2.2 is "Analytic specialization and the exact constants"), so nothing is broken; writing §2.2–§2.4 throughout would spare a reader the detour through that table.

## Previous findings

- none: the previous review, of `9b33c79`, had no findings and no small corrections. Its format note N01 is not repaired (the README is unchanged) and is written again above.

## Verified sound

The diff changes no statement; the rows below are for statements the changed status text cites (§1.5a with its constant `3π/2`, and §1.5, which it says follows from §1.5a).

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| A | §1.5a, weighted Hilbert inequality, constant `3π/2` | `λ=(0,1)`, `u=(1,i)`, `δ=(1,1)`; singleton | two off-diagonal terms `1·(−i)/(−1)=i` and `i·1/1=i`, sum `2i`, modulus 2; bound `(3π/2)(1+1)=3π≈9.42`; singleton: `0≤…` | true; agrees with the README's own witness `2i` |
| B | §1.5, mean square of a Dirichlet polynomial, error `6πΣn|a_n|²` | `N=2`, `a=(1,1)`, any `T≥0`; `N=0` | integral `4T+4sin(T log 2)/log 2`; main term `4T`; difference `≤4/log 2≈5.77`; bound `6π·3≈56.5`; `N=0`: `0≤0` | true |
| C | Row bound quoted in the progress text, `Σ_{j≠i} sin^(−2)(π(x_i−x_j)) ≤ π²/(12δ²)` | `N` equally spaced points, `δ=1/N`; `N=2` | left `(N²−1)/3`; right `π²N²/12≈0.822N²`; `N=2`: `1≤3.29` | true |

The rows of the previous reviews for the statements this change does not touch stand as in the previous review, of `9b33c79`.

- Change since `9b33c79`: 41 lines (24 insertions, 17 deletions), all in `STATUS.md` and `PROGRESS.md`; both files, and `metadata.toml`, are byte-identical to `main`'s. `README.md` and `Suggested.lean` have no diff against `9b33c79`.
- Section ids named in the changed status text: all resolve in the README (§§0.1, 0.6, 0.9, 0.18, 0.24, 0.28, 0.32, 0.34, 1.4, 1.5, 1.6, 2.18a, 3.23 as headings; §§0.11a, 0.30a, 0.34a, 1.5a as labelled units inside §§0.11, 0.30, 0.34, 1.5).
- Source locators checked against the text: 0; none of the seeded sample's fifteen targets lies in a changed passage, and the change touches no locator.
- Cross-roadmap citations resolved: 1 (for N01: ImaginaryQuadraticClassNumber §2.2, heading present at this head, with its old-to-new label map). The changed passages cite no other roadmap, so there is no table of supplier citations for them.
- Record against the merge base: 4 layers, none removed or retitled; 0 headings removed, 5 added (§§1.4e, 1.6a, 1.7a, 1.7b, 2.42a); 0 Lean declarations removed, 1 added (`deuring_heilbronn_repulsion`); unchanged since the previous review.
- Changes outside the folder: every file the pull request changes against its merge base lies in one of the roadmap folders named as the pull request's own (or is the family index `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/README.md`); none elsewhere.
- Automatic checks: the worker's run passed every check. Dependency check: `depcheck: 29 roadmaps, 125 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 64 warnings, all `declaration uses sorry`, as in the previous review.
- Pull request text: its one sentence on this roadmap in the part read (§§1.4e, 1.7a and 1.7b stated without the effectivity of the constants) agrees with the head; the status files came from `main` and need no mention. Overlap leads: no id this roadmap cites is dropped by an open pull request, this pull request drops none of this roadmap's ids, and the one other open pull request that changes this folder merges cleanly with this one.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, ZerosOfLFunctions and ExplicitNumberFields as in the previous review; nothing shared beyond what that review recorded: Linnik's theorem has one owner statement here (§1.10), and the class-number formula is owned by ImaginaryQuadraticClassNumber §2.2 and cited, not restated, here.

Source independence: changed passages only; 2 passages (the generated status and progress texts, which quote no source) compared with 0 sources, none shared; contents not compared, since no layer is added, removed or reordered.

Research link: §§1.7a–1.7b and 1.10 are the Deuring–Heilbronn repulsion and Linnik's least-prime theorem (Linnik 1944; Knapowski 1962; Gallagher 1970; Bombieri, Astérisque 18, §6); §1.4e is the conductor-uniform character prime-number estimate (Iwaniec–Kowalski 2004, Theorem 5.27, as used by Bennett–Siksek 2020). Rests on the README and on `bombieri1987` and `bennettsiksek2020`.

## Not verifiable

- As in the previous review: Iwaniec–Kowalski [117], Davenport [112], Linnik [118], Knapowski [119], Gallagher [120], Bach [121], Belabas–Diaz y Diaz–Friedman [122] and Bennett–Martin–O'Bryant–Rechnitzer [48] (no text held); the printed page 374 of Bennett–Siksek (the text held is the preprint).
- The pull request's description was available only in part (its later paragraphs were cut off in the copy read); the sentences on this roadmap that the previous review checked are untouched by this change.
- The links of the two status files to the library's documentation pages were not followed: the files are generated from a library commit later than may be pinned here, and are `main`'s text, not this pull request's.

Automatic checks set aside as false positives: a run of the checks by hand, without the list of folders that belong to this pull request, reports the pull request's other roadmap folders as changes outside this folder; they are its own, each with a review of its own, and the worker's run does not report them.

## Source issues

- none

## For the human reviewers

- Licence: Bach [121] and Belabas–Diaz y Diaz–Friedman [122] (Math. Comp., cited by §2.42a) and Jutila [R97] (Math. Scand., cited by §1.7) are cited by publisher locator with no text held; whether the publishers' pages are open archives is yours to settle.
- The two recorded decisions concern roadmaps under RiemannHypothesisForDirichletLFunctions; this folder removes nothing, so neither was needed here.
