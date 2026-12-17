# Review of EntropyProfilesAndGaussianModels (pull request #7099 at 578e744)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — The published-mathematics test fails. The four headline targets (the Gram formula, associativity along a chain, the box inequality, the Gaussian chain law) and the central notions (column systems, prime-defect axioms, closed classes, the chain law) have a single source, AAC26: a GitHub Lean repository that the README's References call machine-written and unrefereed, and that cites no paper or preprint. A search for these notions found no refereed source, so the importance-and-fit test also finds no refereed theory that uses them.

- *Field.* Mathematics (partitions of a product of finite sets, Shannon entropy, filtrations of continuous rank lattices, Gaussian quadrant probabilities): passes.
- *Sources.* The References list only AAC26: repository AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd (Apache-2.0), an edition by A. V. Sutherland of Lean files attributed to L. Alpöge, an anonymous collaborator and Claude, released with the abc and Vojta announcement of 7 December 2026. The repository page names no journal, paper or arXiv preprint. Standard facts used in Checks (the quantile isometry of the 2-Wasserstein space, Sheppard's formula) carry no headline.
- *Personal mathematics.* The authors and owners named (Alpöge, an anonymous collaborator, Claude, Sutherland) do not include the pull request's author, CBirkbeck.
- *Importance and fit.* The targets serve AAC26's own framework (project folder 11-abc-roth-subspace-class-groups) for its announced, unrefereed proofs. The open supplier roadmaps ContinuousRankLatticesAndFiltrations, its Part II and RealisationOfMatrixRankFunctionals rest on AAC26 as well (49, 35 and 40 citations). The lowest rung, Layer 1 (partitions as Mathlib setoids on ∏ Fin s(n)), is one step above Mathlib.

## For the human reviewers

- Does a roadmap whose headline targets rest only on AAC26, an unrefereed, machine-written Lean repository (README, References), belong in the project? The same question applies to its open suppliers, ContinuousRankLatticesAndFiltrations, its Part II and RealisationOfMatrixRankFunctionals.
