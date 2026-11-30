# Review of MultilevelAndDomainDecompositionMethods (pull request #3324 at 5ecd7bc)

**Verdict:** needs changes

**Summary.** One finding, and it is a one-clause repair: the README's W-cycle convergence statement (2.2) omits the invertibility of the level matrices, and without it the statement is false at Mathlib's junk inverse; the Lean statement has the hypothesis. Every other statement survived the computed pass, and all the README's numerical Checks were reproduced. There are four small corrections and three format notes, none blocking. Three of the four sources (Hackbusch, Brenner–Scott, Toselli–Widlund) are behind a paywall, so their locators were not checked against the text; that, and the reuse of the author's own formalisation, are left to the human reviewers.

## R01 (P2) — The W-cycle convergence statement of 2.2 is false as written in the README, because it does not assume the level matrices invertible

The README is the definitive statement, and its Conventions promise that every statement containing an inverse carries a hypothesis that makes it genuine or is true at the junk value. The W-cycle bullet of 2.2 (README lines 228–232) assumes the smoothing and approximation properties, `‖S^ν‖ ≤ C_S`, the two-sided bound on `p` and `γ ≥ 2`, and nothing about invertibility. Take every level of size `1` with `A_ℓ = 0`, `p = r = 1`, `N = 0`. Then `A S^ν = 0`, so the smoothing property holds with `η = 0`; `‖A‖ = 0`, so the approximation property holds with `C_A = 0`; `S = 1`, so `C_S = 1`; and `C_p = C̄_p = 1`. With Mathlib's `0⁻¹ = 0` the recursion gives `M_1 = 1 − p (1 − M_0^γ) A_0⁻¹ r A_1 = 1`, of norm `1`, for every `ν`, so no `ν₀` works for `ζ = 1/2`.

`norm_multigridMatrix_le_of_wCycle` in `Suggested.lean` has `hunit : ∀ ℓ, IsUnit (H.A ℓ)` and is not affected; the two-grid bullet of 1.2 and the error recursion of 2.1 say "if every level matrix is invertible". The repair is the same clause in the W-cycle bullet. The spectral-bounds bullet of 5.2 would likewise repeat "for positive definite `A` and `Bⱼ`", which its Lean statement assumes (`hA`, `hB`) and the bullet only inherits from the one before it.

## C01 — The module docstring does not say which headlines are not statable at the pins

The docstring of `Suggested.lean` says only that the README's other headlines are stated in prose. A reader cannot tell from it that the finite element results of Layer 4 (the spectral bound, the approximation property, the two-grid, W-cycle and V-cycle bounds, full multigrid convergence) and all the condition number bounds of Layer 8 are absent because their carriers do not exist yet: the pinned Mathlib and Tau Ceti have no simplicial meshes, Lagrange spaces or quasi-uniformity (these are GalerkinMethodsAndLagrangeFiniteElements §§2.2, 4.1, which is not in the library). One sentence naming those headlines and the missing carriers would do.

The same sentence could say that `fullMultigrid_dyadic_error_le`, `le_of_wCycle_recursion` and `bddc_averaging_spectral_bounds` are the scalar or operator lemmas the unstatable theorems reduce to: their statements mention none of the roadmap's objects, and the README already separates each from the theorem it serves.

## C02 — The "Work" target of 4.2 has no statement

"The full multigrid algorithm costs `O(n_k)` operations" (README line 373) is listed as a target of the same standing as the theorems, but the roadmap defines no cost model, so there is nothing an implementer could prove. Either state the usual work recurrence as a scalar statement (work at level `k` at most `C m n_k` plus `p` times the work at level `k − 1`, with `n_{k−1} ≤ n_k/4` up to a constant in two dimensions, which gives `O(n_k)` for `p < 4`), or move the line to "Beyond this roadmap" next to parallel complexity.

## C03 — "The bound is sharp" is a target in 8.1 and 8.2 without quantifiers

