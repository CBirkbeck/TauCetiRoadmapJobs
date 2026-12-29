# Review of GuilleminKazhdan (pull request #10210 at 3713dd3)
**Verdict:** needs changes

**Summary.** Changes are needed because absolute reconstruction after differentiation, a headline of the roadmap, has no Lean acceptance statement despite being statable at the pins. There is one small correction about an elementary library specialization and two format notes. The original Lean module elaborates, and the dependency and section checks pass. The unlinked implementation background leaves a source/licence question for the human reviewers.

## R01 (P2) — Absolute differentiated reconstruction is statable but absent from the acceptance test.

The finished roadmap could satisfy every declaration in `Suggested.lean` without proving its principal convergence theorem. The module describes itself as “Prototypes for Layer 0” at line 12, and its strongest convergence declaration, `orbit_hasSum` at line 61, concerns just one orbit. Neither the absolute uniform reconstruction after arbitrary frame derivatives promised in `TauCetiRoadmap/GuilleminKazhdan/README.md`, lines 5 and 103–113, nor any of the other headlines appears in the file; the docstring identifies no missing carrier.

This is a substantive omission: the differentiated reconstruction can already be expressed using native manifold derivatives, circle actions, and uniform convergence. A probe with explicit finite-dimensionality, smoothness, Hausdorffness, second countability and compactness binders elaborated under the default options. Its statement is below; `projection` has exactly the body of this file's `project`, and `wordDeriv W u` is the fold `W.foldr (fun A f y => mfderiv 𝓘(ℝ, E) 𝓘(ℝ, ℂ) f y (A y)) u`. The ambient variables give `Y` its topology, charts over `E`, and additive-circle action.

```lean
theorem differentiated_reconstruction [FiniteDimensional ℝ E]
    [IsManifold 𝓘(ℝ, E) ∞ Y] [T2Space Y] [SecondCountableTopology Y] [CompactSpace Y]
    (hρ : ContMDiff (𝓘(ℝ, ℝ).prod 𝓘(ℝ, E)) 𝓘(ℝ, E) ∞
      (fun p : ℝ × Y => (p.1 : AddCircle (2 * π)) +ᵥ p.2))
    (u : Y → ℂ) (hu : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ u)
    (W : List (∀ y : Y, TangentSpace 𝓘(ℝ, E) y))
    (hW : ∀ A ∈ W, ContMDiff 𝓘(ℝ, E) (𝓘(ℝ, E)).tangent ∞
      (fun y => (⟨y, A y⟩ : TangentBundle 𝓘(ℝ, E) Y))) :
    Summable (fun k : ℤ => ⨆ y : Y, ‖wordDeriv W (projection u k) y‖) ∧
    TendstoUniformly
      (fun N : ℕ => fun y => ∑ k ∈ Finset.Icc (-(N : ℤ)) (N : ℤ),
        wordDeriv W (projection u k) y)
      (wordDeriv W u) Filter.atTop := by
  sorry
```

State the headline reconstruction against these native carriers, including the roadmap's quantitative tail claim where appropriate. Audit the curvature identity, tensor correspondence, covariant-derivative comparison and Hilbert commutator in the same way: state each statable headline with `sorry`, and name any genuinely unavailable carrier in the module docstring. The probe establishes expressibility, not a completed proof.

## C01 — The single-orbit inversion declaration is a direct library specialization.

`orbit_hasSum` in `TauCetiRoadmap/GuilleminKazhdan/Suggested.lean`, line 61, asks for no new Fourier theorem. Instantiating `AddCircle.hasSum_fourier_series_of_summable` (`Mathlib/Analysis/Fourier/AddCircle.lean`, line 498) at the continuous orbit map, with `TauCeti.summable_fourierCoeff_of_contDiff` (`TauCeti/Analysis/Fourier/Decay.lean`, line 459), closes it in one `exact` tactic; this was elaborated on a copy. Keep the orbit consequence in README §0.2 with those citations, or identify it explicitly as a sanity check, while making the global theorem the acceptance target.

## N01 — The README uses TeX throughout its mathematical prose.

In `TauCetiRoadmap/GuilleminKazhdan/README.md`, for example lines 13–21 and 29–31, replace dollar delimiters and TeX commands with Unicode mathematics or code spans, preserving the formulas.

