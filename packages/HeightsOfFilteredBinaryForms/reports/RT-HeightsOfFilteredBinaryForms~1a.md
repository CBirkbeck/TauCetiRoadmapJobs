<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39350#issuecomment-7864570206 -->
Red team round 1 pass a (claude) of 2672457

Verdict: accepted

**Source independence:** 14 passages compared with 1 source (definitions of 2.1, 2.2, 2.4, 2.5, 2.6, 4.1, 5.1, 6.2, 6.3, 7.2, the Frobenius datum, the hypotheses of 7.1, 8.3 and 6.6), none shared: the source is Lean code without prose and only formulas coincide; largest share AAC26, 43 of 43 locator groups; contents compared with AAC26 (a folder of files with machine-made names, cited across layers): independent.

**Research link:** the roadmap states the binary-form part of the Alpöge–Anonymous–Claude Lean development (2026, readable edition by A. V. Sutherland; project 11-abc-roth-subspace-class-groups), whose later estimates at integer points use these sections and degree bounds; this rests on the README (References, Downstream consumers) and on the source files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): AAC26, a GitHub repository at commit 91ea0fd, unrefereed, carries every headline (files read), meeting the tests of published mathematics, personal mathematics and importance. Field: number theory. No cited author is the pull request's author. Lowest rung: Tau Ceti's binary forms and Hermite interpolation.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and one format note, none blocking. Both files were read in full (README 1366 lines, `Suggested.lean` 1675 lines). Every Check and worked example was recomputed, every cross-roadmap citation was opened at the supplier's current text, every restated supplier definition was compared with the supplier's companion file, every library name was opened at the pins, and the source files behind the locators were fetched and read where the statement is a headline. No stated result, Check, route or Lean statement was found false, unowned or at a different generality from the README.

## C01 — The reason given for not stating 8.2 and 8.3(A) at a nontrivial change of integral structure is narrower than the text says

The module docstring of `packages/HeightsOfFilteredBinaryForms/Suggested.lean` (lines 40–47) and the *Formal statements* bullet of the README (line 55) say that the changed degree deg_ν(S) cannot be stated because the local heights "have no carrier" at the pins or in the suppliers' companion files. A reader concludes that nothing about ν is carried anywhere. That is not so: the companion file of ArakelovDegreesOnArithmeticGaussianGeometriesPartII, at its open head, carries a change of integral structure as a finite set of primes `supp` with points `n ℓ` (hypotheses `IsSquareIntegrableLattice` and `latticeLogIndex … = 0`), defines D_ν as `changedFiltrationHeight` through `placePairing` (a `limUnder`), and states its own ν-headline with them (`…IsArakelovDegree.neg_changedFiltrationHeight_le`). What is absent, as I confirmed by searching the four companion files (LatticeSystemsWithRealScalingAndPlaces, ArithmeticGaussianGeometriesPartII, ArakelovDegreesOnArithmeticGaussianGeometries and its Part II), is only a declaration of the local height h(S, n) of a subspace of several coordinates. Its defining bracket, B_φ(S, n) = φ·lr(S) − rel(scale_(−φ) S, n^ι) with h = lim_(φ→∞) B_φ (LatticeSystemsWithRealScalingAndPlaces §13.1(a)), is written with `closedLocalRank`, `rel` and `scale`, which this file already restates.

The smallest change: say exactly that, in both places ("the companion file of ArakelovDegreesOnArithmeticGaussianGeometriesPartII carries ν and D_ν; no file defines the local height of a subspace of several coordinates, whose definition is a limit whose existence is LatticeSystemsWithRealScalingAndPlaces §13.1(a)"). Alternatively the author may judge that a `limUnder` definition of h in the style of the supplier's `placePairing` is simple enough, and then state 8.2 and 8.3(A) for general ν with `changedFiltrationHeight` restated; I could not elaborate such a statement here, so this is offered, not required. The headline as the README's summary names it (the trivial change) is stated.

## C02 — The Sources bullet says which terms and identifiers are the source's, and the list is incomplete

The *Sources* bullet (README line 54) attributes five terms to AAC26 and says that none of its machine-made identifiers is used. Two more of the roadmap's terms are the source's: "generated sections" (`Data.generatedSections`, AAC26 line 34) and the hull (`saturatedHullFamily`, AAC26 line 36; `saturatedHull` in SF/SaturatedHull.lean). And three declaration names of `Suggested.lean` end as the source's do: `PointData.generatedSections` (line 1172) has the binders and the body of AAC26 line 34 up to the name of the multiplication matrix; `PointData.sections` (line 1163) is the subspace of AAC26 lines 32–33, written as a preimage where the source writes an image; and `PointData.saturatedFiltration` (line 1193) is `saturatedFiltration` of SF/SaturatedHull.lean with the level index of AAC26 line 39. A reader who takes the bullet literally expects no such coincidence.

The smallest change: add "generated sections" and "hull" to the terms that are the source's, and say, as ContinuousRankLatticesAndFiltrations does in its own Sources bullet, that none of the source's machine-made theorem names is used and which readable declaration names coincide. Whether the coincidence matters for a licence is for the human reviewers (below).

## C03 — The library agreement in the Check of 1.4 names lemmas for the unrestricted jet map, not for polynomials of bounded degree