Four bullets (the linear bound of 8.1, BPS, Neumann–Neumann and BDDC in 8.2) end with "and the bound is sharp" or "the linear dependence is sharp". As a target this needs its statement: presumably that there are a constant `c > 0` and a family of decompositions with `H/h → ∞` (respectively `H/δ → ∞`) on which the condition number is at least `c (1 + ln(H/h))²` (respectively `c (1 + H/δ)`). Say which family and which quantifier order is meant, or mark sharpness as a remark and not a target.

## C04 — Three hypotheses are not needed by the statements that carry them

In 6.3 the hypothesis `‖I − T‖ < 1` is not used: `‖(I − T)(I − Π_c)‖²` is the largest value of `⟨(I − T̄) v, v⟩/‖v‖²` over `v ⟂ V_c`, and Courant–Fischer gives the least value `1 − μ_{n_c+1}` over coarse spaces of dimension `n_c` for every `T`. Instance: `T = 2I` has `‖I − T‖ = 1`, `T̄ = 0`, and for every `V_c ≠ V` the left side is `1 = 1 − 0`. In the Loewner smoothing bound of 1.4 neither `0 ≤ γ` nor `Γ < 2` enters: the bound is the maximum of `|x (1 − x)^ν|` on `[γ, Γ]`, which is at most `max(η₀(ν), Γ |1 − Γ|^ν)` for every `Γ ≥ 0`. In the W-cycle statement of 4.1, `γ ≥ 1` suffices (`ζ − ζ^γ + ζ^γ = ζ`). None of this makes a statement wrong; keep the hypotheses if they are there to match the sources, and say so, or drop them.

## N01 — Five proved Checks in `Suggested.lean` hold by `rfl` or `simp`

`multigridMatrix_zero`, `multigridIterate_zero`, `sweep_zero`, `richardsonEta_zero` and `richardsonEta_one` are boundary values that the README already records as Checks; they could live there only. `twoGridMatrix_zero_eq`, `one_sub_symmetrized` and `isSelfAdjoint_symmetrized` earn their place (the last is used in the statement of 6.3).

## N02 — The summary credits IterativeMethodsForLinearSystems with more than the contracts list

The summary says that roadmap "supplies the energy norm, Krylov spaces and the conjugate gradient bound"; the supplier contracts consume only §3.4 and §4.1, and the conjugate gradient bound reaches 5.3 through KrylovSubspaceMethodsAndOptimalRelaxation §6.3.

## N03 — Two bookkeeping lines do not match the text they index

The `*Needs:*` line of 1.3 names `Asymptotics.IsBigO`, but `richardsonEta_sub_isBigO` is stated with an explicit constant and does not use it. "How to read the build" says §4.2 uses §4.1 only, while its `*Needs:*` line also lists GalerkinMethodsAndLagrangeFiniteElements §6.2.

## Questions for the author

