# Review of RiemannianGeometry (pull request #6212 at d311ad4)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 1053 changed lines since `5fb24ec`. I read every line this pull request adds or changes in this folder's README (R4.10, R5a.4, R5a.5, R5d, R5e, and the edits to R4.9, R4.9.6a, R4.9.6b, R5b, R7.9 and the dependency, scope, contract and reference text), recomputed each new statement and Check, opened every Tau Ceti and Mathlib name and every supplier section cited, read the new Steklov source at its locators, and ran the dependency check and the elaboration of the unchanged `Suggested.lean`; the nested MinimalSurfaces folder has its own review. Both findings of the previous review are repaired and no finding remains: accepted, with two small corrections (one in untouched text) and one format note, none blocking. For the human reviewers there is only the usual untested largest-share source.

## C01 — Untouched text: five Tau Ceti names in the README are not declarations of the pinned library, which has them under other names

A reader who searches the library for these names finds nothing. The pull request did not write these lines; a separate pull request would update them.

| README line | Name in the README | Name at the pin | File |
|---|---|---|---|
| 181, 4929 | `LinearMap.six_mul_apply_eq_of_cyclic_eq_zero` | `LinearMap.six_nsmul_apply_eq_of_cyclic_eq_zero` | `TauCeti/LinearAlgebra/Multilinear/SectionalPolarization.lean` |
| 4930 | `LinearMap.eq_of_cyclic_eq_zero` | `LinearMap.eq_of_apply_self_eq` | same file |
| 4932 | `LinearMap.eq_of_cyclic_eq_zero_of_linearIndependent` | `LinearMap.eq_of_apply_self_eq_of_linearIndependent` | same file |
| 3719, 3753, 3780, 5323 | `TauCeti.isProperMap_norm_sq_sub_comp` | `TauCeti.isProperMap_norm_sq_sub_comp_iff` | `TauCeti/Topology/Maps/Proper/Metric.lean` |
| 5520 | `MvPolynomial.disjoint_ker_laplacian_map_mulLeft_normSq` | `MvPolynomial.disjoint_ker_laplacian_range_mulLeft_normSq` | `TauCeti/RingTheory/MvPolynomial/Harmonic.lean` |

## C02 — The description does not say that R5e cites a source and that the References gain an entry

For Varifolds, MinimalSurfaces and GeometricMeasureTheory the description names the sources the new sections cite and the entries their References gain. For this roadmap it names none, while the head has R5e citing Girouard–Polterovich (arXiv:1411.6567v1) for the Steklov problem, its weighted form, the Dirichlet-to-Neumann operator, the unit disc, the scaling and the σ₁ formula, with a new entry in the References. One sentence in the RiemannianGeometry notes would do: "R5e cites Girouard and Polterovich's survey for the Steklov problem and its variational formula, and the References gain it."

## N01 — R4.10, R5a.4, R5a.5 and R5d cite no source

These four new sections carry no locator into the literature; their routes derive them from cited sections and the pinned libraries. A locator for the standard notions (Jacobi fields of a minimal immersion, normal graphs, metrics with isolated singular points) would let a reader compare generality and conventions with a text, as R5e's now does.

## Verified sound

Earlier findings, at this head:

