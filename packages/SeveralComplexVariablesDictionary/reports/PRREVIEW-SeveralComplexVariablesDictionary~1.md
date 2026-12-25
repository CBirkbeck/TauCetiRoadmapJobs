# Review of SeveralComplexVariablesDictionary (pull request #8696 at 9f9093e)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason. Milnor's fibration theorem (§4.4) is a headline of the Summary, and it can be stated at the pinned Mathlib and Tau Ceti. `Suggested.lean` leaves it out on a ground that does not hold: a statement of Milnor's form elaborates against the pins. Everything else I checked holds: the sampled locators, the Checks I recomputed, the eight Lean statements, the three ComplexComparisonPartII additions and every supplier citation. There is one small correction (the identification of Kim's Shilov boundary with `∂A(D_{p,q})` is only half shown) and no format notes. Nothing is left for a human to decide.

## R01 (P2) — Milnor's fibration theorem (§4.4) is statable at the pins, but `Suggested.lean` omits it on a reason that does not hold

The Summary (line 31) lists, among the headline theorems, that "when the critical point is isolated the Milnor fibration exists". §4.4 makes Milnor's form, the tube form and the isolated case targets. The module docstring of `Suggested.lean` (lines 58–63) puts all three in its "not statable" list, because the pins have "no notion of a smooth locally trivial fibration for a given map between manifolds: Mathlib's `Bundle.Trivialization` is topological". As a result, the acceptance test lacks one of the four headline groups the Summary names.

That reason does not hold. Smooth local triviality needs no named notion: it can be written as a `Diffeomorph` from the preimage of an open set onto a product with a fibre manifold, commuting with the map. It can also be written as a `Bundle.Trivialization` whose map and inverse are `ContMDiffOn`. Mathlib has the unit sphere as a smooth manifold (`Mathlib.Geometry.Manifold.Instances.Sphere`) and product manifolds. I wrote the following statement of Milnor's form (Sea19 Theorem 4.1, rescaled to the unit sphere), with `E` for `EuclideanSpace ℂ (Fin (n + 1))` and `φ z = f(εz)/‖f(εz)‖` written out in full. It elaborates against the pins with `sorry` as its only warning, plus a linter note that the second `Fact` could be a global instance:

```lean
theorem milnorForm {n : ℕ} (f : E → ℂ) (hf : AnalyticAt ℂ f 0) (hf0 : f 0 = 0)
    [Fact (Module.finrank ℝ E = 2 * n + 1 + 1)] [Fact (Module.finrank ℝ ℂ = 1 + 1)] :
    ∃ ε₀ > 0, ∀ ε : ℝ, 0 < ε → ε < ε₀ →
      ∃ hW : IsOpen {z : sphere (0 : E) 1 | f ((ε : ℂ) • z) ≠ 0},
      ∃ (F : Type) (_ : TopologicalSpace F) (_ : ChartedSpace (EuclideanSpace ℝ (Fin (2 * n))) F)
        (_ : IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin (2 * n))) ∞ F),
      ∀ θ : sphere (0 : ℂ) 1, ∃ U : Opens (sphere (0 : ℂ) 1), θ ∈ U ∧
        ∃ hV : IsOpen {z : (⟨_, hW⟩ : Opens _) | φ z ∈ {w | ∃ u ∈ (U : Set _), (u : ℂ) = w}},
        ∃ e : Diffeomorph 𝓘(ℝ, EuclideanSpace ℝ (Fin (2 * n + 1)))
            ((𝓡 1).prod 𝓘(ℝ, EuclideanSpace ℝ (Fin (2 * n)))) (⟨_, hV⟩ : Opens _) (U × F) ∞,
          ∀ y, ((e y).1 : ℂ) = φ y := by sorry
```

The tube form, restricted to the open ball over the punctured disc `{0 < |t| < δ}` with the hypothesis of an isolated critical point, elaborates in the same way. Its total space is an open subset of `ℂⁿ⁺¹` and its base an open subset of `ℂ`.