- Does Toselli–Widlund's Lemma 2.10 (p. 47) assume at most `N_c` nonzero entries in each row of `ε`, as 7.4 states, or a colouring of the subspaces with `N_c` colours in which equal colours are orthogonal? The two differ: a coarse-like space meeting `k` mutually orthogonal lines is 2-colourable, yet its minimal `ε` has a row with `k + 1` nonzero entries and `ρ(ε) = 1 + √k`. The statement of 7.4 is true as written (`‖ε‖₂ ≤ ‖ε‖_∞ ≤ N_c` for symmetric `ε`); the question is only whether the locator supports it. I could not read the book.
- Which version of Xu–Zikatanov do the Section 5 numbers come from? In arXiv v2 the operator statements are Lemma 5.1 with (5.13), Theorem 5.2 with (5.16)–(5.17) and Theorem 5.5 with (5.20)–(5.21) (`XZ line 1262`, `XZ line 1282`, `XZ line 1380`), each one off from the README's Lemma 5.2 with (5.12), Theorem 5.3 with (5.15)–(5.16) and Theorem 5.6 with (5.19)–(5.20); there, Theorems 5.3 and 5.6 are the matrix versions. The shift is uniform, so the README probably follows the journal numbering, which I could not read. Sections 4 and 6 agree in both.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 two-grid matrix | `A=[[2,−1],[−1,2]]`, `p=(1,1)ᵀ`, `N=I/3` | `M^TG(0,0)=[[.5,−.5],[−.5,.5]]`, norm 1; `M^TG(1,0)=0` | agrees with the Check | none |
| 1.2 two-grid convergence | same example; a level of size 0 | `C_A=3·(1/3)=1`; bound `1/4 ≥ 0`; factorisation uses only fine-level invertibility | true | none |
| 1.3 `η₀`, polynomial bound, Richardson | `ν=0..3`; `ν=1,10,100`; `A=diag(1,3)`; `A=0` | `1, 1/4, 4/27, 27/256`; `−.1179, −.1739, −.1829 → −.1839`; `2/3 ≤ 3/4`, `4/9 = 4/9` | true | N03 |
| 1.4 Reusken, Loewner bound | `A=diag(1,3)`, `W=3I`; `W=I`, `A=diag(.5,1.5)` | `2/3, 4/9` against `2.3937, 1.6926`; `3/4, 3/8 = Γ·abs(1−Γ)^ν` | true | C04 |
| 2.1 error recursion | Poisson 7/3/1, `N=I/4`, `(1,1)`, `γ=2`; `γ=0` | cycle `(3.0602,…,7.4977,…)`; residual `1.4e−15`; energy norm = radius = `0.3066` | true | none |
| 2.2 coarse-grid bound, recursion | `γ=2, C=1, ζ=1/4`; `ζ=.26` | `z → 0.4995` after 2000 steps, bound `1/2`; overflow at step 38; step ⇔ `Cγ z*^(γ−1) ≤ 1` | true | none |
| 2.2 W-cycle convergence | all `A_ℓ=0` of size 1, `p=r=1`, `N=0` | hypotheses hold with `η=0, C_A=0, C_S=C_p=1`; `M_1=1`, norm `1 > ζ` | README false without invertibility; Lean true | R01 |
| 3.1 Galerkin setting | 1.1 example; `r=(1,0)`; Poisson 7 | `D=[[1,−1],[−1,1]]/6`, norm `1/3`; symmetric part eigenvalue `−0.3604`; `‖A‖=3.8478`, `C_W=1.0396` | true | none |
| 3.2 symmetric two-grid, V-cycle | Poisson 15/7/3/1, `W=4I`, `m=0,1,2` | `C_A=8,4,2`; `.25 ≤ .2963`, `.0832 ≤ .1638`; `.6483 ≤ .8`, `.4263 ≤ .6667`; norm = radius; `m=0` gives 1 | true; optimisation over `α` rederives both branches | none |
| 3.3 one-sided smoothing | Poisson 7/3, `N=I/‖A‖` | `C_A=1.9239`; `.2306 ≤ .2850`, `.0758 ≤ .1576`; `.4802 ≤ .5339`, `.2753 ≤ .3970`; wrong reading `.2055 < .2306` | true | none |
| 4.1 W-cycle from two-grid | Poisson 15/7/3/1 and 31/…/1, `Λ=4`, `m=8,16,32` | TG `.2116,.1435,.1049`; W `.2116,.1442,.1049`; `m=32`: `.1160,.1055,.0720`; `m=8`: `.3436 > 1/4`; `.5796,.3545,.2139,.1499` | true | C04 |
| 4.2 full multigrid recursion | `ζ^r=1/4, c=1`; `ζ^r=1/2` | `e_k/h_k → 0.5`; `15` after 30 levels; `q(c+2K)=K` | true | C01, C02 |
| 5.1 additive Schwarz | Jacobi family; `I₁=(1,1)ᵀ` | `B=I/2`, energy `4` at `(1,1)`; `B=[[1,.5],[.5,.5]]`, energy `2` at `(0,1)` | true | none |
| 5.2 spectral bounds | both families; one space `B₁=A`; `n=0` | `BA=[[3/2,0],[1/2,1/2]]`, eigenvalues `1/2, 3/2`; `K₀=2, K₁=3/2`; `K₀=K₁=1` | true | R01 (second sentence) |
| 5.3 preconditioned CG | Jacobi, `b=(1,0)`, `x₀=0` | `x₁=(1/2,0)`; error ratio² `(1/6)/(2/3)`, ratio `0.5 ≤ 0.5359`; `M=B⁻¹`, `γ=K₀⁻¹`, `Γ=K₁`, `κ=K₀K₁` | true; supplier hypotheses met | none |
| 6.1 Xu–Zikatanov identity | lines at `π/3`; orthogonal lines; `n=0`, `V=0`; fold order | `‖E‖²=1/4`, `c₀=(4/3)(1/4)=1/3`; `0, 0`; `0 = 1−1/(1+0)`; fold is `(I−P_{n−1})⋯(I−P₀)` | true | none |
| 6.2 smoother, two-level identity | `T=[[.5,.3],[0,.5]]`, `V_c=span(1,1)`; `T=2I`; `V_c=V` | `.6720`; `T̄` eigenvalues `.5484, .8616`; `.4450 = 1−1/1.8018`; `T̄=0`; `0` against `1−1/0=1` | true | none |
| 6.3 optimal coarse space | `T=diag(.5,.2,.9)`; `T=2I` | `T̄=diag(.75,.36,.99)`; `.64, .25, .01`; `span e₀` gives `.64`; `T=2I`: `1 = 1−0` | true; index `n−1−n_c` correct | C04 |
| 7.1–7.2 assumptions, additive operator | two lines, `ã=a` and `a/(3/2)`; `N=0`; nonsymmetric `ε` | `{.5,1.5} ⊂ [.5,2.5]`; `{.75,2.25} ⊂ [.75,3.75]`; `‖min(ε,εᵀ)‖ ≤ ‖ε‖` | true | none |
| 7.3 multiplicative operator | same; one space `ã=a/2`; `N=0` | `.25 ≤ .9091`; `.5206 ≤ .9663`; `ω=2`: `E=−I`; `(1−λ)² ≤ 1−λ(2−ω)` | true | none |
| 7.4 colouring | ones(3); tridiagonal of order 4; one column of ones, order 6 | `3 ≤ 3`; `2.618 ≤ 3`; `√6=2.449 > 1` | true | question |
| 8.1 overlapping Schwarz | — | prose; `(1+H/δ)²` and `1+(H/δ)²` agree within a factor 2 | not computable; "sharp" unquantified | C03 |
| 8.2 averaging bounds | `J` unitary; `E=0`; `H=ℝ`, `W=ℝ²` | `EE*=I`; `0 < ‖u‖²`; `EE*=2=c²`; `‖u‖²=⟨E*u,Ju⟩ ≤ ‖E*u‖‖u‖` | true | C01, C03 |

