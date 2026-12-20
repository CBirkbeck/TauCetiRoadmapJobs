# Review of EllipticCurveModularityPartII (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `77fcae4`, and this round reads the pull request's title and description, as they stand now, against the head. Every sentence of the description that could be recomputed holds at this head, and nothing it says is contradicted by this folder, whose whole change against the merge base is one line (the contract that cites EllipticCurveModularity §R29.3.5 in place of Layer R29.3). There are no findings and no small corrections; one format note on untouched text is carried over and does not block. The supplier gap the previous review carried is closed on `main`, and a trial merge brings that repair into this folder without conflict. Nothing is left for a human to decide.

## N01 — Untouched text: ImaginaryQuadraticClassNumber §3.6 is written §H3.6 in two places

The `*Needs:*` line of §5.0a (line 475) and the Layer 5 Dependencies (line 569) say §3.6, which is the heading that roadmap has; the scope paragraph (line 1034) and the contract under "From TauCetiRoadmap.ImaginaryQuadraticClassNumber" (line 1094) say §H3.6, the former id, which that roadmap's table of former numbering maps to §3.6. One spelling throughout would read better.

<details><summary>What was checked</summary>

- The title ("Divide the remaining large layers into sections") and the description's prose, up to the entry for KloostermanMomentsAndPotentialAutomorphy, where the copy given to this review ends. The description has no entry for this folder, and needs none: no layer of it is divided, no heading, section or Lean declaration is removed or renumbered, no supplier is added or dropped. Its one changed line is covered by the general sentence "Citations elsewhere that name a single section's title or object now name that section": the contract cited Layer R29.3 by the title "The newform of an elliptic curve", which is the heading of §R29.3.5 of EllipticCurveModularity at this head.
- The description's counts, recomputed with the repository's section checker. At this head, over every roadmap: 10 CYCLE, 702 UNRESOLVED, 70 HELD, 1420 NO-NEEDS, 10 UNSECTIONED, 1800 SLUG, as stated. On the tree of the merge base `05dde72`: 9, 702, 70, 1423, 49, 1800, as stated. Against `05dde72` in the changed READMEs: 91 READMEs, one new CYCLE (EllipticCurveModularity R29.3.2 → R28.6.2 → R29.3.2), one new UNRESOLVED (DiamondsAndVStacksPartII's citation of AdicSpacesPartIV §R4.10) and one new NO-NEEDS (IntegralLattices 7A), as stated. The ten unsectioned layers are the ones named (EllipticCurves Layer 5, TensorGroupActionsAndEquivariantization Layer 4, eight of VertexOperatorAlgebrasAndTensorCategories). The nine cycles of the merge base lie in seven READMEs, none of which this pull request changes. The merge base is `05dde72`, and the last merge of `main` into the branch is dated 2026-12-16.
- "AutomorphicGaloisRepresentationsPartII: no longer added here": the pull request changes no file of that folder.
- The change in the folder since `77fcae4`: none (0 lines).
- Automatic checks: all passed. The bare `import Mathlib` is a note about form.
- Supplier order: the dependency check (every supplier this roadmap names is on `main` or earlier in the merge order, with no cycle) read 53 roadmaps and 203 edges and reported 0 problems; no UPWARD or CYCLE line. The section check of this README reported 0 findings against the merge base.
- Elaboration of `TauCetiRoadmap/EllipticCurveModularityPartII/Suggested.lean` (unchanged): 17 `declaration uses sorry` warnings and nothing else.
- The seeded sample: none of its 15 targets lies in a changed passage (there is none); they stand as in the earlier full review.
- Overlaps: no other open pull request changes this README; no id it cites is dropped by an open pull request; this pull request drops no id of this roadmap. The open roadmap WindingQuotientsAndUniformTorsionBounds cites §§6.0d–6.0e here as the owner of the winding annihilator quotient and Kato's finiteness theorem, and restates neither.
- `main` as it is now has no "must provide" contract and no gap token in this README; a trial merge of `main` into this head merges this README automatically and the merged text has neither.
- Not verifiable: the part of the description after the entry for KloostermanMomentsAndPotentialAutomorphy.

</details>

## Previous findings

- (The previous report, of `77fcae4`, has no R findings.) C01 — not repaired at this head, repaired on `main`: line 1148 still reads "What ModularCurvesPartII must provide (gap:mixed-modular-jacobians)"; `main` no longer has the sentence and the merge takes `main`'s text. Nothing is asked of this pull request.
- N01 — not repaired: "ImaginaryQuadraticClassNumber §H3.6" at lines 1034 and 1094, "§3.6" at lines 475 and 569; N01 above.
- The previous report's question on the counts "446 unresolved and 2 cycles" is settled: the description no longer has that sentence, and its present counts were recomputed (above).

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| Contract `elliptic-modularity` (line 1120): a_q(F_E)=a_q(E) at good q, level = conductor; cites EllipticCurveModularity §R29.3.5 and R29.4 | E: y²+y=x³−x²−10x−20, conductor 11; q=2, 3 | Mod 2: x=0,1 give 2 points each, +∞: 5, a₂=−2. Mod 3: x=0 none, x=1,2 two each, +∞: 5, a₃=−1. q∏(1−qⁿ)²(1−q¹¹ⁿ)² = q−2q²−q³+…: a₂=−2, a₃=−1 | agree |
| The same contract against §R29.3.5 as it reads at this head | — | §R29.3.5 (heading "The newform of an elliptic curve") gives F_E of weight two, level N_E, coefficient a_ℓ(E) at good ℓ; the contract says the same | agree |

No statement changed; the rows of the previous reviews for untouched statements stand as in the previous review, of `77fcae4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| contract `elliptic-modularity` | EllipticCurveModularity §R29.3.5 | yes, "R29.3.5 The newform of an elliptic curve" (line 596 of that README at this head) | yes: the selected attached newform, level N_E, good-prime coefficients | the one line this pull request changes here |
| contract `elliptic-modularity` | EllipticCurveModularity R29.4 | yes, Layer R29.4 (line 662) and its unit "The level is the conductor" (line 745) | yes | unchanged |

- Source locators checked against the text: 0 (no passage changed; the sample falls outside the change). Venues read from the texts for the scope line: 4.
- Cross-roadmap citations resolved: 2, as in the table; ImaginaryQuadraticClassNumber §3.6 opened for N01.
- Library declarations opened: none (`Suggested.lean` is unchanged).
- Record: against the merge base, no heading, layer or item removed, retitled or added; no Lean declaration changed; the folder's diff is 1 line of the README.
- Outside the folder: every changed path lies under `TauCetiRoadmap/`, in 91 READMEs' folders, which the pull request lists as its own (88 roadmap folders and three family indexes).
- Description counts recomputed: 6 over every roadmap at the head, 6 on the merge-base tree, 3 new lines against the merge base, the count of 91 READMEs; all as stated.
- Automatic checks: all passed; elaboration 17 `sorry` warnings only; dependency check 0 problems; section check 0 findings.

Overlap check: read EllipticCurveModularity (§R29.3.5, R29.4) as far as the change touches it and WindingQuotientsAndUniformTorsionBounds (its scope and its citations of §§6.0d–6.0e, owned here); EisensteinIdealAndRationalTorsion and ErdosProgressionPowers as in the previous reviews; the third list is empty; nothing shared.

Source independence: changed passages only, 0 passages (the folder did not change since `77fcae4`) compared with 0 sources, none shared; largest share Lemos2017 by count of source mentions in the README; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 1–4 are the effective residual comparisons of Kraus (1997) and Bennett–Siksek (2020) that ErdosProgressionPowers uses; Layers 5–6 carry Mazur (1978), Lemos (2017), Bilu–Parent–Rebolledo (2013) and Darmon–Merel (2001) on rational isogenies and Serre's uniformity question. Rests on the README's summary and references.

Scope: mainstream mathematics — number theory; the revision adds no target. Headlines: Bennett–Siksek, Annals of Mathematics 191 (2020); Kraus, Canadian Journal of Mathematics 49 (1997); Mazur, Inventiones mathematicae 44 (1978); Kato, Astérisque 295 (2004), each venue read from the text's own first page. No cited author is the pull request's author.

## Not verifiable

- The description after the entry for KloostermanMomentsAndPotentialAutomorphy: the copy given to this review ends there.
- Kenku1982 (uncertified) is cited only in untouched text.

## Source issues

- none

## For the human reviewers

- none
