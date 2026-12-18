# Review of EigenvalueAndSingularValueInequalities (pull request #7026 at 69515a3)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `4bedce6` (0 lines), so this round read the pull request's title and description against the head. For this folder they are accurate: the table row, the count of twelve cherry-picked commits, the five further changes (all in other folders) and the claim that `Suggested.lean` equals the one at the head of the part pull request all hold. There is no finding and no small correction; the two format notes of the previous round stand, neither blocking. The cited books could not be read, which is left to the human reviewers.

## N01 — The first sentence about `Suggested.lean` still says the file states every headline that carries a Lean name

In the Summary (README lines 41–43) and in the docstring of `Suggested.lean` (lines 22–25) the file is said to state "the headlines … that carry a Lean name". Twenty headlines with a Lean name are not stated, as the sentence at README lines 46–47 and the docstring's last paragraph explain. "The headlines below that carry a Lean name and no *In Tau Ceti* line" would make the first sentence exact on its own.

## N02 — `#check @IsStarNormal` (`Suggested.lean`, line 246) pins a declaration that nothing in the file or the README's supplier list uses

3.5 is not restated and the supplier line that named `IsStarNormal` was reworded, so the line could be dropped.

## Previous findings

The previous review, of `4bedce6`, had no finding and no small correction. Its two format notes are unchanged in the text (the folder did not change) and are repeated above as N01 and N02.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 7.2 on `SimpleGraph.IsChordal`, with 7.3 (the statement the description's row cites) | path `0–1–2` (chordal), diagonal 1, edges `0.9, 0.9`, free entry `x` | `det = 1 + 1.62x − 1.62 − x²` positive for `x ∈ (0.62, 1)`: completion exists; maximum at `x = 0.81`, `det = 0.0361`, cofactor `(0,2) = 0.81 − x = 0` | holds; agrees with 7.3 | none |
| Description: "twelve repair commits … cherry-picked" | commits of the branch above `main` | 17 commits: 12 up to `4bedce6`, 5 later, each of the 5 described in its own paragraph; 2 of the 12 are this folder's | right | none |
| Description row: "`Suggested.lean` uses Tau Ceti's definitions and drops restatements of proved results; 7.2 on `SimpleGraph.IsChordal`" | folder diff against `main` | 26 insertions, 247 deletions; 24 declarations removed (3 definitions, 21 theorems), 0 added; line 185 `G.IsChordal`; Tau Ceti `Combinatorics/SimpleGraph/Chordal/Basic.lean` defines it | right | none |
| Description: the two `Suggested.lean` files identical to the part pull request's | this folder's file at both heads | 268 lines each, no differing line | right for this folder | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `4bedce6`.

No changed section cites another roadmap (the folder has no changed section), so there is no table of supplier citations this round.

- Folder against `4bedce6`: 0 changed lines in `README.md` and `Suggested.lean`.
- Library declarations opened at the pin: 1 (`SimpleGraph.IsChordal`, Tau Ceti `Combinatorics/SimpleGraph/Chordal/Basic.lean`).
- Source locators checked against a text: 0; no locator changed.
- Cross-roadmap citations resolved: none listed as unresolved on main or at the open heads; none changed.
- Record against the merge base: 7 layers at both ends, 0 headings removed or added, no README item removed.
- Automatic checks: the worker's all passed, with one note on the bare `import Mathlib`, not raised. Elaboration of `Suggested.lean`: exit 0, 13 `sorry` warnings, no error.
- Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull-request text: title and prose read against the head for this folder. The README of this head differs from the part pull request's only where `main` has since extended the consumer line on SubadditiveAndMultiplicativeErgodicTheorems (2.4 and 5.2), which this head keeps; the description claims identity for the Lean files only. Nothing changes outside the ten folders the pull request owns. Of the three other open pull requests that change this folder, two merge cleanly with this head and the part pull request conflicts only in other folders.

Overlap check: read OperatorTheory/Majorization, MeansMajorizationAndDiscreteInequalities, OperatorMonotoneFunctionsAndMatrixMeans; nothing shared.

Source independence: changed passages only; the folder has none, so 0 passages were compared with 0 sources. Largest share: Bhatia 1997, 32 of 83 citations by name in the layers. Contents were not compared: no layer is added, removed or reordered, and the text could not be read.

Research link: by the README, 2.4 and 5.2 are inputs to the Oseledets theorem in SubadditiveAndMultiplicativeErgodicTheorems, 1.1 and 3.3 feed TraceInequalitiesAndQuantumEntropy, and Layer 7 is the Grone–Johnson–Sá–Wolkowicz completion theorem (Bakonyi–Woerdeman 2011, Thm 2.2.4). This rests on the README only.

Scope: mainstream mathematics — the change adds no section, target or source. The headlines rest on Springer monographs (Bhatia, GTM 169, 1997; Marshall–Olkin–Arnold, 2011; both verified by their Springer DOIs) and on Cambridge (Horn–Johnson 1985, 1991) and Princeton (Bakonyi–Woerdeman 2011) books, the last two venues as the README gives them.

## Not verifiable

- The seeded sample (1.1, 2.1, 2.3, 2.4, 3.1, 3.2, 3.3, 3.5, 4.2, 5.2, 5.4, 5.5, 6.1, 7.1, 7.3) falls on text this round does not change. Bhatia 1997 and Marshall–Olkin–Arnold 2011 are settled as paywalled and cited by locator only; Horn–Johnson 1985 and 1991 and Bakonyi–Woerdeman 2011 have no recorded text.
- The description's paragraphs on the nine other folders were not checked here; each has its own review.

Automatic checks set aside as false positives: a run of the checks by hand reports the changes to the nine other folders as changes outside the folder; they are the pull request's own folders, and the worker's run does not report them.

## Source issues

- none

## For the human reviewers

- **Not tested.** Bhatia 1997 has the largest share of the source citations (32 of 83 by name in the layers). Neither it nor the four other books was read, so wording and arrangement were not compared with them. This change adds no sourced text.
