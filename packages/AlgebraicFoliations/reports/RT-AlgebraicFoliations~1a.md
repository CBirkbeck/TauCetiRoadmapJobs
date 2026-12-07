<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26758#issuecomment-7487283831 -->
Red team round 1 pass a (claude) of 260211e

Verdict: accepted

**Source independence:** 16 passages compared with 9 sources, none shared (longest common run 8 words, a standard phrase on zero loci of codimension two); largest share druel2021, 15 of about 126 locators; contents compared with druel2021: independent (its §3 is touched by Layers 7–9 in a different order and scope, and Layers 0–6 and 10 have no counterpart there).

**Research link:** Layers 7–11 state the definitions and birational invariants used in the minimal model programme for foliations (McQuillan 2008; Cascini–Spicer 2021 and 2025; Druel 2021) and in reduction of singularities (Cano 2004; Cano–Roche–Spivakovsky 2014); Layers 1–3 are Seidenberg 1966 and Brown–Kuan 1972. Rests on the README summary and these texts.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; three small corrections and three format notes, none blocking. No finding (P1 or P2) was
found: every stated result, Check and worked example that I could recompute holds, every library
name resolves at the pins, every cross-roadmap citation resolves at the cited roadmap's current
text, and the dependency check is clean.

Dependency check (run on the package README against the merge order):

    depcheck: 50 roadmaps, 255 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

## C01 — The common denominator in the route of 2.3 has to clear mixed monomials, not only the powers of each element

In the route of 2.3 (the induction on the component index), `d'` is introduced as "a common
denominator of their powers and of the powers of `α`", and the text then asserts that
`d'·τ_δ(d')·(τ_δ(α) − α − δ_1(α)t − ⋯ − δ_{i−1}(α)t^{i−1})^p` has coefficients in `A`. Expanding the
power gives terms `τ_δ(α)^a · α^b · δ_1(α)^{c_1} ⋯ δ_{i−1}(α)^{c_{i−1}} · t^{…}`, so what is needed
is `d'·m ∈ A` for every monomial `m` in `α, δ_1α, …, δ_{i−1}α` together with `d'α^a ∈ A`; a `d'`
that only satisfies `d'α^n ∈ A` and `d'(δ_jα)^n ∈ A` separately does not give this (two factors
each need their own denominator). An implementer reading the sentence literally is stuck at the
expansion. Seidenberg's own sketch for `i = 2` uses a higher power of `d` for exactly this reason
(seidenberg1966 lines 257–258, where the fourth power of the denominator appears). The smallest repair: "let `d_0, d_1, …, d_{i−1}` be denominators of the
powers of `α, δ_1α, …, δ_{i−1}α` and `d' = d_0 d_1 ⋯ d_{i−1}`, so that `d'·m ∈ A` for every monomial
`m` in these elements". With this `d'` the displayed element lies in `A⟦t⟧` and its lowest
coefficient is `d'²(δ_iα)^p` at `t^{ip}`, as stated. The theorem itself is unaffected.

## C02 — In the Examples of Layer 3, the reason given for "3.2 never applies on the cone" is about the wrong ring

The paragraph on the quadric cone `xz = y²` says that every derivation preserves the maximal ideal
of the vertex, citing 9.3, "so 3.2 never applies there". Section 9.3 is about `k`-derivations of a
finitely generated `k`-algebra, whereas 3.2 is about (ℤ-)derivations of the complete local ring,
here the completion at the vertex, which has many derivations that do not come from the coordinate
ring. The conclusion is true, and the second half of the same sentence is the actual proof (a
splitting `O = O_1⟦x⟧` would make the singular locus of the completion at least one-dimensional).
Would read correctly as: "no derivation `D` of the completion `Ô` at the vertex has `D(x)` a unit
for an `x ∈ m`: by 3.2 a splitting `Ô = O_1⟦x⟧` would make the singular locus of `Ô` at least
one-dimensional, while the vertex is an isolated singularity; for the `k`-derivations of the
coordinate ring this is also the invariance of the non-smooth locus (9.3)".

