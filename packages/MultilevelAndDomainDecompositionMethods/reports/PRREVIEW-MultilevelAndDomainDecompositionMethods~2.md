# Review of MultilevelAndDomainDecompositionMethods (pull request #3324 at 5848e70)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review is repaired (the W-cycle statement of 2.2 now begins "If every level matrix is invertible, then under the smoothing and approximation properties", and 5.2 now says "For positive definite `A` and `Bⱼ`"), and so are its four small corrections and three format notes; the new work recursion of 4.2 and every other statement survived the computed pass, and the README's numerical Checks were reproduced. There are no small corrections and two format notes, neither blocking. Three of the four sources (Hackbusch, Brenner–Scott, Toselli–Widlund) are behind a paywall, so 75 of the 84 locators were not checked against the text; that, and the reuse of the author's own formalisation, are left to the human reviewers.

## N01 — `le_of_wCycle_recursion` is a scalar lemma that the module docstring does not list with the other reductions

The docstring of `Suggested.lean` names `fullMultigrid_dyadic_error_le`, `fullMultigrid_work_le`, `energyOpNorm_multigridMatrix_le_of_twoGrid` and `bddc_averaging_spectral_bounds` as statements that mention no mesh. `le_of_wCycle_recursion` (2.2) likewise mentions none of the roadmap's objects; it is the scalar step of `norm_multigridMatrix_le_of_wCycle`. One clause saying so would let a reader tell it from a headline.

## N02 — The docstring of `norm_twoGridMatrix_le` omits the invertibility hypothesis its signature and the README carry

