# Review of CotangentLagrangian (pull request #6794 at bbe1e28)
Folder: `TauCetiRoadmap/SymplecticGeometry/CotangentLagrangian/`
**Verdict:** accepted

**Summary.** Both previous findings are repaired in this folder: the duplicate Maslov section is withdrawn, and its consumers use the existing inertia-index owner through ModularFunctorsAndAnomalyReconstruction. The relative differential correction and twelve Lean alias replacements preserve the existing targets; the checks pass. There is one small correction and no format note, neither blocking; no additional human decision is needed beyond final approval.

## C01 — The relative Poincaré paragraph still points to two retired declaration names

A reader following §4.1's library references, in `TauCetiRoadmap/SymplecticGeometry/CotangentLagrangian/README.md`, lines 982–983 and 991, cannot find `Convex.extDeriv_fiberwisePoincareHomotopy` or `Convex.exists_contDiffOn_relative_primitive` at the pin. The corresponding results are `IsOpen.extDeriv_fiberwisePoincareHomotopy` and `IsOpen.exists_contDiffOn_relative_primitive` in `TauCeti/Analysis/Calculus/DifferentialForm/Relative/Basic.lean`, lines 334 and 373. They cover the stated convex case, requiring openness and stability under normal scaling. Update these pointers; no mathematical target needs changing. This is a nonblocking citation correction in the paragraph containing the repaired differential formula.

## Previous findings

- R01 — repaired: §2.5 is absent; ModularFunctorsAndAnomalyReconstruction §0.0 cites WrappedFukayaCategoriesDictionary §9.4 for τ and owns the W-model comparison and cocycle application. GeometricTopology no longer consumes the removed section.
- R02 — repaired: the paragraph redefining linear orthogonals and Lagrangians is absent; §2.3 remains their library record, and ModularFunctorsAndAnomalyReconstruction §0.0 cites it.

Earlier C01–C02 and N01–N02 concern the withdrawn section and no longer apply here. N03's twelve deprecated names are replaced; N04's unused standalone anchor and differential notation are repaired. No section or statement present at the merge base was removed.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.1 relative differential | ℝ², Q=x-axis; η=dx+dy; normal scaling | Kη=y; dKη=dy; r*(i*η)=dx; η−r*(i*η)=dy | equal | corrected notation |
| §4.1 ambient vanishing | η=dx∧dy; η=dx | First: Kη=−y dx, dKη=dx∧dy. Second: Kη=0, η−r*(i*η)=0. Both primitives vanish on Q. | equal, including nonzero restriction | target unchanged |
| §3.0a generating-function theorem, Lean line 103 | S(q,Q)=qQ; (q,p)=(2,3) | Mixed Hessian=1; φ(2,3)=(3,−2); φ*(dQ∧dP)=dp∧(−dq)=dq∧dp | correct branch and sign | alias only |
| §4.2 relative Moser, Lean line 181 | Q=S¹×{0}; ω₁=(1+p²)dθ∧dp; g inverse to u+u³/3 | g(4/3)=1; g′(4/3)=1/2; (1+g²)g′=1; g(0)=0 | pullback equals ω₀ | alias only |
| §4.4 point-germ theorem, Lean line 199 | Q=x-axis; ω₁=2dx∧dy; φ(x,y)=(x,y/2) | Both restrictions=0; det dφ=1/2; φ*ω₁=2(1/2)dx∧dy=ω₀ | equal; no derivative-identity promise | alias only |
| §4.5 prescribed derivative, Lean line 221 | Q=point; A=diag(2,1/2); Φ=A | dΦ=A; A*ω=(2·1/2)ω=ω; Φ(0)=0 | prescribed derivative retained | alias only |
| §4.7 Weinstein, Lean line 258 | Unit circle; φ(r,θ)=(θ,(1−r²)/2) | p(1)=0; φ*(dθ∧dp)=r dr∧dθ; at r=2 both evaluate to 2 on (∂r,∂θ) | zero section and form agree | alias only |
| §4.8 coisotropic uniqueness, Lean line 278 | Zero section S¹⊂T*S¹; ω=dθ∧dp, τ=2ω; φ(θ,p)=(θ,p/2) | i*ω=j*τ=0; φ*τ=2(1/2)ω=ω; φ(θ,0)=(θ,0) | equal; compact Lagrangian special case | alias only |

