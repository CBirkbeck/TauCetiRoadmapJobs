<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36219#issuecomment-7774565850 -->
Review (claude) of 3e4d34e

Verdict: accepted

**Source independence:** 33 passages compared with 11 sources (SZ24, CVZ24, CC21, Hei12, HSVZ22, Hit92, Fre99, Hum26, KS15, Car11, KR24), none shared beyond formulas and definitions that can be written one way; largest share SZ24, 30 of 139 locators; contents compared with SZ24 (its sections 1–7: introduction, preliminaries, structure over the regular region, two singularity sections, classification, questions): independent, the eight layers correspond to no run of them.

**Research link:** Layers 1, 3, 4 and 5 are the vocabulary of the classification of gravitational instantons (Sun–Zhang 2024) and of the ALG and ALG* Torelli theorems (Chen–Viaclovsky–Zhang 2024); Layers 2 and 7 that of Kottke–Rochon's L²-cohomology of the Nakajima metric; Layer 6 that of Humbert's entropy rigidity. Rests on the README's Downstream consumers and the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no statement, Check, route or convention was found false, no supplier citation fails to resolve, and `Suggested.lean` elaborates with `sorry` as its only warning. Every witness of the Conventions and every Check of the sampled sections was recomputed and agrees; the fifteen sampled targets were read against their sources at the locators, and the three places where the README departs from a source (the ALG* involution, the translation part of special-coordinate monodromy, the period of the monopole circle) are departures in which the README is right. There are three small corrections (two reasons in the Lean module docstring that the pinned library contradicts, and two attributions to sources) and one format note, none blocking.

There are no findings.

## C01 — Two of the module docstring's reasons for "not statable" say the pinned library lacks carriers that it has

A reader of `Suggested.lean` is told that the Gibbons–Hawking construction cannot be stated because "the pins have topological principal bundles (`TauCeti.PrincipalBundle`) but no smooth principal circle bundle with a connection 1-form", and that the quaternion-Kähler structure cannot be stated because "the pins have no smooth subbundle of the endomorphism bundle". Both sentences are contradicted by the pin. The pinned Tau Ceti declares `TauCeti.PrincipalBundle.IsConnectionForm` in `TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection.lean`: a smooth `𝔤`-valued one-form on `TauCeti.ManifoldTotalSpace G P` for a `ContMDiffFiberBundle ∞ G P IB IG` with fibrewise right actions, reproducing the generators and equivariant; this is the carrier SmoothBundlesConnections B3.1 names, and the README itself cites B3.1 for the connection `θ`. It also declares `TauCeti.HasLocalContMDiffSubbundleFrames` in `TauCeti/Geometry/Manifold/VectorBundle/Subbundle.lean`, a smooth-subbundle predicate for a family of subspaces `V : Π x, Submodule 𝕜' (E x)` of any smooth vector bundle, which applies to `E x = T_xM →L[ℝ] T_xM`.

The smallest change is to replace the two reasons by ones that hold. For §3.1: the headline asks that the triple be hyperkähler for `V g + V⁻¹θ²`, and the pins have neither that metric on the total space nor the pointwise notion of §0.2 and §1.2, so the statement would need a metric and three complex structures built with their smoothness proofs. For §6.1–§6.2: the pins have no Riemannian manifold `ℍH^m` (the ball with `g_ℍ𝔹` is the supplier section this package adds, not a declaration), and no notion of a subbundle parallel for an induced connection. The docstring's first reason (the level of a triple of moment maps carries no smooth group action at the pins; `levelSubMulAction` exists only for `TauCeti.SmoothTwoForm.IsEquivariantMomentMap`, in `TauCeti/Geometry/Symplectic/Hamiltonian/Reduction/ReducedSpace.lean`) was checked and stands.

## C02 — The comparison with Sun–Zhang's ALG* model attributes to them a circle of length 1 that their definition does not state

In §4.6 (the parenthesis after the definition, lines 744–747) the sentence "its potential 2ν·log r, over a circle factor of length 1 so that the bundle has degree 2ν" reads as a description of SZ24, Definition 6.12. That definition gives the base `S¹ × ℝ² ∖ K`, the potential `k·log r` and nothing about the length of the circle (SZ24 line 2056). The length is the roadmap's inference, and a correct one: the flux of `∗d(k log r)` through the torus is `2πk·ℓ`, so the bundle has degree `k` exactly when `ℓ = 1`; with `ℓ = 1` the README's values `L = (2π)^(−1/2)` and `κ₀ = −(ν/π) log 2π` follow (`V' = 2πV = 2πκ₀ + 2ν log 2π + 2ν log r'`, recomputed). Say that the length 1 is forced by integrality of the degree rather than stated by the source.

## C03 — The parallel condition in the definition of a quaternion-Kähler structure has no witness among the sources that were read

