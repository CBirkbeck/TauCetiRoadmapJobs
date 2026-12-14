# Design report: MeanCurvatureFlowDictionary

## What the design covers

A dictionary for the objects in which current research on mean curvature flow states its
theorems. It has 6 layers, 29 targets (23 definitions and 6 constructions), 94 tests and 1 gap.
Every target has a locator into a certified open source, and Checks computed by hand.

| Layer | Title | Targets |
|---|---|---|
| 1 | Smooth flows, rescaling and entropy | 1.1 flows of immersions, Lagrangian flows; 1.2 parabolic similarities, rescaled flows; 1.3 ancient, eternal, immortal; 1.4 Colding–Minicozzi entropy |
| 2 | Self-similar solutions | 2.1 shrinkers and the classes 𝒮_n, 𝒮*_n, 𝒮_n(Λ); 2.2 shrinking sphere; 2.3 generalized cylinders; 2.4 expanders, asymptotically conical; 2.5 translators |
| 3 | Brakke flows | 3.1 integral Brakke flows; 3.2 spacetime support; 3.3 regular and singular points; 3.4 convergence; 3.5 tangent flows, blowdowns; 3.6 cylindrical points, necks |
| 4 | Gaussian density and regularity classes | 4.1 bounded area ratios; 4.2 Gaussian density ratios and density; 4.3 unit-regular; 4.4 cyclic |
| 5 | Set-theoretic weak flows | 5.1 classical flows, heat boundary; 5.2 weak set flows; 5.3 level set flow; 5.4 outer and inner flows; 5.5 fattening |
| 6 | Noncollapsed flows and surgery | 6.1 mean-convex, β-uniformly two-convex; 6.2 α-Andrews; 6.3 standard caps, strong δ-necks, neck replacement; 6.4 Haslhofer–Kleiner (α, δ)- and (α, δ, H)-flows; 6.5 Daniels-Holgate weak (α, δ, H)-flows |

The suppliers are Varifolds, RiemannianGeometry, GeometricMeasureTheory,
RiemannianManifoldsWithConvexBoundary and CalibratedGeometry, together with Mathlib and Tau Ceti at
the pinned baselines. No roadmap consumes this one yet. The consumers expected in the literature
are listed in the README.

### How the triage brief was carried out

The triage brief lists changes 1–14 and risks 1–8. Each was handled as follows.

- **Changes 1, 2, 6, 7, 8, 12 and 13.** All followed as filed:
  - rescaling and ancient flows are in Layer 1;
  - "ancient" is a time-domain predicate only;
  - a neck means j = n − 1;
  - translators are 2.5;
  - bounded area ratios are 4.1;
  - a cylindrical point of a level set flow names its Brakke flow;
  - the index range is 1 ≤ j ≤ n.
- **Change 3 and risk 1 (the Gaussian area).** This changed after triage. The pull request that
  carries Varifolds §6.3b revises an existing roadmap, so it can never be a dependency. The
  Gaussian area is therefore a gap on Varifolds Layer 6 (see Gaps). Euclidean volume growth (§6.3a)
  and the immersion area measure (§3.2a) of that pull request are not needed:
  - 1.4 takes the entropy of a measure;
  - embedded submanifolds enter through Hⁿ⌞Σ, Varifolds §2.3;
  - bounded area ratios are stated in 4.1.
- **Change 4.** 5.1 states the heat boundary, 6.1 mean convexity and two-convexity, 6.2 the
  α-Andrews condition, and 6.3 caps, necks and neck replacement. RiemannianManifoldsWithConvexBoundary
  supplies only the regular domains, the second fundamental form and the convexity predicates.
- **Change 5.** The surgery definitions are split into 6.3–6.5. Haslhofer–Kleiner's discard rule is
  exact. The topology of discarded components (their Corollary 1.25) is not in the definition.
  K♯ ⊆ K⁻ holds, and Daniels-Holgate's local interior is used. Huisken–Sinestrari and
  Brendle–Huisken are attribution only. Daniels-Holgate's α, β, the curvature levels and the
  neighbourhood are free data (risk 7).