The docstring says "Under the smoothing and approximation properties"; the signature has `hunit : ∀ ℓ, IsUnit (H.A ℓ)` and the README bullet of 1.2 says "If every level matrix is invertible". Adding the clause to the docstring makes the three agree.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 two-grid matrix | `A=[[2,−1],[−1,2]]`, `p=(1,1)ᵀ`, `N=I/3` | `I − p A_c⁻¹ r A` has norm 1; `S` kills `(1,−1)`, so `M^TG(1,0)=0` | agrees with the Check | none |
| 1.2 two-grid convergence | same; empty level; `C_A<0`; fine `A=0` | `D=[[1,−1],[−1,1]]/6`, `C_A=3·(1/3)=1`; bound `1/4 ≥ 0`; `C_A<0` vacuous; `A=0` gives norm 1 against 0 | true; invertibility needed | N02 |
| 1.3 `η₀`, polynomial bound, asymptotics, Richardson | `ν=0,1,2`; `A=diag(1,3)`; size 0 | `0^0=1` so `η₀(0)=1`; `1/4`, `4/27`; `2/3 ≤ 3/4`, `4/9=4/9`; `ν²(η₀−1/(eν)) → −1/(2e)`, `−0.1179` at 1 | true | none |
| 1.4 Reusken; Loewner bound | `B=I−2W⁻¹A`; `W=1,A=3`; `W=1,A=−1`; `ν=0` | Reusken's `2^(ν+1)√(2/(πν))` gives `√(2/(πν))‖W‖`; `3·2^ν` equals bound; `2^ν > η₀(ν)`; `‖A‖ ≤ Γ‖W‖` | true; `0 ≤ γ` is needed | none |
| 2.1 error recursion | Poisson 7/3/1, `N=I/4`, `(1,1)`, `γ=2`; `γ=0` | cycle `(3.0602, 5.3817, 6.9136, 7.4977, …)`; energy norm = radius = `0.3066`; `γ=0` gives `S^ν₂ S^ν₁` both sides | true | none |
| 2.2 coarse-grid bound; recursion; W-cycle | `γ=2,C=1,ζ=1/4`; all `A_ℓ=0` of size 1 | `z → 0.4995 ≤ 1/2`; step ⇔ `C Z^(γ−1) ≤ 1/γ`; without invertibility `M_1=1` | true with the invertibility clause now in the README | N01 |
| 3.1 energy projection; weighted approximation | 1.1 example; `r=(1,0)`; Poisson 7 | `D` norm `1/3`; symmetric part eigenvalue `−0.3604`; `‖A‖=3.8478`, `C_W=1.0396`; `C_W ≥ 1` forced | true | none |
| 3.2 symmetric two-grid; V-cycle | Poisson 15/7/3/1, `W=4I`, `m=1,2`; rank-one `Q`; `C_A=1+ν` | `C_A=8,4,2`; `0.25 ≤ 0.2963`, `0.0832 ≤ 0.1638`; `0.6483 ≤ 0.8`, `0.4263 ≤ 0.6667`; branches meet at `(ν/(ν+1))^ν` | true; both branches rederived as the concave envelope of `(1−1/t)^ν` | none |
| 3.3 one-sided smoothing | Poisson 7/3, `N=I/‖A‖` | `C_A=1.9239`; `0.2306 ≤ 0.2850`, `0.0758 ≤ 0.1576`; `0.4802 ≤ 0.5339`, `0.2753 ≤ 0.3970` | true | none |
| 4.1 W-cycle from two-grid | Poisson 15/7/3/1, `Λ=4`, `m=8,16,32`; 31/…/1; `γ=1` | TG `0.2116, 0.1435, 0.1049`, `ζ=0.3041`; W `0.2116, 0.1442, 0.1049`; `m=8`: `0.3436 > 1/4`; `0.5796, 0.3545, 0.2139, 0.1499` | true; `ζ−ζ^γ+ζ^γ=ζ` | none |
| 4.2 error recursion | `ζ^r=1/4, c=1`; `ζ^r=1/2` | `q(c+2K)=K` with `K=cq/(1−2q)`; ratio 15 after 30 levels | true | none |
| 4.2 work recursion | `n_k=4^k`, `C=c_n=r=1`, `p=2`; `p=4` | `W_k/n_k → 2.0000`, `Ŵ_k/n_k → 2.6667`; bounds `4/(4−p)=2`, `16/(3·2)=8/3`; `p=4`: `(k+1)4^k` | true; both bounds rederived by unrolling | none |
| 5.1 additive Schwarz | Jacobi family; `I₁=(1,1)ᵀ` | `B=[[1,1/2],[1/2,1/2]]`, `B⁻¹=[[2,−2],[−2,4]]`, energy `2` at `(0,1)`; Jacobi `4` at `(1,1)` | true | none |
| 5.2 spectral bounds | both families; `n=0` | `BA=[[3/2,0],[1/2,1/2]]`, eigenvalues `1/2, 3/2`; `K₀=2, K₁=3/2`; empty spectrum at `n=0` | true | none |
| 5.3 preconditioned CG | Jacobi, `b=(1,0)`, `x₀=0`; `n=0` | `x₁=(1/2,0)`; error² `(1/6)/(2/3)`, ratio `0.5 ≤ 0.5359`; `M=B⁻¹`, `γ=K₀⁻¹`, `Γ=K₁`, `κ=K₀K₁` | true; supplier hypotheses met | none |
| 6.1 Xu–Zikatanov identity | lines at `π/3`; `n=0`, `V=0`; fold order | `‖E‖²=1/4=1−1/(1+1/3)`; `sSup ∅=0`, `0=1−1/1`; fold is `(I−P_{n−1})⋯(I−P₀)` | true; matches `XZ line 931`–`XZ line 965` | none |
| 6.2 smoother criterion; two-level identity | `T=[[.5,.3],[0,.5]]`, `V_c=span(1,1)`; `V_c=V`; `V=0` | `‖I−T‖=0.6720`; `T̄=[[.75,.15],[.15,.66]]`, eigenvalues `0.5484, 0.8616`; `⟨T̄w,w⟩=0.555`, `0.445=1−1/1.8018` | true; `K` is the inverse of the least compression eigenvalue | none |
| 6.3 optimal coarse space | `T=diag(.5,.2,.9)`; `n_c=0` | `T̄=diag(.75,.36,.99)`; `0.64, 0.25, 0.01`; `n_c=0` gives `1−μ_min` at index `n−1` | true for every `T` (Courant–Fischer) | none |
| 7.1–7.2 assumptions, additive operator | two lines, `ã=a` and `a/(3/2)`; `N=0`; `C₀=0` | `{1/2,3/2} ⊂ [1/2,5/2]`; `{3/4,9/4} ⊂ [3/4,15/4]`; `‖Pᵢu‖ ≤ ω‖u‖`; `C₀=0` forces `V=0` | true | none |
| 7.3 multiplicative operator | two lines; `N=0`, `ã₀=t·a` | `0.25 ≤ 0.9091`; `0.5206 ≤ 0.9663`; `N=0`: `(1−1/t)²` equals the bound | true, attained | none |
| 7.4 colouring | all-ones order 3; tridiagonal order 4; one column of ones | `3 ≤ 3`; `1+2cos(π/5)=2.618 ≤ 3`; `√6 > 1` | true (`‖ε‖₂ ≤ ‖ε‖_∞` for symmetric `ε`) | none |
| 8.1, 8.3 condition number bounds | — | prose targets on carriers not at the pins; `(1+H/δ)²` and `1+(H/δ)²` agree within a factor 2 | not computable | none |
| 8.2 averaging bounds | `J` unitary; `E=0`; `J u=(u,0)`, `E w=w₀+w₁`; `c<0` | `‖u‖²=⟨Ju,E*u⟩ ≤ ‖u‖‖E*u‖`; `EE*=2=c²`; `c<0` forces `H=0` | true | none |

