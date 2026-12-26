# Review of BrownianSnakeExcursions (pull request #7912 at f1aad8c)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, since the branch now contains main with BrownianSnake, `Suggested.lean` builds with `sorry` as its only warning, and every BrownianSnake citation resolves. The roadmap folder itself is unchanged since the head the previous review read, so its mathematics stands as checked there. Two format notes are carried over, neither blocking; nothing is left for a human to decide.

## N01 — The README writes its mathematics in TeX delimiters

Inline `$…$` and display `$$…$$` are used throughout (from line 6 on). The house style is Unicode with ASCII in code spans, and an indented code block for a display; the content repository's rendering and its text checks expect that.

## N02 — `realize` and `truncateRun` pick their value with `Exists.choose`

Both definitions (lines 115 and 463 of `TauCetiRoadmap/BrownianSnakeExcursions/Suggested.lean`) choose a run from an existence statement. The chosen object is unique in each case, so nothing is ambiguous, but an implementer cannot unfold either definition. `realize` could be built directly from the length and sample functions under a continuity hypothesis, and `truncateRun` through the unique continuous extension from a dense set.

## Previous findings

- R01 — repaired: the head is a merge of main (`498f80a`) into the branch; `TauCetiRoadmap/BrownianSnake/` is in the tree, `import TauCetiRoadmap.BrownianSnake.Suggested` resolves, the file elaborates with 47 `sorry` warnings and no other message. The repair touched no file of the folder and introduced no new problem.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 4.1 hitting mass (`hit_exact`), cited by the description's "law at first passage" | r=1; r=2; u(x)=3/(2x²) | r=1: mass 3/2, u″=9, 4u²=9; r=2: mass 3/8, u″=9/16, 4u²=4·9/64=9/16 | Lean constant `3 / (2 * r ^ 2)` agrees with README 4.1 | none |
| `Suggested.lean` at this head (previous R01) | elaboration at the head | exit 0; 47 `sorry` warnings; 0 other messages | builds | none |

The rows of the other statements stand as in the previous review, of `94cffe8`: the folder differs from that head by 0 lines.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none changed) | BrownianSnake §§1.1, 1.3, 2.3–2.5, 3.1–3.2, 5.4 | yes (in the head's tree, identical to main's) | yes | headings present at these ids; `historyCode`, `ancestralValue`, `IsSnakeLaw`, `reroot`, `reverseCode`, `IsSnakeLaw.map_reverseCode`, `IsSnakeLaw.map_reroot` declared in its `Suggested.lean` |

No section changed, so no further citation rows are owed; the 30 rows of the previous review stand.

Dependency check output: `depcheck: 143 roadmaps, 710 edges, 0 problem(s)`.
Section check output: `sections: 0 finding(s) against 498f80a7e6ea`.

- Change since `94cffe8`: 0 lines in the folder; the head adds a merge of main only, and the pull request changes nothing outside the folder against main.
- Elaboration at the head: exit 0, 47 `sorry` warnings, no other warning or error; no `set_option`, no machine path in the folder.
- Cross-roadmap citations resolved again: the 9 citation groups of BrownianSnake (8 sections), all present in the tree at the head.
- `metadata.toml`: `topic = "math.PR"`, `core = true`; correct for a probability roadmap.
- Pull request text against the head: the description says main at `498f80a7e` is merged, that all suppliers are on main, that 47 theorems are admitted and that the 22 BrownianSnake references resolve; each agrees with the head. No sentence contradicted.
- Overlaps: no other open pull request changes this roadmap, drops an id it cites, or adds the same ids.
- Fingerprints: no unit of the folder changes fingerprint; no record is owed.
- Filed text: none found.

Overlap check: read BrownianSnake (main), PositiveSelfSimilarMarkovProcesses (main), GrowthFragmentations (main), BrownianMap (open) and PositiveLabelledTrees (open); nothing shared.

Source independence: changed passages only: none changed, 0 passages compared; the previous review's result stands (14 passages compared with 9 sources, none shared; largest share LG99 and U13, 4 each of 20 locators; contents compared with LG99: independent; Le Gall 1995 could not be read).

Research link: Layers 4–6 state the snake estimates that Le Gall 2013 (uniqueness of the Brownian map) and Le Gall 2007 use, and the conditioning theorem of Le Gall–Weill 2006; the README's consumers section and the open BrownianMap and PositiveLabelledTrees roadmaps cite them. Rests on the sources read.

Scope: mainstream mathematics — Le Gall, Birkhäuser 1999; Duquesne–Le Gall, Astérisque 281 (2002); Le Gall, Ann. Probab. 41 (2013); Le Gall–Weill, Ann. IHP Probab. Stat. 42 (2006); Le Gall, Invent. Math. 169 (2007); Le Gall–Paulin, GAFA 18 (2008); Abraham–Le Gall, JEMS 20 (2018); Le Gall, EJP 27 (2022). Venues verified in Crossref records and U13's running heads.

## Filed text

Filed text: none found.

## Not verifiable

- Le Gall (1995), Proposition 2.3, Lemmas 2.5–2.7 and Corollary 2.8, cited in 5.1 as a comparison: behind the publisher's paywall, as in the previous review; the statement of 5.1 was checked there in Abraham–Le Gall, Proposition 13.

Automatic checks set aside as false positives: the check on the form of imports, for the line importing the BrownianSnake roadmap module (BrownianSnake is on main, its own file imports its suppliers' roadmap modules the same way, and the file builds at this head).

## Source issues

- none

## For the human reviewers

- none