§6.1 (line 976) cites "Hum26 §2.3.2; Sal82 §1 and Bes87 Chapter 14, uncertified" for the definition, and the References say that the works not read "are cited only for theorems this roadmap does not state, or beside an open witness". Hum26 §2.3.2 gives the local structures `J₁, J₂, J₃ = J₁J₂` compatible with the metric, the bundle `Q = Span(J₁, J₂, J₃)` and its metric (Hum26 lines 636–645), and does not say that `Q` is parallel; it remarks only that the `J_i` need not be. So the clause that makes the definition what it is rests on Sal82 and Bes87 alone. The definition is the standard one and nothing is wrong with it; the two sentences should say which clause comes from which source (the local frames and `Q` from Hum26, the parallel condition from Sal82 §1 and Bes87 Chapter 14), and the sentence in the References should allow for it.

## N01 — "uncertified" is a word of the source manifest, not of the literature

It appears in §2.2, §6.1, §7.1, §7.3 and the References. A reader a year from now cannot tell what it means; "cited by locator, text not consulted" says it.

## Questions for the author

- With `TauCeti.PrincipalBundle.IsConnectionForm` at the pin, is the closedness criterion of §3.1 (the three forms `dx_i ∧ θ + V dx_j ∧ dx_k` on the total space are closed exactly when `dθ = π*(∗dV)`) statable in `Suggested.lean` as a statement about forms alone? I could not try it: the object files of the principal-bundle modules are not built on this machine, and the statement needs the wedge, pullback and Hodge-star interfaces of `TauCeti.SmoothForm` together over an open subset of `ℝ³`. If it is statable in a few lines it is the form-level half of headline 3 and belongs in the file; if not, the docstring should give that reason (C01).

## Verified sound

**Elaboration.** `lake env lean` on `packages/HyperkahlerAndQuaternionKahlerGeometryDictionary/Suggested.lean` from the content repository: three `declaration uses sorry` warnings (the three theorems), no error, no other warning. No `set_option`, no `lemma`, no sorry'd data, no bare `import Mathlib`, four `TauCeti.*` module imports, all present at the pin. The elaborated types of the eight declarations were compared with the README statements: no section binder is lost; `IsHyperkahler` and the closed-triple criterion carry `[RiemannianBundle]` and `[IsContMDiffRiemannianBundle I ∞ E]` explicitly, the Ricci statement adds `[T2Space M]` (required by `CovariantDerivative.ricciTensor`), and the generality (any model with corners) is the one the README's Conventions state.

**Padding probe.** Each of the three sorried theorems was tried with `rfl`, `simp`, `infer_instance` and `exact?` on a copy: all twelve attempts fail. None restates a definition, mirrors a Check or treats a boundary case.

**Headline theorems.** From the Summary: (1) closed triples and Ricci-flatness: stated (`isHyperkahler_iff_isClosed_kahlerTwoForm`, `IsHyperkahler.ricciTensor_eq_zero`); (2) the hyperkähler quotient and the ADHM quotient: the freeness statement is stated (`ADHMData.eq_one_of_unitaryAction_eq`), the quotient is named in the docstring as not statable, with a reason that holds at the pin; (3) Gibbons–Hawking: named as not statable (reason to be corrected, C01).

