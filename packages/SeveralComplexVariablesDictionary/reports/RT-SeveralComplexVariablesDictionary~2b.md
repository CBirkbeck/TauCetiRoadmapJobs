<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44756#issuecomment-8046516846 -->
Red team round 2 pass b (claude) of 3665beb

Verdict: needs_changes

**Source independence:** 11 passages compared with 7 sources (HL73, BM88, Sea19, PP16, GS26, KS12, CNPP06), none shared beyond what the mathematics forces; the closest are the statement of Thom's condition in §4.3 against HL73 Definition (1.1.3) (HL73 lines 174–182, a definition in French that can be said in one way) and the definition of regular holonomic modules in §1.7 against GS26 Definition 3.3 (GS26 lines 1202–1204, a list of conditions); largest share GS26, 37 of about 170 locators; contents compared with GS26 (§§1.1, 3.1–3.6, 4.1–4.2): independent (Layer 1 puts operators and half-twists first and algebroids before the modules, with §§1.4–1.5 drawn from PS04 and KS12; Layers 2–4 do not come from GS26).

**Research link:** The layers are the vocabulary in which Gunningham–Safronov (2023), Kusakabe (2020), Kim (2023), Konno–Lin–Mukherjee–Muñoz-Echániz (2024), Bera–Verma (2022), Savale–Xiao (2023) and Fernández de Bobadilla–Pełka (2022) state their main theorems; this rests on the README's "Downstream consumers" and on the texts of GS26, Sea19, PP16 and HL73, which I opened in this pass.

