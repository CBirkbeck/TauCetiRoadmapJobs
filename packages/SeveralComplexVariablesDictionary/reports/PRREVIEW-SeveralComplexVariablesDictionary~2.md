# Review of SeveralComplexVariablesDictionary (pull request #8696 at 1d61539)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason: §4.6 never says that its complex manifolds are Hausdorff, although Conventions 1 makes that hypothesis opt-in, and its factorization target is then false (the plane with a doubled origin), while the two supplier sections it rests on for resolutions and for Grauert's theorem both require Hausdorff spaces. Both remarks of the earlier review are repaired: Milnor's form of the fibration theorem is stated in `Suggested.lean` and elaborates, and the Shilov boundary of `D_{p,q}` is now identified in both directions. There is one small correction (the description's list of headline theorems) and no format note; one question for the author; nothing is left for a human to decide.

## R01 (P2) — The factorization of proper modifications of surfaces (§4.6) is false without a Hausdorff hypothesis, which §4.6 nowhere states

Conventions 1 (line 61) says that a statement which needs a manifold to be Hausdorff says so, and that the carrier imposes nothing. The factorization target of §4.6 (lines 1375–1380) takes "a proper holomorphic map of two-dimensional complex manifolds" `u : S → T` with compact exceptional locus and concludes that `u` is a composite of point blow-ups, "none when `u` is biholomorphic". An implementer who formalizes it as written, on Mathlib manifolds with no `T2Space`, is asked to prove a false statement, and the independence of `p_g` is routed through it.

The instance: let `T = ℂ²` and let `S` be two copies of `ℂ²` glued along `ℂ² ∖ {0}`, with `u` the evident map. `S` is a two-dimensional complex manifold in the sense of Conventions 1. Inverse images of compact sets under `u` are compact (the image of two compact sets), `u` is biholomorphic from the complement of the two origins onto `T ∖ {0}`, and `u` is locally biholomorphic at every point, so its exceptional locus is empty. But `u` is not injective, hence not biholomorphic, and it is not a composite of one or more point blow-ups, each of which fails to be locally biholomorphic along its exceptional curve. The last step of the route (line 1387, "a proper local biholomorphism that is injective on a dense open set, hence a biholomorphism") fails on the same `u`.

The same omission separates §4.6 from its suppliers. Its definition of a resolution (lines 1357–1359) asks only for "a proper holomorphic map `π : Ṽ → V` from a complex manifold", whereas ComplexComparisonPartII §C0.8, which §4.6 cites for the notion and for existence, requires the source to be Hausdorff and gives a Check showing why; and the finiteness target applies ComplexComparisonPartII §C1.10, which is stated for Hausdorff spaces only (its own Check has a compact non-Hausdorff space with infinite-dimensional `H¹(𝒪)`). So as written the finiteness route is not covered by the section it cites, and "proper" is not defined in this README at all.

The smallest change: say in §4.6 that the source `Ṽ` of a resolution has Hausdorff underlying space, as §C0.8 does; that `S` and `T` in the factorization are Hausdorff; and that proper means that inverse images of compact sets are compact, as in §§C0.8 and C1.10. The doubled-origin plane would serve as a negative-control Check for the factorization.

## C01 — The description's list of headline theorems omits Milnor's fibration theorem

The description's prose lists six headline theorems and, for Layer 4, names the conic structure, the independence and finite CW type of the Milnor fibre, and the geometric genus. At this head the README's Summary also has Milnor's form of the fibration theorem as a headline (lines 30–32) and `Suggested.lean` states it as `milnorFibration_sphere`; the list was written for the earlier head. A bullet such as "Milnor's fibration theorem in Milnor's form: for a holomorphic germ `f` at `0` of `ℂⁿ⁺¹` with `f(0) = 0`, `f/|f|` on a small sphere minus the zero set of `f` is a smooth locally trivial fibration over the circle" would bring it up to date.

