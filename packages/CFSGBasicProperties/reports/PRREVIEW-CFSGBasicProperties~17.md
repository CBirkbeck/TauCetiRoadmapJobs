# Review of CFSGBasicProperties (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `49e29ba`, so this round read the pull request's title and description against this head. What they say of this roadmap (the new §8.5 and its reference entry, the renamed Tau Ceti theorem in §4.2, the citation of §8.5 by LevelOneAutomorphicFormsForClassicalGroups) is true at this head, and the title's count of 113 agrees with a recount of the gap labels. Accepted: no finding, one small correction to a description sentence that is out of date, two format notes on untouched text; nothing is left for a human to decide.

## C01 — The description still says that #4811 "closes the remaining contract, integral-spinor-norm-units" of LevelOneAutomorphicFormsForClassicalGroups, but #4811 is merged and no contract remains

The sentence closes the bullet that introduces this roadmap's §8.5, and a reader takes from it that one contract of that roadmap is still open and waits on another pull request. #4811 was merged on 2026-12-11; the label `integral-spinor-norm-units` occurs neither at this pull request's merge base nor at its head, and the README of LevelOneAutomorphicFormsForClassicalGroups declares no supplier gap at this head (seven at the merge base, all seven accounted for by the bullet: five citations, one contract not needed, one stated in §6.12). Text that would be right: "With these, the roadmap declares no supplier gap; its contract integral-spinor-norm-units is closed on `main`", or the sentence could simply go.

## N01 — Untouched text: the References lack Bourbaki, *Lie Groups and Lie Algebras*, which §1.2 cites at lines 325 and 341

Would you add an entry, in a separate pull request if you prefer?

## N02 — Untouched text: ChevalleyGroups is cited in two styles

"Layers 2–5" in the *Needs:* lines of §§2.1 and 5.1 and the Layer 2 dependencies, "C2–C5" in the build table, §2.1, Scope and ownership and the supplier contract. Both resolve and `main` has the same mixture; one style would save a reader the lookup.

## Previous findings

The previous report (of `49e29ba`) had no finding and no small correction; its two remarks were format notes.

- N01 (previous) — not repaired: no Bourbaki entry in the References; untouched text, repeated above as N01.
- N02 (previous) — not repaired: "Layers 2–5" and "C2–C5" both still used for ChevalleyGroups; untouched text, repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.5, `det(t − γ) = Σ_j (−1)^j tr(γ on ⋀^j W) t^{n−j}` and the averaged form (the section the description names) | `n = 1`, trivial group; `n = 2`, `γ = diag(a, b)`; `G = {±1}`, `n = 24`; `t = 0`; `t = 1` on the stated polynomial | `t − 1`; `t² − (a+b)t + ab`; `t²²` coefficient of `((t−1)²⁴+(t+1)²⁴)/2` is `C(24,2) = 276`, odd coefficients `0`; constant term `1` = mean of `det`; value `5` = number of invariant lines | agrees with the statement and both Checks | none |
| §4.2, the equality case of the coset-table bound as the description words it | `TauCeti.CosetTable.index_eq_iff_injective` opened at the pin (`TauCeti/GroupTheory/Coset/Table.lean`); search for `index_eq_of_check` | the pinned theorem is an "if and only if" with injectivity of the named cosets; `index_eq_of_check`: 0 declarations at the pin, 2 mentions in `main`'s README | the description's sentence is true | none |
| Title "Close 113" and the description's counts | gap labels of every changed README, merge base against head | 116 label–roadmap pairs removed in 27 roadmaps, 0 added; description: 95 citations + 18 consumer statements = 113, plus 2 "not counted above" and 1 "not needed" = 116 | consistent | none |

The rows for untouched statements stand as in the previous review, of `49e29ba`.

No section changed since `49e29ba`, so there is no changed section citing another roadmap and the table `| section | cites | found | states what is used? | note |` has no row; §8.5 itself cites only §§4.5 and 8.2 of this roadmap, Tau Ceti and Mathlib.

- Folder change since `49e29ba`: 0 lines. Against the merge base `2c00ae5`: 27 lines added, 2 removed, all in the README; one heading added (§8.5); 13 layers, none lacking or retitled; 0 Lean declarations changed.
- Pull request text against this head: the paragraph on this roadmap (§8.5, the reference entry, `index_eq_iff_injective` in the coset-table bullet and the *Needs:* line of §4.2, statement of §4.2 unchanged) matches the diff line for line; the supplier table has the row "CFSGBasicProperties, §8.5"; "README files (51) and seven Lean files" matches the diff against the merge base (51 and 7); "27 consumer roadmaps" matches the 27 READMEs that lose a gap label. Not recounted unit by unit: "85 new units in 26 supplier roadmaps" and the split "84 … and 11" (the diff adds 91 non-supplier-list headings in 28 folders, among them the consumers' own new sections, which is compatible).
- Citations of the new §8.5 resolved: LevelOneAutomorphicFormsForClassicalGroups cites it at three places (its §8.5 statement, that section's *Needs:* line, its supplier contract), each for the conjugacy classes of `Co0` and the average characteristic polynomial, which §8.5 states.
- Library declarations opened at the pins: 4 (`TauCeti.CosetTable.index_eq_iff_injective`, `TauCeti.ClassData`, `LinearMap.trace_exteriorPower_map`, Mathlib `FDRep.average_char_eq_finrank_invariants`); all present.
- Elaboration of `Suggested.lean`: 10 `sorry` warnings (lines 35, 74, 78, 82, 90, 100, 105, 111, 119, 124), nothing else.
- Automatic checks: all pass; the note on the bare `import Mathlib` is form only and raises nothing. Dependency check output: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Overlap report: no id dropped, none that only an open revision defines, no second adder of §8.5; the one other open pull request that changes this roadmap (#5417) merges cleanly with this one and the description names it.

Overlap check: read CFSGStatement, SporadicOrders, FiniteTwoTransitiveGroups; nothing shared (as in the previous review; nothing in the folder changed).

Source independence: changed passages only: 0 passages compared with 0 sources (the folder did not change since `49e29ba`); largest share in the changed passages: none, 0 locators changed; contents not compared, since no layer is added, removed or reordered.

Research link: §8.5 is formula (1) of Chenevier–Taïbi (2019), the source of the `O(Leech)`-invariant alternating forms of degrees 8, 12, 16, 24 behind their weight-13 Siegel cusp forms; the roadmap itself formalizes the concrete half of CFSG, with Höhn–Seysen (2025) and Breuer–Magaard–Wilson (2024) for the Monster. Rests on the README's References and the source, p. 1.

## Not verifiable

- The seeded sample lies in text unchanged since `49e29ba` and was not reread in this incremental round.
- The description beyond what this round read of it: its unit count (85 in 26 suppliers) was checked for compatibility with the diff only, not unit by unit.

## Source issues

- none

## For the human reviewers

- none