The Check "Agreement with the library" of 1.4 (README line 164) says that 1.4, for W = K and finite nodes, is the surjectivity of the Hasse jet map on the polynomials of degree below e + Q with kernel the multiples of ∏(x − a_v)^(q_v) there, and identifies this with Tau Ceti `Polynomial.hasseJet_surjective` and `Polynomial.ker_hasseJet_of_pairwise_isUnit_sub`. Opened at the pin (`TauCeti/LinearAlgebra/HermiteInterpolation.lean`), these two are about the jet map on all of K[X]: surjectivity from K[X], and the kernel as an ideal. Surjectivity already from degree below e + Q is the stronger half of 1.4 and comes from `Polynomial.hermiteJetEquiv` (degree below Q) in the same file, which the README names in its scope section but not in this Check.

The smallest change: in the Check, name `Polynomial.hermiteJetEquiv` for the surjectivity in bounded degree and keep `Polynomial.ker_hasseJet_of_pairwise_isUnit_sub` for the kernel.

## N01 — The needs line of 6.8 omits 6.2 and 6.5

The route of 6.8(b) uses Φ_E(const S) = Σ_v ⟨1_S, z_v⟩, which is the definition of 6.5(b) with 6.2(c); the needs line of 6.8 lists 5.4, 5.6, 6.3, 6.4, 6.6, 6.7. Both sections are earlier, so no order changes; add them to the line and to the Dependencies paragraph of Layer 6.

## Dependency and section checks

The direction check on the package README against the merge order reports `depcheck: 50 roadmaps, 177 edges, 0 problem(s)`: no UPWARD and no CYCLE line. HeightsOfFilteredBinaryForms stands in the merge order directly after ArakelovDegreesOnArithmeticGaussianGeometriesPartII, its last supplier.

The check of the needs of the sections reports 112 lines, all of the one form `UNRESOLVED: … <Roadmap> §<id>: no roadmap has that name`, for six suppliers that are open pull requests earlier in the merge order and are not in the tree of main it reads: ContinuousRankLatticesAndFiltrations (84), ContinuousRankLatticesAndFiltrationsPartII (14), ArakelovDegreesOnArithmeticGaussianGeometriesPartII (7), ArithmeticGaussianGeometriesPartII (4), ArakelovDegreesOnArithmeticGaussianGeometries (2), EntropyProfilesAndGaussianModels (1). There is no `CYCLE`, `HELD`, `NO-NEEDS` or `UNSECTIONED` line, and the citations of CATZeroSpaces, which is on main, resolve. I do not read these lines as a defect of the README: each of the 112 citations was opened at the supplier's open head and is a row of the table below. They will resolve when the suppliers reach main.

## Supplier citations

