# Review of OrthogonalConjugacyClasses (pull request #10617 at fb62941)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — Published and personal mathematics remain unresolved for the commuting-pair headline: the joint centralizer has dimension at least ⌊dim V/2⌋, with equality exactly when commutative. `TauCetiRoadmap/OrthogonalConjugacyClasses/README.md`, lines 214–222, gives no literature citation; line 514 identifies the author's own formalisation as provenance. Targeted searches for orthogonal joint centralizers and commuting semisimple pairs found no refereed source for the complete statement over arbitrary fields of characteristic different from two. This does not question the established classification subject.

The field is algebra and representation theory. Publication venues for the cited classification and form theory were verified: [Springer–Steinberg](https://link.springer.com/book/10.1007/BFb0081541), Springer LNM 131 (1970); [Scharlau](https://link.springer.com/book/10.1007/978-3-642-69971-9), Springer (1985); [Jantzen](https://link.springer.com/chapter/10.1007/978-0-8176-8192-0_1), Birkhäuser PM 228 (2004); [Collingwood–McGovern](https://www.routledge.com/Nilpotent-Orbits-in-Semisimple-Lie-Algebras/Collingwood-McGovern/p/book/9780203745809), Van Nostrand Reinhold (1993), also identified in Jantzen's bibliography; [Waldspurger 2001](https://numdam.org/item/AST_2001__269__1_0/), Astérisque 269, SMF; and [Waldspurger 2010](https://www.cambridge.org/core/journals/compositio-mathematica/article/une-formule-integrale-reliee-a-la-conjecture-locale-de-grossprasad/B3CA108D71F4BD87E97409167BE63D04), Compositio Mathematica 146. These authors do not match SamPease.

The matching repository owner is SamPease: [GSpinGGP/GGP/JointRankDescent.lean](https://github.com/SamPease/GSpinGGP/blob/main/GSpinGGP/GGP/JointRankDescent.lean) credits Samantha Pease and states the characteristic-zero joint-centralizer result. Its publication status is a code repository; no refereed source for the full §2.6 headline was located. Maintainers' decision 1 covers only openai/math and alpoge-anon-claude, not this repository.

Importance and library fit have evidence: Waldspurger 2010 §7.1 uses rational regular nilpotent classes in the local Gross–Prasad programme. The lowest rung directly extends existing quadratic forms and operators: pinned `Mathlib/Algebra/Lie/SkewAdjoint.lean:61` defines the Lie algebra, and `TauCeti/LinearAlgebra/QuadraticForm/OrthogonalGroup/Basic.lean:135` defines the orthogonal group.

## For the human reviewers

- Does this roadmap belong with §2.6 as a headline, given that its identified provenance is the contributor's own formalisation and a refereed source for its full generality has not been established?
