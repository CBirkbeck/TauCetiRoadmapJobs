# Review of BoundaryIntegralEquationsAndBoundaryElements (pull request #3323 at c21f9d8)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. The negative control of 3.2 on the spherical shell is false: the indicator of the inner sphere lies in the nullspace of one half minus K, not of one half plus K, whose nullspace stays one-dimensional there. And the outer normal of a Lipschitz domain, with its existence almost everywhere and the divergence theorem that Green's formula in 1.4 needs, is already owned by GeometricMeasureTheory §6.2 on main and partly realised in Tau Ceti, which the README neither cites nor compares with. No stated theorem was found false; `Suggested.lean` elaborates with 26 `sorry` warnings and nothing else. There are one small correction and two format notes, and the human reviewers are asked to note that the two most-cited books could not be read.

## R01 (P2) — The shell example of 3.2 puts the indicator of the inner sphere in the wrong nullspace, and the nullspace of one half plus K is not two-dimensional there

The negative control of 3.2 (README lines 324–327) says that on the shell between two concentric spheres "the indicator of the inner sphere is in the nullspace of one half plus K (its double layer is −1 inside the inner ball and 0 elsewhere), so the nullspace is two-dimensional". A reader who uses it to see why connectedness is assumed learns the wrong failure: on the shell it is the bijectivity of one half minus K that breaks, while the nullspace statement survives.

The computation. On the inner sphere the outer normal of the shell points towards the centre, so by Gauss's integral (2.4, with the normal reversed) the double layer of φ = indicator of the inner sphere is +1 in the hole and 0 in the shell and outside the outer sphere. The jump relation of 2.4 from inside the shell gives K φ − φ/2 = 0 on the inner sphere, so K φ = 1/2 there, and K φ = 0 on the outer sphere. Hence (1/2 + K) φ = 1 on the inner sphere, not 0, while (1/2 − K) φ = 0 on the whole boundary. For the nullspace of 1/2 + K on the shell: if (1/2 + K) φ = 0 the double layer vanishes in the hole and outside (exterior Dirichlet uniqueness in each), its normal derivative does not jump (2.4), so it is constant in the shell, which is connected, and φ is constant: dimension one.

The smallest change: keep the shell as the control for bijectivity ("the indicator of the inner sphere has double layer +1 in the hole and 0 elsewhere, so it is in the nullspace of one half minus K, which is not injective"), and for the nullspace of one half plus K use two disjoint balls, as 5.1 already does: the indicator of the first sphere has double layer −1 in the first ball and 0 elsewhere, so K φ = −φ/2 and the nullspace is two-dimensional.

## R02 (P2) — The outer normal of a Lipschitz domain and the divergence theorem on it have an owner on main that 1.4 and 2.1 do not cite

Section 1.4 introduces an outer unit normal (`IsOuterUnitNormalAt`, `outerNormal`), proves it exists almost everywhere on a bounded Lipschitz boundary (`ae_isOuterUnitNormalAt`), and states Green's formula for the conormal derivative with a source locator but no route and no supplier for the divergence theorem on a Lipschitz domain. GeometricMeasureTheory on main owns exactly these: its §6.2 (`TauCetiRoadmap/GeometricMeasureTheory/README.md`, lines 839–853) proves that almost every boundary point of a bounded Lipschitz domain is in the reduced boundary, that the outer normal in a chart is (−1, ∇γ)/√(1 + |∇γ|²) almost everywhere, that it is the continuous classical normal on a C¹ domain, and "the divergence theorem `∫_Ω div φ = ∫_{∂Ω} ⟪φ, ν_Ω⟫ dHⁿ⁻¹`" for compactly supported C¹ fields, on the same Tau Ceti carrier `Set.IsLipschitzDomainWith`. The pinned Tau Ceti already has the measure-theoretic normal `TauCeti.outerNormal` (`TauCeti/Analysis/BoundedVariation/ReducedBoundary.lean`, line 106) and the Gauss–Green formula for it (line 271). So the library would carry two outer normals of the same domain with no theorem relating them, an implementer of `conormalDerivative_eq_integral` has no named input for the integration by parts, and `Suggested.lean` declares `outerNormal` while opening the namespace `TauCeti`, where that name already means the other object.

