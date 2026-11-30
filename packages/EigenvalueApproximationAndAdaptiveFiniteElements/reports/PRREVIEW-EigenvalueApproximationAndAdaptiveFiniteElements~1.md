# Review of EigenvalueApproximationAndAdaptiveFiniteElements (pull request #3253 at 141cc71)

**Verdict:** needs changes

**Summary.** One finding blocks acceptance: the contraction of the adaptive loop (6.1) is stated for a general symmetric piecewise constant coefficient with the error in the plain gradient norm, while the proof route the README gives (and the three inequalities it rests on) yields the contraction only with the error in the energy norm of the coefficient. Every other statement survived the adversarial pass, and all Ern–Guermond locators were confirmed in the text, including the misprinted exponent the README reports. There are six small corrections and two format notes, none blocking. Boffi, Verfürth, Brenner–Scott and Bartels could not be read legally, so Layers 1–3 and 7 were checked by computation only; that and one licence question are left to the human reviewers.

## R01 (P2) — The contraction of 6.1 is stated in the gradient norm for a general coefficient, but its route gives it only in the energy norm

An implementer who follows the stated route cannot reach the stated conclusion when the coefficient is not a multiple of the identity. In 6.1 (README lines 454–463) the quasi-error is `‖∇(u - u_n)‖² + γ Σ_K η_K²` for "a symmetric piecewise constant uniformly elliptic coefficient", and `exists_dorfler_contraction` (Suggested.lean lines 970–973) states it so with `W1p.gradient`. The route then says "with `e_j` the squared energy error … (Pythagoras for nested spaces)". Galerkin orthogonality gives Pythagoras for `E_n = ∫ A∇(u - u_n)·∇(u - u_n)`, not for `G_n = ‖∇(u - u_n)‖²`; the two agree only up to `lam G ≤ E ≤ Lam G`.

The three inequalities of the abstract lemma do not give the gradient-norm statement. Take `lam = 1`, `Lam = 2`, `R = 1`, `q = 1/2`, `C = 2`, and one step with `E_n = 1`, `s_n = 1/2`, `E_{n+1} = 1/2`, `η_n² = 1`, `η_{n+1}² = q·1 + C·(1/2) = 3/2`, `G_n = E_n/Lam = 1/2`, `G_{n+1} = E_{n+1}/lam = 1/2`. Reliability, quasi-orthogonality and estimator reduction all hold, the energy quasi-error contracts as the lemma says, and yet `G_{n+1} + γ η_{n+1}² = 1/2 + 3γ/2 > 1/2 + γ = G_n + γ η_n²` for every `γ > 0`. The cited (34.25) (ErnGuermondII lines 6018–6025) is a two-line report without proof, and it prints the unsquared quantity `‖∇(u - u_n)‖ + γ η`, so it does not supply the missing step either.

The smallest change: state the quasi-error with the energy, `a(u - u_n, u - u_n) + γ Σ_K η_K²` (in Lean `energyFormH1 A 0 0` of the difference, on both sides), in the README bullet, the docstring and the theorem. For `A = 1` nothing changes, and 6.2 is unaffected since it is stated for the Laplacian.

## C01 — Theorem 47.10 of Ern–Guermond II does not support the eigenvalue rate of 3.2 under regularity of one eigenspace

The eigenvalue rate (README lines 298–302) assumes only that the eigenfunctions of `λ^{(l)}` lie in `H^{s+1}`, and cites "Ern–Guermond II, Theorem 47.10, p. 326". That theorem bounds `λ_hm - λ_m` by the best approximation of the unit sphere of the span of the first `m` eigenfunctions (ErnGuermondII lines 12972–12974), and the text after (47.16) says the rate then depends on the least smooth of them, the eigenspace-only version being that of Chapter 48 (lines 13026–13030). The statement of 3.2 is the Chapter 48 one. Cite Theorem 48.12, (48.33), with ascent 1, in place of Theorem 47.10, or keep 47.10 with the words "under regularity of all lower eigenfunctions".

