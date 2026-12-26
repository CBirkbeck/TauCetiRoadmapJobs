# Review of BlockNormEnclosures (pull request #8072 at 50e5297)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — The published-mathematics and personal-mathematics tests fail: the operator-norm enclosure and seven-rational acceptance theorem cite only Richard J. Reyes’s access-restricted WCT development, owned by PR author rickyjreyes. No refereed venue was verified for this source, and searches for the author with block/operator norms and for wct-pde/BlockEnclosure identified no refereed source for these headlines. Maintainer decision 1 covers two named developments, neither WCT.

The field is mathematics: real inner-product-space operator estimates and rational enclosure soundness, without physical hypotheses. The sole source for all three layers and the certificate notion is Reyes’s [wct-pde, formal/D4Certificates/BlockEnclosure.lean](https://github.com/rickyjreyes/wct-pde/blob/36b03a753811f1cc080b6e8c59c523438e2ac5cf/formal/D4Certificates/BlockEnclosure.lean). Its cited URL returned HTTP 404 through the sources service; no journal or academic publisher could be verified. TauCetiRoadmap/BlockNormEnclosures/README.md, line 49, attributes it to Reyes; the PR description identifies Reyes as @rickyjreyes, matching the repository owner and PR author.

For importance and fit, the README names operator theory and validated enclosures, and the description names downstream WCT research, but no refereed source was identified establishing use of this certificate headline. The starting point is close to formalised mathematics: the pinned Mathlib supplies norm_add_sq_real (Mathlib/Analysis/InnerProductSpace/Basic.lean, line 410) and ContinuousLinearMap.opNorm_le_bound (Mathlib/Analysis/Normed/Operator/Basic.lean, line 196).

Decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments,” names openai/math and AndrewVSutherland/alpoge-anon-claude. The submitted source is neither, and no evidence establishes coverage by that decision.

## For the human reviewers

- Does this roadmap belong in the project despite its sole cited source being the contributor’s access-restricted WCT development and no verified refereed source for the certificate headline?
