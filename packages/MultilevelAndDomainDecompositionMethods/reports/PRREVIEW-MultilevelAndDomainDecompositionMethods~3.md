# Review of MultilevelAndDomainDecompositionMethods (pull request #3324 at 716c11a)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 44 lines changed since `5848e70`; the previous review had no findings, and its two format notes are both repaired (the module docstring now describes `le_of_wCycle_recursion` as a scalar lemma, and the docstring of `norm_twoGridMatrix_le` now carries the invertibility hypothesis). The remaining changes turn the names of two supplier roadmaps into links, which resolve on main, and add a remark on a misprint in Xu–Zikatanov, which the source confirms. There are no small corrections and no format notes. As before, three of the four sources are behind a paywall, and that and the reuse of the author's own formalisation are left to the human reviewers.

## Previous findings

- N01 — repaired: the module docstring of `Suggested.lean` now says "Likewise `le_of_wCycle_recursion` (2.2) is a scalar lemma that mentions none of the roadmap's objects: it is the scalar step of `norm_multigridMatrix_le_of_wCycle`." The signature has only `γ`, `C`, `ζ` and a real sequence.
- N02 — repaired: the docstring of `norm_twoGridMatrix_le` now begins "If every level matrix is invertible, then under the smoothing and approximation properties", as the signature (`hunit`) and the README bullet of 1.2 do.

(The previous report had no finding R01 and no small correction.)

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 two-grid convergence (docstring changed) | `A=[[2,−1],[−1,2]]`, `p=(1,1)ᵀ`, `r=pᵀ`, `N=I/3`, `ν=1`; all matrices `0` of size 1 | `A_c=2`, `A⁻¹−pA_c⁻¹r=[[1,−1],[−1,1]]/6`, `C_A=3·(1/3)=1`; `M^TG=0 ≤ 2/9`. Zero case: `C_A=η=0`, `M^TG=1 > 0` | true; invertibility needed, now in docstring, signature and README | none |
| 6.2 smoother criterion (locator remark added) | scalar `T=1/2, 2, 3` | `T̄=3/4, 0, −3`; `‖I−T‖=1/2, 1, 2`; `ρ(I−T̄)=‖I−T‖²=1/4, 1, 4`, never negative | true; the source's "< 0" is a misprint for "< 1", as the README now says | none |
| 2.2 W-cycle recursion (docstring cites it) | `γ=2, C=1, ζ=1/4` | threshold `(1/2)(2)^(−1)=1/4`; `z=0, .25, .3125, .3477, … → 1/2 = γζ/(γ−1) < 1` | true | none |

All other rows stand as in the previous review, of `5848e70`: no statement was changed.

- Source locators checked against the text: 1 in the changed passages (the sentence before Theorem 4.1 at `XZ line 815`, with (4.5)–(4.7) at `XZ line 809`–`XZ line 822`).
- Cross-roadmap citations resolved: the two new link targets, KrylovSubspaceMethodsAndOptimalRelaxation and GalerkinMethodsAndLagrangeFiniteElements, are now on main; their §§6.1, 6.3 and §§2.2, 4.1, 4.2, 5.1, 5.3, 6.2, 6.3 exist there with the cited subjects; `IsPCGIterate` equals `Suggested.lean` lines 551–554 of the former on main, and its §6.3 bound has the hypotheses the contract states; `energyNorm` and `krylov` equal IterativeMethodsForLinearSystems `Suggested.lean` lines 166–167 and 196–197 on main.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 33 `declaration uses sorry` warnings, no error; single `import Mathlib`, no `set_option`.
- The pull request's title and description read against this head: "Suppliers, on main" now holds for all three; 33 `sorry` and three proved Checks agree with the file; nothing the change touches is misdescribed.
- No declaration's statement changed, so the elaborated types and the one-tactic probe stand as in the previous review.

Overlap check: read GalerkinMethodsAndLagrangeFiniteElements, KrylovSubspaceMethodsAndOptimalRelaxation, IterativeMethodsForLinearSystems (the sections cited); nothing shared (preconditioned conjugate gradients stay with KrylovSubspaceMethodsAndOptimalRelaxation Layer 6 and are cited); the change adds no object.

Source independence: changed passages only: 1 passage compared with 1 source (XZ), none shared; largest share BS, 34 of 84 locators; contents not compared with BS (text and table of contents not readable from a legal copy); the diff adds, removes and reorders no layer.

Research link: Layer 6 states the convergence identities of Xu and Zikatanov's 2017 Acta Numerica survey of algebraic multigrid (read, Theorems 4.5, 5.2, 5.5 of the preprint); Layers 7–8 are the Toselli–Widlund (2005) framework behind the BDDC and FETI-DP bounds the README attributes to Mandel–Dohrmann–Tezaur and Li–Widlund. Rests on XZ and the README.

## Not verifiable

- Every locator into Ha, BS and TW (75 of 84), including those of the sampled targets 1.2, 1.3, 2.2, 3.1, 3.2, 4.1, 5.1 (BS and TW parts), 5.3, 7.1, 7.3, 8.3: the three books are Springer titles behind a paywall and the operator's local sources hold none of them. None is in a changed passage.
- The printed page of XZ (p. 610) and the part label "(a)" of Theorem 4.1 in the changed bullet of 6.2: only arXiv v2 was read, where the parts are numbered 1 and 2; the References entry says the journal numbering differs.
- That the declarations of `Suggested.lean` agree in name and statement with lean-NASC `NASC/Multilevel.lean`: the repository was not opened.

## Source issues

- **Misprint** in XZ at the sentence before Theorem 4.1, arXiv v2 p. 21 (`XZ line 815`): the source says the spectral radius of the symmetrised error operator is negative exactly when the symmetrised iterator is positive definite; it should be that the spectral radius is less than one; affects nothing.
- **Misprint** in XZ at Section 5.1, arXiv v2 p. 30 (`XZ line 1260`): the source labels an observation with the number 5.12, out of sequence with Lemma 5.1 that follows; it should be Observation 5.1 or carry no equation-style number; affects nothing.

## For the human reviewers

- Licence: the README's "Prior formalization" section says ten statements are proved in lean-NASC `NASC/Multilevel.lean` (Apache-2.0, by the pull request's author), some under names `Suggested.lean` reuses, e.g. `bddc_averaging_spectral_bounds`; the repository was not opened.
- Not tested: BS has the largest share of locators (34 of 84); its text and table of contents, and those of Ha and TW, could not be read legally, so wording and arrangement were compared with XZ only.
