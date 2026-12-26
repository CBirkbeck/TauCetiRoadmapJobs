# Review of DoubleCategoricalQuantification (pull request #3577 at b212ee3)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — The published-mathematics test is unresolved: the principal local-closure, distributivity and first-order-fibration targets, and the central FOML structure, are carried by Michael Lambert’s [2026 arXiv preprint](https://arxiv.org/abs/2608.00913v2), with no refereed publication found. Searches by title and “FOML double olog” found no independent refereed treatment of that structure. Published foundations establish the surrounding subject, but do not settle the preprint exception for these new structures. The rule flagging an unpublished main source therefore requires a maintainer’s decision.

The field is categorical logic: the targets are mathematical structure and interpretation theorems. La26, Theorems 11.2 and 13.2, Definition 14.1 and Corollary 14.2, carries the principal targets and defines FOML double ologs; its arXiv record lists no journal venue.

Published foundations include Lambert’s La22 (double categories of relations; TAC 38, 2022, as recorded in La26’s bibliography; publisher page inaccessible), Lambert–Patterson’s [LP](https://cgi.cse.unsw.edu.au/~eptcs/Published/ACT2024/Proceedings.pdf) (double ologs; EPTCS 429, 2025, pp. 174–189, verified in the proceedings), and [Jacobs](https://shop.elsevier.com/books/categorical-logic-and-type-theory/jacobs/978-0-444-50170-7) (fibrational logic; Elsevier, 1999, publisher verified). LP’s introduction supplies the research connection to categorical database semantics.

No cited author name matches `joshsmith`; no personal manuscript or code repository owned by that account is cited. The relation model meets pinned Mathlib directly at `Set.kernImage` and `GaloisConnection`; the abstract lowest rung still requires the five supplier roadmaps named in the introduction.

Maintainers’ decision 1 covers the OpenAI mathematics and Alpöge–Anonymous–Claude developments only. Neither carries these targets, so that decision does not cover this publication question.

## For the human reviewers

- Does this roadmap belong in the project despite its principal targets and FOML structure depending on La26’s unpublished development, given the published foundations and research connection above?