## N02 — Three theorem declarations lack mathematical docstrings.

Add docstrings to `isMode_project`, `project_of_isMode` and `project_project` in `TauCetiRoadmap/GuilleminKazhdan/Suggested.lean`, lines 32, 38 and 48, if these declarations remain.

## Verified sound

In the computations below, χₖ(θ) = exp(ikθ). The flat test uses the three-torus with probability measure, X = cosθ ∂x + sinθ ∂y, H = sinθ ∂x − cosθ ∂y, V = ∂θ, and uₖ = exp(ix)χₖ. The spherical test uses a unit vector a, b = a·x, z = a·(v−iw), w = x×v, and the roadmap's measure of total mass 4π. These are tests of the statements, not proofs by examples.

| Statement | Instances tried | Computed left side | Computed right side | Result | Change |
| --- | --- | --- | --- | --- | --- |
| Conventions: positive rotation and inner product | χ₁; u=1, w=i | Vχ₁=iχ₁; ⟨1,i⟩=−i | iχ₁; reversed Mathlib pairing=−i | Agree | None |
| 0.1 projection normalization | χ₋₂, k=−2 and 2 | P₋₂χ₋₂=χ₋₂; P₂χ₋₂=0 | χ₋₂; 0 | Agree | None |
| 0.1 no freeness; fixed points | Trivial action, u=c | P₀u=c; Pₖu=0 for k≠0 | Invariant mode c; nonzero modes zero | Agree | None |
| 0.1 range and idempotence | u=χ₂, (j,k)=(2,2),(1,2) | P₂P₂u=u; P₁P₂u=0 | δ₂₂P₂u=u; δ₁₂P₂u=0 | Agree | None |
| 0.1 linearity and norm | u=1+2χ₋₂ | P₀u=1; P₋₂u=2χ₋₂; ‖u‖∞=3 | Projected norms 1,2≤3 | Agree | None |
| 0.1 conjugation and product shift | f=χ₁, u=χ₋₂, j=−1 | conjugate(P₋₂u)=χ₂; P₋₁(fu)=χ₋₁ | P₂(conjugate u)=χ₂; fP₋₂u=χ₋₁ | Agree | None |
| 0.1 equivariant naturality | Translation F(t)=t+α | Pₙ(χₙ∘F)=exp(inα)χₙ | (Pₙχₙ)∘F=exp(inα)χₙ | Agree | None |
| 0.1 uniqueness | aχ₋₁+bχ₂ | Projections at −1,2 are aχ₋₁,bχ₂ | Both vanish iff a=b=0 | Both directions | None |
| 0.2 derivative multiplier and bound | u=2χ₋₂, k=−2 | P₋₂Vu=−4iχ₋₂; k²‖Pₖu‖∞=8 | ikPₖu=−4iχ₋₂; ‖V²u‖∞=8 | Agree | None |
| 0.2 global inversion and tail | u=1+2χ₋₂, N=1 | Sum=u; sum of norms=3; tail=2 | u; tail bound=2·8/1=16 | Agree | None |
| 0.2 zero mode and N restriction | u=c; N=0 excluded | V²u=0; tail=0; P₀u=c | Zero tail bound; no bound on c | Correct restriction | None |
| 0.3 smoothness and eigenfunction iff | u=a(x)χ₂, smooth a | P₂u=u; Vu=2iu | Mode-2 law exp(2it)u | Both directions | None |
| 0.3 invariant average | χ₂ and constant c | χ₂(θ+π)=χ₂; P₀χ₂=0 | Vχ₂=2iχ₂≠0; P₀c=c | Distinguishes half-turn invariance | None |
| 0.4 circle weights and projector | U(t)χₙ=exp(int)χₙ | Weight n; integral Pₖχₙ=δₖₙχₙ | Character n; isotypic integral δₖₙχₙ | Signs agree | None |
| 0.4 strong continuity | Fixed χₙ, t→0 | ‖U(t)χₙ−χₙ‖∞=abs(exp(int)−1)→0 | Strong-continuity limit 0 | No operator-norm assumption used | None |
| 1.1 decomposition and conjugation | Flat uₖ | Ruₖ=(i/2)uₖ₊₁; Duₖ=(i/2)uₖ₋₁ | (R+D)uₖ=i cosθ uₖ; (R−D)uₖ/i=i sinθ uₖ | Agree with X,H | None |
| 1.1 conjugation | Flat uₖ | conjugate(Ruₖ)=−(i/2)exp(−ix)χ₋ₖ₋₁ | D(conjugate uₖ)=−(i/2)exp(−ix)χ₋ₖ₋₁ | Agree | None |
| 1.1 Leibniz rule | Flat χₖ exp(ix) | R(χₖ exp(ix))=(i/2)uₖ₊₁ | (Rχₖ)exp(ix)+χₖR(exp(ix))=0+(i/2)uₖ₊₁ | Agree | None |
| 1.1 vertical commutators | Flat uₖ | [V,R]uₖ=−uₖ₊₁/2; [V,D]uₖ=uₖ₋₁/2 | iRuₖ=−uₖ₊₁/2; −iDuₖ=uₖ₋₁/2 | Agree | None |
| 1.1 curvature commutator | Sphere z, q=1, k=1 | DRz−RDz=0−(−z/2)=z/2 | −iVz/2=z/2 | Agree | None |
| 1.1 invariant nonconstant q | Variable-curvature surface, q=K∘π | Vq=0; Rq=(dK(v)−i dK(Jv))/2 | Zero vertical derivative; horizontal derivative need not vanish | Distinguishes invariance | None |
| 1.2 adjoint and orthogonality | Flat uₖ, w=uₖ₊₁ | ⟨Ruₖ,w⟩=i/2; ⟨uₖ,w⟩=0 | ⟨uₖ,−Dw⟩=i/2; distinct-mode integral=0 | Agree | None |
| 1.2 self-adjoint projections | u=χ₁+χ₂, w=iχ₁ | ⟨P₁u,w⟩=−i | ⟨u,P₁w⟩=−i | Agree | None |
| 1.2 curvature identity | Sphere z and conjugate z | Norm differences 4π/3 and −4π/3 | (k/2)∫abs(u)²=4π/3 and −4π/3 | Both signs agree | None |
| 1.2 injectivity consequences | q>0,k>0; q<0,k>0 | Du=0 gives −‖Ru‖²≤0; Ru=0 gives ‖Du‖²≥0 | Strict positive integral; strict negative integral for u≠0 | Contradictions force u=0 | None |
| 1.2 projected derivatives | Flat uₖ | RPₖuₖ=(i/2)uₖ₊₁; DPₖuₖ=(i/2)uₖ₋₁ | Pₖ₊₁Ruₖ and Pₖ₋₁Duₖ have those values | Agree | None |
| 1.3 shifted word and tail | Flat u₋₃, W=R, s=1, N=2 | Tail norm=1/2; V²Ru₋₃=−2i u₋₂ | Bound=2·2/(2−1)=4 | Shift and bound agree | None |
| 1.3 denominator boundary | W=R, N=1 | N−abs(s)=0 | Hypothesis N>abs(s) is false | No division-by-zero claim | None |
| 1.3 reconstruction; R01 | u=χ₋₂+χ₃, W=V² | Sum=−4χ₋₂−9χ₃; norm sum=13 | V²u=−4χ₋₂−9χ₃ | Mathematics agrees; Lean headline absent | R01 |
| 1.3 Parseval | u=1+2χ₋₂, probability circle | ∫abs(u)²=5 | 1²+2²=5 | Agree | None |
| 1.3 transport equation iff | Flat u₀ | Xu₀=(i/2)(u₁+u₋₁) | Recurrence gives i u₁/2 and i u₋₁/2, all other modes zero | Both directions via uniqueness | None |
| 1.3 bounded multipliers | aₖ=(−1)ᵏ; u=χ₁+χ₂ | Multiplier gives −χ₁+χ₂; applying twice gives u | Components aⱼPⱼu; aₖ²=1 | Agree | None |
| 2.1 angle and coefficient transitions | k=1, α=π/2 | a′=ia; exp(iθ′)=−i exp(iθ) | Product a exp(iθ) | Agree | None |
| 2.1 lift independence and zero mode | α replaced by α+2π; u=c∘π | exp(ik(α+2π))=exp(ikα); Vu=0 | Same transition; P₀u=u | Agree | None |
| 2.2 connection transformation | Flat frame rotated by α=x | ω′=dx; θ′=θ−x | dθ′+ω′=dθ | Horizontal lift unchanged | None |
| 2.2 conformal curvature | w=1; w=(1+x²+y²)/2 | K=0; K=2w−x²−y²=1 | Flat K=0; spherical K=1 | Agree | None |
| 2.2 conformal lifts | Stereographic w at (0,0) | h₁=∂x/2; h₂=∂y/2 | w∂x−wᵧV, w∂y+wₓV with wₓ=wᵧ=0 | Agree | None |
| 2.2 frame brackets | Round column matrices B_X,B_H,B_V | [B_X,B_V]=B_H; [B_V,B_H]=B_X; [B_X,B_H]=−B_V | H; X; −KV with K=1 | Matrix products computed | None |
| 2.3 volume orientation | θ=0 in oriented orthonormal frame | dA(v,−Jv)=−1; ν(X,H,V)=−1/(2π) | −1/(2π) | Agree | None |
| 2.3 gluing, pushforward and mass | Sphere; angle change α(x) | dA∧dα=0; fibre integral=1; total=4π | Glued ν; π_*μ=dvol; area=4π | Agree | None |
| 2.3 skewness test | u=χ₁,w=iχ₁ on a fibre | ⟨Vu,w⟩=1 | −⟨u,Vw⟩=1 | Agree | None |
| 2.4 strictness and zero mode | Flat torus χₖ; constant on sphere | Rχₖ=Dχₖ=0 despite χₖ≠0; R1=D1=0 | K=0 gives 0=0; k=0 gives 0=0 | Weak sign cannot imply injectivity | None |
| 3.1 column retraction | A=(e₁,e₂,e₃); second column parallel to first | Normalization returns A; parallel case has zero perpendicular column | Identity on SO(3); parallel case outside domain | Denominators controlled | None |
| 3.1 Haar normalization | Constant 1 | μ(SS²)=4π | Pushed-forward Haar mass=4π; probability rescaling=1/(4π) | Agree | None |
| 3.2 flows and period | A=identity | X=(e₂,−e₁,0); H=(−e₃,0,e₁); V=(0,e₃,−e₂) | Right-rotation velocities; period 2π | Agree | None |
| 3.2 extension independence | Ambient f(A)=abs(x)²−1 | f on SO(3)=0; Xf=2x·v=0; Hf=−2x·w=0; Vf=0 | Intrinsic derivatives of zero=0 | Agree | None |
| 3.2 spherical sign witness | b,z | Vz=iz; Rb=z/2; Rz=0; Dz=−b | [D,R]z=z/2; ‖Dz‖²=4π/3=‖z‖²/2 | Agree | None |
| 4.1 ranks 0,1,2 | 1; v₁; g | 1; (χ₁+χ₋₁)/2; 1 | Allowed modes {0}; {−1,1}; {−2,0,2} | Agree | None |
| 4.1 surjectivity and parity | Rank 2, χ₁; rank 1, χ₁ | No homogeneous quadratic restricts to χ₁; v₁+iv₂ restricts to χ₁ | Rank-2 odd mode excluded; rank-1 inverse exists | Both directions tested | None |
| 4.1 trace-free and Laplacian | v₁²−v₂²; g | Trace=0, Δ=0; trace(g)=2, Δabs(v)²=4 | Extreme ±2 modes; m(m−1)trace=2·2=4 | Agree | None |
| 4.1 rank-three contraction | Polynomial v₁³ | Δ(v₁³)=6v₁ | 3·2 times trace polynomial v₁ | Factor agrees | None |
| 4.1 realness | v₁; v₁+iv₂ | Coefficients (1/2,1/2); coefficients (1,0) | Conjugate symmetry holds; fails | Both directions distinguished | None |
| 4.1 symmetric product and metric | dx,dy; tensor f | Averaged product evaluates v₁v₂; ℓ(f⊙g)=ℓ(f) | Pointwise product; abs(v)²=1 | Agree | None |
| 4.2 derivative and endpoint formula | γ(t)=(t,0), p=x dx, a=0,b=1 | dˢp=dx²; integral=1 | p(γ(1),γ′(1))−p(γ(0),γ′(0))=1 | Agree | None |
| 4.2 rank-one and reversal | p=x; p=x dx | Rank-one integral changes 1→−1; rank-two integral remains 1 | Reversed endpoint differences −1 and 1 | Parity agrees | None |
| 4.2 closed lift | Periodic lifted geodesic | Endpoint evaluation difference=0 | Integral of derivative=0 | Agree | None |
| 4.3 square and realness | 1; cosθ; χ₁ | Hcal1=0; Hcal cosθ=sinθ; Hcal²χ₁=−χ₁ | (−I+P₀)1=0; real sinθ; (−I+P₀)χ₁=−χ₁ | Agree | None |
| 4.3 skew-adjointness | χ₁, probability fibre | ⟨Hcalχ₁,χ₁⟩=−i | −⟨χ₁,Hcalχ₁⟩=−i | Agree | None |
| 4.3 commutation with V | χ₁ | Hcal Vχ₁=χ₁ | V Hcalχ₁=χ₁ | Agree | None |
| 4.3 commutator across zero | Sphere b,z,conjugate z | [Hcal,X]b=−a·w; on z=−ib; on conjugate z=ib | Hb; P₀Hz=−ib; P₀H(conjugate z)=ib | Signs agree | None |
| 4.3 high modes | Sphere z², mode 2 | Hcal Xz²=2ibz; X Hcal z²=2ibz | H P₀z²+P₀Hz²=0 | Commutator zero | None |
| Worked Hessian example | Height b; b² at x=e₁,v=e₂,a=e₂ | R²b=0; R²(b²)=z²/2=1/2 | Trace-free Hessians give 0; (P(v,v)−iP(v,Jv))/2=1/2 | Agree | None |
| Lean IsMode | χ₁ and χ₂ tested at k=1,t=π | χ₁(θ+π)=−χ₁; χ₂(θ+π)=χ₂ | χ₁ factor −1; wrong χ₂ would need −1 | Correct object | None |
| Lean project | u=χ₂, k=2 and 1 | Fourier integrals χ₂ and 0 | README P₂u=u, P₁u=0 | Agree | None |
| Lean isMode_project | u=χ₂, k=1 | Projected function zero | Mode-1 law 0=exp(it)·0 | Correct zero case | None |
| Lean project_of_isMode | u=χ₂, k=2 and 0 | u and 0 | Conditional branches u and 0 | Agree | None |
| Lean project_project | u=χ₂, j=k=2; j=0,k=2 | u; 0 | Conditional branches u; 0 | Agree | None |
| Lean project_comp_equivariant | F(t)=t+π, u=χ₁ | P₁(u∘F)=−χ₁ | P₁u∘F=−χ₁ | Agree | None |
| Lean orbit_hasSum; C01 | u=1+2χ₋₂, basepoint p | Orbit series=1+2exp(−2ip)χ₋₂(t) | u(t+p)=1+2exp(−2ip)χ₋₂(t) | Direct library specialization | C01 |
| Lean hasSum_project_apply | Same u, p=0 | Sum of projected values=1+2=3 | u(0)=3 | Agree | None |