- **Change 9 (localized density).** No legal text of White 2005 or of Ecker's book was read. So 4.2
  is stated for flows in ℝ^N, without cutoffs and without the area-ratio hypothesis. The localized
  ratio is a proposed Part II, and RiemannianGeometry R4.9.6b's Θ_χ is named as its n = 1 relative.
- **Change 10.** The level set flow is the closure of the union of all weak set flows with the given
  generator. Its maximality, the semigroup law and the viscosity characterisation are left out as
  theorems.
- **Change 11 and risk 5.** Each section picks one form and records the variants with locators:
  - Brakke's inequality: CCMS2020 §2.4, with the integrability of the time integrand made
    explicit; Lahiri's (B1)–(B5) recorded;
  - unit-regularity: density one implies regular; backwardly regular recorded;
  - cyclicity: local reduced-boundary form; White's mod-2 flat-chain form recorded;
  - convergence: every time; White's almost-every-time form recorded.

  No equivalence is stated.
- **Change 14.** The expander Check is corrected (row 2.4 below).
- **Risk 2.** Integral varifolds and the Varifolds Lean names exist only in Varifolds' suggested
  file, not at the Tau Ceti pin (see "Correction to the triage report"). The design names no
  Varifolds Lean identifier. The local-instance pattern of Tau Ceti's curve-shortening file is
  recorded for the time-dependent induced metric. `TauCeti.heatKernel`, which is normalised by the
  ambient dimension, is not used.
- **Risk 3 (comparison principle).** White 1995 Lemma 3.1 is not stated. Only the directions that
  follow from explicit spheres are Checks, and the other directions are marked as needing the
  principle (rows 5.2–5.5 and 6.5). It goes to a proposed Part II.
- **Risk 4.** "δ-close in C^k" is fixed as a design choice and said to be one. Diffeomorphisms Ψ_t
  carry the model slices onto the flow inside the ball, with the parabolic C^k norm of Ψ − id at
  most δ.
- **Risk 6.** Conventions are pinned by computed witnesses:
  - unaveraged H⃗ = tr B (row 1.1);
  - normals: the inward normal of RiemannianManifoldsWithConvexBoundary, with H = n on the unit
    sphere;
  - dilations: D_λ against Varifolds' η with r = 1/λ (row 1.2);
  - the index range (row 2.3).
- **Risk 8.** Lee–Zhu Definitions 2.3 and 2.5, the cylinder list before Definition 2.3 and
  footnote 2 were read on the rendered pages 5–6. This found an error in the draft: Lee–Zhu print
  k = 0, …, n, not 0 ≤ k ≤ n − 1. The README now says that their last case is the degenerate S⁰ of
  radius 0.

## Adversarial pass

One row per statement. "Both sides" means the two sides of the defining equation or inequality,
or the definition against the source's value.

