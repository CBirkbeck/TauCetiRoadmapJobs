# Review of EigenvalueApproximationAndAdaptiveFiniteElements (pull request #3253 at f602808)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review is repaired (the contraction of 6.1 is now stated for the energy of the coefficient, in the README, the docstring and the theorem), and every statement survived a fresh adversarial pass, including the new arithmetic-mean target of 2.2 and the restated obstacle rate of 7.1. There are two small corrections and two format notes, none blocking, and two questions for the author. Boffi, Cascón–Kreuzer–Nochetto–Siebert, Verfürth, Brenner–Scott and Bartels could not be read legally, so their locators are unverified; that is left to the human reviewers.

## C01 — The plain-convergence target of 6.1 does not say for which problem it is stated

An implementer cannot tell whether the target is for the Laplacian or for the piecewise constant coefficient of the layer. The bullet (README lines 495–506) concludes `‖∇(u - u_n)‖ → 0` and `Σ_K η_K² → 0` without naming the equation, while the surrounding subsection works with a general symmetric piecewise constant `A`, and the bullet itself describes the cited verification as being for "the Poisson problem with Dirichlet data".

The smallest change is one clause: "for the Poisson problem (`A = 1`)", which is what the citation is said to cover; or, if the coefficient of the layer is meant, say so and add the step that carries the cited verification to it.

## C02 — The module docstring does not name the README target it leaves unstated

The docstring of `Suggested.lean` (lines 16–20) says only that "the README's other headlines are targets of the same standing, stated in prose". The one such target that is this roadmap's own is plain convergence (6.1); the other, convergence of Ritz values, is consumed from VariationalMethods §6.1. Plain convergence is statable with the definitions already in the file (`IsRefinement`, `residualIndicatorSq`, a marking hypothesis with a function `g`), so a reader cannot tell whether it was left out on purpose.

Either state it, once C01 is settled, or add a sentence to the docstring naming it and the reason it is left in prose (for instance that its hypotheses are taken from a source cited by locator only).

## N01 — Mathematics outside code spans in the Checks of 1.3

Line 194 has `e_{m-1}` in running text (`V_m = span{e₀, …, e_{m-1}}` without a code span), and lines 196–199 have further formulas outside code spans. Put them in code spans, as the neighbouring Checks do.

## N02 — Layer 4 announces a symmetric coefficient; the two statements of 4.2 do not assume symmetry

The opening of Layer 4 (line 347) says "piecewise constant symmetric coefficient", while reliability and efficiency in `Suggested.lean` carry no symmetry hypothesis, and need none. Drop "symmetric" there, or say that symmetry enters only in Layer 6.

## Questions for the author