Every item of every needs line that cites another roadmap. "Found" means the section exists under that id at the supplier's current text (CATZeroSpaces on main; the others at the heads of their open pull requests); "states" means I read the item the note names and it covers the use.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, tA and t⁻¹B 1-Lipschitz |
| 1.1 | ContinuousRankLatticesAndFiltrations, Conventions | yes | yes | the matrix action, tA and t⁻¹B |
| 1.2 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | products, powers, direct sums are distinguished |
| 1.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, tA and t⁻¹B 1-Lipschitz |
| 1.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, tA and t⁻¹B 1-Lipschitz |
| 1.4 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | products, powers, direct sums are distinguished |
| 1.4 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, tA and t⁻¹B 1-Lipschitz |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | products, powers, direct sums are distinguished |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms commute with images and preimages |
| 2.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) directed joins and ranks, (d) distributive laws |
| 2.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, tA and t⁻¹B 1-Lipschitz |
| 2.2 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Sub(ι) continuous rank lattice; images commute with joins |
| 2.2 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving morphisms commute with arbitrary joins and meets |
| 2.3 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) directed joins and ranks, (d) distributive laws |
| 2.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, tA and t⁻¹B 1-Lipschitz |
| 2.3 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Sub(ι) continuous rank lattice; images commute with joins |
| 2.3 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving morphisms commute with arbitrary joins and meets |
| 2.4 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) directed joins and ranks, (d) distributive laws |
| 2.4 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, tA and t⁻¹B 1-Lipschitz |
| 2.4 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Sub(ι) continuous rank lattice; images commute with joins |
| 2.5 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | products, powers, direct sums are distinguished |
| 2.5 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, tA and t⁻¹B 1-Lipschitz |
| 2.6 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | L² filtrations, conditions (1)–(6); left-continuity Check |
| 2.6 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | const_c, 1_S, shift_c, finite-step filtrations |
| 2.6 | ContinuousRankLatticesAndFiltrations §4.2 | yes | yes | joint rank measure, existence and uniqueness |
| 3.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) directed joins and ranks, (d) distributive laws |
| 3.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, tA and t⁻¹B 1-Lipschitz |
| 3.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, tA and t⁻¹B 1-Lipschitz |
| 4.1 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | L² filtrations, conditions (1)–(6); left-continuity Check |
| 4.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | submodule systems |
| 4.3 | ContinuousRankLatticesAndFiltrations §4.3 | yes | yes | m(x), M(x, y), marginals |
| 4.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, tA and t⁻¹B 1-Lipschitz |
| 4.4 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | L² filtrations, conditions (1)–(6); left-continuity Check |
| 4.4 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, tA and t⁻¹B 1-Lipschitz |
| 4.5 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, tA and t⁻¹B 1-Lipschitz |
| 4.6 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | const_c, 1_S, shift_c, finite-step filtrations |
| 4.6 | ContinuousRankLatticesAndFiltrations §3.4 | yes | yes | images under monotone rank-controlled maps (first case: val-preserving) |
| 4.6 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms commute with images and preimages |
| 4.6 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | generated families, closed under ∩, +, images, preimages |
| 4.6 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving morphisms commute with arbitrary joins and meets |
| 4.6 | ContinuousRankLatticesAndFiltrations §12.4 | yes | yes | (a) lax morphisms with the two inclusions; Check of the two-step chain |
| 5.4 | ContinuousRankLatticesAndFiltrations §4.2 | yes | yes | joint rank measure, existence and uniqueness |
| 5.4 | ContinuousRankLatticesAndFiltrations §4.3 | yes | yes | m(x), M(x, y), marginals |
| 5.4 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | d, d² = ∫(s−t)² dν, M(x,x) = ∫a² dμ |
| 5.5 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | const_c, 1_S, shift_c, finite-step filtrations |
| 5.7 | ContinuousRankLatticesAndFiltrations §3.4 | yes | yes | images under monotone rank-controlled maps (first case: val-preserving) |
| 5.7 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | generated families, closed under ∩, +, images, preimages |
| 5.7 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving morphisms commute with arbitrary joins and meets |
| 5.7 | ContinuousRankLatticesAndFiltrations §12.4 | yes | yes | (a) lax morphisms with the two inclusions; Check of the two-step chain |
| 6.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) directed joins and ranks, (d) distributive laws |
| 6.1 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | L² filtrations, conditions (1)–(6); left-continuity Check |
| 6.1 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | const_c, 1_S, shift_c, finite-step filtrations |
| 6.1 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | (a) composition law; (b) shift, dilation, truncation, discretisation with the formula used |
| 6.1 | ContinuousRankLatticesAndFiltrations §4.2 | yes | yes | joint rank measure, existence and uniqueness |
| 6.1 | ContinuousRankLatticesAndFiltrations §4.3 | yes | yes | m(x), M(x, y), marginals |
| 6.1 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | d, d² = ∫(s−t)² dν, M(x,x) = ∫a² dμ |
| 6.1 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | (a) x ∗ const_c = shift_c(x); (b) m(x ∗ y) = m(x) + m(y) |
| 6.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | products, powers, direct sums are distinguished |
| 6.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, tA and t⁻¹B 1-Lipschitz |
| 6.1 | ContinuousRankLatticesAndFiltrationsPartII §1.1 | yes | yes | p_t; (d) distance-preserving 1-Lipschitz maps preserve p_t |
| 6.1 | ContinuousRankLatticesAndFiltrationsPartII §4.2 | yes | yes | (a), (b) superadditivity, (d) laws, (f) criterion |
| 6.1 | ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes | yes | cone theorem: ⊞ = ∗, ⟨x, y⟩ = M(x, y) |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) directed joins and ranks, (d) distributive laws |
| 6.2 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | (a) composition law; (b) shift, dilation, truncation, discretisation with the formula used |
| 6.2 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | (b) layer cake; (d) monotonicity and x ≤ y, m(y) ≤ m(x) ⇒ x = y |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, tA and t⁻¹B 1-Lipschitz |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII §4.1 | yes | yes | pairing; (d) Lipschitz and geodesically concave |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes | yes | cone theorem: ⊞ = ∗, ⟨x, y⟩ = M(x, y) |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII §8.1 | yes | yes | (a) functional calculus, (d) discretisation estimate, (e) truncations converge |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | (c), (d) rank-preserving morphisms preserve joint measures |
| 6.3 | ContinuousRankLatticesAndFiltrations §4.3 | yes | yes | m(x), M(x, y), marginals |
| 6.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | d, d² = ∫(s−t)² dν, M(x,x) = ∫a² dμ |
| 6.3 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | (b) layer cake; (d) monotonicity and x ≤ y, m(y) ≤ m(x) ⇒ x = y |
| 6.4 | CATZeroSpaces §1.3 | yes | yes | on main; Reshetnyak inequality in the form quoted |
| 6.4 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | (a) x ∗ const_c = shift_c(x); (b) m(x ∗ y) = m(x) + m(y) |
| 6.4 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | (b) layer cake; (d) monotonicity and x ≤ y, m(y) ≤ m(x) ⇒ x = y |
| 6.4 | ContinuousRankLatticesAndFiltrationsPartII §4.1 | yes | yes | pairing; (d) Lipschitz and geodesically concave |
| 6.4 | ContinuousRankLatticesAndFiltrationsPartII §4.2 | yes | yes | (a), (b) superadditivity, (d) laws, (f) criterion |
| 6.4 | ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes | yes | cone theorem: ⊞ = ∗, ⟨x, y⟩ = M(x, y) |
| 6.5 | ContinuousRankLatticesAndFiltrations §1.2 | yes | yes | (c) joint Lipschitz inequality, comparable case |
| 6.5 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | products, powers, direct sums are distinguished |
| 6.5 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, tA and t⁻¹B 1-Lipschitz |
| 6.6 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | (b) layer cake; (d) monotonicity and x ≤ y, m(y) ≤ m(x) ⇒ x = y |
| 6.6 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, tA and t⁻¹B 1-Lipschitz |
| 6.7 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | (b) layer cake; (d) monotonicity and x ≤ y, m(y) ≤ m(x) ⇒ x = y |
| 6.8 | ContinuousRankLatticesAndFiltrations §7.1 | yes | yes | formula of ∗; Check 1_ℓ₁ ∗ 1_ℓ₂ = const_1 |
| 6.8 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | (a) x ∗ const_c = shift_c(x); (b) m(x ∗ y) = m(x) + m(y) |
| 6.8 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | (b) layer cake; (d) monotonicity and x ≤ y, m(y) ≤ m(x) ⇒ x = y |
| 7.1 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | (a) composition law; (b) shift, dilation, truncation, discretisation with the formula used |
| 7.1 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | (b) layer cake; (d) monotonicity and x ≤ y, m(y) ≤ m(x) ⇒ x = y |
| 7.2 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | (a) composition law; (b) shift, dilation, truncation, discretisation with the formula used |
| 7.2 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Sub(ι) continuous rank lattice; images commute with joins |
| 7.2 | ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes | yes | cone theorem: ⊞ = ∗, ⟨x, y⟩ = M(x, y) |
| 7.2 | ContinuousRankLatticesAndFiltrationsPartII §8.1 | yes | yes | (a) functional calculus, (d) discretisation estimate, (e) truncations converge |
| 7.3 | ContinuousRankLatticesAndFiltrations §6.2 | yes | yes | completeness |
| 7.3 | ContinuousRankLatticesAndFiltrationsPartII §8.1 | yes | yes | (a) functional calculus, (d) discretisation estimate, (e) truncations converge |
| 7.4 | ContinuousRankLatticesAndFiltrations §5.2 | yes | yes | levelwise L¹ bound |
| 7.4 | ContinuousRankLatticesAndFiltrations §6.3 | yes | yes | (a) the levelwise order is closed |
| 7.4 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving morphisms commute with arbitrary joins and meets |
| 7.4 | ContinuousRankLatticesAndFiltrationsPartII §4.1 | yes | yes | pairing; (d) Lipschitz and geodesically concave |
| 8.1 | ArithmeticGaussianGeometriesPartII §4.1 | yes | yes | (N1)–(N5), (a), (b), (c), (e) |
| 8.1 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A1)–(A21), ldef_ℓ, residue data over F̄_P |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | (D1)–(D8); (D1), (D2) used |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometries, Conventions | yes | yes | step family and its closure |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.1 | yes | yes | D(y); (a) D ≥ 0, D(const_c) = 0; (f) |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3 | yes | yes | ν, deg_ν, D_ν; (b), (c), (d) |
| 8.1 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | coordinate alphabets |
| 8.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | (D1)–(D8); (D1), (D2) used |
| 8.2 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3 | yes | yes | ν, deg_ν, D_ν; (b), (c), (d) |
| 8.2 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §4.1 | yes | yes | the preimage inequality with N ≥ 1, s disjoint from supp ν; Check Λ = W^κ |
| 8.3 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.1 | yes | yes | D(y); (a) D ≥ 0, D(const_c) = 0; (f) |
| 8.3 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3 | yes | yes | ν, deg_ν, D_ν; (b), (c), (d) |
| 8.4 | ArithmeticGaussianGeometriesPartII §4.1 | yes | yes | (N1)–(N5), (a), (b), (c), (e) |
| 8.4 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A1)–(A21), ldef_ℓ, residue data over F̄_P |
| 8.4 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §4.2 | yes | yes | rank jump ≤ ldef_P(E, X) |

