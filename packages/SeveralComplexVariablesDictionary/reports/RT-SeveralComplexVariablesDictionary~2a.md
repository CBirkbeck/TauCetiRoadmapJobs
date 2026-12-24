<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44756#issuecomment-8046536003 -->
Red team round 2 pass a (claude) of 3665beb

Verdict: needs_changes

**Source independence:** 8 further passages compared with 6 sources (HL73, BM88, PP16, Kus24, Sea19, SX25), none reproduces a source's sentence; the closest are two definitions that keep the source's list of hypotheses, the condition `(a_f)` of §4.3 (HL73 Definition (1.1.3), HL73 line 174) and the Oka property of §2.6 (Kus24, after Definition 2.2); largest share GS26, 37 of 183 citations of a source key in the body; contents compared with GS26 (§§1.1, 3.1–3.6, 4.1–4.2 against §§1.1–1.10): independent, as in round 1 (half-twists, algebroids and quantized contact transformations stand before the modules here and after them there; §§1.4–1.5 come from PS04 and KS12; Layers 2–4 do not come from GS26).

**Research link:** Layer 1 is the vocabulary of Gunningham–Safronov (2026) and of Kashiwara's algebroid (Polesello–Schapira 2004); Layer 2 of Kusakabe (2024) and Bera–Verma (2024); Layer 3 of Kim (2025) and Savale–Xiao (2025); Layer 4 of Konno–Lin–Mukherjee–Muñoz-Echániz (2026) and Fernández de Bobadilla–Pełka (2024). Rests on the README's Downstream consumers and the texts opened.