**Library names.** All 60 backticked library names of the README and the Lean docstring were opened in the pinned sources, each at its namespace. Among them: Mathlib `CovariantDerivative.leviCivitaConnection` (`Mathlib/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita.lean`, defined by the Koszul formula with no Hausdorff hypothesis), `MulAction.instChartedSpaceQuotient`, `InnerProductSpace.HarmonicOnNhd`, `IsZLattice`, `Matrix.unitaryGroup`; Tau Ceti `TauCeti.SmoothAlmostComplexStructure.kahlerTwoForm` (`TauCeti/Geometry/Manifold/Riemannian/AlmostComplex.lean`; its docstring gives `ω_x(u, w) = ⟪J_x u, w⟫`, the README's convention), `TauCeti.SmoothTwoForm.Compatible.isKahler_iff_leviCivita_hom_eq_zero` (`…/Symplectic/Manifold/Kahler/Connection.lean`, stated over any model with corners), `TauCeti.SmoothAlmostComplexStructure.isInvolutiveComplexDistribution_eigenspace_neg_I_iff`, `CovariantDerivative.hom`, `CovariantDerivative.ricciTensor`, `CovariantDerivative.continuousMultilinearMap`, `CovariantDerivative.iteratedCovariantDerivative`, `Bundle.ContMDiffRiemannianMetric.riemannCurvatureNorm` (the operator norm of the Riemann tensor on the fourfold Hilbert tensor product, that is the sum over all orthonormal indices, as the README says), `Bundle.ContMDiffRiemannianMetric.quotient`, `TauCeti.SmoothForm.descend` and `addDescend`, `TauCeti.instIsManifoldQuotient` and `instIsManifoldAddQuotient` (the latter by `to_additive`), `TauCeti.regularLevelChartedSpace`, `TauCeti.isManifold_regularLevel`, `TauCeti.SmoothForm.descendedForm`, `TauCeti.SmoothTwoForm.isSymplectic_descendedForm_iff`, `Orientation.hodgeStar` (Tau Ceti, `TauCeti/Analysis/InnerProductSpace/HodgeStar/Basic.lean`), `TauCeti.selfDualSubspace`, `TauCeti.SmoothForm.selfDualForms`, `Quaternion.toComplexMatrix`, `TauCeti.isCompact_unitary_quaternion`, `TauCeti.quaternionUnitaryIsometry`. None is missing. The seven backticked names the README presents as its own are all declared in `Suggested.lean`. No library declaration states the closed-triple criterion, Ricci-flatness of a hyperkähler metric, or anything on ADHM data (searched by object: three parallel structures, `kahlerTwoForm … IsClosed`, `unitaryGroup` fixed points).

**Sampled sources (15 targets).** Read at the locator in each case:

- 0.1: Hit92 §3.1 (`Sp(n)` the stabiliser of the three forms, `GL(n, ℍ)` of the three structures; line 240).
- 1.2: SZ24 §2.4, Definitions 2.9 and 2.10 (lines 341–353: `ω_α ∧ ω_β = 2Q_αβ dvol₀`, the metric with volume `det(Q)^(1/3) dvol₀`, normalised matrix the identity); CVZ24 Definition 1.1 and the remark after (1.1) (lines 19–27).
- 1.3: Hit92 §2.1 (line 154).
- 2.1: Hit92 §3.3, §3.6, §3.9 (lines 265, 293, 341).
- 3.2: SZ24 Remark 6.10 (line 2024); Hit92 §2.4 (line 217).
- 4.2: CC21 Definition 2.1 (bounded domain, `E` over `{r ≥ R}`); SZ24 §6.4 (line 2011, measured with `g`, "for some ε"); CVZ24 (1.2)–(1.3), Definitions 1.3 and 1.8 with `s = rV^(1/2)` defined before it (line 139); Hei12 Definition 1.4(ii).
- 4.3: CC21 §2, model 1.
- 4.6: CVZ24 (2.1)–(2.10) and the rescaling after them, Definition 1.8; SZ24 Definition 6.12 and Remark 6.14. Every formula of the README agrees with CVZ24 (`σ₁, σ₂, σ₃`, `Θ`, `V`, the bound on `R`, `ι`).
- 4.8: HSVZ22 §2.1 (degree-`b` nilmanifolds, line 573), §2.2 and (2.19) (lines 597–601, area `A` free); SZ24 Definition 6.16 (area `2π`, `V = bz`).
- 4.9: SZ24 §6.4, Definitions 6.8, 6.11, 6.12, 6.15, 6.16.
- 5.1: Fre99 Definition 1.1, (1.3)–(1.7), Remarks 1.17–1.20 and 1.35; SZ24 Definition 3.8 and Example 3.12.
- 5.2: Fre99 Definition 1.37, Proposition 1.38(a)–(c), (1.11)–(1.16); SZ24 (3.5), Remark 3.10.
- 6.1, 6.2: Hum26 §2.3.2, (2.20) (the opposite sign of `R`), (2.24), (2.27).
- 7.2: KS15 (1.1)–(1.3), the inner product `−½ tr` (line 116), Definition 2.6 and the rescaling after it, (2.38), (2.53); Hit92 §7.1.

Also read, outside the sample: KS15 Definitions 2.7, 2.9, 2.10, (2.39)–(2.42), (2.54), (2.55); Car11 §2 and §2.1; CC21 §2 models 2–6; KR24 §4 (4.1) and the `n = 2` remark; NY03 §3.1 and the ADHM description in §3.3. No locator flagged by the author as unverified exists in the manifest; the five uncertified works were not read (below).

**Adversarial table** (sampled targets, headline theorems, conventions; values computed here).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conv.: Kähler forms of ℍ | `ω_A(u,v) = ⟨Au, v⟩` on basis pairs | `ω_I(1,i)=1, ω_I(j,k)=1; ω_J(1,j)=1, ω_J(i,k)=⟨−k,k⟩=−1; ω_K(1,k)=1, ω_K(i,j)=⟨j,j⟩=1` | `e⁰¹+e²³, e⁰²−e¹³, e⁰³+e¹²`, all self-dual | none |
| Conv.: `σ = ω_J + iω_K` of type (2,0) | `σ(Iu, v)` | `g(JIu,v) + i g(KIu,v) = −ω_K + iω_J = iσ` | holds | none |
| Conv.: moment map of `q ↦ qe^(it)` | `q = 1`; differential | `dμ_a(v) = Re(i q̄ e_a v)` from both sides; `μ(1) = −i/2`; `\|μ\| = ½\|q\|²` | holds | none |
| Conv.: Gibbons–Hawking witness | `y = ½qiq̄` at `q = 1` on `1, i, j, k` | `dy = i, 0, −k, j`, so `dy₁=dx₀, dy₂=dx₃, dy₃=−dx₂`; volume form `+dx⁰¹²³`; `(ω₁,ω₂,ω₃) = (e⁰¹+e²³, e⁰²−e¹³, e⁰³+e¹²)` | holds | none |
| Conv.: `\|Rm\|²` of `Sⁿ` | `R_ijkl = δ_ik δ_jl − δ_il δ_jk` | `2n(n−1)`; 24 for `n=4`; 6 over `i<j, k<l` | holds | none |
| 0.1 forms determine structure | `ω_K(Iu,v)`, `ω_I(Ju,v)`, `ω_J(Ku,v)` | `g(Ju,v)`, `g(Ku,v)`, `g(Iu,v)`; on ℍ `ω_J♭(1) = e² = ω_K♭(i)` | `I = (ω_K♭)⁻¹ω_J♭` etc. | none |
| 0.1 right multiplications | forms of `R_i, R_j, R_k` | `e⁰¹−e²³, e⁰²+e¹³, e⁰³−e¹²`; `R_iR_j = −R_k` | anti-self-dual, not standard | none |
| 0.1 `(aI+bJ+cK)²` | `(I+J)²`; commuting pair `(I+I)²` | `−2`; `−4 ≠ −2` | anticommutation needed | none |
| 0.2 scaling and `GL(3)` | `cω`; `A ∈ GL(3)` | `Q ↦ c²Q`, volume `× c²`, metric `× c`; `AQAᵀ`, volume `× \|det A\|^(2/3)`, metric `× \|det A\|^(1/3)` | holds (for `c > 0`) | none |
| 0.2 definite, not hyperkähler | `(ω_I, ω_J, ω_J+ω_K)` | `Q = [[1,0,0],[0,1,1],[0,1,2]]`, `det = 1`, `\|ω_J+ω_K\|² = 4` | definite, normalised `Q ≠ Id` | none |
| 1.1 closed triples (headline) | flat ℍ; `f·(standard)` on `S⁴ ∖ pt`; `(I, J, −K)`; `dim M = 0` | closed and parallel; `d(fω_I) = df ∧ ω_I ≠ 0` and `Ric = 3g`; `IJ = K ≠ −K`; all structures `0`, both sides true | iff holds on each; the relation `IJ = K` is tested by the third | none |
| 1.1 Ricci-flat (headline) | trace identity; unit `S²` | `tr(IA) = tr(J⁻¹IAJ) = −tr(IA)`; `Σ⟨R(e₁,Ie₁)e_l, Ie_l⟩ = −2`, `ρ(e₁,Ie₁) = 1` | factor `−½` right | none |
| 1.3 twistor sphere | `u = (1,1,0)/√2`; `A = diag(1,1,−1)` | `I_u² = −1`; `(I,J,−K)` fails `IJ = K` | holds; `det = −1` excluded | none |
| 2.1 differential, `μ_ℂ` | circle on ℍ at `q=1, v=j`; `dμ_ℂ(Iv)` | `dμ(j) = k`, `(⟨ii,j⟩,⟨ji,j⟩,⟨ki,j⟩) = (0,0,1)`; `−dμ₃ + i dμ₂ = i dμ_ℂ` | agree | none |
| 2.1 adjoint action on `𝔤 ⊗ ℍ` | `d⟨μ₁,ξ⟩(v)` against `ω_I(ξ_X, v)`; `μ₂ + iμ₃` | both `−⟨[ξ,A₁],v₀⟩ + ⟨[ξ,A₀],v₁⟩ − ⟨[ξ,A₃],v₂⟩ + ⟨[ξ,A₂],v₃⟩`; `[α,β]` expanded | signs right | none |
| 2.2 quotient | circle on ℍ, `ζ ≠ 0` and `ζ = 0`; diagonal circle on ℍ² at `ζ = 0` | dimension `4 − 4 = 0`; `{0}` not free; level `{(q, qju)}`, `(q,qju)e^(it) = (qe^(it), qe^(it)jue^(2it))`, stabiliser `±1`, slice `(v, vj) ⊥ (qi, −qk)` | holds; freeness needed | none |
| 3.1 closedness | `dω_i`; `F = −∗dV` | `−dx_i ∧ F + ∂_iV dvol`, zero for all `i` iff `F = ∗dV`; with `−∗dV`: `2∂_iV dvol`, the anti-self-dual triple closed | holds | none |
| 3.1 flat model | `V = 1/(2\|x\|)`, `x = ½qiq̄` | `V = 1/\|q\|²`, horizontal `V\|q\|²\|v\|² = \|v\|²`, fibre `V⁻¹θ(qi)² = \|q\|²`, flux `−2π` | flat, Chern number `−1` | none |
| 3.2 smooth extension | `V = (1+2rh)/\|q\|²`, `r = ½\|q\|²` | `P₀((1+2rh)⁻¹ − (1+2rh)) = −⟨qi,dq⟩²(2h + \|q\|²h²)/(1+2rh)` | smooth at `q = 0` | none |
| 3.2 Taub–NUT and coefficient | volume of `r < ρ`; `V = c + 1/\|x\|` | `2πλ(4π/3)ρ³ = (8π²λ/3)ρ³`; flux `−4π`, Chern `−2` | cubic; ½ forced | none |
| 4.2 composition | isometry `φ`, `c⁻¹r ≤ r∘φ ≤ cr`, `R' ≥ cR`; `r = e^t`, `φ = −1` on `T³ × ℝ` | `r(φ(y)) ≥ R`; bound `C(c⁻¹r)^(−δ−k) = Cc^(δ+k)r^(−δ−k)`; `r∘φ = 1/r` | holds; bound on `r∘φ` needed | none |
| 4.2 weights | `s = rV^(1/2)`, `V ≍ log r` | `s^(−δ−k) ≤ r^(−δ−k)` for `V ≥ 1`; `r^(−δ−k)/s^(−δ'−k) = r^(δ'−δ)V^((δ'+k)/2) → 0` | both directions | none |
| 4.2 test metric | `(1 + (1+\|x\|²)^(−1/2))g_Euclid` | `k = 0` term `2(1+\|x\|²)^(−1/2)` (`\|g_Euclid\| = 2` in dimension 4) | order 1, not 2 | none |
| 4.3 ALE | `Γ = ⟨L_i⟩` | `L_iL_jL_i⁻¹ = L_(iji⁻¹) = −L_j`; volume `(π²/2)(ρ⁴−R⁴)/\|Γ\|` | left actions excluded | none |
| 4.4 ALF `D_k` (touches 4.9) | `k > 2`, `k < 2`, `k = 2`; right multiplication by `j` | `n = \|4−2k\|`, curvature `±n∗d(1/(2\|x\|)) = ∗d((k−2)/\|x\|)`; `(qj)i(qj)‾ = −qiq̄`, `⟨qji, dq·j⟩ = −⟨qi, dq⟩`, `j² = −1`; group order `2n = 4\|k−2\|` | involution exists; matches CC21 `4\|e\|`, `k = 2−e` | none |
| 4.5 ALG | triple with `q = U + Vj`; lattices | `(i/2)(dU∧dŪ + dV∧dV̄) = e⁰¹+e²³`, `dU∧dV = (e⁰²−e¹³) + i(e⁰³+e¹²)`; orders 1, 2, 3, 4, 6 give eight `β`; sector area `πβ(ρ²−R²)` | holds | none |
| 4.6 ALG* data | `σ₂*Θ`; `dΘ`, `∗dV`; `σ₂σ₁` vs `σ₁σ₂`; `ισ₂ι⁻¹`, `ι²`, `ι*Θ` | `dθ₃ + 2πdθ₁ − (θ₂+2π)dθ₁`; both `(ν/π)dθ₁∧dθ₂`; difference `4π² = 2ν·2π²/ν`; `(θ₁, θ₂−2π, θ₃−2πθ₁+2π²) = σ₃^νσ₂⁻¹`; `σ₁`; `−Θ` | holds; Chern number `2ν` | none |
| 4.6 the Catch | base map `(−x, −y, θ₂+π)`, lift with `ι*Θ = εΘ` | `dx∧Θ + V dy∧dθ₂ ↦ −ε dx∧Θ − V dy∧dθ₂`, never itself; only `dθ₂∧Θ + V dx∧dy` preserved (`ε = 1`) | the README's `ι` (CVZ24's) is the right one | none |
| 4.6 scale | torus area; volume in distance | `(ν/π)·2π·(2π²/ν) = 4π²`; `2π³ρ²V`, distance `ρV^(1/2)`, so `2π³d²` | `L` is a parameter | none |
| 4.6 CVZ24 ordering | `(ω_I,ω_J,ω_K)` of (2.7)–(2.9) in `(x,y,θ₂)` | `(ω₃, −ω₂, ω₁)`; determinant `+1` | rotation | none |
| 4.7 ALH and Gibbons–Hawking | `V ≡ 1`, `t = x₃` | with `(y₁,y₂,y₃) = (−x₂, x₁, φ)` the two triples coincide | holds | none |
| 4.8 ALH* | flux; distance; volume; scaling | `(2πb/A)·A = 2πb`; `(2/3)(2πb/A)^(1/2)z^(3/2)`; `2π²bρ²`; `A' = L⁴A`, `(AV)(4π²/V) = 4π²A` | exponent `4/3`; `A` a parameter | none |
| 4.9 six types | growth exponents; ALF scaling | `4, 3, 2, 2, 1, 4/3`; `V' = c/L² + (k+1)/(2\|x'\|)` | only ALG/ALG* share one | none |
| 5.1 special, not flat; flat symplectic, not special | `F = z³/6`; `y' = y + x²`; `(x, x+y)` | `K = −(1/(2y))Δ log y = 1/(2y³)`; `Δ(y+x²) = 2`; `w = (−1+i)z`, `Re w = −(x+y)`, `Im τ = 1` | holds | none |
| 5.1 `(1,0)`-form | `d^∇π^(1,0)` | `½(T^∇ − i d^∇I)` | real part forces torsion-free | none |
| 5.2 change of pair | blocks `(0,−1,1,0)`; cone `C_β`; cylinder `ℂ/ℤ` | `τ = −1/τ̃`, `Im = Im τ̃/\|τ̃\|²`; `(cos·z + sin·w, −sin·z + cos·w)`, SZ24's matrix after its transposition convention; translation `(1, i)`, real part the first column of `P ≠ 0` | holds; real translations occur | none |
| 5.2 sign of `Re w` | flat ℂ with `Re w = +y` | `w = −iz`, `τ = −i`, form `−dx∧dy` | sign pinned | none |
| 6.1 parallel criterion | `ℍP^m`; `m = 1`; twisted `Q'` on ℍ² | `diag(1,−1,…)` has differential `−1`; `Λ⁺` always parallel; `[½(L_i+R_i), L_j] = L_k` on one factor only | holds; `m ≥ 2` and parallelism both needed | none |
| 6.2 and the supplier section 5.8 | Killing form; `Y_v²`; `[Y_v,Y_w]`; `m = 1`; `m = 2`; `R_q` orthogonal for `g_ℍ𝔹` | `4(m+2) Re tr` (from `(2n+2)tr` on `𝔰𝔭_{2n}(ℂ)`, `n = m+1`); `Re tr = 2\|v\|²`; `Re tr([Y_v,Y_w]²) = −4\|a\|² − 2 − 2\|a\|²`, `a = v*w`, so curvature `−1 − 3\|a\|²`; `24·g` of curvature `−1/6 = −1/(2·3)`; `Ric = −16 = −4(2+2)`; `⟨x, uq⟩ = ⟨x,u⟩q` | `[−4, −1]`, `Ric = −4(m+2)g`; agrees with §5.3's `B([Y,Z],[Y,Z])` and `−½B` | none |
| 6.2 differential of the action | `x ↦ (Ax+b)(cx+d)⁻¹` | `u ↦ (A − yc)u(cx+d)⁻¹` | conjugates `R_q` to `R_(s⁻¹qs)` | none |
| 7.1 moment maps | `n = r = 1`; pairing `−tr` | `ω_J(ξ_X, v) = s·Im d(ab)`, `⟨μ_J, ξ⟩ = s·Im(ab)`; `ω_K`: `−s·Re`, both sides; `ω_I` part of `ii*`: `−Im tr(i*ξv)` both sides | hyperkähler moment map | none |
| 7.1 freeness (headline) | `t ≠ 0`; `t = 0`; `r = 0`; `n = 0`; non-emptiness | trace of compression `0 = t·dim V'`; diagonal commuting pair fixed by the torus; trace `0 ≠ nt`; `g = 1` trivially; `\|b_m\|² = (n−m)t`, `\|c\|² = nt` gives `t·1` | holds; fails at `t = 0` as it should | none |
| 7.1 dimension | general; centred `r = 1` | `4n² + 4nr − 4n² = 4nr`; `4n² − 4 + 4n − 4n² = 4n − 4` | holds | none |
| 7.2 second-order equations | `d_A^*` on `ℝ³` | `∗d_A∗` on 2-forms, `−∗d_A∗` on 1-forms; `∗[F,Φ] = [∇Φ,Φ]`; `−∗d_AF = 0` | holds | none |
| 7.2 charge-one solution | asymptotics at `(0,0,r)` in the basis `t_a` | `F₁₂³ = −2/r² + 1/r² = −1/r²`; `Φ³ = −2h`, `∂₃Φ³ = −1/r²`; `\|Φ\| = 1 − 1/(2r)`; action `2·4πr²·1/(2r²) = 4π` | solves `∗F = ∇Φ`, charge `+1` | none |
| 7.2 scaling | `φ_λ(x) = λx` | `∗φ_λ*F = λφ_λ*(∗F)`, `∇(λΦ∘φ_λ) = λφ_λ*(∇Φ)` | mass `λm` | none |
| 7.3 circle (touches the Conventions) | `t = π`, mass 1 | `e^(πΦ) → e^(πiσ₃) = −1`; `−e^(πΦ)` is 1 at infinity; `−1` acts trivially | period `π`, not `2π` | none |