## Questions for the author

- Layer 1 states Kashiwara's theorem "on every complex contact manifold" (§1.6, line 353), and Conventions 1 admits non-Hausdorff and non-paracompact manifolds, while §1.5 asks for a paracompact `Y` in its gluing bullet. Are existence and, in particular, uniqueness up to equivalence meant without any separation or paracompactness hypothesis? PS04 Theorem 6.1 and GS26 §3.6 work with the manifolds of the literature; I found no counterexample and no proof at that generality, so I raise it as a question only.

## Verified sound

Earlier findings at this head:

- Earlier R01 (Milnor's fibration theorem statable but absent): repaired. `milnorFibration_sphere` states Milnor's form on the unit sphere with a fibre manifold of dimension `2n` and a `TauCeti.MapFiber.Atlas` satisfying `IsContMDiff ∞`; §4.4 names it ("this is `milnorFibration_sphere`", line 1305); the module docstring moves it to "Stated here" and keeps the tube form and the isolated case as README targets. It elaborates.
- Earlier C01 (Shilov boundary of `D_{p,q}` shown in one direction): repaired. The last Check of §3.5 now reads "Conversely `S_{p,q,0}`, which is closed, is a closed boundary" (line 994) and concludes `∂A(D_{p,q}) = S_{p,q,0}`; recomputed below.

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §1.3 formal operators | `ξ∘ξ⁻¹`; `[∂_x, x]`; `x` on `Ṫ*ℂ` | higher Leibniz terms vanish, product `1`; `σ_0 = 1 = {ξ, x}`; `σ_0(x) = x`, invertible iff `x ≠ 0` | holds; PS04 (5.1), §5 read |
| §1.7 regular holonomic | `E/Ex`; `E/E(x∂−λ)`; `𝒪_X` | `x∂u = ∂xu − u = −u`; `x∂u = λu`; symbol `ξ₁` invertible, microlocalization `0` | holds; GS26 Definitions 3.2–3.3, Remark 3.4 read |
| §1.9 regular, simple, order | `E/Ex`; `∂_x u`; `E/Ex²` | `θ′u = u − u/2 = u/2`; `x∂²u = −2∂u`, `θ′∂u = (3/2)∂u`; symbol ideal `(x²)` not reduced | holds; DS07 Definition 4.1, Remark 4.2, (4.3)–(4.5) read |
| §2.1 complete fields | `Az`; `z²∂_z`; half-plane `∂_z` | flow `e^{tA}z`; `z/(1−tz)` blows up at `t = 1/z`; `z − is` leaves for `s > Im z` | holds |
| §2.2 density property | `ℂ`; bounded `D`; point base | complete fields `(az+b)∂_z`, dimension 2, `z²∂_z` outside; complete fields `0` by Liouville | holds; FK22 Definition 1.2, Kus24 Definition 3.1 read |
| §2.3 sprays | `z + v`; `exp(v)g`; zero bundle | fibre differential `id`; `id`; onto `T_yY` only if `dim Y = 0` | holds; FL11 Definition 5.1 read |
| §2.6 Oka submersion | `Y → pt`, both directions; `m = n = 0` | entire approximants restrict; retraction onto `K + B̄_r` gives a continuous `f` holomorphic near `K`; point case `f̃ = f` | holds; Kus24 §2 read |
| §2.7 basins | `f₁ = z − 1`, rest `id`; `z/(n+1)`; indiscrete pair | basin `{1} = f₁⁻¹({0})`, `f₁({0}) = {−1}`; `F_n = z/(n+1)!`, `G_n = 2z/(n+2)!`; everything | holds; BV24 §1 read |
| §3.1 Kobayashi | `Δ`; `ℂ`; `z²`; bidisc `(0,0),(1/2,1/3)`; two points | `artanh(1/2) = (log 3)/2 ≈ 0.549`; `ρ(0,1/R) → 0`; `artanh(1/4) = (log(5/3))/2 ≈ 0.255`; `max = (log 3)/2`; `∞` | holds; Dem20 §1.A, (1.4) read |
| §3.4 tube type | disc; sector in `ℝ²`; half-plane cone | Cayley image `ℝ + i(0,∞)`; angle `< π` is linearly a quadrant, tube `≅ Δ×Δ ≇ 𝔹²`; half-plane contains lines, excluded | holds; Kim25 Lemma 2.2, FKW24 Corollary 3.3.19 read |
| §3.5 Shilov, `D_{p,q}` | `W = U diag(σ) V*`; `ζ ∈ T^q`; peak function | `(U diag ζ V*)*(U diag ζ V*) = V diag(|ζ|²) V* = 1`; `|g(W)| ≤ max_{T^q} ≤ max_S`; `tr(Z*W) = q ⇒ W = Z` | holds; both inclusions |
| §3.6 complex tangent | `ρ = Re z₂ + |z₁|²`, `L = ∂₁ − 2z̄₁∂₂` | `Lρ = z̄₁ − z̄₁ = 0`; `[L, L̄] = 2(∂₂ − ∂_{2̄})`; `∂ρ([L,L̄]) = 1 = ρ_{1 1̄}` | sign `+`; SX25 (2.1) has `−` |
| §3.7 Kohn type, `k = 2` | `L = ∂_{z₁} + 2i z₁z̄₁² T`; `(Re z₁)T` | `[L, L̄] = −8i|z₁|²T`; `L + L̄ = ∂_{x₁} + 4y₁|z₁|²T`; bracket `−T`; `𝓗³ ∋ x₁T`, `𝓗⁴ ∋ T` | type `4`; module recursion needed |
| §4.2 link | cusp `(t³, −t²)`; `A₁`, `ε = 1`; `V = {0}` | `t⁶ − t⁶ = 0`, `r⁶ + r⁴ = ε²`; `|a|² = |b|² = 1/2`, `a·b = 0`; cone over `∅` is the vertex | holds; Sea19 Theorems 3.1, 3.2 read |
| §4.3 Milnor fibres | `x² + y² − 2xz²` at `(t², 0, t)`; `v² = u³` | `f = −t⁴`, gradient `(0, 0, −4t³)`; near `(0,0,z₀)` gradient `→ (−2z₀², 0, 0)`; order of `u` even, `p′(0) = 0` | holds; HL73 (1.1.4), (1.2.1), (1.3.3) read |
| §4.5 embedded type | `x` against `x²`; cusp against node | `x = Φ(x)²` with `Φ` onto a neighbourhood forces `Φ(x′) = −Φ(x)`, `x′ = x`; link components `1` against `2` | holds; FdBP24 Question 1.2 read |
| §4.6 geometric genus | smooth; `A₁`; `x³+y³+z³`; two blow-ups | `π = id`; `E² = −2`, `H¹ = 0`; conormal powers of degree `3k > 0`, `H¹ = 0`, `p_g = 1`; `−1 − 1 = −2` | Checks hold |
| §4.6 factorization | `S` = plane with doubled origin, `T = ℂ²` | hypotheses all hold, exceptional locus `∅`; `u` two-to-one over `0`, so not biholomorphic and no composite of blow-ups | false without Hausdorff: R01 |
| `isGreatest_kobayashiPseudodist` | constant disc; no chain; one-disc chain | `d(p,p) ≤ ρ(0,0) = 0`; `⨅ ∅ = ⊤`; `d(f a, f b) ≤ ρ(a,b)`; `δ ≤ Σ ofReal ρ = ofReal Σ ρ` | true |
| `kobayashiPseudodist_map_le` | charts with no compatibility | composition of `MDifferentiable` maps needs no `IsManifold`; chains push forward with the same length | true |
| `kobayashiPseudodist_polydisc` | `n = 0`; `n = 1` | one point, both sides `0` (empty `⨆`); `d_Δ = ρ` | true |
| `isClosedBoundary_shilovBoundary` | `K = ∅`; constants on two points | no closed boundary on `∅`; `{x} ∩ {y} = ∅` is none: both hypotheses used | true |
| `shilovBoundary_boundedDomainAlgebra_subset_frontier` | `n = 0` | `D = {0}`, frontier `∅`, Shilov boundary `{0}`: `1 ≤ n` used | true |
| `conicStructure` | `k = 0`; `N = 0` | both sides the whole ball; sphere empty, both sides `{0}` | true |
| `milnorFibre_diffeomorph` | `f` constant; `n = 0`, `zᵏ` | both fibres empty; `k` points each, model `Fin 0 → ℝ` | true |
| `milnorFibre_finiteCWType` | `f` constant; `zᵏ` | empty space; `k` points | true |
| `milnorFibration_sphere` | `f ≡ 0`; `n = 0`, `f = zᵏ`; `x² + y²` | open set `∅`, trivializations force `F = ∅`, a `0`-manifold; `k`-fold cover of the circle, `F` = `k` points; fibre an open annulus, dimension `2` | true; not vacuous, each base point needs a trivialization |
| Kashiwara (§1.6) | `Y = P*X` | identity chart; no carrier at the pins for algebroids or `Ê_X` | not statable; docstring says so |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ComplexManifolds §§7.3, 7.5 | yes | yes | line bundles; cotangent and canonical bundles |
| 1.1 | ComplexKahlerGeometry §4.1 | yes | yes | section sheaves |
| 1.1 | ComplexComparisonPartII §§C-1.3, C5.1 | yes | yes | |
| 1.1 | SpringerResolutionAndCharacteristicCycles §8.1 | yes | yes | |
| 1.2 | ComplexManifolds §7.5 | yes | yes | |
| 1.2 | WrappedFukayaCategoriesDictionary §10.3 | yes | yes | complex contact manifolds |
| 1.2 | ComplexKahlerGeometry §1.2 | yes | yes | |
| 1.2 | SchemeAndStackFoundations §5.4 | yes | yes | |
| 1.2 | ComplexComparisonPartII §C-1.3 | yes | yes | |
| 1.6 | WrappedFukayaCategoriesDictionary §10.3 | yes | yes | |
| 1.7 | ComplexComparisonPartII §C0.1 | yes | yes | |
| 1.7 | SpringerResolutionAndCharacteristicCycles §§8.1, 8.5, 9.4, 9.7 | yes | yes | |
| 2.1 | ComplexComparisonPartII §C-1.6 | yes (added here) | yes | fields on manifolds and reduced spaces |
| 2.1 | ComplexManifolds §1.1 | yes | yes | |
| 2.2 | ComplexComparisonPartII §C-1.6 | yes (added here) | yes | topology, submersions, vertical fields |
| 2.3 | ComplexManifolds §7.1 | yes | yes | |
| 2.5 | RealAnalyticGeometry §3.1 | yes | yes | |
| 2.6 | ComplexComparisonPartII §C-1.6 | yes (added here) | yes | |
| 2.6 | RealAnalyticGeometry §3.1 | yes | yes | |
| 3.2 | BallQuotientsAndComplexHyperbolicLattices §2.1 | yes | yes | Cartan's theorem |
| 3.3 | BallQuotientsAndComplexHyperbolicLattices §2.1 | yes | yes | |
| 3.6 | ComplexKahlerGeometry §1.3 | yes | yes | |
| 4.1 | ComplexKahlerGeometry §3.4 | yes | yes | |
| 4.1 | DonaldsonThomasTheoryDictionary §0.3 | at its open head | yes | local constancy on `Crit(f)_red` |
| 4.2 | ComplexKahlerGeometry §3.4 | yes | yes | |
| 4.2 | ComplexComparisonPartII §C-1.1 | yes | yes | |
| 4.2 | ContactGeometry §1.2 | yes | yes | under SymplecticGeometry |
| 4.3 | DonaldsonThomasTheoryDictionary §0.3 | at its open head | yes | Milnor fibre |
| 4.3 | AlgebraicTopology §7.1 | yes | yes | |
| 4.3 | AlgebraicTopologyPartII §§16.1a, 16.1e | yes | yes | embedded isotopy lemma, read |
| 4.3 | ComplexKahlerGeometry §3.4 | yes | yes | |
| 4.3 | RealAnalyticGeometry §1.0 | yes | yes | |
| 4.5 | ComplexKahlerGeometry §§1.2, 3.4 | yes | yes | |
| 4.6 | ComplexKahlerGeometry §3.4 | yes | yes | |
| 4.6 | ComplexComparisonPartII §§C-1.1, C0.1, C0.5, C1.9 | yes | yes | |
| 4.6 | ComplexComparisonPartII §C0.6 | yes | yes | components and normalization |
| 4.6 | ComplexComparisonPartII §C0.8 | yes (added here) | yes, for a Hausdorff source | §4.6 omits the hypothesis: R01 |
| 4.6 | ComplexComparisonPartII §C1.10 | yes (added here) | yes, for Hausdorff spaces | §4.6 omits the hypothesis: R01 |
| 4.6 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | |
| 4.6 | JetSchemesAndArcSpaces §7.4 | yes | yes | rational singularities, read |

- Source locators: about 55 checked against the text in 16 sources (GS26, PS04, DS07, KS12, FK22, Kus24, FL11, BV24, AAF16, Dem20, Kim25, FKW24, SX25, Sea19, PP16, HL73; also KLMM26 §2.2.1, FdBP24 Question 1.2, FT24 (67), SY25 Theorem 0.1, BM88 Lemma 6.3, CNPP06 Proposition 3.8); all support the statements as written.
- Library declarations opened at the pins: `TauCeti.MapFiber.Atlas` (`TauCeti/Topology/FiberBundle/MapFiber.lean`), `TauCeti.MapFiber.Atlas.IsContMDiff` and `IsContMDiff.contMDiff_proj` (`TauCeti/Geometry/Manifold/FiberBundle/MapFiber.lean`), Mathlib's `ChartedSpace (EuclideanSpace ℝ (Fin 1)) Circle` (`Mathlib/Geometry/Manifold/Instances/Sphere.lean`); no Kobayashi distance, complex Shilov boundary or Milnor fibration in either library.
- Cross-roadmap citations resolved: 40 rows above, on main, at this head for the three ComplexComparisonPartII additions, and at its open head for DonaldsonThomasTheoryDictionary.
- Automatic checks: all passed. Dependency check: `depcheck: 124 roadmaps, 563 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Elaboration of `Suggested.lean`: 9 warnings, all `sorry`. One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`): none of the 9 theorems closes. Elaborated signatures: no binder lost, each matches its README statement. No change outside the two folders of the pull request.
- Filed text: 29 sections compared (board issue 41464, with its rules and its "Builds on" list); departures: none. The passages changed since the earlier head (§3.5 last Check, §4.4) carry the filed Shilov and Milnor fibration units; the rows `corrected: F03` and `corrected: C07` stand.
- Duplication: curve selection for o-minimal structures (ShimuraVarieties §3.4e) gives continuous definable arcs, not the real analytic arcs §4.3 needs; no second owner.