- Source locators checked against the text: 9 of the README's 82, all in XZ (Theorem 4.1 with (4.5)–(4.7) at `XZ line 809`–`XZ line 822`; (4.18) at `XZ line 917`; Theorem 4.4 at `XZ line 920`; Theorem 4.5 with (4.22), (4.26) at `XZ line 931`–`XZ line 965`; the two-level theorem and its constant at `XZ line 1282`–`XZ line 1290`; the optimal coarse space at `XZ line 1380`–`XZ line 1385`; Lemma 6.1 and Theorem 6.3 at `XZ line 1818`, `XZ line 1882`). Content supports 5.1, 6.1, 6.2, 6.3 as stated.
- Library declarations opened at the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d): the 14 `#check` lines elaborate; `LinearMap.IsSymmetric.eigenvalues_antitone` is used at `Mathlib/Analysis/Matrix/Spectrum.lean:64`; no `energyNorm`, `krylov`, `IsPCGIterate`, mesh, Lagrange-space, multigrid or Schwarz declaration exists in either library.
- Cross-roadmap citations resolved: `energyNorm` and `krylov` are character-for-character the definitions of IterativeMethodsForLinearSystems `Suggested.lean` lines 166–167 and 196–197 on main; `IsPCGIterate` is that of KrylovSubspaceMethodsAndOptimalRelaxation `Suggested.lean` lines 552–555 at its open head, and its §6.3 bound has the hypotheses the contract states; GalerkinMethodsAndLagrangeFiniteElements §§2.2, 4.1, 4.2, 5.1, 5.3, 6.2, 6.3 exist at its open head with the content consumed.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean` at the pins: 32 `declaration uses sorry` warnings, nothing else; single `import Mathlib`, no `set_option`, no sorry'd data.
- One-tactic probe on a scratch copy (`simp`, `rfl`, `norm_num`, `positivity` at each of the 32 `sorry`): none closes.
- Elaborated types of all 66 declarations compared with the README: `FiniteDimensional` is kept by every theorem of Layers 6–8; the binders dropped (`DecidableEq` on `energyNorm` and `energyOpNorm`, `FiniteDimensional` on `sweep` and on the assumption predicates of 7.1) are not needed by those definitions; nothing changed.
- Numerical Checks recomputed independently: every value in 1.3, 2.1, 2.2, 3.1–3.3, 4.1, 4.2, 6.2, 7.2–7.4 reproduced to the digits printed.

Overlap check: read GalerkinMethodsAndLagrangeFiniteElements, KrylovSubspaceMethodsAndOptimalRelaxation, IterativeMethodsForLinearSystems (scope sections), and searched EigenvalueApproximationAndAdaptiveFiniteElements, ParabolicAndSpectralGalerkinMethods, ParametricApproximationAndModelReduction for this roadmap's objects; nothing shared (the "Xu–Zikatanov bound" of GalerkinMethodsAndLagrangeFiniteElements §1.3 is the quasi-optimality constant, a different result from the identity of 6.1; preconditioned conjugate gradients stay with KrylovSubspaceMethodsAndOptimalRelaxation Layer 6 and are cited). A search of all open roadmaps and main for multigrid, Schwarz preconditioners, subspace correction, BDDC and FETI found no other owner.

Source independence: 8 passages compared with 1 source (XZ), none shared; largest share BS, 33 of 82 locators; contents not compared with BS (text and table of contents not readable from a legal copy); by the README's own page locators the Hackbusch material is not in source order (1.2 at pp. 294–301 before 2.1 at p. 286; 3.3 at p. 306 after 3.2 at pp. 309–311) and the BS material is split over Layers 4, 5 and 8 with Layers 6–7 from other sources between.

Research link: Layer 6 states the convergence identities of Xu and Zikatanov's 2017 Acta Numerica survey of algebraic multigrid (read, Theorems 4.5 and 5.2–5.6); Layers 7–8 are the Toselli–Widlund (2005) framework behind the BDDC and FETI-DP bounds the README attributes to Mandel–Dohrmann–Tezaur and Li–Widlund. Rests on XZ and the README.

## Not verifiable

- Every locator into Ha, BS and TW (73 of 82), including those of the sampled targets 1.1, 1.3, 2.1, 2.2, 3.1, 4.1, 4.2, 5.1, 5.2, 5.3, 7.2, 8.1, 8.2: the three books are Springer titles behind a paywall; the sources service records them as uncertified, and the operator's local sources hold none of them.
- The printed page numbers of XZ (pp. 610–634) and its Section 5 numbering in the journal: only arXiv v2 was read; its pages run 1–127 and its Section 5 numbers differ by one (second question above).
- That the declarations of `Suggested.lean` agree in name and statement with lean-NASC `NASC/Multilevel.lean`: the repository was not opened.

## Source issues

- **Misprint** in XZ at the sentence before Theorem 4.1, arXiv v2 p. 21 (`XZ line 815`): the source says the spectral radius of the symmetrised error operator is negative exactly when the symmetrised iterator is positive definite; it should be that the spectral radius is less than one; affects nothing.
- **Misprint** in XZ at Section 5.1, arXiv v2 p. 30 (`XZ line 1260`): the source labels an observation with the number 5.12, out of sequence with Lemma 5.1 that follows; it should be Observation 5.1 or carry no equation-style number; affects nothing.

## For the human reviewers

- Licence: the README's "Prior formalization" section says ten statements are proved in lean-NASC `NASC/Multilevel.lean` (Apache-2.0, by the pull request's author) under names `Suggested.lean` reuses, e.g. `bddc_averaging_spectral_bounds`; the repository was not opened.
- Not tested: BS has the largest share of locators (33 of 82); its text and table of contents, and those of Ha and TW, could not be read legally, so wording and arrangement were compared with XZ only.
