# Review of HigherTeichmullerTheoryDictionary (pull request #6376 at 503f28b)

**Verdict:** accepted

**Summary.** A second full pass at the same head found no statement of the README or of `Suggested.lean` that is false, vacuous, overclaimed or without an owner: the Checks recomputed agree with the definitions, the sampled locators hold at the text, and every supplier section cited states what is used, the new AutomorphicBundles §0.11 included. There are two small corrections (one sentence of the description, and hypotheses that one Lean statement carries without using), two format notes and one question about flow spaces; none blocks. Nothing is left for a human to decide beyond the final approval.

## C01 — The description says the diff has no path outside the roadmap folder, but it adds §0.11 to `TauCetiRoadmap/AutomorphicBundles/README.md`

The last clause of the description's validation paragraph says that the diff touches zero paths outside the roadmap folder; read alone, it tells a reader that no other roadmap changes. The head adds 52 lines to `TauCetiRoadmap/AutomorphicBundles/README.md` (the new §0.11, between §0.10 and the Examples of Layer 0), which the paragraph on supplier additions two paragraphs earlier does announce. Smallest change: "outside the roadmap folder the diff changes only `TauCetiRoadmap/AutomorphicBundles/README.md`, where it adds §0.11".

## C02 — `isIntegralKAnosov_iff_of_generators` carries six hypotheses that its statement does not need

The theorem assumes `[IsDomain R]`, `[IsDiscreteValuationRing R]`, `[IsFractionRing R K]`, a uniformiser `ϖ₀`, `hϖ₀` and `hϖ` (`Suggested.lean`, lines 221–226), and its own docstring and the generating-sets item of 4.1 (README line 691) say that the proof compares word lengths only and holds for any `R`, `K` and `ϖ`. An implementer who proves it will meet unused-variable warnings, and a consumer over a ring that is not a discrete valuation ring cannot apply it although it is true there. This is the author's stated choice, so it is offered, not required: the statement would be stronger with only `(R) [CommRing R] [Field K] [Algebra R K] (ϖ : Kˣ)`, as `IsIntegralKAnosov` itself is declared; `isIntegralKAnosov_conj_iff`, which needs the setting, keeps its hypotheses.

## N01 — In 3.2, `gap_k(g) = ν_k(g)·log q` uses `gap_k` over `F`, which 3.2 defines over `ℝ` and `ℂ` only

The identity (README line 555) is true with the non-archimedean singular values `σ_i = q^{−a_{i−1}}` that Conventions define (line 100): `log(σ_k/σ_{k+1}) = (a_k − a_{k−1})·log q`. A clause "with the non-archimedean singular values of Conventions" would say which `gap_k` is meant.

## N02 — The module docstring could say where the Lie-group carriers of the 4.1 comparison are planned

The docstring says Tau Ceti has no Cartan involution datum, Iwasawa datum or `KAK` decomposition of a Lie group. LieGroups declares `CartanInvolution`, `IwasawaData` and `kakDecomposition` in `TauCetiRoadmap/RepresentationTheory/LieGroups/Suggested.lean`, which this file cannot import; one clause saying so would point the reader to the planned carrier.

## Questions for the author

- 3.3 asks of a flow space a properly discontinuous, cocompact, isometric action of `Γ`, but not that the orbit maps `Γ → Γ̂` be quasi-isometries. GW12, Theorem 2.9(iii), p. 13, lists that property, and GGKW17, §2.1.3(2), p. 12, derives it "in particular", which the Milnor–Švarc argument gives for geodesic spaces; the spaces of 3.3 need not be geodesic (the two-sheeted `ℝ × {±}` is not). Do the clauses of 3.3 imply it? For `Γ = ℤ` they do (two flow orbits, each a quasi-isometrically embedded line on which `ℤ` translates). I could neither prove it in general nor build a counterexample. If it does not follow, 4.3's sentence that the flow spaces of 3.3 have the properties GGKW17 works with would need the orbit-map clause added to 3.3.

## Verified sound

