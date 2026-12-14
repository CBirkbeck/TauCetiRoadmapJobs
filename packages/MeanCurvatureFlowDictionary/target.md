Verdict: design
Name: MeanCurvatureFlowDictionary
Base: none
Owner: none

## Scope

This is a dictionary roadmap. It defines the objects that research papers on mean curvature flow use to *state* their main theorems, each in the generality those papers need. With each definition it gives the few elementary facts and examples that show the formal definition is the intended one: a computed value, a degenerate case, agreement with a notion already in the library, a non-example. It proves no theorem of a paper. Huisken's monotonicity formula, Brakke's compactness and regularity theorems, existence of level set flows and of flows with surgery, the viscosity characterisation of the level set flow, and uniqueness of cylindrical tangent flows are all left out.

**What it owns.** Twenty-nine numbered sections in six layers, each with its own *Needs* line so that a consumer can cite it alone. The numbering is a proposal; the design orders the layers by what the definitions need.

- **Layer 1, smooth flows, rescaling and entropy.**
  - §1.1 Mean curvature flow of immersions in a Riemannian manifold, with the Lagrangian flow as a named class.
  - §1.2 Parabolic similarities and rescalings of smooth flows and of families of measures, and the rescaled flows.
  - §1.3 Ancient, eternal and immortal flows.
  - §1.4 The Colding–Minicozzi entropy.
- **Layer 2, self-similar solutions.**
  - §2.1 Self-shrinkers and their entropy classes.
  - §2.2 The shrinking sphere.
  - §2.3 Generalized cylinders.
  - §2.4 Self-expanders and asymptotically conical hypersurfaces.
  - §2.5 Translating solitons.
- **Layer 3, Brakke flows.**
  - §3.1 Integral Brakke flows.
  - §3.2 Spacetime support.
  - §3.3 Regular and singular points.
  - §3.4 Convergence of Brakke flows.
  - §3.5 Tangent flows and blowdown limits.
  - §3.6 Cylindrical (spherical, neck) singular points.
- **Layer 4, Gaussian density and regularity classes.**
  - §4.1 Bounded area ratios.
  - §4.2 Gaussian density ratios and the Gaussian density.
  - §4.3 Unit-regular Brakke flows.
  - §4.4 Cyclic (mod 2) Brakke flows.
- **Layer 5, set-theoretic weak flows.**
  - §5.1 Classical flows of compact manifolds with boundary and their heat boundary.
  - §5.2 Weak set flows.
  - §5.3 The level set flow.
  - §5.4 Outer and inner flows.
  - §5.5 Fattening.
- **Layer 6, noncollapsed flows and surgery.**
  - §6.1 Mean-convex and β-uniformly two-convex hypersurfaces, domains and flows.
  - §6.2 α-noncollapsed (α-Andrews) domains and flows.
  - §6.3 Standard caps, strong δ-necks and neck replacement.
  - §6.4 (α, δ)-flows and (α, δ, H)-flows (flows with surgery).
  - §6.5 Weak (α, δ, H)-flows (surgery near generic singularities).

**Changes to the filed scope.**

1. **Layer 7 moved to Layer 1.** The scope sentence of the filed text already puts parabolic rescaling and ancient and eternal flows in the first layer, but its definition list puts them last. Tangent flows (§3.5), the shrinking sphere (§2.2), blowdown limits and the Gaussian density all use them, so they are §1.2 and §1.3.
2. **"Ancient" is a time-domain predicate on mean curvature flows and on families of measures only.** The filed entry defines an ancient solution "of a specified evolution equation". No paper in the census needs that generic predicate, and its filed *Needs* line names a unit "Maximal solution" that no roadmap or library states and that the definition does not use. The narrower owners (Poincare3D §4.1 for ancient κ-solutions of Ricci flow, HeatEquationOnTheLineAndWidder §4.3 for ancient solutions of the heat equation) are compared with, not generalised.
3. **The Gaussian area is owned by Varifolds §6.3b.** Open pull request #6212 (head e99547e) adds Varifolds §6.3a "Euclidean volume growth" and §6.3b "Gaussian area". §6.3b defines F_{x₀,t₀}(μ) for a Borel measure on a Euclidean space read in dimension k, for varifolds, for C¹ immersions with multiplicity (via §3.2a) and for embedded submanifolds, with the normalising factor (4πt₀)^{−k/2} of the measure's dimension. §1.4 here therefore defines only the entropy, the supremum of that functional. The filed entry restates the Gaussian area; under "One place per notion" it must be cited. This dependency is the first risk below.
4. **The planned units of other roadmaps do not exist.** The filed text says mean convexity and two-convexity are owned by RiemannianManifoldsWithConvexBoundary "with the planned units Mean-convex hypersurface and Uniformly two-convex hypersurface", and the parabolic boundary by PDE "with the planned unit Parabolic boundary". On main:
   - RiemannianManifoldsWithConvexBoundary has the averaged mean curvature (§1.5) and the convexity predicates of §2.1, which are strictly convex, convex and strictly concave boundary. It has no mean-convex, two-convex or noncollapsed predicate, and no open pull request or board package adds one.
   - PDE mentions a parabolic boundary only inside a Check of §6.2, with no definition.
   - What weak set flows need is the *heat boundary* of a classical flow (the initial slice together with the track of the boundary). This is a different object from the parabolic boundary of a space–time cylinder.

   By the "No gaps" rule this roadmap states them itself: §5.1 (classical flows and heat boundary), §6.1 (mean-convex, two-convex), §6.2 (α-noncollapsed) and §6.3 (caps, necks, neck replacement).
5. **The surgery entry is split and corrected.** The filed entry merges five definitions and misstates three points.
   - Haslhofer–Kleiner's discard rule (Definition 1.17(3)) discards *exactly* the components on which H > H_th everywhere. That the discarded components are diffeomorphic to D̄^N or D̄^{N−1} × S¹ is their Corollary 1.25, a theorem, and cannot be part of the definition.
   - Haslhofer–Kleiner flows are flows of *domains* K_t, and replacing a neck by caps only shrinks the domain, K♯ ⊆ K⁻ (Definition 2.4). The filed sentence about removing material "where K_t lies on the mean-convex side" and adding it elsewhere is not a definition in any source. Daniels-Holgate's Remark 3.2 says the chain K⁺ ⊆ K♯ ⊆ K⁻ holds for the *local* interior used in his flows, and fails for the interior of the whole flow at outward necks.
   - Daniels-Holgate's weak surgery flow (Definition 3.17) is defined *relative to* a given unit-regular cyclic Brakke flow whose singularities are all spherical or neck-pinches, and surgeries are confined to an (α, β)-neighbourhood of its singular set (Definition 3.6). Definition 3.6 bounds α and β by the optimal constants of four model flows (sphere, cylinder, bowl soliton, ancient oval), whose existence and values are theorems. The dictionary takes α, β, γ, the curvature levels and the neighbourhood as free data and records Daniels-Holgate's choice.
   - Huisken–Sinestrari and Brendle–Huisken use their own surgery formalisms. They are named as attribution only; Haslhofer–Kleiner's is the one defined.