Overlap check: read WrappedFukayaCategoriesDictionary, RealAnalyticGeometry, SteinFunctionAlgebras, SymplecticContactAndFloerTopologyDictionary, MixedHodgeModulesAndIrregularHodgeTheory; shared objects each have one owner, cited here: complex contact manifolds (WrappedFukayaCategoriesDictionary §10.3), Oka–Weil and semianalytic sets (RealAnalyticGeometry §§3.1, 1.0), Stein manifolds (SteinFunctionAlgebras §0.2), the Kashiwara–Malgrange filtration (MixedHodgeModulesAndIrregularHodgeTheory §4.2).

Downstream use: Kus24 Theorem 1.2, 5 clauses: Stein manifold → SteinFunctionAlgebras §0.2; density property → §2.2 with ComplexComparisonPartII §C-1.6; compact `O(Y)`-convex `K` → RealAnalyticGeometry §3.1; complement → Mathlib `TopologicalSpace.Opens`; Oka → §2.5.

Downstream use: BV24 Theorem 1.1, 4 clauses: automorphisms of `ℂᵏ` fixing `0` → §2.8; uniformly attracting → §2.8; basin → §§2.7–2.8; biholomorphic to `ℂᵏ` → Mathlib `Differentiable` both ways.

Downstream use: Kim25's theorem, 3 clauses: `D_{p,q}` → Checks of §§3.2 and 3.5; proper holomorphic map → Mathlib; Shilov boundary → §3.5, now with `∂A(D_{p,q}) = S_{p,q,0}`.

