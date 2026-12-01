# Review of LinearFormsInLogarithms (pull request #3391 at 8297569)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `f45d14a` (0 lines), so this round read the pull request's title and description against the head. What they say about this folder is now true: the 3.1 restatement dropped from `Suggested.lean` and replaced by an import and a `#check`, 3.5 keeping its name and gaining a pointer to IntegralIwasawaTheory §4.1b, the pin `2fd255d`, line 322, and the pinned Siegel lemma being a different statement. No finding; two small corrections (the description's insertion and deletion counts are out of date; one carried point about untouched text) and no format note, none blocking. Nothing is left for a human to decide.

## C01 — The description's size of the diff, "20 files, 96 insertions, 70 deletions", is three lines short on each side

A human told to read the diff before approving is given its size, and the size is that of an earlier head. Against the merge base `e4921d5` the head changes 20 files with 99 insertions and 73 deletions (18 READMEs and two `Suggested.lean` files, as the description says; this folder accounts for 21 insertions and 16 deletions). Text that would be right: "(20 files, 99 insertions, 73 deletions)".

## C02 — Untouched text: the README's summary (lines 44–49) and "Downstream consumers" (lines 1198–1219) name consumers that do not consume this roadmap

Carried from the previous review; the folder did not change. The bullet says DiophantineApproximationAndTranscendence consumes this roadmap "through its supplier table, whose names are frozen", and that IntegralIwasawaTheory takes 8.10 from here. On main neither roadmap's README names this roadmap (0 occurrences in each, and in the first one's `Suggested.lean`), and IntegralIwasawaTheory states its own sizes and Siegel's lemma in §4.1b (heading at its line 558). The one name this pull request changed in the bullet, `NumberField.one_le_norm_mul_house_pow`, is right. A separate change would bring the two bullets and the summary sentence in line with main; the description already leaves the ownership of Siegel's lemma with a constant to a human decision, which is the same question.

## Previous findings

- No finding (R) in the previous report, of `f45d14a`; its two small corrections are accounted for here.
- C01 (description written for an earlier head) — repaired: the description now says "It changes two `Suggested.lean` files", that 3.5 "keeps its statement and its *Lean:* name", "line 322", and the pin `2fd255d`. The stale counts are C01 above.
- C02 (stale consumer bullets, untouched text) — not repaired: README lines 44–49 and 1198–1219 unchanged; C02 above.

## Verified sound

| Statement (place) | Instance | Values computed on each side | Result |
|---|---|---|---|
| 3.1 Liouville, as the description states it (README 497; `#check` at Lean 69) | `K = ℚ(i)`, `α = 1 + i`, either `σ` | `‖σα‖ = √2`, house `√2`, exponent `d − 1 = 1`: `√2 · √2 = 2 ≥ 1`; norm `2` | holds |
| 3.1 | `K = ℚ(√5)`, `α = (1 + √5)/2`, `σ` the conjugate | `0.61803 · 1.61803 = 1.00000`; norm `−1` | equality: exponent sharp |
| 3.1 against the pinned declaration | Tau Ceti `NumberTheory/Height/House.lean` line 402, elaborated | `IsIntegral ℤ x → x ≠ 0 → ∀ σ : K →+* ℂ, 1 ≤ ‖σ x‖ * house x ^ (finrank ℚ K − 1)`; description: the same | agree |
| 3.5 (README 547–556; Lean 322), description: "another statement" than the pinned Siegel lemma | `K = ℚ(i)`, one equation `ξ₀ + i ξ₁ = 0`, `A = 1` (`M = 1`, `N = 2`) | 3.5: `2M = 2 ≤ N`, `ξ = (−i, 1)`, house `1 ≤ 2C`. Pinned lemma: needs `d·M = 2 < 2`, false; integer solutions only `0` | description true: the two differ |
| 3.5 pointer to IntegralIwasawaTheory §4.1b (README 550–552) | §4.1b on main, line 566; `M = 0`, `N = 1` | there `N ≥ 1`, `2M ≤ N`, bound `C N A`, unit vector `1 ≤ C·A`; here `0 < M` excludes it | sentence true |
| Description: 3.5 "declares with `sorry` (line 322)" | `Suggested.lean` | `NumberField.house.exists_const_ne_zero_int_vec_house_le` at line 322; `exists_siegelConstant` and `exists_const_ne_zero_int_vec`: 0 hits in pinned Tau Ceti | true |

The rows for the untouched statements stand as in the previous review, of `f45d14a`.

- The folder's diff since `f45d14a`: empty. Against the merge base `e4921d5`: 21 insertions, 16 deletions, 9 layers before and after, no heading removed, one Lean declaration removed (the 3.1 restatement, which the pinned library proves and the README item names).
- Description sentences about this folder checked against the head: 11 (two `Suggested.lean` files changed; 3.1 dropped, imported, pinned; 3.1 keeps its statement and names the library declaration; suggested homes; consumer interface name; 3.5 name, pointer and line 322; the `Liouville.lean` provenance row at README 1468; `STATUS.md` still listing 3.1 as absent; pin `2fd255d`; the pinned Siegel lemma's hypotheses; 18 READMEs). One is out of date (C01).
- Library declarations opened at the pins: Tau Ceti `NumberTheory/Height/House.lean` line 402; `NumberTheory/NumberField/SiegelsLemma.lean` line 151 (unknowns in `ℤ`, hypothesis `finrank ℚ K * card α < card β`).
- Cross-roadmap citations resolved on main: IntegralIwasawaTheory §4.1b (heading at 558, statement at 566); DiophantineApproximationAndTranscendence lines 257 and 3938 for the library name.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. `lake env lean` on `TauCetiRoadmap/LinearFormsInLogarithms/Suggested.lean`: exit 0, 72 `sorry` warnings, no error, no other warning. No statement changed, so the one-tactic probe has nothing new to try.
- Outside the folder the pull request touches only the 17 other roadmap folders that are its own. The seeded sample falls in no changed passage; no locator was reopened this round.

Overlap check: read DiophantineApproximationAndTranscendence (main), IntegralIwasawaTheory (main), SubspaceTheorem (as in the previous review). Liouville's inequality 3.1: realised by Tau Ceti, cited here and by DiophantineApproximationAndTranscendence. Siegel's lemma with a constant: stated here (3.5) and in IntegralIwasawaTheory §4.1b, cross-referenced; the double statement predates this change (C02). SubspaceTheorem shares nothing.

Source independence: changed passages only; the folder has no passage changed since `f45d14a`, so none was compared this round (the previous review compared 4 passages with 3 texts, none shared); largest share W00, 19 of 44 `*Source:*` lines; arrangement not compared, since no layer is added, removed or reordered.

Research link: the headline targets are Baker's theorem on linear forms in logarithms (Baker 1975, ch. 2), the Schneider–Lang criterion and its corollaries (Waldschmidt 2000, ch. 4) and Brumer's `p`-adic analogue (Brumer 1967), which gives Leopoldt's conjecture for abelian fields. Rests on the README's summary and References.

## Not verifiable

- The description is cut in its "Not done" paragraph; what follows the cut was not read.
- The Tau Ceti commit `b16b8b6a77a`, which the description cites for other roadmaps' declarations, is not available here; it bears on no claim about this folder.
- The open revision of DiophantineApproximationAndTranscendence and IntegralIwasawaTheory was not read from files; the overlap tool reports no id of this roadmap that it drops.

## Source issues

- none

## For the human reviewers

- none