The smallest change has three parts:
- State Milnor's form in `Suggested.lean`, in this shape or with `Bundle.Trivialization` plus `ContMDiffOn` of the trivialization and its inverse, which is closer to the last sentence of §4.4.
- Name the declaration in §4.4.
- Keep in the docstring only what is still not statable, with its actual reason. That would be the closed tube `B̄_ε ∩ f⁻¹(D_δ ∖ {0})` with its boundary trivialization and the geometric monodromy rel boundary, if the reason is that the pins put no manifold-with-boundary structure on the closed tube.

## C01 — §3.5 identifies Kim's Shilov boundary `S_{p,q,0}` with `∂A(D_{p,q})` but shows only one inclusion

The prose of §3.5 (lines 955–956) says that Kim25 §§1 and 2.1 use the name "Shilov boundary" for the closed boundary orbit. The last Check (lines 989–994) shows that every point of `S_{p,q,0}` is a peak point, so `S_{p,q,0} ⊆ ∂A(D_{p,q})`. The reverse inclusion is not stated. A roadmap that states Kim's theorem with this dictionary's `∂A(D)` therefore has no statement that it is Kim's hypothesis.

The two readings agree, and the reverse inclusion follows from the polydisc Check of the same section. For `W ∈ D̄_{p,q}`, write `W = U diag(σ) V*` with `σ ∈ [0, 1]^q`. The linear map `ζ ↦ U diag(ζ) V*` sends the closed polydisc `Δ̄^q` into `D̄_{p,q}`, its interior into `D_{p,q}`, and the torus `T^q` into the matrices with `Z*Z = 1`, that is into `S_{p,q,0}`. So for `f ∈ A(D_{p,q})`, `|f(W)| ≤ max_{T^q} |f(U diag(ζ) V*)| ≤ max_{S_{p,q,0}} |f|`. Hence `S_{p,q,0}` is a closed boundary and `∂A(D_{p,q}) = S_{p,q,0}`. Adding this as a sentence of the Check, or as a bullet of §3.5, would close it.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §1.4 growth condition | `Σ(j!)²ξ^{−j}`; `Σξ^{−j}/j!`; partial sums in `Ê(0)` | `(j!)²R^{−j}/(C^{j+1}j!) = j!R^{−j}/C^{j+1} → ∞`; `r^{−j}/j! ≤ max(1,1/r)^{j+1} j!` | holds; `E(0)` not complete, as stated |
| §1.5 algebroids | `Y` a point; `a_ijk = 1`; cocycle | point: nonempty category with all objects isomorphic `≃ End(σ)⁺`; cocycle identical to KS12 (2.1.2) | holds |
| §1.6 QCT, `*` | `Ad(Q)`, `Q ∈ Ê(0)` invertible; `(x∂_x)*` on `ℂ` | `Ad(Q)` is the identity on `gr`; `(x∂_x)* = −x∂_x − 1`, `** = x∂_x` | holds |
| §1.7 regular holonomic | `E/Ex`, `E/E(x∂−λ)`, `𝒪_X`, `D/D(∂−1)` | `x∂u = −u`; `x∂u = λu`; symbol `ξ` invertible, so both microlocalizations vanish; `eˣ` has a pole of order 2 at `∞` | holds |
| §1.9 order of `E/Ex` | `θ′ = −x∂ − ½`; `∂u` | transport `−ξ∂_ξ + ½` kills `(dξ)^{1/2}`; `θ′u = u/2`; `θ′∂u = (3/2)∂u` | holds |
| §2.4 elliptic | `ℂⁿ`, Lie group, bounded `D`, dim 0 | fibre differential `id`; bounded entire fibre map constant, so `ds = 0`, not onto `T_yD ≠ 0` | holds |
| §2.6 Oka submersion | `Y → pt`; `ℂᵏ × B`; `K = ∅` | `pt` case via the nearest-point retraction; `K = ∅` follows from `K = {p}` after a local modification | holds; "nonempty" costs nothing |
| §2.8 uniformly attracting | `Lz`; `n/(n+1)·z`; `z/(n+1)` | `‖Fₙz‖ ≤ Bⁿ‖z‖`; `Fₙ = z/(n+1) → 0` with no `B < 1`; `F_{n+1} = Gₙ∘f₁`, `Gₙ = 2z/(n+2)!` | holds |
| §3.1 Kobayashi | `Δ`, `ℂ`, `z²`, bidisc, dim 0 | `ρ(0,½) = ½log3 ≈ 0.549`; `ρ(0,¼) = ½log(5/3) ≈ 0.255`; bidisc `½log3`, not `½log3 + ½log2`; `d_ℂ ≤ artanh(1/R)` | holds |
| §3.2 bounded symmetric | disc, polydisc, `D_{p,q}`, `Δ∖{0}` | `h = (id + A∘s)/2` gives `h∘s = A∘h`, so `A = −id`; involutive rotations of `Δ∖{0}`: `id`, `−z` | holds |
| §3.3 irreducible | `𝔹²`, `Δ×Δ` | isotropy `U(2)` (connected) against `T² ⋊ ℤ/2` (disconnected) | holds |
| §3.4 tube type | `D_{n,n}` Cayley | `(W−W*)/2i = (1−Z*)⁻¹(1−Z*Z)(1−Z)⁻¹`, recomputed | holds |
| §3.5 Shilov | `Δⁿ`, ball, `D_{p,q}`, `ℂ⁰`, `K = ∅`, constants | peak value `∏(1+|a_j|²)/2 = 1`; `tr(Z*W) = q ⇒ W = Z`; `ℂ⁰`: `∂D = ∅`, `∂A = {0}` | holds; C01 |
| §3.6 complex tangent | `S³` at `(1,0)`; `ρ = Re z₂ + |z₁|²` | `Lρ = z̄₁ − 2z̄₁·½ = 0`; `[L,L̄] = 2(∂_{z₂}−∂_{z̄₂})`; `∂ρ([L,L̄]) = 1 = ρ_{11̄}` | `+` sign right |
| §3.7 Kohn type | `Re z₂ + |z₁|^{2k}`; Levi-flat | `[L,L̄] = 2k²|z₁|^{2k−2}(∂_{z₂}−∂_{z̄₂})`; `k = 2`: `−8i|z₁|²T`; `x₁ = c·x₁²` impossible | type `2k`; module recursion needed |
| §4.4 Milnor fibration | `zᵏ`; `x²+y²`; Lean | `k`-fold cover, `χ = k`; `{uv = t} ∩ B̄_ε` an annulus; Milnor's form elaborates | R01 |
| §4.5 embedded type | `x` vs `x²`; cusp vs node | `y²∘Φ = id` contradicts `±y`; link components `1` against `2` | holds |
| §4.6 geometric genus | smooth, `A₁`, `x³+y³+z³` | `E² = −2`, `H¹ = 0`; elliptic `E`, `E² = −3`, `H¹(E,𝒪(k)) = 0` for `k ≥ 1`; `p_g = 1` | holds |
| `isGreatest_kobayashiPseudodist` | constant, reversed, joined chains; no chain | `d(p,p) = 0` with `a = b = 0`; `⊤` when no chain; `k+1 ≥ 1` discs | true |
| `kobayashiPseudodist_map_le` | charts without compatibility | chain rule through the preferred chart at `f(ζ)` needs no compatibility | true |
| `kobayashiPseudodist_polydisc` | `n = 0`, `n = 1` | `Fin 0 → ℂ` a point: both sides `0` (empty `⨆`); `n = 1`: `d_Δ = ρ` | true |
| `isClosedBoundary_shilovBoundary` | `K = ∅`; constants on two points | both hypotheses needed; closed boundaries of `A` and its closure coincide | true |
| `shilovBoundary_…_subset_frontier` | `n = 0` | `D = {0}`: frontier `∅`, Shilov `{0}`; `1 ≤ n` needed | true |
| `conicStructure` | `k = 0`; `N = 0` | `k = 0`: both sides `B̄_ε`; `N = 0`: empty sphere, both `{0}` | true |
| `milnorFibre_diffeomorph` | `f` constant; `n = 0` | empty fibres, regularity vacuous; `n = 0`: `k` points each side, model `Fin 0 → ℝ` | true |
| `milnorFibre_finiteCWType` | `f` constant; `zᵏ` | empty type of finite CW type; `k` points | true |
| Kashiwara (§1.6) | `Y = P*X` | identity chart, no gluing; no carrier at the pins | not statable; docstring says so |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ComplexManifolds §§7.3, 7.5 | yes | yes | line bundles; cotangent and canonical bundles |
| 1.1 | ComplexKahlerGeometry §4.1 | yes | yes | section sheaves |
| 1.1 | ComplexComparisonPartII §§C-1.3, C5.1 | yes | yes | analytification; algebraic `D` with analytic comparison |
| 1.1 | SpringerResolutionAndCharacteristicCycles §8.1 | yes | yes | |
| 1.2 | ComplexManifolds §7.5 | yes | yes | |
| 1.2 | WrappedFukayaCategoriesDictionary §10.3 | yes | yes | complex contact, symplectization, `P*X` Check |
| 1.2 | ComplexKahlerGeometry §1.2 | yes | yes | |
| 1.2 | SchemeAndStackFoundations §5.4 | yes | yes | `Proj Sym E^∨`, lines of `E` |
| 1.2 | ComplexComparisonPartII §C-1.3 | yes | yes | |
| 1.6 | WrappedFukayaCategoriesDictionary §10.3 | yes | yes | |
| 1.7 | ComplexComparisonPartII §C0.1 | yes | yes | |
| 1.7 | SpringerResolutionAndCharacteristicCycles §§8.1, 8.5, 9.4, 9.7 | yes | yes | |
| 2.1 | ComplexComparisonPartII §C-1.6 | yes (added) | yes | |
| 2.1 | ComplexManifolds §1.1 | yes | yes | real model |
| 2.2 | ComplexComparisonPartII §C-1.6 | yes (added) | yes | topology, vertical fields |
| 2.3 | ComplexManifolds §7.1 | yes | yes | |
| 2.5 | RealAnalyticGeometry §3.1 | yes | yes | Oka–Weil, `O(X)`-convex |
| 2.6 | ComplexComparisonPartII §C-1.6 | yes (added) | yes | |
| 2.6 | RealAnalyticGeometry §3.1 | yes | yes | |
| 3.2 | BallQuotientsAndComplexHyperbolicLattices §2.1 | yes | yes | Cartan uniqueness |
| 3.3 | BallQuotientsAndComplexHyperbolicLattices §2.1 | yes | yes | |
| 3.6 | ComplexKahlerGeometry §1.3 | yes | yes | |
| 4.1 | ComplexKahlerGeometry §3.4 | yes | yes | |
| 4.1 | DonaldsonThomasTheoryDictionary §0.3 | at its open head | yes | local constancy on `Crit(f)_red` |
| 4.2 | ComplexKahlerGeometry §3.4 | yes | yes | |
| 4.2 | ComplexComparisonPartII §C-1.1 | yes | yes | |
| 4.2 | ContactGeometry §1.2 | yes | yes | |
| 4.3 | DonaldsonThomasTheoryDictionary §0.3 | at its open head | yes | Milnor fibre, homotopy type |
| 4.3 | AlgebraicTopology §7.1 | yes | yes | `TauCeti.eulerChar` |
| 4.3 | AlgebraicTopologyPartII §§16.1a, 16.1e | yes | yes | open-stratum Check; embedded isotopy lemma |
| 4.3 | ComplexKahlerGeometry §3.4 | yes | yes | |
| 4.3 | RealAnalyticGeometry §1.0 | yes | yes | |
| 4.5 | ComplexKahlerGeometry §§1.2, 3.4 | yes | yes | |
| 4.6 | ComplexKahlerGeometry §3.4 | yes | yes | analytic germs and local rings; singular locus closed analytic of smaller dimension |
| 4.6 | ComplexComparisonPartII §§C-1.1, C0.1, C0.5, C1.9 | yes | yes | |
| 4.6 | ComplexComparisonPartII §C0.6 | yes | yes | heading "Fibre-dimension loci", states components and normalization |
| 4.6 | ComplexComparisonPartII §§C0.8, C1.10 | yes (added) | yes | |
| 4.6 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | covers local schemes |
| 4.6 | JetSchemesAndArcSpaces §7.4 | yes | yes | rational singularities |
| C-1.6 | ComplexKahlerGeometry §1.2 | yes | yes | |
| C0.8 | ComplexComparisonPartII §§C-1.1, C-1.2, C0.2, C0.6 | yes | yes | |
| C0.8 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | |
| C0.8 | ComplexKahlerGeometry §1.2 | yes | yes | |
| C1.10 | ComplexComparisonPartII §§C-1.1, C0.1, C1.5, C1.6 | yes | yes | |
| C1.10 | SchemeAndStackFoundations §2.1 | yes | yes | `Sheaf.higherDirectImage`, sheafification law |

