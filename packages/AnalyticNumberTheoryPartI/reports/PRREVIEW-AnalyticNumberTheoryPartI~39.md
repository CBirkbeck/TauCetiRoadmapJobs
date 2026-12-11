# Review of AnalyticNumberTheoryPartI (pull request #4811 at c8fbd94)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `fac0236` (0 lines), so this round read the pull request's title and description, as they stand now, against the head. The title's count of 78 agrees with the description's own figures, and every sentence the description writes about this roadmap agrees with the head (the §0.6 locator, the new §1.10 and `linnik_least_prime`, the list of Lean changes, the second statement of Linnik's theorem and the order against #3027); the file elaborates and the dependency check is clean, so no finding remains. The earlier finding on the second owner of Linnik's theorem is deferred to changes outside this folder and is not counted. There are no small corrections and three format notes, all carried over in untouched text and none blocking. Nothing is left for a human to decide.

## N01 — Untouched text: the References entry [99] names only "§10, Théorème 20"

§0.6, §1.10 and the docstring of `linnik_least_prime` cite [99] for §6 (the Landau–Page lemma and Théorème 13, p. 39); the References entry (README.md line 3572) could list both locators. Carried over.

## N02 — Untouched text: the Tau Ceti input of §0.34c is listed neither under Exact supplier contracts nor in Layer 0's Dependencies

`Matrix.det_gram_le_prod_norm_sq` is named in §0.34c (line 792) and in Layer 0's Proof-route checks (line 812), but in neither of the two places a reader looks for library inputs. Carried over; for a separate pull request.

## N03 — Untouched text: §§0.6 and 0.18 cite Iwaniec–Kowalski, which has no References entry

Lines 150 and 481 cite "Iwaniec–Kowalski Theorem 5.26" and "Theorem 5.27"; the References have no entry for the book. Carried over; for a separate pull request.

## Previous findings

- R01 — not repaired: deferred (D01)
- N01 ([99] entry) — not repaired: line 3572 still ends "§10, Théorème 20"; kept as N01.
- N02 (Gram determinant input) — not repaired: named at lines 792 and 812 only; kept as N02.
- N03 (Iwaniec–Kowalski) — not repaired: lines 150 and 481 unchanged; kept as N03.

## Deferred findings

- D01 — stands

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| 1 | `linnik_least_prime` against §1.10 (cited by the description) | `(m,a)`=(2,1), (3,2), (4,−1), (7,1); `m=1`; `m=0, a=1`; `m=4, a=0` | least primes 3, 2, 3, 29; `m=1` gives `p=2≤C`; `m=0`: `IsCoprime 1 0` holds but `p≡1 mod 0` forces `p=1`, so `2≤m` is needed; `IsCoprime 0 4` fails | README and Lean agree: `m≥2`, `IsCoprime a m`, `p≤C·m^L`, real `C,L>0` |
| 2 | Title "Close 78 declared supplier gaps" against the description's counts | the description's own figures | 39 + 17 = 56 citations; + 8 + 4 + 5 + 2 further = 75; + 3 stated in the consumer = 78 | consistent |
| 3 | Description: "the source line of §0.6 cites Bombieri's Landau–Page lemma in §6 … p. 39 … in place of §5" | README line 150 at head and at the merge base | head "Bombieri §6 p.39"; base "Bombieri §5 p.39" | true |
| 4 | Description: `Suggested.lean` "states Linnik's theorem of the new §1.10 as `linnik_least_prime`" | folder diff against the merge base | 1 heading added (§1.10), 1 declaration added, 0 removed; module docstring's Layer 1 sentence extended | true |
| 5 | Description: `continuous_subtypeVal` "in five continuity proofs", `contMDiff_subtypeVal` in ComplexComparisonPartII, one docstring sentence in ArithmeticGaloisRepresentations; "No other Lean changes" | `.lean` files differing from the merge base | 5 files: AlgebraicTopologyPartII (2 names), StableHomotopyKTheory (3 names), ComplexComparisonPartII (1 name), ArithmeticGaloisRepresentations (docstring), this folder; 2+3=5 | true, all five named |
| 6 | Description's note: RieszSumsOverPrimesAndExceptionalZeros §1.7b (iii) on main states the same bound as `exists_prime_modEq_le`; order against #3027 stated | that roadmap on main; the description's merge-order list | heading 1.7b at its README line 503, "at most `q^L` (`exists_prime_modEq_le`)" at line 650; order line "this pull request → #4172 → #3027 → #4628" | true; order stated |

The diff since `fac0236` changes no statement. The rows of the earlier reviews for §0.6 and §1.10 stand as in the previous review, of `fac0236`.

- Source locators checked: 0 new (no changed passage; none of the fifteen seeded targets lies in changed text).
- Library declarations opened at the pin: 0 new; the file elaborates against the pins.
- Cross-roadmap citations resolved: RieszSumsOverPrimesAndExceptionalZeros §1.7b and `exists_prime_modEq_le` (main). No section changed since `fac0236` cites another roadmap, so there is no table of supplier citations.
- Roadmap as a record: against the merge base the folder changes by 34 insertions and 3 deletions; 0 layers or items removed, renumbered or retitled; 1 heading added (§1.10); 1 Lean declaration added, 0 removed. The lines are the §0.6 locator, §1.10, the consumer line for GaloisSectionsPadicPeriodMaps, and the Lean docstring and theorem, each covered by the description.
- Automatic checks: the worker's all passed. Dependency check: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AnalyticNumberTheoryPartI/Suggested.lean` exits 0 with 63 warnings, all `declaration uses sorry`, no error.
- Pull request text against the head: title, the sentences on §0.6, on `linnik_least_prime`, on the Lean changes and the note on Linnik's second statement agree with the head (rows 2–6). Every changed file lies in this folder or in one the pull request names as its own.
- Overlaps: no id this README cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id of this roadmap. #3027 conflicts in this folder's `Suggested.lean` only; the description states the order.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros (main), ZerosOfLFunctions (main and the open revision #3027) and ExplicitNumberFields (main) for the objects of the change; nothing changed since `fac0236`; Linnik's theorem remains shared with RieszSumsOverPrimesAndExceptionalZeros §1.7b (iii) and #3027's §1.7b of this roadmap, owner unsettled (D01, deferred); nothing else shared.

Source independence: changed passages only; 0 passages compared, since the folder has no changed passage since `fac0236`; largest share `bennettsiksek2020`, 20 of 214 bracketed citations; contents not compared, since no layer is added, removed or reordered.

Research link: §1.10 is Linnik's theorem (Linnik 1944; Bombieri 1987, Théorème 13), deduced here from the exclusion of Landau–Siegel zeros (§0.34, the 2026 preprint [109]) and the log-free density estimate of Jutila 1977 and Montgomery 1969 (§1.7); GaloisSectionsPadicPeriodMaps uses it. Rests on the README and `bombieri1987`.

## Not verifiable

- The description's counts and sentences about other folders (27 suppliers, 28 consumers, the changes in each other roadmap) were checked only for agreement with each other and with the list of changed Lean files; each of those folders has its own review.
- Iwaniec–Kowalski, Theorem 5.26 (§0.6) was not opened: the book is not among the texts available to this review, and nothing changed there.

Automatic checks set aside as false positives: run by hand on this one folder, the check for changes outside the roadmap folder reports the pull request's other roadmap folders (for example a changed line of another roadmap's README that is not a supplier addition to this one); every such file lies in a folder the pull request names as its own, each with a review of its own, and the worker's own run passed.

## Source issues

- none

## For the human reviewers

- none