Source independence: 17 passages compared with 13 sources, none shared beyond what the mathematics forces (the longest runs are four or five words inside definitions, as in the lifting form of §2.6 against Kus24 §2); largest share GS26, 38 of about 180 locators; contents compared with GS26 §§3–4: independent (half-twists and algebroids come before quantized contact transformations, holonomic modules after them, as the *Needs:* lines of §§1.6–1.9 force).

Research link: the definitions are the vocabulary of the main theorems of Kusakabe 2024 (Theorem 1.2), Bera–Verma 2024 (Theorem 1.1), Gunningham–Safronov 2026, Kim 2025, Savale–Xiao 2025, Konno–Lin–Mukherjee–Muñoz-Echániz 2026 and Fernández de Bobadilla–Pełka 2024 (Question 1.2); rests on the README's Downstream consumers and on those sources read at their locators.

Scope: mainstream mathematics — field `math.CV`; headlines are classical (Kashiwara, Kobayashi, Shilov, Milnor) and stated in GS26 (Duke Math. J. 175, 2026), KLMM26 (Duke 175, 2026), Sea19 (Bull. AMS 56, 2019); consumers in Ann. of Math. 199–200 and Invent. Math. 238 (2024); venues from the filed DOIs, not publisher pages; no cited author matches the pull request's author.