**Supplier citations.** Every cited section was opened on main (LengthSpacesAndPointedLimitsDictionary at its open head, a new roadmap earlier in the merge order).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1 | ComplexKahlerGeometry §1.3, §6.1 | yes | yes | eigenbundles and Nijenhuis; Kähler iff `∇J = 0` |
| 1.1, 4.3, 6.2 | RiemannianGeometry R4 item 7 | yes | yes | the generic quotient by free properly discontinuous isometries, with completeness |
| 1.1, 6.1 | RiemannianGeometry §1.1 | yes | yes | curvature identities |
| 1.1, 1.3 (Checks) | K3Surfaces §2.1, §5.2 | yes | yes | `σ = ω_J + iω_K` is its normalisation; twistor sphere |
| Conventions, 2.1 | HamiltonianReduction §R1.3 | yes | yes | `d⟨μ, ξ⟩ = ι_(ξ_M)ω` |
| 2.1, 2.2 | HamiltonianReduction §R3.0 | yes | yes | differential identity, generic form descent |
| 2.2 | SmoothBundlesConnections B1.4 | yes | yes | free proper quotient theorem |
| 2.2, 6.1 | RiemannianGeometry §1.3 | yes | yes | submersions; `ℍP^d` with curvature in `[1, 4]` |
| 3.1, 7.2 | SmoothBundlesConnections B3.1, B4.1 | yes | yes | connection forms, curvature |
| 3.1, 3.2, 4.6, 4.8 | SmoothBundlesConnections B6.2, B6.3, B6.5 | yes | yes | Chern class, `[F/2π]` integral, torsor of connections |
| 3.1 | DifferentialGeometry 12.3 | yes | yes | Laplacian |
| 4.1 | DifferentialGeometry 12.4 | yes | yes | Riemannian volume |
| 4.5 | ComplexKahlerGeometry §7.6 | yes | yes | complex tori `E/L` |
| 4.5, 5.1 | LengthSpacesAndPointedLimitsDictionary §3.1, §3.5 | yes | yes | `C_β` over a circle of length `2πβ` |
| 5.1 | ComplexKahlerGeometry §6.1 | yes | yes | Kähler means `dω = 0`, equivalent to `∇J = 0` for the Levi-Civita connection; used for the Kähler hypothesis and the flat Kähler case |
| 5.1 | SmoothBundlesConnections B4.1, B5.2 | yes | yes | `d_∇`; flat connections |
| 6.2 | RealSemisimpleLieGroups §5.6 | yes | yes | discrete subgroups, free actions, complete quotient |
| 6.2 | RealSemisimpleLieGroups §5.8 | added by this package | yes | next free id after §5.7; nothing in the supplier mentions 5.8 |
| 7.2, 7.3 | YangMillsConnectionsAndCaloricGauge §1.1, §1.3 | yes | yes | closed subgroups of `U(N)`; `F = dA + ½[A ∧ A]`; gauge identities on open subsets of `ℝ^d` |
| 7.2 | DifferentialGeometry Layers 0–2 | yes | yes | forms, `d`, orientations |
| 7.3 | SmoothBundlesConnections B2.2, B4.2 | yes | yes | `L²` sections; gauge group |
| addition 5.8 | RealSemisimpleLieGroups §0.4, §5.2, §5.3, §5.7 | yes | yes | `θ(X) = −X*` for `𝔰𝔭(p, q)`; `G/K` for a Cartan datum; curvature `B([Y,Z],[Y,Z])`, `Ric = −½B`, uniqueness for simple `𝔤₀`; `g_𝔹` with complex lines of curvature `−2` |
| addition 5.8 | LieGroups Layer 9 | yes | yes | closed transpose-stable matrix model, as §5.7 uses it |

