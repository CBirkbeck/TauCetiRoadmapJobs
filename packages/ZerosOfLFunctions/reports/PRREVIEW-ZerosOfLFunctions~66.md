# Review of ZerosOfLFunctions (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 54 lines changed since `f9436a3`: the branch merged `main` again, and in this folder that brought only `main`'s generated `STATUS.md` and `PROGRESS.md`. `README.md` and `Suggested.lean` are unchanged, no statement of this pull request changed, and there is no finding. One format note is carried from the previous review, not blocking. Nothing new is left for a human to decide.

## N01 — §9.5 still refers to "the hypothesis *GRH* and the `ζ` bridge above", which has a number.

Since Layer 9 is divided into §§9.1–9.4, the definition of *GRH* and its agreement with `RiemannHypothesis` are §9.3; the statement of §9.5 (README lines 2864 and 2871) and its `*Needs:*` line (line 2885) could say "§9.3" where they say "above", as the layer's Dependencies paragraph does for the other sections. The reference is unambiguous as it stands.

## Questions for the author

- 8.5a and the References cite Ingham by chapter only ("Ingham, Chapter IV"). Is the statement Theorem 30 of that chapter, and on which page? I found no legal copy to give the locator myself. (Carried from the previous reviews; the text is unchanged.)

## Previous findings

- N01 (format note of the previous report) — not repaired: §9.5 still reads "the hypothesis *GRH* and the `ζ` bridge above"; written again as N01.
- The previous report had no finding (R) and no small correction to carry.

## Verified sound

| Statement | Instances tried | Values computed (README side / my side) | Result |
| --- | --- | --- | --- |
| 7.4, `N(T) = (T/2π) log(T/(2πe)) + O(log T)` for `T ≥ 2`, whose error term the new status text says Backlund's bound `|S(T)| ≤ 2 + log(12T + 60)/log(7/6)` supplies | `T = 2`; `T → ∞` | README: error `O(log T)` on `T ≥ 2`. Mine: at `T = 2` the bound is `2 + 4.431/0.1542 = 30.74 ≈ 44.3·log 2`; ratio to `log T` tends to `1/log(7/6) = 6.49` | consistent: the bound is `O(log T)` on `T ≥ 2`, where `log T ≥ log 2 > 0` |
| 7.3, Check "`Re ζ(2 + it) ≥ 2 − ζ(2) > 0`", which the status text cites as `Re ζ(s) ≥ 2 − π²/6` on `Re s ≥ 2` | `σ = 2`; `σ > 2` | README: `2 − ζ(2)`. Mine: `|ζ(s) − 1| ≤ ζ(σ) − 1 ≤ π²/6 − 1 = 0.645`, so `Re ζ(s) ≥ 0.355 = 2 − π²/6` | agrees, on the whole half-plane `Re s ≥ 2` |

The rows of the previous reviews, of `f9436a3` and before, stand for every untouched statement; the diff changes none.

- The change: `git diff f9436a3 7a67de5` touches `STATUS.md` (47 lines) and `PROGRESS.md` (7 lines) in the folder and nothing else there; both files equal `main`'s (empty diff against `origin/main`). Against the merge base the folder differs in `README.md` and `Suggested.lean` only (518 insertions, 24 deletions, as at `f9436a3`): 0 headings removed, 5 added, 10 layers kept. The pins in `lake-manifest.json` did not move.
- Source locators checked against the text: 0; the changed passages are generated status text with no locator. No section of the seeded sample falls in the change.
- Tau Ceti declarations opened at the pin: `TauCeti.LFunctions.riemannZetaS` (`NumberTheory/LFunctions/Zeros/RiemannVonMangoldt/Argument.lean`) is there; `abs_riemannZetaS_le` and `two_sub_pi_sq_div_six_le_riemannZeta_re`, which the new status text links, are not at the pinned commit `f98bd9c`, so 7.3 and 7.4 owe no `*In Tau Ceti:*` line for them at this pin.
- Cross-roadmap citations: no changed section cites another roadmap, so the citation table has no row this round; the list of unresolved citations of the README is empty for roadmap citations.
- Automatic checks: all passed for this folder. Dependency check: `depcheck: 29 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 25 `sorry` warnings and nothing else. No declaration changed, so the signature sweep of the earlier review stands (0 lost binders in the 30 printed signatures).
- The pull request's text: the description reads "ZerosOfLFunctions gains §8.4a … §8.5a … §8.6a … §8.7a … and §9.5 …; these three lose or renumber no section and gain no supplier" and names `dedekindZeta_rieszMeanExplicitFormula` and `heckeLFunction_rieszMeanExplicitFormula`; the head has those five headings and both declarations. The pull request changes no file outside `TauCetiRoadmap/`. The other open pull request that changes this README (the one marking core roadmaps) merges cleanly with this head.
- Overlap check: read RiemannHypothesisStatementsAndConsequences, ExplicitZetaBounds, AnalyticNumberTheoryPartI and LFunctions as far as the changed lines bear on them; nothing shared. The change adds no object.

Source independence: changed passages only; 0 passages compared with 0 sources, the change adding no text of this pull request (the two changed files are `main`'s generated status and progress pages); largest share and contents as in the earlier full review, the diff adding, removing and reordering no layer.

Research link: 8.6a is the explicit formula of Ihara (2006) and Ihara, Murty and Shimura (2009) for Euler–Kronecker constants and `L′/L(1, χ)`; 8.4a is Selberg's formula (Titchmarsh, Theorem 14.20) and 8.5a Ingham's theorem (1932). This rests on the README's references and on the roadmaps that cite these sections.

## Not verifiable

- Ingham, Chapter IV (8.5a): no legal copy; untouched by this change.
- Ihara (2006), Ihara–Murty–Shimura (2009), Titchmarsh Theorem 14.20, Davenport §§9, 12 and Lagarias–Montgomery–Odlyzko: as in the previous reviews; untouched by this change.
- The sampled sections (1.2, 1.4a, 1.6, 2.2, 2.4, 3.2, 3.3, 4.1, 5.1, 5.3, 7.3, 8.4, 8.6, 8.7a, 8.9) lie in text the change does not touch and were not checked against their sources again; of 7.3 only the Check on `Re ζ(2 + it)` was recomputed.

## Source issues

- none

## For the human reviewers

- The decision on published sections moving from the family to general roadmaps was applied: this folder states §§8.4a, 8.5a, 8.6a, 8.7a and 9.5, and each states what the family's citing passages name.
- Not tested: the sources with the largest share of the added sections (Ihara 2006; Ihara–Murty–Shimura 2009) and Titchmarsh, Ingham and Davenport could not be read; the wording of 8.4a, 8.5a, 8.6a and 9.5 was not compared with them.