- R01 of the previous review (R5a.4 set as targets two-sidedness results the pinned Tau Ceti proves): repaired. R5a.4's third bullet (lines 2736–2747) now reads "These are Tau Ceti's `TauCeti.isTwoSidedHypersurface_iff_exists_continuous`, … consumed here"; the definition names `TauCeti.IsTwoSidedHypersurface` and `TauCeti.orthogonalNormalSpace`; the n=1 sentence, the *Needs:* line, R7.9 (lines 4039–4054 and its *Needs:*), the Scope ("two-sidedness itself and its continuous criteria are Tau Ceti's") and a new contract paragraph (lines 5459–5481) name the declarations. Each was opened in `TauCeti/Geometry/Manifold/Riemannian/Immersion/TwoSided.lean` and states what is claimed, with the hypotheses the contract gives (C^n immersion, codimension one, m+1≤n, and for the sphere-bundle statements `V` and `M` in one universe).
- R02 (R4.9.6a and GeometricMeasureTheory §7.3 both owned the chart comparison): repaired. The sentence "Construct the smooth-chart/pullback and partition-of-unity comparisons … here" is gone; line 2065 now reads "consume the *Charts* statement of §7.3 … for their comparison with Euclidean finite-perimeter sets in charts", keeps only the spherical L¹ compactness and lower semicontinuity, and R4.9's *Needs:* (line 1911) and the contract (line 5643) name §7.1–§7.3.
- C01 (consumption lines): repaired. R5b's opening sentence lists R5a.4; R5d's *Needs:* lists R2 and, for the first Check only, R8.1 and R8.2.
- C02 (description): repaired. The description names the heavier targets of R4.10, R5a.5, R5d and R5e and the edits to R4.9.6a, R4.9.6b and R5b.
- C03 (five stale names in untouched text): not repaired, untouched; it is C01 above.
- N01 (no source in the five sections): partly. R5e cites Girouard–Polterovich; the other four are N01 above.

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| R4.10, bounds near s | x,y in the ball of radius r/3; path leaving the ball of radius r | segment: L_g≤λ^½\|φx−φy\|; leaving costs ≥λ^−½·2r/3>λ^−½\|φx−φy\| since \|φx−φy\|<2r/3 | holds |
| R4.10, S=∅ | Mathlib `Manifold.riemannianEDist` | infimum of `pathELength` over C¹ paths: d_g's definition with S=∅ | agrees |
| R4.10, n=1 Check | ℝ, S={0}, g=dx² | d_g(−1,1)=2; ℝ∖{0} has two components, regular distance ∞ | holds; n≥2 needed |
| R4.10, flat cone | α=½, points (1,0), (−1,0) | developed angle π/2, chord √2; 2 through vertex; λ=4: α·2=1≤√2≤2 | holds |
| R4.10, g=\|x\|⁻²δ | C¹ path from 0 to e₁ | \|γ′\|_g≥\|(log\|γ\|)′\|, log\|γ\|→−∞: length ∞ | holds |
| R5a.4, definition | `TauCeti.IsTwoSidedHypersurface` at k=∞ | C^k unit field in `orthogonalNormalSpace`; ∞+1≤∞ so the criteria apply to smooth f | agrees |
| R5a.4, n=1 | `isTwoSidedHypersurface_of_subsingleton` | needs `Subsingleton E`, `Nontrivial V`: source of dimension 0, target of dimension ≥1 | agrees |
| R5a.4, Möbius core | τ; ψ=cos(θ̃/2) | ∂_s at θ̃+2π is −∂_s at θ̃: τ(θ̃)=θ̃+2π, cover ℝ/4πℤ connected; ψ∘τ=−ψ; zero at θ=π | holds |
| R5a.4, doubled core | f(θ)=[2θ,0] | period shifts the lift by 4π, fixing ∂_s: two-sided, two circles | holds |
| R5a.5, sphere | F_(uν)=(1+u)x | c>−1: radius 1+c; c=−1: constant map, zero differential | holds |
| R5a.5, equator of S² | cos t·p+sin t·e₃ | F_(cν)=(cos c·x, sin c); pole at c=±π/2; (x,c)∉S² for c≠0 | holds |
| R5a.5, circle norms | cν; e^(−m)sin mθ; sin(mθ)/m | \|cν\|_C¹=\|c\|, ambient 2\|c\|; ≤(k+1)m^k e^(−m)→0, 2m zeros; C⁰ norm 1/m, C¹ norm ≥1 | holds |
| R5a.5, complete N | `expDomain_eq_univ_of_completeSpace` | `[CompleteSpace M]` gives `expDomain I M p = univ` for every p | agrees |
| R5d, commutator | L(χV), LV=0 | (Δ⁺χ)V−2∇^⊥_(grad χ)V+χLV: first order in V | holds |
| R5d, S² in S³ | L=Δ⁺−2 | Δ⁺xᵢ=2xᵢ: Lxᵢ=0, kernel dimension 3; L1=−2; Δ⁺+2 gives 4xᵢ | holds |
| R5d, geodesic | B=0 | LV=−(D_t²V+R(V,γ′)γ′), 2.1's equation `D_t²X+R(X,γ′)γ′=0`; great circle: a cos t+b sin t | holds |
| R5d, Möbius and cylinder | −d²/dθ̃² on ℝ/4πℤ | kernel the constants, τ-even: dimension 0; cylinder ∂_s: dimension 1 | holds |
| R5d, catenoid | tanh v; cos θ/cosh v | \|ν\|=1, ν·X_v=0; tanh″=−2sech²tanh so L tanh=0; (∂_v²+∂_θ²)h=−2sech²h so Lh=0; wrong sign: 4cosh⁻⁴v·tanh v | holds |
| R5e, eigenvalue sign | Steklov f of σ | ∫\|df\|²=σ∫ρf²; ∫ρf²=0 forces f=0 by uniqueness; σ=0 iff df=0 | holds |
| R5e, scaling | g→c²g; ρ→tρ | energy c^(m−2), ds c^(m−1): quotient /c; σ_j(tρ)=σ_j(ρ)/t | holds |
| R5e, σ₁ formula | E=span(1,f), ∫ρf=0 | quotient of a+bf is b²∫\|df\|²/(a²∫ρ+b²∫ρf²)≤ that of f; f\|∂D not constant as ρ>0 | holds |
| R5e, unit disc | x; r^k cos kθ | ∫_D\|dx\|²=π, ∫_∂x²=π: 1; ∫_D x²=π/4: 4; ∂_r=k | holds; source Example 1.3.1 lists 0,1,1,2,2,… |
| R5e, interval | f=a+bx on (0,ℓ) | −b=σa, b=σ(a+bℓ): σ=0 or 2/ℓ; ∫f′²≥4/ℓ, ∫_∂f²=2 | holds |
| R5e, σ₁>0 | D̄ connected; two components | normalized limit: constant of L² norm 1 with zero trace, impossible; then c²∫ρ=1, c∫ρ=0; two indicators give 0 | holds |
| R5e against the source | (1.1.1), (1.2.1), (4.1.1), after (4.1.2) | source: n≥2, ρ∈L^∞ nonnegative, Euclidean scaling c⁻¹, minimum over H¹ with zero boundary mean | README states each as a case, with the differences named |
| R4.9.6a | sup of s↦∫_s div X; chart measure ρ(σᵀG⁻¹σ)^½\|Dχ_s̃\| | each functional L¹-continuous (div X bounded); density bounded above and below on compact chart sets | holds |
| R4.9.6b against Varifolds §6.3b | ℝ², k=1 | (4πτ)^(−½)∫e^(−\|z−y\|²/4τ)χ dH¹⌞C=F_(y,τ)(χH¹⌞C) | agrees |
| R7.9 rewrite | closed embedded hypersurface | an embedding is an immersion, so R5a.4 and the Tau Ceti criteria apply; no statement dropped | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R4.9 | GeometricMeasureTheory §7.1–§7.3 | yes, this pull request | yes | supremum definition (§7.1), finite perimeter (§7.2), *Charts* (§7.3) |
| R4.9.6a | GeometricMeasureTheory §7.3 *Charts* | yes, this pull request | yes | chart equivalence and the measure in chart coordinates, any Riemannian manifold |
| R4.9.6b (prose) | Varifolds §6.3b | yes, this pull request | yes | Gaussian area of a Borel measure, read in dimension k |
| R4.10 | HopfRinow Layer 0 | yes, Completed | yes | Riemannian distance, corner smoothing |
| R5a.5 | HopfRinow Layer 1 | yes | yes | exponential map and `expDomain` |
| R5a.5 | HopfRinow Layer 3 | yes | yes | completeness |
| R5a.5 | SmoothBundlesConnections B2.1 | yes | yes | associated bundles |
| R5a.5 | SmoothBundlesConnections B3.3 | yes | yes | induced connections |
| R5a.5 | SmoothBundlesConnections B5.0 | yes | yes | horizontal lifts, transport along curves |
| R5a.5 | DifferentialGeometry 2.1 | yes | yes | orientations |
| R5a.5 | DifferentialGeometry 2.2 | yes | yes | orientation-preserving maps |
| R5b (prose) | MinimalSurfaces §6.3c–§6.3d | yes, this pull request | yes | downstream pointer, not a need |
| R5d | PDE A6 | yes (§1.6) | yes | trace and its kernel |
| R5d (prose) | MinimalSurfaces 7.3 | yes | yes | Jacobi functions from translations; not a need |
| R5e | DifferentialGeometry 12.5 | yes | yes | outward unit normal, boundary volume, divergence theorem |
| R5e | PDE A6 | yes (§1.6) | yes | bounded trace, Rellich compactness |
| R7.9 | GeometricTopology Layer 1.5 | yes | yes | unchanged by this pull request |

