<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26758#issuecomment-7489385022 -->
Red team round 2 pass a (claude) of e744901

Verdict: needs_changes

**Source independence:** 14 passages compared with 7 sources (the routes of 1.4, 2.1, 2.3, 3.1, 4.4, 5.1, the definitions of 9.5 (iii), 9.6, 11.1, 11.2, the second Check of 3.1, the statement of 10.2 and two docstrings), none shared beyond formulas and standard names (no common run longer than a short standard phrase); largest share druel2021, 15 citations, against 13 for mcquillan2008 and 12 each for brownKuan1972, cascSpicer2021 and cascSpicer2025; contents compared with druel2021 (its §§2–12): independent, Layers 0–6 and 10 have no counterpart there and 8.3, 8.4, 9.1, 9.5, 11.3 meet its §§3–5 neither in order nor in scope.

**Research link:** Layers 7–11 state the definitions and birational invariants of the minimal model programme for foliations (McQuillan 2008; Cascini–Spicer 2021, 2025; Druel 2021); Layers 1–3 are Seidenberg 1966 and Brown–Kuan 1972, Layers 4–5 the formal part of Martinet 1981, Layer 10 Saito 1980. Rests on the README's citations and the texts read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The ring of Brown–Kuan's Example 3 does split along `x`, so the third Check of 3.1 cites a witness that is not one

   The Check (3.1, third bullet) says that Brown–Kuan, §II, Example 3 is a higher derivation with
   `δ_1(x) = 0` and `δ_2(x) = 1` that gives no splitting along `x`. An implementer who formalises this
   Check on the cited ring would be proving a false statement. The ring there is the completion of
   `𝔽_2[X, Y]/(X² + Y²)` at the origin, that is `𝔽_2⟦X, Y⟧/((X + Y)²)`. Put `u = x + y`; then `u² = 0`,
   `O_1 = 𝔽_2 ⊕ 𝔽_2·u` is a subring, and the substitution `U = X + Y` identifies the ring with
   `(𝔽_2[U]/(U²))⟦X⟧ = O_1⟦x⟧`. So `x` is analytically independent over `O_1` and `O = O_1⟦x⟧`, with
   `y = u + x`. The source's argument (brownKuan1972 lines 589–591, printed page 414) writes
   `y = Σ a_i xⁱ`, squares, and concludes `a_i = 0` for `i ≠ 1` and `a_1 = 1` from `a_0² = 0` and
   `(1 + a_1)² = 0`; that step needs `O_1` reduced, and here `a_0 = u ≠ 0`.

   The sentence the Check is there for (the hypothesis of 3.1 is on the first component) is true, with
   another witness. Smallest repair: replace the witness by `O = k⟦y⟧`, char `k = 2`, `x = y²` and the
   Taylor higher derivation `τ(f) = f(y + t)`: `τ(y²) = y² + t²`, so `δ_1(x) = 0`, `δ_2(x) = 1` and
   `δ_i(x) = 0` for `i > 2`. A subring `O_1` with `O_1⟦X⟧ ≅ O`, `X ↦ x`, would be isomorphic to
   `O/xO = k[y]/(y²)`, which is not reduced, while every subring of `k⟦y⟧` is a domain. Keep the citation
   only as the place where the question is raised, and say that the example given there fails. (The same
   works in characteristic `p` with `x = y^p` and `δ_p`.)

One finding (S01, P2), two small corrections and two format notes. Every stated result, in the README
and in `Suggested.lean`, survived the recomputation below; the finding is a Check whose cited witness
is not a witness.

Dependency check, run on the package README against the merge order:

    depcheck: 48 roadmaps, 217 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

## Round 1 remarks at this head

Round 1 raised no finding; its small corrections and format notes are all repaired, and no repair
introduced an error that I could find (the three changed Lean signatures and the two new Checks are
recomputed in the tables below).

