# Review of SerreModularityByCompatibleSystems (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 40 lines changed since `84083f4`. The one change to the roadmap's text drops the forward citation of `S5/globalisation-dependency-check` from the *Needs:* of §S1.2, which breaks the cycle in the section graph that the previous review reported; the other changed lines are the generated status and progress files that came in with `main`. There is no finding. One small correction is carried from the previous review (a "Definition 2.1" that is Khare–Wintenberger's, not Dieulefait–Pacetti's), on untouched text and not blocking. Nothing is left for a human to decide.

## C01 — Untouched text: in the Checks of §S2.2 (line 170), "Definition 2.1" is Khare–Wintenberger's, not Dieulefait–Pacetti's

The Conventions (line 23) say the text cites Dieulefait–Pacetti's numbered theorems, lemmas and remarks by the source's numbers, so a reader of the Check on `q = 5` ("Definition 2.1 asks for `t > 5`") looks in [DP], whose §2 has only Definition 2.2 (large image, p. 12). The good-dihedral definition with `t > max(Q(N(ρ̄)/q²), 5, p)` is [KW-I] Definition 2.1 (pp. 4–5). Writing "Khare–Wintenberger's Definition 2.1" fixes the pointer. This change does not touch the line.

<details><summary>What was checked</summary>

- **Previous review:** it had no finding and two small corrections. The first (the forward citation in the *Needs:* of §S1.2) is repaired; the second (line 170) is not, and is C01 above.
- **The change:** one line of `README.md` (the *Needs:* of §S1.2, line 75). The remaining items of that line are those of the previous head and each resolves at this head. `STATUS.md` and `PROGRESS.md` differ from the previous head only by what the merge of `main` brought: against `main` the folder's change is still `README.md` alone, 104 insertions and 26 deletions.
- **The description:** its entry for this roadmap, "S1 → 6, S2 → 4, S3 → 4, S6 → 5, S7 → 7", matches the head, and the sentence "each section comes after the ones it needs, except where a layer's Dependencies record another order" now holds for this folder.
- **Automatic checks:** all passed. The check that every supplier is earlier in the merge order and that no two roadmaps cite each other reported 37 roadmaps, 153 edges and no problem. `Suggested.lean` is unchanged and elaborates with four `sorry` warnings only.
- **Not verifiable:** [KW-II], [Kh97] and the Skinner–Wiles papers were not read; the change does not touch their citations.

</details>

## Previous findings

The previous review, of `84083f4`, had no finding (no R-numbered point). Its two small corrections:

- C01 (previous) — repaired: the *Needs:* of §S1.2 (line 75) no longer lists `S5/globalisation-dependency-check`; it ends "…ClassicalSerreModularity §I.3 (`I.3/residual-links-and-modularity-transfer`); `ArithmeticGaloisRepresentations Layer 4`." The repair introduced no new problem.
- C02 (previous) — not repaired: line 170 still reads "`q = 5` is excluded, because Definition 2.1 asks for `t > 5`"; carried as C01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §S1.2 lifting theorems over `ℚ` (sample; its *Needs:* is the changed line) | Theorem 1.7 at `χ₃ ⊕ 1`, `p = 3` | `χ̄₃(I₃)` has order `2`, so `χ̄₃|D₃ ≠ 1`; `χ₃ ⊕ 1` is reducible, excluded by "ρ irreducible"; DP Theorems 1.4–1.7 at DP lines 140–174, pp. 4–5 | holds | none |
| §S1.2 *Needs:* against its route (CC5) | the two facts the prose of line 62 uses for CC5 | globalisations from potential modularity: ClassicalSerreModularity §R33.1.2, listed; inputs not assuming Serre: CompletedCohomologyAndLocalGlobalCompatibility §6.5, listed | every input of the route is in the line | none |
| Section graph through §S1.2 | the former cycle, lines 75 → 347 → 333 → 309 → 75 | line 75 now has 0 citations of this roadmap's own targets, so no path leaves §S1.2 into Layers S4–S5; lines 347, 333, 309 still reach §S1.2 one way | cycle broken | none |
| §S2.3, Check on `q = 5` (C01) | `q = 5` in KW-I Definition 2.1 | `t > max(…, 5, p)` with `t = q = 5` fails `5 > 5`; DP has Definition 2.2 only (DP line 536), KW-I Definition 2.1 at KW-I line 171 | Check true, pointer wrong | C01 |

