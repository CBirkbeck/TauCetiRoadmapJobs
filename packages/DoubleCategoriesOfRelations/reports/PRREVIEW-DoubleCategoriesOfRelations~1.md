# Review of DoubleCategoriesOfRelations (pull request #3575 at 701491c)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — Published-mathematics and personal-mathematics tests are unresolved for the contributor-origin extension in §3.5: `TauCetiRoadmap/DoubleCategoriesOfRelations/README.md`, line 818, explicitly identifies its hom-category equivalence theorem as the roadmap’s own and absent from every source. Section 5.3, line 1018, similarly claims an original converse. No refereed source for these additions was identified. The published categorical background does not establish their provenance; the brief requires a maintainer’s decision when this is doubtful.

The field is category theory and categorical logic. Verified venues: Lambert [La22], [Theory and Applications of Categories 38 (2022)](https://tac.mta.ca/tac/volumes/38/33/38-33abs.html); Hoshino–Nasu [HN], [Applied Categorical Structures 33, article 11 (2025)](https://link.springer.com/article/10.1007/s10485-025-09799-y); Lambert–Patterson [LP], EPTCS 429 (2025), verified in its published header; Carboni–Walters [CW], [Journal of Pure and Applied Algebra 49 (1987)](https://www.sciencedirect.com/science/article/pii/0022404987901216); Freyd–Scedrov [FS], [North-Holland, 1990](https://shop.elsevier.com/books/categories-allegories/freyd/978-0-444-70368-2); Grandis–Paré [GP99], [Cahiers de Topologie et Géométrie Différentielle Catégoriques 40 (1999)](https://archive.numdam.org/item/CTGDC_1999__40_3_162_0/). Aleiferi [Al] is a Dalhousie thesis (2018); Lambert [La26] is an arXiv preprint (2026), using notions established in La22 and LP.

None of these named authors matches `joshsmith`; no external code repository is cited. The concern is the explicitly original additions. Searches for the regular-functor equivalence and the cached La22/HN texts supplied no refereed locator for §3.5’s extension.

Fit is established for the surrounding theory: La22 develops relational representation, and LP applies it to categorical database semantics. The lowest rung connects through equipment foundations to pinned Mathlib’s `Regular` and `Subobject`. Maintainers’ decision 1 concerns two specified Lean developments; neither carries the additions identified here.

## For the human reviewers

- Does this roadmap belong in the project with the explicitly original hom-category theorem of §3.5 and converse of §5.3, despite the unresolved published-mathematics and personal-mathematics tests?