The supplier contracts for Mathlib and Tau Ceti were checked at the pins: all 15 Mathlib names stand in the files the README gives, and all 9 Tau Ceti names in theirs. `Polynomial.homogSubst_eq_sum` at the pin confirms the convention of `formSubst`: column j is (γ₀₀x + γ₀₁)^j·(γ₁₀x + γ₁₁)^(e−1−j), and `Polynomial.homogSubst_mul_matrix` is the right action of the Check of 1.1. ArithmeticInterpolationDeterminants §§1.1, 1.2 and SymmetricPolynomialsAndBinaryForms Layer 5, cited in a Check and in the scope, exist on main.

Section 6.1 (product filtrations) is the one statement the package makes on a supplier's subject. The supplier, ContinuousRankLatticesAndFiltrationsPartII, is still a pull request, so the statement is rightly a section of this roadmap with the sentence saying where it belongs (README lines 789 and 1258), and the package's record of additions says the same. A search of main and of the open roadmaps for product filtrations of Sub(q), saturated families of forms, hull families, jet pairings and stacked jet maps found no other owner. The package changes nothing outside its folder.

## Declarations of Suggested.lean

The file has no `variable` or `include` line: every declaration carries its own binders, so no hypothesis can be lost. Of its 118 declarations, 71 restate supplier definitions (lines 96–1016: `relRank` … `filtrationPairing`). Each of the 71 was compared mechanically, whitespace aside, with the declaration of the same name in the suppliers' companion files at their open heads; all 71 are identical to the supplier's (the last supplier in the chain for each: `filtrationPairing` in ContinuousRankLatticesAndFiltrationsPartII; `firstMoment`, `IsFinitelyStepGenerated`, `IsOnGrid`, `filtrationTrunc`, `filtrationDisc`, `filtrationHeight` in ArakelovDegreesOnArithmeticGaussianGeometriesPartII; `imageDefect`, `totalImageDefect`, `IsArakelovDegree` in ArakelovDegreesOnArithmeticGaussianGeometries; the other 61 in ArithmeticGaussianGeometriesPartII and upstream). All are used, directly or through `IsArithmeticGaussianGeometry`, by a headline. The 47 declarations of the roadmap's own:

