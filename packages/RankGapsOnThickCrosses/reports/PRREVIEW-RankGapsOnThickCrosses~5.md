# Review of RankGapsOnThickCrosses (pull request #7685 at 2895bfd)
**Verdict:** accepted

**Summary.** Accepted: the three-line repair supplies the correct source file and declaration for §6.2(ii), with the same hypotheses and conclusion. No findings, small corrections or format notes remain in this incremental review. The generated-list issue remains deferred as D01; no additional question is left for human reviewers.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — not repaired: deferred (D01).
- C01 — repaired: the Locator of §6.2 names UniformRankGap/EvalLift.lean and EvalSplit.eventually_evalComplete; its Status explicitly assigns (ii) to that declaration (TauCetiRoadmap/RankGapsOnThickCrosses/README.md, lines 1397 and 1402).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.2(ii), split evaluation implies eventual evaluation-completeness | ℙ¹, M = O ⊕ O(−2), L = O(1), m = 0, 1; negative control M = O(1), m = 0 | First case: Hom dimensions 4 → 1 and 6 → 2; evaluation is projection, hence onto. Control: 0 → 2, not onto. | First case has split evaluation; control does not. Source hypotheses distinguish them. | Locator and status only |

The rows for untouched statements stand as in the previous review, of `5e30586`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 | AlgebraicModuliForArithmeticGeometry §1.8 | yes | yes | Iterate bound, generation and acyclicity; README lines 880–988. |
| 6.2 | SchemeAndStackFoundations §0.33 | yes | yes | Finite locally free direct images, projection formula and rank multiplication; README lines 2683–2718. |
| 6.2 | SchemeAndStackFoundations §0.35 | yes | yes | Frobenius fibres, contraction of maximal ideals and rank on smooth schemes over perfect fields; README lines 2804–2827. |
| 6.2 | SchemeAndStackFoundations §2.6 | yes | yes | Serre vanishing for coherent modules over a proper Noetherian base; README lines 5196–5203. |

- Source locators checked: 1, OAI26lib at commit `25d68c0`, UniformRankGap/EvalLift.lean, EvalSplit.eventually_evalComplete (source lines 38–45); proper π, M.VB, split evaluation and ample L give eventual completeness for integer powers of L, without integrality.
- Cross-roadmap citations resolved: 4 in §6.2, against this pull request's supplier text; local §§6.1 and 3.1 and the use by §6.3 also read. No statement or dependency changes.
- Automatic checks: the worker reports only the two outside generated-list changes, already deferred as D01; no supplier-gap, targeted-build, dependency or section failure. Fresh dependency output: `depcheck: 156 roadmaps, 1022 edges, 0 problem(s)`.
- Fresh section output: `sections: 0 finding(s) against 703fe0c9c547 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Targeted build: exit 0, `Build completed successfully (6322 jobs).` Direct Lean elaboration: exit 0, no output. Suggested.lean is unchanged and contains 0 declarations; no signature comparison or one-tactic probe applies. The attempted signature extraction's `sheaf` is a word in its docstring, not a declaration.
- Diff and description: only the Locator and Status change since `5e30586`; the title and description still describe the mathematical content. No new section, target, source work, import or supplier. Metadata retains `core = true`.
- Library declarations reopened at the pins: 0; this citation repair changes no Lean statement or library claim.
- Filed text: none found.

Overlap check: the previous scope comparison of RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencilsPartIV, TwistedBundlesAndHermitianPencilsPartV and TwistedBundlesAndHermitianPencils stands; this repair adds no object or ownership claim. Part II's opening was reread: boards, cochains, uniform bounds and the vacuum come from this roadmap. The six shared supplier ids remain covered by the description's rule that the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 2 passages compared with 1 source, OAI26lib, sharing only the necessary file and declaration identifiers. Largest locator share remains OAI26lib, in all 28 section Locator paragraphs as recorded previously. No layer was added, removed or reordered; the previous contents comparison stands.

Research link: Layers 4–7 are the uniform estimates behind the rank gap that OpenAI's 2026 preprint on the Tate conjecture for divisors uses (OAI26TCD Lemmas 5.3–5.5, read); the bridge of §2.7 connects the cochain model to Lieblich's twisted sheaves (Compos. Math. 144 (2008)). Rests on the README and both sources.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by…”). Boards, the cochain model, the threshold and regular alphabets are carried by github.com/openai/math (declarations read), which meets the published, personal and importance tests. Field: algebraic geometry. The bridge's twisted modules rest on Lieblich, Compos. Math. 144 (2008), venue verified on the publisher's record. No cited author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the head conflicts with its merge branch, so no merged fingerprint report is available; the record's kinds were not judged.
- OAI26lib's EvalLift.lean was read as source text at its cited commit, not compiled.

## Source issues

- none

## For the human reviewers

- none