**Scope:** mainstream mathematics — several complex variables; headline targets in Polesello–Schapira (IMRN 2004), Kashiwara–Schapira (Astérisque 345, 2012), Seade (Bull. AMS 56, 2019), Popescu-Pampu (Winter Braids Lect. Notes 3, 2016), Demailly and Choi–Jung (arXiv, recalling Kobayashi and Shilov). Venues from the README's references; arXiv texts read, no publisher's page.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The second elementary fact of §4.1, that the regular locus of `V` is `V ∖ {0}` near `0`, is false for `n = 0`

   An implementer who states the two bullets of §4.1 as they stand proves the first and cannot prove
   the second. The first bullet is restricted ("For `n ≥ 1`, `f` is reduced … and `V` is singular at
   `0`", README line 1103); the second (line 1106) is not: "`V` has pure dimension `n` … and its
   regular locus is `V ∖ {0}` near `0`". The section admits `n = 0`: its definition asks only for
   `f(0) = 0`, `df(0) = 0` and `df ≠ 0` on a punctured neighbourhood, and §§4.3 and 4.4 use
   `f(z) = zᵏ` on `ℂ` "(`n = 0`)" as a Check. For `f = z²` on `ℂ`: `df = 2z dz` vanishes only at `0`,
   so `f` has an isolated critical point; `V = {0}` is a reduced point, a complex manifold of
   dimension `0`, so its regular locus (ComplexKahlerGeometry §3.4, the regular locus of the analytic
   set) is `{0} = V`, not `V ∖ {0} = ∅`. The pure-dimension half holds (`dim V = 0 = n`). For `n ≥ 1`
   the bullet is true, by the first bullet. Smallest repair: "`V` has pure dimension `n`, and for
   `n ≥ 1` its regular locus is `V ∖ {0}` near `0`; for `n = 0`, `V = {0}` is a point, regular as an
   analytic set, although `f = zᵏ` with `k ≥ 2` is not reduced". On `f = z²` the repaired sentence
   gives regular locus `{0}`, as computed; on the cusp (`n = 1`) it gives `V ∖ {0}`, as before.

**Summary.** One finding (S01, P2): the second elementary fact of §4.1 is false for `n = 0`, a case
the roadmap itself uses. One small correction (C01) and one format note (N01), neither blocking.
Every finding and correction of round 1 is repaired at this head, and no repair introduced an
error: the three new targets (Thom stratifications, curve selection, factorization of
modifications), the rewritten route of §4.3 and the four new Checks were recomputed and hold. The
twelve Lean declarations are true as typed on the instances tried; every supplier section cited
exists and states what is used; the dependency and section checks are clean.

Source independence: 8 further passages compared with 6 sources (HL73, BM88, PP16, Kus24, Sea19, SX25), none reproduces a source's sentence; the closest are two definitions that keep the source's list of hypotheses, the condition `(a_f)` of §4.3 (HL73 Definition (1.1.3), HL73 line 174) and the Oka property of §2.6 (Kus24, after Definition 2.2); largest share GS26, 37 of 183 citations of a source key in the body; contents compared with GS26 (§§1.1, 3.1–3.6, 4.1–4.2 against §§1.1–1.10): independent, as in round 1 (half-twists, algebroids and quantized contact transformations stand before the modules here and after them there; §§1.4–1.5 come from PS04 and KS12; Layers 2–4 do not come from GS26).

Research link: Layer 1 is the vocabulary of Gunningham–Safronov (2026) and of Kashiwara's algebroid (Polesello–Schapira 2004); Layer 2 of Kusakabe (2024) and Bera–Verma (2024); Layer 3 of Kim (2025) and Savale–Xiao (2025); Layer 4 of Konno–Lin–Mukherjee–Muñoz-Echániz (2026) and Fernández de Bobadilla–Pełka (2024). Rests on the README's Downstream consumers and the texts opened.

Scope: mainstream mathematics — several complex variables; headline targets in Polesello–Schapira (IMRN 2004), Kashiwara–Schapira (Astérisque 345, 2012), Seade (Bull. AMS 56, 2019), Popescu-Pampu (Winter Braids Lect. Notes 3, 2016), Demailly and Choi–Jung (arXiv, recalling Kobayashi and Shilov). Venues from the README's references; arXiv texts read, no publisher's page.

## Round 1: repairs verified

| round-1 remark | state at this head | witness |
|---|---|---|
| pass a F01 and pass b F01 (P2): the routes of §4.3 and §4.6 rest on unowned classical inputs | repaired | §4.3 now opens with the targets "**Thom stratifications.**" (README lines 1170–1182) and "**Curve selection.**" (lines 1183–1191); its route ends "are the first two targets of this section" (line 1232); §4.6 has the target "**Factorization of modifications of surfaces.**" (lines 1337–1350) and its route cites "the factorization above" (line 1363). The *Needs:* line of §4.3 lists `AlgebraicTopologyPartII §§16.1a and 16.1e` and `RealAnalyticGeometry §1.0` (lines 1261–1263). Both sections exist on main and state what is used (table below). |
| pass a C01: docstring says the pins have no holomorphic cotangent bundle | repaired | `Suggested.lean` lines 47–51: "The pins have the cotangent bundle of a manifold (Tau Ceti's `TauCeti.CotangentBundle` …), but no projectivization …"; the declaration is in `TauCeti/Geometry/Manifold/VectorBundle/Cotangent/Basic.lean`. |
| pass a C02: Bergman kernels not in the list of what is left to others | repaired | line 1470: "Bergman spaces and Bergman kernels are SingularHermitianMetricsAndL2Methods §3.6"; that heading exists on main ("3.6 Bergman spaces and Bergman kernels"). |
| pass a C03: Layer 3 Dependencies names the unit disc for §3.1 | repaired | lines 1082–1084: "§3.1 uses … Mathlib's holomorphic maps on open sets and open subsets. §§3.2–3.3 use …, and §3.2 Mathlib's unit disc." |
| pass b C01: attribution of the conic structure | repaired | line 1139 and the docstring of `conicStructure`: "Milnor for an isolated singular point, Burghelea–Verona in general". |
| pass b C02: Kim25 and the Shilov boundary | repaired | lines 952–953 ("use the name for the closed boundary orbit") and the last Check of §3.5 (lines 986–991), which now proves that each `Z` with `Z*Z = 1` is a peak point; recomputed below. |
| pass b C03: lisse clause in §1.8 | repaired | third bullet of §1.9 (lines 497–499); §1.8 keeps only a pointer in prose, and its *Needs:* line does not list §1.9, so no cycle. |
| pass b C04: §1.6 needs §1.1 | repaired | line 372: "*Needs:* §§1.1–1.5". |
| pass b C05: FdBP24 locator | repaired | line 1300: "Question 1.2 and the definition after it". |
| pass b C06: division by zero in the polydisc route | repaired | lines 837–838 and 852: "if `a = 0`, then `b = 0` as well and the constant map `0` serves". |
| pass a N01, pass b N02: layer-form *Needs:* citations of the three added sections | unchanged, as both notes asked | carried as N01 below. |

## C01 — The curve selection target of §4.3 has no locator at a statement of it, although a source already in the manifest states it

The target is cited (README lines 1186–1189) to places that name or apply the lemma (Sea19 §§3–4,
the proof of CNPP06 Proposition 3.8) and to BM88 Lemma 6.3 (1), which is the one-dimensional case
under a local connectedness hypothesis; a reader looking for the statement at the generality of the
target finds it at none of them. HL73, cited two bullets above for Theorem (1.2.1), states it:
Lemme (1.3.3), the "lemme des petits chemins", printed p. 325 (HL73 lines 326–338), for a
semianalytic set `E` and a point `x` of its closure, with a real analytic path on `[0, ε)` starting
at `x` and lying in `E` for positive times, reduced there to Milnor's proof. Add "HL73 Lemme
(1.3.3)" to the citation of the target and to the HL73 entry of the manifest. HL73 Théorème
(1.3.2) on the same page also gives the absence of critical values of a function on a stratified
analytic set off the value at the point, which the Thom-stratification target takes from
DonaldsonThomasTheoryDictionary §0.3; that citation is right as it stands.

## N01 — The four layer-form *Needs:* citations of the added sections

§§2.1, 2.2, 2.6 and 4.6 name `ComplexComparisonPartII Layer C-1 / C0 / C1 (its section on …)`; they
become `§C-1.6`, `§C0.8` and `§C1.10` at the port, when the units stand in the supplier. Settled in
round 1; no change now.

## The pass: Suggested.lean declarations

| declaration | context | instances tried, values on each side | result |
|---|---|---|---|
| `HolomorphicDiscChain` | explicit `E`, `M`, `[ChartedSpace E M]`; `Fin (k + 1)` discs | `k = 0`: `link` ranges over `Fin 0`, only `start` and `finish` remain; no chain with no disc exists | intended object |
| `kobayashiPseudodist` | value in `ℝ≥0∞`; `TauCeti.hyperbolicDist z w = Real.artanh (pseudoHyperbolicExpr z w)` at the pin | no chain: `⨅` over an empty type is `⊤`; `p = q`: constant disc, `a = b = 0`, `ofReal (artanh 0) = 0`; each summand `≥ 0` on the disc, so `ofReal` of the sum is the sum | matches §3.1 |
| `isGreatest_kobayashiPseudodist` | no manifold axiom needed | member: one-disc chain gives `d(f a, f b) ≤ ofReal ρ(a, b)`; symmetry by reversing a chain; triangle by concatenating (`k₁ + k₂ + 2` discs); bound: `δ(p, q) ≤ Σ δ(fᵢaᵢ, fᵢbᵢ) ≤ Σ ofReal ρ`; two-point discrete `M`: `d = ⊤` off the diagonal and `δ = ⊤` is admissible | true |
| `kobayashiPseudodist_map_le` | `F` holomorphic on all of `M` | `F = id`: equality; `F = z²` on `Δ`: `artanh(1/4) = ½ log(5/3) ≈ 0.2554 ≤ ½ log 3 ≈ 0.5493`; `F` constant: `0 ≤ d` | true |
| `kobayashiPseudodist_polydisc` | sup-norm unit ball of `Fin n → ℂ` as an `Opens` | `n = 0`: one point, both sides `0` (`⨆` over `Fin 0` is `⊥`); `n = 1`: `d_Δ = ρ`; `n = 2`, `z = 0`, `w = (1/2, 1/3)`: disc `ζ ↦ (ζ, 2ζ/3)` gives `ρ(0, 1/2) = ½ log 3`, first projection gives the same lower bound | true |
| `IsClosedBoundary`, `shilovBoundary` | any `A ⊆ C(K, ℂ)` | `K = ∅`, `1 ∈ A`: no `S` qualifies, `⋂₀ ∅ = univ`; two points with constants: `{x}`, `{y}` qualify, `∅` does not | real bodies; both controls are README Checks |
| `isClosedBoundary_shilovBoundary` | `CompactSpace`, `T2Space`, `Nonempty`, `A.SeparatesPoints` all in the signature | disc algebra: `T`; without `Nonempty` or without separation, false by the row above; non-closed `A`: a closed boundary of `A` is one of its closure (uniform limits keep `sup_S = sup_K`, and `S` is compact) | true |
| `boundedDomainAlgebra` | any `D`; three fields proved | `D` open: functions continuous on `D̄` and holomorphic on `D` | real body |
| `shilovBoundary_boundedDomainAlgebra_subset_frontier` | `1 ≤ n`, open, connected, bounded | `n = 0`, `D = {0}`: frontier `∅`, Shilov boundary `{0}`, so `1 ≤ n` is needed; `Δ`: `T ⊆ T`; frontier nonempty since `D` is a proper nonempty open subset of connected `ℂⁿ` | true |
| `conicStructure` | `g i` analytic at `0` only, `ε ≤ ε₀` | `k = 0`: `V` and the cone are the whole ball, `Φ = id`; `N = 0`: sphere empty, both sides `{0}` through the disjunct `x = 0`; node `xy = 0`: two discs, already radial | true |
| `milnorFibre_finiteCWType` | `ε` before `δ₀`, `δ ≠ 0` | `f` constant: fibre empty, the empty CW complex; `f = z₀ + c`: an open ball; `f = zᵏ` on `ℂ`: `k` points for `|δ| < εᵏ` | true |

The elaborated types recorded for this head were compared with the README statements one by one:
none lost a hypothesis, and the repair changed docstrings only. No Lean was run in this pass.

Headline theorems of the Summary: Kashiwara's theorem and the symbol calculus (not statable; named
in the module docstring with the missing carriers); the three Kobayashi statements (stated);
Shilov's theorem and `∂A(D) ⊆ ∂D` (stated); the conic structure and finite CW type (stated); the
diffeomorphism type of the Milnor fibre, the fibration theorems and the geometric genus (not
statable; named). No declaration is padding: none follows from one library lemma or restates a
definition.

