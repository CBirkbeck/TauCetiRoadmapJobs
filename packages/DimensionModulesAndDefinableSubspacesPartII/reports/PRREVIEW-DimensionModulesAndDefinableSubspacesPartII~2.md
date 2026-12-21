# Review of DimensionModulesAndDefinableSubspacesPartII (pull request #7646 at 754ae5c)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — published mathematics and importance/fit remain unestablished for the general calculus and log-volume realisation. LSABC26 is an unrefereed GitHub development (2026), the sole cited work. Decision 1 covers the Alpöge–Anonymous–Claude development, but its inspected measured systems have least/greatest objects and its tagged functionals are nonnegative; this roadmap imposes neither restriction. I could not establish that the decision covers this broader theory, and found no refereed source for it.

Field: algebra, hence mathematics. The extension, completion, generator, subquotient and realisation headline families (§§9.2, 10.2/10.5, 11.1, 12.3/12.4, 13.4/13.5) cite LSABC26 or give their own extensions. Its [README](https://github.com/lsernau/abc-lean/blob/6b1a33c1a32933e35fb9584b09ac00f74f4eea16/README.md), opening and “Limits”, identifies a machine-written research artifact; no journal or academic publisher is identified. Owner/simplifier Luke Sernau and credited authors Alpöge et al., with Claude, do not match CBirkbeck.

Decision 1 was assessed by mathematics, not vocabulary. In the release's project 11, `SubmoduleSystems/MeasuredSystems/SystemsOfSubmodules.lean`, `SubmoduleSystem` and its `BoundedOrder` instance require endpoints; `GaussianModelRealization/TaggedFunctionalRealization/TagPreorder.lean`, `PreorderMatrixColTagData`, assigns nonnegative values to rational matrices and vanishes on zero matrices. LSABC26's `RankModule/LogVolume.lean`, `LogVolume`, instead admits real values over arbitrary commutative rings. These inspected declarations do not establish coverage of the broader targets; the decision cannot be extended on uncertain correspondence.

Fit: LSABC26's `RankModule/LogVolume.lean` introduction links realisation to its Gaussian model; the roadmap names LogVolumesOfLabelledMatricesAndTheirModels as consumer. Searches for submodule calculi and Sernau's premodule/log-volume theory found no refereed source. The lowest rung uses native Mathlib matrices and ring structures (`Suggested.lean`, lines 3–6, 74–87), with the preceding calculus roadmap supplying its abstraction.

## For the human reviewers

- Does this broader calculus and log-volume theory belong in the project under decision 1, despite the unestablished correspondence with the named development, or require a separate scope decision?
