# Review of EllipticCurveModularityPartII (pull request #4629 at 77fcae4)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `279a23c`, and this round reads the pull request's title and description against the head. Nothing they say is contradicted by this folder: its whole change against `main` is one line, the contract that now cites EllipticCurveModularity §R29.3.5 in place of Layer R29.3, and the description's general sentence on citations that name a single section's title covers it. There are no findings; one small correction and one format note are carried over from the previous review, both on untouched text and neither blocking, and nothing is left for a human to decide.

## C01 — Untouched text: one supplier gap inherited from `main` remains in the contracts

This is not raised against this pull request and does not block. The contract on ModularCurvesPartII still reads "What ModularCurvesPartII must provide (gap:mixed-modular-jacobians)" (line 1148), so the Jacobians of the mixed Borel and Cartan-normalizer curves with their prime-to-p Hecke correspondences, which §6.4 uses, have no stated owner section. The repair is to state them, either as a new section at the end of Layer 13 of ModularCurvesPartII or as a target of §6.4 here that derives them from ModularCurvesPartII §§13.1–13.2, and to cite that in place of the token. The open gap-closing revision of this README (#5277) does the second, and a trial merge of its head with this one shows no conflict in this folder, so this pull request needs no change.

## N01 — Untouched text: ImaginaryQuadraticClassNumber §3.6 is written §H3.6 in two places

The `*Needs:*` line of §5.0a (line 475) and the Layer 5 Dependencies (line 569) say §3.6, which is the heading that roadmap has; the scope paragraph (line 1034) and the contract under "From TauCetiRoadmap.ImaginaryQuadraticClassNumber" (line 1094) say §H3.6. One spelling throughout would read better.

## Questions for the author

- The description says "After merging main on 2026-12-08 the tree has 446 unresolved and 2 cycles before and after". The branch merged `main` again on 2026-12-13 and 2026-12-14. Do the two counts still hold at this head? The section checker is not in the tree, so I could not recompute them.

<details><summary>What was checked</summary>

- The title and description, read in full as they stand on the pull request (the title "Divide the remaining large layers into sections"; the prose, the merge-order and shared-folder blocks). The prose has no entry for this folder. Its sentence "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise" describes this folder's change exactly: the contract cited Layer R29.3 by the title "The newform of an elliptic curve", which is the heading of §R29.3.5 of EllipticCurveModularity at this head. No section, heading or Lean declaration of this folder is removed or renumbered and no supplier is added or dropped, so nothing a reader must know is left unstated. "Against `main` it changes 91 READMEs": counted, 91. The shared-folder block names #5277 and #5417 for this folder, as the overlap data does.
- The change in the folder since `279a23c`: none (0 lines).
- Automatic checks: all passed. The bare `import Mathlib` is a note about form. The inherited gap is C01.
- Supplier order: the dependency check (every supplier this roadmap names is on `main` or earlier in the merge order, with no cycle) read 36 roadmaps and 161 edges and reported 0 problems; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/EllipticCurveModularityPartII/Suggested.lean` (unchanged): 17 `declaration uses sorry` warnings and nothing else.
- The seeded sample: none of its 15 targets lies in a changed passage (there is none); they stand as in the earlier full review.
- Overlaps: #5277 and #5417 also change this README; #5277 conflicts with this head only in ComplexMultiplicationAndExplicitReciprocity (which has its own review), #5417 merges cleanly. No id this README cites is dropped by an open pull request, and this pull request drops no id of this roadmap.
- Not verifiable: the two counts of the question above.

</details>

## Previous findings

- (The previous report, of `279a23c`, has no R findings.) C01 — not repaired: "What ModularCurvesPartII must provide (gap:mixed-modular-jacobians)" stays at line 1148; C01 above.
- N01 — not repaired: "ImaginaryQuadraticClassNumber §H3.6" at lines 1034 and 1094, "§3.6" at lines 475 and 569; N01 above.

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| Contract `elliptic-modularity` (line 1120): a_q(F_E)=a_q(E) at good q, level = conductor; cites EllipticCurveModularity §R29.3.5 and R29.4 | E: y²+y=x³−x²−10x−20, conductor 11; q=2, 3 | Points: #E(𝔽₂)=5, #E(𝔽₃)=5, so a₂=−2, a₃=−1. Form η(z)²η(11z)² = q−2q²−q³+…: a₂=−2, a₃=−1; level 11 | agree |
| The same contract against §R29.3.5 as it reads at this head | — | §R29.3.5 defines F_E of weight two and level N_E with coefficient a_ℓ(E) at every good ℓ; the contract says the same | agree |

No statement changed; the rows of the previous reviews for untouched statements stand as in the previous review, of `279a23c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| contract `elliptic-modularity` | EllipticCurveModularity §R29.3.5 | yes, "The newform of an elliptic curve" (line 596 of that README at this head) | yes: the selected attached newform, level N_E, good-prime coefficients | the one line this pull request changes here |
| contract `elliptic-modularity` | EllipticCurveModularity R29.4 | yes, Layer R29.4 and its unit "The level is the conductor" (line 745) | yes | unchanged |

- Source locators checked against the text: 0 (no passage changed; the sample falls outside the change).
- Cross-roadmap citations resolved: 2, as in the table.
- Library declarations opened: none (`Suggested.lean` is unchanged).
- Record: against the merge base, no heading, layer or item removed, retitled or added; no Lean declaration changed; the folder's diff against `main` is 1 line.
- Outside the folder: 90 other `README.md` files and 13 `Suggested.lean` files, all in folders the pull request lists as its own.
- Automatic checks: all passed; elaboration 17 `sorry` warnings only; dependency check 0 problems.

Overlap check: read EllipticCurveModularity (§R29.3.5, R29.4) as far as the change touches it; EisensteinIdealAndRationalTorsion and ErdosProgressionPowers as in the previous reviews; the third list is empty; nothing shared.

Source independence: changed passages only, 0 passages (the folder did not change since `279a23c`) compared with 0 sources, none shared; largest share Lemos2017 by count of source mentions in the README; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 1–4 are the effective residual comparisons of Kraus (1997) and Bennett–Siksek (2020) that ErdosProgressionPowers uses; Layers 5–6 carry Mazur (1978), Lemos (2017), Bilu–Parent–Rebolledo (2013) and Darmon–Merel (2001) on rational isogenies and Serre's uniformity question. Rests on the README's summary and references.

## Not verifiable

- The description's counts "446 unresolved and 2 cycles": the section checker is not in the tree at this head (asked as a question).
- Kenku1982 (uncertified) is cited only in untouched text.

## Source issues

- none

## For the human reviewers

- none