- Source sample: all 15 named targets examined; the seven PSU citation groups resolve to §3.5, pp. 77–82, and §§6.1–6.5, pp. 146–167; source-access limits are below.
- Additional source checks: Lemma 6.3.2, p. 156, and Lemma 6.4.2, p. 163, support §4.2; the local proof of Propositions 6.3.5 and 6.3.8 supports the noncompact tensor dictionary.
- Pinned Fourier declarations opened: Mathlib `Analysis/Fourier/AddCircle.lean`:302,498,508,518; Tau Ceti `Analysis/Fourier/AddCircle.lean`:465, `FourierCoeffOn.lean`:92,222,243, `Decay.lean`:459; all nine match their uses.
- Pinned analytic/representation declarations opened: Mathlib `Analysis/Calculus/ParametricIntegral.lean`:437 and `SmoothSeries.lean`:72; Tau Ceti `RepresentationTheory/Compact/LocallyConvex/IsotypicProjector/Banach.lean`:56; all three cover the stated hypotheses.
- Pinned geometry declarations opened: sphere atlas/manifold/embedding at `TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Sphere.lean`:164,182,202; round comparison at `TauCeti/Geometry/Manifold/Instances/Stiefel/UnitTangent.lean`:194; tensor smoothness/evaluation, compactness, curvature, rotation, volume and Stokes contracts also inspected.
- Eight elaborated signatures compared with the README using `#check @name`: no lost binder in the submitted file; algebraic projection laws deliberately use total integrals without continuity, and inversion retains both orbit regularity hypotheses.
- Automatic checks: targeted build reported passing; independent `lake env lean` of the original file passed without warnings; dependency and section checks passed; the two failed form scans concern TeX and are covered by N01; no supplier gap or fingerprint classification was required.
- Filed text: none found.