| declaration | README | context (instances, hypotheses) | compared with the README |
|---|---|---|---|
| `formMul` | 1.1 | `CommRing K`; u ∈ K[X], e, e′ | entry u_(i−j) for j ≤ i; X·(f₀, f₁) = (0, f₀, f₁), Y·(f₀, f₁) = (f₀, f₁, 0) with u = 1: agrees |
| `formSubst` | 1.1 | `CommRing K` | column j = coefficients of (γ₀₀x + γ₀₁)^j(γ₁₀x + γ₁₁)^(e−1−j); e = 2, γ = [[1,1],[0,1]] gives (f₀ + f₁, f₁): agrees |
| `formEval` | 1.1 | `CommRing K` | p₀^i·p₁^(e−1−i), i < e so no truncated subtraction: agrees |
| `jetMatrix` | 1.2 | `CommRing K` | first q rows of `formSubst γ e`, zero rows from e on (c_j = 0 for j ≥ e): agrees |
| `stackedJetMatrix` | 1.4 | `CommRing K`, any index type | agrees |
| `range_stackedJetMatrix_eq_top_and_ker_eq` | 1.4 | `Field K`, any K-module W, `Fintype ι`, det ≠ 0, first rows non-proportional | two points 0, ∞, q = (1,1), e = 1: map f ↦ (f₀, f₂), kernel K·x = range of `formMul x 1 3`: agrees; W wider than the README (no system needed), true |
| `IsSaturatedFamily` | 2.1 | `Field K`, D | α ≠ 0 ∨ β ≠ 0, preimage under multiplication by αx + β: agrees |
| `familyRank`, `familyDegree` | 2.2 | real suprema | agree; junk value only where unbounded, excluded by `bddAbove_degree` |
| `fibre` | 2.2 | `𝔏 ≃o DistOneCoord D` | supremum in 𝔏 of the elements whose subspace is some ev_p(𝔟(e)): the join of 2.2 |
| `IsSaturatedFiltration` | 2.6 | D, rel | seven clauses of 2.6 (finite degree as boundedness): agrees |
| `integratedDegree`, `fibreFiltration` | 2.6 | | agree |
| `PointData`, `PointData.IsValid` | 4.1 | `Field K`, `CompleteLattice 𝔏` | det ≠ 0, rows, antitone, grid (1, R_v): with antitone, "⊥ above R" is y_(R+1) = ⊥: agrees |
| `PointData.sections` | 4.1 | | ⨅_v preimage of ∏_(j<e) (z_v)_(R_v−j) under f ↦ f∘g_v⁻¹; empty index gives ⊤ = Form_e (4.1(b)): agrees |
| `PointData.generatedSections` | 4.5 | used for e ≤ e′ | monomials x^i, i ≤ e′ − e: agrees |
| `PointData.hull` | 5.1 | `Fintype ι` | ẽ = min(e, 2ΣR + 1); degree 0 is `Fin 0 → W`, so H_e(0) = 0: agrees |
| `PointData.saturatedFiltration` | 5.4 | | n(a) = (ΣR − ⌈a⌉ + 1).toNat: agrees |
| `PointData.rank_sections_add` | 4.3(b) | finite-mass, valid data | one point, z = 1_S, R = 1, e = 0: rank S(2) = rank S + mass = m(z) + R·mass: agrees |
| `familyJetPairing` | 6.2 | | supremum over degrees of rank(jet ∩ ∏ z_(R−i)) − R·rank 𝔟, as 2.3(f) allows: agrees |
| `jetPairing` | 6.4(a) | | integer form, [a < 0]: agrees |
| `PointData.totalJetPairing` | 6.5(c) | | agrees |
| `PointData.totalJetPairing_sub_integratedDegree_le` | 6.7(a) | `Infinite K`, finite-mass, valid E, saturated filtration c, p ≠ 0 | agrees |
| `PointData.totalJetPairing_sub_integratedDegree_saturatedFiltration` | 6.7(c), 5.4(a) | same | agrees |
| `PointData.filtrationDist_saturatedFiltration_le` | 6.8(a) | E′.mat = E.mat, radii free | agrees |
| `PointData.fibreFiltration_saturatedFiltration_eq_supConv` | 6.8(c) | index `Fin 2` | agrees |
| `stdMatrix`, `stdPoint` | Layer 7 | | zeros a and ∞, determinant 1: agree |
| `frobeniusApprox` | 7.2 | `ExpChar K p`, `PerfectRing K p` | points φ^(−f)v, filtrations disc_(1,0)(trunc_(f·p^f)(p^f·z_v)), radii f·p^f, fibre at φ^(−f)s, dilation p^(−f): agrees |
| `exists_tendsto_frobeniusApprox` | 7.3(1) | `Infinite K`, p prime, `CharP`, perfect, z_v L² for v ∈ N | agrees |
| `filtrationDist_le_of_tendsto_frobeniusApprox` | 7.3(4) | limits given as L² filtrations | agrees |
| `sum_filtrationPairing_le_of_tendsto_frobeniusApprox` | 7.4(5) | u L² | agrees |
| `tendsto_frobeniusApprox_singleton_and_pair` | 7.4(8) | a ≠ b, z_a, z_b L² | agrees |
| `IntegralData`, `.IsValid`, `.toPointData`, `.height` | 8.1 | index in `Type` | det = 1, rows, fsg, grid; H = 0 on the empty index: agree |
| `IntegralData.jetMap`, `.jetLevels`, `.jetDefect` | 4.1, 8.1, 8.2 | | adjugate for the inverse; [co_e | −1] on W^e ⊕ Λ_E as in the supplier's §4.1: agree |
| `reducedFiltration`, `IntegralData.reduce` | 8.1 | | agree |
| `IntegralData.master_le_deg_sections` | 8.2(c) | `Nonempty ι`, 1 ≤ e, any finite s | error terms 2ΣR·(e − 1)·log(2H) and 3λ(e + 4ΣR): agrees |
| `IntegralData.neg_ninety_le_deg_sections` | 8.3(A), trivial ν | 2ΣR ≤ e | empty index, e ≥ 1: H = 0, `Real.log 0 = 0`, both sides 0: true as typed |
| `IntegralData.neg_ninety_le_deg_sections_of_le` | 8.3(B) | 1 ≤ ΣR, 1 ≤ e ≤ 2ΣR + 1 | agrees |
| `IntegralData.rank_reduce_sections_sub_le` | 8.4 | P divides no minor; the degree hypothesis gives (D1), so `jetDefect` is finite | agrees |