| Target | Checked for | Instances tried | Values computed | Outcome |
|---|---|---|---|---|
| 1.1 flow of immersions | conventions (averaged or unaveraged H⃗, sign); duplication by object | shrinking sphere √(R² − 2nt)Sⁿ; static unit sphere; grim reaper y = t − log cos x; Tau Ceti curve-shortening hypothesis; ℝⁿ ⊂ ℂⁿ | sphere: ∂_tF = −(n/r)p and H⃗ = −(n/r)p; n = 2, R = 1: extinction at t = 1/4, the averaged vector would give 1/2. Static sphere: ∂_tF = 0 against H⃗ = −nx. Grim reaper: normal speed cos x, curvature sec²x/sec³x = cos x. For n = 1 averaged = unaveraged. Special Lagrangian plane: H⃗ = 0 = ∂_tF | unaveraged tr B pinned. Tau Ceti has only the curve-shortening hypothesis for curves on surfaces, which is the n = 1 case, cited not redefined |
| 1.2 parabolic similarities | composition law; agreement with Varifolds' dilation and Tau Ceti `TauCeti.Manifold.parabolicRescale` | D_2; static plane through 0; shrinking sphere √(−2nt)Sⁿ | (D_λ μ)(A) = λⁿ μ(x₀ + A/λ) and Varifolds r⁻ⁿ μ(x₀ + rA) agree at r = 1/λ. D_2: slice area ×2ⁿ, time intervals ×4. Induced metric of λ(F(·, t₀ + s/λ²) − x₀) = λ²F^*g = parabolicRescale with Q = λ². Rescaled sphere: static of radius √(2n) | draft slip fixed: D_λ∘D_μ = D_(λμ) and D_λ∘D_(X₀,μ) = D_(X₀,λμ), not composition at the same centre |
| 1.3 ancient, eternal, immortal | vacuity, generality | static plane; shrinking sphere on (−∞, T) and on (−1, T); √t Σ on (0, ∞) | plane eternal; sphere ancient and not immortal on (−∞, T), not ancient on (−1, T); expander flow immortal and not ancient | time-domain predicate only. The "maximal solution" unit of the filed text is not used |
| 1.4 entropy | normalisation by the measure's dimension; degenerate measures | multiplicity-k plane; zero measure; Lebesgue on ℝ^N read in dimension n < N; S⁰ = {±1}; Sⁿ(√(2n)) | plane: F = exp(−d²/(4t₀)), sup 1, multiplicity k gives k; zero measure 0; Lebesgue: F = (4πt₀)^((N−n)/2) → ∞; S⁰: e^(−(x₀−1)²/(4t₀)) + e^(−(x₀+1)²/(4t₀)) < 2, → 2 as t₀ → ∞; F_(0,1)(S¹(√2)) = √(2π/e) ≈ 1.520, F_(0,1)(S²(2)) = 4/e ≈ 1.472 | normalised by n, not by the ambient dimension (`TauCeti.heatKernel` rejected) |
| 2.1 self-shrinkers | degenerate (empty Σ); vacuity of 𝒮_n(Λ) | hyperplanes; spheres of radius r about c; S¹(√2) × S¹(√2) ⊂ ℂ² | hyperplane: x^⊥ constant, shrinker iff through 0. Sphere: H⃗ = −(n/r)ν_out against −x^⊥/2 = −((r + ⟨c, ν_out⟩)/2)ν_out, equal iff c = 0 and r² = 2n. Torus: H⃗ = (−x₁/2, −x₂/2) = −x/2 with x normal; Lagrangian | 𝒮_n requires Σ nonempty (added). λ ≥ 1 for nonempty Σ, so 𝒮_n(1) = ∅ and planes through 0 lie in 𝒮_n(Λ) iff Λ > 1 |
| 2.2 shrinking sphere | ODE, extinction time | n = 1, n = 2 | r = √(2n(T − t)): r′ = −n/r on both sides; n = 2, T − t = 2: r = √8 | as stated |
| 2.3 generalized cylinders | index range; hyperplane excluded | S^j(r) × ℝⁿ⁻ʲ; n = 2 | H⃗ = −(j/r²)y against −x^⊥/2 = −y/2, equal iff r² = 2j; λ(C₁) ≥ 1.520, λ(C₂) ≥ 1.472 | range 1 ≤ j ≤ n (CMS2023 1.8(3)). CCMS2021 page 5 prints j = 1, …, k. Lee–Zhu print k = 0, …, n, whose last case is degenerate; matching range 0 ≤ k ≤ n − 1 (rendered page). Draft slip fixed in the λ(S²) bound |
| 2.4 expanders, asymptotically conical | triage change 14; compact case | hyperplane through 0; {x_(n+1) = 1}; spheres about c; compact Σ | plane through 0: H⃗ = 0 = x^⊥/2. {x_(n+1) = 1}: H⃗ = 0 against x^⊥/2 = e_(n+1)/2. Sphere: −n/r = (r + ⟨c, ν_out⟩)/2 for all ν_out forces c = 0, then −n/r = r/2, impossible | corrected expander Check; compact Σ is not asymptotically conical (link nonempty) |
| 2.5 translators | sign of v^⊥; planar case | grim reaper with v = e₂; planes containing and not containing v | grim reaper: curvature cos x = ⟨e₂, ν⟩ for ν = (−sin x, cos x). Plane containing v: H⃗ = 0 = v^⊥. Plane not containing v: H⃗ = 0 ≠ v^⊥ | agrees with Lotay–Schulze–Székelyhidi Remark 2.9 and the planar translators of RiemannianGeometry R4.9.6 |
| 3.1 integral Brakke flows | integrability (unused or missing hypothesis); extinction; integrality | smooth closed flows; static unit circle; plane then 0; static plane of multiplicity 2 and 1/2; sphere continued by 0 | smooth: equality via div_M X = −⟨X, H⃗⟩. Static circle: 0 ≤ −2π(t₂ − t₁), false. Plane then 0: reduces to 0 ≤ ∫_P f(·, 0). Sphere continued by 0, t₁ < T ≤ t₂: both sides −∫ f(·, t₁) dμ_(t₁); ‖H⃗‖² μ_t(ℝⁿ⁺¹) = n² area(Sⁿ) r^(n−2) with r² = 2n(T − t), integrable for n ≥ 1. Multiplicity 1/2 fails integrality | integrability of the time integrand made explicit; CCMS2020 §2.4 leaves it implicit |
| 3.2 spacetime support | determinacy (two candidate supports) | smooth flow; sphere continued by 0; μ₀ = Hⁿ⌞(P ∪ Q), μ_t = Hⁿ⌞P for t > 0 | smooth: support = track. Extinction point (a, T) in the support though μ_T = 0. P ∪ Q: Brakke from t₁ = 0 reads −∫_Q f(·, 0) ≤ 0; Q × {0} lies in the support and not in that of μ_t ⊗ dt | the closure-of-slices support of CMS2023 1.11 chosen; the measure-theoretic one differs and is not used |
| 3.3 regular and singular points | final times; multiplicity | smooth multiplicity-one flow; extinction point; static plane of multiplicity 2 | smooth: all points regular. Extinction: a fixed Σ gives nonempty slices for s > T or empty ones for s < T. Multiplicity 2: density 2 against 1 for an embedded slice, so no regular point | interior times only; CMS2023 calls final-time points singular, recorded |
| 3.4 convergence | uniqueness of limits under the two notions | planes {x_N = 1/i}; plane until 1/i, then 0 | first: limit {x_N = 0}. Second: every-time limit is P for t ≤ 0 and 0 after; under White's almost-every-time notion the flow vanishing from t = 0 is also a limit | every-time convergence (CCMS2020 §2.6) chosen; the notions differ, so White's is recorded, not identified |
| 3.5 tangent flows, blowdowns | invariance | regular point; sphere continued by 0; √(−t)Σ for a shrinker | regular: static tangent plane. D_((a,T),λ) of the sphere flow is the sphere about (0, 0) continued by 0. D_λ(√(−t)Σ at t) = √(−λ²t)Σ at λ²t: fixed | as stated; Lee–Zhu 2.3(1)–(3) checked on the rendered page |
| 3.6 cylindrical points | comparison at s ≥ 0; multiplicity; "the" or "some" tangent flow | sphere continued by 0; regular point; sphere of multiplicity 2; shrinking neck | sphere: spherical (j = n). Regular: not cylindrical. Multiplicity 2: every tangent flow has multiplicity 2, so not cylindrical. Neck Sⁿ⁻¹(√(−2(n − 1)t)) × ℝ: neck point at (0, 0) | compared on s < 0 only (CHHW 1.4). "Some tangent flow"; Lee–Zhu 2.5 says "the" using uniqueness, a theorem not used. Neck = Lee–Zhu k = 1 = j = n − 1 |
| 4.1 bounded area ratios | equivalence with finite entropy; sharpness | multiplicity-k plane; shrinking sphere; Lebesgue measure | plane: sup of μ(B_r)/rⁿ = kω_n, and kω_n/ω_n = k = λ (sharp). S¹: bound 2π/2 = π ≥ 1.520. Lebesgue: both unbounded. λ ≤ Λ/ω_n, and with t₀ = R², R⁻ⁿ μ(B_R) ≤ (4π)^(n/2) e^(1/4) λ | definition plus the two-sided bound; nothing imported. Draft slip fixed: λ(Sⁿ) ≤ area(Sⁿ)/ω_n gives π for n = 1, not n + 1 |
| 4.2 Gaussian density | unused hypothesis; scaling | static plane of multiplicity k; shrinking circle; plane vanishing at 0 | plane: Θ(X, r) = k exp(−d²/(4r²)), so k on the plane and 0 off it. Circle at time −r² has radius √2 r: Θ = (4πr²)^(−1/2)·2π√2 r·e^(−1/2) = √(2π/e) for every r. Plane vanishing at 0: Θ((x, 0)) = 1 on P, 0 for t > 0 | bounded area ratios removed from the definition (unused there). Limit superior, so no monotonicity formula is needed |
| 4.3 unit-regular | vacuity; extinction | smooth flow; plane vanishing at 0; plane of multiplicity 2; sphere continued by 0 | plane vanishing at 0: density 1 at (x, 0), not regular, so it fails. Multiplicity 2: density 2, holds vacuously. Sphere: v_n = 2√π(n/(2e))^(n/2)/Γ((n+1)/2) ≥ √2 e^(−1/(6n)) > 1 (Wendel, Stirling); v₁ = 1.520, v₂ = 1.472, bound at n = 1 ≈ 1.197 | density-one form chosen; CHHW's backwardly regular form recorded |
| 4.4 cyclic | non-examples; codimension | smooth closed flow; plane of multiplicity 2; static triple junction; sphere continued by 0 | multiplicity 2: odd set ∅ = ∂*∅. Triple junction: first variation zero (three unit vectors at 2π/3 sum to 0), but a set changing membership across each of three half-lines around a point cannot exist | codimension-one reduced-boundary form. White's mod-2 form in any codimension needs mod-2 flat chains (Part II) |
| 5.1 classical flows, heat boundary | duplication by object (parabolic boundary); degenerate slices | closed M; static flat disc; shrinking sphere on [a, b] and on [a, T] | closed: heat boundary = initial slice. Disc: D × {a} ∪ ∂D × [a, b]. [a, T]: slice at T is a point, not classical | heat boundary is not the parabolic boundary of a cylinder; owned here |
| 5.2 weak set flows | non-example | static unit sphere | centred sphere of radius √(1.21 − 2nt): heat boundary at radius 1.1, misses Sⁿ × {0}, reaches radius 1 at t = 0.21/(2n) | heat-boundary form chosen; Hershkovits–White barrier form and Ilmanen's form recorded. Smooth tracks being weak set flows is the comparison principle, not a Check |
| 5.3 level set flow | directions not needing comparison | a point; Sⁿ(R); a hyperplane | point: through (q, t) passes a sphere of radius √(s² + 2nt − 2nτ) at τ, with ‖p − c‖ ≠ √(s² + 2nt), so F_t = ∅. Sphere: the centred sphere of initial radius √(‖q‖² + 2nt) ≠ R unless ‖q‖² = R² − 2nt. Hyperplane at distance d: s² + 2nt < (s + d)² iff 2nt < 2sd + d², true for s large | inclusions only; equality with the shrinking sphere needs the comparison principle and is not claimed |
| 5.4 outer and inner flows | closure convention; symmetry | closed unit ball; half-space {x_(n+1) ≤ 0} | ball: M(t) ⊆ B̄_(r(t)) and M′(t) ∩ B_(r(t)) = ∅, r(t) = √(1 − 2nt), M(t) = ∅ for t > 1/(2n). Half-space: M(t) ⊆ {x_(n+1) ≤ 0}, M′(t) ⊆ {x_(n+1) ≥ 0} | F″ = F for F the closure of its interior, so the swap is exact. Hershkovits–White's U′ = U^c means the closure of the complement |
| 5.5 fattening | inf ∅ convention; scaling | sphere, point, hyperplane; closed cone C | non-fattening by the inclusions of 5.3; fattening time +∞; F_t(C) = √t F_1(C) | as stated |
| 6.1 mean-convex, β-uniformly two-convex | conventions (ordering of λ_i, averaged H); boundary cases | unit ball; B̄ⁿ × ℝ; B̄ⁿ⁻¹ × ℝ² | ball: λ₁ + λ₂ = 2 ≥ βn iff β ≤ 2/n. Cylinder: 0 + 1 ≥ β(n − 1) iff β ≤ 1/(n − 1). B̄ⁿ⁻¹ × ℝ²: H = n − 2 > 0 and λ₁ + λ₂ = 0. With averaged H/n, β becomes nβ | increasing order λ₁ ≤ … ≤ λ_n pinned (Tau Ceti stores decreasing). H ≡ 0 excluded (ADS Def 1.1 allows the half-space); DH 2.16 strict; ADS 1.3 only for t ≤ t₀, recorded |
| 6.2 α-Andrews | equivalence of "radius at least α/H" with radius α/H; averaged H | ball of radius R; B̄ⁿ(R) × ℝ | ball: inner radius αR/n ≤ R iff α ≤ n. Cylinder: H = (n − 1)/R, inner radius αR/(n − 1) ≤ R iff α ≤ n − 1. Averaged: radius α/(nH_avg) | as stated |
| 6.3 caps, necks, replacement | neck-radius convention; smoothness of caps; δ-closeness | shrinking solid cylinder; capsule D̄ᴺ⁻¹ × [0, ∞) ∪ B̄(0, 1) | cylinder: H = (N − 2)/r and r² = 1 − 2(N − 2)t, so a strong δ-neck of radius 1 at time 0 for every δ. Capsule: axial curvature jumps 1 → 0, so C^(1,1) only. K♯ ⊆ K⁻ | neck radius s = (N − 2)/H_neck pinned. Daniels-Holgate §6 page 33 uses s = 1/H_neck; the two agree only for N = 3, recorded. δ-closeness is a stated choice |
| 6.4 (α, δ)- and (α, δ, H)-flows | parameter ranges; trivial surgery; discard rule | smooth α-Andrews flow; solid cylinder; ball of radius R | smooth flow: k = 1. Cylinder constants N − 2 and 1/(N − 2) equal the range ends. Ball controlled iff (N − 1)/R ≤ γ, using 1/(N − 2) ≤ 2/(N − 1) iff N ≥ 3. Ball discarded when H = H_trig > H_th | topology of discarded pieces (HK Corollary 1.25) not in the definition |
| 6.5 weak (α, δ, H)-flows | the source's examples; local interior | shrinking sphere dropped at H_trig and at H_th; nothing dropped; concentric spheres S(1) ∪ S(2) | drop at H_trig: k = 1, then the zero flow, whose support is the outer flow of ∅ = ∅. Drop at H_th: violates items (ii) and (iv) of DH Def 3.17. Nothing dropped needs the outer flow of the sphere = shrinking sphere (comparison). Concentric: dropping the inner component shrinks its local interior to ∅ while the enclosed region grows from annulus to B̄₂ | DH Example 3.21 slip recorded, Check uses H_trig. Example 3.20 not a Check. DH Def 3.17(v)'s reference to Def 3.11(iv) means Def 2.19(4) |