- Source locators: about 70 checked against the text in 17 sources: PS04 §§5–6; KS12 §2.1 and Remark 1.6.9; GS26 §§3.1–3.6 and Example 1.3; KV14 §§2, 4; FL11 Definitions 3.4, 5.1, 6.3; Kus24 Definitions 1.1, 2.1, 3.1, §2; BV24 (1.1); Dem20 §1.A; MilSVI pp. 10, 11, 20; Kim25 §2.1; CJ21 §2; SX25 §2; Sea19 Theorems 3.1–4.2 and §6; KLMM26 §1.1; PP16 §4.1, Definitions 2.19, 2.32, 3.31, Proposition 3.12; FdBP24 §1.3; FKW24 Corollary 3.3.19.
- Library declarations opened at the pins (24): Tau Ceti `FiniteCWType`, `hyperbolicDist`, `hyperbolicDist_map_le`, `regularLevelChartedSpace`, `IsRegularValue`, `leviForm` (Wirtinger normalization), `manifoldLeviForm`, `IsCompleteVectorField`, `lieExp` (root namespace), `ComplexAnalyticSpace`, `ComplexAnalyticSpace.ofManifold`, `eulerChar`; Mathlib `Manifold.IsSubmersion`, `Pseudofunctor.IsStack`, `SheafOfModules.IsFiniteType`, `SheafOfModules.IsFinitePresentation`, `VectorField.mlieBracket`, `IsMIntegralCurve`, `Differentiable.apply_eq_apply_of_bounded`, `Complex.eqOn_of_isPreconnected_of_isMaxOn_norm`, `Subalgebra.SeparatesPoints`, `ContinuousMap.compactOpen`, `ConvexCone`, `Complex.UnitDisc`.
- Cross-roadmap citations resolved: 45 rows above, on main or, for DonaldsonThomasTheoryDictionary, at its open head; the three ComplexComparisonPartII additions at this head. The additions sit at the ends of Layers C-1, C0 and C1 with the next free ids, carry no record line, cite only locators the two READMEs give, and their Checks recompute: the `𝔰𝔩₂` brackets, the cusp field `6(y²−x³)`, the `c₀` derivation, `H¹(P¹,𝒪(−2)) = ℂ`, the Nakayama argument and `H¹ = O(ℂ)/ℂ`.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 121 roadmaps, 542 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Elaboration of `Suggested.lean`: 8 warnings, all `sorry`. One-tactic probe (`rfl`, `simp`, `infer_instance`, `aesop`): none of the 8 theorems closes. Elaborated signatures: no binder lost, and each matches its README statement.
- Scope tests:
  - Field: `math.CV`, with `core = true` set.
  - Published: GS26 and KLMM26 (Duke) state the Kashiwara and Milnor headlines; Kobayashi, Shilov and Milnor are classical.
  - Personal: no cited author or repository owner matches the pull request's author.
  - Importance and fit: the consumers are the Duke, Annals and Inventiones papers of the references.
  - Lowest rung: next to Tau Ceti's `hyperbolicDist`, `ComplexAnalyticSpace`, `FiniteCWType` and regular-level atlases.
