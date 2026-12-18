# Review of FunctionFieldArithmetic (pull request #7026 at f86d71a)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `4bedce6`, and this round reads the pull request's title and description against the head. Every sentence of the description that I could test holds at `f86d71a`: the twelve cherry-picked commits and the six further repair commits it describes, the 115 and 113 line counts, the comparison with the heads of the five parts, the pins, and the row for this folder. Accepted: no findings, no small corrections, one format note carried from the previous review (not blocking), nothing left for a human to decide.

## N01 — The consumer entry names PartII §10.14 only, while PartII §10.17 also takes the character from §4.11

PartII §10.17 at this head says that FunctionFieldArithmetic §4.11 gives `η_(F′/F)`. The entry under Downstream consumers (README lines 3690–3694) sends a reader to §10.14 alone. The sentence is true as it stands; "which its §§10.14 and 10.17 take at the function field of a double cover" would name both places.

## Previous findings

- none: the previous report, of `4bedce6`, has no finding. Its one format note is N01 above, unchanged because the folder is unchanged.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.11 (the section the pull request's changed consumer entry cites): `η_{E/F}` trivial on `Fˣ`, `E = F(√t)`, `F = 𝔽_q(t)` | principal idele `t − 1`, q = 3 | place `t−1` (c = 1, square): +1; at 0, residue −1, Legendre −1; at ∞, `η(t) = η(−1) = −1`, 1-unit factor 1; product +1 | holds | none |
| same | principal idele `t + 1`, q = 3 | place `t+1` (c = −1, nonsquare): −1; at 0, residue 1: +1; at ∞: −1; product +1 | holds | none |
| same | principal idele `t − 2`, q = 5 | place c = 2 nonsquare: −1; at 0, residue −2 = 3 nonsquare: −1; at ∞, `η(−1) = +1`; product +1 | holds | none |
| §4.11 against PartII §10.14's first Check (cover `s² = t` over `𝔽₃`) | x = 1 and x = −1 | §4.11: `η(ϖ) = 1` iff c square: +1, −1; PartII: fibre `s² = 1` split +1, `s² = −1` inert −1 | agree | none |
| §4.11 on ClassFieldTheory §7.2, which changed since `4bedce6` | §7.2 at head: definition, split case, reciprocity item, unramified item | norm character in either characteristic, kernel the norm group, trivial for `K × K`, `(−1)^{v(a)}` unramified: what §4.11's route uses; the added clause concerns `hilbertSymbolHom` for `char K ≠ 2` only | still supplied | none |
| Description: "115 lines … 113 are on this branch" | lines the five part heads add over their merge bases that `main` lacks, counted per file | 115 in all (2 in ReductiveGroups); 104 verbatim at head; 9 more in corrected form (ClassFieldTheory 3, ArithmeticGaloisRepresentations 2, FactorRigidity 4), as the three paragraphs say; 104 + 9 = 113 | holds | none |
| Description: "The twelve repair commits" | commits of the branch over `main` | 18: the first 12 are the cherry-picks; the 6 later ones are the further changes the description's five "In <roadmap>" paragraphs state | holds | none |
| Description: row for this folder | folder's change against the merge base | README 3 insertions, 2 deletions, all in the FunctionFieldArithmeticPartII entry of Downstream consumers; PartII one line, §10.17 | holds | none |

The rows for the untouched statements stand as in the previous review, of `4bedce6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers, FunctionFieldArithmeticPartII entry | FunctionFieldArithmeticPartII §10.14 | yes, at head | yes: identifies its η with §4.11's `η_(F′/F)`; its *Needs* lists §4.11 | consumer citation; PartII is later in the merge order |
| §4.11 | ClassFieldTheory §7.2 | yes, at head (reworded since `4bedce6`) | yes: local norm character of a quadratic étale algebra, either characteristic | no cycle: ClassFieldTheory names §4.11 as a counterpart only |
| §4.11 | ArithmeticGaloisDuality §R02.3.2 | yes, on main | as in the previous review | unchanged |

- Pull request text, further checks: four of the five parts conflict with `main` and #6719 does not, as stated; this folder and FunctionFieldArithmeticPartII are identical to those at the head of #6714; EigenvalueAndSingularValueInequalities' `Suggested.lean` is identical to #6682's and FactorRigidity's differs by the primeness theorem, its imports and the docstring lines the description names; the pins named for NeronModelsAndSemistableAbelianVarieties are those of `lake-manifest.json`; all 12 changed files lie in the ten folders of the table.
- Section check against the merge base `3102341`: 10 changed READMEs, 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG, as the description says. Topics and ids validate.
- Merge-base record: 8 layers at `3102341`, none removed, retitled or added; no heading changed; `Suggested.lean` unchanged.
- Seeded sample: no sampled target lies in a changed passage (the folder has none since `4bedce6`).
- Source locators checked against the text this round: 0 (no passage changed).
- Cross-roadmap citations resolved: 4 (PartII §§10.14, 10.17; ClassFieldTheory §7.2; ArithmeticGaloisDuality §R02.3.2).
- Dependency check: `depcheck: 42 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Elaboration of `Suggested.lean`: 16 warnings, each "declaration uses `sorry`", no other message. No declaration changed, so no signature was compared again.
- Other open pull requests changing this folder: #6714's copy is identical to this head; #5417 merges cleanly. The description states #6714's conflict in ClassFieldTheory.

Overlap check: read AlgebraicCurves, AutomorphicLFunctionsAndLocalFactors, ArithmeticGaloisRepresentations; the function-field quadratic character is owned by §4.11 here, the number-field one by ClassFieldTheory §11.3, the local norm character by ClassFieldTheory §7.2; nothing else shared.

Source independence: changed passages only; 0 passages compared, because the folder has no changed passage since `4bedce6`; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §4.11's quadratic character is the η of the Siegel–Eisenstein series and its coefficient formula in Feng, Yun, Zhang (2021), §2.1, and PartII §10.14 uses it for a ramified double cover. Rests on the README's overview and fyz §2.1.

Scope: mainstream mathematics — the change adds no target or source. Headline sources: Yoshida, Ann. Fac. Sci. Toulouse Math. 17 no. 2 (2008), and Morris, Canad. J. Math. 34 no. 1 (1982), both verified from the first page of the cached copies. Rosen, GTM 210, Springer (2002), and Harder, Ann. of Math. 100 (1974), are as the README gives them. Feng–Yun–Zhang arXiv v4 thanks a referee.

## Not verifiable

- The description's sentence that eleven commits applied without conflict, each with the line counts of its branch: the cherry-pick itself is not recorded in the history; the resulting line counts agree with it.
- Feng–Yun–Zhang's journal venue: the cached arXiv version does not print it.

## Source issues

- none

## For the human reviewers

- none
