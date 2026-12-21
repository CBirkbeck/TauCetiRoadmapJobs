# Review of NormalizedLinksAndModelFunctions (pull request #4796 at 10a993b)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — Published mathematics at the stated generality is uncertain. TauCetiRoadmap/NormalizedLinksAndModelFunctions/README.md §§4.1–4.2 make density for arbitrary Noetherian schemes a headline. BFJ08 Proposition 1.15 treats a smooth closed point over an algebraically closed characteristic-zero field; BJ Theorem 2.2 treats projective varieties over an algebraically closed field. The roadmap supplies generalizations, but I found no refereed statement of those headlines at its generality. The maintainers’ decision 1 covers two named Lean developments, neither cited here, and does not settle this question.

The field is algebraic geometry. Settings: BFJ08 before §1; BJ conventions and §2. Searches for Noetherian flag-ideal density found no broader source.

Publication evidence: [BJ](https://afst.centre-mersenne.org/articles/10.5802/afst.1705/), Toulouse 31 (2022); [BFJ08](https://ems.press/content/serial-article-files/41040), Publ. RIMS 44 (2008); Th, manuscripta 123 (2007), printed header; [Fa](https://arxiv.org/abs/1412.4676), Transactions AMS 370 (2018); [BBT](https://arxiv.org/abs/1201.4227), Advances 234 (2013); [dF](https://www.numdam.org/articles/10.1016/j.crma.2014.06.010/), Transactions AMS 371 (2019), bibliography; [JM](https://www.numdam.org/articles/10.5802/aif.2746/), AIF 62 (2012); [BdFFU](https://www.cambridge.org/core/books/abs/recent-advances-in-algebraic-geometry/valuation-spaces-and-multiplier-ideals-on-singular-varieties/713DAEEC71125946189A5934201E4F26), Cambridge (2015); [BFJ16](https://archive.numdam.org/articles/10.5802/afst.1775/), JAG 25 (2016), bibliography; MN, Algebraic Geometry 2 (2015), publisher PDF; ACP, ENS 48 (2015), printed cover; HS, Cambridge, title page; EGA1, IHÉS 4 (1960), printed cover. ZS2 remains uncertified.

No credited source author matches Birkbeck; no cited research repository belongs to CBirkbeck. BJ’s introduction connects these constructions to pluripotential theory and K-stability. The lowest rung uses pinned Mathlib’s `MulRingSeminorm`, `Scheme` and `Scheme.IdealSheafData`; library contact is direct.

## For the human reviewers

- Does this roadmap belong in scope with its density theorems for arbitrary Noetherian schemes, extending the settings stated by BFJ08 and BJ, or must that generality first be supported by a refereed source?
