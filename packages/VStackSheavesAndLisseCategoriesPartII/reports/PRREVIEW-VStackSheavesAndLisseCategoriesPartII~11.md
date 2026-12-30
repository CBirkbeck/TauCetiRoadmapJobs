# Review of VStackSheavesAndLisseCategoriesPartII (pull request #4629 at 84b73bd)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 37 changed lines since `5ec944d`, with no finding. All 37 lines lie in the generated `STATUS.md` and `PROGRESS.md`, brought in by a merge of `main`; the README and `Suggested.lean` are as the previous review read them, the sections their changed lines cite in AdicCoefficientsAndComparisons, EtaleDualityAndPerverseSheaves and SchemeAndStackFoundations still stand with the same content, and the pull request's title and description agree with this head for this folder. Two small corrections carry over, neither blocking: the four supplier gaps inherited from `main`, and, in text the pull request does not touch, Scholze's Propositions 27.1–27.4 called "Theorems". Nothing is left for a human to decide.

## C01 — Four supplier gaps inherited from `main` remain: two on EnhancedDerivedSheaves for 7.4–7.5 and two on EtaleDualityAndPerverseSheaves for 9.7–9.8

An implementer of 7.4–7.5 and 9.7–9.8 still meets four inputs no roadmap states: `gap:vs-pii-enhanced-operation-map` and `gap:vs-pii-descent` (README lines 490, 500, 514, 523, 694, 2029, 2031), and `gap:vs-pii-scheme-correspondences` and `gap:vs-pii-scheme-local-terms` (lines 1258–1266, 1283–1287, 1298, 2043, 2045). The *Needs:* lines of 9.7 and 9.8 that this pull request rewrites (lines 1260 and 1285) carry the same gap tokens at the merge base, so the pull request did not introduce them and this does not block. The repair is the usual one: state the first two as new sections at the end of Layer E3 of EnhancedDerivedSheaves and the other two at the end of Layer 6 of EtaleDualityAndPerverseSheaves, and cite them; or state them here if they are special to this roadmap.

## C02 — Untouched text: README, the AdicCoefficientsAndComparisons contract (line 2052), calls Scholze's Propositions 27.1–27.4 "Theorems 27.1–27.4"

A reader who looks up "Scholze, Theorems 27.1–27.4" in *Étale cohomology of diamonds* finds Propositions 27.1–27.4 (Sch17 lines 6777, 6783, 6839, 6844), and AdicCoefficientsAndComparisons §§L3.1–L3.5, which the line cites, call them Propositions as well. Write "Propositions 27.1–27.4". The line is not part of this pull request's change; it belongs in a separate pull request.

## Previous findings

The previous report (at `5ec944d`) had no finding (no R item). Its small corrections:

