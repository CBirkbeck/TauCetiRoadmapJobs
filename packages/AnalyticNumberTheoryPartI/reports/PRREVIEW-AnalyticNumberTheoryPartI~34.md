# Review of AnalyticNumberTheoryPartI (pull request #4811 at a1addea)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `953bb29`, together with the pull request's title and description. The source line of §0.6 now places Bombieri's Landau–Page lemma in §6, p. 39, which is where the source has it, and `Suggested.lean` imports the ramification-group module under the name it has at the new Tau Ceti pin; the file elaborates and no finding remains. The earlier finding on the second owner of Linnik's theorem is deferred to changes outside this folder and is not counted. There are no small corrections and three format notes, all in untouched text and none blocking. Nothing is left for a human to decide.

## N01 — Untouched text: the References entry [99] names only "§10, Théorème 20"

§0.6, §1.10 and the docstring of `linnik_least_prime` cite [99] for §6 (the Landau–Page lemma and Théorème 13, p. 39); the References entry (README.md line 3572) could list both locators. Carried over.

## N02 — Untouched text: the Tau Ceti input of §0.34c is listed neither under Exact supplier contracts nor in Layer 0's Dependencies

`Matrix.det_gram_le_prod_norm_sq` is named in §0.34c (line 792) and in Layer 0's Proof-route checks (line 812), but in neither of the two places a reader looks for library inputs. Carried over; for a separate pull request.

## N03 — Untouched text: §§0.6 and 0.18 cite Iwaniec–Kowalski, which has no References entry

Lines 150 and 481 cite "Iwaniec–Kowalski Theorem 5.26" and "Theorem 5.27"; the References have no entry for the book. Carried over; for a separate pull request.

## Previous findings

- R01 — not repaired: deferred (D01)
- C01 (description silent on the `Suggested.lean` conflict with #3027) — repaired: the description now says "The two changes to that `Suggested.lean` conflict in one sentence of its module docstring, the list of Layer 1 statements … The declarations merge without conflict."
- C02 (§0.6's "Bombieri §5 p.39") — repaired: line 150 reads "Bombieri §6 p.39"; the lemma stands in §6 on printed p. 39 of the source. The description states the change.
- N01 ([99] entry) — not repaired: line 3572 still ends "§10, Théorème 20"; kept as N01.
- N02 (Gram determinant input) — not repaired: named at lines 792 and 812 only; kept as N02.
- N03 (Iwaniec–Kowalski) — not repaired: lines 150 and 481 unchanged apart from the Bombieri locator; kept as N03.

## Deferred findings

- D01 — stands

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| 1 | §0.6 locator "Bombieri §6 p.39" | Bombieri 1987, opening of §6 | §6 heading, then Linnik's theorem, then the Landau–Page lemma, all on the page printed 39 (the page before carries 38) | locator correct |
| 2 | §0.6 statement against that lemma | hypotheses | README: `q,|t|≤T`, region `1−c/log T`, one real exceptional zero removed by §0.34. Source: `T≥2`, primitive characters of modulus `≤T`, `|t|≤T`, at most one exception, real and simple | source supports it; §0.34 removes the exception |
| 3 | §0.6 Checks beside the changed line | `T=3`; trivial zeros; `ζ(1)` junk value | `(log 3)/2=0.5493`, README says `0.549`; `Re ρ≤0≤1−c/log T` once `c≤log 2≤log T`; `(0.5772−2.5310)/2=−0.977`, README says `≈−0.98` | all three true |
| 4 | Changed import against its uses (Artin conductor sums, `Suggested.lean` lines 688–698) | module at the pin | `TauCeti/RingTheory/LocalRing/RamificationGroup/Basic.lean` defines `TauCeti.IsLocalRing.ramificationGroup (i : ℤ) : Subgroup G`; the old module name is now a directory; the uses elaborate | import resolves, statements unchanged |

The diff changes no statement. The rows of the previous review for `linnik_least_prime` and for §1.10 stand as in the previous review, of `953bb29`.

- Source locators checked: 1 (Bombieri 1987, §6, Landau–Page lemma; `bombieri1987` lines 1173–1190, printed page number read at line 1170 for the preceding page). None of the fifteen seeded targets lies in the changed text.
- Library declarations opened at the pin: 1 (`TauCeti.IsLocalRing.ramificationGroup`, in `TauCeti/RingTheory/LocalRing/RamificationGroup/Basic.lean`); README line 3493 cites it by that name, which the pin has.
- Roadmap as a record: against the merge base the folder changes by 34 insertions and 3 deletions; 0 layers or items removed, renumbered or retitled; 1 heading added (§1.10); 1 Lean declaration added, 0 removed. The import line is the merge base's own (it came with the pin bump on main) and is no change of this pull request.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AnalyticNumberTheoryPartI/Suggested.lean` exits 0 with 63 warnings, all `declaration uses sorry`, no error.
- Pull request text against the head: the title, the table row "AnalyticNumberTheoryPartI | §1.10", "`AnalyticNumberTheoryPartI/Suggested.lean` states Linnik's theorem of the new §1.10 as `linnik_least_prime`. No other Lean changes." (two Lean files changed, the other the ArithmeticGaloisRepresentations docstring it names), "In AnalyticNumberTheoryPartI, the source line of §0.6 cites Bombieri's Landau–Page lemma in §6 of *Le grand crible*, p. 39, where it stands, in place of §5", and the note on Linnik's second statement and the two conflicts with #3027 agree with the head. Every changed file lies in a folder the pull request names as its own; nothing outside `TauCetiRoadmap/` is changed.
- Overlaps: no id this README cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id of this roadmap. #3027 still conflicts in this folder's `Suggested.lean`; the description states the order ("whichever merges second keeps both additions").

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros (main), ZerosOfLFunctions (main and the open revision #3027) and ExplicitNumberFields (main) for the objects of the change; the change adds no object; Linnik's theorem remains shared with RieszSumsOverPrimesAndExceptionalZeros §1.7b (iii) and #3027's §1.7b of this roadmap, owner unsettled (D01, deferred); nothing else shared.

Source independence: changed passages only; 1 passage compared (the source line of §0.6, a locator) with 1 source (`bombieri1987` §6, in French), none shared; largest share `bennettsiksek2020`, 20 of 214 bracketed citations; contents not compared, since no layer is added, removed or reordered.

Research link: §1.10 is Linnik's theorem (Linnik 1944; Bombieri 1987, Théorème 13), deduced here from the exclusion of Landau–Siegel zeros (§0.34, the 2026 preprint [109]) and the log-free density estimate of Jutila 1977 and Montgomery 1969 (§1.7); GaloisSectionsPadicPeriodMaps uses it. Rests on the README and `bombieri1987`.

## Not verifiable

- The pull request's description was read in full as it stands now; the pull request's head has since moved past `a1addea`, so the description may describe later changes. Its sentences about this folder were checked against `a1addea` only.
- Iwaniec–Kowalski, Theorem 5.26, cited on the changed line of §0.6, was not opened: the book is not among the texts available to this review, and the change does not touch that locator.

## Source issues

- none

## For the human reviewers

- none