- Round 1, pass a C01 and pass b C04 (the denominator in the route of 2.3): repaired. 2.3 now reads
  "choose nonzero `d_0, d_1, …, d_{i−1} ∈ A` with `d_0αⁿ ∈ A` and `d_j(δ_j α)ⁿ ∈ A` … and put
  `d' = d_0 d_1 ⋯ d_{i−1}`, so that `d'·m ∈ A` for every monomial `m`". Recomputed for `i = 2` on the
  cusp with the exponential of `t·d/dt`: `d' = t⁴`, lowest coefficient `t⁸(t/2)ⁿ ∈ k[t², t³]`.
- Round 1, pass a C02 (the cone in the Examples of Layer 3): repaired. The text now says "no
  derivation `D` of the completion `Ô` at the vertex has `D(x)` a unit for an `x` in its maximal ideal",
  with the splitting argument; 9.3 is cited only for the coordinate ring.
- Round 1, pass a C03 and pass b C03 (the second part written as existing): repaired. "is outside this
  roadmap; a second part, *AlgebraicFoliations, Part II*, starting where this roadmap stops, would
  contain"; the consumers "would build on", "would start from".
- Round 1, pass a N01: repaired ("For a field `k`, `R = k⟦x⟧`" in 4.2). N02: repaired (the exponent is
  `n` in 2.1 and 2.3). N03: repaired (9.4 has "integral and locally of finite type over `k`").
- Round 1, pass b C01 (11.2 against pairs): repaired. "the log terminal and log canonical conditions
  are the klt and lc inequalities `a > −1`, `a ≥ −1` of §9.10a, which that section imposes on every
  prime divisor of every normal birational model and this one on the exceptional divisors only". The
  new Check (`T_{𝔸²}`, `Δ = V(x)`) is correct: exceptional discrepancies are `≥ 0`, and
  `a(V(x)) = −1`.
- Round 1, pass b C02: repaired in its two applied parts. `free_logDerivations_iff` has
  `[PerfectField k]`; 3.1 and 3.2 have no Noetherian hypothesis. Both generalisations are true (rows
  below). The third part, the field in 9.3, was settled as not applied; the reason given (the supplier
  constructs the Lie derivative under its convention that `k` is a field) holds, and I do not raise it.
- Round 1, pass b N01: repaired (10.2 names the definition of LogCalabiYauPairs §7.8); see C02 below
  for where the sentence stands. N02: repaired ("char `k ≠ 2`" in the route of 3.1). N03: repaired
  ("always when `k` is perfect" in both items of 10.1).

## C01 — 8.4 takes the pullback of function fields from a section that states it for separated schemes

8.4 lets `φ : Y ⇢ X` be a dominant rational map "of integral schemes of finite type over `k`" and
imports `φ^*` from DynamicalDegreesOfRationalMaps §1.1. That layer opens with "`X`, `Y`, `Z` are
varieties over `K`", and its Conventions define a variety as integral, separated and of finite type.
So the import covers less than 8.4 uses, although the construction itself (a representative on a
dense open and Tau Ceti's function-field map) does not need separatedness. Either add "separated" to
the first sentence of 8.4, as Layer 11 already does, or say that only the function-field map of a
representative is used, which is defined for integral schemes.

## C02 — The comparison with LogCalabiYauPairs §7.8 stands in 10.2 but rests on 10.3

The sentence added to the first item of 10.2 says that the dual of `Ω¹_X(log D)` agrees with the
stabiliser of 10.1 "by this item and the identification of the forms in 10.3". 10.3 comes later and
lists 10.2 among its needs, so the *Needs* line of 10.2 cannot list it, and a reader following the
build order meets a reference to a section not yet available. The sentence would sit without a
forward reference at the end of 10.3, where both ingredients and the citation of LogCalabiYauPairs
§1.2 already are; or mark it in 10.2 as a comparison that no target uses. §7.8 is also absent from the
subsection for LogCalabiYauPairs in the supplier contracts, which is consistent with a comparison
only; say so there if the sentence stays.

## N01 — "For `n = 1` this is FormalLaurentPuiseux §1.6" in 4.1 holds for a field `k`

4.1 sets `k` a ring; FormalLaurentPuiseux works over a field `K` (its Conventions) and §1.6 states the
formula `δf = f′·δ(t)` for `K[[t]]`. Write "for `n = 1` and `k` a field".

## N02 — The second Check of 2.2 on Seidenberg's §4 has a sentence that does not parse

"`A = V⟦t⟧` and `D = d/dt` preserve `A`" should read "for `A = V⟦t⟧`, `D = d/dt` maps `A` into
itself, and an element integral over `A` has a derivative that is not" (seidenberg1966 lines 221–227,
printed page 172).

