# Review of AnalyticNumberTheoryPartI (pull request #4811 at 34f1e05)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `a1addea` (0 lines), so this round read the pull request's title and description against the head. Every sentence they write about this roadmap agrees with the head (§1.10 and `linnik_least_prime`, the §0.6 locator, the second statement of Linnik's theorem and the conflict with #3027), the file elaborates and the dependency check is clean; no finding remains. The earlier finding on the second owner of Linnik's theorem is deferred to changes outside this folder and is not counted. There are no small corrections and three format notes, all carried over in untouched text and none blocking. Nothing is left for a human to decide.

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
| 1 | `linnik_least_prime` against §1.10 (cited by the description) | `(m,a)`=(2,1), (3,2), (4,−1), (7,1); `a≡−1` | least primes 3, 2, 3, 29; `3≡−1 [ZMOD 4]` holds; least prime `≡−1 mod m` is `≥m−1`, so `L≥1` as the Check says | README and Lean agree: `m≥2`, `IsCoprime a m`, `p≤C·m^L`, `C,L>0` real |
| 2 | Description: "RieszSumsOverPrimesAndExceptionalZeros §1.7b (iii) on `main` states the same polynomial bound … `exists_prime_modEq_le`" | that roadmap on main | heading 1.7b at README line 503; `Suggested.lean` line 131: `∃ L>0, ∀ q a, 3≤q → Coprime a q → ∃ p prime, p≡a [MOD q], p≤q^L` | true (`q≥3`, no constant `C`; the same bound) |
| 3 | Description: the two `Suggested.lean` changes "conflict in one sentence of its module docstring"; READMEs do not conflict | three-way merge of scratch copies: main, this head, #3027's head | `Suggested.lean`: one conflict hunk, the Layer 1 list of the module docstring; both theorems kept. `README.md`: 0 conflicts; #3027 has §1.7b at its line 1074 | true |
| 4 | Description: "No other Lean changes" | `.lean` files differing from the merge base | 3 files: AlgebraicTopologyPartII (2 lines, `continuous_subtypeVal`), AnalyticNumberTheoryPartI (+`linnik_least_prime`, docstring sentence), ArithmeticGaloisRepresentations (docstring sentence) | true, all three named |
| 5 | Description: §0.6 cites Bombieri "§6 … p. 39 … in place of §5"; §1.10 cites "§6, Théorème 13, p. 39"; [99] already in the References | README lines 150, 1084, 3572 | line 150 "Bombieri §6 p.39" (base: §5); line 1084 "[99], §6, Théorème 13, p. 39"; entry [99] at 3572 | true |

The diff since `a1addea` changes no statement. The rows of the earlier reviews for §0.6 and §1.10 stand as in the previous review, of `a1addea`.

- Source locators checked: 0 new (no changed passage; none of the fifteen seeded targets lies in changed text). The Bombieri §6 locator was read at the source by the previous review.
- Library declarations opened at the pin: 0 new; the file elaborates against the pins.
- Cross-roadmap citations resolved: RieszSumsOverPrimesAndExceptionalZeros §1.7b and `exists_prime_modEq_le` (main); GaloisSectionsPadicPeriodMaps cites §1.10 at its README lines 1273, 1281 and 1516 (this head). No section changed since `a1addea` cites another roadmap, so there is no table of supplier citations.
- Roadmap as a record: against the merge base the folder changes by 34 insertions and 3 deletions; 0 layers or items removed, renumbered or retitled; 1 heading added (§1.10); 1 Lean declaration added, 0 removed. All 37 lines are the §0.6 locator, §1.10, the consumer line for GaloisSectionsPadicPeriodMaps and the Lean docstring and theorem, each covered by the description.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 159 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AnalyticNumberTheoryPartI/Suggested.lean` exits 0 with 63 warnings, all `declaration uses sorry`, no error.
- Pull request text against the head: title, the table row "AnalyticNumberTheoryPartI | §1.10", the sentences on §0.6, on `linnik_least_prime`, on the sources of §1.10 and the note on Linnik's second statement agree with the head (rows 2–5). Every changed file lies under `TauCetiRoadmap/`, in folders the pull request names as its own.
- Overlaps: no id this README cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id of this roadmap. #3027 conflicts in this folder's `Suggested.lean` only; the description states the order ("whichever merges second keeps both additions to that list").

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros (main), ZerosOfLFunctions (main and the open revision #3027) and ExplicitNumberFields (main) for the objects of the change; nothing changed since `a1addea`; Linnik's theorem remains shared with RieszSumsOverPrimesAndExceptionalZeros §1.7b (iii) and #3027's §1.7b of this roadmap, owner unsettled (D01, deferred); nothing else shared.

Source independence: changed passages only; 0 passages compared, since the folder has no changed passage since `a1addea`; largest share `bennettsiksek2020`, 20 of 214 bracketed citations; contents not compared, since no layer is added, removed or reordered.

Research link: §1.10 is Linnik's theorem (Linnik 1944; Bombieri 1987, Théorème 13), deduced here from the exclusion of Landau–Siegel zeros (§0.34, the 2026 preprint [109]) and the log-free density estimate of Jutila 1977 and Montgomery 1969 (§1.7); GaloisSectionsPadicPeriodMaps uses it. Rests on the README and `bombieri1987`.

## Not verifiable

- The description as quoted to this review is cut near its end, inside the note on new dependencies between roadmaps; what follows the cut was not read.
- The description's counts and sentences about other folders (17 suppliers, 27 consumers, 49 gaps, the changes in each other roadmap) were not checked here beyond the Lean files; each of those folders has its own review.
- Iwaniec–Kowalski, Theorem 5.26 (§0.6) was not opened: the book is not among the texts available to this review, and nothing changed there.

## Source issues

- none

## For the human reviewers

- none
