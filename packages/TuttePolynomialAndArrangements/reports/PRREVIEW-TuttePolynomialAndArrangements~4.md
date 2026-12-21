# Review of TuttePolynomialAndArrangements (pull request #6060 at b831d87)

**Verdict:** accepted

**Summary.** An incremental re-review of the 19 lines changed since `4610b53`: the theorem of 3.6 that a characteristic-zero base change of an integral arrangement has the intersection poset of the rational one is renamed `nonempty_orderIso_toRat` in `Suggested.lean` and in the README, and nothing else changes; the statement is as before, the file elaborates, and the description now says that `Suggested.lean` stops restating what Tau Ceti proves. No finding; one small correction carried over from the previous review, on untouched text, not blocking. The two questions for the human reviewers stand.

## C01 — Untouched text: `README.md`, Scope and ownership (lines 824–825) calls three roadmaps that are on `main` "open … (not on main)"

SpanningTreesAndShortestPaths, MatroidOptimization and GraphColouring each have a folder under `TauCetiRoadmap/` on `main`, so "The open roadmaps SpanningTreesAndShortestPaths, MatroidOptimization and GraphColouring (not on main) border this one" describes an earlier state and a reader would look for three pull requests that no longer exist. "The roadmaps SpanningTreesAndShortestPaths, MatroidOptimization and GraphColouring border this one; …" would be right. The sentence on PseudolineArrangementsAndOrientedMatroids (line 836) is still accurate.

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for.

- C01 (previous) — repaired: the description now reads "§§1.1, 1.2, 4.1 and 4.2 name the Tau Ceti declarations that realise them, `Suggested.lean` uses those, and the Checks that reported computer runs are removed."
- C02 (previous) — not repaired: "The open roadmaps SpanningTreesAndShortestPaths, MatroidOptimization and GraphColouring (not on main) border this one" (lines 824–825); written again as C01 above.
- N01 (previous) — repaired: `theorem nonempty_orderIso_toRat` (`Suggested.lean` line 290), and 3.6 names `Arrangement.nonempty_orderIso_toRat` (README line 537); the old name occurs nowhere in the repository or at an open head.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.6 `nonempty_orderIso_toRat` (renamed; statement unchanged) | points `0, 2` of `ℤ` over a field `K` of characteristic `0`; `d` empty; contrast `ℤ/2` | `L(A_K)`: `V`, `{0}`, `{2}`, 3 elements, as `L(A_ℚ)`; `ι` forced empty, `L = {V}` both sides; over `ℤ/2` 2 elements, excluded by `CharZero` | holds | none |
| 3.6 good reduction (README bullet reflowed; cites the renamed theorem) | same two points, `p = 2`, `p = 3` | `p = 2`: 2 against 3 elements, so `N ≥ 2`; `p = 3`: 3 against 3 | holds | none |
| Lean: renamed theorem against the README | `simp`, `rfl`, `infer_instance` on a copy; elaborated type | none closes; type keeps `[Fintype ι] [Fintype d] (K) [Field K] [CharZero K]` and concludes `Nonempty (… ≃o A.toRat.IntersectionPoset)` | agree | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `4610b53`.

- Changed passages: 2 (the *Good reduction* bullet of 3.6, reflowed with the new name; the theorem's name and binder line break). No section, target, source or `*Needs:*` line is added or changed; the `*Needs:*` of 3.6 cites no other roadmap, so there is no supplier citation to tabulate.
- Source locators in the changed passage: EC1, Prop. 3.11.9 (unchanged; read at the previous round). The seeded sample falls outside the changed lines except 3.6, whose locators are unchanged.
- Elaboration: `Suggested.lean` elaborates with 32 `sorry` warnings and nothing else.
- Dependency check output: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`. The check of citation signs reports 0 problems. No supplier gap.
- Section classifications: the entries for this folder are unchanged in substance (Layer 3 and 3.1–3.3 `strengthened`, the other sixteen `editorial`); 3.6 is new against `main` and has no entry to classify; the repository's check reports 0 problems with the record.
- Pull request text against the head: the paragraph on this roadmap is accurate; the rename needs no mention. `metadata.toml` has `core = true`. Nothing outside the pull request's own folders and its classification file changes.
- Filed text: none found.

Overlap check: read MatroidOptimization, MatroidZetaFunctions, MobiusFunctionsOfLattices (main), SwitchingGamesForestCountsAndBracedGrids and NowhereZeroFlowsAndCycleDoubleCovers (open); nothing shared. The change adds no object; no other roadmap or open head uses either name of the renamed theorem.

Source independence: changed passages only; 1 passage compared with 1 source (EC1 Prop. 3.11.9), none shared (the bullet's words are those of the previous head, reflowed); largest share Ardila, 24 of 63 locators; no layer added, removed or reordered, so the arrangement was not compared; Stanley's lecture notes on arrangements could not be read.

Research link: The change adds the finite field method and the Shi arrangement as in Stanley, *Enumerative Combinatorics* vol. 1 (2012), §3.11, and Ardila (2015), §6.4, beside Zaslavsky's region counts (1975) and Brylawski's universality of the Tutte polynomial (1972); rests on the README's references and on EC1 and Ardila as read.

Scope: mainstream mathematics — the added targets are stated in Stanley, *Enumerative Combinatorics* vol. 1, 2nd ed. (Cambridge University Press, 2012), §3.11, and Ardila's chapter in the *Handbook of Enumerative Combinatorics* (CRC Press, 2015); both texts were read (author's version; arXiv:1409.2562v2). No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Stanley, *An introduction to hyperplane arrangements*: no legal copy was found at the previous round and none was sought again; no changed passage cites it.

Automatic checks set aside as false positives: the two anchor lines before the headings of Layer 3 and of 3.2 keep the old anchors of headings this revision rewords, which the rule on renamed headings asks for.

## Source issues

- none

## For the human reviewers

- Not tested: Stanley's lecture notes on arrangements (15 of the README's 63 locators, README References, third entry) could not be read legally; wording was not compared with them.
- Licence: the References cite Axiom Math's Lean formalization (Apache-2.0, `EnumerativeCombinatorics/HyperplaneArrangement/`) and say its carrier differs; it was not opened, so the Lean file was not compared with it.