## Further adversarial findings

- **Gaussian density.** Bounded area ratios were a hypothesis of the filed definition, but the
  definition never uses them. They are removed, and the value lies in [0, ∞]. With bounded area
  ratios, Θ = 0 off the support (radial form of the Gaussian area).
- **Neck radius.** Haslhofer–Kleiner write "necks of curvature H_neck" without saying which radius
  that means. The design pins radius (N − 2)/H_neck, the cylinder of that mean curvature.
  Daniels-Holgate §6 uses 1/H_neck.
- **Source slips recorded in the README:**
  - CCMS2021 page 5 has the index range j = 1, …, k;
  - Hershkovits–White (non-fattening) write U′ = U^c where the closure is meant;
  - ADS Definition 1.1 admits H ≡ 0;
  - ADS Definition 1.3 asks two-convexity only up to t₀;
  - Daniels-Holgate Definition 2.16 is strict;
  - Daniels-Holgate Example 3.21 drops the sphere at H_th;
  - Daniels-Holgate Definition 3.17(v) has a wrong cross-reference.
- **Not relied on.** The extraction of CHHW (35) may have lost an exponent in its normalisation.
  4.2 takes the normalisation from CCMS2020 (2.1)–(2.2) and the Gaussian area instead.

## Notions moved down

None. No later roadmap in the merge order defines any of these objects, and nothing was taken
from one.