**Scope:** mainstream mathematics — Kashiwara's theorem (PS04, Int. Math. Res. Not. 2004; KS12, Astérisque 345, 2012), Kobayashi pseudodistance (Dem20, arXiv, beside Kim25, Duke 2025), Shilov's theorem (CJ21, arXiv), Milnor's theorems (Sea19, Bull. AMS 56, 2019; HL73, Ann. Sci. ENS 1973, verified from its running foot). Other venues as the README gives them, not opened.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The second bullet of §4.1 says the regular locus of `V` is `V ∖ {0}` near `0`; for `n = 0` it is all of `V`

   A reader who takes the bullets of §4.1 as the facts an isolated hypersurface singularity satisfies gets a false one in the lowest dimension, and the roadmap does use that dimension: §4.1 puts no bound on `n`, its first bullet is explicitly restricted to `n ≥ 1`, and the first Check of §4.4 treats `f(z) = zᵏ` on `ℂ` "(`n = 0`)" as an instance of the isolated case. The second bullet (README line 1106) carries no such restriction: "`V` has pure dimension `n` (ComplexKahlerGeometry §3.4) and its regular locus is `V ∖ {0}` near `0`". Take `n = 0` and `f = z²`: `f(0) = 0`, `df(0) = 0`, `df ≠ 0` off `0`, so the hypotheses hold; `V = f⁻¹(0) = {0}`, an analytic set of pure dimension `0` which is a submanifold of `ℂ` at its only point, so its regular locus in the sense of ComplexKahlerGeometry §3.4 (which the layer's opening names as the notion in force) is `{0} = V`, while `V ∖ {0} = ∅`. The same holds for every `zᵏ`, `k ≥ 2`.

   The smallest change: restrict the clause as the first bullet is restricted, "`V` has pure dimension `n` (ComplexKahlerGeometry §3.4) and, for `n ≥ 1`, its regular locus is `V ∖ {0}` near `0`; for `n = 0`, `V` is the reduced point `{0}`". On `f = z²` the corrected bullet asserts only that `{0}` has pure dimension `0`, which is true; for `n ≥ 1` it is the first bullet's statement that `V` is singular at `0` together with the hypothesis `df ≠ 0` off `0`.

**Summary.** Round 2. Every finding and small correction of round 1 is repaired at this head, and the repair introduced no false statement. The full pass was run again: one new finding (S01, P2: a bullet of §4.1 is false in the case `n = 0`, which the roadmap itself admits), two small corrections (C01, C02) and one format note (N01). The Lean statements are true as typed and at the README's generality; the three supplier additions are sound; both mechanical checks are clean.

Source independence: 11 passages compared with 7 sources (HL73, BM88, Sea19, PP16, GS26, KS12, CNPP06), none shared beyond what the mathematics forces; the closest are the statement of Thom's condition in §4.3 against HL73 Definition (1.1.3) (HL73 lines 174–182, a definition in French that can be said in one way) and the definition of regular holonomic modules in §1.7 against GS26 Definition 3.3 (GS26 lines 1202–1204, a list of conditions); largest share GS26, 37 of about 170 locators; contents compared with GS26 (§§1.1, 3.1–3.6, 4.1–4.2): independent (Layer 1 puts operators and half-twists first and algebroids before the modules, with §§1.4–1.5 drawn from PS04 and KS12; Layers 2–4 do not come from GS26).

Research link: The layers are the vocabulary in which Gunningham–Safronov (2023), Kusakabe (2020), Kim (2023), Konno–Lin–Mukherjee–Muñoz-Echániz (2024), Bera–Verma (2022), Savale–Xiao (2023) and Fernández de Bobadilla–Pełka (2022) state their main theorems; this rests on the README's "Downstream consumers" and on the texts of GS26, Sea19, PP16 and HL73, which I opened in this pass.

Scope: mainstream mathematics — Kashiwara's theorem (PS04, Int. Math. Res. Not. 2004; KS12, Astérisque 345, 2012), Kobayashi pseudodistance (Dem20, arXiv, beside Kim25, Duke 2025), Shilov's theorem (CJ21, arXiv), Milnor's theorems (Sea19, Bull. AMS 56, 2019; HL73, Ann. Sci. ENS 1973, verified from its running foot). Other venues as the README gives them, not opened.

## Round 1 findings at this head

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a F01 and pass b F01 (P2): the routes of §4.3 and §4.6 rested on Hironaka's Thom stratifications, real curve selection and the factorization of surface modifications, which nothing provided | repaired | §4.3 opens with the targets "**Thom stratifications.**" and "**Curve selection.**" (README lines 1170–1191) and its route ends "are the first two targets of this section" (line 1232); §4.6 has the target "**Factorization of modifications of surfaces.**" (lines 1337–1350), and the independence route cites "(the factorization above)" (line 1363). The new citations AlgebraicTopologyPartII §§16.1a and 16.1e and RealAnalyticGeometry §1.0 are on the needs line of §4.3 (lines 1259–1264); I opened all three and they state what is used (table below). No new error: the three targets were recomputed (table of the pass); see C01 and C02 for two points of presentation |
| pass a C01 (docstring: "no holomorphic cotangent bundle") | repaired | module docstring of `Suggested.lean`: "The pins have the cotangent bundle of a manifold (Tau Ceti's `TauCeti.CotangentBundle`, …), but no projectivization of a holomorphic vector bundle, no complex contact structure"; `CotangentBundle` is in `TauCeti/Geometry/Manifold/VectorBundle/Cotangent/Basic.lean` at the pin |
| pass a C02 (Bergman kernels boundary) | repaired | "Bergman spaces and Bergman kernels are SingularHermitianMetricsAndL2Methods §3.6" (line 1470); that section exists on main under that title |
| pass a C03 (Layer 3 Dependencies) | repaired | "§3.1 uses Tau Ceti's hyperbolic distance and Schwarz–Pick and Mathlib's holomorphic maps on open sets and open subsets … and §3.2 Mathlib's unit disc" (lines 1082–1084) |
| pass b C01 (attribution of the conic structure) | repaired | "(Milnor for an isolated singular point, Burghelea–Verona in general; Sea19 Theorems 3.1 and 3.2 (2) …)" (line 1139), and the same in the docstring of `conicStructure`; Sea19 lines 426–436 bear it out |
| pass b C02 (Kim25 and the Shilov boundary) | repaired | "Kim25 §§1 and 2.1 use the name for the closed boundary orbit" (line 952); the last Check of §3.5 now computes the peak functions (lines 986–991), recomputed below |
| pass b C03 (lisse clause in §1.8) | repaired | third bullet of §1.9: "its de Rham microlocalization `μ_Λ^{dR}(M)` (§1.8) is lisse" (lines 497–499); §1.8 keeps only the pointer (line 449) |
| pass b C04 (needs of §1.6) | repaired | "*Needs:* §§1.1–1.5; …" (line 372) |
| pass b C05 (FdBP24 locator) | repaired | "FdBP24 §1.3, Question 1.2 and the definition after it" (line 1300) |
| pass b C06 (`a = 0` in the polydisc route) | repaired | "if `a = 0`, then `b = 0` as well and the constant map `0` serves, and in fact `z = w`" (lines 837–838), and the bidisc Check (line 852) |
| pass a N01, pass b N02 (layer-form needs citations of the three added sections) | unchanged, as both notes asked | the needs lines of §§2.1, 2.2, 2.6 and 4.6 still name the added sections by layer and description; they take the ids when the units stand in the supplier |

## C01 — The general curve selection lemma is stated in a source the roadmap already cites, and that locator is not given

The curve selection target of §4.3 (README lines 1183–1191) cites Sea19 and CNPP06, which name or apply the lemma, and BM88 Lemma 6.3 (1) for the one-dimensional case only, so a reader looking for a statement of the lemma in the generality of the target finds none among the locators. HL73, already in the references for Theorem (1.2.1), states exactly this lemma as Lemme (1.3.3), "lemme des petits chemins", on its printed page 325: for a semianalytic set and a point of its closure, a real analytic path from `[0, ε)` starting at the point and lying in the set for positive times, with the remark that Milnor's proof needs no further hypothesis (HL73 lines 325–338). Adding "HL73 Lemma (1.3.3)" to the locators of that target, and to the HL73 entry of the references and of the manifest (whose page range then runs to p. 325), gives the target a primary statement.

## C02 — In the route of §4.3 the transversality is credited with making the boundary a hypersurface, where it is what makes the projection a submersion on it

The route says the set `{(r, y) : y ∈ F_δ, ρ₀(y) ≤ r²}` is stratified by its interior and its boundary, "the boundary a hypersurface by the transversality", and then that the projection to `r` is "a submersion on both strata" (README lines 1211–1214). The boundary `{ρ₀(y) = r²}` in `I × F_δ` is a hypersurface with no hypothesis: the differential of `r² − ρ₀(y)` has the component `2r dr`, nonzero since `r > 0`. What the transversality of `F_δ` to the spheres gives is the second assertion: the tangent space of the boundary is the kernel of `2r dr − dρ₀|F_δ`, and `dr` is nonzero on it exactly when `dρ₀|F_δ ≠ 0` at `y`. An implementer who reads the sentence as it stands has no reason for the submersion on the boundary stratum. Would read: "the interior being open and the boundary a hypersurface; … a submersion on both strata, on the boundary by the transversality". (For the family in `t` the transversality is used for both, since `∂ρ_{χ(t)}/∂t` can vanish.)

## N01 — The curve selection target is trivially true when the point lies in the set

As stated, with `a` in the closure of `A` and `p(s) ∈ A` for `0 < s < δ`, the constant arc serves whenever `a ∈ A`. The route only applies it with `a ∉ A`, so nothing fails; "`p(s) ∈ A ∖ {a}`, for `a` in the closure of `A ∖ {a}`" would say the lemma in the form that carries content in both cases.

## The pass: declarations of `Suggested.lean`

All 12 declarations read, each elaborated type (as recorded for this head) set beside its README statement. No section `variable` block: every binder is in the declaration's own signature.

| declaration | section, context | instances tried and values | result | change |
|---|---|---|---|---|
| `HolomorphicDiscChain`, `kobayashiPseudodist` | Layer 3; `[ChartedSpace E M]` only | empty `M`: no chain, `⨅ ∅ = ∞`; a chain has `k + 1 ≥ 1` discs, so two points of a discrete `M` are at `∞` and `d(p, p) = 0` by the constant disc with `a = b = 0`, `ρ(0,0) = artanh 0 = 0` | matches §3.1 | none |
| `isGreatest_kobayashiPseudodist` | same | membership: constant disc, reversed chain, concatenation (`ofReal` is additive on nonnegative sums), one disc; bound: `δ(p,q) ≤ Σ δ(fᵢaᵢ, fᵢbᵢ) ≤ Σ ρ(aᵢ,bᵢ)` | true | none |
| `kobayashiPseudodist_map_le` | two charted spaces | `F = z²` on `Δ`: `artanh(1/4) ≈ 0.255 ≤ artanh(1/2) ≈ 0.549` | true | none |
| `kobayashiPseudodist_polydisc` | `Opens (Fin n → ℂ)`, sup norm | `n = 0`: one point, `0 = ⨆ ∅ = 0`; `n = 2`, `(0,0)`, `(1/2,1/3)`: `max(½ log 3, ½ log 2) = ½ log 3` | true | none |
| `IsClosedBoundary`, `shilovBoundary` | any `K` | `K = ∅`: no closed boundary (the constant `1` needs a point), `⋂₀ ∅ = univ` | match §3.5 | none |
| `isClosedBoundary_shilovBoundary` | compact, `T2`, `Nonempty`, `A.SeparatesPoints` | constants on `{x, y}`: `{x} ∩ {y} = ∅`, excluded by separation; `K = ∅` excluded; a non-closed `A` has the closed boundaries of its closure | true | none |
| `boundedDomainAlgebra` | real body | for open `D`: continuous on `D̄`, holomorphic on `D` | matches | none |
| `shilovBoundary_boundedDomainAlgebra_subset_frontier` | `1 ≤ n`, open, connected, bounded | `n = 0`: `D = {0}`, `∂D = ∅`, Shilov boundary `{0}`, excluded; `n ≥ 1`: `∂D ≠ ∅`, and a maximum of `‖f‖` at a point of `D` makes `f` constant | true | none |
| `conicStructure` | `g i` analytic at `0`, `g i 0 = 0` | `N = 0`: both sides `{0}` (sphere empty, vertex clause); `k = 0`: both sides the ball; `V = {0}`: `{0}`; node: two discs onto two cones | true | none |
| `milnorFibre_finiteCWType` | `f` analytic at `x` | `f` constant: fibre `∅`, of finite CW type (finite discrete instance at the pin); `zᵏ`: `k` points; regular point: a ball; order `∃ε₀ ∀ε ∃δ₀ ∀δ` as in §4.3 | true | none |

No sorry'd data, no `set_option`, `theorem` throughout, a docstring on each. Padding probe (by reading, no Lean run): none of the seven theorems follows from one library lemma. Headline theorems: Kashiwara's theorem and the symbol calculus (not statable, named in the docstring with the missing carriers), the three Kobayashi statements, Shilov's theorem and `∂A(D) ⊆ ∂D`, the conic structure and the finite CW type (stated), the diffeomorphism type, the fibrations and the geometric genus (not statable, named). None that is statable is absent. The docstring's claims about the pins were checked by object: no microdifferential operators, only real `TauCeti.IsContactDistribution`, no Kobayashi distance, Shilov only as adic Shilov points.

## The pass: README targets, Checks and conventions

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions 3, 5 | `{ξ, x}`; `∂_x ∘ x`; `H_{xξ}` | `1`; `xξ + 1`; `x∂_x − ξ∂_ξ` | true | none |
| §1.2 Checks | `n = 2`; one-jet embedding | `(dy − p dx) ∧ dx ∧ dp = dy ∧ dx ∧ dp`; `pτ dx − τ dt = −τ(dt − p dx)` | true | none |
| §1.4 growth | `Σ (j!)² ξ^{−j}`; `Σ ξ^{−j}/j!` | `(j!)² R^{−j}` exceeds `C^{j+1} j!`; `r^{−j}/j! ≤ C^{j+1} j!`, `C = max(1, 1/r)` | true | none |
| §1.7 comparison route | `D/D(∂_x − 1)` on `𝔸¹`; `𝒪_X` | `Ch` is the zero section, microlocalization `0`, Legendrian support `∅`; pole of order 2 at infinity | true | none |
| §1.9 order | `u ∈ E/Ex`; `∂_x u` | subprincipal term `1 − ½`; `−ξ∂_ξ + ½` kills `(dξ)^{1/2}`; `θ′u = u/2`; `θ′∂_x u = (3/2)∂_x u` | true | none |
| §1.10 zero section | `f u^a τ^j`; `Σ ℏ^k ∂^{2k}`; `Σ (k!)² ℏ^k ∂^k`; `n = 0` | `f ℏ^{|a|−j} ∂^a`, so `|a| ≤ k + m`; order `2k > k + m`; `p̃₀ = Σ (k!)² u^k`; both sides `ℂ((ℏ))` | true | none |
| §2.2 | `ℂ`; bounded `D` | complete fields `(az + b)∂_z`, closed of dimension 2; only `V = 0` | true | none |
| §2.6 Check 3 | `Ω = ℂ⁰`; restriction | both directions of "Oka iff Oka property over a point" hold | true | none |
| §2.7–2.8 | `z/(n+1)`; uniform basin | `F_n = z/(n+1)!`, `G_n = 2z/(n+2)!`; `F_n⁻¹(B)` increasing since `‖f_{n+1}w‖ ≤ B‖w‖ < r` | true | none |
| §3.4 | `D_{n,n}`; cone in `ℝ²` | `(W − W*)/2i = (1 − Z*)⁻¹(1 − Z*Z)(1 − Z)⁻¹`; a sector of angle `< π` | true | none |
| §3.5 last Check | `Z*Z = 1`, `‖W‖ ≤ 1` | `tr(Z*W) = q` forces `Z*W = 1`; then `‖Wv‖² = ‖v‖² + ‖(1 − ZZ*)Wv‖²` forces `W = Z` | true | none |
| §3.6 sign | `ρ = Re z₂ + |z₁|²` | `[L, L̄] = 2(∂_{z₂} − ∂_{z̄₂})`, `∂ρ([L, L̄]) = 1` | true | none |
| §3.7 | general `k`; `k = 2` | `Lρ = 0`; `[L, L̄] = 2k²|z₁|^{2(k−1)}(∂_{z₂} − ∂_{z̄₂})`; `L + L̄ = ∂_{x₁} + 4y₁|z₁|²T`, `[(Re z₁)T, L + L̄] = −T` | true | none |
| §4.1 second bullet | `n = 0`, `f = z²` | regular locus `{0}`; `V ∖ {0} = ∅` | **false** | S01 |
| §4.1 first bullet, Checks | `n ≥ 1`; `x²y`; `z₀²` | reduced, singular at `0`; critical locus the `y`-axis; the hyperplane | true | none |
| §4.2 Checks | cusp; `A₁`, `ε = 1` | `(t³)² + (−t²)³ = 0`, `r⁶ + r⁴ = ε²`; `|a| = |b| = 1/√2`, `a ⊥ b` | true | none |
| §4.3 Thom stratifications | `f` constant; `zᵏ`, `n = 0`; `xy`; HL73 example | strata `{x}`, `W ∖ {x}`, `(a_f)` vacuous; level tangents `0 ⊇ 0`; `ker(y, x) → ℂ∂_x`; at `(t², 0, t)`: `f = −t⁴`, gradient `(0, 0, −4t³)`, at `(0,0,z₀)`: `(−2z₀², 0, 0)` | true; the point stratum is needed | none |
| §4.3 curve selection | `a ∈ A`; cusp `v² = u³`, `v > 0` | constant arc; `(s², s³)`, order of `u` even | true | N01 |
| §4.3 route | boundary of `{ρ₀ ≤ r²}`; negative multiples | `d(r² − ρ₀) ∋ 2r dr ≠ 0`; `(ρᵢ ∘ p)′ > 0` for small `s > 0` for both `i` | sound | C02 |
| §4.4 Checks | `zᵏ`; `x² + y²` | `k`-fold covering; `{uv = t} ∩ B̄_ε` an annulus | true | none |
| §4.5 Check 4 | `x`, `x²` | same zero set; `Φ(x)²` two-to-one off `0` | true | none |
| §4.6 factorization | `u = id`; one blow-up; two blow-ups; infinitely many centres | `k = 0`; `E² = −1`; `−2` and `−1`; exceptional locus not compact, excluded | true | none |
| §4.6 Checks | `A₁`; cubic cone | `p_g = 0`; `H¹(E, 𝒪_E(k)) = 0` for degree `3k > 0`, `p_g = 1` | true | none |
| additions | `[z∂_z, z²∂_z]`; cusp; `z ↦ z²`; `j : ℂ^× → ℂ` | `z²∂_z`; `(2x∂_x + 3y∂_y)(y² − x³) = 6(y² − x³)`; basis `1, z`; `z` invertible on a nonzero stalk | true | none |

## Supplier citations of the sections changed since round 1, and of the additions

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.3 | AlgebraicTopologyPartII §16.1a | yes, on main | yes | Whitney stratifications of a closed subset of a boundaryless manifold, locally finite, frontier condition, condition (b), convergence of tangent spaces; first Check: an open stratum satisfies (b). The sets of the route lie in `I × F_δ` and `ℝ × F_δ`, boundaryless |
| §4.3 | AlgebraicTopologyPartII §16.1e | yes, on main | yes | embedded form: proper on the closed stratified set, a submersion on each stratum; API: diffeomorphisms on each stratum |
| §4.3 | RealAnalyticGeometry §1.0 | yes, on main | yes | sets semianalytic at a point; Tau Ceti `TauCeti.SemianalyticAt` opened at the pin |
| §4.3 | ComplexKahlerGeometry §3.4 | yes, on main | yes | reduced analytic subsets and singular loci |
| §4.3 | DonaldsonThomasTheoryDictionary §0.3 | yes, at its open head | yes | the Milnor fibre with its homotopy type; local constancy on the reduced critical locus |
| §4.3 | AlgebraicTopology §7.1 | yes, on main | yes | unchanged since round 1 |
| §4.6 | ComplexComparisonPartII §C0.6 | yes, on main | yes | global irreducible components and finite normalization |
| §4.6 | ComplexComparisonPartII §C0.8 (addition) | unit read | yes | a representative with a resolution by blow-ups over the singular locus |
| §4.6 | ComplexComparisonPartII §C1.10 (addition) | unit read | yes | Hausdorff spaces, every `R^q f_* F` coherent |
| §4.6 | ComplexComparisonPartII §§C-1.1, C0.1, C0.5, C1.9 | yes, on main | yes | unchanged since round 1 |
| §4.6 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes, on main | yes | heading "Strong non-embedded resolution" |
| §4.6 | JetSchemesAndArcSpaces §7.4 | yes, on main | yes | Check only |
| §2.1 | ComplexComparisonPartII Layer C-1 (the added section, §C-1.6) | unit read | yes | holomorphic vector fields on complex manifolds and reduced complex spaces |
| §2.2 | ComplexComparisonPartII Layer C-1 (the added section, §C-1.6) | unit read | yes | the Lie algebra with its topology, submersions, vertical fields |
| §2.6 | ComplexComparisonPartII Layer C-1 (the added section, §C-1.6) | unit read | yes | holomorphic submersions of complex spaces |
| C-1.6 | ComplexKahlerGeometry §1.2 | yes, on main | yes | holomorphic implicit maps |
| C0.8 | ComplexKahlerGeometry §1.2; ResolutionOfSingularitiesCharacteristicZero §7.5 | yes, on main | yes | |
| C1.10 | SchemeAndStackFoundations §2.1 | yes, on main | yes | `Sheaf.higherDirectImage` and its sheafification description |
| §1.1 | ComplexManifolds §7.3 | yes, on main | yes | holomorphic line bundles |
| §1.1 | ComplexManifolds §7.5 | yes, on main | yes | the holomorphic cotangent and canonical bundles |
| §1.1 | ComplexKahlerGeometry §4.1 | yes, on main | yes | holomorphic bundles and their sheaves of holomorphic sections |
| §1.1 | ComplexComparisonPartII §C-1.3 | yes, on main | yes | analytification of complex spaces; comparison only |
| §1.1 | ComplexComparisonPartII §C5.1 | yes, on main | yes | algebraic operators of order at most `m` and the analytic comparison; comparison only |
| §1.1 | SpringerResolutionAndCharacteristicCycles §8.1 | yes, on main | yes | coherent modules over the sheaf of algebraic differential operators; comparison only |
| §1.2 | ComplexManifolds §7.5 | yes, on main | yes | the holomorphic cotangent bundle |
| §1.2 | WrappedFukayaCategoriesDictionary §10.3 | yes, on main | yes | complex contact manifolds of dimension `2n − 1`, complex symplectization, `P*` |
| §1.2 | ComplexKahlerGeometry §1.2 | yes, on main | yes | holomorphic submanifolds |
| §1.2 | SchemeAndStackFoundations §5.4 | yes, on main | yes | projective bundles as `Proj`; third Check only |
| §1.2 | ComplexComparisonPartII §C-1.3 | yes, on main | yes | third Check only |
| §1.6 | WrappedFukayaCategoriesDictionary §10.3 | yes, on main | yes | complex contact manifolds |
| §1.7 | ComplexComparisonPartII §C0.1 | yes, on main | yes | coherent analytic modules, the structure sheaf |
| §1.7 | SpringerResolutionAndCharacteristicCycles §8.1 | yes, on main | yes | comparison and its Check only |
| §1.7 | SpringerResolutionAndCharacteristicCycles §8.5 | yes, on main | yes | the characteristic variety and its dimension |
| §1.7 | SpringerResolutionAndCharacteristicCycles §9.4 | yes, on main | yes | holonomic modules |
| §1.7 | SpringerResolutionAndCharacteristicCycles §9.7 | yes, on main | yes | regular holonomic modules, tested on curves |
| §2.1 | ComplexManifolds §1.1 | yes, on main | yes | the underlying real model |
| §2.3 | ComplexManifolds §7.1 | yes, on main | yes | holomorphic trivializations of holomorphic vector bundles |
| §2.5 | RealAnalyticGeometry §3.1 | yes, on main | yes | Oka–Weil approximation on holomorphically convex compact sets |
| §2.6 | RealAnalyticGeometry §3.1 | yes, on main | yes | second Check only |
| §3.2 | BallQuotientsAndComplexHyperbolicLattices §2.1 | yes, on main | yes | Cartan's uniqueness theorem for bounded domains; biholomorphisms of the ball |
| §3.3 | BallQuotientsAndComplexHyperbolicLattices §2.1 | yes, on main | yes | the same |
| §3.6 | ComplexKahlerGeometry §1.3 | yes, on main | yes | eigenbundles of the complexified tangent bundle |
| §4.1 | ComplexKahlerGeometry §3.4 | yes, on main | yes | analytic germs, dimension, singular loci |
| §4.1 | DonaldsonThomasTheoryDictionary §0.3 | yes, at its open head | yes | local constancy on the critical locus; third Check only |
| §4.2 | ComplexKahlerGeometry §3.4 | yes, on main | yes | analytic germs |
| §4.2 | ComplexComparisonPartII §C-1.1 | yes, on main | yes | complex analytic germs, local models |
| §4.2 | ContactGeometry §1.2 | yes, on main (in the SymplecticGeometry family folder) | yes | hyperplane distributions, local contact forms and coorientations |
| §4.5 | ComplexKahlerGeometry §1.2 | yes, on main | yes | holomorphic submanifolds |
| §4.5 | ComplexKahlerGeometry §3.4 | yes, on main | yes | analytic germs and singular loci |
| §4.6 | ComplexKahlerGeometry §3.4 | yes, on main | yes | analytic germs, singular loci |
| §4.6 | ComplexComparisonPartII §C-1.1 | yes, on main | yes | complex spaces |
| §4.6 | ComplexComparisonPartII §C0.1 | yes, on main | yes | coherent modules |
| §4.6 | ComplexComparisonPartII Layer C0 (the added section, §C0.8) | unit read | yes | resolution of a representative of a reduced germ |
| §4.6 | ComplexComparisonPartII Layer C1 (the added section, §C1.10) | unit read | yes | coherence of `R^q f_* F` for proper `f` |
| §4.6 | ComplexComparisonPartII §C0.5 | yes, on main | yes | the exchange map for higher direct images; last Check only |
| §4.6 | ComplexComparisonPartII §C1.9 | yes, on main | yes | proper coherent GAGA; last Check only |

Each row above was opened again in this pass at the supplier's head (its heading and the notions used read there); the section check below resolves all of them at this head.

## Verified sound

- 12 declarations read; 31 README sections and 3 addition units read whole; about 60 Checks and worked values recomputed (tables above); 14 locators opened in this pass (HL73 Definition (1.1.3), Example (1.1.4), Theorem (1.2.1) and the remark after its proof, Lemma (1.3.3); BM88 Lemma 6.3 on printed p. 33; Sea19 Theorems 3.1, 3.2, 4.1, 4.2, Example 6.1 and the paragraph on finite CW type after it; PP16 Propositions 3.11 and 3.12, Definition 3.31 and the paragraph after it, the remark after Definition 2.41; CNPP06 proof of Proposition 3.8; KS12 (2.1.2) and Proposition 2.1.3; GS26 Definitions 3.3 and 3.6 with §3.2); 16 supplier citations opened (table above).
- Additions: §C-1.6, §C0.8 and §C1.10 take the next free ids of their layers on main (which end at C-1.5, C0.7 and C1.9), in heading form; the supplier's README names none of the three ids; each has a needs line, no record line and no gap; no other open pull request or board package adds these ids.
- Ownership: the Kobayashi pseudodistance, the Shilov boundary of a function algebra, microdifferential operators, Oka manifolds, bounded symmetric domains, Kohn type, Milnor fibrations, Thom stratifications, real curve selection and the analytic factorization of surface modifications have no other owner on main or at the open heads listed for this pass; the Milnor fibre is cited from DonaldsonThomasTheoryDictionary §0.3.
- Policy: the pull request changes only the package folder (README, `Suggested.lean`, `additions.json`, three units, `metadata.toml`, `sources.toml`, reports). No `set_option`, no `lemma` declaration, no machine path, no pull-request number and no process narrative in the README, the Lean file or the units.
- Dependency check:

      depcheck: 121 roadmaps, 557 edges, 0 problem(s)

- Section check (the pull-request sign of the first line written out):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (pull request 6898 at b885610)
      sections: 0 finding(s) against 508646bf7439 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Filed text: 29 sections compared (the 29 definitions of board issue 41464, with its rules and its "Builds on" list); departures: none. The three targets added by the round-1 repair (Thom stratifications, curve selection, factorization of modifications) are additions beyond the filed text, true and sourced; the filed Check "all brackets vanish" for the Levi-flat hypersurface is carried in its true form (the frame has vanishing brackets), as the filed text's own rule on false Checks allows.

## Not verifiable

- BG77, GR84 and SKK73 are uncertified: their locators were not opened.
- That `E_X(0)` is a Noetherian sheaf of rings by the route of §1.4: its source is SKK73.
- The Lean file was not elaborated in this pass (no build is allowed); the elaborated types recorded for this head were compared instead.
- The venues of the arXiv-read sources were not opened at publishers' pages.

## Questions for the author

- Kashiwara's theorem in §1.6 is stated "on every complex contact manifold", and Conventions 1 imposes neither Hausdorffness nor paracompactness, while the gluing statement of §1.5 it rests on assumes a paracompact base (KS12 Proposition 2.1.3, whose text points to another construction for non-paracompact spaces). Is the theorem meant under the hypotheses of §1.5, or by the other construction? I could not check the general case in PS04 or GS26, which fix no such convention.

## Source issues

- **Error** in PP16 at Proposition 3.12, printed page III–20: the source says every proper modification of smooth surfaces has a (−1)-curve in its exceptional locus and is a composition of point blow-ups; it should exclude biholomorphisms from the first claim and assume a compact exceptional locus (finitely many centres) for the second; affects a stated result.
- **Misprint** in Sea19 at Theorem 4.2, printed page 13: the source says the tube is cut out by the open ball, and then that its fibres are compact and must be restricted to the open ball; it should be the closed ball in the statement; affects a stated result.

## For the human reviewers

- MilSVI is the author's notes on his own page; the manifest records it as `open-repository` (`sources.toml`, entry `MilSVI`). It carries the definitions of §§3.2–3.3 beside Kim25.
- Dem20, CJ21 and AAF16 are cited as arXiv preprints (README references); Shilov's theorem and Milnor's theorems are cited through CJ21 and Sea19, with no entry for Shilov's or Milnor's own text.
- GS26 and KLMM26 are given with Duke Math. J. volume 175 (2026) as filed; no venue was opened at a publisher's page in this pass.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3665beb74d6422b5f43cc5f97d65a342bb38b1bc", "job": "RT-SeveralComplexVariablesDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