## Not verifiable

- SKK73, BG77 and GR84 are recorded as paywalled and cited by locator alone; not opened.
- The venues of PS04, DS07, Sea19, FL11 and FK22 are as the README gives them; the arXiv texts do not print them.
- Whether `p_g` itself changes for a non-Hausdorff "resolution" was not settled: the examples I computed (two resolutions glued off the exceptional set) give the same `p_g`; R01 rests on the factorization instance and on the suppliers' hypotheses.

## Source issues

- **Misprint** in Dem20 at (1.1′), §1.A, printed p. 7: the source sums the Poincaré distances from index `1` although the chain starts with the disc `f₀`; it should sum from index `0`; affects nothing.
- **Misprint** in SX25 at (2.1), §2: the source writes the Levi form `∂∂̄ρ(U, V̄)` as `−∂ρ([U, V̄])`; with `[U, V] = UV − VU` it should be `+∂ρ([U, V̄])`, as `ρ = Re z₂ + |z₁|²` shows; affects nothing.
- **Misprint** in Sea19 at Theorem 4.2, printed p. 13: the source takes `B_ε` to be the open ball and then calls the fibres compact; it should be the closed ball; affects nothing.
- **Gap** in PP16 at Proposition 3.12: the source does not exclude an isomorphism (item 1 fails for the identity) nor ask for a compact exceptional locus; it should assume both; affects nothing.

## For the human reviewers

- none