## The pass: Suggested.lean declarations

The file has no `variable` block and no `include`; every binder is in the declaration's own
signature. Types were compared with the elaborated signatures recorded for this head (no Lean was run
in this pass).

| Declaration (layer) | Instance context | Instances tried and values on each side | Result |
|---|---|---|---|
| `IsHigherDerivationStable` (1) | `[CommRing A]`, `τ : A →+* A⟦X⟧`, `I` | Taylor on `𝔽_p[x]`, `I = (x^p)`: `coeff p (τ x^p) = 1 ∉ I`, not stable; exponential of `x·d/dx` on `ℚ[x]`, `I = (x)`: `coeff n (τ x) = x/n! ∈ I`, stable; plausible wrong model "only `coeff 1`" would call `(x^p)` stable | determines the notion |
| `stable_associatedPrimes_and_primaryDecomposition` (1) | `[CommRing A] [IsNoetherianRing A]`, `hτ`, `hI` | `A = 0` or `I = ⊤`: no associated prime, `t = ∅`, `inf ∅ = ⊤`; `k[x, y]`, `I = (x², xy)`, exponential of `x∂_x + (x + y)∂_y`: primes `(x)`, `(x, y)` stable, `t = {(x), (x, y)²}` stable while `(x², y)` is not (`D y = x + y`); `𝔽_p[x]`, `(x^p)` with Taylor: hypothesis fails. `Submodule.associatedPrimes I` at the pin is `{P prime, P = √(I : x)}`, the associated primes of `A/I` for Noetherian `A` | true |
| `derivation_mem_completeIntegralClosure` (2) | `[IsDomain A] [Algebra ℚ A] [Field K] [IsFractionRing A K]`, `D : Derivation ℤ K K` | `A = K`: trivial; cusp `k[t², t³]`, `D = t·d/dt`, `α = t`, `d = t²`: `d²(Dα)ⁿ = t^{4+n} ∈ A`; without `ℚ ⊆ A`: `F[x, y]`, `y^p = x^p + x^{p+1}`, `D(y/x) = 1/x` not almost integral, so `[Algebra ℚ A]` is needed | true |
| `higherDerivation_mem_completeIntegralClosure` (2) | as above without `ℚ`, `τ : K →+* K⟦X⟧`, `hτ`, `hA` | the characteristic-`p` curve: `D` extends to no higher derivation preserving `A`, consistent; route for `i = 2` recomputed (lowest coefficient `d'²(δ_2α)ⁿ` at `t^{2n}`) | true |
| `exists_powerSeries_equiv_of_higherDerivation` (3) | `[IsLocalRing O] [IsAdicComplete (maximalIdeal O) O]`, no Noetherian | `O` a field: `x = 0`, `coeff 1 (τ 0) = 0` not a unit, vacuous; `k⟦x, y⟧`, `τ(x) = x + t`, `τ(y) = y + t²`: `τ_x(y) = y + x²`, `O_1 = k⟦y + x²⟧`; non-Noetherian `R⟦x⟧`, `R = k ⊕ V`, `V² = 0`: `O_1 = R`. Steps recomputed without Noetherian: `τ_x` idempotent (`τ_x(a − τ_x a) = 0`), so `O = O_1 ⊕ xO`; `δ_{n+1}(Σ_{i>n} a_i xⁱ) ≡ a_{n+1}` mod `x`; `m^j ∩ O_1 = (m ∩ O_1)^j` because `τ_x(m^j) = τ_x(m)^j` | true |
| `exists_powerSeries_equiv_ker_derivation` (3) | same, `[Algebra ℚ O]`, `D : Derivation ℤ O O` | `k⟦x, y⟧`, `D = (1 + x)∂_y`, `y`: `ker D = k⟦x⟧` in characteristic 0; telescoping `D'(τ_x a) = Σ[(−x)ⁱD'^{i+1}a/i! − (−x)^{i−1}D'ⁱa/(i−1)!] = 0`; characteristic `q` curve of Brown–Kuan's Example 2: `1 = a_0^q a_q` with `a_0 ∈ m`, no such subring, so `ℚ ⊆ O` is needed | true |
| `existsUnique_formalJordanDecomposition` (4) | `[Field k] [PerfectField k] [IsLocalRing O] [IsNoetherianRing O] [IsAdicComplete …]`, `hres`, `hD` | `O = k`: `(0, 0)`; `j = 0`: quotient zero, both conditions hold trivially; `(x + y)∂_x + y∂_y`: `(x∂_x + y∂_y, y∂_x)`; `x∂_x + (2y + x²)∂_y`: `(x∂_x + 2y∂_y, x²∂_y)`, bracket coefficient `2·1 − 2 = 0`; uniqueness: the pair is the Jordan–Chevalley pair on each `O/mʲ`, and `⋂ mʲ = 0` | true |
| `coefficientJacobian` (4) | `[Field k]`, `n` | `D = y∂_x`: entry `(x, y) = 1`, the matrix of `D̄` has `(y, x) = 1`: transpose, same characteristic polynomial | as the README says |
| `exists_formalCoordinates_poincareDulac` (5) | `[Field k] [PerfectField k]`, `hD`, `hsplit` | `n = 0`: `D = 0`; `x∂_x + (3y + x²)∂_y`: `φ(y) = y + x²`, `μ = (1, 3)`, `N = 0`; `x∂_x + (2y + x²)∂_y`: `φ = id`, `N = x²∂_y`, `⟨(2, 0), μ⟩ = 2 = μ_2`; `ℝ`, `−y∂_x + x∂_y`: `charpoly = X² + 1` does not split, excluded. A constant term in `N(X_i)` is not excluded by the three clauses but cannot occur, since `φ⁻¹Dφ` and `Σ μ_i x_i∂_i` both preserve `m` | true |
| `fittingIdeal_kaehlerDifferential_stable` (9) | `[Field k] [Algebra.FiniteType k A]`, `j` | `A = 0`; `j ≥ n`: unit ideal; cusp over `ℚ`: `Fitt_1 = (x², y)`, `∂ = 2x∂_x + 3y∂_y` gives `4x²`, `3y`; characteristic 3: `Fitt_1 = (y)`, `D y = 0`; characteristic 2: `Fitt_1 = (x²)`, `D x = 0`. General argument recomputed: `D̃(∂_i f) = ∂_i(D̃ f) − Σ_l ∂_i(g_l)∂_l f`, a relation column plus a row operation | true |
| `logDerivations` (10) | `[CommRing k] [CommRing O] [Algebra k O]` | `h = xy`: `x∂_x`, `y∂_y` in, `∂_x` out; variant "`∂ h = 0`" excludes `x∂_x` | real body, a submodule |
| `free_logDerivations_iff` (10) | `[Field k] [PerfectField k] [IsLocalRing O] [Algebra.EssFiniteType k O] [Algebra.FormallySmooth k O]`, `b`, `hh`, `hrad` | `O = k`, `n = 0`: empty determinant `1 ∼ h` (a unit), both sides true; `O = k(t)`: `h` a unit, `v = b`; `h = xy`: `det(x∂_x, y∂_y) = xy`; cusp, characteristic 0: `−6h`; perfect characteristic 2: basis `h∂_x, ∂_y`, `det = h`; `h = x^p`: not radical, excluded; imperfect `𝔽_p(s)`, `h = x^p − s`: free on `d/dx`, `det = 1 ≁ h`, excluded by `PerfectField`. Route over perfect `k` recomputed: `κ(D_i)` separably generated, so `dh_i` is part of a basis of `Ω` at the generic point of `D_i`, and the determinant lies in every `(h_i)` | true |