The rows for the untouched statements stand as in the previous review, of `84083f4`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| S1.2 | GL2ModularityLifting §§12.1–12.3, 12.5, 8.8, 9.3, 10.15 | yes | yes | transfer statements over `ℚ`; DP Theorem 1.4, the 2-adic theorem, Pan's theorem |
| S1.2 | CompletedCohomologyAndLocalGlobalCompatibility §§5.4, 5.6, 6.3, 6.5, 6.6 | yes | yes | full support (odd `p`, `p = 2`), locally algebraic vectors, globalisation hypotheses, consequences |
| S1.2 | PadicLocalLanglandsForGL2Qp §§4.5, 6.1–6.2, 6.6 | yes | yes | Hypothesis (1.2.6), Breuil–Mézard, multiplicity inequality; the sections this head adds to that README (4.12, 6.12, 6.13) leave these unchanged |
| S1.2 | ClassicalSerreModularity §I.1 | yes | yes | holds `I.1/residually-reducible-ordinary-lifting` |
| S1.2 | ClassicalSerreModularity §R33.1.2 | yes | yes | holds `R33.1/global-arithmetic-action` |
| S1.2 | ClassicalSerreModularity §R33.1.3 | yes | yes | holds `R33.1/twist-two-vanishing` |
| S1.2 | ClassicalSerreModularity §I.3 | yes | yes | holds `I.3/residual-links-and-modularity-transfer` |
| S1.2 | ArithmeticGaloisRepresentations Layer 4 | yes | yes | residual images and oddness |

- Source locators checked against the text: DP 2 (Theorems 1.4–1.7, pp. 4–5; Definition 2.2, p. 12); KW-I 1 (Definition 2.1, pp. 4–5). The other sampled targets lie outside the changed passage and stand as in the previous review.
- Library declarations opened: none; `Suggested.lean` is unchanged since the previous head, so the one-tactic probe and the signature comparison were not repeated.
- Cross-roadmap citations resolved: 8 rows above (22 section ids), all found at this head.
- Record: against the merge base the head removes or retitles no layer and no heading, and adds 26 headings, as at the previous head.
- Worker's automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: four `declaration uses sorry` warnings (lines 112, 121, 130, 143) and nothing else.
- Changes of the pull request outside this folder: all in other roadmap folders under `TauCetiRoadmap/` that are the pull request's own; none elsewhere.
- Downstream use: not repeated in an incremental re-review; the diff changes no statement.

Overlap check: read ClassicalSerreModularity (this head), GL2ModularityLifting and SmallRamificationAndAbelianVarietyBaseCases (main); the open meta revision that also touches this folder merges cleanly with this head. The change adds no object: Layer I, R27.1 and R33.1 belong to ClassicalSerreModularity, the lifting theorems under named hypotheses to GL2ModularityLifting, the base cases to SmallRamificationAndAbelianVarietyBaseCases, S1–S7 to this roadmap; nothing shared.

Source independence: changed passages only. The one changed line is a list of citations with one item removed; 1 passage compared with 1 source (DP at Theorems 1.4–1.7), none shared. Largest share DP, 22 of 52 Source-line citations. The diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers S1–S5 are Dieulefait–Pacetti's simplified proof (2021) of Khare–Wintenberger's theorem (2009); S6 is the strong form (Khare–Wintenberger Theorem 1.2; Khare 2005 for level one); S7 gives their Theorem 10.1(i) and Corollary 10.2(ii), Artin's conjecture for odd two-dimensional representations. Rests on the README and on DP, KW-I and Kh as read.

## Not verifiable

- [KW-II], [Kh97] and the Skinner–Wiles papers: not read; the change does not touch their citations.
- The sources behind SerreWeightAndLevelOptimisation §§2.13, 3.5–3.7 and 5.2–5.11: not read; this roadmap cites the supplier's sections.

## Source issues

- none

## For the human reviewers

- none
