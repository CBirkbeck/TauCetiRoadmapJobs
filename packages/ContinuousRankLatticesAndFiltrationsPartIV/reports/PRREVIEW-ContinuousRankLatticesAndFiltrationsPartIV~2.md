# Review of ContinuousRankLatticesAndFiltrationsPartIV (pull request #7652 at ab9806e)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — published-mathematics coverage remains unestablished for the headline sorting and monotone-convergence theorems for arbitrary shift lattices (§§2.2, 3.2). Their source notes explicitly identify these generalisations as this roadmap's own. LSABC26 supplies filtration versions; Cornut supplies finite-length comparisons. Decision 1 covers notions and results carried by two specified developments, but I could not verify these generalised headlines in either. Its coverage therefore remains doubtful, which requires a maintainer's scope decision.

Field: lattice theory and analysis, hence mathematics. LSABC26 is Sernau's unrefereed GitHub development: `RealFiltration/Metric.lean` states filtration sorting, convergence and the square-defect identity; `Sum.lean` constructs the meet of joins. Cor18 is Cornut, *Confluentes Mathematici* 10(2) (2018), 3–49, verified on [Numdam](https://numdam.org/articles/10.5802/cml.49/); §2.2 assumes finite length, and §2.2.4 supplies the Boolean-filtration comparison.

Decision 1 weighed independently: the [Alpöge–Anonymous–Claude development](https://github.com/AndrewVSutherland/alpoge-anon-claude) contains `ShiftLattice`, `L2Point` and `L2Filtration`. At 91ea0fd, `CAT0Geometry/SubmoduleEqTop.lean`, `distBound_131`, gives the three-point inequality with a common comparison point; `InstCompleteSpaceSub.lean` gives completeness. Neither states the four-variable sorting or bounded-monotone convergence headline. Searching 776 cached source files established no matching statement; this is not an exhaustive absence claim. Decision 1 does not automatically cover every extension in Sernau's rewrite.

Named authors/owners Sernau, Alpöge, Sutherland and Cornut do not match CBirkbeck; §§2.2 and 3.2 nevertheless attribute their generalisations to this roadmap. Fit: Cor18 connects finite-length filtrations to Harder–Narasimhan theory; README's proposed broader consumer is Gaussian-model/Witt vanishing. No refereed source for those generalised headlines emerged from the source checks or terminology searches. The lowest rung uses formalised lattices and Lebesgue integration.

## For the human reviewers

- Does this roadmap belong in the project despite the unestablished coverage of its arbitrary-shift-lattice headlines by refereed literature or decision 1? The source notes in `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIV/README.md`, lines 184 and 266, identify those extensions as its own.