## C02 — The solution map of 1.1 on the whole form domain is already in Tau Ceti and in VariationalMethods §2.3, and neither is cited

1.1 gives Mathlib's Lax–Milgram theorem as the only input. The pinned Tau Ceti has `IsCoercive.formSolutionMap` with `IsCoercive.apply_formSolutionMap` and `IsCoercive.eq_formSolutionMap` (TauCeti/Analysis/InnerProductSpace/Variational/Spectrum.lean, lines 103–119): the map `H →L[ℝ] V` with `B (S h) v = ⟪h, J v⟫` and its uniqueness. VariationalMethods §2.3 states the same `H`-forcing map `S_α` for a compact form pair. So `existsUnique_isSolutionMap` at `L = ⊤` is that declaration, and the case of a closed `L` is the same declaration for the form restricted to `L`. Name both in 1.1 and in the supplier contracts, with one clause saying what 1.1 adds (a closed subspace, and the map as a predicate).

## C03 — Two targets of the README have no exact statement

"Arithmetic mean" (2.2, lines 240–242) says the mean converges "up to a product term", and "Plain convergence" (6.1, lines 464–468) is "for a general class of markings … in a framework that covers" this layer: neither gives hypotheses and a conclusion an implementer could prove. The first is statable at the pins with the objects of 2.1: by the route of the preceding bullet both terms of (48.5) are at most a constant times `‖(T - T_n)|_{G_μ}‖`, so the statement is `|μ - (1/m) Σ ν · mult(ν)| ≤ c ‖(T - T_n)|_{G_μ}‖` for all large `n`. State it so, in the README and in `Suggested.lean`, or say in the module docstring that it is left unstated. For plain convergence, give the marking condition and the refinement condition in the bullet, or cut it.

## C04 — 6.1 and 6.2 give as their locator a survey paragraph that states neither their form nor their hypotheses

The paragraphs of Ern–Guermond II §34.4 cited for the contraction and the optimal rate (ErnGuermondII lines 6016–6055) report the theorems of Cascón, Kreuzer, Nochetto and Siebert without proof; they contain no overlay hypothesis, no finiteness of the class, the quasi-error unsquared, and the exponent misprinted. The README's formulation is its own (and, by my check of the standard argument against it, sound for 6.2). The reference list has the primary article only "through Ern–Guermond II". Give its theorem numbers at the two bullets, and say that the overlay and closure hypotheses are those the article proves for newest-vertex bisection.

## C05 — The convention on constants is not what the obstacle theorem states

Conventions (lines 111–113) says every `∃ C` is quantified before meshes and functions except in Layers 1–3. In `exists_obstacle_P1_rate` (Suggested.lean lines 1117–1120) the mesh family `T` is fixed before `∃ C`, so `C` may depend on the family, not only on `d` and `σ`. Move `∃ C` before `T` (the route gives a constant depending on `d` and `σ` only), or add 7.1 to the exception.

## C06 — The local copy of `SimplicialMesh.neighbor` picks the neighbouring cell by choice

The definition (Suggested.lean line 633) takes `h.choose` among the cells `j ≠ i` containing the facet. In a conforming mesh with disjoint interiors there is at most one such cell (three simplices sharing a facet would have two on one side of it), so no stated result changes; but a definition by choice gives an implementer nothing to compute with. It is a verbatim copy of MixedAndNonconformingFiniteElements, Layer 5, so the change belongs there first: define the neighbour by its property (for instance through the uniqueness lemma), and copy the result.

## N01 — Three proved statements about free variables are listed as headlines

`exists_adaptive_error_contraction` (real sequences), `norm_error_le_of_weighted_residuals` and `falk_obstacle_error_le` (abstract normed spaces) name none of the roadmap's objects and are already proved. They would read better labelled as supporting lemmas, as Galerkin orthogonality is.