## Proposed Part IIs

- **Mean curvature flow foundations.** This would contain:
  - White's comparison principle for classical flows;
  - Huisken's monotonicity formula and the existence of the limits defining the Gaussian density;
  - the cutoff-localized density ratios of Ecker and White;
  - that the level set flow is the largest weak set flow, with its semigroup law.

  These would turn the one-directional Checks of Layer 5 into equalities.
- **Mod-2 flat chains (a GeometricCurrents Part II).** Needed for White's cyclicity in any
  codimension.
- **Lagrangian classes.** Zero-Maslov, almost calibrated and exact Lagrangians, on top of
  CalibratedGeometry §5.3 and 1.1.
- **Named ancient solutions.** Ancient ovals and the bowl soliton, together with the four model
  flows behind Daniels-Holgate's optimal constants.
- **Brakke flows in a Riemannian ambient.** Layer 3 is stated in ℝ^N only.

## Gaps

One gap, `gaussian-area`. Its supplier is Varifolds, section "Layer 6: monotonicity, densities and
constancy". It is needed by 1.4, 2.3, 4.1 and 4.2, and through 1.4 by 2.1.

- **What it needs.** F_(x₀,t₀)(μ) = (4πt₀)^(−k/2) ∫ exp(−‖x − x₀‖²/(4t₀)) dμ for a Borel measure
  read in dimension k, and for varifolds through the weight, with:
  - the scaling law F_(x₀,t₀)(μ) = F_(0,1)(μ_(x₀,√t₀)), for the dilation of Varifolds §3.2;
  - the radial form;
  - the value exp(−d²/(4t₀)) on a multiplicity-one k-plane;
  - the bound Λ/ω_k under μ(B_r) ≤ Λr^k.

  The radial form and the bound were computed: with u = ρ²/(4t₀) the bound integral is
  Λ(4t₀)^(k/2) Γ(k/2 + 1), and multiplying by (4πt₀)^(−k/2) gives Λ/ω_k.