Headline theorems of the README's summary against the file: interpolation and the rank of sections (2 of 2 stated); the slope inequality, its equality case, the distance bound and two points (4 of 4); Frobenius limits: convergence, Lipschitz bound, superadditivity, values at one and two points (4 of 4); the lower bound for sections, the constant-90 forms, the bound for image defects and the rank jump (4 statements). Not stated: 8.2 and 8.3(A) at a nontrivial ν, named in the docstring (C01). No declaration is padding: none restates a definition, mirrors a Check, treats a boundary case or follows from one library lemma.

## The adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, multiplication, substitution, evaluation | e = 2, γ = [[1,1],[0,1]] | X·(f₀,f₁) = (0,f₀,f₁); f∘γ = (f₀+f₁, f₁); ev_p(f∘γ) = (f₀+f₁)p₂ + f₁p₁ = ev_(γp)(f) | true | none |
| 1.1 order of composition | f = X, γ, δ = [[1,0],[1,1]] | (f∘γ)∘δ = 2X + Y = f∘(γδ), γδ = [[2,1],[1,1]]; f∘(δγ) = X + Y | true | none |
| Conventions, local coefficients | g = [[1,−a],[0,1]], f = X², e = 3 | P_g = (a, 1), λ′(P_g) = det g; X² = λ² + 2aλY + a²Y²: (a², 2a, 1) | true | none |
| 1.2(c) and its Check | X₀ = K, X_j = 0, e = 2, g = 1, g′ = [[1,0],[1,1]] | K·Y against K·(X + Y) | Check separates | none |
| 1.2(d) Check | l = λ_g, X₀ = 0 | λ_g·1 ∈ LC(2), 1 ∉ LC(1) | true | none |
| 1.3(a) Check | a = (1,1)ᵀ, J = (1 −1), b = (1 0), s = (0,−1)ᵀ | ba = 1, Js = 1, Ja = 0, ab + sJ = [[1,0],[1,0]] + [[0,0],[−1,1]] = 1 | true | none |
| 1.3(b) | p = 0 | ev₀ = 0 on Form_(e+1), e ≥ 1, while l₀·Form_e = 0 | hypothesis needed, stated | none |
| 1.4 | k = 0; k = 1; points 0, ∞; equal points | kernel Form_e; X^q·Form_e; J(f) = (f₀, (−1)^(e+1)f_(e+1)), kernel XY·Form_e; J(f) = (f₀, f₀) not onto | true, hypothesis needed | none |
| 2.1 Checks | l_p·Form; (X² + Y²)·Form over ℝ and ℂ | closed, not saturated; saturated over ℝ, not over ℂ | true | none |
| 2.2, tautological line | mass 2 | rank 𝔟(e) = e − 1, increments 0, 1, 1, …; rank 1; degree sup(e − (e − 1)) = 1; fibre K·p | true | none |
| 2.2, (X² + Y²)·Form over ℝ | | rank 𝔟(e) = e − 2, rank 1, degree 2, fibre ℝ at every real point | true | none |
| 2.2 finite degree at mass 1 | 0 ≠ u ∈ 𝔟(d) | rank 𝔟(e) ≥ e − d + 1, e − rank ≤ d − 1 | true | none |
| 2.3(a), (b), (d) | tautological line at 0, q = 2, m = 1 | jets₂ = {((0,u₀),(u₀,u₁))}, rank 2 = 2·1; jets₁ = K·(0,1); meet with 0 × W = 0 × K·(0,1), rank 1 | true | none |
| 2.4 Checks | sat(l_p·Form); taut + const(K·(1,0)) | const W; sum = {h² divisible by Y}, not saturated, saturation const W; meet const 0 | true | none |
| 2.5, e_r and (d) | q = 2, e = 4, 5, characteristic 2 | e_r = (2,2), (3,2); ranks 1 + 1 = 2, 2 + 1 = 3; e − rank = 2 = 2·degree | true | none |
| 2.5(c) | F(X^q, Y^q) alone in degree q(m − 1) + 1 | e₀ = m, s₀ = 0, evaluates to ev_((p₁^q, p₂^q))(F) | true without additivity, as stated | none |
| 2.6 Checks | const(1_S); a ↦ const W (a < 0), const 0 (a ≥ 0) | fibre 1_S; fibres not left-continuous at 0 | true, clause needed | none |
| 3.1(b) Check | F₂, h = XY(X + Y), 𝔞(e) = Form_e × h·Form_(e−3) | rank 2e − 3 > e for e ≥ 4, fibres of rank ≤ 1; (a) reads 5 ≤ 3 + 2 | true, infinite K needed | none |
| 3.2(a), (b), (c) | taut and const(K·(1,0)); two constants; taut with itself | 2 + 0 = 1 + 1; 0 + 0 + [∞ ∈ T] ≤ 1; constants 0 ≤ 0; 1 + 1 + 0 ≤ 1 + 1 | true | none |
| Conventions, integer steps and m(y) | 1_S, R = 1; const_(1/2) | m = rank W + rank S − mass = rank S; y_(1/2) = W ≠ y_1 = 0 | true | none |
| 4.1 Checks | z_v = 0; z_v = const_(c_v) | conditions c_j = 0 for j < R_v; order of vanishing R_v − c_v ∈ [0, 2R_v] | true | none |
| 4.3(b) | one point; trivial filtrations | Σ_(−R<i≤R) rank z_i + e·mass; (e + ΣR)·mass | true | none |
| 4.4 | one point; trivial; single jumps | spec_p(a) = z_(R−n(a)+1) = z_⌈a⌉; ev = W iff n > ΣR iff a ≤ 0; const_(Σc_v) | true | none |
| 4.5(d) and Check | z = 1_S, R = 1; z = 0, R = 1 | S(1) = S, S(2) = S × W, G(1,2) = S × S, rank 2·rank S = rank S(1) + ρ₁; G(2, 2 + j) = λ·Form_(j+1), rank (j + 1)·mass | true | none |
| 4.6(a) | (g, 0, 0) and (g, const_1, 1) | levels (const_1)_(1−j) = W for all j | true | none |
| 5.1, 5.2 | k = 0; one point; trivial | H₀ = const 0, H_e = const W; const z_(R−e+1); const 0 for e ≤ ΣR, const W after | true | none |
| 5.3 | one point | rank ρ_e, degree 0 ≤ e·ρ_e − rank S(e); fibre_P(H_e) = z_(R−e+1) ≠ ev_P(S(e)) = z_R | true | none |
| 5.4(d) | trivial; z = 1_S, R = 1; two lines at 0, ∞ | 2·mass·ΣR(ΣR + 1)/2; 2(2·rank S + mass) = rank S + 3·rank S + 2·mass; 2·12 = 2 + 5·2 + 6·2 | true | none |
| 5.7(c) Check | lax map of V ⊇ ℓ ⊇ 0 | ranks 0, 2, 4, 6 give norm² 2; ranks 1, 2, 4, 6 give 26 − 22 = 4 | true | none |
| 6.1 | Π_q 0 against 0^q; Π_q const₀, Π_q const₁ | m = mass·q(q − 1)/2 against 0; d² = q·mass; criterion: ⟨w, ∏x⟩ + ⟨w, ∏y⟩ = ‖w‖² | true | none |
| 6.2 one-step identity | x integer steps within ρ, n ≥ 2ρ | Σ_(−ρ<i≤ρ) rank(S ∩ x_i) − ρ·rank S + (n − ρ)·rank S on both sides | true | none |
| 6.2(b) levels of Π_q z | R ≤ n ≤ q − R | 0^(n−R) × ∏ z_(R−j) × W^(q−n−R); integrand rank(jets₂R ∩ Λ) − R·rank 𝔟 | true | none |
| 6.2 Checks and (f) | taut, z = 1_L; z = 2·1_L; z with all jumps in (a, a + 1] | j = 1 or 0 = rank(K·(0,1) ∩ L); 3 − 2 = 1 < 2; w_θ = 1_(z_(1−θ)), equality | true | none |
| 6.2(e) Check | const_c; disc_(1,θ)(0) | ∫⌊c + θ⌋ dθ = c; const_(θ−1), average −rank 𝔟/2 ≠ 0 | true | none |
| 6.4(d) | Reshetnyak with x₁ = w′, x₂ = w, x₃ = x, x₄ = x′ | gives ⟨w,x⟩ − ⟨w′,x⟩ − ⟨w,x′⟩ + ⟨w′,x′⟩ ≤ d(w,w′)·d(x,x′) | true | none |
| 6.5(b) | taut, one point, z = 1_L | rank e − 2 or e − 1 against (e − 1); Φ = −1 or 0 = j − 1 | true | none |
| 6.6(a) at H_e | one point | Φ(const z_(R−e+1)) = rank S(e) + (R − e)·ρ_e | true | none |
| 6.7 | one point; tautological filtration | ‖z‖² on both sides; T = δ − 1 ≤ rank(K·p ∩ L), ≤ 0 | true | none |
| 6.8 Checks | two lines, third line; one point | 0 + 0 < 1; 1 + 0 ≤ 1; equality | true | none |
| 7.1 levels, index and Check | q·z; n′(a) ≤ q·n(a/q); q = 2, γ = [[1,1],[0,1]] | (q·z)_(qR−j) = z_(R−⌊j/q⌋); pull₂(𝔟)(3) = {wXY}, translate {w(XY + Y²)}; closed family: both {h₁ ∈ A₀, h₂ ∈ A₁, h₀ + h₂ ∈ A₀} | true | none |
| 7.2, 7.3 Checks | const_(1/2), one point; q = 1 | disc_(1,0) gives const₀ at distance mass^(1/2)/2; lab_f gives const_(p^(−f)⌊p^f/2⌋) → const_(1/2) | true | none |
| 7.4, 7.5 | two lines; N ⊆ P¹(F_p) | ‖const₁‖² = 2 ≤ 4; p^e·z₀ ⊞ p^e·z_∞ = p^e·(z₀ ⊞ z_∞) | true | none |
| 8.1 | points 0, P; four points at P = 2; m = [[1,−1],[0,1]], e = 3 | minor −P; P¹(F₂) has 3 points; rows (1,1,1), (0,1,2), (0,0,1), largest 2 ≤ 4 | true | none |
| 8.2 error | e = 1, ΣR = 1; full levels | 0 + 3λ(5) = 15·log 10; card κ·log N + 3λ(card ι + 2·card κ) with card κ = 2ΣR | true | none |
| 8.3 constant | μ = 1, 2; e = 3, ΣR = H = 1 | log 14 ≈ 2.64 ≤ 4·log 2 ≈ 2.77; log 28 ≈ 3.33 ≤ 8·log 4; 4·log 2 + 21·log 14 ≈ 58.2 < 62.4; 6μ²·log 2H + 84μ²·log 2μ ≤ 90μ²·log(2Hμ) | true | none |
| 8.3(A), (B) boundary | ΣR = 0; k = 0; e = 0 | S(e) = W^e, 0 ≥ −90e²·log(2He); H = 0, log 0 = 0, 0 ≥ 0; source states (B) with e = 0 allowed | true | none |
| 8.4 | one point; trivial filtrations | equal ranks, jump 0 | true | none |