## The pass: README statements new or changed since round 1, and a second computation of the rest

| statement | instances tried, values computed | result |
|---|---|---|
| §4.1 bullet 2 (regular locus) | `f = z²`, `n = 0`: `V = {0}`, regular locus `{0}`, `V ∖ {0} = ∅`; cusp, `n = 1`: `V ∖ {0}` | false at `n = 0`: S01 |
| §4.1 bullet 1 | `f = g²h`: `df = g(2h dg + g dh)` vanishes on `{g = 0}`, of dimension `n ≥ 1` | true for `n ≥ 1`, as stated |
| Thom stratifications (§4.3) | `f` constant: strata `{x}`, `W ∖ {x}`, `(a_f)` vacuous; `f = z₀` on `ℂ²`: `{0}`, `V ∖ {0}` (a punctured disc, connected), `W ∖ V` (connected), level planes `{v₀ = 0} ⊇ T V`; `n = 0`, `f = zᵏ`: `{x}`, `W ∖ {x}`; refinement keeps `(a_f)` since `T_yS` only shrinks, so HL73 (1.2.1) with Whitney's refinement gives (b) too, as the remark after its proof says (HL73 lines 299–300) | true |
| Check on `x² + y² − 2xz²` | `f = (x − z²)² + y² − z⁴`, critical only at `0`; at `(t², 0, t)`: `f = −t⁴`, gradient `(0, 0, −4t³)`, level plane `{v_z = 0} ∌ ∂_z`; at `(0, 0, z₀)`: gradient `(−2z₀², 0, 0)`; agrees with HL73 Example (1.1.4) | ✓ |
| Curve selection (§4.3) | `a ∈ A`: constant arc; `A = (0, 1)`, `a = 0`: `p(s) = s`; cusp `v² = u³`, `v > 0`: `u` of order `k` forces `v` of order `3k/2`, `k` even, `p′(0) = 0` | true; an immersed variant is false, as the Check says |
| Route: spheres transverse to strata | critical set of `ρ₀|S` semianalytic at `x`; along an arc in it `(ρ₀ ∘ p)′ = dρ₀(p′) = 0`, so `ρ₀ ∘ p ≡ 0`, against `p(s) ≠ x` | ✓ |
| Route: the two-stratum set over `I` | fibre over `r` is `F_δ ∩ B̄_r`, compact in `W`; on the boundary `{ρ₀ = r²}` the tangent vectors satisfy `dρ₀(v) = 2r dr`, and `dρ₀|F_δ ≠ 0` there, so `dr ≠ 0` | proper, a submersion on both strata; §16.1e applies |
| Route: chart independence | a critical point of `ρ_t|S`, `0 < t < 1`, makes `dρ₀|S` and `dρ₁|S` negative multiples or both zero; `ρ₁ = |Az|²` on a line: `ρ₁ = c ρ₀`, `c > 0` | ✓ |
| Factorization (§4.6) | `u = id`: no blow-up; empty exceptional locus: proper local biholomorphism of degree `1` (the image of the nowhere dense analytic set has dimension `≤ 1`); blow-ups at `(k, 0)`, `k ∈ ℕ`: locus not compact, not a finite composite; exceptional locus is the zero set of the Jacobian, pure of dimension `1`, each component contracted (Zariski's main theorem on the smooth target) | true; compactness needed and present |
| Check on the order of blow-ups | `E₁′² = −1 − 1 = −2`, `E₂² = −1` | ✓ |
| Independence of `p_g` (route) | exceptional loci closed in the compact fibre over `x`, hence compact; `R¹π₃_*𝒪 = R¹π₁_*(b_*𝒪) = R¹π₁_*𝒪` from `b_*𝒪 = 𝒪`, `R¹b_*𝒪 = 0` | ✓ |
| `S_{p,q,0}` peak functions (§3.5) | `tr(Z*W) = q` for a contraction forces `Z*W = 1`; then `‖Wv‖² = ‖v‖² + ‖(1 − ZZ*)Wv‖² ≤ ‖v‖²` gives `W = ZZ*W = Z`; `q = 1`: `(1 + ⟨w, z⟩)/2` | ✓ |
| Polydisc route, `a = 0` | `z_j = w_j` for the largest coordinate distance gives `z = w`, both sides `0` | ✓ |
| §1.9 orders | `∂_x x`: subprincipal `1 − ½ = ½`, field `−ξ∂_ξ` on `Λ̃`, kills `(dξ)^{1/2}`; `θ′ = −x∂_x − ½`: subprincipal `−½ + ½ = 0`, `θ′u = u/2`, `θ′∂_xu = (3/2)∂_xu` | ✓ |
| §1.10 | `u^a τ^j = ξ^a τ^{j−|a|} ↦ ℏ^{|a|−j}∂^a`; `ℏ^k∂^{2k}` has symbol `u^{2k}τ^k`; `Σ(k!)²u^k` diverges off `0` | ✓ |
| §1.5 first Check | `L ⊗ D_X` is a right `D_X`-module locally isomorphic to `D_X` with endomorphisms `D_X^L`, so `(D_X^L)⁺ ≃ D_X⁺` | ✓ |
| §1.7 holonomy comparison | `𝒪_X`: microlocalization `0`; `D_X`, `n = 1`: support `P*X` of dimension `1 ≠ 0`; `n = 0`: `P*X = ∅`, every module holonomic | ✓ |
| §2.6 third Check | `Ω` a point, `n′ = m`; the retraction is the identity near `K` | ✓ |
| §2.8 | `Fₙ(z) ∈ B(0, r)` gives `‖F_{n+j}(z)‖ ≤ Bʲ r`; `∏ j/(j + 1) = 1/(N + 1)` | ✓ |
| §3.4 | `(W − W*)/2i = (1 − Z*)⁻¹(1 − Z*Z)(1 − Z)⁻¹`; the ball is a tube over `{v > 2y²}`, not a cone, consistent with the last Check | ✓ |
| §3.6 sign | `[L, L̄] = 2(∂_{z₂} − ∂_{z̄₂})`, `∂ρ([L, L̄]) = 1 = ∂²ρ/∂z₁∂z̄₁`; in general `∂∂̄ρ(U, V̄) = −∂̄ρ([U, V̄]) = +∂ρ([U, V̄])` | `+`, as the README says |
| §3.7 | `Lρ = 0`; `[L, L̄] = 2k²|z₁|^{2(k−1)}(∂_{z₂} − ∂_{z̄₂})`; `k = 2`: `L(y₂) = 2i z₁z̄₁²`, `[L, L̄] = −8i|z₁|²T`, `L + L̄ = ∂_{x₁} + 4y₁|z₁|²T`, `[x₁T, L + L̄] = −T` | ✓ |
| §§4.2–4.6 Checks | `(t³)² + (−t²)³ = 0`, `r⁶ + r⁴ = ε²`; `χ = 1, k, 1 + (−1)ⁿ`; `|x|² + |y|² = (|u|² + |v|²)/2`; cone: `H¹ = H¹(E, 𝒪) ⊕ ⨁_{k ≥ 1} H¹(E, 𝒪(3k)) = ℂ` | ✓ |
| additions C-1.6, C0.8, C1.10 | `[z∂, z²∂] = z²∂`, `[∂, z²∂] = 2z∂`; `(2x∂_x + 3y∂_y)(y² − x³) = 6(y² − x³)`; `h¹(ℙ¹, 𝒪(−2)) = 1`, `h⁰ = 0`; `M = zM` and Nakayama; Čech `H¹ = 𝒪(ℂ)/ℂ` for the doubled line | ✓ |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conv. 3, 9; §§1.1, 1.2, 2.1, 2.3 | ComplexManifolds §§1.1, 7.1, 7.3, 7.5, Milestones 2 and 7 | yes (main) | yes | |
| §§1.1, 1.2, 3.6, 4.1, 4.2, 4.3, 4.5, 4.6 | ComplexKahlerGeometry §§1.2, 1.3, 3.4, 4.1 | yes (main) | yes | |
| Conv. 2; §§1.1, 1.2, 1.7, 4.2, 4.6 | ComplexComparisonPartII §§C-1.1, C-1.3, C0.1, C0.5, C0.6, C1.9, C5.1 | yes (main) | yes | §C-1.5 is named in §4.3 as the form not used |
| §§2.1, 2.2, 2.6 | ComplexComparisonPartII §C-1.6 | the unit this package adds; `C-1.5` is the last unit of its layer on main | yes | N01 |
| §4.6 | ComplexComparisonPartII §C0.8 | added unit; `C0.7` is the last on main | yes | N01 |
| §4.6 | ComplexComparisonPartII §C1.10 | added unit; `C1.9` is the last on main | yes | N01 |
| additions | ComplexComparisonPartII §§C-1.1, C-1.2, C0.1, C0.2, C0.6, C1.5, C1.6; ComplexKahlerGeometry §1.2; SchemeAndStackFoundations §2.1; ResolutionOfSingularitiesCharacteristicZero §7.5 | yes (main) | yes | |
| C-1.6 | ComplexKahlerGeometry §1.2 | yes (main) | yes: holomorphic implicit maps and holomorphic submanifolds | added unit of ComplexComparisonPartII |
| C0.8 | ComplexKahlerGeometry §1.2 | yes (main) | yes: holomorphic submanifolds | added unit of ComplexComparisonPartII |
| C0.8 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes (main) | yes: strong non-embedded resolution of quasi-excellent schemes | added unit of ComplexComparisonPartII |
| C1.10 | SchemeAndStackFoundations §2.1 | yes (main) | yes: `Sheaf.higherDirectImage` on sites | added unit of ComplexComparisonPartII |
| §§1.1, 1.7 | SpringerResolutionAndCharacteristicCycles §§8.1, 8.5, 9.4, 9.7 | yes (main) | yes | |
| §§1.2, 1.6 | WrappedFukayaCategoriesDictionary §10.3 | yes (main) | yes; `P*X` is a Check there | |
| §1.2; Conv. 4 | SchemeAndStackFoundations §5.4 | yes (main) | yes | |
| §§2.5, 2.6, 4.3 | RealAnalyticGeometry §§3.1, 1.0 | yes (main) | yes: §1.0 defines "semianalytic at `x`" with Boolean combinations | |
| §§3.2, 3.3 | BallQuotientsAndComplexHyperbolicLattices §2.1 | yes (main) | yes | |
| §4.2 | ContactGeometry §1.2 | yes (main) | yes | |
| §§4.1, 4.3 | DonaldsonThomasTheoryDictionary §0.3 | yes, at the head of the open pull request that adds it | yes: critical loci, local constancy on `Crit(f)_red`, the Milnor fibre | earlier in the merge order |
| §4.3 | AlgebraicTopology §7.1 | yes (main) | yes | |
| §4.3 | AlgebraicTopologyPartII §16.1a | yes (main) | yes: Whitney stratifications of a closed subset of a boundaryless manifold, condition (b) | `W` is closed in `W` |
| §4.3 | AlgebraicTopologyPartII §16.1e | yes (main) | yes: embedded form, proper on `A` and a submersion on each stratum; API: diffeomorphisms on each stratum | |
| §4.6 | JetSchemesAndArcSpaces §7.4 | yes (main) | yes: rational singularities by `R^i g_*𝒪 = 0` | |
| §4.6 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes (main) | yes | |
| Scope only | SingularHermitianMetricsAndL2Methods §3.6, MixedHodgeModulesAndIrregularHodgeTheory §4.2, CotangentLagrangian §1.2, ContactGeometry §§4.1 and 5.3, ShimuraVarieties §P.2, SteinFunctionAlgebras §0.2, LefschetzPencilsAndVanishingCycles §0.5, Completed/ConformalMapping §2.1 | yes (main) | named as boundaries | |

Mechanical checks, run at this head:

    depcheck: 121 roadmaps, 557 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610)
    sections: 0 finding(s) against 508646bf7439 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 12 (5 definitions, 7 theorems), all lines of `Suggested.lean`; no `set_option`,
  no `lemma`, no sorry'd data, imports by module.