- **Placement.** Varifolds on main has no §6.3a or §6.3b. The package stage takes the next free id
  at the end of Varifolds Layer 6, after §6.5.
- **Reconciliation with the open pull request.** Pull request #6212 is an open draft, head
  e99547e. It revises Varifolds and other roadmaps, and its new Varifolds §6.3b states the same
  Gaussian area with the same owner. Because it revises existing roadmaps it is not a dependency,
  but the two additions duplicate each other and must be reconciled:
  - if #6212 merges before this package, the addition is dropped and 1.4, 2.3, 4.1 and 4.2 cite
    §6.3b;
  - otherwise #6212 should cite the addition.

  The gate does not see this pull request as a supplier, because none of its sections is cited.
  It is listed here for that reason.

## Suppliers and merge order

All five suppliers are on main. Positions in the merge order:

| Supplier | Position |
|---|---|
| RiemannianManifoldsWithConvexBoundary | 14 |
| CalibratedGeometry | 242 |
| Varifolds | 447 |
| RiemannianGeometry | on main, not in the order |
| GeometricMeasureTheory | on main, not in the order |

The candidate is checked as placed after the last roadmap in the order, so no edge points upward.
There is no open-PR supplier.

**Dropped since triage.** Poincare3D §4.1, HeatEquationOnTheLineAndWidder §4.3 and
SingularRicciFlows were comparison-only suppliers. Their Checks compared ancient flows and
rescalings of other equations and tested nothing about these definitions, so they were removed.
Tau Ceti's `TauCeti.Manifold.parabolicRescale` agreement (1.2) is kept, because it computes the
same metric on both sides.

