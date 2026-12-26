# Review of FiniteStratifications (pull request #7637 at ecd7b81)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — The published-mathematics test remains uncertain for the general connected-partition stratifications of §1.1 and their quotient/refinement theory. Their source is DD21, Appendix B. Dorn’s [book page](https://cxdorn.github.io/fct-book/) calls the AMS edition published in 2026; Douglas’s [book page](https://christopherleedouglas.com/books/framed-combinatorial-topology/) calls it forthcoming. Searches for the title on the AMS domain and for an ISBN found no publisher record. The refereed background verified below does not establish this central notion at the stated generality.

The field is topology. DD21 (Dorn–Douglas, arXiv:2112.14700v1, 2021) supplies the connected-partition notion (Definitions B.8–B.10), classifying stratifications and entrance comparisons (Lemma B.80, Corollary B.81). Its claimed AMS venue remains unresolved. Lur17HA supplies exit simplices and conical comparisons; [Lurie’s page](https://www.math.ias.edu/~lurie/) identifies the September 2017 online book, without a publication venue.

Björner’s regular-cell background is published in [European Journal of Combinatorics 5 (1984), 7–16](https://doi.org/10.1016/S0195-6698(84)80012-8). Treumann’s related exit-path theory serves constructible stacks and perverse sheaves: [Compositio Mathematica 145 (2009), 1504–1532](https://www.cambridge.org/core/journals/compositio-mathematica/listing?pageNum=80), verified on the publisher’s page. Its topological stratifications have manifold strata; DD21 Definition B.8 requires connected subspaces instead. Thus the research connection is established, but this broader central notion’s refereed provenance was not verified.

The cited authors are Dorn, Douglas, Lurie and Björner; no attribution to PR author `kim-em` or author-owned formalisation was found. The lowest rung directly extends the pinned `TauCeti.FiniteStratification` and `TauCeti.IsStratification`, so library contact is close. Maintainer decision 1 covers two specified Lean developments, neither used here, and does not settle the publication question.

## For the human reviewers

- Does this roadmap belong in the project given the unresolved publication status of DD21 and the unverified refereed provenance of its general connected-partition notion, despite the established exit-path research connection?