- Source locators checked against the text: 6, all in girouard-polterovich-steklov (arXiv v1, printed page = page of the file): (1.1.1) p. 1 (line 21), §1.2 pp. 1–2 (lines 39–41), (1.2.1) p. 3 (line 103), Example 1.3.1 p. 3 (line 118), (4.1.1) p. 9 (line 386), the σ₁ formula after (4.1.2) p. 9 (lines 395–409). The README flags no locator as unverified; the seeded sample (1.1–2.3) lies outside the changed passages, and R5d's use of 2.1's Jacobi equation was confirmed at line 543.
- Library declarations opened at the pins: all 44 names on added lines resolve (Tau Ceti `SphereBundle/`, `Orientation/Cover.lean`, `Immersion/TwoSided.lean`, `Immersion/Normal/Bundle.lean`, `Geodesic/{Exponential,Completeness}.lean`, `TubularNeighborhood/Riemannian/`, `RegularValue/Scalar/`, and Mathlib's `Manifold.pathELength`, `Manifold.riemannianEDist`, `EMetricSpace.ofRiemannianMetric`, `IsCoveringMap`); the nine `TwoSided.lean` statements were read in full.
- Cross-roadmap citations of the changed sections resolved: 17 (table above); none of a missing section.
- Dependency check: `depcheck: 27 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line. GeometricMeasureTheory Layer 7 and Varifolds §6.3b take nothing from the sections changed here.
- Automatic checks: all passed at d311ad4; none set aside. Nothing changes outside the pull request's eight folders.
- Elaboration: `lake env lean` on `TauCetiRoadmap/RiemannianGeometry/Suggested.lean` gives 30 `sorry` warnings and nothing else. The file is unchanged since the merge base, so no headline is added or removed; the two declarations flagged for a lost binder are definitions whose types do not use it.
- Record: against the merge-base README no layer, heading or item is removed or retitled; 5 headings are added in this README; R7.9 keeps its statements, by reference to R5a.4 and the named Tau Ceti declarations; no gap token.
- Downstream use: not run (a review of the change). The new sections feed MinimalSurfaces 6.3, 6.5 and 12.1, reviewed with that folder.

Overlap check: read RiemannianManifoldsWithConvexBoundary, RicciFlow and Surfaces (main), SemiRiemannianFoundations and DifferentialGeometry, ManifoldOptimization, and the open MeanCurvatureFlowDictionary and LengthSpacesAndPointedLimitsDictionary; searched the roadmaps on main for Steklov eigenvalues, Dirichlet-to-Neumann maps, normal graphs, two-sided double covers and Jacobi fields of minimal immersions. Shared objects: the outward unit normal and boundary measure, owned by DifferentialGeometry 12.5 and cited here; the chart description of Riemannian perimeter, owned by GeometricMeasureTheory §7.3 and now consumed by R4.9.6a; two-sidedness and its continuous criteria, owned by Tau Ceti and cited by R5a.4 and R7.9. FunctionSpacesOnDomainsAndBoundaries uses the disc's Steklov functions only in a Check of its trace theorem, and TimeHarmonicScattering §6.1's exterior map of a sphere is a different object. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only. 6 passages compared with 1 source (R5e's three definitions, its scaling bullet, its σ₁ bullet and its disc Check against girouard-polterovich-steklov at the six locators above), none shared beyond the five words of "the harmonic extension of", which the mathematics forces; the other changed passages carry no locator. Largest share of the README's locators: milnor-morse-theory (uncertified, text not read), unchanged by the diff. The diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: R4.9's headline is Taimanov's theorem (1992) on three simple closed geodesics, and R7's vanishing theorems are those Petersen–Wink (2019) extend; the new R5e states the Steklov problem as in Girouard–Polterovich (2014), and R5a.5, R5d supply normal graphs and Jacobi fields to the MinimalSurfaces sub-roadmap. Rests on the README and its sources.

## Not verifiable

- milnor-morse-theory, oneill-submersion, lee-irm, fulton-harris: settled as uncertified, text not read; cited only outside the changed passages.

## Source issues

- **Misprint** in girouard-polterovich-steklov at the formula for σ₁ after (4.1.2), p. 9: the source says the minimum runs over all H¹ functions with zero boundary mean, which includes those with zero trace, where the quotient is undefined; it should be restricted to functions with nonzero trace; affects nothing.

## For the human reviewers

- **Not tested.** milnor-morse-theory has the largest share of the README's locators and is uncertified. The changed passages cite it nowhere, so neither their wording nor the arrangement was compared against it.