## N02 — Basis vectors are indexed from 0 and from 1 in neighbouring Checks

The Checks of 1.1 use `e₂` on `ℝ²` in one bullet and `e₀` in the next; 1.2 uses `e₁, …, e₄`. One base throughout would save the reader a moment.

## Questions for the author

- 1.3 describes Boffi, Proposition 7.6, as assuming `T` compact from `H` to `V` and strong convergence of the energy projections, and replaces this by pointwise convergence of `T_n`. I checked that the Lean statement is true (uniform convergence on the precompact image of the unit ball under `S₀`), but could not read Boffi: is the description of its hypotheses exact?
- 6.1 cites Verfürth, Theorem 4.84, for plain convergence "in a framework that covers the conforming discretizations of this layer". Which hypotheses of that theorem does the residual estimator with `|K|^{1/d}` weights satisfy? I could not read the book.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `existsUnique_isSolutionMap` | `V=H=ℝ`, `a=2uv`, `L=⊤`, `L=0`; `diag(1,4)`, `L=span e₀`; non-coercive `u₁v₁` | `S f=f/2`; `S=0`; `S₀f-Sf=(f₁/4)e₁`; no solution for `f=e₂` (0 ≠ 1) | true; uniqueness by testing with `Sf-S'f` | C02 |
| 1.2 `directedGap_eq_directedProjectionGap` | `U=0`; `U≤W`; `W=0`; lines at angle θ; the `ℝ⁴` pair | 0=0; 0; 1; sin θ both ways; `(b/2)(e₂-e₃)`, max `1/√2`, reverse 1 | true; `dist(u,W)=‖P_{Wᗮ}u‖` | none |
| 1.3 `eigenConverges_iff_tendsto_norm` | weighted `ℓ²` pair, `V_m=span e₀..e_{m-1}`; shifted `span e₁..e_m`; rank bound | `‖T-T_m‖=1/(m+1)²`; `≥1` and first Ritz value 4; `‖T-T_n‖ ≥` singular value `dim V_n+1` | both directions hold; `T-T_n ≥ 0` | none |
| 1.3 `tendsto_norm_of_tendsto_apply` | general pair | `⟪(T-T_n)f,f⟫=a(e_n,e_n) ≥ α‖e_n‖²`; `(I-P_n)` energy-contractive; `S₀` compact | true | question 1 |
| 2.1 `eventually_subset_resolventSet`, multiplicity | `diag(2,2,5)` vs `diag(2,2+1/n,5)`, `r=1/2`; strong-only example; `T=0` | `n≥3`: 1+1=2; `‖T-T_n‖→3/10`, distance `1/30`; infinitely many eigenvalues at `μ=0` | true; no compactness of `T_n` needed (finite-rank Riesz projection) | none |
| 2.2 gap and ascent bounds | Jordan block `+ε E₂₁`; `α=1`; `T_n=T` | eigenvalues `2±√ε`, restriction norm `ε`; `ker(T-2)≠ℂ²`; 0 ≤ 0 | exponent `1/2` attained; source terms both `≤ c‖(T-T_n)|G‖` | C03 |
| 3.1 double order, eigenvector error | `diag(1,4)`, `v=(cos t, sin t)`; P1 on (0,1); finite-dim `H` junk indices; `m=0` | both sides `3 sin²t`; `N=8`: 9.99709-9.86960=0.1275; `0 ≤ 0+0`; `hkm` false at `i=k` | true; junk value harmless | none |
| 3.2 Dirichlet rates | P1 formula at `N=8`, `m=1,2,3`; `m=3`, `N=64` | 9.99709, 41.5466, 99.4885; errors 0.1275, 2.068, 10.66; 0.1605 | consistent with `h²`, `C` grows with `l` | C01 |
| 4.1 `norm_error_le_of_weighted_residuals` | `a=2ev`, `e=3`, `r=6`; `n=0`; `a=0` | `3=(1/2)·6`; `e=0`; fails without coercivity | true, proof compiles | N01 |
| 4.2 reliability, efficiency | flux convention; 1D P1 ratio; `f=x`, `l=0`; triangle | `(A∇u)·∇v` matches `polyFlux`; `(1/12)/3=0.02778`; `1/12`; `(√3/4)^{1/2}=0.6580` | true for nonsymmetric `A` too; oscillation degree `k-1` as in Remark 34.20 | none |
| 5.1 Prager–Synge | `σ=-π cos πx+c`; `u_h=u`; `σ=+∇u`, `u_h=0` | both sides shift by `c²=0.49`; identity trivial; `5‖∇u‖² ≠ ‖∇u‖²` | true, proof compiles | none |
| 5.2 guaranteed bound, equilibration | two cells, `f=1`, `g=0`; oscillation degree `l` vs `l-1` | bound `1/(2π)=0.159 < 1/√12=0.289`; `(I-Π_l)(ψ f)=(I-Π_l)(ψ(f+Δu_h))` | true; matches (52.19), (52.23) | none |
| 6.1 abstract contraction; Dörfler contraction | `R=1,q=1/2,C=1`; `lam=1,Lam=2` one-step instance | `γ=1/2, δ=1/12, ρ=11/12`; `1/2+3γ/2 > 1/2+γ` | abstract lemma true; gradient-norm form not reached | R01 |
| 6.2 `exists_adaptive_optimal_rate` | `#T_n=#T_0`; `cMark=0`, `cRef=0`; `u=x(1-x)/2` | `C·0·⊤=0` forces `u∈V_k(T_0)` (true: `Δu` polynomial per cell); marked empty; `1/(√12 #M)` | sound; exponent `-s`, not `-1/s` | C04 |
| 7.1 Falk, pivot, obstacle rate | `K=[2,∞)`, `K_h=[1,∞)`; contact point | `1/2 ≤ 5/2`, `1/2 ≤ 1`; `a²=1/8`, slope 0.5858 | true; `v=max(u_h,χ)`, `v_h=I_h u` give the rate | C05 |
| 7.2 Γ-convergence, almost minimizers | `x²` with `ε_n=1/n²`; `ε_n=1`; sawtooth; `X_n=0`; `inf=⊥`, `⊤` in `EReal` | limit 0; non-minimizer; `(h/2)⁴/5=1.25e-6` vs `I(0)=1`; `⊥+ε=⊥` harmless | true for the sequential `TendstoGamma` of the pin | none |