- C01 (inherited gaps) — not repaired, not the pull request's to introduce: 17 lines carry a `gap:` token, the same lines as at `5ec944d`; stands as C01.
- C02 (Propositions called Theorems) — not repaired, in text the pull request does not change: line 2052 still reads "(Scholze, Theorems 27.1–27.4)"; stands as C02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 9.7 *Needs:* line (1260) and sketch steps 1–2 (1248–1249): six AdicCoefficientsAndComparisons ids (the statement the pull request's change cites; the diff since `5ec944d` changes no statement) | each id against the supplier's headings at this head | L1.1 at line 726, L1.4 at 870, L3.1 at 1394, L3.2 at 1419, L3.3 at 1449, L3.5 at 1494; the supplier's README has no changed line since `5ec944d` | 6 of 6 resolve, as before | none |
| 9.8 *Needs:* (1285): SchemeAndStackFoundations §§0.24, 0.23a, whose README gained 675 lines since `5ec944d` | headings at this head; the supplier's diff since `5ec944d` searched for both ids | §0.23a at line 2087, §0.24 at 2182 with `perfection_universalHomeomorphism` at 2196; no added or removed line of that diff mentions either id | resolve, content unchanged | none |
| 9.7–9.8 *Needs:*: EtaleDualityAndPerverseSheaves §§6.1–6.3 | headings at this head | 6.1 at line 6115, 6.2 at 6183, 6.3 at 6452; README unchanged since `5ec944d` | resolve; general Λ is the inherited gap | C01 |
| Line 2052: "Scholze, Theorems 27.1–27.4" | Sch17 §27 | Propositions 27.1 (6777), 27.2 (6783), 27.3 (6839), 27.4 (6844) | label wrong | C02 |
| Description: "Against `main` this pull request changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" | file list of the change from the merge base `47be388` to this head | 91 `README.md`, 15 `Suggested.lean`, one other file, `goals/fingerprint-changes/section-remaining-layers.toml` | agrees | none |

The rows of the previous review for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.7 | AdicCoefficientsAndComparisons §L1.1 | yes, at this head | yes: X◇ of a scheme of characteristic p | sketch step 1 and *Needs:* |
| 9.7 | AdicCoefficientsAndComparisons §L1.4 | yes | yes: the comparison functor c_X^* | *Needs:* |
| 9.7 | AdicCoefficientsAndComparisons §L3.1 | yes | yes: tensor products and pullback | step 2 |
| 9.7 | AdicCoefficientsAndComparisons §L3.2 | yes | yes: full faithfulness for every scheme of characteristic p | step 2 |
| 9.7 | AdicCoefficientsAndComparisons §L3.3 | yes | yes: internal Hom and the right adjoint | step 2 |
| 9.7 | AdicCoefficientsAndComparisons §L3.5 | yes | yes: representability of f◇ and the Rf_! comparison with its mate | steps 1 and 2 |
| 9.7 | EtaleDualityAndPerverseSheaves §§6.1, 6.2 | yes | finite-ring range only; general Λ is the inherited gap of C01 | unchanged |
| 9.8 | AdicCoefficientsAndComparisons §L3.5; EtaleDualityAndPerverseSheaves §§6.2, 6.3; SchemeAndStackFoundations §§0.24, 0.23a | yes | as above; general Λ is C01 | unchanged |

- Change since `5ec944d` in the folder: 22 lines in, 15 out, all in `STATUS.md` and `PROGRESS.md` (generated files that `main` updated, arriving by the merge of `main`); `README.md`, `Suggested.lean` and `metadata.toml` (`core = true`) have no changed line.
- Source locators checked against the text: 4 (Sch17 Propositions 27.1–27.4, for C02).
- Library declarations opened: none; `Suggested.lean` declares nothing (its docstring says no headline is statable and names what each lacks), so there is no signature to compare and no one-tactic probe.
- Cross-roadmap citations resolved: 6 ids of AdicCoefficientsAndComparisons, 3 of EtaleDualityAndPerverseSheaves and 2 of SchemeAndStackFoundations at this head.
- Record: against the merge base the folder changes 8 lines of the README (4 in, 4 out), all citations; no layer, heading or item removed, retitled or added.
- Dependency check: `depcheck: 169 roadmaps, 1172 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head: all passed; the four inherited gaps are C01. Elaboration of `TauCetiRoadmap/VStackSheavesAndLisseCategoriesPartII/Suggested.lean`: no output, exit 0.
- Pull request's text: the title and description agree with this head for this folder: it revises a roadmap on `main`, changes citations only (its "Citations" paragraph), removes or renumbers no section, drops no declaration and adds or drops no supplier; the counts of changed files are as stated. The other open pull request that changes this roadmap merges cleanly with this one.
- Filed text: none found.

Seeded targets (6.1, 6.5, 6.6, 6.11, 7.1, 7.3, 8.2, 8.5, 9.3, 9.6, 10.7, 10.9, 11.2, 11.4, 11.9): the diff since `5ec944d` changes no line of the README, so none lies in a changed passage and none was checked in this re-review. The README flags no locator as unverified.

Overlap check: read DiamondSixOperations, HeckeStacksAndLocalShtukas, VStackSheavesAndLisseCategories (closest on `main` and at the open heads; the third list is empty); nothing shared.

Source independence: changed passages only; the diff since `5ec944d` changes no prose of the roadmap (generated status and progress files only), so 0 passages compared; largest share of locators HKW22, about half; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 7–11 build the six-functor formalism for fine maps of decent v-stacks of Gulotta–Hansen–Weinstein (2022) and the categorical-trace and Lefschetz–Verdier results that Hansen–Kaletha–Weinstein (2022) use for the Kottwitz conjecture for local shtuka spaces; 9.8 is their Proposition 5.3.2. Rests on the README's summary and on HKW22 §5.3 as read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Hansen–Kaletha–Weinstein, Forum Math. Pi 10 (2022), e13 (read from the article); Lu–Zheng, Forum Math. Sigma 10 (2022), e10 (arXiv journal reference); Gulotta–Hansen–Weinstein is an arXiv preprint (v1 only), beside these; Scholze, to appear in Astérisque.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in `goals/fingerprint-changes/section-remaining-layers.toml` for this roadmap's units: the fingerprint report could not be made for this head, so the kinds were not checked and none is guessed here.

## Source issues

- none

## For the human reviewers

- none