**The supplier addition.** The unit for RealSemisimpleLieGroups, Layer 5, takes the form of §5.7 (a `###` heading, prose, Checks, a `*Needs:*` line), carries the next free id, has no record line, no gap and no source line; its statements follow from the sections its needs line cites by the route it gives (recomputed in the table). It is stated for every `m ≥ 1` in the supplier's own style and is not shaped by this consumer. No roadmap on main or open states the ball model of quaternionic hyperbolic space; SpecialFunctionsRankOneSymmetricSpaces says in its scope that this geometry belongs to RealSemisimpleLieGroups.

**Dependency check.** Output: `depcheck: 38 roadmaps, 147 edges, 0 problem(s)`. No UPWARD or CYCLE line. All suppliers are on main except LengthSpacesAndPointedLimitsDictionary, which is immediately before this roadmap in the merge order. None of the roadmaps that may not be cited is cited.

**Duplication and ownership.** Searched the roadmaps on main and the open pull requests by object (hyperkähler, quaternion-Kähler, Gibbons–Hawking, Taub–NUT, gravitational instanton, special Kähler, ADHM, Bogomolny, monopole, quaternionic hyperbolic). K3Surfaces §2.1 and §5.2 state the K3 case only and are cited as such; YangMillsConnectionsAndCaloricGauge §6.3 is the four-dimensional Bogomol'nyi bound, a different statement; the Gibbons–Hawking hits elsewhere are horizon thermodynamics. No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap.

