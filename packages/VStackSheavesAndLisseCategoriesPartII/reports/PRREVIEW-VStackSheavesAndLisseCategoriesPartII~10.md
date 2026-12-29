# Review of VStackSheavesAndLisseCategoriesPartII (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `ff00df2`, with no finding. The folder is unchanged, the suppliers its changed lines cite (AdicCoefficientsAndComparisons, EtaleDualityAndPerverseSheaves, SchemeAndStackFoundations) are unchanged since `ff00df2` too, and the pull request's title and description agree with this head for this folder. Two small corrections carry over, neither blocking: the four supplier gaps inherited from `main`, and, in text the pull request does not touch, Scholze's Propositions 27.1–27.4 called "Theorems". Nothing is left for a human to decide.

## C01 — Four supplier gaps inherited from `main` remain: two on EnhancedDerivedSheaves for 7.4–7.5 and two on EtaleDualityAndPerverseSheaves for 9.7–9.8

An implementer of 7.4–7.5 and 9.7–9.8 still meets four inputs no roadmap states: `gap:vs-pii-enhanced-operation-map` and `gap:vs-pii-descent` (README lines 490, 500, 514, 523, 694, 2029, 2031), and `gap:vs-pii-scheme-correspondences` and `gap:vs-pii-scheme-local-terms` (lines 1258–1266, 1283–1287, 1298, 2043, 2045). The *Needs:* lines of 9.7 and 9.8 that this pull request rewrites (lines 1260 and 1285) carry the same gap tokens at the merge base, so the pull request did not introduce them and this does not block. The repair is the usual one: state the first two as new sections at the end of Layer E3 of EnhancedDerivedSheaves and the other two at the end of Layer 6 of EtaleDualityAndPerverseSheaves, and cite them; or state them here if they are special to this roadmap.

## C02 — Untouched text: README, the AdicCoefficientsAndComparisons contract (line 2052), calls Scholze's Propositions 27.1–27.4 "Theorems 27.1–27.4"

A reader who looks up "Scholze, Theorems 27.1–27.4" in *Étale cohomology of diamonds* finds Propositions 27.1–27.4 (Sch17 lines 6777, 6783, 6839, 6844), and AdicCoefficientsAndComparisons §§L3.1–L3.5, which the line cites, call them Propositions as well. Write "Propositions 27.1–27.4". The line is not part of this pull request's change; it belongs in a separate pull request.

## Previous findings

The previous report (at `ff00df2`) had no finding (no R item). Its small corrections:

- C01 (inherited gaps) — not repaired, not the pull request's to introduce: 17 lines carry a `gap:` token, the same lines as at `ff00df2`; stands as C01.
- C02 (Propositions called Theorems) — not repaired, in text the pull request does not change: line 2052 still reads "(Scholze, Theorems 27.1–27.4)"; stands as C02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 9.7 *Needs:* line (1260) and sketch steps 1–2 (1248–1249): six AdicCoefficientsAndComparisons ids | each id against the supplier's headings at this head | L1.1 at line 726 (v-sheaf of a char-p scheme), L1.4 at 870 (comparison functor), L3.1 at 1394, L3.2 at 1419, L3.3 at 1449, L3.5 at 1494; slugs in the headings equal the slugs line 1260 keeps | 6 of 6 resolve, each to the clause it is cited for | none |
| Step 2, full faithfulness via §L3.2, against the third Check of 9.7 (Hom over c injects into Hom over c^♢) | X = Spec k, k algebraically closed, F = Λ, c = id | scheme side End(Λ) = Λ; diamond side End of the constant sheaf on Spd k = H⁰(Spd k, Λ) = Λ; map is the identity, so injective; §L3.2 has no finiteness hypothesis | Check and step agree | none |
| Step 1, representability via §L3.5, against the fourth Check (doubled origin excluded) | line with doubled origin; perfection of A¹ → Spec k | §L3.5 assumes separated of finite type between qcqs schemes, or its perfection: A¹ perfection is covered, doubled line is not separated, so not covered | hypothesis of the supplier matches the Check's negative control | none |
| 9.8 *Needs:* (1285): AdicCoefficientsAndComparisons §L3.5; EtaleDualityAndPerverseSheaves §§6.2, 6.3; SchemeAndStackFoundations §§0.24, 0.23a | headings at this head | §L3.5 gives `c_X^*Rf_! → R(f◇)_!c_Y^*` and the mate for Rf^!; §6.2 at line 6183, §6.3 at 6452; §0.23a at 2087 | resolve; general Λ is the inherited gap | C01 |
| Line 2052: "Scholze, Theorems 27.1–27.4" | Sch17 §27 | Proposition 27.1 (6777), 27.2 (6783), 27.3 (6839), 27.4 (6844) | label wrong | C02 |
| Description: "Against `main` this pull request changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" | file list of the change against `main` at this head | 91 `README.md`, 15 `Suggested.lean`, one other file, `goals/fingerprint-changes/section-remaining-layers.toml` | agrees | none |