- Overlap check: read WrappedFukayaCategoriesDictionary, RealAnalyticGeometry, SteinFunctionAlgebras, SymplecticContactAndFloerTopologyDictionary, MixedHodgeModulesAndIrregularHodgeTheory, BanachAlgebras and EntireCurvesAndGeneralTypePartIV. The shared objects all have one owner, which this roadmap cites:
  - complex contact manifolds and symplectizations: WrappedFukayaCategoriesDictionary §10.3;
  - Oka–Weil approximation and semianalytic sets: RealAnalyticGeometry §§3.1, 1.0;
  - Stein manifolds: SteinFunctionAlgebras §0.2;
  - the Kashiwara–Malgrange filtration: MixedHodgeModulesAndIrregularHodgeTheory §4.2.

  BanachAlgebras has Šilov's idempotent theorem only; EntireCurvesAndGeneralTypePartIV leaves Kobayashi theory out; the Legendrians of SymplecticContactAndFloerTopologyDictionary are real.
- Filed text: 29 sections compared (board issue 41464, with its rules and its "Builds on" list); departures: none. The rows `corrected: F03` and `corrected: C07` hold. ContactGeometry §4.1 has no holomorphic case, so the filed symplectization citation is carried correctly through WrappedFukayaCategoriesDictionary §10.3.
- Downstream use: Kus24 Theorem 1.2, 5 clauses: Stein manifold → SteinFunctionAlgebras §0.2; density property → §2.2 with ComplexComparisonPartII §C-1.6; compact `O(Y)`-convex `K` → RealAnalyticGeometry §3.1; open complement → Mathlib `TopologicalSpace.Opens`; Oka → §2.5.
- Downstream use: BV24 Theorem 1.1, 4 clauses: automorphisms of `ℂᵏ` fixing `0` → §2.8; uniformly attracting → §2.8; basin, open → §§2.7–2.8; biholomorphic to `ℂᵏ` → Mathlib `Differentiable` in both directions.
- Downstream use: Kim25's theorem, 3 clauses: `D_{p,q}` → Checks of §§3.2, 3.5; proper holomorphic map → Mathlib; Shilov boundary → §3.5, whose identification with `S_{p,q,0}` is C01.