Overlap check: read HamiltonianReduction, PositiveMass, SeibergWittenTheory, YangMillsConnectionsAndCaloricGauge; nothing shared (single-moment-map reduction stays with HamiltonianReduction §R3.0a and is cited, not used; asymptotically flat ends of PositiveMass and the Seiberg–Witten monopoles are different objects).

**Downstream use.**

- Downstream use: "(X, g, ω) is an ALG* gravitational instanton of order n with parameters ν, κ₀, L" (CVZ24 Definition 1.8, the hypothesis of the Torelli theorems the README names), 6 clauses: complete hyperkähler 4-manifold with its triple → §1.1, §1.2, §4.1; the model `(M_2ν(R), L²g_κ₀, L²ω_κ₀)` → §4.6; a diffeomorphism of the model onto the complement of a compact part → §4.2 (closed domain, with the Check that explains the difference from an open one); decay of `Φ*g − g_E` with all derivatives → §4.2 and Tau Ceti `CovariantDerivative.iteratedCovariantDerivative`; decay of the triple → §4.2, variant with the triple; the weight `s = rV^(1/2)` → §4.2, variant in a weight, with the comparison of `r` and `s`.
- Downstream use: "a gravitational instanton is of type ALE, ALF, ALG, ALG*, ALH or ALH*" (SZ24 Theorem 1.2), 3 clauses: gravitational instanton → §4.1; the six families → §4.3–§4.8; of type, for some order → §4.9.
- Downstream use: "the Nakajima metric `g_n`" (the object of KR24 Theorem 4.5), 4 clauses: the centred ADHM data with its quaternionic structure → §7.1; the moment maps and the level `t ≠ 0` → §7.1; freeness → §7.1 (`ADHMData.eq_one_of_unitaryAction_eq`); the quotient with its metric and triple → §2.2.