## The pass: README targets

| Target | Instances tried and values | Result |
|---|---|---|
| Conventions | bracket `[∂_x, x∂_x] = ∂_x`; `δ_2(x²) = 1` for the exponential; `ℙ¹`: `∂_x = −u²∂_u`, `K_F = −2[∞]`; `𝔽_p(s)[x]/(x^p − s)`: `dim = 0`, `Der_k(K)` a line | hold |
| 0.1 | `D = x∂_x + (x + y)∂_y`: `D(x²) = 2x²`, `D(xy) = 2xy + x²`, `D(y) ∉ (x², y)`; colon and saturation identities expanded | hold |
| 0.2 | `x ↦ y²`: `D(y) = 1/(2y)`; completion of `d/dx` | hold |
| 0.3 | `t², t³`: `∂/∂x(y) = 3t/2`; `d(t^p) = 0` | hold |
| 1.1 | `δ⁻¹_n = −Σ_{i≥1} δ_i δ⁻¹_{n−i}` from `Σ_{i=0}^n δ_iδ⁻¹_{n−i} = 0`; Taylor `δ_p(x^p) = 1`, `δ_1(x^p) = 0` | hold |
| 1.2 | colon and saturation by induction on the index; radical via `(A/P)⟦t⟧` a domain; `x²d/dx` on `(x³)`: `3x⁴` | hold |
| 1.3 | `(ℤ/4)⟦t⟧`: `2 + t` regular; a regular element plus a commuting nilpotent is regular (`aᵐb = ±nᵐb`) | hold |
| 1.4 | `(x) ∩ (x², y) = (x) ∩ (x, y)² = (x², xy)`; `Q_i = (I + P_iⁿ)^{A∖P_i} ⊆ q_i` | hold |
| 2.1, 2.2, 2.3 | coefficient of `tⁿ` in `d·E(d)(Eα − α)ⁿ` is `d²(Dα)ⁿ`; conductor of the cusp `t²k[t]`; characteristic 2: `D(t) = t⁻²` gives `D(t³) = 1` | hold |
| 3.1 | Checks 1 and 2 recomputed (`τ_y(a) = a(x, 0)`; `1 = a_0^q a_q`); Check 3: the cited ring splits (`O_1 = 𝔽_2[u]/(u²)`, `u = x + y`) | Check 3 false as cited: S01 |
| 3.2 | `ker (1 + x)∂_y = k⟦x⟧`; cone: `∂_y + (2y/x)∂_z` kills `xz − y²` | hold |
| 4.1, 4.2 | Jacobian `[[1, 1], [1, 1]]`; `y∂_x`; `x²` does not enter the Jacobian of `x∂_x + (2y + x²)∂_y` | hold |
| 4.3 | `k[x]/(x³)`: `D²(x²) = 4x²` against `2x²`; `(x + x²)d/dx`: `D(x²) = 2x²`, eigenvalues `0, 1, 2` | hold |
| 4.4 | three Checks; Examples: `D(y + x²) = 3(y + x²)`; degree-two resonances of `(1, 3)`: none in characteristic 0, `xy∂_x`, `y²∂_y` in characteristic 3 (`4 = 1`, `6 = 0`), `y²∂_x` in characteristic 5 (`6 = 1`) | hold |
| 5.1, 5.2 | `[S, x^P∂_i] = (⟨P, λ⟩ − λ_i)x^P∂_i`; `λ = (1, 2)`: `x∂_x`, `y∂_y`, `x²∂_y`; `λ = (1, −1)`: `(xy)ᵐx∂_x`, `(xy)ᵐy∂_y`; `p + 1 = 1` | hold |
| 6.1, 6.2 | `O·(x, 0)^sat = O·(1, 0)`; `O²/O·(x, y) ≅ (x, y)` by `(a, b) ↦ ay − bx`; `G^{∨∨} → E → E/G` zero | hold |
| 7.1 – 7.4 | cusp: `t⁻¹A ∩ t⁻²A = t·k[t]`; `[∂_x, ∂_y + x∂_z] = ∂_z`; `[aD, bD] = (aD(b) − bD(a))D` | hold |
| 7.5 | toric chart: `u = x^{n+1}y⁻¹`, `v = x⁻ⁿy`, `dx ∧ dy = uⁿv^{n+1}du ∧ dv`, order `−n` along `V(u)`; sign `O(−K_F) = det F` | hold |
| 8.1 – 8.4 | `dω(∂_x, ∂_y) = 1` for `x dy`; `dz − y dx`: `ω ∧ dω = dz ∧ dx ∧ dy`; `d(y/x)`; generic fibre of the pullback is `{D : D∘φ^* ∈ K(Y) ⊗ F_η}`; supplier's setting | hold; C01 |
| 9.1 – 9.4 | cusp: `t·g·(t²f)′ = t²(2gf + tgf′)`; `d/dx(x^p − s) = 0`; `Fitt_1` of the cusp in characteristics 0, 2, 3; `∂_x(y/x) = −t/x` | hold |
| 9.5, 9.6 | radial: ideal `(x, y)`; `x²∂_x + y∂_y`: `(x², y)`; `Sing⁺` is `V(∂(A)·A)`; ratios `1`, `−1`, `0`, `2/3` against both notions of reduced; `∂(x − y) = x + y` | hold |
| 10.1 | `xy·d(dx/y) = (x/y)dx ∧ dy`; `1/h` logarithmic for `h = x^p − s`, `h·(1/h)² = 1/h`; determinant `1 ∉ (h)` | hold |
| 10.2 – 10.4 | cusp: `E(h) = 6h`, `H(h) = 0`, `det = −6h`; characteristic 2: `∂_x h = x²`, `∂_y h = 0`; `F(log D) = O·x∂_x` | hold; C02 |
| 11.1 – 11.3 | chart `y = xt`: `∂_x ∧ ∂_y = x⁻¹∂_x ∧ ∂_t`, `a = 1`; radial: lift `x∂_x`, `a = −1`, `ε = 1`; saddle: lift `x∂_x − 2t∂_t`, `a = 0`, `ε = 0`; `Δ = ½V(x)`: `−½`; radial crepant pullback: `Γ = E`, `a(E, G, Γ) = −1` | hold |

