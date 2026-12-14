# Review of RiemannianGeometry (pull request #6212 at 7da0b3f)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 949 changed lines since `5fb24ec`. I read all 591 changed lines of this README: the new R4.10, R5a.4, R5a.5, R5d and R5e, and the edits to R4.9.6, R5b, R7.9 and the dependency, scope and contract text. Every new statement and Check was recomputed, every supplier citation and every Tau Ceti and Mathlib name was opened at the pins, and the dependency check and the elaboration of the unchanged `Suggested.lean` were run; the 358 lines of MinimalSurfaces have their own review. There are two findings, both about ownership, and the mathematics of every new section holds on every case tested: R5a.4 sets as targets two-sidedness theorems that the pinned Tau Ceti already proves for immersions of codimension one, and R4.9.6a still constructs the chart comparison of spherical perimeter that the new GeometricMeasureTheory §7.3 states. There are three small corrections (one in untouched text) and one format note, none blocking; for the human reviewers there is only the usual untested largest-share source.

## R01 (P2) — R5a.4 asks for proofs of two-sidedness results that the pinned Tau Ceti already proves for immersions of codimension one, and names none of them

As written, an implementer would prove again a file the library already contains, and a reader is told that R5a.4 owns these results. At the pin, `TauCeti/Geometry/Manifold/Riemannian/Immersion/TwoSided.lean` defines `TauCeti.IsTwoSidedHypersurface` (a `C^k` unit normal field along f). For a `C^n` immersion of codimension one into a manifold with a `C^m` metric, m+1≤n, it proves:

- `TauCeti.isTwoSidedHypersurface_iff_exists_continuous`: a continuous unit normal field gives a smooth one.
- `TauCeti.isTwoSidedHypersurface_iff_exists_section_sphereBundle`: f is two-sided exactly when S(ν_f)→Σ has a continuous section.
- `TauCeti.not_isTwoSidedHypersurface_iff_connectedSpace_sphereBundle`: for a connected source, f is one-sided exactly when S(ν_f) is connected.
- `TauCeti.isTwoSidedHypersurface_of_subsingleton`: every map from a zero-dimensional source is two-sided.
- `TauCeti.isCoveringMap_sphereBundleProj_orthogonalNormalSpace` and `TauCeti.normalSectionsOddSphereFunctionsLinearEquiv`: the covering and the odd-function description of continuous normal fields, on Tau Ceti's normal bundle `TauCeti.orthogonalNormalSpace`.

R5a.4 states these under "Prove:": its third bullet (line 2732), "f is two-sided exactly when π has a continuous section, a continuous unit normal field being smooth because it is locally plus or minus a smooth one", its conclusion for connected Σ, and the n=1 sentence (line 2747). Its *Needs:* line and the R5a.4 paragraph of the Tau Ceti contract cite only the generic sphere-bundle lemmas.

The smallest change is to name these declarations as consumed: at the definition of two-sidedness, in the third bullet and in the n=1 sentence, and also in R5a.4's *Needs:* line and the R5a.4 paragraph of the Tau Ceti contract. What the pin lacks stays R5a.4's own: the smooth structure of S(ν_f) and of π, the lifted immersion with its tautological normal, and the `C^k` correspondence for k≥1. R7.9's rewritten paragraph, which refers to R5a.4 for the same statements, would name them too. The description's note that R5a.4 "cites the declaration and does not specify it again" then holds as written.

## R02 (P2) — R4.9.6a gives the chart comparison of perimeter on the round sphere two owners: it still constructs the comparison, and the sentence this pull request adds says GeometricMeasureTheory §7.3 supplies it

As written, the comparison would be built twice, once in each roadmap, and which roadmap supplies it is left open. The paragraph at line 2065 still says "Construct the smooth-chart/pullback and partition-of-unity comparisons for spherical finite-perimeter sets here". The sentence this pull request adds after it says that these sets and their perimeter measures are those of GeometricMeasureTheory §§7.1–7.3, whose *Charts* statement describes them in Euclidean charts. That statement, new in the same pull request, covers a chart of any Riemannian manifold: locally finite perimeter is equivalent to locally finite perimeter of the chart image, and the perimeter measure and the normal are given in chart coordinates. Its route glues the chart measures over a countable atlas, and the round S² is a case. Meanwhile the supplier contract at line 5577 still says that "R4.9 constructs its spherical chart comparisons", and R4.9's *Needs:* line (line 1911) lists GeometricMeasureTheory Layers 1 and 3–6 but not Layer 7. The description lists this overlap as an open point; both texts are in this pull request, so it has to be settled here.