The pointwise definition is needed here (Layer 2 uses the normal at every point, and its uniqueness, which does hold: the tangency condition forces the limit directions of the boundary at the point to fill the hyperplane orthogonal to the normal). The smallest change keeps it and ties it to the owner: in 1.4 cite GeometricMeasureTheory §6.2 for the normal almost everywhere and for the divergence theorem (a `*Needs:*` line on Green's formula), add as a target that `outerNormal` agrees almost everywhere on the boundary with the normal of §6.2, and list the supplier under "Not owned" and in the supplier contracts. With the comparison stated, `ae_isOuterUnitNormalAt` becomes a consequence of §6.2 plus the chart formula, and the README can say so.

## C01 — Layer 3 does not name what the pinned Tau Ceti already proves of the interior Dirichlet problem

The first item of 3.1 states uniqueness for harmonic functions continuous on the closure as a target of the layer, attributed to PDE §3.2. At the pin it is `TauCeti.eqOn_of_harmonicOnNhd_of_eqOn_frontier` (`TauCeti/Analysis/InnerProductSpace/Laplacian/Comparison.lean`, line 115), for any compact set in any dimension. Existence for continuous data on a bounded open set with the exterior-sphere condition, which every bounded twice continuously differentiable domain satisfies, is `TauCeti.exists_harmonicOnNhd_continuousOn_closure_eqOn_frontier_of_exterior_sphere` (`TauCeti/Analysis/PDE/Perron/Barrier.lean`, line 281; PDE §3.4). So of the conclusions of `exists_unique_interior_dirichlet`, existence and uniqueness are in the library and only the representation by the double layer of the solution of (1/2 − K) φ = −f is new; the paragraph on prior formalization, which lists only the trace and the Newtonian kernels for Tau Ceti, leaves this out.

It would be enough to name the first declaration in 3.1 as consumed rather than as a target, to say in 3.3 that the new content is the representation and the solvability of the integral equation, and to add PDE §3.4's Perron solution to "Not owned".

## N01 — One TeX subscript in running text

In the proof route of 2.3 (line 248) the estimate `∫_{|y − x| < r} |x − y|^(α − d) dσ(y) ≤ C r^α` is written with a TeX subscript outside a code span; put the formula in a code span.

## N02 — A Check against the library's Slobodeckij energy on the circle would pin the normalisation of 1.1

Tau Ceti has `TauCeti.CircleSobolev.slobodeckijEnergy` (`TauCeti/Analysis/Sobolev/Circle/Slobodeckij.lean`, line 95), with the arc distance and exponent 1 + 2s. The energy of 1.1 on the unit circle uses the chord distance, so the two are equivalent and not equal (for cos mθ at s = 1/2 the chord form gives 2π²|m|). A Check saying so would tell a reader which of the two a statement on the circle means.

## Questions for the author

- Kress, Theorem 6.21: does its standing hypothesis read "connected boundary", as the sentence opening Layer 3 says, or "connected complement"? For a bounded twice continuously differentiable domain a connected boundary implies both a connected domain and a connected exterior, so the Lean hypothesis is strong enough either way; the text could not be read to confirm the wording and the page.
- Kress, Example 6.17 is cited for Gauss's integral "with his factor 2". The integral of the double-layer kernel is −1, −1/2, 0 whatever the normalisation of the operator K; is the factor 2 in that example, or only in his operator K, as the last Check of 2.4 seems to mean? Not checked for the same reason.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Slobodeckij energy | cos mθ on unit circle, s = 1/2; constants; 0/0 on the diagonal | π ∫ sin²(mt/2)/sin²(t/2) dt = 2π²m (Fejér); 0; `0/0 = 0` in ℝ≥0∞ | agrees with Check (19.739 m) | none |
| 1.1 half-circle indicator | s = 1/2 and s = 1/4 near the jump | ∬ (u+v)^(−2) diverges logarithmically; ∬ (u+v)^(−3/2) finite | Check true | none |
| 1.2 trace space and dual | interval (0,1); `ofL2` unfolded | complement of H¹₀ in H¹ inner product = solutions of u − u″ = 0, dimension 2; `ofL2 φ v = ⟪φ, γv⟫` | sound | none |
| 1.3 range, lifting, norm equivalence, Gelfand triple | interval (two points, exponent 1); half-circle indicator | every pair has finite energy, range ℝ²; indicator has infinite energy so not a trace | sound; Ern–Guermond I Thm 3.10(iii) supports surjectivity with bounded lifting | none |
| 1.4 normal a.e. | graph point of differentiability; cube edge; uniqueness | n = (−1, ∇φ)/N: x − tn inside since φ(p − t∇φ/N) < φ(p) + t/N; edge: tangent cone spans space, no normal; unique | true; owner exists | R02 |
| 1.4 Green's formula | unit disk, U = x₁, w = U | ∫ ∇U·∇w = area = π; ∫ cos²θ dθ = π | true; no supplier for divergence theorem | R02 |
| 2.1 C² domains, Kress estimates | unit disk; square corner | ⟨x, x − y⟩ = 1 − x·y = \|x − y\|²/2, so L = 1/2; \|ν(x) − ν(y)\| = \|x − y\|; corner: no normal | sound | none |
| 2.2 kernel and potentials | plane and space kernels; unit sphere density 1 | ∂Φ/∂ν(y) = ⟨ν(y), x − y⟩/(ω_m\|x − y\|^m) both cases; S1 = 4π/(4π) = 1 on ball, 1/\|x\| outside | matches `doubleLayerKernel`, `sphereConst` | none |
| 2.3 weakly singular kernels | circle double-layer kernel; α = 0; M < 0; finrank E = 0 | (x·y − 1)/(4π(1 − x·y)) = −1/(4π); \|x − y\|^(−d) not integrable; hypotheses unsatisfiable, vacuous | sound | N01 |
| 2.4 jump relations, Gauss | unit circle φ = cos θ; φ = 1 | D = −r cos θ/2 inside, cos θ/(2r) outside, Kφ = 0, limits ∓cos θ/2; S: normal derivatives ±cos θ/2 = K′φ ± φ/2; Gauss −1, −1/2, 0 | signs match Lean (inside: x − hν) | none |
| 3.1 uniqueness | Dirichlet item against the pin | `TauCeti.eqOn_of_harmonicOnNhd_of_eqOn_frontier` states it on any compact set | already in library | C01 |
| 3.2 bijectivity and nullspaces | unit circle; ellipse 2:1; shell; two balls | (1/2 + K)1 = 0, ψ₀ = 1/(2π); eigenvalues 1/2 ∓ (1/2)(1/3)ⁿ, least 1/3; ψ₀ ∈ [1/(4π), 1/(2π)], −log(1.5)/(2π) = −0.064532; shell: (1/2 + K)φ = 1 on inner sphere | theorem sound under connected boundary; shell Check false | R01 |
| 3.3 Dirichlet and Neumann | circle f = cos θ; g = 1 | φ = −2cos θ, D φ = r cos θ; ∫g = 2π ≠ 0, range of 1/2 + K′ is the annihilator of 1 | sound | C01 |
| 4.1 potentials of finite energy | unit sphere φ = 1, radial χ; ψ = 1 | ∫∇S1·∇χ = −4π∫₁^∞ χ′ = 4π = ∫φχ; D1 = −1 inside, 0 outside, jump (outer − inner) = 1 | signs match Lean | none |
| 4.2 single-layer mapping | t = 1/2 + s, dual order; sphere harmonics | −(1 − t) = −1/2 + s; V Yₙ = Yₙ/(2n + 1) | Lean orders agree with README | none |
| 5.1 ellipticity | sphere φ = 1; two balls; unit circle in the plane | ∫φVφ = 4π = ∫₁^∞ r⁻⁴ 4πr² dr; energy 0 for non-constant ψ; S1 = 0 on closed disk | sound; hE and connectedness needed and present | none |
| 5.2 isomorphism and Galerkin bound | X = ⊥; constant | lh = 0, ‖λ‖ ≤ (‖V‖/c)‖λ‖ since c ≤ ‖V‖; Céa constant M/c with M = ‖V‖ | sound | none |
| 5.3 Gårding | H = 0; A = I, T = −c vvᵀ, c = 1/v₁² | trivial; Galerkin eigenvalue 1 − Σ_{k≤n} k⁻²: 0, −0.25, −0.361, −0.550 for n = 1, 2, 3, 10 | sound; "eventually" needed | none |
| Hypotheses in scope | every `sorry`'d theorem, elaborated type | each carries its Lipschitz, boundedness, C², dimension, compactness and connectedness hypotheses; only definitions drop unused instances | sound | none |

- Source locators checked against the text: 2 (Ern–Guermond I §3.2 and Theorem 3.10, ern-guermond-2021-I lines 1341–1367, HAL deposit); 57 not readable.
- Library declarations opened at the pins: 14 (the eight named in the supplier contracts; `μHE` in `Mathlib/Geometry/Euclidean/Volume/Measure.lean`; `TauCeti.outerNormal`, `TauCeti.CircleSobolev.slobodeckijEnergy`, the two Dirichlet theorems of C01, `TauCeti.harmonicOnNhd_newtonianKernel`).
- Cross-roadmap citations resolved: PDE §§1.1, 1.6, 3.2, 3.4, 4.1, 4.3; ClassicalApproximationSpaces CA-D07; BanachAlgebras §8.1 (main); SecondKindIntegralEquations §§1.2, 1.3, 2.1 and GalerkinMethodsAndLagrangeFiniteElements §§1.2–1.3 (open heads). `IsKernelOperator` is identical to the copy at the supplier's head.
- Dependency check: `depcheck: 40 roadmaps, 332 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both open suppliers add new roadmap folders.
- Elaboration: 26 `sorry` warnings, no error, no other warning. One-tactic probe (`simp`, `rfl`, `infer_instance`) on a scratch copy closed none of the 26.
- Changes outside the folder: none. No `set_option`, no sorry'd data; the three proved declarations are marked as Checks in the docstring and the README.
- Pull request text against the head: 26 targets and 3 proved Checks, the pins and the supplier list agree with the head.
- Overlap check: read SecondKindIntegralEquations, GalerkinMethodsAndLagrangeFiniteElements, MixedAndNonconformingFiniteElements, PDE, GeometricMeasureTheory; shared: the outer normal and divergence theorem on Lipschitz domains (owner GeometricMeasureTheory §6.2, R02); surface integral operators are handed here by SecondKindIntegralEquations' scope; abstract Galerkin bounds owner GalerkinMethodsAndLagrangeFiniteElements, cited.

Source independence: 2 passages compared with 1 source (Ern–Guermond I), none shared; largest share Kress, 30 of 59 locators, text and contents page not read; by the theorem numbers cited, Layers 2–3 draw on Kress Chapter 6 with uniqueness placed after the potentials and Layers 1, 4, 5 on Sauter–Schwab: not one to one.

Research link: Layers 4–5 are the mapping and ellipticity theorems for layer potentials on Lipschitz boundaries and the Galerkin convergence theory that boundary element analysis is built on (Sauter–Schwab 2011, Theorems 3.1.16, 3.5.3, 4.2.9); Layer 3 is classical potential theory (Kress 2014, Chapter 6). Rests on the README's locators.

## Not verifiable

- Every Sauter–Schwab locator (27): the book resolves only to the publisher's paywalled page; no legal copy was found through the sources service.
- Every Kress locator (30): the same.
- The printed pages of Ern–Guermond I (§3.2, p. 30; Theorem 3.10, p. 31): read in the authors' HAL deposit, where the theorem number agrees and the pages are 23–24 of that pagination.
- The numerical values quoted from Nyström and quadrature runs were checked against closed forms where one exists (ellipse, circle, sphere), not rerun.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kress (30 of 59 locators) and Sauter–Schwab (27) are paywalled; wording and arrangement were compared only with Ern–Guermond I (2 locators). Parts 1 and 2 of the source comparison were not checked against the two main sources.
- **Licence.** `README.md`, "Prior formalization", says a form of 5.3 is proved in github.com/bjbraams/lean-NASC (`NASC/BoundaryElements.lean`), a repository of the pull request's author; its licence and the closeness of `eventually_galerkin_quasiOptimal_of_garding` to it were not examined.