## Headline theorems and padding

The Summary names four results: the stable primary decomposition (1.4), Seidenberg's theorem with its
higher-derivation form (2.1, 2.3), the formal Jordan decomposition with the Poincaré–Dulac form (4.4,
5.2), and the birational description with the integrability criterion (7.3, 8.1–8.2). The first three
are stated in `Suggested.lean`; the fourth is named in the module docstring as not statable, with the
missing carriers (saturated quasi-coherent submodules of the tangent sheaf; a de Rham differential on
exterior powers of Kähler differentials), and so are the twisted-form correspondence and the
discrepancies. The four further theorems (3.1, 3.2, 9.3, 10.2) are results of their layers and none
follows by one tactic or one library lemma; the three definitions each make a stated theorem statable.
Nothing is padding, and no statable headline is absent.

## Verified sound

- Declarations read: 12 of 12 (9 theorems, 3 definitions with real bodies). Targets read: 42 of 42
  numbered sections, the Conventions, the twelve Examples paragraphs, the scope and the supplier
  contracts, every line.
- Checks tested: every Check bullet (86) and every Examples paragraph recomputed; one is false as to
  its witness (S01); none is vacuous.
- Library names at the pins, 44 opened: all present with the stated meaning and namespace, among them
  `Submodule.associatedPrimes` and `Submodule.IsMinimalPrimaryDecomposition` (Mathlib,
  `RingTheory/Ideal/AssociatedPrime/Basic.lean`, `RingTheory/Lasker.lean`),
  `completeIntegralClosure_eq_integralClosure` (Noetherian domain with fraction ring),
  `Module.End.isNilpotent_isSemisimple_unique` (perfect field),
  `Ideal.iInf_pow_eq_bot_of_isLocalRing` (Noetherian, used only in 4.4, which is Noetherian),
  `Derivation.continuous_adic` (no Noetherian hypothesis), `TauCeti.fittingIdeal` (finite module,
  `(n − k)`-minors), `TauCeti.IsRegularLocalRing.free_of_isReflexive` (dimension at most two),
  `LieDerivation.exists_isNilpotent_isSemisimple` (algebraically closed, as the README says),
  `SheafOfModules.dual`, the four identifications of the sheaf of differentials, the conductor in both
  forms, `AlgebraicGeometry.Scheme.IdealSheafData.blowup`. No target of this roadmap is proved at the
  pinned Tau Ceti.