**Principles, form, record.** No route-specific shortcut, no re-planned roadmap, no upward citation, no algorithm; no gap token and no "must provide"; no pull-request number, date or machine path in any file of the package. The layers are named by their mathematics and ordered by their dependency lines.

Source independence: 33 passages compared with 11 sources (SZ24, CVZ24, CC21, Hei12, HSVZ22, Hit92, Fre99, Hum26, KS15, Car11, KR24), none shared beyond formulas and definitions that can be written one way; largest share SZ24, 30 of 139 locators; contents compared with SZ24 (its sections 1–7: introduction, preliminaries, structure over the regular region, two singularity sections, classification, questions): independent, the eight layers correspond to no run of them.

Research link: Layers 1, 3, 4 and 5 are the vocabulary of the classification of gravitational instantons (Sun–Zhang 2024) and of the ALG and ALG* Torelli theorems (Chen–Viaclovsky–Zhang 2024); Layers 2 and 7 that of Kottke–Rochon's L²-cohomology of the Nakajima metric; Layer 6 that of Humbert's entropy rigidity. Rests on the README's Downstream consumers and the sources read.

## Not verifiable

- HKLR87, Sal82, Bes87, Nak99, AH88: paywalled, recorded as uncertified in the manifest; cited by locator and not read. The statements they are cited for are either not stated by the roadmap or read in Hit92, Car11, NY03 and KS15, except the parallel condition of §6.1 (C03).
- Whether the form-level Gibbons–Hawking criterion elaborates against `TauCeti.PrincipalBundle.IsConnectionForm`: the object files of those modules are not built here (the question above). The 60 library names were therefore confirmed by opening their declarations in the pinned sources, not by `#check`.
- The numerical value 12.41 in the Check of §7.2 was not recomputed; the total `4π` was confirmed from the flux, `2·4πr²·1/(2r²)`.

