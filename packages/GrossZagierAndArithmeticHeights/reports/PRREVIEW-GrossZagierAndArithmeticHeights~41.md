# Review of GrossZagierAndArithmeticHeights (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ff00df2`, so this round read the pull request's title and description against the folder's change from the merge base and against this head. Every sentence that bears on this roadmap holds, and the counts the description gives for the whole pull request were recomputed and agree. There are no findings and no small corrections; one format note on text that is not the pull request's is carried. Nothing is left for a human to decide.

## N01 — Untouched text: §7 (README lines 2900, 2923 and the contract row at line 5486) writes `SerreTate.homCriterion` in code font, but nothing at the pins declares it

It is a name AbelianSchemesAndArithmeticModuli A4.10 proposes in prose, so a reader who searches the pinned libraries for it finds nothing. "The Hom criterion of AbelianSchemesAndArithmeticModuli A4.10" without code font would make clear that it is not a declaration. Carried from the two previous reviews; this pull request neither changes nor affects the passage, so it is for a separate pull request.

## Previous findings

- The previous report (of `ff00df2`) had no finding R01, R02, … and no small correction: nothing to repair.
- N01 of that report — not repaired: carried as N01 above, on text that is not the pull request's.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §9.7 (README lines 5099, 5107), which the pull request's changed text points at EllipticCurves §3.4: `|a_p| < p + 1`, so `E_p = (1 + p − a_p)/p ≠ 0` | p = 2, 3, 5, 7; a_p extremal | 2√p = 2.83, 3.46, 4.47, 5.29 against p + 1 = 3, 4, 6, 8; integer a_p ≤ 2, 3, 4, 5, so 1 + p − a_p ≥ 1, 1, 2, 3 | strict in each case; numerator never 0 |
| §0.2 with its *In Tau Ceti:* line against the pin | q = 1, 1/2, 2; torsion P | pinned `canonicalHeightRat_tmul` gives q²·h_x(P): h_x, h_x/4, 4h_x; README formula the same; torsion: 1 ⊗ P = 0, value 0 | agree; the six names are declared in `TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Rational.lean` |

No statement changed since `ff00df2`; the rows of the previous reviews for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.7 (lines 5099, 5107) | TauCetiRoadmap.EllipticCurves §3.4 | yes, heading "3.4 The Hasse bound" at this head | yes: `#E(𝔽_q)` within `2√q` of `q + 1`, as the integer inequality `a_q² ≤ 4q` | a section this pull request numbers |
| §9.7 (lines 5099, 5107) | AutomorphicGaloisRepresentations §4.2 | yes, heading "4.2 Hilbert Ramanujan–Petersson" | yes: `|t_v| ≤ 2q_v^((w+1)/2)` at every embedding; F = ℚ, w = 0 gives 2√p | |

- Change since `ff00df2`: 0 lines in the folder. Against the merge base `b25317f`: 33 lines (README 8, `Suggested.lean` 25), 0 headings and 0 layers removed, retitled or added, 1 Lean declaration removed (proved at the pin, named in §0.2).
- Pull request text, sentences on this folder: "`Suggested.lean` drops its one theorem, which the pin proves, and declares nothing; §0.2 names the pinned declarations" holds (the file has an empty namespace; §0.2 line 285 names six declarations, all found at the Tau Ceti pin `f98bd9c`). The §9.7 change falls under "Citations elsewhere of a single section's title or object name that section". No section, layer, headline or supplier of this folder is removed or added, and the description claims none.
- Pull request text, counts recomputed: 91 READMEs and 15 `Suggested.lean` files changed against `main`, plus the classification file and nothing else; the record holds 2421 editorial and 48 strengthened entries, 2469 in 86 roadmaps; eleven items of the description are marked strengthened. All as stated.
- Library declarations opened at the pin: 6 in `CanonicalHeight/Rational.lean`, and `WeierstrassCurve.hasse_bound` in `TauCeti/AlgebraicGeometry/EllipticCurve/HasseBound.lean`.
- Source locators checked against the text: 0. The seeded sample (0.6, 1.4, 3.1, 3.10, 6.1, 6.50, 6.73, 6.79, 7.32, 7.37, 7.41, 7.61, 7.76, 7.106, 9.1) has no target in a changed passage, since no passage changed.
- Overlap check: read HeegnerPointEulerSystems, GrossZagierAndArithmeticHeightsPartII, RankOneConverse, MetaplecticAutomorphicForms, RationalTwoTorsionTwoConverse; nothing shared in the pull request's text. No cited id is dropped or defined only by an open revision; this pull request drops no id of the roadmap. The one other open pull request that changes this folder merges cleanly with this one.
- Automatic checks at this head all pass. Dependency check: `depcheck: 164 roadmaps, 1136 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. `Suggested.lean` elaborates with no message (it declares nothing). `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Filed text: none found.

Source independence: changed passages only; nothing changed since `ff00df2`, and the pull request's own passages are a line of declaration names, two section citations and a module docstring with no source locator, so 0 passages were compared with 0 sources, none shared. Largest share gz86, as in the previous review. Contents not compared, because no layer is added, removed or reordered.

Research link: the roadmap builds the Gross–Zagier formula on modular curves (Gross–Zagier 1986) and on quaternionic Shimura curves (Yuan–Zhang–Zhang 2013), the explicit forms of Cai–Shu–Tian 2014, and the weight-two anticyclotomic p-adic formulas of Bertolini–Darmon–Prasanna 2013 and Brooks 2015 used by Jetchev–Skinner–Wan 2015; this rests on the README's summary and references.

Scope: mainstream mathematics — number theory; headlines in Gross–Zagier, Invent. Math. 84 (1986), Bertolini–Darmon–Prasanna, Duke Math. J. (2013), Brooks, IMRN 2015 no. 12 (venues read on the texts' first pages); Yuan–Zhang–Zhang, Annals of Math. Studies 184, Princeton 2013 (from the README's reference, text not held). No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made at this head, because the head conflicts with `main` (in three other folders: PadicHodgeTheory, PeriodsAndSpecialValues, SchemeAndStackFoundations), so the kind the record gives this folder's two changed sections (editorial) was not checked.
- Yuan–Zhang–Zhang's book is cited by locator only (no text held), so its venue in the `Scope:` line is the README's own reference entry.

## Source issues

- none

## For the human reviewers

- none