The rows of the previous review for untouched statements stand as in the previous review, of `ff00df2`.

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

- Source locators checked against the text: 4 (Sch17 Propositions 27.1–27.4).
- Library declarations opened: none; `Suggested.lean` declares nothing (its docstring says no headline is statable and names what each lacks), so there is no signature to compare and no one-tactic probe.
- Cross-roadmap citations resolved: 6 ids of AdicCoefficientsAndComparisons, 3 of EtaleDualityAndPerverseSheaves and 2 of SchemeAndStackFoundations at this head; none of those three folders changed since `ff00df2`.
- Record: against the merge base the folder changes 8 lines of the README (4 in, 4 out), all citations; no layer, heading or item removed, retitled or added. `metadata.toml` has `core = true`.
- Dependency check: `depcheck: 169 roadmaps, 1175 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`; no CYCLE, UNRESOLVED or HELD line.
- Automatic checks at this head: all passed; the four inherited gaps are C01. Elaboration of `TauCetiRoadmap/VStackSheavesAndLisseCategoriesPartII/Suggested.lean`: no output, no error.
- Pull request's text: the title and description agree with this head for this folder: it revises a roadmap on `main`, changes citations only (its "Citations" paragraph), removes or renumbers no section, drops no declaration and adds or drops no supplier; the counts of changed files are as stated. The other open pull request that changes this roadmap merges cleanly with this one.
- Filed text: none found.

Seeded targets (6.1, 6.2, 6.4, 6.5, 6.7, 6.9, 6.10, 8.1, 8.11, 9.6, 10.1, 10.2, 11.2, 11.8, 11.12): the diff since `ff00df2` is empty, so none lies in a changed passage and none was checked in this re-review. The README flags no locator as unverified.

Overlap check: read DiamondSixOperations, HeckeStacksAndLocalShtukas, VStackSheavesAndLisseCategories (closest on `main` and at the open heads; the third list is empty); nothing shared.

Source independence: changed passages only; the diff since `ff00df2` is empty, so 0 passages compared; largest share of locators HKW22, about half; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 7–11 build the six-functor formalism for fine maps of decent v-stacks of Gulotta–Hansen–Weinstein (2022) and the categorical-trace and Lefschetz–Verdier results that Hansen–Kaletha–Weinstein (2022) use for the Kottwitz conjecture for local shtuka spaces; 9.8 is their Proposition 5.3.2. Rests on the README's summary and on HKW22 §5.3 as read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Hansen–Kaletha–Weinstein, Forum Math. Pi 10 (2022), e13 (read from the article); Lu–Zheng, Forum Math. Sigma 10 (2022), e10 (arXiv journal reference); Gulotta–Hansen–Weinstein is an arXiv preprint (v1 only), beside these; Scholze, to appear in Astérisque.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in `goals/fingerprint-changes/section-remaining-layers.toml` for this roadmap's units: the fingerprint report could not be made for this head (it conflicts with the branch it merges into), so the kinds were not checked and none is guessed here.

## Source issues

- none

## For the human reviewers

- none