The rows for untouched statements stand as in the previous review, of `108139c`. All six edited theorem types differ only in proofs of smoothness of the same open-set inclusion; Mathlib's deprecated name is a direct alias of its replacement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | DifferentialGeometry §5.4 | yes, main | yes | homotopy identity, regularity and slice naturality |
| §4.1 | GeometricTopology §1.5 | yes, main and head | yes | tubular maps and fibrewise retraction |
| §4.1 | HeegaardFloer §4.1 | yes, main | yes | parameter primitives, time-dependent pullback and local Moser |
| §4.2 | HeegaardFloer §4.1 | yes, main | yes | time-dependent flows and local Moser |
| §4.2 | GeometricTopology §1.5 | yes, main and head | yes | tubular neighbourhoods |
| §4.4 | HeegaardFloer §4.1 | yes, main | yes | time-dependent local flow |
| §4.5 | GeometricTopology §1.5 | yes, main and head | yes | tubular neighbourhoods |
| §4.5 | SmoothBundlesConnections Layers 3 and 5 | yes, main | yes | B3.3 induced connections; B5.0 transport |
| §4.8 | DifferentialGeometry Layer 4 | yes, main | yes | kernel distributions and Frobenius |
| §4.8 | GeometricTopology §1.5 | yes, main and head | yes | tubular neighbourhoods |
| §4.8 | SmoothBundlesConnections §B2.1 | yes, main | yes | smooth dual bundles |

- Source checks: 9 locators across 2 cached legal sources: CannasDaSilvaLSG §4.2, Thm. 6.5, Prop. 6.8, Thms. 7.4, 8.1, 8.4, 8.6, 9.3; Gotay1982 Local Uniqueness Theorem, p. 111 and proof §III, p. 113. The restricted scope of the citations in §§4.4–4.5 remains explicit.
- Library checks: Mathlib `Geometry/Manifold/ContMDiff/Basic.lean`:367–371 (replacement and alias); Tau Ceti `Analysis/Calculus/DifferentialForm/Relative/Basic.lean`:334,373 (the two relative results); full library search finds neither old `Convex` name.
- Signatures and elaboration: all 11 actual declarations checked with `#check @name` on a copy; hypotheses agree with the README. Fresh `lake env lean` succeeds with eight `sorry` warnings only. No new theorem or definition; the earlier padding assessment stands.
- Automatic checks: every supplied check passes, including the targeted build, dependency, section and supplier-gap checks. Fresh dependency and section outputs are reproduced below; no check is set aside.
- Record and scope: all 10 affected units' editorial classifications agree with the diff against the receiving branch; the corrected formula was already the target at line 974. No base layer, id or theorem is removed; the family metadata has `core = true`; the outside-folder diff is empty after the authorized exclusions.
- Consumer and description checks: ModularFunctorsAndAnomalyReconstruction §§0.0 and its supplier list use §2.3, not withdrawn §2.5; GeometricTopology has no remaining §2.5 citation. The description explicitly records the ownership repair and all twelve alias replacements.
- Seeded sample: the changed mathematical prose is §4.1; signature-only changes touch §§3.0a, 4.2, 4.4, 4.5, 4.7 and 4.8. Other sampled targets introduce no new review obligation in this incremental pass.
- Filed text: none found.

Dependency and section outputs:

```text
depcheck: 153 roadmaps, 791 edges, 0 problem(s)
sections: 0 finding(s) against c27207d54e20 (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: read ContactGeometry, HamiltonianReduction and IntegrableSystems on main; IntegrableSystems (#6682), HamiltonianSystems (#480), SymplecticGeometry (#2696 and #6810), and WrappedFukayaCategoriesDictionary (#6810). Cotangent forms and relative symplectic neighbourhoods remain CotangentLagrangian's; ordinary Moser is HeegaardFloer's, contact neighbourhoods ContactGeometry's, action–angle theory IntegrableSystems', reduction HamiltonianReduction's, and the triple inertia index WrappedFukayaCategoriesDictionary §9.4's. No new competing owner is introduced.

Source independence: changed passages only: 1 changed prose passage compared with CannasDaSilvaLSG Prop. 6.8 and the pinned relative-form identity; no copied expression found. The 12 Lean substitutions contain only the replacement library name. CannasDaSilvaLSG has the largest share, 15 of 17 explicit author-name references in the README. No layer was added, removed or reordered, so the previous contents comparison stands.

Research link: Layer 4 is Weinstein's Lagrangian neighbourhood theorem (1971) and Gotay's coisotropic embedding theorem (1982), consumed by FukayaTheory and HeegaardFloer. This rests on the README's sources and downstream consumers. The Maslov addition discussed in the previous review has been withdrawn from this folder.

Scope: mainstream mathematics — the pull request adds §2.5 to a roadmap on `main`; its statement is in Gilmer–Masbaum, Forum Math. 25 (2013) 1067–1106 (journal reference read on the arXiv record of 0912.4706) and Kashiwara–Schapira, Sheaves on Manifolds, Springer 1990, §A.3 (as cited on `main`, not opened). No cited author matches the pull request's author.

The Scope line is retained from the previous report as required for an incremental repair adding no section, target or source; its §2.5 refers to the addition now withdrawn.

## Not verifiable

- Kashiwara–Schapira §A.3 remains an uncertified source boundary of WrappedFukayaCategoriesDictionary §9.4; its text was not reopened. It is no longer a source obligation introduced in this folder.

## Source issues

- none

## For the human reviewers

- none