Source independence: 13 passages compared with 11 sources, none shared beyond what the mathematics forces (the longest run is about eight words of the chain-of-discs definition against Dem20 (1.1′)). The largest share of locators is GS26, 37 of 172. Contents compared with GS26 §§3–4: independent; Layer 1 puts half-twists before quantized contact transformations and algebroids before globalization, as its *Needs:* lines force, not in GS26's order.

Research link: the definitions are the vocabulary of the main theorems of Kusakabe 2024 (Theorem 1.2), Bera–Verma 2024 (Theorem 1.1), Gunningham–Safronov 2026, Kim 2025, Savale–Xiao 2025, Konno–Lin–Mukherjee–Muñoz-Echániz 2026 and Fernández de Bobadilla–Pełka 2024 (Question 1.2). This rests on the README's Downstream consumers and those sources read at their locators.

Scope: mainstream mathematics — headlines are classical (Kashiwara, Kobayashi, Shilov, Milnor); GS26 (Duke Math. J. 175, 2026) states Kashiwara's theorem, KLMM26 (Duke 175, 2026) Milnor's fibration and `p_g`; consumers in Ann. of Math. 199–200 and Invent. Math. 238 (2024); venues from the filed DOIs' publisher prefixes, not publisher pages.

## Not verifiable

- SKK73, BG77 and GR84 are recorded as uncertified (paywalled) and are cited by their locators alone; not opened.
- The venues of PS04, DS07, Sea19, FL11 and FK22 are taken from the README; the extracted arXiv texts do not print them.

## Source issues

- **Misprint** in Dem20 at (1.1′), §1.A, printed p. 7: the source sums the chain's Poincaré distances from `i = 1`, though the chain starts at the disc `f₀`; it should sum from `i = 0`; affects nothing.
- **Misprint** in SX25 at (2.1), §2, printed p. 3: the source writes the Levi form `∂∂̄ρ(U, V̄)` as `−∂ρ([U, V̄])`; with `[U,V] = UV − VU` it should be `+∂ρ([U, V̄])`, as `ρ = Re z₂ + |z₁|²` shows; affects nothing.
- **Misprint** in Sea19 at Theorem 4.2, printed p. 13: the source takes `B_ε` to be the open ball, then calls the fibres compact; it should be the closed ball; affects nothing.
- **Gap** in PP16 at Proposition 3.12, printed p. III–20: the source does not assume `u` is not an isomorphism (item 1 fails for the identity), nor a compact exceptional locus; it should assume both; affects nothing.

## For the human reviewers

- none