The strongest expressible headline probe elaborated with its sole `sorry` warning, and its printed type retains compactness, finite-dimensionality and all the explicit manifold hypotheses. The successful one-tactic probe for C01 used an explicit continuous orbit map to fix inference; a preliminary implicit-argument attempt timed out, without affecting the submitted build. The original file contains no admitted theorem, sorry'd data, `set_option`, or roadmap import. Its native total Fourier-coefficient definition does not itself assert measurability or continuity; those are unnecessary for the proved algebraic identities and are supplied for inversion.

Headline inventory: absolute smooth reconstruction with differentiated tails (§§1.3, 2.4); formal adjoints and the curvature norm identity (§§1.2, 2.4); the symmetric/trace-free tensor dictionary (§4.1); symmetrized covariant differentiation and endpoint transport (§4.2); the fibre Hilbert-transform commutator (§4.3). The round smooth-function/measure comparison is the additional model theorem of §§3.1–3.2. None is stated in the submitted Lean file.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.4 | SpecialFunctionsGroupModels §3.3 | Yes, README line 809 | Yes | Positive character defines weight; the left-regular negative-weight example uses a different action. |
| 2.2 | RiemannianGeometry §1.1 | Yes, README line 109 | Yes | Curvature convention and smooth moving-frame connection forms. |
| 2.2 | RiemannianGeometry/Surfaces §3.2 | Yes, README line 402 | Yes | Its API explicitly includes dω=−K dA; only this local identity is consumed. |
| 2.2 | RiemannianManifoldsWithConvexBoundary §5.1 | Yes, README line 1097 | Yes | Ambient boundaryless sphere-bundle flow and restricted spray; no exit-time hypothesis imported. |
| 2.3 | DifferentialGeometry §1.4 | Yes, README line 936 | Yes | Lie derivative on forms, vector-field evaluation, Cartan formula. |
| 2.3 | DifferentialGeometry §5.3 | Yes, README line 1737 | Yes | Compactly supported boundaryless Stokes, with the pinned theorem named. |
| 2.3 | DifferentialGeometry §12.4 | Yes, README line 2920 | Yes | Metric volume form, measure and density/integration bridge. |
| Supplier comparison | RepresentationTheory/CompactGroups §6.4 | Yes, README line 602 | Yes, as a limitation | This finite-dimensional projector does not supply the Banach-space statement; the named Tau Ceti module does. |