- Targets read: all of the README (Conventions 1–11, §§1.1–1.10, 2.1–2.8, 3.1–3.7, 4.1–4.6, the
  scope, contracts and references) and the three addition units.
- Locators verified in this pass: 11 (HL73 Definition (1.1.3), Example (1.1.4), Theorem (1.2.1) and
  the remark after its proof; BM88 Lemma 6.3; PP16 Propositions 3.11 and 3.12, Theorem 2.40 and the
  remark on analytic germs; CNPP06 Proposition 3.8, proof; Sea19 §4, proof of Theorem 4.2; Kus24,
  the paragraph after Definition 2.2; SX25 (2.1) and (2.2)).
- Checks tested: every Check new or changed since round 1 (5), and those of the other sections listed in the table above, recomputed.
- Sibling citations checked: 51 section ids in 21 roadmaps, all present; those on *Needs:* lines state what is used (table above).
- Library names: every Mathlib and Tau Ceti declaration of the supplier contracts was found at the
  pins (`SheafOfModules.IsFiniteType` and `IsFinitePresentation` in
  `Mathlib/Algebra/Category/ModuleCat/Sheaf/`, `CategoryTheory.Pseudofunctor.IsStack`,
  `TauCeti.SemianalyticAt`, `TauCeti.FiniteCWType`, `TauCeti.eulerChar`, `TauCeti.hyperbolicDist`,
  `lieExp` in the root namespace, and the rest).