## Source issues

- **Error** in SZ24 at Definition 6.12(2), printed page 38: the source says the involution of the ALG* model covers the standard involution of the plane and the rotation by π of the circle; it should cover the reflection of the circle, as in CVZ24 §2.1, since otherwise two of the three forms change sign; affects nothing.
- **Error** in SZ24 at Remark 3.10, printed page 12: the source says the monodromy in conjugate special coordinates has purely imaginary translation part; it should allow any complex translation, the flat cylinder having translation `(1, i)`; affects nothing.
- **Error** in KS15 at the paragraph after (2.42), printed page 18: the source says the circle action has period 2π/m and is non-trivial for smaller positive times; it should have period π/m, because at time π/m the transformation is minus a framed one; affects a stated result.
- **Misprint** in Hum26 at §2.3.2, before (2.27): the source calls Z the unit ball of Q and writes the curvature of the pair `(x, Jv)`; it should be the unit sphere and the pair `(v, Jv)`; affects nothing.

## For the human reviewers

- Scope: §7.3 names the monopole moduli spaces `M_k`, `M⁰_k` as Riemannian objects whose smoothness and hyperkähler property are cited (KS15 after (2.41); AH88, not read) and owned by no roadmap; README, Downstream consumers, says so.
- Not tested: five cited works (HKLR87, Sal82, Bes87, Nak99, AH88) could not be read; none has the largest share of locators.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3e4d34e45d8f090b30d1328e4d574fb61148abc9", "job": "REV-PKG-HyperkahlerAndQuaternionKahlerGeometryDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