- Earlier remarks: R01 repaired (2.2 and 5.2, quoted in the summary); C01 repaired (docstring names the Layer 4 and Layer 8 headlines and the missing carriers); C02 repaired (`fullMultigrid_work_le`); C03 repaired (sharpness of the linear bound is a quantified target in 8.1, the logarithmic lower bounds are in the boundary list); C04 repaired (6.3 for every `T`, `Γ < 2` dropped, `γ ≥ 1`); N01–N03 repaired.
- Source locators checked against the text: 9 of 84, all in XZ (Theorem 4.1 with (4.5)–(4.7) at `XZ line 809`–`XZ line 822`; (4.18) at `XZ line 917`; Theorem 4.4 at `XZ line 920`; Theorem 4.5 with (4.22), (4.26) at `XZ line 931`–`XZ line 965`; the two-level theorem at `XZ line 1282`–`XZ line 1290`; the optimal coarse space at `XZ line 1380`–`XZ line 1385`; Lemma 6.1 and Theorem 6.3 at `XZ line 1818`, `XZ line 1882`).
- Library at the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d): the 13 `#check` lines elaborate; no `energyNorm`, `IsPCGIterate`, multigrid or additive Schwarz declaration in either library.
- Cross-roadmap citations resolved: `energyNorm` and `krylov` equal IterativeMethodsForLinearSystems `Suggested.lean` lines 166–167 and 196–197 on main; `IsPCGIterate` equals KrylovSubspaceMethodsAndOptimalRelaxation `Suggested.lean` lines 552–555 at its open head, and its §6.3 has the hypotheses the contract states; GalerkinMethodsAndLagrangeFiniteElements §§2.2, 4.1, 4.2, 5.1, 5.3, 6.2, 6.3 exist at its open head.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 33 `declaration uses sorry` warnings and nothing else; single `import Mathlib`, no `set_option`, no sorry'd data.
- One-tactic probe on a copy (`rfl`, `simp`, `norm_num`, `positivity`, `infer_instance` at each of the 33 `sorry`): none closes.
- Elaborated types of all declarations compared with the README: every theorem of Layers 6–8 keeps `FiniteDimensional`; the binders dropped from definitions (`DecidableEq` on the two norms, `FiniteDimensional` on `sweep` and the predicates of 7.1) are not needed there; nothing changed.

Overlap check: read GalerkinMethodsAndLagrangeFiniteElements, KrylovSubspaceMethodsAndOptimalRelaxation, IterativeMethodsForLinearSystems (scope sections), and searched every open roadmap and main for multigrid, Schwarz preconditioners, subspace correction, BDDC and FETI; nothing shared (preconditioned conjugate gradients stay with KrylovSubspaceMethodsAndOptimalRelaxation Layer 6 and are cited; the only other hits are downstream-consumer lines of FiniteDifferenceStabilityAndMethodOfLines and BoundaryIntegralEquationsAndBoundaryElements, which own none of these objects).

Source independence: 8 passages compared with 1 source (XZ), none shared; largest share BS, 34 of 84 locators; contents not compared with BS (text and table of contents not readable from a legal copy); by the README's own locators BS §§6.2–6.6 fall in one section (4.1), §7.1 is spread over 5.1–5.3, §§7.5–7.8 fall in 8.2, §§7.2–7.3 are excluded, and Layers 6–7 from other sources stand between.

Research link: Layer 6 states the convergence identities of Xu and Zikatanov's 2017 Acta Numerica survey of algebraic multigrid (read, Theorems 4.5, 5.2, 5.5 of the preprint); Layers 7–8 are the Toselli–Widlund (2005) framework behind the BDDC and FETI-DP bounds the README attributes to Mandel–Dohrmann–Tezaur and Li–Widlund. Rests on XZ and the README.

## Not verifiable

- Every locator into Ha, BS and TW (75 of 84), including those of the sampled targets 1.2, 1.3, 1.4, 2.2, 3.1, 3.2, 4.1, 5.1 (BS and TW parts), 5.2, 5.3, 7.1, 7.3, 8.2, 8.3: the three books are Springer titles behind a paywall, recorded as uncertified, and the operator's local sources hold none of them.
- The printed page numbers of XZ (pp. 610–634), its Section 5 numbering in the journal and the part label "(a)" of Theorem 4.1: only arXiv v2 was read, where the Section 5 numbers are one lower and the parts are numbered 1 and 2; the References entry says the journal numbering differs.
- Two statements the README makes about TW: that p. 70 prints `K > k` (8.1), and that Lemma 2.10 assumes the row count and not the colouring (7.4).
- That the declarations of `Suggested.lean` agree in name and statement with lean-NASC `NASC/Multilevel.lean`: the repository was not opened.

## Source issues

- **Misprint** in XZ at the sentence before Theorem 4.1, arXiv v2 p. 21 (`XZ line 815`): the source says the spectral radius of the symmetrised error operator is negative exactly when the symmetrised iterator is positive definite; it should be that the spectral radius is less than one; affects nothing.
- **Misprint** in XZ at Section 5.1, arXiv v2 p. 30 (`XZ line 1260`): the source labels an observation with the number 5.12, out of sequence with Lemma 5.1 that follows; it should be Observation 5.1 or carry no equation-style number; affects nothing.

## For the human reviewers

- Licence: the README's "Prior formalization" section says ten statements are proved in lean-NASC `NASC/Multilevel.lean` (Apache-2.0, by the pull request's author), some under names `Suggested.lean` reuses, e.g. `bddc_averaging_spectral_bounds`; the repository was not opened.
- Not tested: BS has the largest share of locators (34 of 84); its text and table of contents, and those of Ha and TW, could not be read legally, so wording and arrangement were compared with XZ only.