- Sibling citations checked at the cited text, 21 roadmaps and 26 sections, all present with the
  cited content: JetSchemesAndArcSpaces §0.2 (with the exponential), FormalLagrangeInversion §§3.1–3.2
  (`existsUnique_subst_inverse_iff`), LogCalabiYauPairs §§1.2, 7.8 and
  MultiplierIdealsOfPairsAndPointSeparation §9.10a at their open heads; NashBlowups §§4.2–4.4,
  DiophantineApproximationAndTranscendence §§5.4, 5.6 (`lieDerivativeOneForm_eq_cartan`,
  `lieDerivativeOneForm_evaluate`; the sign of 8.1 follows from them), FormalLaurentPuiseux §§1.4, 1.6,
  SchemeAndStackFoundations §§0.6, 0.30, 3.4, 4.17, PurityForFlatCohomology §7.4,
  DynamicalDegreesOfRationalMaps §1.1, AlgebraicModuliForArithmeticGeometry §9.10,
  AlgebraicModuliForArithmeticGeometryPartII §0.7, CrystallineCohomology §CR.5.1, K3Surfaces §0.2,
  PCurvature §§0.2–0.3 and VectorBundlesAndIsocrystals on main. The roadmaps named in the scope as
  neighbours exist (four on main, IntegralClosureOfIdealsAndReductions as an open roadmap).