- 6.2: the quasi-norm `approxClassNorm` takes the supremum of `N^s σ_N`, and its `N = 0` term is `0`, so the error on the initial mesh is not bounded by `|u|_{A_s}` by definition. The counting argument behind the rate needs `‖∇(u - u_0)‖ ≤ C |u|_{A_s}` (otherwise the steps with error above `|u|_{A_s}` each mark at least one cell and are not absorbed). I can derive it under the data hypothesis of 6.2 only by a separate local argument: for a refinement with one more cell, the two polynomial pieces differ by a polynomial vanishing on the interface, which the efficiency bound and unique continuation for polynomials control. Does the cited theorem's proof supply this step, and should the route of 6.2 name it? I could not read the article.
- The numbers given for Cascón–Kreuzer–Nochetto–Siebert (Theorem 5.1, Corollary 4.4, Lemma 4.7, Assumption 6.6, Theorem 6.9) are those of the Augsburg preprint. Do they agree with the journal version cited in the references? If not, giving the journal numbers beside them would help a reader who has only the article. Neither version could be read here (the publisher's page refuses access; no open copy was found).
- 1.3 describes Boffi, Proposition 7.6, as assuming `T` compact from `H` to `V` and strong convergence of the energy projections. The Lean statement is true as it stands (checked below); is the description of the source's hypotheses exact? Boffi could not be read.

## Verified sound

Previous findings at this head: R01 repaired (README 480–494 and `exists_dorfler_contraction` now use `energyFormH1 A 0 0` of the difference on both sides); C01 repaired (3.2 cites Theorem 48.8, (48.21), confirmed at ErnGuermondII lines 13414–13420); C02 repaired (1.1 and the supplier contracts name `IsCoercive.formSolutionMap` and VariationalMethods §2.3); C03 repaired (arithmetic mean stated in README and Lean; plain convergence given hypotheses, see C01 above); C04 repaired as far as can be read (primary article cited with numbers; see the second question); C05 repaired (`∃ C` now precedes `Ω` and `T` in `exists_obstacle_P1_rate`); C06 addressed by a docstring giving the uniqueness argument, the definition being the supplier's; N01, N02 repaired.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `existsUnique_isSolutionMap` | `V=H=ℝ`, `a=2uv`, `L=⊤`, `L=0`; `a=u₀v₀` on `ℝ²`, `f=e₁` | `S f=f/2`; `S=0`; `0 ≠ 1`, no solution | true; `L=⊤` is `IsCoercive.formSolutionMap` (Spectrum.lean 103–124) | none |
| 1.2 `directedGap_eq_directedProjectionGap` | `U=0`; `U≤W`; `W=0`; `ℝ⁴` pair | `0=0`; `0`; `1`; projection `(e₁+e₂)/2`, residual norm `1/√2`, reverse `1` | true; pin defines `‖P_{Wᗮ} P_U‖` (Gap.lean 78–80) | none |
| 1.3 `eigenConverges_iff_tendsto_norm` | weighted pair, `V_m=span e₀..e_{m-1}`; shifted spans; `V_1=span(e₀+e₁)` | `‖T-T_m‖=1/(m+1)²`; `≥1`, first Ritz value 4; Ritz value `5/2`, `5c=f₀+f₁` | both directions hold; sub-cluster boundaries give cluster-wise gaps | none |
| 1.3 `tendsto_norm_of_tendsto_apply` | general pair, `V_n` not closed | `⟪(T-T_n)f,f⟫=a(e,e)≥α‖e‖²`; energy projection extends from dense range of `S₀`; `S₀` compact | true | question 3 |
| 2.1 no spurious modes, multiplicity | `diag(2,2,5)` vs `diag(2,2+1/n,5)`, `r=1/2`; strong-only example; `T=0` | `1/n<1/2` iff `n≥3`, `1+1=2`; distance `1/30`, `‖T-T_n‖→3/10`; infinitely many eigenvalues | true without compactness of `T_n` (Riesz projections of equal finite rank) | none |
| 2.2 gap, ascent | Jordan block `+εE₁₀`; `α=1`; `T_n=T`; `α` above the ascent | eigenvalues `2±√ε`, restriction norm `ε`; `ker(T-2)≠ℂ²`; `0≤0`; weaker exponent since norm `<1` | true | none |
| 2.2 `exists_norm_sub_clusterMean_le` | Jordan block; `diag(2,2,5)`; `3×3` block with `3εE₂₁-2ε^{3/2}E₂₀` | mean `2`, error `0`; `1/(2n)` vs `1/n`; `t³-3εt+2ε^{3/2}=(t-√ε)²(t+2√ε)`, weighted mean `2`, plain mean off by `√ε/2` | true; both source terms `≤ c‖(T-T_n)|G‖` (ErnGuermondII 13256–13257) | none |
| 3.1 double order, eigenvector error, Rayleigh identity | `diag(1,4)`, `v=(cos t, sin t)`; P1 on `(0,1)`; `E⊆V_n`; `m=0` | both sides `3 sin²t`; errors 0.127476, 0.031749, 0.007930, 0.001982; ratios 9.9706, 9.8949, 9.8759, 9.8712; equality at `δ=0`; `hkm` false | true | none |
| 3.2 Dirichlet rates | P1 formula `N=8`, `m=1,2,3`; `m=3`, `N=64`; `Ω=∅` | 9.997081, 41.546568, 99.488484; 0.16064; `0 ≤ 0` | consistent with `h^{2s}`, `s=k=1`; Theorem 48.8 with `α=1`, `τ=s≤k` supports it | none |
| 4.1 weighted residuals | `a=2ev`, `e=3`, `r=6`; `n=0`; `a=0` | `3=(1/2)·6`; `e=0`; fails without coercivity | true, proof compiles | none |
| 4.2 reliability, efficiency | 1D P1, `N=4..64`; triangle; `f=x`, `l=0`; `lam ≤ 0` | ratios 0.02912, 0.02811, 0.02786, 0.02780, 0.02778; `0.6580`; `1/12`; excluded by `UniformlyEllipticOn` (`0<lam`, Basic.lean 534–535) | true, also for nonsymmetric `A` | N02 |
| 5.1 Prager–Synge | `N=4`, `σ=-π cos πx+c`; `σ=+∇u`, `u_h=0` | `π²/2-4.686292=0.248510`; `+0.49` at `c=0.7`; `5‖∇u‖² ≠ ‖∇u‖²` | true, proof compiles | none |
| 5.2 guaranteed bound, equilibration | P1, `N=4..32`, fitted constant; two cells `f=1`, `g=0` | 1.2083, 1.0903, 1.0422, 1.0204; `1/(2π)=0.159 < 1/√12=0.289` | true; sign and oscillation as in ErnGuermondII 15793–15812, 15877–15887 | none |
| 6.1 abstract lemma; `exists_dorfler_contraction` | `R=1,q=1/2,C=1`; gradient control; marked cell unrefined; `θ=0` | `γ=1/2, δ=1/12, ρ=11/12`; `1/2+3γ/2 > 1/2+γ`; volume `≤` half itself, impossible; excluded by `0<θ` | energy form reached by the stated route (Pythagoras needs `A` symmetric, present) | none |
| 6.1 plain convergence (prose) | Dörfler; maximum strategy; empty marked set | `η_K ≤ η(M)/θ`; `η_K < θ max ≤ θ η(M)`; forces `η=0` | marking examples true; source unread | C01, C02 |
| 6.2 `exists_adaptive_optimal_rate` | `#T_n=#T_0`; `|u|_{A_s}=0`; `u=x(1-x)/2`; `cMark=0` | no marked cell, `η=0`, error 0; `u∈V_k(M)` forces `u∈V_k(T_0)` (piecewise polynomial, `C¹`, harmonic difference); `1/(√12 #M)`; `η=0` | sound; needs `e_0 ≤ C|u|_{A_s}`, derivable | question 1 |
| 7.1 Falk, pivot, obstacle rate | `K=[2,∞)`, `K_h=[1,∞)`; contact point; P1 obstacle `N=8..128` | `1/2 ≤ 5/2`, `1/2 ≤ 1`; `c=0.35355`, slope 0.58579; errors 0.07286, 0.03745, 0.01947, 0.00968, 0.00488 | true; `v=max(u_h,χ)`, `v_h=I_h u` give `C=C(d,σ)` | none |
| 7.2 Γ-convergence, almost minimizers | `x²`, `ε_n=1/n²`; `ε_n=1`; sawtooth `h=0.1`; `X_n=0`; `⊥`, `⊤` in `EReal` | limit 0; non-minimizer; `(0.05)⁴/5=1.25e-6` vs `I(0)=1`; limit `⊤` off `0`; `⊥+ε=⊥` | true for the sequential `TendstoGamma` (GammaConvergence.lean 86–92) | none |

- Source locators checked against the text: 22, all in ErnGuermondII (§48.1.1, 48.1, 48.2 with (48.5)–(48.6), 48.8 with (48.21), Remark 48.10, 47.10, 47.13, 34.12, 34.14, 34.19 with (34.22), Remark 34.20, Algorithm 34.1, (34.23)–(34.28), 52.6, 52.9 with (52.19), 52.13 with (52.23), 52.14, Exercise 52.6); theorem and equation numbers agree, printed pages not checked.
- Library declarations opened at the pin: `IsCoercive.formSolutionMap`, `apply_formSolutionMap`, `eq_formSolutionMap` (Variational/Spectrum.lean 103, 113, 119), `Submodule.directedProjectionGap` (Projection/Gap.lean 78), `TauCeti.PDE.UniformlyEllipticOn` (Ellipticity/Basic.lean 534), `TauCeti.TendstoGamma` (GammaConvergence.lean 86), `limsup_iInf_le` (346), `isMinOn_of_tendsto` (354); no Galerkin eigenvalue, a posteriori or obstacle statement found in either library.
- Cross-roadmap citations resolved: VariationalMethods §§2.3, 3.1, 4.4, 6.1; EigenvalueIterations §3.1; ApproximationSpaces AS-A05, AS-A06; PrincipalAngles; SpectralSubspacePerturbation; GalerkinMethodsAndLagrangeFiniteElements §§1.3, 2.1, 2.2, 4.1, 4.2, 5.1–5.3, 6.1, 6.3 and MixedAndNonconformingFiniteElements Conventions, §§4.1, 4.2, Layer 5, §6.1 at their open heads. All 35 local copies agree token for token with their suppliers.
- Elaboration: `Suggested.lean` elaborates with 24 `sorry` warnings and nothing else. One-tactic probe decided by reading for the three statements changed since the earlier probe (arithmetic mean, contraction, obstacle rate): none closes.
- Section binders: `#check` types read for all 88 declarations; the 27 that lose a binder are definitions that do not need it or proved theorems with an explicit `omit`; every sorried theorem keeps `CompleteSpace` and `NeZero d`. Nothing changed.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no change outside the roadmap folder.
- Pull-request text: 27 named headlines, 24 `sorry`, three proved headlines and three proved supporting lemmas, pins `1b1ccf4` and `2fd255d`, both open suppliers named: all agree with the head.
- Overlap check: read GalerkinMethodsAndLagrangeFiniteElements, MixedAndNonconformingFiniteElements, ParabolicAndSpectralGalerkinMethods, VariationalMethods, EigenvalueIterations, VariationalAnalysisAndMetricRegularity; the solution map on the whole form domain is VariationalMethods §2.3 and Tau Ceti's (cited in 1.1); Ritz error bounds through the span of the first eigenvectors stay with VariationalMethods §6.1, the eigenspace-only bounds are this roadmap's; nothing else shared.

Source independence: 27 passages compared with 1 source (ErnGuermondII), none shared beyond standard names and formulas; largest share ErnGuermondII, 32 of 79 locators; contents compared with ErnGuermondII: independent (Layers 2, 3, 4, 5, 6 draw on its chapters 48, 47, 34, 52, 34, neither in order nor one to one). Boffi (23 locators, Layers 1–3), Cascón–Kreuzer–Nochetto–Siebert, Verfürth, Brenner–Scott and Bartels could not be read, so wording and arrangement were not compared with them.

Research link: Layers 2–3 state the Babuška–Osborn (1991) spectral approximation theory as surveyed by Boffi (2010); Layer 5 the Prager–Synge and equilibrated-flux estimates; Layer 6 the contraction and optimal rate of Cascón–Kreuzer–Nochetto–Siebert (2008). Rests on the README's references and ErnGuermondII lines 5962–6058, 13214–13270, 15763–15912.

## Not verifiable

- Boffi, Acta Numerica 2010 (23 locators in Layers 1–3): the publisher's page is not an open copy; no legal text found.
- Cascón–Kreuzer–Nochetto–Siebert 2008 (Theorems 5.1, 6.9, Corollary 4.4, Lemmas 2.3, 4.7, Assumption 6.6, cited from the Augsburg preprint): the publisher's page refuses access and no open copy was found.
- Verfürth 2013 (7 locators, among them all of the plain-convergence target), Brenner–Scott 2008 (5), Bartels 2015 (7, all of Layer 7): paywalled; cited by locator only.
- Printed page numbers of Ern–Guermond II: the open-archive version has its own pagination.
- The Check of 6.1 with `u = x^{1.6}(1 - x)` (quasi-error ratios over 13 steps): the initial mesh is not given, so it was not recomputed.

Automatic checks set aside as false positives: the check that a definition must not pick its value by choice, raised for the neighbouring cell across a facet: in a conforming mesh with disjoint interiors that cell is unique, the docstring now says why, and the definition is the supplier's, copied verbatim.

## Source issues

- **Misprint** in ErnGuermondII at (34.28), §34.4 (open-archive version, page 128): the source says the error is bounded by a constant times the class seminorm times the cardinality difference to the power minus one over s; it should be to the power minus s; affects a stated result.
- **Misprint** in ErnGuermondII at Remark 34.20 (open-archive version, page 125): the source says that taking the facet degree equal to k minus 1 turns the cell oscillation into a data oscillation; it should be the cell degree that is taken equal to k minus 1; affects nothing.
- **Misprint** in ErnGuermondII at Theorem 48.8, (48.20) (open-archive version, page 282): the source says the gap is bounded by the mesh size to the power of the eigenspace smoothness index plus an undefined index t-star; it should be plus the adjoint smoothness index of (48.13), as its proof derives; affects nothing.

## For the human reviewers

- **Licence.** Five proved declarations carry the names of `NASC/VariationalEigenproblems.lean` in the pull request author's own repository `bjbraams/lean-NASC` at commit 92a6dba; the README (lines 739–748) states Apache License 2.0; the repository was not opened.
- **Not tested.** Boffi 2010, the only source of most locators of Layers 1–3 (23 of 79), could not be read; its sections 7, 9, 10 are cited in Layers 1, 2, 3 in that order, so the arrangement was not compared.
- **Sources.** Cascón–Kreuzer–Nochetto–Siebert is cited by the numbering of an Augsburg preprint that could not be read; Verfürth, Brenner–Scott and Bartels are paywalled. Layer 7, the plain-convergence target and the primary locators of Layer 6 rest on them unread.