## Ownership and overlap

- `roadmaps grep` for brakke flow, level set flow, weak set flow, self-shrinker and mean curvature
  flow, over main and the open roadmap pull requests, found:
  - mentions only on main: HamiltonJacobi scope, references in MinimalSurfaces and
    RiemannianGeometry, SingularRicciFlows scope, the Varifolds consumers list;
  - the pull request above, in the same files plus a Colding–Minicozzi reference in Varifolds;
  - a library-wide mechanical pull request.

  No roadmap owns or plans any target here.
- `roadmaps overlaps` reports no roadmap of this name. The two open pull requests touching
  Varifolds merge cleanly.
- **Duplication by object at the pins:**
  - Mathlib and Tau Ceti define no mean curvature flow, Brakke flow, self-shrinker, level set flow
    or Gaussian density;
  - Tau Ceti's curve-shortening file proves facts about families of curves satisfying a
    curve-shortening hypothesis. That is the n = 1 surface case of 1.1, cited as such;
  - RiemannianManifoldsWithConvexBoundary has convexity predicates but no mean-convex, two-convex
    or noncollapsed one.

## Correction to the triage report

The triage report names Varifolds Lean identifiers (weights, varifold convergence) as if they were
in Tau Ceti. They exist only in Varifolds' suggested file, not at the Tau Ceti pin. The design
cites Varifolds by section and names none of them. Each pin used for Mathlib and Tau Ceti names
was checked by grep at the baselines.

