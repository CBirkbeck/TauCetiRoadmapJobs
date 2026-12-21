# Review of SeifertFiberedSpaces (pull request #7165 at 98bfd79)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — The published-mathematics test is unresolved for a central notion. `TauCetiRoadmap/SeifertFiberedSpaces/README.md` §5.5, lines 924–964, replaces Calegari–Freedman–Walker’s primitive boundary classes by unscaled boundary classes and introduces a double-cover definition for nonorientable bases. These changes underpin the headline gluing-number theorem (lines 42–45). The cited source defines a different invariant; no refereed source for these modifications was found. This is a new roadmap, not a repair of a roadmap on main.

The field is geometric topology. Published headline sources are Scott, *Bull. London Math. Soc.* 15 (1983), and Scott, *J. London Math. Soc.* (2) 17 (1978), verified on [Oxford’s](https://academic.oup.com/blms/article-abstract/15/5/401/268718) and [Wiley’s](https://londmathsoc.onlinelibrary.wiley.com/doi/10.1112/jlms/s2-17.3.555) records; Waldhausen, *Topology* 6 (1967), verified on [Elsevier’s record](https://www.sciencedirect.com/science/article/pii/0040938367900080); and Calegari–Freedman–Walker, *JAMS* 23 (2010), verified in the authors’ [arXiv record](https://arxiv.org/abs/0802.3208). None of these authors matches kim-em (Kim Morrison); no personal manuscript or external code repository is cited as their source.

CFW §6.4, printed pp. 64–65, uses primitive fractions of boundary classes; it does not give the replacement or double-cover construction. Searches for “Calegari gluing number correction” and “gluing number orientation double cover” found no refereed treatment. The question concerns these modifications, not the established Seifert theory. Maintainers’ decision 1 concerns two specified Lean developments, neither of which carries this construction.

The research connection is CFW’s positivity theorem, Theorem A. The lowest rung directly extends pinned `TauCeti.IsCompactConnectedSurface`, `TauCeti.IsBranchedCover` and `TauCeti.IsSeifertFibration`; library contact and mathematical fit are present.

## For the human reviewers

- Does this roadmap belong in the project with §5.5’s modified gluing invariant and its headline properties, for which the cited published construction differs and no refereed treatment was found?