- Ownership: the three statements the repair placed in this roadmap (Thom stratifications, real
  curve selection, factorization of modifications) were searched by object on main and at the open
  heads; no roadmap states them (ComplexComparisonPartII §C-1.5 is the holomorphic curve selection,
  AlgebraicTopologyPartII §16.1a has no existence theorem for analytic sets). No open pull request
  changes this roadmap or adds the ids `C-1.6`, `C0.8`, `C1.10`.
- The package changes only its own folder; the additions are the three units, each at the end of
  its layer with the next free id, a needs line, no record line and no gap.
- Filed text: 29 sections compared, with the rules and the "Builds on" list of board issue 41464; departures: none (the rows `corrected: F03` and `corrected: C07` of the design repairs hold; the three targets added in round 1 stand beside the filed statements of §§4.3 and 4.6, which are unchanged).

## Not verifiable

- SKK73, GR84 and BG77 are cited by locator only; the route of §1.4 and the agreement of Kohn's
  type with Bloom–Graham's rest on the secondary locators (KV14 §4, SX25 §2).
- Hironaka's 1977 theorem on Thom stratifications was not opened; the target was checked against
  HL73 Theorem (1.2.1) with its closing remark and against Sea19's account.
- The factorization of proper modifications in the analytic category is stated in PP16 with a
  pointer to algebraic proofs; no analytic proof was opened.