## Sources that could not be read

- **Ilmanen1994** (the memoir) is uncertified: no open copy. It is cited only by locator, through
  CCMS2020 §2.4 and §2.6, CDS2023 §2.1 and CHHW §2, for attribution. Per the brief it is not
  requested.
- **Attribution only, no request.** No target needs their text, and every definition is read
  from a certified source:
  - White 1995, the comparison principle;
  - White 2005, local regularity and localized ratios;
  - Brakke 1978;
  - Ecker's book;
  - Huisken–Sinestrari and Brendle–Huisken (surgery);
  - Evans–Spruck and Chen–Giga–Goto (level set flow).
- **No needs-references request this run.**
- **Extraction problems.**
  - Lee–Zhu's text was checked on the rendered pages, as the version note records.
  - CHHW (35) is not relied on.

## Suspicious instructions in fetched text

None found in the sources, the target issue or the pull requests read.

## Checks run

**Dependency check (the brief's gate):**

```
candidate: MeanCurvatureFlowDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
depcheck: 24 roadmaps, 103 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

**Full gate on a scratch copy.** The copy holds the README, a placeholder suggested file
(`import Mathlib` only) and a metadata file with the topic math.DG. Every content check
is 0:

```
gate MeanCurvatureFlowDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  depcheck: NOT IN ORDER: MeanCurvatureFlowDictionary (insert it after its last supplier)
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

Both failures come from the setup, not the design. "NOT IN ORDER" is expected before intake, and
the git failure is an artefact of the scratch copy.

**Citation resolver.**

```
## Cross-roadmap citations found nowhere

None.

## Lean names found nowhere

None.
```

The resolver did not check Mathlib and Tau Ceti names; those were checked at the pins by hand.

**Plan validation.**

```
validate_plan: []
design_summary: design of MeanCurvatureFlowDictionary: 6 layers, 29 targets, 94 tests, 1 gap (1 for suppliers)
readme_gaps: []
```

The sources manifest parses, with 19 entries. `cited_for` is updated for every entry, and the
LSS2022, DanielsHolgate2022 and LeeZhu2024 locators or version notes are refined. It contains no
local path.