The smallest change is to replace the "Construct … here" sentence by consumption of the *Charts* statement of GeometricMeasureTheory §7.3. If R4.9.6a needs a spherical comparison that §7.3 does not give, one clause saying what it is would do instead. Either way, add GeometricMeasureTheory §§7.1–7.3 to R4.9's *Needs:* line and to the GeometricMeasureTheory entry of the contracts at line 5577.

## C01 — Two sections use sections that their consumption lines do not list

R5b's opening sentence (line 2891) lists R5a, R5a.1 and R5a.2. The Dependencies sentence this pull request adds (line 3572) says that "R5b uses R5a.4 for one-sided hypersurfaces", and R5b's double-cover description of one-sided hypersurfaces is R5a.4's. Adding R5a.4 to that sentence would fix it.

R5d's Checks use R2's Jacobi fields along a geodesic (second Check) and R8.1–R8.2 (Δ⁺xᵢ=2xᵢ on the unit S², and multiplicity 3 for the eigenvalue 2; first Check). Its *Needs:* line (line 3414) lists neither. Add R2, and add R8.1–R8.2 marked as used by the Checks only, since Layer 8 comes later in the build.

## C02 — The description understates what the RiemannianGeometry sections ask for, and omits three edits of existing text

The description says of R5e's σ₁>0 that "it is the one item heavier than a basic check". The head also sets as targets:

- R4.10's comparison, for n≥2, of d_g with the distance of the regular part, and the completion statement;
- R5a.5's statements that normal graphs of `C¹`-small sections are immersions, and embeddings over a compact embedding;
- R5d's smoothness of Jacobi fields by elliptic regularity.

A sentence naming these with R5e would be right. Separately, the notes on changes to existing text omit three edits: R4.9.6a and R4.9.6b gain sentences citing GeometricMeasureTheory §§7.1–7.3 and Varifolds §6.3b, and R5b gains its pointer to MinimalSurfaces §§6.3c–6.3d. One bullet naming them would do.

## C03 — Untouched text: five Tau Ceti names in the README are not declarations of the pinned library, which has them under other names

| README line | Name in the README | Name at the pin | File |
|---|---|---|---|
| 181 | `LinearMap.six_mul_apply_eq_of_cyclic_eq_zero` | `LinearMap.six_nsmul_apply_eq_of_cyclic_eq_zero` | `TauCeti/LinearAlgebra/Multilinear/SectionalPolarization.lean` |
| 4887 | `LinearMap.eq_of_cyclic_eq_zero` | `LinearMap.eq_of_apply_self_eq` | same file |
| 4889 | `LinearMap.eq_of_cyclic_eq_zero_of_linearIndependent` | `LinearMap.eq_of_apply_self_eq_of_linearIndependent` | same file |
| 3692 | `TauCeti.isProperMap_norm_sq_sub_comp` | `TauCeti.isProperMap_norm_sq_sub_comp_iff` | `TauCeti/Topology/Maps/Proper/Metric.lean` |
| 5454 | `MvPolynomial.disjoint_ker_laplacian_map_mulLeft_normSq` | `MvPolynomial.disjoint_ker_laplacian_range_mulLeft_normSq` | `TauCeti/RingTheory/MvPolynomial/Harmonic.lean` |

The pin's `TauCeti.isProperMap_norm_sq_sub_comp_iff` says that the squared distance along a continuous map into a proper normed group is proper exactly when the map is. A separate pull request would update the five names.

## N01 — The five new sections cite no source

R4.10, R5a.4, R5a.5, R5d and R5e carry no locator into the literature. Their routes derive them from cited sections and from the pinned libraries. Even so, a locator for the standard notions (Steklov eigenvalues and the Dirichlet-to-Neumann map, Jacobi fields of a minimal immersion, metrics with isolated singular points) would let a reader check generality and conventions against a text.