- No Lean was run: the truth of the seven theorems was judged by hand and their elaboration by the
  recorded types.
- Journal data of the 2024–2026 articles were not checked at publishers' pages.

## Source issues

- **Misprint** in Dem20 at §1.A, (1.1′), printed page 7: the source says the length of a chain indexed from 0 to k is the sum of the Poincaré distances with indices 1 to k; it should be the sum over indices 0 to k; affects nothing.
- **Misprint** in Sea19 at Theorem 4.2, printed page 13: the source says the tube is cut out by the open ball and then that its fibres are compact; it should be the closed ball in the definition of the tube; affects nothing.
- **Error** in SX25 at (2.1): the source says the Levi form on (1,0) fields equals minus the ∂ρ-component of their bracket with the conjugate field; it should be plus that component, as `ρ = Re z₂ + |z₁|²` shows; affects nothing.
- **Misprint** in PP16 at Proposition 3.12, printed page III–20: the source says every proper modification of smooth surfaces has a (−1)-curve in its exceptional locus and is a composition of point blow-ups; it should exclude biholomorphisms and assume a compact exceptional locus for a finite composition; affects a stated result.

## For the human reviewers

- MilSVI is the author's notes on the author's own page and PP16 a HAL deposit of published lecture notes; both carry definitions (§§3.2–3.3, §4.6) and are recorded as certified in `sources.toml`.
- Dem20, CJ21, AAF16 and SY25 are cited as arXiv preprints in the README's references; the Kobayashi and Shilov headlines are cited through Dem20 and CJ21, with no entry for Kobayashi's or Shilov's own text.
- GS26 and KLMM26 are given with Duke Math. J. 175 (2026) as filed; no venue was opened at a publisher's page.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3665beb74d6422b5f43cc5f97d65a342bb38b1bc", "job": "RT-SeveralComplexVariablesDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