- Source locators checked against the text: 20, all in ErnGuermondII (34.12, 34.14, 34.19 with (34.22), Algorithm 34.1, (34.23)–(34.28), 47.10, 47.13, §48.1.1, 48.1, 48.2 with (48.5)–(48.6), 52.6, 52.9 with (52.19), 52.12, 52.13 with (52.23), 52.14, Exercise 52.6); theorem and equation numbers agree with the open-archive version, printed pages not checked.
- Library declarations opened at the pin: `TauCeti.TendstoGamma` (GammaConvergence.lean 86), `isMinOn_of_tendsto` (354), `Submodule.directedProjectionGap` (Gap.lean 78), `energyIntegrand` (EnergyForm/Basic.lean 87–90), `energyFormH1` (Sobolev.lean 411), `UniformlyEllipticOn` (Ellipticity/Basic.lean 534), `IsWeakSolutionDirichlet` (DirichletProblem.lean 189), `IsCoercive.formSolutionMap` (Variational/Spectrum.lean 103), Mathlib `dist_starProjection_eq_infDist`.
- Cross-roadmap citations resolved: VariationalMethods §§2.3, 3.1, 4.4, 6.1; EigenvalueIterations §3.1; GalerkinMethodsAndLagrangeFiniteElements §§1.3, 2.1, 2.2, 4.1–4.2, 5.1–5.3, 6.1, 6.3; MixedAndNonconformingFiniteElements §§4.1, 4.2, Layer 5, 6.1; ApproximationSpaces AS-A05, AS-A06; PrincipalAngles Part C; VariationalAnalysisAndMetricRegularity §2.1. All 35 local copies agree token for token with their suppliers.
- Elaboration: `Suggested.lean` elaborates with 23 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) on a copy of the file: none of the 23 closes.
- Section binders: the 27 flagged declarations are definitions that do not need the binder, or the three proved theorems with an explicit `omit`; every sorried theorem keeps `CompleteSpace` and `NeZero d`.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`.
- Pull-request text: 28 named headlines, 23 `sorry`, five proved, pins `1b1ccf4` and `2fd255d`, both open suppliers named: all agree with the head.
- Overlap check: read GalerkinMethodsAndLagrangeFiniteElements, MixedAndNonconformingFiniteElements, ParabolicAndSpectralGalerkinMethods, VariationalMethods, EigenvalueIterations, SpectralSubspacePerturbation; the solution map on the whole form domain is shared with VariationalMethods §2.3 (owner: VariationalMethods, see C02); Ritz error bounds through the span of the first eigenvectors stay with VariationalMethods §6.1, the eigenspace-only bounds are this roadmap's; nothing else shared.

Source independence: 25 passages compared with 1 source (ErnGuermondII), none shared beyond standard names; largest share ErnGuermondII, 21 of 58 locators; contents compared with ErnGuermondII: independent (Layers 2, 3, 4, 5, 6 draw on its chapters 48, 47, 34, 52, 34, neither in order nor one to one). Boffi (18 locators, Layers 1–3), Verfürth, Brenner–Scott and Bartels could not be read, so wording and arrangement were not compared with them.

Research link: Layers 2–3 state the Babuška–Osborn (1991) spectral approximation theory as surveyed by Boffi (2010); Layer 5 the Prager–Synge and equilibrated-flux estimates; Layer 6 the contraction and optimal rate of Cascón–Kreuzer–Nochetto–Siebert (2008). Rests on the README's references and ErnGuermondII lines 5951–6055, 13214–13270, 15763–15912.

## Not verifiable

- Boffi, Acta Numerica 2010 (18 locators: (7.1)–(7.7), Propositions 7.4, 7.6, Theorems 9.1–9.13, 10.3–10.5): the publisher's page is not an open copy; no legal text found.
- Verfürth 2013 (7 locators), Brenner–Scott 2008 (4), Bartels 2015 (8): paywalled; cited by locator only.
- Printed page numbers of Ern–Guermond II: the open-archive version has its own pagination.
- Cascón–Kreuzer–Nochetto–Siebert 2008: not opened; cited in the README only through Ern–Guermond II.

## Source issues

- **Misprint** in ErnGuermondII at (34.28), §34.4 (open-archive version, page 128): the source says the error is bounded by a constant times the class seminorm times the cardinality difference to the power minus one over s; it should be to the power minus s; affects a stated result.
- **Misprint** in ErnGuermondII at Remark 34.20 (open-archive version, page 125): the source says that taking the facet degree equal to k minus 1 turns the cell oscillation into a data oscillation; it should be the cell degree that is taken equal to k minus 1; affects nothing.

## For the human reviewers

- **Licence.** Five proved declarations carry the names of `NASC/VariationalEigenproblems.lean` in the pull request author's own repository `bjbraams/lean-NASC` at commit 92a6dba (README "Prior formalization"); its licence was not read.
- **Not tested.** Boffi 2010, the only source of most locators of Layers 1–3 (18 of 58), could not be read: wording and arrangement of those layers were not compared with it.
- **Sources.** Verfürth, Brenner–Scott and Bartels are paywalled; every locator of Layer 7 and the plain-convergence target of 6.1 rest on them unread.