## C03 — "AlgebraicFoliations, Part II" and the downstream roadmaps are written as if they existed

"Downstream consumers" says that a second part "builds on Layers 4, 9 and 11" and that other
roadmaps "start from" and "use" named layers, and "Scope and ownership" says that the singularity
theory "belongs to *AlgebraicFoliations, Part II*, which starts where this roadmap stops". No such
roadmap is on main, in an open pull request or among the board's packages (I searched all three for
"foliation"; the only hits are FoliationCStarAlgebras and the manifold foliations of
GeometricTopology), so a reader looking for the owner of, say, Seidenberg's reduction theorem finds
nothing. Say that this material is outside this roadmap and planned ("would build on", "a planned
second part would contain"); the paragraph already names what the planned part still needs that
nobody owns (the formal intersection multiplicity of plane curve germs and Noether's blow-up
formula), which is the right content and stays.

## N01 — `coefficientJacobian` is declared over a field while 4.1 sets `k` a ring

Section 4.1 takes `k` a ring and 4.2 defines the coefficient Jacobian for `R = k⟦x⟧` without
changing that; the Lean definition has `[Field k]`. Its only use (5.2) is over a perfect field, so
nothing is wrong; either say "for a field `k`" in 4.2 or relax the binder to `[CommRing k]`.

## N02 — The letter `p` is an exponent in the routes of 2.1 and 2.3, beside Checks about characteristic `p`

In 2.1 and 2.3 `p` ranges over all natural numbers (`dα^p ∈ A` for all `p`), and the next
subsection's Checks use `p` for the characteristic. Another letter for the exponent would avoid a
misreading of `(E(α) − α)^p` as a Frobenius power.

## N03 — 9.4 states its hypothesis as "let `X` be integral" only

Every other section of Layer 9 says "integral and locally of finite type over `k`", which is what
`T_X(U)` of 7.1 needs; 9.4 uses `T_X(U)` and lists 7.1 under *Needs*, so the hypothesis is implied
but not written.

## The pass: Suggested.lean declarations

I did not elaborate anything (no Lean command is permitted in this pass); I compared the elaborated
type of each of the 12 declarations, as supplied with the package, with its README statement, and
found no lost binder and no difference of generality other than N01.

| Declaration (section; context in its own binders) | Instances tried, values on each side | Result |
|---|---|---|
| `IsHigherDerivationStable` (L1; `CommRing A`, `τ : A →+* A⟦X⟧`) | `A = 𝔽_p[x]`, Taylor `τ(P) = P(x+t)`, `I = (x^p)`: `coeff p (τ x^p) = 1 ∉ I`, so false; `ℚ[x]`, `τ = exp(t·x²d/dx)`, `I = (x)`: `D(x) = x² ∈ I`, true. Wrong model "only `coeff 1`" would accept `(x^p)`; the `∀ n` excludes it | sound |
| `stable_associatedPrimes_and_primaryDecomposition` (L1; Noetherian, `hτ` constant coefficient) | `A = 0`: no primes, `t = ∅`; `I = ⊤`: associated primes empty, `t = ∅` with `inf = ⊤`; `k[x,y]`, `D = x∂_x+(x+y)∂_y`, `I = (x²,xy)`: `D(x²) = 2x²`, `D(xy) = 2xy+x²`; primes `(x)`, `(x,y)` stable; `(x)∩(x,y)²` stable, `(x²,y)` not (`D(y) = x+y`); `Submodule.associatedPrimes` is "prime and `= √(I : x)`", equal to Ass(`A/I`) for Noetherian `A` (Mathlib `Submodule.isAssociatedPrime_iff`) | sound; route recomputed (`P_i ⊆ P_j ⊆ P_i`; `Q_i = (I+P_iⁿ)^{A∖P_i} ⊆ q_i`) |
| `derivation_mem_completeIntegralClosure` (L2; domain, `Algebra ℚ A`, `IsFractionRing`, `D : Derivation ℤ K K`) | `A = K`: closure is `K`; cusp `k[t²,t³]`, `D = t·d/dt`: `D(t) = t`; char `p` curve `y^p = x^p+x^{p+1}`: `(y/x)^p = 1+x`, `D(y/x) = 1/x` not integral, excluded by `Algebra ℚ A`; coefficient of `t^n` in `d·E(d)(Eα−α)^n` is `d²(Dα)^n` | sound |
| `higherDerivation_mem_completeIntegralClosure` (L2; no characteristic hypothesis) | same curve: no higher derivation with first component `D` preserves `A`, consistent; lowest coefficient `d'²(δ_iα)^n` at `t^{in}` with `d'` as in C01 | sound |
| `exists_powerSeries_equiv_of_higherDerivation` (L3; local, Noetherian, `IsAdicComplete m`) | `O` a field: `x = 0`, `coeff 1 (τ 0) = 0` not a unit, vacuous; `k⟦x,y⟧`, `τ(x) = x+t`, `τ(y) = y+t²`: `τ_x(y) = y+x²`, `O_1 = k⟦y+x²⟧`, `y = (y+x²) − x²`; `τ_x` idempotent with kernel `xO`; Brown–Kuan Example 3 (`δ_1(x) = 0`, `δ_2(x) = 1`, char 2) excluded by `h₁` | sound |
| `exists_powerSeries_equiv_ker_derivation` (L3; `Algebra ℚ O`) | `k⟦x,y⟧`, `D = (1+x)∂_y`, parameter `y`: `ker D = k⟦x⟧`; `D'(τ_x a)` telescopes to `0`; char `q` example of Brown–Kuan (`a_0^q a_q = 1` with `a_0 ∈ m`) excluded by `ℚ ⊆ O` | sound |
| `existsUnique_formalJordanDecomposition` (L4; perfect `k`, `hres`, `hD`) | `j = 0`: quotient zero, both conditions trivial; `j = 1` gives `D_S(m), D_N(m) ⊆ m`; `(x+y)∂_x+y∂_y`: `x∂_x+y∂_y` and `y∂_x`; `x∂_x+(2y+x²)∂_y`: `x∂_x+2y∂_y` and `x²∂_y`, bracket `(2·1−2)x²∂_y = 0`; `x²∂_x`: `D_S = 0`. Uniqueness: Jordan–Chevalley uniqueness on each `O/mʲ` (commuting parts) and `⋂ mʲ = 0` | sound |
| `coefficientJacobian` (L4) | `D = y∂_x`: entry `(x,y) = 1`; matrix of `D̄` in `(x̄,ȳ)` has it at `(y,x)`: transpose, same characteristic polynomial | sound |
| `exists_formalCoordinates_poincareDulac` (L5; perfect `k`, `hD`, `hsplit`) | `n = 0`: trivial; `x∂_x+(3y+x²)∂_y`: `φ(y) = y+x²`, `D(y+x²) = 3(y+x²)`, `μ = (1,3)`, `N = 0`; node `(1,2)`: `N = c·x²∂_y`, `⟨(2,0),μ⟩ = 2 = μ_2`; rotation over `ℝ`: charpoly `X²+1` does not split, excluded; `P = 0` in the resonance clause cannot occur since `N = φ⁻¹Dφ − S` preserves `m`; `φ⁻¹Dφ(x_i) = φ⁻¹(D y_i)` matches `D(y_i) = μ_i y_i + N(x_i)(y)` | sound |
| `fittingIdeal_kaehlerDifferential_stable` (L9; field `k`, `FiniteType`) | cusp over `ℚ`: `Fitt_1 = (x²,y)`, `∂ = 2x∂_x+3y∂_y`: `4x²`, `3y`; char 3: `Fitt_1 = (y)`, `2y·D(y) = 0` so `D(y) = 0`; char 2: `Fitt_1 = (x²)`, `D(x) = 0`; `j >` number of generators: unit ideal. General argument recomputed: `D(v) = ∇v − Mv` coordinatewise, the `∇` terms are minors of relations and `Σ_c det_S(…, Mv_c, …)` is the `ε`-coefficient of `det_S((1+εM)V)`, a combination of minors of the same columns by Cauchy–Binet; no characteristic used | sound |
| `logDerivations` (L10; `CommRing k`) | `h = xy`: `x∂_x(xy) = xy ∈ (h)`, `∂_x(xy) = y ∉ (h)`; variant "`∂h = 0`" excludes `x∂_x` | sound |
| `free_logDerivations_iff` (L10; `CharZero k`, local, `EssFiniteType`, `FormallySmooth`, basis `b`, `h ≠ 0`, `(h)` radical) | `h = 1`: module is everything, free, `v = b` has determinant `1`, associated to `h`; `O = k`, `n = 0`: empty determinant `1`, `h` a unit; cusp: `det(E,H) = 6x³−6y² = −6h`; `h = xy`: `det(x∂_x,y∂_y) = xy`; `𝔽_p(s)`, `h = x^p−s`: `d/dx` logarithmic with determinant `1 ∉ (h)`, excluded by `CharZero`; a basis has determinant dividing `hⁿ`, in `(h)`, of order one along each `h_i` | sound |

## The pass: README targets

| Target | Instances and values | Result |
|---|---|---|
| Conventions | `[∂_x, x∂_x](x) = 1`; `(x+t)²` gives `δ_2(x²) = 1`; `𝔽_p(s)[x]/(x^p−s)`: `dim = 0`, `Ω = K·dx`; `ℙ¹`: `∂_x = −u²∂_u`, `K_F = −2[∞]` | sound |
| 0.1 | values as in row 2; `(aD)(I) = aD(I)`; colon: `aD(y) = D(ya) − yD(a)`; saturation: `s²D(a) = sD(sa) − saD(s)` | sound |
| 0.2 | `1 = D(y²) = 2yD(y)`; completion of `d/dx` on `k[x]` at `(x)` is the formal derivative; uniqueness from continuity and density | sound |
| 0.3 | `∂/∂x(y) = 3x²/(2y) = 3t/2`; `d(t^p) = 0`; `d/dt = 3t²∂/∂y` | sound |
| 1.1 | composite components `Σ δ_i∘δ'_j`; inverse recursion from `Σ_{i≤n} δ_iδ⁻¹_{n−i} = 0`; Taylor `δ_p(x^p) = 1`, `δ_1(x^p) = 0` | sound |
| 1.2 | minimal prime `P = √(J^{A∖P})` checked by localising at `P`; `ℚ[x]`, `x²d/dx`: `D(x³) = 3x⁴` | sound |
| 1.3 | `ℤ/4`: `2+t` = nilpotent + `t·1`; unit plus commuting nilpotent argument `aᵏb = (−n)ᵏb` | sound |
| 1.4 | row 2 | sound |
| 2.1–2.3 | rows 3–4; conductor of the cusp `t²k[t] = (t²,t³)A`; char 2: `D(t) = t⁻²` gives `D(t²) = 0`, `D(t³) = 1` | sound (C01) |
| 3.1–3.2 | rows 5–6; cone: `(∂_y + (2y/x)∂_z)(xz−y²) = 0` | sound (C02) |
| 4.1 | `y_2 − y_1 = x_1²`, Jacobian `[[1,1],[1,1]]` | sound |
| 4.2 | row 8; `x∂_x+(2y+x²)∂_y`: `diag(1,2)` | sound |
| 4.3 | `k[x]/(x³)`, `D = x d/dx`: `D²(x²) = 4x²`, `2D²(x)x = 2x²`; `(x+x²)d/dx`: `D(x²) = 2x²`, eigenvalues `0,1,2` | sound |
| 4.4 | row 7; resonances of `(1,3)` in degree two: none in char 0; char 3 `λ = (1,0)`: `xy∂_x`, `y²∂_y`; char 5: `y²∂_x` (`6 = 1`) | sound |
| 5.1–5.2 | row 9; `[S, x^P∂_i] = (⟨P,λ⟩−λ_i)x^P∂_i`; `λ = (1,−1)`: `(xy)^m x∂_x`, `(xy)^m y∂_y` | sound |
| 6.1–6.2 | `O²/O(x,0) = k[x]/(x) ⊕ k[x]`; `O²/O(x,y) ≅ (x,y)` by `(a,b) ↦ ay−bx`; `(M∩W)_f = M_f∩W` | sound |
| 7.1 | cusp: `t⁻¹A ∩ t⁻²A = t·k[t]` | sound |
| 7.2–7.4 | `[∂_x, ∂_y+x∂_z] = ∂_z`; `[aD,bE] = ab[D,E]+aD(b)E−bE(a)D`; `[aD,bD] = (aD(b)−bD(a))D` | sound |
| 7.5 | toric chart: `u = x^{n+1}y⁻¹`, `v = x⁻ⁿy`, `x = uv`, `y = uⁿv^{n+1}`, `dx∧dy = uⁿv^{n+1}du∧dv`, order `−n` along `V(u)` | sound |
| 8.1 | `ω = x dy`: `dω(∂_x,∂_y) = 1`; `ω = dz−y dx`: `ω∧dω = dz∧dx∧dy`, `[∂_y, ∂_x+y∂_z] = ∂_z` | sound |
| 8.2–8.4 | `(T/F)^{∨∨∨} = (T/F)^∨`; `(y dx−x dy)(x∂_x+y∂_y) = 0`; `d(y/x) = (x dy−y dx)/x²`; `D∘φ^* ∈ K(Y)⊗F_η` iff `D` kills `dφ^*W` | sound |
| 9.1 | `∂_x(x) = 1`; `d/dx(x^p−s) = 0`; cusp `t g (t²f)' = t²(2gf+tgf')`; route of the third item (fibre of `Ω` spanned by `dπ, dy_i`, free by rank) | sound |
| 9.2–9.4 | `∂(f/a) = ∂f/a − (f/a)(∂a/a)`; `∂(t) = 0` for the radial field; `∂_x(y/x) = −t/x` | sound |
| 9.5–9.6 | image ideals `(x,y)` and `(x²,y)`; `u∂` has linear part `u(x)·` that of `∂`; ratios `1`, `−1`, `0`, `2/3` classified as stated; `∂(x−y) = x+y` | sound |
| 10.1–10.4 | `d(dx/y) = dx∧dy/y²`; `h = x^p−s`: `h·d(1/h) = 0`, `h·(1/h²) = 1/h`; cusp char 2: `∂_y(h) = 0`, `∂_x(h) = x² ∉ (h)`, so free on `h∂_x, ∂_y`; `f∂(h) ∈ (h)` iff `h_i ∣ f` for non-invariant `D_i` | sound |
| 11.1–11.3 | blow-up chart `y = xt`: `∂_x∧∂_y = x⁻¹∂_x∧∂_t` (`a = 1`); radial lift `x∂_x`, `a = −1`, `ε = 1`; saddle lift `x∂_x − 2t∂_t`, `a = 0`, `ε = 0`; `Γ = E`, `a(E,G,Γ) = −1` | sound |

## Headline theorems and padding

The README's headline results are: the stable primary decomposition (1.4), Seidenberg's theorem and
its higher-derivation form (2.1, 2.3), the formal Jordan decomposition and the Poincaré–Dulac form
(4.4, 5.2), the birational description of foliations (7.3) and the integrability criterion with the
conormal correspondence (8.1–8.3). The first five are stated; the last group is named in the module
docstring as not statable, with the missing carriers (saturated quasi-coherent submodules of the
tangent sheaf; the de Rham differential on exterior powers of Kähler differentials). I confirmed at
the pins that neither library has such a differential (no declaration under Mathlib's or Tau Ceti's
`RingTheory`, `Algebra` or `AlgebraicGeometry`) nor saturation of submodules of a sheaf of modules.
The four further theorems (3.1, 3.2, 9.3, 10.2) are deep results of their layers, not one-tactic
consequences; the three definitions each make a stated theorem statable. Nothing is padding, and no
statable headline is absent.

## Verified sound

- Declarations read: 12 of 12 (9 theorems, 3 definitions). README targets read: 42 of 42 numbered
  sections, the Conventions, every Examples paragraph, the scope and the supplier contracts.
- Checks tested: 86 Check bullets and 12 Examples paragraphs recomputed; none false, none vacuous
  (each negative control fails for the reason stated).
- Library names: every Mathlib and Tau Ceti name in the README and in the supplier contracts opened
  at the pin and found with the stated meaning, among them `Submodule.associatedPrimes`,
  `Submodule.IsMinimalPrimaryDecomposition`, `completeIntegralClosure_eq_integralClosure` (Noetherian
  domain with fraction ring), `Module.End.isNilpotent_isSemisimple_unique` (perfect field),
  `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale`, `MvPowerSeries.pderiv`,
  `Derivation.continuous_adic`, `Derivation.extendOfIsLocalization`, `Derivation.liftQuotient`,
  `TauCeti.stableDerivations`, `TauCeti.Algebra.conductor`, `TauCeti.fittingIdeal`,
  `SheafOfModules.dual`, `AlgebraicGeometry.Scheme.relativeDifferentialsStalkEquiv`,
  `AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `TauCeti.IsRegularLocalRing.free_of_isReflexive`,
  `LieDerivation.exists_isNilpotent_isSemisimple` (algebraically closed field, as the README says).
  No target of this roadmap is already proved at the pinned Tau Ceti (searched for derivations with
  Fitting ideals, almost integral closure, Jordan parts, logarithmic derivations, Hasse–Schmidt).
- Sibling citations checked at the cited text, 22 sections: JetSchemesAndArcSpaces §0.2;
  NashBlowups §§4.2, 4.3, 4.4; DiophantineApproximationAndTranscendence §§5.4, 5.6 with
  `lieDerivativeOneForm_eq_cartan` and `lieDerivativeOneForm_evaluate` (the sign of 8.1's formula
  agrees with them); FormalLagrangeInversion §§3.1, 3.2 (`existsUnique_subst_inverse_iff`);
  FormalLaurentPuiseux §§1.4, 1.6; SchemeAndStackFoundations §§0.6 (five names), 0.30, 3.4, 4.17;
  PurityForFlatCohomology §7.4; DynamicalDegreesOfRationalMaps §1.1;
  AlgebraicModuliForArithmeticGeometry §9.10; AlgebraicModuliForArithmeticGeometryPartII §0.7;
  LogCalabiYauPairs §1.2; CrystallineCohomology §CR.5.1; MultiplierIdealsOfPairsAndPointSeparation
  §9.10a (same coefficient convention as 11.1, `a = −coeff_E Δ` on non-exceptional divisors);
  K3Surfaces §0.2; PCurvature §§0.2–0.3; VectorBundlesAndIsocrystals, the saturation heading.
- Ownership against open work: searched main and the open heads for Saito's criterion, logarithmic
  vector fields, Poincaré–Dulac, ideals stable under higher derivations, Seidenberg's theorem,
  saturation of subsheaves, foliated pairs and the Jordan decomposition of a derivation. No other
  owner; the "Zariski's lemma" of LogCalabiYauPairs §2.2 is a different statement (about divisors
  over a variety). No `Suggested.lean` name collides with a readable roadmap.
- Locators verified in the texts, 73: brownKuan1972 (Preliminaries p. 402, Lemma 1, Proposition 1,
  Theorem 1 pp. 402–403, Corollary of Theorem 5, Examples 2 and 3, Theorem 6 pp. 412–413,
  Corollary 1); seidenberg1966 (§3 Theorem and corollaries, §4, §5); martinet1981 (§1.1, Remarque 2,
  §1.2 Proposition 1, the definition and the remark after it, §2.1); saito1980 ((1.1)–(1.8),
  (1.8) on p. 270); druel2021 (§§2.5, 2.6, 3.1, 3.2, 3.4, Definitions 3.1, 4.1, 5.4, Lemma 4.2,
  Example 5.5); araujoDruel2013 (Definitions 2.1, 2.2, 2.4, 2.5, Remark 2.3, Lemma 2.7);
  cascSpicer2021 (§§2.1–2.4, Definitions 2.1, 2.2, Lemma 2.6); cascSpicer2025 (§§2.1, 2.2, 2.3,
  2.7 (3), 2.8, Lemma 2.1, Proposition 2.16); mcquillan2008 (§I.1, Definitions I.1.1, I.1.2, I.1.4,
  I.1.5, Reminder I.2.3); cano2004 (pp. 910, 911, 918); canoRocheSpivakovsky2014 (§0); rebeloReis
  (§1); stacksDivisors (Definition 31.11.2, Lemmas 31.11.3, 31.11.12, 31.33.2, Definition 31.12.1).
- Policy: the pull request changes only the package folder; no `lemma`, `set_option`, `#eval`,
  machine path, pull-request number or process narrative in the README or the Lean file; imports
  are `Mathlib` and one existing Tau Ceti module; no declared gaps (the plan lists none), and no
  dependency is written as supplied that is missing where cited.

Source independence: 16 passages compared with 9 sources, none shared (longest common run 8 words, a standard phrase on zero loci of codimension two); largest share druel2021, 15 of about 126 locators; contents compared with druel2021: independent (its §3 is touched by Layers 7–9 in a different order and scope, and Layers 0–6 and 10 have no counterpart there).

Research link: Layers 7–11 state the definitions and birational invariants used in the minimal model programme for foliations (McQuillan 2008; Cascini–Spicer 2021 and 2025; Druel 2021) and in reduction of singularities (Cano 2004; Cano–Roche–Spivakovsky 2014); Layers 1–3 are Seidenberg 1966 and Brown–Kuan 1972. Rests on the README summary and these texts.

## Not verifiable

- The condition (*) in matteiMoussu1980 at p. 498 (matteiMoussu1980 line 1032) is garbled in the
  text I read; the heading, the page and condition (**) agree with 9.6, and the README's reading
  ("neither ratio a positive integer") is the standard one, but I could not read it off the page.
  The chapter number "IV" was not visible at that place either.
- seidenberg1967 (Theorems 1 and 5), seidenberg1968, zariski1965 (Lemma 4), matsumura1986
  (Theorem 30.1), bogomolovMcQuillan2016 and mcquillanPanazzolo2013 are cited by locator only
  (uncertified or waived). Brown–Kuan and Druel quote the same numbers for Seidenberg 1967 and
  Zariski 1965, which is the only corroboration.
- The locators inside the "A second part" paragraph (Mattei–Moussu, Appendice I; the McQuillan
  Facts of §I.2; Druel, Lemmas 3.4, 3.5, 5.9; Araujo–Druel, Lemma 3.10; Cascini–Spicer 2025,
  Lemmas 2.6, 2.8, 2.9) were checked for existence in the outlines only, not read: they support no
  target of this roadmap.
- Elaboration: not run in this pass; the comparison of signatures used the elaborated types as
  supplied.

## Source issues

- **Misprint** in cano2004 at Introduction, normal form b-2), printed page 911: the source writes the bracket of b-2) with `q dx/x` as its second term; it should be `q dy/y`, the pull-back of `du/u` under `u = x^p y^q`; affects nothing.

## For the human reviewers

- Licence: `sources.toml` records thirteen of the cited texts with licence class `operator-local` (copies the operator holds); six further works are cited by locator only (five `uncertified`, one `waived`).
- Licence: rebeloReis is cited by its arXiv number alone (README References); no journal reference is given, so its published numbering was not compared.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "260211e2d41ec4a79c5a21c096ad4d9e7e6465ab", "job": "RT-AlgebraicFoliations~1a", "model": "fable", "worker": "chris-x52"} -->