Wrong models tried on the definitions: substitution as a left action (the Check of 1.1 excludes it); evaluation at the point without its representative (1.1 Check); proportional versus equal first rows (1.2(c) with its Check); saturation tested on K̄-rational linear forms (2.1 Check); fibre computed from sections at a point of the data (5.3 Check); rounding without the shift in 6.2(e) (its Check); the geometric-versus-arithmetic direction of the Frobenius twist (7.1 one-point Check: point a for E′ and a^q for E).

## Verified sound

- Read: 118 declarations of `Suggested.lean` and all 42 numbered sections of the README, every line.
- Checks recomputed: all of them (98 bullets under 42 Checks headings); none false, none vacuous on the object it tests.
- Supplier citations: 115 rows above (113 section citations of 7 roadmaps and 2 Conventions), all found, all state what is used. Prose citations in routes (LatticeSystemsWithRealScalingAndPlaces §§13.3 and 13.5; ContinuousRankLatticesAndFiltrations §12.4, Checks; §7.1, Checks; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §4.1, Checks) were opened as well.
- Library declarations: 24 names at the pins (15 of Mathlib, 9 of Tau Ceti), with their files.
- Restated supplier definitions: 71 of 71 identical to the suppliers' companion files.
- Source locators: the README has 43 locator groups, all into AAC26, naming 34 files. All 34 files exist at commit 91ea0fd. The content was read against the README's claim in 13 of them: SF/Data.lean (data, sections, generated sections, hull, level index, Φ_E, T_E), SF/GradedFamily.lean and SF/SaturatedFamily.lean (2.1, 2.2, 2.4, 2.5 definitions), SF/SaturatedFiltration.lean (2.6, Π_q z, j_g, J_g, gp, gd), SF/Frobenius.lean (matrices, standard matrices, Frobenius data), SF/ValueEqZero.lean (5.4(d), 5.7(c), 6.5(b), 6.6, 6.8), LC/PowIdentity.lean, LC/ExpandCondition.lean and LC/ValuationBound.lean (7.1 and the excluded lower bound), PLC/OneCoordSub.lean and PLC/AppRangeCondition.lean (7.2, 7.3, 7.4(10)), FH/GeneralTypeAdjoin.lean and FH/LogDegCondition.lean (8.2, 8.3(A), (B) with the constant 90 and their hypotheses, 8.4). For the other 21 files I checked that the file exists and that its declarations concern the cited subject.
- Policy: no `set_option`, no `lemma`, no `#eval`/`#check`, no sorry'd data, no machine path, no pull-request number or process narrative in either file; every section has a locator and a needs line; no `gap:` and no "must provide".
- Ownership: no roadmap on main, no open roadmap pull request and no other package states the roadmap's objects. The roadmaps named under *Downstream consumers* are described as planned and nothing is handed to them as an owner of what this roadmap uses.

