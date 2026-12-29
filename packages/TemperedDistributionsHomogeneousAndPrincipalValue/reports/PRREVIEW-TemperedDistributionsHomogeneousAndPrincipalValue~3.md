# Review of TemperedDistributionsHomogeneousAndPrincipalValue (pull request #9997 at 6a94900)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — Published support for the added §2.4 targets is not established. Its weighted-density convolution estimates and integration-by-parts theorem have no literature locator; the proof is labelled “proved here” (README lines 339–375). The cited special cases belong to the contributor’s own `bjbraams/lean-plasma` (lines 1221–1227). Focused searches found no refereed statement of these targets. This triggers the published-mathematics and personal-mathematics tests for additions, although the surrounding subject is classical analysis.

The additions concern mathematical distribution theory, with no physical constants or models in their statements. The new sections cite [Grafakos, *Classical Fourier Analysis*](https://link.springer.com/book/10.1007/978-1-4939-1194-3) (Springer, 2014), [Hörmander, *The Analysis of Linear Partial Differential Operators I*](https://link.springer.com/book/10.1007/978-3-642-61497-2) (Springer; publisher verifies the 2003 edition, while the README cites 1983), and [Gilbarg–Trudinger, *Elliptic Partial Differential Equations of Second Order*](https://link.springer.com/book/10.1007/978-3-642-61798-0) (Springer, 2001). Publisher pages establish these venues and their Fourier-analysis, singular-integral and elliptic-PDE setting; the cited theorem texts were unavailable through the sources service.

In `TauCetiRoadmap/TemperedDistributionsHomogeneousAndPrincipalValue/README.md`, §2.4 instead supplies its own derivation from library integration theorems. Its provenance links [lean-plasma](https://github.com/bjbraams/lean-plasma), owned by PR author `bjbraams`; the existing lean-SFIT and lean-DLMF links have the same owner. None of the textbook authors matches that contributor. Searches for weighted convolution with polynomial weights and integration by parts supplied no published locator for §2.4’s stated hypotheses.

The lowest rung meets existing Mathlib tempered distributions, Fubini and integration by parts directly. Kinetic collision integrals are the stated use (lines 962–963). Maintainer decision 1 covers two named formal developments, neither lean-plasma nor these targets.

## For the human reviewers

- Does this revision belong in the project with §2.4’s contributor-derived weighted-density targets, whose published provenance remains unestablished, alongside the textbook distribution theory of §§2.5–2.8?