These citations were resolved on main, including the suppliers also carrying open revisions. No open revision is needed for the cited numbering or statements. The exact mechanical outputs were:

```text
depcheck: 169 roadmaps, 1167 edges, 0 problem(s)
sections: 0 finding(s) against 63fe076720ae (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: differentiated smooth reconstruction, six clauses: circle action/projections → §§0.1–0.3; compact norm convergence → §0.2; derivative shifts → §1.2; arbitrary words/tails → §1.3; actual unit-tangent frame → §§2.1–2.2; compact surface specialization → §2.4. The Lean acceptance clause is R01.

Downstream use: Guillemin–Kazhdan norm identity, six clauses: oriented smooth surface → §2.1; K and its sign → RiemannianGeometry §1.1 and Surfaces §3.2; R,D and commutator → §§1.1,2.2; normalized full-support measure → §2.3; skewness/adjoints → §§1.2,2.3; mode-k norm formula → §2.4.

Downstream use: tensor correspondence and potential-tensor transport, six clauses: symmetric real-multilinear complex-valued tensors → pinned ContinuousMultilinearMap and §4.1; finite parity mode range → §4.1; trace and metric multiplication → §4.1; induced connection/symmetrization → pinned tensor-bundle modules and §4.2; geodesic generator → §2.2 and RiemannianManifoldsWithConvexBoundary §5.1; endpoint/closed-lift conclusions → §4.2 and the cited interval-integral fundamental theorem.

Overlap check: read SelbergClassZeros (#7253), AndersonWeakDisorder (#7759), BrascampLieb (#10181), RiemannianManifoldsWithConvexBoundary (main, #10191 and #6810), BranchingRandomWalkStoppingLines and RepresentationTheory/DufloMoore; the shared sphere bundle and geodesic generator belong to RiemannianManifoldsWithConvexBoundary §5.1 and the pinned libraries, as cited here; no other shared target found.

Object searches across main, open heads and board packages also distinguished NilmanifoldsAndNilsequences §5.3 (#3270), which owns quantitative Lipschitz/Fejér approximation on nilmanifolds, and GrossZagierAndArithmeticHeightsPartII §2.5, whose vertical Fourier transform is nonarchimedean intersection theory. Neither states the smooth surface calculus. The function-action comparison with compact isotypic projectors is explicit, rather than a second construction of general representation theory. The pull request adds a new folder, with no outside-folder changes, and its title and description accurately describe this head. `metadata.toml` correctly has `core = true`.

Source independence: 20 passages compared with PSU and the two pinned libraries, with no copied nonmathematical wording found; PSU has seven of the eight located in-body bibliographic citation groups (excluding the bibliography). Its contents were read: the abstract circle/operator layers precede the surface realization here, while PSU introduces geometry before Fourier analysis; the round model is separate, and the Hilbert transform follows tensors here. The dependencies §§0.2→1.3, §§1.2–1.3→2.4 and §§1.3,2.4→4.3 explain the order. No source contents are reproduced. GK and Lee were unavailable for wording comparison.

Research link: PSU (2023), §§6.3–6.4 and §6.2, uses the tensor dictionary for tensor tomography and the Hilbert commutator for geometric inverse problems and Fredholm inversion. Its Lemma 6.5.1 identifies the curvature-energy calculus used in frequency-localized arguments. These connections were read in the source, not inferred from the title.

Scope: mainstream mathematics — differential geometry and analysis; PSU, Cambridge University Press (2023), states the Fourier, tensor and Hilbert-transform targets; GK, Topology 19 (1980), supplies the curvature calculus. Venues verified from the [Cambridge publisher page](https://www.cambridge.org/core/books/geometric-inverse-problems/7339F2202A2EBE2D67EAE7BD07752F5E) and [Kazhdan’s institutional publication record](https://cris.huji.ac.il/en/publications/some-inverse-spectral-results-for-negatively-curved-2-manifolds/).

The four scope tests pass: the targets are mathematical identities and reconstruction theorems; the central notions and results occur in the published sources above; gpaternain matches PSU coauthor Gabriel P. Paternain, whose relevant source is a published monograph, while the Paternain–Uhlmann implementation is credited only as motivation; inverse problems and tensor tomography supply the research use. Lee's connection/curvature background is an established [Springer 2018 textbook, identified by its author](https://sites.math.washington.edu/~lee/Books/RM/). The lowest layer starts immediately from pinned circle coefficients, Fourier inversion and derivative estimates, rather than from missing foundational analysis. No maintainers' exception is needed.

## Not verifiable

- GK, *Some inverse spectral results for negatively curved 2-manifolds*: the legal-source service classified its Elsevier DOI as paywalled; the text and the unnumbered historical citation were not checked. PSU supplies the checked curvature identity.
- Lee, *Introduction to Riemannian Manifolds*, Chapters 4–5 and 7–8: the author page was readable, but the Springer DOI was classified as paywalled; the chapter text was not checked.
- Paternain–Uhlmann, *Gravitational lensing of the CMB as a geometric inverse problem*, and its accompanying Lean development: README line 303 supplies no locator; the legal-source search found no readable source. No comparison with that implementation was possible.

## Source issues

- **Misprint** in PSU at Lemma 6.3.2, proof, printed p. 156: the source's final derivative evaluation uses ℓ_m on a rank-(m−1) tensor; it should be Xℓ_(m−1)p; affects the proof.
- **Misprint** in PSU at Proposition 6.4.4, proof of (b) ⇒ (a), printed p. 164: the source applies ℓ_(m−1) to the function −u to recover p; it should use the inverse ℓ_(m−1)⁻¹ in both occurrences; affects the proof.

## For the human reviewers

- The implementation credited at `TauCetiRoadmap/GuilleminKazhdan/README.md`, line 303, has no repository locator and could not be found legally. Its licence and any possible code reuse could not be checked; it supplies no required mathematical input here.
