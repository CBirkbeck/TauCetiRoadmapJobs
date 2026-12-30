# Review of GuilleminKazhdan (pull request #10210 at 6523844)
**Verdict:** accepted

**Summary.** Accepted: no finding. The earlier blocking finding is repaired: the differentiated reconstruction, the shifted tail estimate, the curvature identity with its surface realization, the tensor dictionary, the symmetrized derivative, the endpoint formula and the Hilbert commutator are now stated in `Suggested.lean`, and each statement was recomputed on instances and agrees with the README and with Paternain–Salo–Uhlmann. There is one small correction (the pull request's description describes the earlier head) and three format notes, none blocking. One licence question about the private Lean development named under Motivation is left for the human reviewers.

## C01 — The pull request's description describes the earlier head in three places.

A reader of the description gets the wrong picture of the acceptance file and of the sources. It says "The prototype contains six proved results on orbit projections and inversion. The smooth intrinsic theory is a target of the roadmap": at this head `TauCetiRoadmap/GuilleminKazhdan/Suggested.lean` still has those six proofs and also states fourteen targets with `sorry`, from `uniform_reconstruction` (line 112) to `potential_integral` (line 413). It names "the original Guillemin–Kazhdan paper and Lee for background": the README's References no longer list Lee. It gives the first main target as "absolute uniform convergence after all frame derivatives on closed surfaces": the README (Summary, second paragraph, and §0.3) now proves this for every smooth circle action on a compact manifold and every word of smooth real vector fields, and keeps the frame words with explicit tails for §1.3.

Text that would be right: "The Lean file proves six orbit-projection results and states fourteen headline targets with `sorry`: uniform and differentiated reconstruction, the mode calculus, formal adjoints, the curvature identity and its realization on the unit tangent bundle, the shifted tail estimate, the Hilbert transform and its commutator, the tensor dictionary, trace-free tensors, the symmetrized derivative and the endpoint formula. The mathematical guide is Paternain–Salo–Uhlmann, with Guillemin–Kazhdan as the historical reference."

## N01 — The supplier list on the needs line of §2.3 would read more safely with one sign for the list.

In `TauCetiRoadmap/GuilleminKazhdan/README.md`, line 168, "DifferentialGeometry §1.4, §5.3, §12.4" could be written `DifferentialGeometry §§1.4, 5.3 and 12.4`, the form the supplier contracts already use at line 304.

## N02 — Nine Lean targets are named nowhere in the README.

`uniform_reconstruction`, `smooth_project`, `mode_calculus`, `formal_adjoints`, `fibreHilbert_modes`, `hilbert_commutator`, `traceFree_iff_extreme`, `symmetricDerivative_spray` and `potential_integral` have no mention in the sections that state them (§§0.2, 0.3, 1.1, 1.2, 4.3, 4.1, 4.2), so a prose statement cannot be matched to its formal one as it can for the five names the README does give. One clause per section would do.

## N03 — The structure equation used in §2.2 is a pinned declaration.

The identity `dω = −K dA` that §2.2 takes from RiemannianGeometry/Surfaces §3.2 is, at the pin, `mextDeriv_connectionForm_eq_neg_sectionalCurvature` in `TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Metric/RankTwo.lean`, with the same convention `ω(X) = ⟪e₁, ∇_X e₀⟫`. Naming it on the needs line beside the section would help an implementer.

## Earlier findings

- R01 (headline reconstruction absent from the acceptance file): repaired. `differentiated_reconstruction` (line 149) is stated with compactness, the smooth action and "an arbitrary word of smooth vector fields, with no commutation hypothesis"; the other headlines are stated as well, and the module docstring says "The pinned libraries provide carriers for all of them".
- C01 (single-orbit inversion is a library specialization): repaired. The docstring now reads "Sanity check for §0.2. Single-orbit inversion specializes the library Fourier theorem", and §0.2 says "uniform inversion is a library sanity check".
- N01 (TeX in the README): repaired; the mathematics is in Unicode and code spans.
- N02 (three missing docstrings): repaired; `isMode_project`, `project_of_isMode` and `project_project` carry docstrings.

## Filed text

Filed text: none found.

## Verified sound

Notation: `χₖ(θ) = exp(ikθ)`; flat test on `ℝ² × S¹` with `X = cosθ ∂x + sinθ ∂y`, `V = ∂θ`; round test with `b = a·x`, `z = a·(v − iw)`, `w = x × v`, total mass `4π`.

| Statement | Instances tried | Left side | Right side | Result | Change |
| --- | --- | --- | --- | --- | --- |
| Conventions: brackets | Flat frame | `[X,V] = sinθ ∂x − cosθ ∂y`; `[V,H] = cosθ ∂x + sinθ ∂y`; `[X,H] = 0` | `H = −(Jv)ʰ`; `X`; `−KV` with `K = 0` | Agree; PSU Lemma 3.5.5 | None |
| 0.1 projections | `u = χ₋₂` on the translation circle; fixed point | `P₋₂u = u`, `P₂u = 0`; `Pₖu(p) = u(p)·δₖ₀` | Mode −2; zero off `k = 0` | Agree | None |
| 0.1 product shift | `f = χ₁`, `u = χ₋₂`, `j = −1` | `P₋₁(fu) = χ₋₁` | `f·P₋₂u = χ₋₁` | Agree | None |
| 0.2 tail, `uniform_reconstruction` | `u = 1 + 2χ₋₂`, `N = 1`; constant; empty `Y` | Tail `2`; `0`; `0` | `2·8/1 = 16`; `0`; supremum over empty set `0` | Bound holds; `Σ_{k>N} k⁻² < 1/N` | None |
| 0.3 `differentiated_reconstruction` | `u = χ₋₂ + χ₃`, `W = V²`; trivial action | Sum `−4χ₋₂ − 9χ₃`, norms `13`; `P₀ = id` | `V²u`; `Wu` | Agree; coefficient of `t ↦ W_yF(t,y)` argument checked | None |
| 0.3 mode iff eigenfunction | `u = a(x)χ₂` | `Vu = 2iu` | `u∘ρₜ = exp(2it)u` | Both directions | None |
| 0.4 circle weights | `U(exp(it))χₙ = exp(int)χₙ` | `∫ conj(zᵏ)·U(z)χₙ = δₖₙχₙ` | `Pₖχₙ = δₖₙχₙ`; kernel `dim σ·conj χ_σ` at the pin | Signs agree | None |
| 1.1 `mode_calculus` | Algebra; round `z`, `k = 1` | `[D,R] = −(i/2)qV`; `[V,R] = iR`; `(DR − RD)z = 0 − R(−b) = z/2` | `(k/2)q·u = z/2` | Agree | None |
| 1.1 Jacobi consistency | `[V,[X,H]] + [X,[H,V]] + [H,[V,X]]` | `−(Vq)V + 0 + 0` | `0` | `Vq = 0` consistent with invariance | None |
| 1.2 `formal_adjoints` | Linear expansion | `⟨Ru,w⟩ = ½(−⟨u,Xw⟩ − i⟨u,Hw⟩)` | `−⟨u,Dw⟩ = −½(⟨u,Xw⟩ + i⟨u,Hw⟩)` | Agree | None |
| 1.2 `curvature_identity` | Round `z` and `conj z`; flat `χₖ` | `‖Dz‖² − ‖Rz‖² = 4π/3`; `−4π/3`; `0 − 0` | `(1/2)·8π/3`; `(−1/2)·8π/3`; `K = 0` | Both signs agree | None |
| 1.2 projection shift | Conjugation by the flow | `ρₜ*R = exp(it)·Rρₜ*` | `R Pₖ = Pₖ₊₁R` | Holds with or without the measure | None |
| 1.3 `shifted_reconstruction` | `W = R`, `s = 1`, `N = 2`; `N = 1`; empty word | `|k| > 2 ⇒ |k+1| ≥ 2`; excluded; `s = 0` | Denominator `N − |s| = 1`; `|s| < N` false; reduces to 0.2 | Reindexing and boundary correct | None |
| 2.1 transition rule | `k = 1`, `α = π/2` | `a₁′ = i·a₁`, `exp(iθ′) = −i·exp(iθ)` | Product unchanged | Agree | None |
| 2.2 connection form | Conformal `g = w⁻²(dx² + dy²)` | `ω = (w_y/w)dx − (w_x/w)dy`; `K = wΔw − |∇w|²` | Lifts `w∂x − w_yV`, `w∂y + w_xV`; `K = 1` for `w = (1+r²)/2` | Agree | None |
| 2.2 frame change | `e₁′ = cosα e₁ + sinα e₂` | `∇e₁′ = (ω + dα)e₂′`; `θ̇′ = −ω − dα` | `ω′ = ω + dα`; `−ω′` | Lift frame independent | None |
| 2.3 volume and Lie derivatives | Frame evaluation | `ν(X,H,V) = dA(v,−Jv)/(2π) = −1/(2π)`; `ℒ_Xν(X,H,V) = −ν(X,−KV,V) − ν(X,H,H)` | `−1/(2π)`; `0` (same for `H`, `V`) | Agree; PSU Lemma 3.5.11 orientation | None |
| 2.4 `surface_realization` | Orientation reversal `J ↦ −J`; composition with `curvature_identity` | `V ↦ −V`, `H ↦ −H`, `[X,H] = −K·V` preserved | Scratch statement elaborates (below) | Interface fits; sign independent of `J` | None |
| 3.1 measure | Constant `1` | `μ(SS²) = 4π` | Haar scaled to `4π` | Agree | None |
| 3.2 columns | `B_X = E₂₁ − E₁₂`, `B_V = E₃₂ − E₂₃` | `[B_X,B_V] = E₁₃ − E₃₁`, so `HA = (−w,0,x)` | README `(−w, 0, x)` | Agree | None |
| 3.2 sign witness | `b`, `z` | `Vz = iz`, `Rb = z/2`, `Rz = (−b + b)/2 = 0`, `Dz = −b`, `‖Dz‖² = 4π|a|²/3` | `‖z‖²/2 = 4π|a|²/3` | Agree | None |
| 4.1 `tensor_dictionary` | `m = 0`; `m = 2` with `g`, `v₁² − v₂²`; odd mode at even rank | Constant: mode `0`; `1`; `cos 2θ`; `χ₁` | Band `{0}`; `{−2,0,2}`; excluded by parity | Both directions; orientation-free | None |
| 4.1 `traceFree_iff_extreme` | `m = 0, 1`; `g`; `v₁² − v₂²` | Vacuous trace condition; trace `2`; trace `0` | Modes `0`, `±1` only; mode `0 ≠ ±2` present; modes `±2` | Both sides agree in each case | None |
| 4.2 `symmetricDerivative_spray` | `m = 0`; `p = x dx` | `q = dc`; `dˢp = dx²` | Spray derivative of `c∘π` is `dc(v)`; `v₁²` | Agree; PSU Lemma 6.3.2 | None |
| 4.2 `potential_integral` | `γ(t) = (t,0)`, `p = x dx`, `[0,1]`; reversal | `∫ = 1`; `1` | `p(γ̂(1)) − p(γ̂(0)) = 1`; endpoints swapped, velocities negated: `1` | Agree | None |
| 4.3 `fibreHilbert_modes` | `1`, `cosθ`, `χ₁` | `0`, `sinθ`, `ℋ²χ₁ = −χ₁` | `(−I + P₀)` values `0`, real, `−χ₁` | Agree | None |
| 4.3 `hilbert_commutator` | Modes `k = 0, 1, −1, 2` | `Hu`; `iDu`; `−iRu`; `0` | `Hu + 0`; `P₀(Hu) = iDu`; `−iRu`; `0` | Agree with PSU Prop. 6.2.2; trivial action gives `0 = 0` | None |
| Worked Hessian example | `b`; `b²` | `R²b = R(z/2) = 0`; `R²(b²) = R(bz) = z²/2` | Pure-trace Hessian `0`; `½(P(v,v) − iP(v,Jv))` | Agree | None |
| C01 description | Lean file at this head | 6 proved, 14 with `sorry` | Description: six proved results only | Out of date | C01 |

- Source locators: 7 citation groups of PSU (§3.5 with Lemma 3.5.5 and 3.5.11, pp. 77–81; §6.1 with Lemmas 6.1.3, 6.1.5 and (6.1.6), pp. 146–150; Def. 6.2.1 and Prop. 6.2.2, p. 154; Lemma 6.3.2, Props 6.3.5, 6.3.8, pp. 155–159; Lemma 6.4.2, Prop. 6.4.4, pp. 163–164; Lemma 6.5.1, p. 167) and the 2 reading notes, all read at the locator; the 15 sampled targets are covered.
- Library declarations opened at the pin: 34 named on needs lines or in the supplier contracts (among them `TauCeti.Manifold.geodesicSpray`, `Geodesic/Spray.lean`; `HasSectionalCurvatureAt`, `Curvature/Sectional/Basic.lean`; `IsGeodesicCurveOn`, `Geodesic/Basic.lean`; `locallyConvexIsotypicProjector_apply_eq_integral`, `IsotypicProjector/Banach.lean`; `sphereUnitTangentHomeomorphSpecialOrthogonalGroup`, `Stiefel/UnitTangent.lean`; Mathlib `leviCivitaConnection`, `IsSmoothEmbedding`); all exist and match their use.
- Elaboration: `Suggested.lean` elaborates with 14 `sorry` warnings and nothing else; no `set_option`, no sorried data, no roadmap import. The 37 elaborated signatures were compared with the README: every theorem keeps its compactness, manifold and measure binders.
- Padding probe: none of the 14 targets closes by `rfl`, `simp` with the definitions unfolded, `infer_instance` or `trivial`.
- Automatic checks: all passed at this head; `depcheck: 169 roadmaps, 1167 edges, 0 problem(s)`; `sections: 0 finding(s) against 63fe076720ae`. No change outside the folder; `metadata.toml` has `core = true` with topic `math.DG`.
- Downstream use: Guillemin–Kazhdan identity on a closed oriented surface, 6 clauses: unit tangent bundle with rotation → §2.1 and the embedding hypotheses of `surface_realization`; `X` → RiemannianManifoldsWithConvexBoundary §5.1 and `TauCeti.Manifold.geodesicSpray`; brackets with `K` → §2.2, RiemannianGeometry §1.1, RiemannianGeometry/Surfaces §3.2; measure → §2.3; adjoints → §1.2; identity → `curvature_identity`. The scratch statement obtains `X H V μ` from `surface_realization` and closes with `curvature_identity μ hsys hmeas hu hk`; it elaborates with no extra hypothesis.
- Downstream use: differentiated reconstruction, 4 clauses: projections → §0.1; uniform inversion → §0.2 and pinned Fourier decay; derivatives under the integral → §0.3 and `ContDiffOn.parametric_integral`; shifted tails → §§1.2–1.3. Tensor correspondence and endpoint formula, 4 clauses: symmetric forms → pinned `ContinuousMultilinearMap`; mode band → §4.1; symmetrized derivative → §4.2 and Mathlib `leviCivitaConnection`; geodesics → `TauCeti.Manifold.IsGeodesicCurveOn`.
- Filed text: none found.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.4 | SpecialFunctionsGroupModels §3.3 | Yes | Yes | `weightSpace U κ j = {v : U(κ u)v = uʲv}`; here `κ` is the identity. |
| 2.2 | RiemannianGeometry §1.1 | Yes | Yes | Curvature and sectional curvature carriers and conventions. |
| 2.2 | RiemannianGeometry/Surfaces §3.2 | Yes | Yes | `∇e₁ = ω ⊗ e₂`, `dω = −K dA`; only the local identity is used. |
| 2.2 | RiemannianManifoldsWithConvexBoundary §5.1 | Yes | Yes | Sphere bundle, generator of the geodesic flow, identification with the spray; boundaryless part. |
| 2.3 | DifferentialGeometry §1.4 | Yes | Yes | Lie derivative of forms and Cartan's formula. |
| 2.3 | DifferentialGeometry §5.3 | Yes | Yes | Boundaryless Stokes, `TauCeti.integralTopForm_mextDeriv_eq_zero`. |
| 2.3 | DifferentialGeometry §12.4 | Yes | Yes | Volume form, density and `TauCeti.riemannianVolume`. |

Overlap check: read RiemannianManifoldsWithConvexBoundary (main and its two open revisions), RiemannianGeometry/Surfaces (main), SemiRiemannianFoundations (main), HyperkahlerAndQuaternionKahlerGeometryDictionary (open) and RiemannianGeometry (open revision); the sphere bundle and geodesic generator belong to RiemannianManifoldsWithConvexBoundary §5.1 and are cited; that roadmap leaves Pestov identities and the X-ray transform to later roadmaps and states no vertical frame, Fourier calculus or Hilbert transform; nothing else shared. Searches by object (Guillemin–Kazhdan, fibre Hilbert transform, vertical Fourier, tensor tomography, the frame `X⊥`, Liouville measure, unit tangent bundle) over main and the open heads found no second owner; the pinned libraries contain none of the targets.

Source independence: 13 passages compared with 1 source (PSU), none shared; largest share PSU, 9 of 10 locators; contents compared with PSU Chapters 3 and 6: independent (the abstract circle and operator layers precede the surface here, the round model is separate, and the Hilbert transform follows the tensors, while PSU runs frame, Fourier modes, Hilbert transform, tensors, X-ray transform, energy identity). The Guillemin–Kazhdan article could not be read.

Research link: PSU (2023) uses the tensor dictionary of §6.3 for tensor tomography (§6.4, Chapter 10), the commutator of §6.2 for Fredholm inversion (§9.4) and the identity of Lemma 6.5.1 for frequency-localized estimates; Guillemin–Kazhdan (1980) introduced the operators. Read in PSU.

Scope: mainstream mathematics — differential geometry and analysis; the targets are stated in Paternain–Salo–Uhlmann, Cambridge University Press, 2023 (publication notice read in the text) and go back to Guillemin–Kazhdan, Topology 19 (1980), 301–312 (venue read in PSU's bibliography). The pull request's author is a coauthor of the published monograph.

## Not verifiable

- Guillemin–Kazhdan, Topology 19 (1980): the article resolves only to a paywalled page; it is cited as a historical reference with no locator, and every identity used was checked in PSU.
- The private Lean development named under Motivation in the README: no public copy; no comparison with `Suggested.lean` was possible.

## Source issues

- **Misprint** in PSU at Lemma 6.3.2, proof, printed p. 156: the source says the final derivative equals `X` applied to `ℓ_m p`; it should be `X ℓ_{m−1} p`, since `p` has rank `m − 1`; affects the proof.
- **Misprint** in PSU at Proposition 6.4.4, proof of (b) ⇒ (a), printed p. 164: the source says `h = dˢ ℓ_{m−1}(−u)` with `p := ℓ_{m−1}(−u)`; it should be the inverse `ℓ_{m−1}⁻¹(−u)` in both places; affects the proof.

## For the human reviewers

- `TauCetiRoadmap/GuilleminKazhdan/README.md`, line 316, credits a private Lean development as motivation and says no private files are included. It has no public copy, so reuse in `Suggested.lean` and its licence could not be checked.