| statement | instances tried | values computed, README side | values computed, other side | result | change |
|---|---|---|---|---|---|
| 1.2 cone description, headline 1 | `Ω = ∅`; `V = 0`; punctured disc | `∅ = ℙ(⊥)`, closure salient; `V = 0`: no nonzero form, `∅` not convex | Lean has `[Nontrivial V]`; disc: segment `(−½,0)`–`(½,0)` hits centre, closure convex | agrees both directions | none |
| 1.2 chart independence | `Ω ⊆ A_f ∩ A_g` | `A_f`-segment lies in `Ω ⊆ A_g`, so misses `ℙ(ker g)` | it is the arc avoiding `ℙ(ker g)`, the `A_g`-segment | agrees | none |
| 2.2 supporting hyperplanes | `Δ` at `[e₀]`, open edge; stadium `(1,1)` | forms `b x₁ + c x₂`, `b, c ≥ 0`; edge: only `x₂` | `φ(e₀) = a = 0`, constant sign on orthant; edge: `as + bt = 0` forces `a = b = 0`; tangent `y = 1` | agrees | none |
| 2.3 faces exposed, headline 2 | exposed face by `l`; `dim V = 1` | `φ = l − l(ξ̃)f ≠ 0`, `φ(ξ̃) = 0`, `φ ≤ 0` on image | zero at interior point forces `φ = 0`; `dim 1`: frontier empty, vacuous | agrees; `ξ ∈ face K ξ` | none |
| 2.3 no boundary segments | stadium; `dim V = 1` | junction: face `[(−1,1),(1,1)]`, not extremal, extreme | `segment a b ⊆ ∅` never holds, both sides true | agrees | none |
| 2.4 divisibility | `Γ_λ` on `Δ`; `diag(λ,1,1)` | translations `log λ·(2n₁+n₂, n₁+2n₂)`, index 3 | `det[[2,1],[1,2]] = 3`; `log(x₂/x₁)` invariant, unbounded | agrees | none |
| 2.4 discrete ⇒ properly discontinuous | route, case `c = 0` | `gh = c·1`, `c = lim 1/‖g_n⁻¹‖ ∈ [0,1]` | `‖g_n⁻¹‖ ≥ 1/‖g_n‖ = 1`; `t > 0`: `hỹ = c x̃/t = 0` | route closes | none |
| 3.1 transversality | `SL₃`, `Θ = {α₁}` | `P_Θ` = line stabiliser, `P_Θ⁻` = stabiliser of `span(e₂,e₃)` | transpose of first column `(∗,0,0)` is first row; RealSemisimpleLieGroups: `Π′` = roots in the Levi | agrees, `P_Θ = Q_{Π∖Θ}` | none |
| 3.2 gaps | `u_n`; `diag(e²,1,e⁻²)`; `k = 0`, `k ≥ d` | `σ₁ = (\|n\|+√(n²+4))/2`; `μ(g⁻¹) = (2,0,−2)` | `σ₁σ₂ = 1`, `σ₁²+σ₂² = 2+n²`; `−w₀(2,0,−2) = (2,0,−2)`; junk `log 1`, `log 0 = 0` | agrees | N01 |
| 3.2 realification | `GL_d(ℂ) → GL_{2d}(ℝ)` | complex `gap_k` = real `gap_{2k}` | real values `s_{2k} = σ_k`, `s_{2k+1} = σ_{k+1}`; odd gaps `log 1` | agrees | none |
| 3.3 flow space | `ℤ`, `ℝ × {±}` | `ι̂φ_t(s,+) = (s+t,−)` | `φ_{−t}(s,−) = (s+t,−)`; `(s,−)`: `γ_n ≈ −t_n → −∞ = τ⁺` | agrees; orbit maps: question | none |
| 4.1 generators, headline 3 | `S`, `S′` finite; `ι` empty | `c′ = c/max(m,1)`, same `C` | `\|γ\|_{S′} ≤ m\|γ\|_S`; trivial `Γ`: both hold | agrees | C02 |
| 4.1 conjugation, headline 3 | `ℝ`: bound; `F`: `g = diag(ϖ,ϖ⁻¹)`, `h = [[1,ϖ⁻¹],[0,1]]` | gap moves `≤ 2 log κ`; `ν₁ = 4` | `hgh⁻¹ = [[ϖ, ϖ⁻²−1],[0,ϖ⁻¹]]`, least valuation `−2`, det `1`: `(−2,2)` | agrees | none |
| 4.2 boundary maps | `ℤ`, `diag(2,1/2)` | `y ↦ y/4`, `ℝe₁` attracts | `(1,y) ↦ (2,y/2)`; `ρ(−1)` attracts `ℝe₂`; pair distinct | agrees with GGKW17 Def. 2.31 | none |
| 4.3 flow form | same `ρ`, sheet `+` | norm `4^s`, backward flow factor `4^{−t}` | derivative `1/4` at `ℝe₁`, equivariance `‖e‖_{s+1} = 4‖e‖_s` | agrees with GW12 Def. 2.10 sign | none |
| 4.4 locus | `Hom(ℤ, SL₂(ℝ))` | `\|tr\| > 2` | hyperbolic `σ₁ ≥ \|λ\|^{\|n\|}`; parabolic `2 log\|n\|`; elliptic bounded | agrees, open not closed | none |
| 5.1 limit set | `z ↦ 2z`; `z ↦ z+1` | `(2ⁿi\|2ᵐi)_i = min(n,m) log 2`; `cosh d = 1+n²/2` | `½(n+m−\|n−m\|) log 2`; `½(n+m−(n+m)) = 0` | agrees | none |
| 5.2 plane | `z ↦ (1/Im z)[[\|z\|²,Re z],[Re z,1]]` | `g·i ↦ ggᵀ`, factor `√2` | entries `(a²+b², ac+bd, c²+d²)`; `‖diag(s,−s)‖_F = √2 s` | agrees | none |
| 5.3 full orbital limit set | boost on `B`; `Γ_2` on `Δ` | two isotropic points; `∂Δ`; `[1:3:0]` missed | components `(x₀±x₁)/2 ≠ 0`; orbit ratios are powers of `2` | agrees with DGK24 Ex. 4.1 | none |
| 5.4 convex cocompact | parabolic in `PO(2,1)` | core `B ∩ {p} = ∅`, not convex cocompact | DGK24 Cor. 4.10 with `C = ∅` would conclude it is | README adds nonempty; source gap | none |
| 6.1 isotropy datum | `SL₂(ℝ)`; `f = g diag(t,t⁻¹) g⁻¹` | weights `±2`; `df(1) = [[1,−2],[0,−1]]` | rotation by `θ` rotates symmetric traceless by `2θ`; product recomputed | agrees | none |
| 6.2, Conventions sign | `SL₂`, `λ = diag(z,z⁻¹)`, `s = diag(1,−1)` | `P(λ)` upper, `P_s` lower | entry `(1,2)` scaled by `z²`, by `e^{2t}`; `e^{ts} = λ(e^{−t/c})` | agrees with RealSemisimpleLieGroups §4.4 | none |
| 7.2 degrees | `GL_n`, two `λ`; `O(2)` | `deg F`; `−deg(W/F)`; `P(id) = SO(2)` | `B(λ,μ) = Σ_{i≤r} μ_i`, `−Σ_{i>r} μ_i`; `λ(z)rλ(z)⁻¹ = λ(z²)r` | agrees | none |
| 7.2 `χ_λ` exists | reflection identity | `2B(λ,β^∨) = ⟨β,λ⟩B(β^∨,β^∨)` | `B(s_βλ, −β^∨) = B(λ,β^∨)` expanded | agrees | none |
| 8.1, headline 4 | `GL_n` adjoint; vortices; rescaled form | Abel sum; `deg M ≤ α`; same for all `a, b` | recomputed; only `n ≥ 0` test; `a(D − μΣa_i) ≤ 0` after `deg W = μn` | agrees with GGM09 Def. 2.9 sign (`s = diag(−1_r, 0)`) | none |
| 8.1 real cocharacters | `O(2)`, `V = 0` | `U = {0}`, `ℝ∖{0}` | `P(λ) ∩ N_H(T)` = stabiliser of `λ`; linear `≤ 0` on open `U`, zero at a point, vanishes | agrees | none |
| 9.1 | `SL₂(ℝ)` pairs | `(M,0)` polystable; uniformising pair stable | `n > 0` needs `γ = 0`; `n < 0`: `n(g−1) < 0` | agrees | none |
| 9.2 | `GL₁` adjoint | stable iff `deg M = α` | weight `0`, all `n` test, `n deg M ≤ nα` both signs | agrees | none |
| AutomorphicBundles §0.11 | inverse formula; non-example | `[[t,g′],v] ↦ [t,ρ′(g′)v]` | well defined on `(tg,g′) ∼ (t,f(g)g′)` and on `G′`; `g′⁻¹` gives `[t,4g′⁻¹v]` | agrees with §0.4's `(t,v) ∼ (tg,ρ(g)⁻¹v)` | none |
| Scope: Hilbert metric | `d_Ω` against cone distance | `d_Ω = ½ log` cross-ratio | ProbabilisticAndMetricNumberTheoryPartII §3.3: `log(β/α)` | half, as stated | none |
| description | validation paragraph | "0 path(s)" outside the folder | 52 lines added to AutomorphicBundles | C01 | C01 |