## Not verifiable

- Elaboration: I ran no Lean. That the file elaborates rests on the worker's list of elaborated signatures (118 declarations, none with a lost binder), which I compared with the source text of the file.
- The 21 source files not read line by line (their machine-made declaration names do not show the statement without tracing definitions across the folder).
- The correctness of the source's proofs; the roadmap's routes were checked on their own.
- 7.1(a): the route is outlined, as the README says; I checked the statement of the per-point lemma against LC/ExpandCondition.lean and the Check of the equivariance, not a full proof.

## Questions for the author

- Would 8.2 and 8.3(A) at a nontrivial ν elaborate with a `limUnder` definition of the local height (C01)? I could not test it.

## Source issues

- none

Source independence: 14 passages compared with 1 source (definitions of 2.1, 2.2, 2.4, 2.5, 2.6, 4.1, 5.1, 6.2, 6.3, 7.2, the Frobenius datum, the hypotheses of 7.1, 8.3 and 6.6), none shared: the source is Lean code without prose and only formulas coincide; largest share AAC26, 43 of 43 locator groups; contents compared with AAC26 (a folder of files with machine-made names, cited across layers): independent.

Research link: the roadmap states the binary-form part of the Alpöge–Anonymous–Claude Lean development (2026, readable edition by A. V. Sutherland; project 11-abc-roth-subspace-class-groups), whose later estimates at integer points use these sections and degree bounds; this rests on the README (References, Downstream consumers) and on the source files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): AAC26, a GitHub repository at commit 91ea0fd, unrefereed, carries every headline (files read), meeting the tests of published mathematics, personal mathematics and importance. Field: number theory. No cited author is the pull request's author. Lowest rung: Tau Ceti's binary forms and Hermite interpolation.

## For the human reviewers

- Licence: the only source is the repository AndrewVSutherland/alpoge-anon-claude (commit 91ea0fd), machine-written and unrefereed (README, References); I did not read its licence file.
- Reuse: `PointData.generatedSections` and `PointData.hull` (`Suggested.lean` lines 1172, 1183) have the binders and bodies of `generatedSections`, `saturatedHullFamily` in that repository's SF/Data.lean; `PointData.sections` and `.saturatedFiltration` share their names' endings.
- Reuse: `IsSaturatedFiltration`, `familyRank`, `familyDegree`, `stdMatrix` (lines 1109, 1085, 1092, 1305) have the clauses or bodies of `SaturatedFiltration`, `rank`, `degree`, `toZeroMatrix` in SF/SaturatedFiltration.lean, SF/SaturatedFamily.lean, SF/Frobenius.lean of the same repository.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2672457bd159f05be6b5672f99ed06895b05ae6e", "job": "RT-HeightsOfFilteredBinaryForms~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
