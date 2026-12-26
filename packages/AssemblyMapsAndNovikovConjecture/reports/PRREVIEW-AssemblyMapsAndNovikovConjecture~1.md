# Review of AssemblyMapsAndNovikovConjecture (pull request #8319 at abb9c63)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — The published-mathematics and personal-mathematics tests fail. The assembly isomorphism, vanishing theorem, Hermitian transfer and all-groups Novikov theorem are attributed to [Qiyuan Gu’s Hexagon manuscript](https://hexagonmath.org/2612.04025v3) and [FireflySentinel’s formalization](https://github.com/FireflySentinel/novikov-conjecture), owned by the pull request author. Title-and-author searches found no refereed publication of these results. [Hexagon’s policy](https://hexagonmath.org/about) describes moderated dissemination, not certification of mathematical correctness. The recorded exception does not establish coverage of these headline results.

The field is geometric topology, algebraic L-theory and operator algebras. Published background includes Ranicki, *Algebraic L-theory and topological manifolds* ([author’s bibliography](https://webhomes.maths.ed.ac.uk/~v1ranick/books/index.htm): Cambridge University Press, 1992); Land–Nikolaus–Schlichting ([publisher](https://londmathsoc.onlinelibrary.wiley.com/doi/abs/10.1112/plms.12564): *Proc. Lond. Math. Soc.* 127, 2023); and Meyer–Nest ([publisher](https://www.sciencedirect.com/science/article/pii/S0040938305000649): *Topology* 45, 2006). These establish the surrounding L-theory and Kasparov-theory setting, not publication of Gu’s four claims.

Importance and fit are supported by Lück–Reich’s assembly-conjecture survey in the [*Handbook of K-Theory*](https://link.springer.com/referencework/10.1007/978-3-540-27855-9), Springer, 2005. The lowest rung connects to pinned Mathlib `StarRing` and `CStarAlgebra`, and Tau Ceti `CStarAction` and `classifyingSpace`; substantial L-theory remains planned.

`TauCetiRoadmap/AssemblyMapsAndNovikovConjecture/README.md`, lines 1229–1233, assigns the new route to Gu. The cited repository’s owner exactly matches `FireflySentinel`; its README assigns all four headlines to its own Theorems 1.1–1.4. OpenAI is a separate cited owner. Maintainers’ decision 1 covers statements carried by `openai/math` or `AndrewVSutherland/alpoge-anon-claude`. Adapting OpenAI modules does not establish that either development carries these four results. That decision therefore does not resolve the scope failure.

## For the human reviewers

- Does this roadmap belong in the project despite its four headline results resting on Gu’s unrefereed manuscript and the pull request author’s formalization, outside the established coverage of decision 1?