- Source locators checked against the text: 92, in 11 sources (DGK24 15, BV25 11, GGKW17 19, GW12 12, BPS19 8, Tso26 2, KLP17 2, Kha26 1, GGM09 12, BCGGO24 8, Lan14 2), covering the 15 seeded targets. Not opened this round: Lab06, SS26, GLW26, LWW26, KLM24, LR24, GWZ20, S16, Yu23 (one locator each, outside the sample).
- README Checks recomputed: about 50; adversarial rows above: 31.
- `Suggested.lean` elaborates with `sorry` as the only warning (8 theorems, 12 definitions with real bodies, no `set_option`). `#check @name` on all 20 declarations in one file: every elaborated type carries the binders of its README statement; nothing changed.
- One-tactic probe on a copy (`simp`, `rfl`, `infer_instance`, `tauto`): none of the 8 theorems closes.
- Library declarations opened at the pins: `Projectivization.normalizedRep` and `linearProjectionDomain` (`TauCeti/LinearAlgebra/Projectivization/Basic.lean`), `LinearMap.singularValues`, `Group.Generators.wordLength`, `TauCeti.diagGL`, `TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow`, `TauCeti.Cocharacter.parabolic`, `levi`, the `BialgHom.*_powCocharacter` lemmas, `TauCeti.instIsCATZeroSpace`, `Subgroup.limitSet`, `contractedProductScheme`, `pushforwardTorsor`, both `eulerDegree`; 26 further names resolved by search. No library declaration states a target of this roadmap (the library's Anosov material is hyperbolic dynamics).
- Cross-roadmap citations resolved: 51 sections in 16 roadmaps (table below).
- Dependency check: `depcheck: 28 roadmaps, 118 edges, 0 problem(s)`. The diff outside the folder is the AutomorphicBundles addition only.
- Earlier remarks (same head, so none repaired): the 3.2 sentence is kept as N01; the description sentence as C01; the docstring note as N02. The remark on AutomorphicBundles' own supplier table and consumer list concerns that folder's lists and is left to its review. The earlier question on `Z_V` for disconnected `H` is settled by the sources: GGM09, §2.7, and BCGGO24, Definition 6.1, take the kernel in the centre of the Lie algebra, with no invariance under components.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 2.4, 3.3, 4.1, 4.2, 5.1, 5.2, 5.4 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.1, 2.2, 3.1, 3.2, 3.3, 4.1, 4.3 | yes, at its open head | yes | §2.1 separates cocompact (`G·K = X`) from quotient-cocompact, as 2.4 and 5.4 use them; its summary hands Anosov representations here |
| Conventions, 3.1 | RealSemisimpleLieGroups Conventions, §§3.3, 4.2, 4.3, 4.4 | yes | yes | `Π′` lists the simple roots in the Levi, `Q_∅` minimal; `L = Q ∩ Θ(Q)`; `G/Q` compact; `G = M·G⁰` |
| Conventions, 6.2 | RealSemisimpleLieGroups §4.4 | yes | yes | `P_s` is `dynamicalParabolic (−s)` |
| 3.2 | RealSemisimpleLieGroups §5.5 | yes | yes | `d_𝔞`, `d_𝔞(y,x) = −w₀ d_𝔞(x,y)`, norm is `d` |
| 6.1 | RealSemisimpleLieGroups §5.4 | yes | yes | conjugacy of maximal compact subgroups; the `ℂˣ` negative control |
| Conventions, 3.1, 3.2 | LieGroups Layer 9 (§§9.2, 9.4, 9.5) | yes | yes | `CartanInvolution`, `IwasawaData`, `kakDecomposition`; `KAK` of `GL_n(ℝ)` is the singular value decomposition |
| 6.1 | LieGroups §§7.6–7.7 | yes | yes | compact complexification and its algebraic realization |
| 4.4 | SurfaceGroupCharacterVarieties §4.2 | yes | yes | `pointwiseTopology` |
| 6.1 | SurfaceGroupCharacterVarieties §§5.1, 5.3 | yes | yes | `𝐆` connected reductive, `G^ℝ` open in `𝐆(ℝ)`; `K = G^ℝ ∩ O(N)`, `G^ℝ = K exp(𝔭)` |
| 2.2 | ConvexAnalysisAndDuality §1.1 | yes | yes | `exists_support_of_mem_frontier`, finite dimension |
| 5.2 | CATZeroSpaces §§3.1, 6.1, 6.3 | yes | yes | `IsGeodesicallyConvexSet`; `riemDist = ‖log(A^{−1/2}BA^{−1/2})‖_F` on complex positive definite matrices |
| Conventions, 7.1, 7.2 | SchemeAndStackFoundations §§1.1, 1.1a, 1.15, 1.16, 1.18 | yes | yes | `qcoh_fpqc_descent`, `IsTorsor`, `picEquiv`, `pushforwardTorsor`, stacks |
| Conventions, 7.1, 7.2 | SchemeAndStackFoundations Layer 3, §3.3 | yes | yes | curves; `vectorBundleDegree` |
| 9.1, 9.2 | SchemeAndStackFoundations §§1.18, 1.23, 3.7 | yes | yes | `IsCategoricalModuliSpace`, `IsCoarseModuliSpace`, `IsUniform`; Picard stacks |
| Conventions, 7.1, 7.2 | AutomorphicBundles §0.4 | yes | yes | flat affine `G`, fpqc torsor, finite locally free `V`; `associatedCoefficient_map`, `_baseChange`, `_tensor`; frame-torsor Check |
| 7.1, 7.2, 8.1 | AutomorphicBundles §0.11 | yes, added by this pull request | yes | change of structure group and exactness; end of Layer 0, next free id, no record line, derived from §0.4 and its needs |
| 6.2, 7.2 | ReductiveGroups §§6.1, 7.3 | yes | yes | reductive groups; parabolic subgroup schemes and Levi decompositions |
| 3.1, 4.3 | SmoothBundlesConnections B1.4 | yes | yes | homogeneous spaces |
| Scope | ProbabilisticAndMetricNumberTheoryPartII §3.3 | yes | yes | comparison only |
| Scope | FuchsianOrbifoldsPartII §§0.1, 0.2; CoarseGeometryOfGroupsDictionary §5.1; RealSemisimpleLieGroups §5.3 | yes | yes | comparisons |
| Scope | EndoscopicTransferAndUnitaryTraceComparison §§3.6, 3.7, 3.18a; AutomorphicSpectralTheory §6.22b; CountingBundlesAndHallAlgebrasOfCurves §7.3; TopologicalMirrorSymmetryForHitchinSystems §3.1 | yes | yes | comparisons; headings match the descriptions |

Downstream use: `ρ : Γ → GL_d(𝕜)` is `k`-Anosov (Tso26, Definition 2.3; the README's consumers LWW26, KLM24, LR24), 5 clauses: finite generating family → Mathlib `Group.Generators` with `[Finite ι]`; word length → Mathlib `Group.Generators.wordLength`; homomorphism → `Γ →* GL (Fin d) 𝕜`; `gap_k` → 3.2 `singularValueGap` on Mathlib `LinearMap.singularValues`; linear lower bound, `c > 0`, `C ≥ 0` → 4.1 `IsKAnosov`. In Lean: stated and elaborated.

Downstream use: an `L`-twisted `G^ℝ`-Higgs bundle is α-polystable (BCGGO24, Definition 6.1; README consumers GLW26, SS26), 9 clauses: curve → SchemeAndStackFoundations Layer 3; `L` → Tau Ceti `InvertibleSheaf`; `(𝐆, G^ℝ)` → SurfaceGroupCharacterVarieties §5.1; `(H, 𝔭^ℂ)` → 6.1; torsor → SchemeAndStackFoundations §1.15; `φ` → 7.1 with AutomorphicBundles §0.4; `P(λ)`, `L(λ)`, `V(λ)`, `V(λ)⁰` → 6.2 with Tau Ceti `TauCeti.Cocharacter.parabolic`, `levi`; reduction, subbundle and `deg(σ, λ)` → 7.2, 8.1 with AutomorphicBundles §0.11 and Tau Ceti `LineBundleClass.eulerDegree`; `α`, `⟨α, λ⟩` and the three conditions → Conventions, 8.1. In Lean: not statable, as the docstring says (AutomorphicBundles §0.4 has no Lean form; the pinned Tau Ceti has no vector bundle associated with a torsor).

Downstream use: `Ω ⊆ ℙ(V)` is divisible (BV25, Definition 3.12; DGK24, Example 1.13), 4 clauses: properly convex open `Ω` → 1.2 `IsProperlyConvex`; `Aut(Ω) ⊆ PGL(V)` → 1.1, 2.4 with Mathlib `Matrix.ProjGenLinGroup` and Tau Ceti's topology on it; properly discontinuous → Mathlib `ProperlyDiscontinuousSMul`; cocompact → CoarseGeometryOfGroupsDictionary §2.1. BV25's freeness is left out, as 2.4 says.

Overlap check: read CoarseGeometryOfGroupsDictionary (open), RealSemisimpleLieGroups, LieGroupsPartII, BallQuotientsAndComplexHyperbolicLattices and CATZeroSpaces. Limit sets: CoarseGeometryOfGroupsDictionary §5.1 owns those of convergence actions, a different object from 5.1 here, and its scope hands Anosov representations and convex cocompactness to this roadmap. Vector-valued distance: RealSemisimpleLieGroups §5.5, cited. `KAK`: LieGroups Layer 9, cited. No roadmap on main or at an open head states properly convex sets, Anosov representations, twisted pairs or α-stability.

Source independence: 92 locators and 8 further passages (3.3 against GGKW17 §2.1.3; 4.3 against GW12 Definition 2.10; 5.3–5.4 against DGK24 Definitions 1.1, 1.9–1.11; 2.2–2.4 against BV25 Definitions 3.5–3.12; 8.1 against GGM09 Definition 2.9 and BCGGO24 Definition 6.1; 9.1 against Lan14 §1; 5.1 against Kha26 §2.1; the `IsKAnosov` docstring against Tso26 Definition 2.3) compared with 11 sources, none shared beyond forced formulas; largest share GGKW17 and DGK24, 20 each of about 121 locators; contents compared with GGKW17 §§1–7: independent (Layer 3 takes its §§2.2, 2.3, 2.1.3 in another order and omits §2.4); sections 2.1–2.4 run in the order of BV25 §3.1's definitions, an order their dependencies force (hull, supporting hyperplane, face, extremal point), with scopes of their own.

Research link: Layers 3–4 and 6–9 state the notions in which Guichard–Labourie–Wienhard (2026) formulate Θ-positive representations and Bradlow–Collier–García-Prada–Gothen–Oliveira (2024) the Cayley correspondence; Layers 1–2 and 5 those of Blayac–Viaggi (2025) and Danciger–Guéritaud–Kassel on divisible and convex cocompact sets. Rests on the README's Downstream consumers and on BCGGO24 §§5–6, BV25 §3.1 and DGK24 §1, read.

## Not verifiable

- none

## Source issues

- **Gap** in DGK24 at Corollary 4.10, pp. 27–28 (DGK24 line 1467): the source says Γ acts cocompactly on some closed convex subset `C` of `Ω`; it should require `C` nonempty, since for a parabolic cyclic subgroup of `PO(2,1)` and `C = ∅` part (3) would make the action convex cocompact; affects a stated result.
- **Gap** in BCGGO24 at Definition 6.1, p. 39 (BCGGO24 line 1971): the source says the strict inequality of the stable clause holds for any `s` in `i𝔨^ℝ_ρ`, which contains `0`, where it reads `0 > 0`; it should range over nonzero `s`; affects a stated result.
- **Gap** in GGKW17 at §2.1.3, property (2), p. 12 (GGKW17 line 549): the source says orbit maps into the flow space are quasi-isometries as a consequence of a properly discontinuous cocompact isometric action on a proper metric space; it should assume a geodesic space or list the property, as GW12 Theorem 2.9(iii) does; affects nothing.

## For the human reviewers

- none
