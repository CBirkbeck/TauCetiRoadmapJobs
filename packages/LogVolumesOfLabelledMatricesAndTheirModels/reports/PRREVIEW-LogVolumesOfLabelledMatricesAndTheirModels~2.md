# Review of LogVolumesOfLabelledMatricesAndTheirModels (pull request #7653 at fe3a7a7)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test remains unmet for convex log volumes with rotation invariance and convexity in coefficients and shifts. Their source is LSABC26, the unrefereed lsernau/abc-lean repository. No refereed source was found. Decision 1 covers notions carried by the OpenAI or Alpöge–Anonymous–Claude developments; I could not establish that either carries this notion. The corresponding Alpöge–Anonymous–Claude column-functional axioms differ, so the rewriting's attribution alone does not establish coverage.

Field: mathematics—counting probability, convexity and algebraic number theory. LSABC26 is the sole cited source for the central notions and headline results, with some comparisons supplied by the roadmap. Its [README](https://github.com/lsernau/abc-lean/blob/6b1a33c1a32933e35fb9584b09ac00f74f4eea16/README.md) identifies a research artifact, not a journal or academic publication: Luke Sernau and Claude rewrote proofs credited to Alpöge et al. None of those names or repository owners matches CBirkbeck. Searches for “convex log volume” and “log volumes” with “labelled matrices” found no refereed source.

The scope distinction is mathematical, not merely a repository name. LSABC26, `src/New/Model/Gaussian/LogVolume/Basic.lean`, `ConvexLogVolume` and `ConvexLogVolume.raise`, supplies the roadmap's object and raising theorem. At AAC commit 91ea0fd, `PartitionPathsAndColumnAxioms.lean` in `P/Framework/GaussianModelRealization/PartitionPaths` instead defines integer-matrix column functionals: `ColumnFunctionalAxioms.raise` assumes raising, while `GaussianFunctionalAxioms.convex` concerns shifts alone. This does not establish decision 1's coverage of README §6.1 and its rotation symmetries; no corresponding OpenAI source was identified.

Fit: LSABC26 places these objects in its Gaussian-model route to abc and related arithmetic statements; no refereed source for this particular interface was found. The lowest rung is close to pinned Mathlib's finite products, `Measure.infinitePi`, `uniformOn` and `IndepFun`.

## For the human reviewers

- Does this roadmap belong in the project despite relying on Sernau's unrefereed convex-log-volume interface, whose coverage by decision 1 could not be established from the named developments?