- Ownership by object: searched main and the open heads for the Poincaré–Dulac form, logarithmic
  derivations and Saito's criterion, differentiably simple rings, foliated pairs, almost integral
  elements (on main only in the perfectoid roadmaps and DirectSummandsAndBigCohenMacaulay, none with a
  statement about derivations), and the three definition names of
  `Suggested.lean`; no other owner (PoincareBendixson names the Bendixson–Dulac criterion, a different
  statement; the foliations of GeometricTopology and LongitudinalIndexTheory are those of manifolds).
  No name of `Suggested.lean` is declared by a roadmap I could read.
- Locators verified in the texts this round, 34: brownKuan1972 9 (Preliminaries p. 402, Lemma 1,
  Proposition 1, Theorem 1 pp. 402–403, Corollary of Theorem 5, Examples 2 and 3, Theorem 6
  pp. 412–413, Corollary 1); seidenberg1966 4; saito1980 5 ((1.3), (1.4), (1.5), (1.7), (1.8) on
  p. 270); cano2004 2 (p. 910, the presimple condition); cascSpicer2021 4 (Definition 2.1, §2.4,
  Definition 2.2, Lemma 2.6); stacksDivisors 3 (Definition 31.11.2, Lemma 31.11.12, Definition
  31.12.1); mcquillan2008 2 (Definition I.1.4, Reminder I.2.3); martinet1981 4 (§1.1, Remarque 2, §1.2
  Proposition 1, the definition and the remark after it); matteiMoussu1980 1 (p. 498, the heading and
  condition (**)). The remaining locators of the README were not reopened this round.
