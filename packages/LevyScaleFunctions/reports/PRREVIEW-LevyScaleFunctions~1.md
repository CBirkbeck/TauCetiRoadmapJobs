# Review of LevyScaleFunctions (pull request #10357 at 5968a17)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — The published-mathematics test is unresolved for the logarithmic exit law in §3.3, a headline in the Summary. It asserts `W(t) − log t → γ` and `log(t) D(t,u) → log(1/u)` for `ψ(s) = ∫₁² s^a da`. The References call this an application worked out here; no refereed locator is supplied, and targeted literature searches did not identify one. The standard scale-function theory has established academic sources, but that does not settle this additional headline.

The field is probability: Lévy fluctuation and potential theory. Publisher pages verify [Kyprianou, Springer, second edition, 2014](https://link.springer.com/book/10.1007/978-3-642-37632-0); [Kuznetsov–Kyprianou–Rivero, Springer, Lecture Notes in Mathematics 2061, 2012](https://link.springer.com/chapter/10.1007/978-3-642-31407-0_2); and [Bingham–Goldie–Teugels, Cambridge University Press, 1987](https://www.cambridge.org/core/books/abs/regular-variation/contents/92ABC242FEBEDE566EA28EA26351D63B). These supply the cited scale-function and Tauberian background. KKR's arXiv:1104.1280v1, Definition 1.1, Theorem 1.2 and §1.2 connect scale functions to boundary crossing and optimal stopping, establishing research fit.

None of those authors matches `igor-kortchemski`. The cited `igor-kortchemski/random-trees-lean` repository does; its cited role is the stable example, not §3.3. The other repository is `google-deepmind/formal-papers`. The personal-mathematics concern is the separately developed headline: `TauCetiRoadmap/LevyScaleFunctions/README.md`, lines 354–355 and 479. Searches combining scale functions, logarithmic exits, stable mixtures and de Haan theory found no refereed statement of that law; this is uncertainty, not a claim of novelty.

Library contact is immediate: pinned `TauCeti.Cadlag` and `TauCeti.IsLevyProcess` already provide paths and process laws. Maintainers' decision 1 concerns two different formal developments and does not cover this headline.

## For the human reviewers

- Does this roadmap belong in the project with §3.3's mixed-stable logarithmic exit law as a headline developed here, without an identified refereed source stating it?
