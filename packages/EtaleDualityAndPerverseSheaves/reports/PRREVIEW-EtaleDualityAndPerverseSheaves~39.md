# Review of EtaleDualityAndPerverseSheaves (pull request #6792 at c2eca98)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — The published-mathematics test is unresolved for the new §7.6 target `Lef(g, X) = Lef(g, X^T)` for a torus commuting with a finite-order automorphism. `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/README.md`, lines 7814–7816, calls it “this roadmap's own formulation” and supplies a proof rather than a source stating it. The cited neighboring results and targeted literature searches did not establish that statement's published provenance. This flags the addition, not the established subject of the roadmap.

The field is algebraic geometry and geometric representation theory. The added conventional Lefschetz results have published sources: Deligne–Lusztig, *Annals of Mathematics* 103 (1976), verified on [Deligne's publication page](https://publications.ias.edu/deligne/paper/372); Serre, Bourbaki exposé 487 (1977), verified in the Numdam scan; Illusie–Zheng, *IMRN* 2013(1), verified in [publisher metadata](https://academic.oup.com/imrn/article-abstract/2013/1/1/693076). Dudas–Michel is author-hosted lecture notes (2015). The repaired Weil/perverse material cites Boyarchenko, *American Journal of Mathematics* 135 (2013), verified in the [journal issue](https://www.jstor.org/stable/i23516566), and Fujiwara, ASPM 36 (2002), whose venue was not independently reopened successfully.

Deligne–Lusztig Proposition 6.4 and Corollary 6.5, printed p. 136, and Dudas–Michel Propositions 13.8–13.10 state connected-group triviality, affine-fibre comparison and the finite-order Jordan formula; none states the commuting-torus target. Searches for that target found no refereed statement. This does not establish originality. None of these source authors matches Jin-Cheng Guu (`jcguu95`); the target itself is presented as the roadmap's formulation. Maintainers' decision 1 concerns two unrelated formal developments and does not cover it.

The additions serve Deligne–Lusztig character theory (Serre §2). Their foundations meet pinned scheme, sheaf-cohomology and generic-flatness APIs; constructible compact-support operations remain roadmap prerequisites.

## For the human reviewers

- Does the new commuting-torus Lefschetz target in §7.6 belong in this revision despite its unresolved published provenance and its presentation as the roadmap's own formulation?
