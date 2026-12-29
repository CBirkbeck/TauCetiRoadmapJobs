# Review of LinearizedCollisionOperatorsAndLinearTransport (pull request #10046 at 7467ae2)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — The published-mathematics test remains unresolved for the headline Boltzmann–Landau comparison with sharp factor `1/(8(d − 1))`. `TauCetiRoadmap/LinearizedCollisionOperatorsAndLinearTransport/README.md`, lines 190–204 and 225–227, supplies a derivation and sharpness argument without a source locator. Searches for the comparison and its sharp constant found no refereed source stating this general result. The related theorems inspected do not establish its publication status. Maintainers’ decision 1 concerns two unrelated Lean developments and does not cover this uncertainty.

The targets concern spectral and variational analysis of collision operators: mathematical kinetic theory. Sources and venues verified through publisher pages or arXiv publication metadata are [Baranger–Mouhot, *Revista Matemática Iberoamericana* 21 (2005)](https://ems.press/journals/rmi/articles/4933); [Mouhot, *Communications in Partial Differential Equations* 31 (2006)](https://www.tandfonline.com/doi/full/10.1080/03605300600635004); [Lerner–Morimoto–Pravda-Starov–Xu, *Kinetic and Related Models* 6 (2013)](https://www.aimsciences.org/article/doi/10.3934/krm.2013.6.625); [Bobylev, De Gruyter (2020)](https://www.degruyterbrill.com/serial/bobkieq-b/html); [Lifshitz–Pitaevskii, *Physical Kinetics*, Pergamon (1981)](https://www.sciencedirect.com/book/monograph/9780080570495/physical-kinetics); and [Mouhot–Strain, *Journal de Mathématiques Pures et Appliquées* 87 (2007)](https://arxiv.org/abs/math/0607495).

Baranger–Mouhot, Theorems 1.1–1.2, compare each form with its Maxwell counterpart; Lerner et al., Theorem 2.3, compares a Maxwell Boltzmann operator with a fractional Landau power. Neither is the proposed general sharp comparison. These works establish the connection to kinetic spectral and coercivity theory.

None of these authors matches `bjbraams`. The cited [lean-plasma repository](https://github.com/bjbraams/lean-plasma) does: README lines 561–563 presents it as prior formalization, not a source for coercivity. This ownership match alone is no scope failure; the comparison’s provenance remains unresolved.

The lowest rung meets existing Mathlib `Lp` and Gaussian Fourier analysis and Tau Ceti `HasWeakFDerivOn` and `closedFormOperator`; collision-specific forms and harmonic decompositions remain intervening work.

## For the human reviewers

- Does this roadmap belong in the project with the sharp comparison of §1.3 as a headline, when its published provenance has not been established, or is a published source needed before detailed review?