6. **"Neck" means j = n − 1.** The filed generalized-cylinder and cylindrical-singularity entries call every j < n a neck. In the sources a neck is S^{n−1} × ℝ only: Lee–Zhu Definition 2.5 (one Euclidean factor) and CHHW Definitions 1.4 and 1.16. The cases j ≤ n − 2 are cylindrical but not necks.
7. **Translating solitons added (§2.5).** The main theorem of Lotay–Schulze–Székelyhidi concludes that a flow "is a translator" (their Definition 2.8), and no roadmap defines one. RiemannianGeometry R4.9.6 and R4.9.6b use planar translators (the grim reaper) and planar shrinkers inside their proofs, which is the n = 1 planar case.
8. **Bounded area ratios get their own section (§4.1).** The filed Gaussian-density entry states the hypothesis inline. Lotay–Schulze–Székelyhidi §2.2, CMS Definition 1.6 and CHHW footnote 13 use it as a standing assumption, and it is equivalent to finite entropy for a single measure (§4.1 Check 3).
9. **Localized Gaussian density is optional.** The filed entry defines Θ in an open set U through cutoff-localized ratios "(Ecker, White)". Neither text was read: White's 2005 Annals paper and Ecker's book were not fetched. The design states the localized ratio only if it finds a legal source; otherwise §4.2 is stated for flows in ℝ^N with bounded area ratios. RiemannianGeometry R4.9.6b's cutoff ratio Θ_χ for curves on surfaces is a narrower relative and is the n = 1 comparison.
10. **The level set flow is defined by a construction.** The filed entry defines it as "the largest weak set flow". That a largest one exists is Hershkovits–White (Avoidance) Theorem 19. §5.3 defines it as the closure of the union of all weak set flows with the given generator (Ilmanen's lectures, Lecture 2; the proof of Hershkovits–White Theorem 19), or by the iterated removal of CCMS §2.3. Its being a weak set flow, its maximality among weak set flows, the agreement of the two constructions, the semigroup law (Hershkovits–White Proposition 21) and the viscosity characterisation (their Theorem 22) are theorems, left out.
11. **Variant formulations are recorded.**
    - *Brakke inequality.* Lahiri (B1)–(B5) list the variants and prove them equivalent, a theorem.
    - *Unit-regularity.* Density one implies regular (CCMS §2.6, CHHW §2); backwardly regular implies regular (CHHW §1.1). Their equivalence rests on White's local regularity theorem.
    - *Cyclicity.* Local reduced-boundary form; White's mod-2 flat-chain form (White 2009 §4.1).
    - *Convergence.* Measure convergence at every time (CCMS §2.6) or at almost every time (White 2009 (30)).

    Each section picks one form and records the others with their locators.
12. **A cylindrical singular point of a level set flow is taken relative to a Brakke flow given as data.** The filed entry says "through its Brakke flow", but a level set flow carries no canonical Brakke flow. Lee–Zhu apply Definition 2.5 to mean-convex level set flows, where one is supplied by a theorem.
13. **Index range of generalized cylinders.** It is 1 ≤ j ≤ n, as in CMS Definition 1.8(3). CCMS2021 (page 5) prints j = 1, …, k, a misprint. Lee–Zhu index by the number k of Euclidean factors and let k run to n, where S^0 of radius 0 is degenerate; the dictionary uses 0 ≤ k ≤ n − 1.
14. **Expander Check 2 corrected.** "H⃗ points inward and x^⊥ outward" holds only for spheres enclosing the origin. For a sphere of radius r centred at c, ⟨x, ν_out⟩ = r + ⟨c, ν_out⟩. This is constant only when c = 0, and then it is positive, so it never equals the constant −2n/r that the expander equation requires.

**Already owned elsewhere, cited and not redefined.**

- **Second fundamental form, normal projection and mean curvature of immersions.**
  - RiemannianGeometry R5a: conventions, with B(X, Y) = −⟨X, Y⟩ν on the outward unit sphere.
  - RiemannianGeometry R5a.2: the *averaged* H = tr B/m; its Check gives tr B = −2ν on the unit 2-sphere.
  - Tau Ceti `TauCeti.immersionSecondFundamentalFormAt`, `TauCeti.immersionMeanCurvatureVector` (averaged, (finrank)⁻¹ times the metric trace, for the metric supplied on the source), `TauCeti.immersionPrincipalCurvatures` and `TauCeti.inducedRiemannianMetric`.
  - Tau Ceti `TauCeti.secondFundamentalForm` for maps between normed spaces.

  The flow uses the unaveraged trace H⃗ = tr B, n times R5a.2's averaged vector.
- **Varifolds.** Varifolds owns the mean curvature of C² embedded submanifolds and of varifolds, in the trace (unaveraged) normalisation (Conventions), with:
  - weight (§1.3) and varifold convergence (§1.4);
  - integral varifolds v(Γ, θ) (§2.2);
  - push-forward (§3.1) and dilations (§3.2, `Euclidean.blowUp`);
  - first variation and the generalized mean curvature (§4.1–§4.4: `Euclidean.firstVariation`, `Euclidean.HasLocallyBoundedFirstVariation`, `Euclidean.generalizedMeanCurvature`, the Riesz decomposition);
  - `TauCeti.VarifoldTendsto`, `Euclidean.weight`.

  At pull request #6212 it also owns the varifold and area measure of an immersion (§3.2a), Euclidean volume growth (§6.3a) and the Gaussian area (§6.3b). Varifolds' own scope list puts Brakke flows outside it and names them among the future consumers of its Layers 1–8.
- **Sets of finite perimeter and the reduced boundary.** GeometricMeasureTheory Conventions (`TauCeti.perimeter`, `TauCeti.reducedBoundary`) and Layer 5 (§5.3 De Giorgi's structure theorem).
- **Curve-shortening flow of embedded curves on surfaces.** RiemannianGeometry R4.9.6 and R4.9.6b: localized Gaussian ratio Θ_χ, Type I/II, planar shrinkers and translators inside proofs; and the Tau Ceti hypothesis `curveVelocity … = curveCurvatureVector …` in `TauCeti/Geometry/RicciFlow/Curve/Shortening.lean`. These are narrower; §1.1 states the general flow and says so.
- **Intrinsic parabolic rescaling of metric families.** Poincare3D Conventions, SingularRicciFlows Conventions, and Tau Ceti `TauCeti.Manifold.parabolicRescale` (g_Q(s) = Q g(t₀ + s/Q)). §1.2 is the extrinsic counterpart and states the agreement.
- **Lagrangian geometry.** Tau Ceti `TauCeti.SmoothTwoForm.IsNondegenerate.IsLagrangianMap`, with the symplectic form `imInnerSymplecticForm` on `EuclideanSpace ℂ ι`; CalibratedGeometry §5.3 (special Lagrangians, phase, H = J∇θ).
- **Convex boundaries.** RiemannianManifoldsWithConvexBoundary §1.5 (Weingarten map, principal curvatures, averaged H with H = 1 on the unit sphere bounding the ball), §2.1 (convexity predicates) and §3.6 (comparison with R5a). These are compared with in §6.1.
- **Mathlib.** Radon measures, weak convergence and `MeasureTheory.Measure.map`; Hausdorff measure; `MeasureTheory.Measure.support`; `GaussianFourier.integral_rexp_neg_mul_sq_norm`; closures and interiors; `Manifold.IsSmoothEmbedding`. Mathlib has no mean curvature flow.

**Left out (theorems).**

- Huisken's monotonicity formula and the existence of the limits defining the Gaussian density.
- Brakke's and Ilmanen's compactness theorems (Ilmanen 1994 §7) and Brakke's and White's regularity theorems.
- That the support of a Brakke flow is a weak set flow (Ilmanen 1994 §10.5).
- Existence and maximality of the level set flow (Hershkovits–White Avoidance Theorem 19), its semigroup law and viscosity characterisation (Theorem 22; Evans–Spruck, Chen–Giga–Goto), and non-fattening of all but countably many level sets (Ilmanen 1994 §11.3–§11.4).
- The comparison of outer flows with the level set flow (Hershkovits–White 2020 Proposition A3, Theorems B5 and C10).
- Preservation of Lagrangian condition, noncollapsing and two-convexity under the flow.
- Existence of flows with surgery (Haslhofer–Kleiner Theorem 1.21).
- Uniqueness of cylindrical tangent flows.
- Classification results (ancient ovals, bowl solitons, Angenent–Daskalopoulos–Sesum, CHHW Theorem 1.5).
- The Lagrangian classes "zero-Maslov", "almost calibrated" and "exact" of Lotay–Schulze–Székelyhidi Definitions 2.1–2.2. They are definitions, but outside the filed list and needing the Lagrangian angle; they are left for a later Lagrangian roadmap.
- Ancient ovals (Angenent–Daskalopoulos–Sesum Definition 1.2) and the bowl soliton are named by several sources. The design may add them as named classes (an oval is a compact smooth noncollapsed ancient flow that is not self-similar), but no filed definition needs them once §6.5 takes its constants as data.

## Final targets

All twenty-nine are definitions with their elementary facts and Checks. Locators are to the versions read, listed in `sources.toml`. Throughout, H⃗ is the unaveraged mean curvature vector, tr B. For a cooriented hypersurface with unit normal ν, the scalar is H = −⟨H⃗, ν⟩. With ν outward, H = n/R on the n-sphere of radius R (Colding–Minicozzi (0.1)–(0.2), Angenent–Daskalopoulos–Sesum (1.1)). CCMS2020 §2.8 uses the inward normal of a domain and H⃗ = Hν_in, which gives the same H on spheres bounding balls. The design fixes one convention and records the other.

**T1.1 (§1.1) Mean curvature flow.**

- **Definition.** Let M be an n-manifold, possibly noncompact and possibly with boundary; (N, g) a Riemannian manifold of dimension at least n (ℝ^N with the Euclidean metric is the main case); and I ⊆ ℝ an interval. A mean curvature flow is a map F : M × I → N with the following properties.
  - Each F(·, t) is an immersion.
  - F is continuous on M × I, and C^{2,1} (twice in space, once in time) on M° × I°. "Smooth" is the classical case.
  - (∂_t F)^⊥ = H⃗_{F(·,t)} on M° × I°, where ⊥ is the projection to the normal space of the immersion F(·, t) for g, and H⃗ = tr_{F_t^*g} B.

  In Tau Ceti terms, H⃗ is (dim M) · `immersionMeanCurvatureVector` for the pulled-back metric `inducedRiemannianMetric`.
- **Geometric flow.** Composing with a C^{2,1} family of diffeomorphisms φ_t of M does not change the normal velocity or the spacetime track {(F(p, t), t)}. Flows related this way define the same geometric flow.
- **Hypersurface form.** ⟨∂_t F, ν⟩ = −H (Angenent–Daskalopoulos–Sesum (1.1), Colding–Minicozzi (0.1)).
- **Lagrangian mean curvature flow** (Lotay–Schulze–Székelyhidi §2.2). N = ℂⁿ ≅ ℝ^{2n}, M of dimension n, and every slice F(·, t) Lagrangian (`IsLagrangianMap` for `imInnerSymplecticForm`). No further condition. That the Lagrangian condition is preserved is a theorem, left out.
- **Checks.**
  1. Filed Check 1. The sphere of radius R in ℝ^{n+1} flows by r(t) = √(R² − 2nt). With R5a.2's averaged vector the radius would be √(R² − 2t).
  2. Filed Check 2. A minimal immersion (H⃗ = 0), such as an affine n-plane or the catenoid, is a static flow.
  3. Filed Check 3. The grim reaper y = t − log cos x (|x| < π/2) is a curve-shortening flow (n = 1): its normal speed and its curvature both equal cos x.
  4. Filed Check 4. Reparametrising by φ_t adds only a tangent vector to ∂_t F.
  5. Sign agreement. On the unit n-sphere, tr B = −n ν_out (R5a.2 Check for n = 2), so H = n for the outward normal.
  6. Agreement with Tau Ceti's curve-shortening hypothesis. A family of curves in a Riemannian surface with `curveVelocity … = curveCurvatureVector …` at every time is a mean curvature flow with n = 1 in this sense, with zero tangential velocity. This is the normal parametrisation that RiemannianGeometry R4.9.6 uses.
  7. A special Lagrangian n-plane in ℂⁿ (CalibratedGeometry §5.3, constant phase) is a static Lagrangian mean curvature flow.
- **Needs.** RiemannianGeometry R5a, R5a.2; Tau Ceti immersion carriers above; Mathlib manifolds and derivatives on products.
- **Used by.** All seven papers of the filed census (CCMS2020, CCMS2021, CMS2023, Lee–Zhu, Chodosh–Daniels-Holgate–Schulze, Lotay–Schulze–Székelyhidi, Angenent–Daskalopoulos–Sesum).

**T1.2 (§1.2) Parabolic similarities and rescalings.**

- **Definition.** For λ > 0, R ∈ O(N) and (a, b) ∈ ℝ^N × ℝ, the parabolic similarity is P(x, t) = (a + λRx, b + λ²t). It acts on:
  - a flow F on I by (P·F)(p, s) = a + λR F(p, (s − b)/λ²), on the interval b + λ²I;
  - a family (μ_t)_{t∈I} of Radon measures on ℝ^N, read in dimension n, by (P·μ)_s = λⁿ (x ↦ a + λRx)_* μ_{(s−b)/λ²}.

  The centred dilation about X₀ = (x₀, t₀) is D_{X₀,λ}: on measures, s ↦ λⁿ (x ↦ λ(x − x₀))_* μ_{t₀ + s/λ²}, with D_λ = D_{(0,0),λ} (Lotay–Schulze–Székelyhidi Definition 2.5; CHHW (7) and footnote 3; Colding–Minicozzi page 3).
- **Rescaled flows, named variants.**
  - The rescaled flow of a flow defined for t < 0 is τ ↦ e^{τ/2} M_{−e^{−τ}} (Lotay–Schulze–Székelyhidi Definition 2.6). It moves with normal velocity H⃗ + x^⊥/2.
  - The forward rescaled flow of a flow on (0, T) is τ ↦ e^{−τ/2} M_{e^τ} (Chodosh–Daniels-Holgate–Schulze §2.7), with normal velocity H⃗ − x^⊥/2.
- **Library conventions.** Varifolds §3.2 dilates by y ↦ r⁻¹(y − x), and §6.3a uses μ_{x,r}(A) = r^{−k} μ(x + rA). So the spatial part of D_{X₀,λ} is Varifolds' dilation with r = 1/λ. The design states this as a Check, because the two parameters run in opposite directions.
- **Checks.**
  1. Filed Check 1. Factor 2 multiplies the n-area of a slice by 2ⁿ and time intervals by 4.
  2. Filed Check 2. D_λ ∘ D_μ = D_{λμ}.
  3. Filed Check 3. The static multiplicity-one n-plane through 0 is fixed by every D_λ.
  4. P·F is again a mean curvature flow, because H⃗_{λΣ}(λx) = λ⁻¹ H⃗_Σ(x).
  5. Agreement with `TauCeti.Manifold.parabolicRescale`. The metric induced by s ↦ λ(F(·, t₀ + s/λ²) − x₀) is the parabolic rescaling with Q = λ² of the family of metrics induced by F (Poincare3D Conventions).
- **Needs.** T1.1; Varifolds §3.1 and §3.2; Mathlib `MeasureTheory.Measure.map`; Tau Ceti `parabolicRescale`.
- **Used by.** Lotay–Schulze–Székelyhidi, Angenent–Daskalopoulos–Sesum, CHHW, Daniels-Holgate (Definition 2.6), Lee–Zhu (Definition 2.3).

**T1.3 (§1.3) Ancient, eternal and immortal flows.**

- **Definition.** A mean curvature flow, or a family of Radon measures (a Brakke flow in particular), indexed by an interval I is:
  - *ancient* if inf I = −∞, that is, I ⊇ (−∞, T) for some T (CHHW Definition 1.1; Angenent–Daskalopoulos–Sesum page 2);
  - *eternal* if I = ℝ;
  - *immortal* if sup I = +∞, as for the expanding solutions of Chodosh–Daniels-Holgate–Schulze §2.5.

  No maximality, curvature, nonflatness or noncollapsing condition is part of the definition.
- **Checks.**
  1. Filed Checks 1–3: the static plane is eternal; the shrinking sphere is ancient; restricting an eternal flow to (−∞, 0) gives an ancient flow.
  2. Parabolic similarities (T1.2) preserve each class.
  3. Comparison: Poincare3D §4.1's ancient κ-solutions and HeatEquationOnTheLineAndWidder §4.3's ancient solutions use the same time-domain condition for other equations.
- **Needs.** T1.1, T1.2.
- **Used by.** Lotay–Schulze–Székelyhidi, Angenent–Daskalopoulos–Sesum, CHHW.

**T1.4 (§1.4) The Colding–Minicozzi entropy.**

- **Definition.** For a Borel measure μ on ℝ^N read in dimension n, λ(μ) = sup_{x₀∈ℝ^N, t₀>0} F_{x₀,t₀}(μ) ∈ [0, ∞]. Here F_{x₀,t₀} is Varifolds §6.3b's Gaussian area (pull request #6212), which is (4πt₀)^{−n/2} ∫ e^{−|x−x₀|²/(4t₀)} dμ (Colding–Minicozzi (0.5)–(0.6); CMS Definition 1.6; CCMS2020 (2.5)).
  - For an immersed or embedded n-submanifold, μ is its area measure counted with multiplicity (Varifolds §3.2a and §6.3b).
  - For a family (μ_t)_{t∈I}: λ = sup_t λ(μ_t) (CCMS2020 (2.6)).
  - λ(Sᵏ) denotes the entropy of a round k-sphere in ℝ^{k+1}.
  - λ(S^{−1}) := 2 is a convention (CMS2023, before Corollary 1.23). λ(S⁰) = 2 is computed (Check 3).
- **Checks.**
  1. Filed Check 1. A multiplicity-one n-plane has F_{x₀,t₀} = e^{−d²/(4t₀)} ≤ 1, with d the distance from x₀ (Varifolds §6.3b Check), so λ = 1. A multiplicity-k plane has λ = k.
  2. Filed Check 2. λ is invariant under rigid motions and under x ↦ cx with the n-dimensional push-forward, since F_{cx₀,c²t₀}(c·μ) = F_{x₀,t₀}(μ) (the scaling law of Varifolds §6.3b).
  3. Filed Check 3. For two points (n = 0), F_{x₀,t₀} < 2 and → 2 as t₀ → ∞, so λ(S⁰) = 2.
  4. λ(S¹) ≥ √(2π/e) ≈ 1.520, by the circle computation of Varifolds §6.3b. The equality is Stone's computation, cited in CMS2023 Remark 1.9, and is not a Check.
- **Needs.** Varifolds §3.2a, §6.3a, §6.3b; Mathlib `iSup` on `ℝ≥0∞`.
- **Used by.** CCMS2020, CCMS2021, CMS2023, Lee–Zhu, Lotay–Schulze–Székelyhidi.

**T2.1 (§2.1) Self-shrinkers.**

- **Definition.** An immersed n-submanifold Σ of ℝ^N is a self-shrinker (centred at the origin, extinct at time 0) if H⃗ + x^⊥/2 = 0 (CCMS2020 (2.4); CMS Definition 1.8; Colding–Minicozzi (0.3)). The codimension is arbitrary; hypersurfaces are the main case, and Lagrangian shrinkers are included.
  - The shrinking flow centred at (a, T) is t ↦ a + √(T − t) Σ for t < T.
  - The classes of CMS Definition 1.8 are named. 𝒮_n is the set of complete smooth embedded shrinkers in ℝ^{n+1} with λ < ∞. 𝒮*_n is its non-flat part, and 𝒮_n(Λ) is the part with λ < Λ.
  - The equivalent characterisations of CCMS2020 §2.7 (minimal for a conformally Gaussian metric, critical for F) are recorded, not stated.
- **Checks.**
  1. Filed Checks 1–2. A hyperplane is a shrinker exactly when it passes through 0. S^n(r) about 0 is a shrinker exactly when r² = 2n.
  2. Filed Check 3. Σ is a shrinker iff t ↦ √(−t)Σ, t < 0, is a mean curvature flow, by the scaling of H⃗.
  3. Shrinkers are exactly the stationary points of the rescaled flow (T1.2; Lotay–Schulze–Székelyhidi (2.1)).
- **Needs.** T1.1, T1.2, T1.4; RiemannianGeometry R5a.2.
- **Used by.** CCMS2020, CCMS2021, CMS2023, Angenent–Daskalopoulos–Sesum.

**T2.2 (§2.2) The shrinking sphere.**

- **Definition.** For a ∈ ℝ^{n+1} and T ∈ ℝ, the flow M_t = {x : |x − a| = √(2n(T − t))}, t < T. It is the shrinking flow of the shrinker S^n(√(2n)) centred at (a, T) (T2.1).
- **Checks.** Filed Checks 1–3: the radius solves r′ = −n/r; the flow is ancient and becomes extinct at the single point (a, T); for n = 1 it is the circle of radius √(2(T − t)). Its continuation by the zero measure for t ≥ T is a Check of T3.1.
- **Needs.** T1.1, T1.3, T2.1.
- **Used by.** CCMS2020, CMS2023, Angenent–Daskalopoulos–Sesum.

**T2.3 (§2.3) Generalized cylinders.**

- **Definition.** For 1 ≤ j ≤ n, C_j = S^j(√(2j)) × ℝ^{n−j} ⊂ ℝ^{n+1}, and its images under O(n+1). Its shrinking flow is S^j(√(−2jt)) × ℝ^{n−j}, t < 0. The set 𝒮^gen_n of CMS Definition 1.8(3) is the set of all of them.
  - j = n is the sphere.
  - j = n − 1 is the round neck S^{n−1}(√(2(n−1))) × ℝ.
  - j ≤ n − 2 are the higher cylinders.

  Lee–Zhu's indexing by the number k = n − j of Euclidean factors (0 ≤ k ≤ n − 1) is a relabelling. The hyperplane, filed as "j = 0", is not a generalized cylinder.
- **Checks.**
  1. Filed Check 1. S^j(r) × ℝ^{n−j} has |H⃗| = j/r along the inward normal of the sphere factor, so it is a shrinker iff r = √(2j).
  2. Filed Check 2. j = n gives S^n(√(2n)), and S¹(√2) × ℝ ⊂ ℝ³ is the neck for n = 2.
  3. Filed Check 3. λ(C_j) = λ(S^j). The Gaussian area of a product factors by Fubini, and the Euclidean factor contributes 1 for every centre (Varifolds §6.3b plane Check); CMS Remark 1.7.
- **Needs.** T1.4, T2.1, T2.2.
- **Used by.** CCMS2021, CMS2023, Lee–Zhu, CHHW.

**T2.4 (§2.4) Self-expanders.**

- **Definition.** An immersed n-submanifold Σ of ℝ^N is a self-expander if H⃗ = x^⊥/2. Equivalently, t ↦ √t Σ, t > 0, is a mean curvature flow (Chodosh–Daniels-Holgate–Schulze (2.2)–(2.3)).
  - A hypersurface Σ ⊂ ℝ^{n+1} is smoothly asymptotic to a cone C if ρΣ → C in C^∞_loc(ℝ^{n+1} ∖ {0}) as ρ ↓ 0.
  - C is a smooth (regular) cone if it is the cone over a smooth closed embedded hypersurface of S^n (§2.5 there).
- **Checks.**
  1. Filed Check 1. A hyperplane through 0 is both a shrinker and an expander.
  2. Filed Check 2, corrected as in change 14. No round sphere is an expander, whatever its centre.
  3. Filed Check 3. The flow equation of √t Σ at time t is the expander equation.
  4. Expanders are exactly the stationary points of the forward rescaled flow (T1.2).
- **Needs.** T1.1, T1.2, T2.1.
- **Used by.** CCMS2020, Chodosh–Daniels-Holgate–Schulze.

**T2.5 (§2.5) Translating solitons.**

- **Definition.** For v ∈ ℝ^N ∖ {0}, an immersed n-submanifold Σ of ℝ^N is a translator with velocity v if H⃗ = v^⊥. Equivalently, t ↦ Σ + tv is a mean curvature flow, which is eternal (Lotay–Schulze–Székelyhidi Definition 2.8, there with v = κe_z in ℂⁿ).
- **Checks.**
  1. The grim reaper graph y = −log cos x is a translator with v = e₂: its curvature cos x equals ⟨e₂, ν⟩.
  2. An n-plane containing the direction v is a translator (Lotay–Schulze–Székelyhidi Remark 2.9). An n-plane not containing it is not, since H⃗ = 0 and v^⊥ ≠ 0.
  3. λΣ is a translator with velocity λ⁻¹v.
  4. Agreement for n = 1 in ℝ² with the planar translators used inside RiemannianGeometry R4.9.6 and R4.9.6b.
- **Needs.** T1.1, T1.3.
- **Used by.** Lotay–Schulze–Székelyhidi (main theorem).

**T3.1 (§3.1) Integral Brakke flows.**

- **Definition** (CCMS2020 §2.4). Let U ⊆ ℝ^N be open, n ≤ N, and I an interval. An n-dimensional integral Brakke flow in U is a family (μ_t)_{t∈I} of Radon measures on U with three properties.
  1. For almost every t, μ_t is the weight (Varifolds §1.3) of an integral n-varifold V_t (Varifolds §2.2) with locally bounded first variation (§4.3) and generalized mean curvature H_t (§4.4).
  2. For every [t₁, t₂] ⊆ I and compact K ⊆ U, ∫_{t₁}^{t₂} ∫_K (1 + |H_t|²) dμ_t dt < ∞.
  3. (Brakke's inequality.) For every [t₁, t₂] ⊆ I and every f ≥ 0 in C¹_c(U × [t₁, t₂]),

     ∫ f(·, t₂) dμ_{t₂} − ∫ f(·, t₁) dμ_{t₁} ≤ ∫_{t₁}^{t₂} ∫ (−|H|² f + H · ∇f + ∂_t f) dμ_t dt.

  An integer-rectifiable Radon measure determines its integral varifold (Varifolds §2.1–§2.2), so V_t is a function of μ_t.
- **Variants recorded.**
  - Ilmanen's upper-derivative form, with time-independent test functions and the integrand read as −∞ where undefined (CHHW §2 page 22, after Ilmanen 1994 §6).
  - The perpendicularity requirement H ⊥ Tan(V_t) in CCMS2020 §2.4 (1).
  - The filed requirement that δV_t have no singular part.
  - Lahiri's formulations (B1)–(B5), whose equivalence (his Main Result) is a theorem.

  The design fixes one and records the others. Flows in ℂⁿ ≅ ℝ^{2n} are included. A Riemannian-ambient form, on Varifolds' bundle carriers, is not needed by any census paper.
- **Checks.**
  1. Filed Check 1. The plane for t < 0 followed by 0 for t ≥ 0 satisfies the inequality: for a < 0 ≤ b it reduces to 0 ≤ ∫ f(·, 0) over the plane.
  2. Filed Check 2. A static unit circle in ℝ² is not a Brakke flow (0 ≤ −2π(t₂ − t₁) fails).
  3. Filed Check 3. A multiplicity-two plane is an integral Brakke flow; multiplicity 1/2 is not integral.
  4. Filed Check 4. A smooth flow of closed embedded n-submanifolds, in any codimension, gives μ_t = Hⁿ⌞M_t with equality, since div_M X = −⟨X, H⃗⟩ for normal X.
  5. The shrinking sphere continued by 0 after T is a Brakke flow.
  6. Parabolic similarities (T1.2) preserve Brakke flows.
- **Needs.** Varifolds §1.3, §2.1–§2.2, §4.1–§4.4; T1.1, T1.2; Mathlib Radon measures, `C¹` functions with compact support.
- **Used by.** Lotay–Schulze–Székelyhidi, CHHW, CCMS2020, CMS2023, Daniels-Holgate.

**T3.2 (§3.2) Spacetime support.**

- **Definition.** supp 𝓜 is the closure in U × I of ⋃_t supp μ_t × {t} (CMS Definition 1.11).
- **Variants.** The support of the spacetime measure μ_t ⊗ dt, which is contained in it, and the choice to keep or delete the initial slice.
- **Checks.** Filed Checks 1–2: for a smooth compact flow the support is its track; for the shrinking sphere continued by 0, it contains (a, T) although μ_T = 0.
- **Needs.** T3.1; Mathlib `MeasureTheory.Measure.support`.
- **Used by.** CMS2023.

**T3.3 (§3.3) Regular and singular points.**

- **Definition** (CMS Definitions 1.10–1.11). P_r(x, t) = B_r(x) × (t − r², t + r²) is the forwards-backwards parabolic ball. A point X ∈ supp 𝓜 is *regular* if, for some r > 0, 𝓜 restricted to P_r(X) is the multiplicity-one Brakke flow of a smooth mean curvature flow of properly embedded n-submanifolds of B_r(x). It is *singular* if it is not regular and the flow is defined at times slightly before t. Points off the support are neither.
- **Checks.** Filed Checks 1–3: smooth multiplicity-one flows are regular after the initial time; the extinction point of the shrinking sphere is singular; a static multiplicity-two plane has no regular point.
- **Needs.** T1.1, T3.1, T3.2.
- **Used by.** CCMS2020, CCMS2021, CMS2023, Lee–Zhu.

**T3.4 (§3.4) Convergence of Brakke flows.**

- **Definition** (CCMS2020 §2.6). 𝓜_i ⇀ 𝓜 on U × I if:
  1. μ^i_t → μ_t as Radon measures for every t ∈ I; and
  2. for almost every t, some subsequence, depending on t, of the varifolds V^i_t converges as varifolds (Varifolds §1.4) to V_t.

  For flows on growing domains (blow-ups, blowdowns), convergence is on compact subsets of the limit domain.
- **Variant.** White 2009 §4.2 (30)–(31) asks for measure convergence at almost every t only.
- **Checks.**
  1. Filed Check 1. The static planes {x_N = 1/i} converge to {x_N = 0}.
  2. Filed Check 2, with its limit stated exactly. The flows equal to a plane for t < 1/i and to 0 afterwards converge to the flow equal to the plane for t ≤ 0 and to 0 for t > 0. Under White's variant, the flow vanishing from t = 0 on is also a limit; this shows that the two variants differ.
- **Needs.** T3.1; Varifolds §1.4 (`TauCeti.VarifoldTendsto`).
- **Used by.** Lotay–Schulze–Székelyhidi, CCMS2020, CMS2023.

**T3.5 (§3.5) Tangent flows and blowdown limits.**

- **Definition.** For a Brakke flow 𝓜 in ℝ^N and X₀ ∈ supp 𝓜 after the initial time, a *tangent flow* at X₀ is any limit (T3.4) of D_{X₀,λ_j}𝓜 along some λ_j → ∞ (Colding–Minicozzi page 3; CHHW §2 page 22; Daniels-Holgate Definition 2.7; Lee–Zhu Definition 2.3(3)). A *blowdown limit* (tangent flow at −∞) of an ancient flow is a limit of D_{λ_j}𝓜 along λ_j → 0 (CHHW Definition 1.3).
- **Named variants.** Limit flows and special limit flows with moving centres (Lee–Zhu Definition 2.3(1)–(2)) and White's blow-up flows (White 2009 §4).
- **Left out.** Existence and backward self-similarity, which follow from Huisken's monotonicity and Brakke compactness.
- **Checks.** Filed Checks 1–3: the tangent flow at a regular point is the static multiplicity-one tangent plane; every D_λ of the shrinking sphere about its extinction point is the shrinking sphere about (0, 0); a shrinking flow √(−t)Σ is its own tangent flow at (0, 0) and its own blowdown.
- **Needs.** T1.2, T1.3, T3.1, T3.3, T3.4; T2.1 for Check 3.
- **Used by.** CCMS2021, Lee–Zhu, CHHW, Daniels-Holgate.

**T3.6 (§3.6) Cylindrical singular points.**

- **Definition.** A singular point X of an n-dimensional Brakke flow in ℝ^{n+1} is *cylindrical of type j* (1 ≤ j ≤ n) if some tangent flow at X is the multiplicity-one shrinking flow of a rotation of C_j (T2.3). The design fixes how the model is continued for t ≥ 0, by 0 or by comparing only for t < 0, as in CHHW Definition 1.4.
  - It is *spherical* for j = n and a *neck* for j = n − 1 (Lee–Zhu Definition 2.5; CHHW Definitions 1.4 and 1.16).
  - The generic singular set sing_gen of CMS Definition 1.11(3) and CCMS2021 Definition 1.6 is the set of cylindrical points.
  - For a level set flow, the notion is taken relative to a Brakke flow given as data whose support is the flow's track.
  - Uniqueness of the cylinder is a theorem and is not used.
- **Checks.**
  1. Filed Check 1. The extinction point of the shrinking sphere is spherical.
  2. Filed Check 2. A regular point is not cylindrical, nor is the extinction point of a multiplicity-two shrinking sphere.
  3. (0, 0) is a neck point of the shrinking neck flow S^{n−1}(√(−2(n−1)t)) × ℝ, by T3.5 Check 3.
- **Needs.** T2.3, T3.3, T3.5.
- **Used by.** CMS2023, CCMS2021, Lee–Zhu, CHHW, Daniels-Holgate.

**T4.1 (§4.1) Bounded area ratios.**

- **Definition.** A family (μ_t)_{t∈I} of Radon measures on ℝ^N, read in dimension n, has bounded area ratios if sup_{t∈I, y∈ℝ^N, R>0} R^{−n} μ_t(B_R(y)) < ∞ (Lotay–Schulze–Székelyhidi §2.2). Each μ_t then has Euclidean volume growth in the sense of Varifolds §6.3a.
- **Checks.**
  1. The multiplicity-k plane has bound kω_n.
  2. The shrinking sphere has bounded area ratios.
  3. For a single measure, λ(μ) < ∞ iff sup_{y,R} R^{−n} μ(B_R(y)) < ∞.
     - F_{y,R²}(μ) ≥ (4πR²)^{−n/2} e^{−1/4} μ(B_R(y)) gives one direction.
     - The radial form of Varifolds §6.3b gives λ(μ) ≤ Λ/ω_n for the other.

     This is CHHW footnote 13 made explicit.
- **Needs.** T1.4; Varifolds §6.3a, §6.3b.
- **Used by.** Lotay–Schulze–Székelyhidi, CMS2023 (Definition 1.6), CHHW.

**T4.2 (§4.2) Gaussian density.**

- **Definition** (CCMS2020 (2.1)–(2.3); Chodosh–Daniels-Holgate–Schulze §2.4; CHHW (34)–(36)). Let 𝓜 be a Brakke flow in ℝ^N with bounded area ratios (T4.1). For X = (x, t) and r > 0 with t − r² ∈ I, Θ(X, r) = F_{x,r²}(μ_{t−r²}).
  - Θ(X) = limsup_{r↓0} Θ(X, r); it is a limit by Huisken's monotonicity, a theorem left out.
  - For an ancient flow, the density at −∞ is limsup_{r→∞} Θ(X, r).
  - The localized form is optional (change 9).
- **Checks.**
  1. Filed Check 1. On the static multiplicity-k plane, Θ(X, r) = k e^{−d²/(4r²)}, so Θ = k on the plane and 0 off it.
  2. Filed Check 2. For the shrinking circle ∂B_{√(−2t)} ⊂ ℝ² at (0, 0), Θ(X, r) = √(2π/e) for every r.
  3. Θ is invariant under parabolic similarities.
  4. Θ(X, r) ≤ λ(𝓜).
- **Needs.** T1.2, T1.4, T3.1, T3.2, T4.1; Varifolds §6.3b.
- **Used by.** CCMS2020, Chodosh–Daniels-Holgate–Schulze, CHHW.

**T4.3 (§4.3) Unit-regular Brakke flows.**

- **Definition** (CCMS2020 §2.6; Chodosh–Daniels-Holgate–Schulze §2.4; CHHW §2 page 22). An integral Brakke flow is unit-regular if every spacetime point X after the initial time with Θ(X) = 1 is a regular point (T3.3).
- **Variant.** "Every backwardly regular point is regular" (CHHW §1.1, after White 2005 and Schulze–White) is recorded; the equivalence is a theorem.
- **Checks.** Filed Checks 1–3: a smooth multiplicity-one flow on an open time interval is unit-regular; the plane vanishing at t = 0 is not (Θ = 1 at its points of time 0); a static multiplicity-two plane is, vacuously.
- **Needs.** T3.3, T4.2.
- **Used by.** CCMS2020, CCMS2021, CMS2023, Chodosh–Daniels-Holgate–Schulze, CHHW, Daniels-Holgate.

**T4.4 (§4.4) Cyclic Brakke flows.**

- **Definition.** Let 𝓜 be an n-dimensional integral Brakke flow in an open U ⊆ ℝ^{n+1}, with V_t = v(Γ_t, θ_t) as in Varifolds §2.2. 𝓜 is cyclic (mod 2) if, for almost every t, every x ∈ U has a ball B ⊆ U and a set E of locally finite perimeter in B such that {θ_t odd} ∩ B agrees with the reduced boundary ∂*E up to an Hⁿ-null set (GeometricMeasureTheory Conventions and §5.3).
- **Recorded form.** White 2009 §4.1: the mod-2 flat chain [V_t] has no boundary (CCMS2020 §2.6), with the local version "cyclic in W × J". The equivalence is a theorem; GeometricCurrents has no mod-2 flat chains.
- **Checks.**
  1. Filed Check 1. A smooth closed embedded flow is cyclic: each slice is the reduced boundary of the region it bounds.
  2. Filed Check 2. A static multiplicity-two plane is cyclic, since its odd set is empty.
  3. Filed Check 3. The static triple junction in ℝ² is a Brakke flow but not cyclic. Near the junction the odd set is three half-lines. A set whose reduced boundary they are would be a.e. a union of the three sectors, which changes membership across each half-line. That is impossible for three sectors around a point. Compare White 2009 §4.5, on odd numbers of half-planes meeting along an edge.
- **Needs.** T3.1; Varifolds §2.2; GeometricMeasureTheory Conventions, §5.3 (`TauCeti.perimeter`, `TauCeti.reducedBoundary`).
- **Used by.** CCMS2020, CCMS2021, CMS2023, CHHW, Daniels-Holgate.

**T5.1 (§5.1) Classical flows and heat boundary.**

- **Definition** (CCMS2020 §2.2; Chodosh–Daniels-Holgate–Schulze §2.1, stated there in ℝ^{n+1}, here in a Riemannian (n+1)-manifold N). M is a compact n-manifold with boundary, and f : M × [a, b] → N is continuous, smooth on M° × (a, b], injective on each slice, and a mean curvature flow on M° (T1.1).
  - Its track is 𝓜 = {(f(p, t), t)}.
  - Its heat boundary is ∂_h𝓜 = f(M, a) × {a} ∪ {(f(p, t), t) : p ∈ ∂M, t ∈ [a, b]}.

  This is not PDE's parabolic boundary of a cylinder, although the two agree for a static flat piece (Check 2).
- **Checks.**
  1. For closed M (∂M = ∅), ∂_h𝓜 is the initial slice.
  2. A static flat closed disc D in a hyperplane has heat boundary D × {a} ∪ ∂D × [a, b].
  3. The shrinking sphere on [a, b] with b < T is a classical flow.
- **Left out.** The comparison principle (two classical flows that meet first meet at a heat-boundary point; White 1995 Lemma 3.1, as cited in CCMS2020 §2.2). See the risks.
- **Needs.** T1.1.
- **Used by.** CCMS2020, Chodosh–Daniels-Holgate–Schulze.

**T5.2 (§5.2) Weak set flows.**

- **Definition** (CCMS2020 §2.3; Chodosh–Daniels-Holgate–Schulze §2.1). Let Γ ⊆ N × [0, ∞) be closed. A closed 𝒦 ⊆ N × [0, ∞) is a weak set flow generated by Γ if:
  - 𝒦(0) = Γ(0); and
  - every classical flow 𝓜′ (T5.1) with 𝓜′ ∩ Γ = ∅ and ∂_h𝓜′ ∩ 𝒦 = ∅ satisfies 𝓜′ ∩ 𝒦 = ∅.

  On the time domain ℝ the first condition is dropped. A closed initial set Γ₀ means Γ = Γ₀ × {0}.
- **Recorded forms.** Hershkovits–White (Avoidance) Definitions 1–2 (smooth barriers, with a starting time) and Ilmanen's subsolutions (Lectures, Lecture 2, printed page 17). Hershkovits–White Theorem 17 proves these two equivalent. Their agreement with the heat-boundary form here is also a theorem, and is not stated.
- **Checks.**
  1. Filed Check 1. The track of a smooth compact flow of closed hypersurfaces is a weak set flow of its initial set. This uses the comparison principle; see the risks.
  2. Filed Check 2. The static unit sphere is not one: the sphere shrinking from radius 1.1 meets it at time 0.21/(2n).
  3. Filed Check 3. Rigid motions and parabolic dilations preserve weak set flows.
  4. Truncating a weak set flow to ∅ after any time gives a weak set flow (Hershkovits–White, page 3).
- **Needs.** T1.2, T5.1.
- **Used by.** Chodosh–Daniels-Holgate–Schulze, CCMS2020, Lee–Zhu.

**T5.3 (§5.3) The level set flow.**

- **Definition.** The level set flow (biggest flow) generated by Γ is the closure of the union of all weak set flows generated by Γ (Ilmanen's Lectures, Lecture 2, printed page 17; the proof of Hershkovits–White Theorem 19). Its slices are F_t(Γ₀) (Hershkovits–White Definition 20).
- **Recorded form.** CCMS2020 §2.3's construction by iterated removal of the regions swept by classical flows.
- **Left out (theorems).** That it is a weak set flow and contains every one; that the two constructions agree; the semigroup law; and, for compact Γ₀, agreement with the zero set of the viscosity solution of u_t = |∇u| div(∇u/|∇u|) (Hershkovits–White Theorem 22).
- **Checks.**
  1. Filed Check 2. The level set flow of a point p is the point at time 0 and empty afterwards. Through any (q, t) with t > 0 passes a shrinking sphere whose initial slice misses p.
  2. Filed Check 3. F_{λ²t}(λΓ₀) = λF_t(Γ₀), and similarly for rigid motions.
  3. Filed Check 1, the level set flow of S^n(R). The inclusion in the shrinking sphere follows from explicit shrinking spheres inside and outside. The reverse inclusion uses the comparison principle.
- **Needs.** T5.2.
- **Used by.** Chodosh–Daniels-Holgate–Schulze, CCMS2020, Lee–Zhu, Hershkovits–White 2020.

**T5.4 (§5.4) Outer and inner flows.**

- **Definition** (Hershkovits–White 2020 §2, display (2); Chodosh–Daniels-Holgate–Schulze §2.3). Let F ⊆ ℝ^{n+1} be closed with F equal to the closure of its interior. Let F′ be the closure of its complement, and M = ∂F. Let 𝓕 and 𝓕′ be the spacetime tracks of the level set flows of F and F′. The outer flow is M(t) = {x : (x, t) ∈ ∂𝓕}, and the inner flow is M′(t) = {x : (x, t) ∈ ∂𝓕′}. The boundaries are taken relative to ℝ^{n+1} × [0, ∞), in spacetime and not slice by slice.
- **Recorded variant.** Ilmanen's "outermost flows", the boundaries of {u > 0} and {u < 0} (Lectures, printed page 18).
- **Left out.** M(t), M′(t) ⊆ F_t(M), and the comparison of M(t) with ∂F(t) (Hershkovits–White 2020 Proposition A3, Theorems B5 and C10).
- **Checks.** Filed Checks 1–3: for the closed unit ball, both flows are the shrinking sphere with its extinction point; for a half-space, both are the static hyperplane; exchanging F and F′ exchanges them, since F is the closure of its interior.
- **Needs.** T5.3.
- **Used by.** Chodosh–Daniels-Holgate–Schulze, Hershkovits–White 2020, Daniels-Holgate (Definition 3.11(vi)).

**T5.5 (§5.5) Fattening.**

- **Definition.**
  - The level set flow of a closed Γ fattens at time T if F_T(Γ) has nonempty interior.
  - It is non-fattening if F_t(Γ) has empty interior for every t ≥ 0 (Chodosh–Daniels-Holgate–Schulze §2.1).
  - It fattens instantly if F_t(Γ) has nonempty interior for all small t > 0.
  - Recorded: the fattening time inf{t > 0 : F_t(M) has interior} and the discrepancy time (Hershkovits–White 2020 Definitions 1–2).
- **Checks.** Filed Checks 1–3: the round sphere and the hyperplane do not fatten; for a dilation-invariant closed cone C, F_t(C) = √t F₁(C), so instant fattening means fattening at t = 1; a closed ball fattens at t = 0 in this sense.
- **Needs.** T5.3.
- **Used by.** Chodosh–Daniels-Holgate–Schulze, Hershkovits–White 2020.

**T6.1 (§6.1) Mean-convex and β-uniformly two-convex.**

- **Definition.** Let K ⊆ ℝ^{n+1} be a closed domain with smooth boundary and inward normal, and let λ₁ ≤ … ≤ λ_n be the principal curvatures (Tau Ceti `immersionPrincipalCurvatures`; RiemannianManifoldsWithConvexBoundary §1.5) and H = Σλ_i the unaveraged scalar.
  - K is *mean convex* if H > 0 on ∂K. The weak form H ≥ 0 is recorded.
  - K is *two-convex* if λ₁ + λ₂ > 0, and *β-uniformly two-convex* (β > 0) if λ₁ + λ₂ ≥ βH (Haslhofer–Kleiner Surgery Definition 1.15 and Remark 1.16; Daniels-Holgate Definition 2.16).
  - A flow has a property if every slice has it. For an ancient flow, "uniformly" means one β for all times (Angenent–Daskalopoulos–Sesum Definition 1.3).
- **Checks.**
  1. The unit ball: λ_i = 1 and H = n, so it is β-uniformly two-convex iff β ≤ 2/n.
  2. The solid cylinder B̄ⁿ × ℝ: λ₁ = 0 and the other λ_i = 1, so it is β-uniformly two-convex iff β ≤ 1/(n−1). For n ≥ 3, B̄^{n−1} × ℝ² is mean convex but not two-convex (λ₁ = λ₂ = 0).
  3. Mean convexity is unchanged if RiemannianManifoldsWithConvexBoundary's averaged H/n is used instead of H; β is not.
  4. A compact domain whose boundary is strictly convex in the sense of RiemannianManifoldsWithConvexBoundary §2.1 is mean convex and two-convex.
- **Needs.** T1.1; RiemannianManifoldsWithConvexBoundary §1.5, §2.1; RiemannianGeometry R5a.
- **Used by.** Haslhofer–Kleiner, Angenent–Daskalopoulos–Sesum, Daniels-Holgate.

**T6.2 (§6.2) α-noncollapsed (α-Andrews) domains and flows.**

- **Definition** (Haslhofer–Kleiner Surgery Definition 1.1; Haslhofer–Kleiner Mean Convex Definition 1.1). Let α > 0 and U ⊆ ℝ^N be open. A mean-convex domain K is α-Andrews in U if, for every p ∈ ∂K, the closed balls B̄_int and B̄_ext of radius α/H(p), tangent to ∂K at p from inside and from outside, satisfy B̄_int ∩ U ⊆ K and B̄_ext ∩ U ⊆ U ∖ int K. A smooth α-Andrews flow is a smooth family of mean-convex domains moving by mean curvature flow, each slice α-Andrews. With U = ℝ^N this is Angenent–Daskalopoulos–Sesum Definition 1.1, whose limiting case H = 0 is a half-space.
- **Variants.** Andrews 2012 Definition 1 (interior ball only); the local version in B(y, r) of Daniels-Holgate Definition 3.3.
- **Checks.**
  1. A round ball is α-Andrews iff α ≤ n: the inner ball has radius αR/n ≤ R. The outer condition always holds.
  2. A solid round cylinder B̄ⁿ(R) × ℝ ⊂ ℝ^{n+1} is α-Andrews iff α ≤ n − 1.
  3. In terms of RiemannianManifoldsWithConvexBoundary's averaged mean curvature H_avg, the radius is α/(n·H_avg).
- **Needs.** T6.1.
- **Used by.** Haslhofer–Kleiner, Angenent–Daskalopoulos–Sesum, Daniels-Holgate.

**T6.3 (§6.3) Standard caps, strong δ-necks, neck replacement.**

- **Data.** Fixed for a class of flows (Haslhofer–Kleiner Conventions 1.2 and 2.1): μ ≥ 1, constants C_ℓ (ℓ ≥ 0), a function δ′ with δ′(δ) ↓ 0 as δ ↓ 0, and Γ ≥ 10.
- **Definitions.**
  - A *standard cap* (Definition 2.2) is a smooth convex domain in ℝ^N that agrees with a solid round half-cylinder of radius 1 outside B(0, 10).
  - A family {K_t ⊆ U} has a *strong δ-neck* with centre p and radius s at time t₀ (Definition 2.3) if {s⁻¹(K_{t₀+s²t} − p)}_{t∈(−1,0]} is δ-close in C^{⌊1/δ⌋}, on the rescaled ball of radius 1/δ intersected with the rescaled U, to the flow of a solid round cylinder D̄^{N−1} × ℝ of radius 1 at t = 0.
  - *Replacing* the final slice of such a neck by a pair of caps (Definition 2.4) means: the domain shrinks, K♯ ⊆ K⁻; the change is inside B(p, 5Γs); curvature bounds hold with the C_ℓ; a condition on λ₁/H holds; and the rescaled result is δ′(δ)-close to two standard caps at distance Γ from p.
  - Daniels-Holgate Definitions 2.17–2.19 and 3.1 restate these, with the local interior.
- **Checks.**
  1. The shrinking solid cylinder of radius 1 at time 0 has a strong δ-neck of radius 1 at every point of its axis at time 0, for every δ.
  2. The strong-neck property is invariant under parabolic similarities, with s scaled by λ.
  3. K♯ ⊆ K⁻ for every replacement.
- **Needs.** T1.2, T6.2. "δ-close in C^k" for domains is fixed by the design (normal graphs over the model); see the risks.
- **Used by.** Haslhofer–Kleiner, Daniels-Holgate.

**T6.4 (§6.4) (α, δ)-flows and (α, δ, H)-flows.**

- **Definitions** (Haslhofer–Kleiner Surgery Definitions 1.3, 1.15 and 1.17).
  - *Controlled initial condition.* With **α** = (α, β, γ) ∈ (0, N − 2) × (0, 1/(N − 2)) × (0, ∞), an **α**-controlled initial condition is a smooth compact domain that is α-Andrews, has λ₁ + λ₂ ≥ βH, and has H ≤ γ.
  - *(α, δ)-flow.* Finitely many smooth α-Andrews flows on consecutive intervals [t_{i−1}, t_i]. At each t_i the final slices of finitely many disjoint strong δ-necks are replaced by caps (T6.3), then some connected components are discarded, and all neck radii lie in [μ^{−1/2}s♯, μ^{1/2}s♯] for some s♯.
  - *(α, δ, H)-flow.* H = (H_th, H_neck, H_trig) with 1 < H_th < H_neck < H_trig. It is an (α, δ)-flow in ℝ^N, t ≥ 0, that is β-uniformly two-convex with an **α**-controlled initial condition, and:
    1. H ≤ H_trig, and surgery or discarding happens exactly at times when H = H_trig somewhere;
    2. the necks form a minimal collection of solid δ-necks of curvature H_neck separating {H = H_trig} from {H ≤ H_th};
    3. exactly the components with H > H_th everywhere are discarded;
    4. the improvement clause for necks that are also δ̂-necks holds.
- **Checks.**
  1. Filed Check 1, restated. A smooth α-Andrews flow is an (α, δ)-flow with k = 1.
  2. Filed Check 2, as Haslhofer–Kleiner Remark 1.18. A round ball shrinks until H = H_trig, and is then discarded by item 3. The filed reason, "diffeomorphic to Sⁿ", is Corollary 1.25 and is not used.
  3. Filed Check 3, first half. K⁺ ⊆ K♯ ⊆ K⁻ at every surgery time (Remark 1.4).
- **Needs.** T6.1, T6.2, T6.3.
- **Used by.** Haslhofer–Kleiner, Daniels-Holgate (Example 3.22).

**T6.5 (§6.5) Weak (α, δ, H)-flows.**

- **Data** (Daniels-Holgate Definitions 3.6 and 3.10), all taken as free parameters (change 5):
  - a compact smoothly embedded hypersurface M ⊂ ℝ^{n+1} with |A| < γ;
  - a unit-regular cyclic integral Brakke flow 𝓜 from M (T4.3, T4.4) whose singular points are all spherical or necks (T3.6), with multiplicity one;
  - α, β > 0, H_bdd and ξ;
  - an (α, β)-neighbourhood Ω of sing 𝓜: an open spacetime set with finitely many components on which the conditions (i)–(v) of Definition 3.6 hold;
  - boundary neighbourhoods N_j (Definition 3.10).
- **Definition** (Daniels-Holgate Definitions 3.11 and 3.17).
  - An *(α, δ)-Brakke flow* is a finite sequence of unit-regular cyclic integral Brakke flows on consecutive intervals, smooth except the last.
    - Necks in Ω are replaced only where the flow is a δ-graph over 𝓜 on the N_j.
    - Components contained in Ω may be dropped.
    - Neck radii are comparable as in T6.4.
    - The last piece is a unit-regular cyclic integral Brakke flow whose support is the outer flow (T5.4) of its initial slice.
  - A *weak (α, δ, H)-flow* is an (α, δ)-Brakke flow in which:
    1. all surgeries are in Ω;
    2. surgery happens when |H| = H_trig somewhere in Ω;
    3. the neck collections are minimal, of curvature H_neck, and separate {|H| = H_trig} from {|H| ≤ H_th};
    4. only components in Ω with |H| > H_th are dropped;
    5. the improvement clause holds.
- **Recorded.** Daniels-Holgate Remark 3.2: the inclusions K⁺ ⊆ K♯ ⊆ K⁻ hold for the local interior only. The filed Check 3 (two concentric spheres, where dropping the inner sphere enlarges the enclosed region) illustrates this. The design keeps it after checking it against Definition 3.17 item 4.
- **Checks.** Daniels-Holgate Examples 3.20–3.21: the shrinking sphere is a weak surgery flow for every H if no component is dropped, and also if it is dropped once H reaches H_th. Example 3.22 rests on Haslhofer–Kleiner's existence theorem and is not a Check.
- **Needs.** T3.6, T4.3, T4.4, T5.4, T6.2, T6.3, T6.4.
- **Used by.** Daniels-Holgate.

## Suppliers

All are earlier in the merge order or already on main; supply runs from them to this roadmap only.

- **RiemannianGeometry** (main): R5a, R5a.2 (conventions and the averaged mean curvature); R4.9.6, R4.9.6b (narrower, n = 1 on surfaces; agreement Checks only).
- **Varifolds** (main; position 447 in `merge-order/ORDER.txt`): §1.3, §1.4, §2.1, §2.2, §3.1, §3.2, §4.1–§4.4. At open pull request #6212: §3.2a, §6.3a, §6.3b.
- **GeometricMeasureTheory** (main): Conventions (perimeter, reduced boundary), §5.3.
- **RiemannianManifoldsWithConvexBoundary** (main; merge-order position 14): §1.5, §2.1, §3.6 (comparison only).
- **Poincare3D** (main): Conventions, §4.1 (comparison only).
- **SingularRicciFlows** (main; merge-order position 472): Conventions (comparison only).
- **CalibratedGeometry** (main; merge-order position 242): §5.3 (agreement Check only).
- **HeatEquationOnTheLineAndWidder** (main): §4.3 (comparison only).
- **Tau Ceti** (pinned): `TauCeti.immersionSecondFundamentalFormAt`, `TauCeti.immersionMeanCurvatureVector`, `TauCeti.immersionPrincipalCurvatures`, `TauCeti.inducedRiemannianMetric`, `TauCeti.secondFundamentalForm`, `TauCeti.Manifold.curveCurvatureVector`, `TauCeti.Manifold.parabolicRescale`, `TauCeti.SmoothTwoForm.IsNondegenerate.IsLagrangianMap`, `TauCeti.perimeter`, `TauCeti.reducedBoundary`, `TauCeti.VarifoldTendsto`, `Euclidean.weight`, `Euclidean.firstVariation`, `Euclidean.HasLocallyBoundedFirstVariation`, `Euclidean.generalizedMeanCurvature`, `Euclidean.blowUp`.
- **Mathlib**: measures, Hausdorff measure, weak convergence, Gaussian integrals, manifolds.

This roadmap goes after every roadmap above in the merge order.

## Consumers

No roadmap on main, in an open pull request or in a board package consumes these definitions yet. A search found:

- mean curvature flow only as a cited source in MinimalSurfaces §5.5;
- curve-shortening flow in RiemannianGeometry R4.9.6, which is narrower and earlier;
- "mean-convex boundary" in pull request #4019 (DiffeomorphismGroupsOfThreeManifolds), which is a different notion.

Varifolds names Brakke flows among the future consumers of its Layers 1–8. The intended consumers are later roadmaps on the results of the census papers: generic mean curvature flow, Arnold–Thom for arrival times, flows from conical singularities, Lagrangian translators, ancient two-convex solutions, and flows with surgery.

## Sources

All texts were read from arXiv through the sources service (licence class open-repository); numbering is from the arXiv versions recorded in `sources.toml`.

- **CCMS2020.** Chodosh–Choi–Mantoulidis–Schulze, Invent. Math. 2024: §2.2–§2.9.
- **CCMS2021.** Duke 2024: Definition 1.6 and the shrinker classes.
- **CMS2023.** Chodosh–Mantoulidis–Schulze, Duke 2025: Definitions 1.6–1.12.
- **LeeZhu2024.** Duke 2026: Definitions 2.3, 2.5.
- **CDS2023.** Chodosh–Daniels-Holgate–Schulze, Invent. Math. 2024: §2.1–§2.7.
- **LSS2022.** Lotay–Schulze–Székelyhidi, Publ. IHÉS 2024: §2.2, Definitions 2.5, 2.6, 2.8.
- **ADS2020.** Angenent–Daskalopoulos–Sesum, Annals 2020: (1.1), Definitions 1.1–1.3.
- **HershkovitsWhite2020.** CPAM 2020: §2.
- **HershkovitsWhiteAvoidance.** CAG 2023: Definitions 1–2, Theorems 17, 19, 22, Definition 20.
- **ColdingMinicozzi2012.** Annals 2012: (0.1)–(0.6).
- **HaslhoferKleinerSurgery.** Duke 2017: Definitions 1.1–1.17, 2.2–2.4.
- **HaslhoferKleinerMeanConvex.** CPAM 2017: Definition 1.1.
- **Andrews2012.** Geom. Topol. 2012: Definition 1.
- **DanielsHolgate2022.** Adv. Math. 2022: Definitions 2.15–3.17, Examples 3.20–3.22.
- **Lahiri2017.** (B1)–(B5).
- **White2009.** Duke 2009: §4.1–§4.5.
- **CHHW2022.** Choi–Haslhofer–Hershkovits–White, Invent. Math. 2022: Definitions 1.1–1.16, §2.
- **IlmanenLectures.** Ilmanen's lecture notes, arXiv 2026: Lecture 2.
- **Ilmanen1994.** Mem. AMS 520. Not read; it is recorded as uncertified with the locators that the open sources cite for it. It is used only to attribute theorems this roadmap leaves out.

Not fetched: White 1995 (CAG), White 2005 (Annals), Brakke 1978, Huisken–Sinestrari 2009, Brendle–Huisken, Evans–Spruck, Chen–Giga–Goto, and Ecker's book. They are cited only as attribution, or for the optional localized density of change 9.

## Risks

1. **Open-PR supplier.** §1.4, §4.1 and §4.2 cite Varifolds §3.2a, §6.3a and §6.3b, which exist only at pull request #6212 (open; head e99547e). If #6212 is reworked, the design must re-read those sections at its new head. If it is closed, the design must state the Gaussian area and Euclidean volume growth itself, in a section before §1.4. The gate may not flag this supplier, so the design report must list it.
2. **Carriers missing in pinned Tau Ceti.**
   - Integral varifolds exist only in Varifolds' `Suggested.lean` (`IsIntegral`), not in the pinned library. `Suggested.lean` can therefore state at most a Brakke-inequality predicate on families of varifold measures, with integrality missing. T3.1–T4.4 are README targets unless a carrier lands first.
   - The time-dependent induced metric needs the local-instance pattern of `TauCeti/Geometry/RicciFlow/Curve/Shortening.lean`, because `immersionMeanCurvatureVector` takes the metric on the source as an instance.
   - `TauCeti.heatKernel` normalises by the dimension of the ambient space, not of the submanifold. It must not be used for F_{x₀,t₀}.
3. **The comparison principle for classical flows** (White 1995 Lemma 3.1). Checks T5.2 (1), T5.3 (3), T5.4 (1–2) and T5.5 (1) need it in one direction. It is classical rather than research, but no roadmap or library states it. The design either states it as a lemma in §5.1, with its own source (White 1995 was not fetched), or keeps only the directions that use explicit spheres.
4. **"δ-close in C^k" for domains and flows** (T6.3) is not spelled out by Haslhofer–Kleiner. The design fixes it, for example as boundaries that are normal graphs of C^k-small functions over the model on the given ball and time interval, and says it is a choice.
5. **Too many variants.** The Brakke inequality, unit-regularity, cyclicity and convergence each come in two or more forms whose equivalences are theorems. The design must choose one per section and record the others. It must not state an equivalence it cannot prove at dictionary level.
6. **Sign and normalisation traps.**
   - Averaged versus unaveraged H (R5a.2, RiemannianManifoldsWithConvexBoundary §1.5 and Tau Ceti are averaged).
   - Inward versus outward normals (CCMS2020 §2.8 versus Colding–Minicozzi (0.1)).
   - λ versus 1/λ in Varifolds' dilations (§3.2, §6.3a) versus D_λ.
   - CCMS2021's misprinted index range.
7. **Daniels-Holgate's constants.** If a consumer needs his exact α, β (bounded by the four model flows), it must state the model flows, whose existence is a theorem. The dictionary does not.
8. **Lee–Zhu's text** is partly garbled in extraction, as noted in its version note. The definitions used (2.3, 2.5) were read where legible. The design should re-read them on the rendered page before quoting numbering.