## Verified sound

The previous review of this folder (pull request #2226) left no open finding; the two sentences it reported repaired stand at lines 1484 and 3189.

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| R4.10, bounds near s | x,y in φ⁻¹ of the ball of radius r/3; path leaving the ball of radius r | segment: L_g≤λ^½\|φx−φy\|; leaving: L_g≥λ^−½·2r/3>λ^−½\|φx−φy\| since \|φx−φy\|<2r/3 | holds |
| R4.10, S=∅ | Mathlib `Manifold.riemannianEDist`, `PathELength.lean:208` | infimum over C¹ `Path x y` of ∫‖mfderiv γ‖ₑ, which is d_g's definition with S=∅ | agrees |
| R4.10, n=1 Check | ℝ, S={0}, g=dx² | d_g(−1,1)=2; in ℝ∖{0}, −1 and 1 lie in different components, so the infimum is ⊤ | holds; n≥2 needed |
| R4.10, flat cone | α=½, points (1,0) and (−1,0) | developed angle απ=π/2 gives chord √2; 2 through the vertex; Euclidean distance 2; λ=α⁻²=4; α·2=1≤√2≤2 | holds |
| R4.10, g=\|x\|⁻²δ | C¹ path from 0 to e₁ | \|γ′\|_g=\|γ′\|/\|γ\|≥\|(log\|γ\|)′\|, and log\|γ\|→−∞: length ∞ | holds |
| R5a.4, Möbius core | τ; ψ=cos(θ̃/2) | ∂_s at θ̃+2π equals −∂_s at θ̃, so τ(θ̃)=θ̃+2π, period 4π; ψ∘τ=−ψ; zero at θ=π | holds |
| R5a.4, doubled core | f(θ)=[2θ,0] | period moves the lift by (θ,s)↦(θ+4π,s), which fixes ∂_s: two-sided, S(ν_f) two circles | holds |
| R5a.4 against Tau Ceti (R01) | `TwoSided.lean` lines 102, 123, 370, 413, 427, 443, 459 | same statements for C^n immersions of codimension one, m+1≤n | duplicate (R01) |
| R5a.5, sphere | F_(uν)=(1+u)x | constant c>−1: radius 1+c; c=−1: constant map 0, zero differential | holds |
| R5a.5, equator of S² | geodesic cos t·p+sin t·e₃ | F_(cν)=(cos c·x, sin c), embedded for \|c\|<π/2, a pole at ±π/2; (x,c)∉S² for c≠0 | holds |
| R5a.5, circle norms | cν; e^(−m)sin mθ; sin(mθ)/m | \|cν\|_C¹=\|c\|, ambient version 2\|c\|; ≤(k+1)m^k e^(−m)→0 with 2m zeros; C⁰ norm 1/m, C¹ norm ≥1 | holds |
| R5a.5, embedding bullet | `exists_isClosedEmbedding_normalExp_disc`, `DiscSphere.lean:57` | needs `CompactSpace M`, gives a smooth radius r>0; min r>0 on compact M | holds |
| R5d, commutator | L(χV) with LV=0 | −tr∇²(χV)=(Δ⁺χ)V−2∇_(grad χ)V+χ∇*∇V, so L(χV)=(Δ⁺χ)V−2∇^⊥_(grad χ)V | holds |
| R5d, two-sided | K(φν) | −φ(ΣK(ν,eᵢ)+Σ⟨B,ν⟩²)ν=−φ(Ric(ν,ν)+\|A\|²)ν; ∇^⊥ν=0 in a line bundle | holds |
| R5d, S² in S³ | L=Δ⁺−2 | Δ⁺xᵢ=2xᵢ gives Lxᵢ=0, kernel of dimension 3; L1=−2; Δ⁺+2 gives 4xᵢ | holds |
| R5d, geodesic | B=0 | LV=−(D_t²V+R(V,γ′)γ′), R2's equation of 2.1 with its sign; great circle: (a cos t+b sin t)E | holds |
| R5d, Möbius against cylinder | L̃=−d²/dθ̃² on ℝ/4πℤ | Jacobi functions are the constants, τ-even, so dimension 0; cylinder ∂_s gives dimension 1 | holds |
| R5d, catenoid | tanh v; cos θ/cosh v | ∂_v²tanh=−2sech²·tanh, so L tanh=0; (∂_v²+∂_θ²)h=−2sech²v·h, so Lh=0; Δ⁺+\|A\|² gives 4cosh⁻⁴v·tanh v | holds |
| R5e, DtN symmetry | div(Hψ grad Hφ) | =⟨dHψ,dHφ⟩+HψΔHφ=⟨dHψ,dHφ⟩; boundary flux ψΛφ | holds |
| R5e, scaling | g→c²g; ρ→tρ | energy c^(m−2), ds c^(m−1), ν→ν/c: σ/c; σ_j(tρ)=σ_j(ρ)/t | holds |
| R5e, σ₁ formula | E=span(1,f), ∫ρf=0 | numerator a²∫\|df\|², denominator a²∫ρf²+b²∫ρ: at most f's quotient; 1 and f\|∂D independent | holds |
| R5e, unit disc | f=x; r^k cos kθ | ∫_D\|df\|²=π, ∫_∂ x²=π: quotient 1; ∫_D x²=π/4: 4; ∂_r=k on the circle | holds |
| R5e, interval (0,ℓ) | f=a+bx | −b=σa, b=σ(a+bℓ) give σ=0 or 2/ℓ; ∫f′²≥4/ℓ, ∫_∂f²=2; σ_j=∞ for j≥2 | holds |
| R5e, radius a; ρ≡t | (r/a)^k cos kθ | ∂_r gives k/a; σL=(k/a)(2πa)=2πk; ∂_r f=σtf gives σ=k/t | holds |
| R5e, σ₁>0 | D̄ connected; two components | limit a constant c with c²∫ρ=1 and c∫ρ=0, a contradiction; two indicators give quotient 0 | holds |
| R4.9.6b, Θ_χ against Varifolds §6.3b | Euclidean ℝ², k=1 | (4πτ)^(−½)∫e^(−\|z−y\|²/4τ)χ dH¹⌞C=F_(y,τ)(χH¹⌞C); §6.3b takes any Borel measure | agrees |
| R4.9.6a against GeometricMeasureTheory §7.3 (R02) | chart of the round S² | §7.3 *Charts* gives local finiteness and the perimeter measure in every chart; R4.9.6a constructs the same | two owners (R02) |
| R7.9 rewrite | closed embedded hypersurface | an embedding with closed image is an immersion, so R5a.4 applies; every statement kept by reference | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R4.10 | HopfRinow Layer 0 | yes, Completed | yes | the riemannianEDist convention, and corner smoothing with equal length |
| R5a.5 | HopfRinow Layer 1 | yes | yes | exponential map on its natural domain |
| R5a.5 | HopfRinow Layer 3 | yes | yes | (c)⇒(a_p): complete distance gives exp defined everywhere |
| R5a.5 | SmoothBundlesConnections B2.1 | yes | yes | tensor and Hom bundles |
| R5a.5 | SmoothBundlesConnections B3.3 | yes | yes | induced dual, tensor and Hom connections |
| R5a.5 | SmoothBundlesConnections B5.0 | yes | yes | horizontal lifts, associated transport along curves |
| R5a.5 | DifferentialGeometry 2.1 | yes | yes | orientations |
| R5a.5 | DifferentialGeometry 2.2 | yes | yes | pullback orientation along local diffeomorphisms |
| R5d | PDE A6 | yes (§1.6) | yes | trace kernel, in boundary charts |
| R5d (prose) | MinimalSurfaces 7.3 | yes | yes | Killing fields give Jacobi functions; not a need |
| R5e | DifferentialGeometry 12.5 | yes | yes | outward unit normal, boundary measure, divergence theorem over 𝓡∂ |
| R5e | PDE A6 | yes | yes | bounded trace, Rellich compactness, in boundary charts |
| R4.9.6a | GeometricMeasureTheory §§7.1–7.3 | yes, this pull request | yes | R4.9.6a still constructs the same comparison; missing from R4.9's *Needs:* (R02) |
| R4.9.6b (prose) | Varifolds §6.3b | yes, this pull request | yes | Gaussian area of a Borel measure, k=1 |
| R5b (prose) | MinimalSurfaces §§6.3c–6.3d | yes, this pull request | yes | downstream pointer, not a need |
| R7.9 | GeometricTopology Layer 1.5 | yes (§1.5, main) | yes | Riemannian tube with no compactness or closed-image hypothesis, and closed normal disc bundle of a compact submanifold, both pinned Tau Ceti theorems |

- Library declarations opened at the pins: 31 Tau Ceti declarations in `SphereBundle/{Basic,LocallyTrivial,Orientation,OddSections}.lean`, `Immersion/TwoSided.lean`, `Geodesic/{Exponential,Completeness}.lean`, `TubularNeighborhood/Riemannian/{Basic,DiscSphere}.lean` and `RegularValue/Scalar/{Sublevel/Basic,Sublevel/Topology,Outward}.lean`, plus Mathlib's `Manifold.pathELength`, `Manifold.riemannianEDist` and `EMetricSpace.ofRiemannianMetric`; every name the new text cites exists and states what is claimed.
- Cross-roadmap citations of the changed sections resolved: 16 (table above); no citation of a missing section.
- Dependency check: `depcheck: 24 roadmaps, 104 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at 7da0b3f; none set aside. Nothing changed outside the pull request's eight folders.
- Elaboration: `lake env lean` on `TauCetiRoadmap/RiemannianGeometry/Suggested.lean` gives 30 `sorry` warnings and nothing else. The file is unchanged since the merge base, so the signatures (the two flagged binders belong to definitions whose types do not use them) and the padding result stand.
- Sources: the changed passages add no locator, and the README flags none as unverified. The seeded sample (§§1.1–2.3) lies outside them; R5d's Check uses 2.1's `D_t²X+R(X,γ′)γ′=0`, confirmed.
- Record: against the merge-base README, no layer, heading or item is removed or retitled; R7.9 keeps its statements, now by reference to R5a.4; no gap token.
- Downstream use: not run (a review of the change). The new sections feed MinimalSurfaces 6.3, 6.5 and 12.1, which are reviewed with that folder.

Overlap check: read RiemannianManifoldsWithConvexBoundary, RicciFlow and Surfaces (main and #5417), SemiRiemannianFoundations and DifferentialGeometry (#5417) and ManifoldOptimization (#1506), and searched every roadmap for Steklov eigenvalues, Dirichlet-to-Neumann maps, normal graphs, two-sided double covers, Jacobi fields of minimal immersions and uniformly Euclidean singular metrics. Two objects are shared. The outward unit normal and boundary measure are owned by DifferentialGeometry 12.5, cited here and by RiemannianManifoldsWithConvexBoundary. The chart description of Riemannian perimeter is owned by GeometricMeasureTheory §7.3 and also claimed by R4.9.6a (R02). TimeHarmonicScattering §6.1's exterior Dirichlet-to-Neumann map of a sphere is a different object.

Source independence: changed passages only. The changed passages carry no source locator. I compared 3 passages with 2 sources: R5d's geodesic Check with nicolaescu-lectures §5.2.2, p. 216; R4.10's length and length distance with nicolaescu-lectures §4.1.1, p. 142; and R5a.4's double cover with hatcher §3.3, p. 234. No wording is shared. No cached text treats R5a.5's or R5e's subject. The diff adds, removes or reorders no layer, so the arrangement was not compared. The largest share of the README's locators is milnor-morse-theory (uncertified), unchanged by the diff.

Research link: R4.9's headline is Taimanov's theorem (1992) on three simple closed geodesics, and R7's vanishing theorems are those Petersen–Wink (2019) extend (README sources taimanov-three-geodesics, petersen-wink-bochner); the new R5a.5, R5d and R5e supply normal graphs, Jacobi fields and Steklov eigenvalues to the MinimalSurfaces sub-roadmap. This rests on the README.

## Not verifiable

- milnor-morse-theory, oneill-submersion, lee-irm, fulton-harris: settled as uncertified, so their text was not read; they are cited only outside the changed passages.

## Source issues

- none

## For the human reviewers

- **Not tested.** milnor-morse-theory has the largest share of the README's locators and is uncertified. The changed passages cite no source, so neither their wording nor the arrangement was compared against it.