- Policy: the pull request changes only the package folder; no `lemma`, `set_option`, machine path,
  pull-request number or process narrative in the README or the Lean file; the plan declares no gap,
  and no dependency is written as supplied that is missing where cited.

Source independence: 14 passages compared with 7 sources (the routes of 1.4, 2.1, 2.3, 3.1, 4.4, 5.1, the definitions of 9.5 (iii), 9.6, 11.1, 11.2, the second Check of 3.1, the statement of 10.2 and two docstrings), none shared beyond formulas and standard names (no common run longer than a short standard phrase); largest share druel2021, 15 citations, against 13 for mcquillan2008 and 12 each for brownKuan1972, cascSpicer2021 and cascSpicer2025; contents compared with druel2021 (its §§2–12): independent, Layers 0–6 and 10 have no counterpart there and 8.3, 8.4, 9.1, 9.5, 11.3 meet its §§3–5 neither in order nor in scope.

Research link: Layers 7–11 state the definitions and birational invariants of the minimal model programme for foliations (McQuillan 2008; Cascini–Spicer 2021, 2025; Druel 2021); Layers 1–3 are Seidenberg 1966 and Brown–Kuan 1972, Layers 4–5 the formal part of Martinet 1981, Layer 10 Saito 1980. Rests on the README's citations and the texts read.

## Not verifiable

- Condition (*) of matteiMoussu1980 at p. 498 (line 1032, and its first statement at line 430) is
  garbled in the text I read; the README's reading of it ("neither ratio a positive integer") could
  not be read off the page.
- seidenberg1967, seidenberg1968, zariski1965, matsumura1986, bogomolovMcQuillan2016 (uncertified) and
  mcquillanPanazzolo2013 (waived) are cited by locator only; their texts were not read.
- No Lean was run in this pass; the comparison of signatures used the elaborated types recorded for
  this head.
- The duality item of 10.2 and Saito's (1.8) i are stated in characteristic zero; whether they hold
  over a perfect field was not examined.

## Questions for the author

- In 3.1, is the hypothesis `δ_i(x) = 0` for `i ≥ 2` needed? Brown–Kuan's closing remark (printed
  page 414) says their Theorem 6 holds when `δ_1(x) = 1` and `τ_x(x) = 0`, for a domain. I did not
  prove a form without the hypothesis, so I ask only.

## Source issues

- **Error** in brownKuan1972 at §II, Example 3, printed page 414: the source says the completed local ring of `X² + Y² = 0` over the prime field of characteristic 2 has no subring `O_1` with `O_1⟦x⟧ = O`; it should be that `O_1 = 𝔽_2[u]/(u²)`, `u = x + y`, is one, the argument assuming `O_1` reduced; affects a stated result.

## For the human reviewers

- Licence: `sources.toml` records the texts read as copies the operator holds; six further works are cited by locator only (five uncertified, one waived), among them the primary sources of 3.2 (zariski1965) and of the comparison in 1.4 and 9.3 (seidenberg1967).
- Not tested: condition (*) of matteiMoussu1980, p. 498, behind the definition of "reduced in the sense of Mattei–Moussu" in 9.6, is illegible in the text extraction; a human with the printed page can confirm it in a minute.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e74490104dd2d2e46766b712f76c9bc6ec7fcde1", "job": "RT-AlgebraicFoliations~2a", "model": "fable", "worker": "chris-x29"} -->
