<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27778#issuecomment-7520420192 -->
Red team round 1 pass a (claude) of 3dd2ff2

Verdict: needs_changes

**Source independence:** 28 passages compared with 7 sources, none shared beyond what a definition forces (closest: the definition of a toroidal embedding in 9.1 beside abramovich-karu2000 line 185, a list of hypotheses); largest share niziol2006, 36 of about 160 locators; contents compared with niziol2006: independent (its §§2.1, 2.2, 3, 4, 5.1, 5.2, 5.3 fall in 2.1, 3.3, 5.1, 5.2, 6.1, 8.2, 6.4, not in order, and Layers 0, 1, 4, 7, 9 have no counterpart).

**Research link:** Layers 4–6 are the dictionary and resolution of Kempf–Knudsen–Mumford–Saint-Donat (1973) in Kato's (1994) log regular setting, used by Abramovich–Karu (2000) for weak semistable reduction, Abramovich–Karu–Matsuki–Włodarczyk (2002) for weak factorization and Abramovich–Temkin (2017, 2019); rests on the README's summary and consumers and on abramovich-karu2000, akmw2002, abramovich-temkin2017.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Checks on the line and the conic in `P²_k` (3.1 and 3.4) are false over a field where `L ∩ C` is one closed point of degree 2

   A reader who takes k arbitrary, as Layer 3 does (the roadmap's point is that no base field is
   assumed), is told in the third Check of 3.1 (README line 517) that the strata are "the two points
   of `L ∩ C`", `L ∖ C`, `C ∖ L` and the complement, and in the second Check of 3.4 (line 605) that
   Σ_X is "two quadrant cells glued along both rays". Take k = ℝ, L : z = 0 and C : x² + y² = z².
   C is a smooth conic and meets L transversally, but `L ∩ C` is the single closed point
   `x² + y² = 0` on L, with residue field ℂ. Both components are normal, so the pair is a toroidal
   scheme by the Zariski criterion of 3.1; the rank stratum `X(2)` is that one point, with
   `M̄ = ℕ²` (one generator for L, one for C). So there are four strata, not five, F(X) has four
   points, and Σ_X is a single quadrant with its two rays and one zero cell: the complex of a fan,
   not the two quadrants glued along both rays, and the reference to the first Check of
   ConeComplexesAndSubdivisions §1.1 does not apply. Values on each side: stated, 2 closed strata and
   2 two-dimensional cells; computed over ℝ for this pair, 1 and 1. The Check of 3.3 (line 576, "at
   each point of `L ∩ C`, σ is a quadrant") is true in both cases and needs no change.

   Smallest repair: in both Checks add the hypothesis, for instance "`P²_k` with a line L and a
   transverse conic C meeting in two k-rational points (for example k algebraically closed)". The
   real conic above would serve as a control in 3.4 if one is wanted: same geometric picture, one
   quadrant, because the two geometric crossing points are one point of the scheme.

One finding (P2), one small correction, one format note. The finding is a one-clause repair in two
Checks; no stated theorem, no Lean declaration and no supplier citation is affected.

## C01 — The saturation threshold is attributed to a lemma that states something else

In 1.3 (line 288 and the third statement, line 314) and in the docstring of
`exists_pow_monomialIdeal_saturatedMultiple`, the identity `k·(nJ)^sat = (knJ)^sat` for all
n ≥ n₀ and all k is cited to Abramovich–Temkin 2017, Lemma 5.1.3. That lemma (abramovich-temkin2017
line 1898) asserts that the normalized blow-up of `A_P` along `ℤ[I]` equals the blow-up along
`ℤ[(nI)^sat]` for n large, and its proof establishes the chart identity
`P[I − a]^sat = P[(nI)^sat − na]`; the monoid identity for all k is the roadmap's own statement,
proved by the roadmap's own route (finite generation of `P′^sat` over `P′`). I checked that route:
if `P′^sat` is generated over `P′` in degrees ≤ d, then `((k+1)J)^sat = J + (kJ)^sat` for k ≥ d,
and for n ≥ d, `(knJ)^sat = (k−1)nJ + (nJ)^sat ⊆ k·(nJ)^sat ⊆ (knJ)^sat`. So nothing is wrong
with the statement; a reader who opens the lemma to find it will not. Saying "after
Abramovich–Temkin 2017, Lemma 5.1.3, which states the consequence for blow-ups" in the two places
would settle it.

## N01 — The reference for Abramovich–Temkin 2019 does not say which numbering is used

Every other preprint-numbered entry of the References says so ("numbering of arXiv:…"). The
entry for Abramovich–Temkin 2019 gives only the journal, while the items cited (§3.2 (1), (4),
(5), (6)) are those of arXiv:1606.08414v1, the version the manifest records. Add the same phrase.

## The adversarial pass: record

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `saturatedMultiple` (Lean; 0.2, 1.3) | n = 0; G = ∅, n ≥ 1; G = {(2,0),(0,2)} ⊆ ℕ², n = 1, p = (1,1) | n = 0: s = ∅, c·p ∈ P, so all of P; G = ∅: no multiset of size cn > 0, so ∅; (1,1): c = 2, s = {(2,0),(0,2)}, 2(1,1) − (2,2) = 0 ∈ P, member | agrees with `(nJ)^sat` of the README | none |
| `monomialIdeal` (Lean) | S = ∅; S = P | ⊥; contains `x⁰ = 1`, so ⊤ | as README | none |
| `isIntegral_reesAlgebra_monomialIdeal_iff` | G = ∅; rank 0 lattice, G = {0}; J = ⟨(2,0),(0,2)⟩, f = xy·t; non-sharp P (σ not spanning) | G = ∅: Rees algebra is the constants, left side "f constant" (domain), right side "coeff n = 0 for n ≥ 1"; rank 0: both sides always true; xy·t: `(xy t)² = x²y² t²`, `x²y² ∈ I²`, and (1,1) ∈ `(J)^sat`; non-sharp: `IsToricCone` asks rational and salient only, so P = P̄ × lattice is covered | true as typed, at the README's generality | none |
| `exists_pow_monomialIdeal_saturatedMultiple` | k = 0; G = ∅; n = 0; the ℕ³ example with n = 1, k = 2 | k = 0: ⊤ = ideal of `sat(0) = P`; G = ∅: `⊥^k = ⊥` for k ≥ 1 with n ≥ 1; n = 0: ⊤ = ⊤; ℕ³: fails at n = 1 (below), so n₀ > 1 there, consistent with ∃ n₀ | true; route recomputed (C01) | none |
| 1.3 Check, J = {21a + 14b + 6c ≥ 42} ⊆ ℕ³ | (1,2,6) | weight 85; 7·(1,2,6) = (7,14,42) = 4·(0,3,0) + 3·(2,0,0) + 5·(0,0,7) + (1,0,4) + (0,2,3), 14 points, weights 42,42,42,45,46; weights of points ≤ (1,2,6): {0,…,36}, {14,…,50 step 6}, {28,34,40,46,…}, {21,27,33,39,45,…}, {35,41,47,…}, 49+: never 42 or 43 | in `(2J)^sat`, not in 2J | none |
| 1.3 Checks, (x², y²) and (x², y) | charts, `ord_J` | `ℤ[x,y,s]/(y² − sx²)`; `ord = 2min(a,b)`; `min(2a,b)` breaks on the ray (1,2); det⟨(1,0),(1,2)⟩ = 2 | as stated | none |
| Conventions, A₁ monoid | basis f₁ = (1,1), f₂ = (1,−1) | P = {x ≥ \|y\|}; σ_P = {p ≥ \|q\|}, rays (1,1), (1,−1), det = 2; (1,−1) kills f₁ + f₂ | as stated | none |
| 0.1, sharp ⇔ interior to interior; finite cokernel ⇔ injective dual | h : ℕ → ℕ², 1 ↦ (1,1); h = 0 | interior u ↦ u∘h positive on P ∖ 0 iff h⁻¹(0) = 0; `Hom(coker, ℤ) = 0` iff coker torsion | both directions hold | none |
| 0.1 Checks | ℕ²; ⟨2,3⟩; P = ℤ | four primes, `v_p = (0,1)`; 1 ≥ 0 on σ but 1 ∉ ⟨2,3⟩; σ = 0 does not span ℝ | as stated | none |
| 0.2, `ord_J` laws and the bijection | J = ⟨(2,0),(0,2)⟩; (−1,0) + ℕ²; ψ = \|a − b\|; a non-principal J with linear `ord_J` | `J^sat = {a + b ≥ 2}`; `ord = −a`; \|a − b\| convex (it is the star function in the supplier's sign, ConeComplexesAndSubdivisions §4.2 Check); if `ord_J = m` then `cm = Σ(m + pᵢ)`, Σpᵢ = 0, P sharp, so m ∈ J and J is principal | consistent; "linear ⇔ invertible" in 5.2 holds | none |
| 1.2 lifting criterion, both Checks | ℕ² → ℕ, (a,b) ↦ a + 2b and a + b; star subdivision at (1,1) | image rays (1,2), (1,1); `P_τ` for ⟨(1,1),(0,1)⟩ is ⟨(1,0),(−1,1)⟩ = `ℤ[x, y/x]`; y/x ↦ 1, x/y ↦ −1 ∉ ℕ; for a + b both ↦ 0 | as stated | none |
| 2.3 Checks | `xy = p`, `xy = p²` over ℤ_p; `k[ε]` | ℕ²; ⟨x,y,p : x + y = 2p⟩ = A₁ monoid; `R[t]` not reduced | as stated | none |
| 3.1, closures of strata = components of intersections of boundary components | cone over a square (D₁ ∩ D₃ = vertex, codimension 3); empty intersection | the vertex is a stratum closure; empty intersection gives the components of X | holds | none |
| 3.1/3.4 Checks, line and conic in `P²_k` | k = ℝ, L : z = 0, C : x² + y² = z² | `L ∩ C` one point of degree 2; strata 4; Σ_X one quadrant | false as stated | R01 |
| 3.3, `M̄_x` = Cartier boundary divisors on the star | divisor meeting the star at a stratum T | T ⊆ D since D is a union of strata, so S ⊆ D: every boundary divisor on the star passes through S; M̄ constant on irreducible S | holds | none |
| 3.4, Kato fans ⇔ cone complexes; "at most one face morphism" | self-glued `Spec ℕ²` (two height-one points identified) | smallest neighbourhood of the closed point would have 3 points, `Spec ℕ²` has 4: not a Kato fan; supplier §1.1 allows two cells sharing two faces | consistent with ConeComplexesAndSubdivisions §1.1 | none |
| 3.5 Checks | (x,y) ↦ xy; s ↦ sⁿ | dual of 1 ↦ (1,1) is a + b; 1 ↦ n, cokernel ℤ/n | as stated | none |
| 4.3 Check, blow-up at (0,1) | x = x₁t | class of x ↦ (1,1); cone map a + b, kernel ℝ(1,−1) | not log étale, as stated | none |
| 4.4 route and Checks | Kummer cover of the A₁ pair; relative interiors meeting; ZMT step | bijective on cones, lattice index 2, degree 2 over U; a rational point exists in an intersection of relative interiors; relative normalization of normal `X_τ` in a birational source is `X_τ` | route sound given the declared gap | none |
| 4.5 Check, Cremona | fans | P²: e₁, e₂, −e₁−e₂; three blow-ups add e₁+e₂, −e₁, −e₂: six rays ±e₁, ±e₂, ±(e₁+e₂) | as stated | none |
| 5.1 Check, A₁ vertex | u = (2,0) = (1,1) + (1,−1) | `min(p+q, p, p−q) = p − \|q\| = 2`; ray coordinates (1,1), minimum 1 | as stated | none |
| 5.2 universal property | Y a point mapping into U; Y normal, `J·O_Y` invertible | lift to the normalized blow-up exists: the finite cover has a section over the dense V and Y is normal | holds | none |
| 5.3, `(Iⁿ)‾ = (nJ)^sat·O_X` | empty stalk; Rees monoid of ⟨(2,0),(0,2)⟩ | I = 0, closure 0, `(nJ)^sat = ∅`; ((1,1),1) ∉ P′, 2·((1,1),1) = ((2,2),2) ∈ P′; P → `P′^sat` has group cokernel ℤ, free, so log smooth | holds given the Tor gap | none |
| gap `log-regular-tor-independence` | chart P not central | `Tor^{ℤ[P]} = Tor^{ℤ[P_F]}`, `ℤ[P_F] = ℤ[M̄_x] ⊗ ℤ[units]`, ideals correspond: reduces to Kato's case | precise and true as worded | none |
| 6.2 Check, non-commuting star subdivisions | e₁+e₂ then e₂+e₃, and the reverse | first: ⟨e₁,e₁₂,e₃⟩, ⟨e₂,e₁₂,e₂₃⟩, ⟨e₁₂,e₃,e₂₃⟩; reverse: ⟨e₁,e₂₃,e₃⟩, ⟨e₁,e₁₂,e₂₃⟩, ⟨e₁₂,e₂,e₂₃⟩ | differ, as stated | none |
| 6.5 Check, (x², y) | rays (1,1), (1,2) | `min(2a,b)` = 1, 2; det⟨(1,0),(1,1)⟩ = det⟨(1,1),(1,2)⟩ = 1 | as stated | none |
| 7.1 Checks | `x^p y` in characteristic p | ℤ²/ℤ(p,1) ≅ ℤ; at x = 0, y ≠ 0 the characteristic map is 1 ↦ p | as stated | none |
| 7.1, strata map onto opens of strata | face F ↦ F′ | `F^gp → F′^gp` has finite kernel in a lattice, so injective; the torus map is surjective, smooth in characteristic 0 | holds | none |
| 7.2 equidimensionality | Bl₀A² → A²; cone over a square with rays to r₁, r₃ | P¹ fibre, ⟨e₁,(1,1)⟩ not a cell; the 2-face on r₁, r₃ maps into the 3-dimensional interior, c′ = 2 < c = 3 | criterion detects both | none |
| 7.3 reduced fibres | xy; x²y; A₁ monoid with t ↦ v and t ↦ u | a + b onto; ray e₁ ↦ 2ℤ and `x²y = 0` non-reduced; v = 0 gives `k[u,w]/(uw)` reduced with all cells onto; u = 0 gives `k[v,w]/(v²)`, ray (1,1) ↦ 2 | criterion on all cells is right | none |
| 7.2 Check, Kummer quotient | fibre over the vertex | `k[x,y]/(x²,xy,y²)`, length 3, generic degree 2 | not flat, as stated | none |
| 8.1/8.2 Checks, nodal cubic | barycentric subdivision of the folded quadrant | two cones ⟨e₁,(1,1)⟩, ⟨e₂,(1,1)⟩ with e₁ ~ e₂: two quadrants sharing both rays; tangents y = ±x rational for char ≠ 2 | as stated; matches supplier §6.3 Check | none |
| 9.2 Check | `Spec L` over imperfect k | regular, not smooth | as stated | none |
| 9.3 dominance remark and Checks | A¹ → A², x ↦ (x,0); blow-up chart x = u, y = uv | cokernel rank 0 ≠ −1; `dlog y = dlog u + dv/v`; ℕ² → ℕ ⊕ ℤ, (a,b) ↦ (a+b, b), determinant 1 | as stated | none |

## Dependency check

Output of the direction check for this README against the merge order:
`depcheck: 46 roadmaps, 171 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.

## Verified sound

- **Declarations read: 4 of 4** (2 definitions, 2 theorems), plus the module docstring. Single
  `import Mathlib`, two `TauCeti.*` modules, both present at the pin
  (`TauCeti/Geometry/Toric/Algebraic/Cone/Basic.lean`, `…/DualSemigroup/Basic.lean`); `theorem`
  throughout; no `set_option`, no sorry'd data, no placeholder. Both definitions have real bodies
  on native carriers. The elaborated types of the declarations, as provided to this pass, carry
  every binder the README statement needs (`hi`, `hσ`, `G`, `f`); no Lean was run in this pass and
  nothing changed. `IsToricCone` at the pin is "lattice rational and salient" (not spanning), so
  the Lean carrier covers the README's "fine saturated with torsion-free group", sharp or not.
- **Headlines and padding.** The four headline groups of the Summary (dictionary, toroidal ideals,
  regularity and resolution, toroidal morphisms) all need log structures or cone complexes, which
  the pins lack; the module docstring names each with what it lacks. The two theorems stated are
  the affine model of the second headline and are neither one-tactic consequences of the library
  (Tau Ceti has the integrality of `R[sat S]` over `R[S]`, not the normality of `ℤ[Q]` nor the
  threshold) nor restatements of a definition. No padding found. No library declaration matches
  either theorem.
- **Bold targets read: all 36 sections (0.1–9.3)**, every bullet, route and Check; all 99 Check
  bullets evaluated, 97 correct, 2 false as stated (the two of R01).
- **Pinned declarations checked: all 32 names of the Mathlib and Tau Ceti contracts** exist with the cited content, among them
  `AddMonoidAlgebra.isIntegralElem_single_one_iff`,
  `AddMonoidAlgebra.isIntegral_mapDomainRingHom_inclusion_nsmulSaturation`,
  `AddSubmonoid.nsmulSaturation_inf_closure_eq` (the converse direction, as the README says),
  `TauCeti.AlgebraicGeometry.IsModification` and `.isIso_of_isFinite` (reduced source, integral
  normal target, as described), `TauCeti.Toric.Fan.IsSubdivision`, `Fan.ofCone`,
  `affineToricScheme`, `AlgebraicGeometry.Scheme.IdealSheafData.blowup`, Mathlib's `reesAlgebra`,
  `AddMonoidAlgebra.mem_ideal_span_of'_image`,
  `Scheme.Hom.exists_isIso_morphismRestrict_toNormalization`,
  `IsFinite.of_isProper_of_locallyQuasiFinite`, `IsSeparated.valuativeCriterion`.
- **Sibling citations checked: 46 section citations in 11 roadmaps**, each opened at main or at
  the open head: CrystallineCohomology CR.5:log-algebra.1–4 and CR.5.1 (the named items exist;
  log étale is defined by unique lifts, as 4.3 uses);
  AdicCoefficientsAndComparisonsPartII §§0.8, 4.1, 4.2, 4.3, 4.7 (log regular pairs with the A₁
  and empty-boundary Checks, the bijection of log ideals with their ideals, the snc-support
  facts and the intermediate-boundary statement used by the last Check of 7.1);
  ConeComplexesAndSubdivisions §§0.1–8.2 at its open head (finite complexes, two cells may share
  two faces, morphisms into no proper face, the `ConvexOn` sign, the order-function instance of
  §4.2, §7.2's Check on (x², y), §8.2 with regular cells kept, §6.3's nodal Check);
  IntegralClosureOfIdealsAndReductionsPartII Conventions, §§5.1, 6.4 (b), 6.5 at its open head;
  WeilConjectures §6.2 (any ring, support criterion); StableReduction §2.5 (Veronese
  invariance); SchemeAndStackFoundations §§0.30, 4.11, 4.13, 4.17; PurityForFlatCohomology §7.4;
  AlgebraicModuliForArithmeticGeometry §6.1 (henselian form, G-rings);
  LefschetzPencilsAndVanishingCycles §0.10 (regular log blow-up resolution, quasi-excellent);
  GroebnerGeometry §2.4. All suppliers are on main or earlier in the merge order.
- **Declared gaps: 4 of 4** have the same slug in the plan and in the supplier contracts, a named
  supplier and section, and a single precise `needs`; none asks for what the supplier section
  already states.
- **Ownership.** Searched main and the open heads for toroidal schemes, Kato fans, the cone
  complex of a toroidal scheme and toroidal modifications: no other owner. ConeComplexesAndSubdivisions,
  ToricWeakFactorization, WeightedBlowUps and NormalizedLinksAndModelFunctions name this roadmap
  as the owner of toroidal embeddings. LogCalabiYauPairs §3.1 builds the cone complex of a normal
  crossing pair on a different carrier (a coend of orthants); the README says so and claims no
  comparison. No fully qualified name of `Suggested.lean` occurs in another roadmap.
- **Locators: 125 checked for existence in 19 cached texts, about 45 of them read against the
  claim.** Read in full at the locator: Nizioł Definitions 2.1, 2.2, 3.1, 3.8, 3.9, 3.11, Lemmas
  2.3, 2.7, 2.10, 2.12, 2.14, 3.10, 3.12, 5.2, Propositions 2.6, 2.9, 3.7, 3.14, 4.2, 4.3, Theorems
  4.7 (with the "classical fan" hypothesis the README says it drops, niziol2006 line 577), 5.4,
  5.6, 5.8, Corollaries 4.8, 4.11, 5.7; Abramovich–Temkin 2017 §§2.1.2, 2.3.4, 2.3.12, 2.3.16,
  5.1.1, 5.1.2, Remark 2.3.5, Lemmas 2.2.13, 2.3.13, 5.1.3, 5.3.5, Proposition 2.3.3, Theorems
  2.3.11, 2.3.15, 5.2.3, Corollaries 2.3.14, 5.3.6; Abramovich–Karu §1.2, Definition 1.2, Lemmas
  1.3, 1.5, 1.7, 4.1, 5.2, Proposition 3.1; Denef Propositions 2.1, 3.3, Definition 3.1, Remarks
  2.4, 3.2; Abramovich–Chen–Marcus–Ulirsch–Wise Theorem 2.2; Brown–Mazzon (1.10.5);
  Abramovich–Caporaso–Payne Definition 6.2.4.
- **Policy.** The pull request changes only the package folder. No pull-request number, process
  word or machine path in the README or the Lean file; every target has a locator.

Source independence: 28 passages compared with 7 sources, none shared beyond what a definition forces (closest: the definition of a toroidal embedding in 9.1 beside abramovich-karu2000 line 185, a list of hypotheses); largest share niziol2006, 36 of about 160 locators; contents compared with niziol2006: independent (its §§2.1, 2.2, 3, 4, 5.1, 5.2, 5.3 fall in 2.1, 3.3, 5.1, 5.2, 6.1, 8.2, 6.4, not in order, and Layers 0, 1, 4, 7, 9 have no counterpart).

Research link: Layers 4–6 are the dictionary and resolution of Kempf–Knudsen–Mumford–Saint-Donat (1973) in Kato's (1994) log regular setting, used by Abramovich–Karu (2000) for weak semistable reduction, Abramovich–Karu–Matsuki–Włodarczyk (2002) for weak factorization and Abramovich–Temkin (2017, 2019); rests on the README's summary and consumers and on abramovich-karu2000, akmw2002, abramovich-temkin2017.

## Not verifiable

- The 15 locators into Kato, *Toric singularities*, and the 8 into Kempf–Knudsen–Mumford–Saint-Donat:
  both texts are recorded as uncertified and were not read. Ten of the Kato numbers agree with
  how the cached sources quote them ((2.1), (2.2), (5.1), (7.3), (9.1), (9.6)/(9.9), (10.1),
  (10.2), (11.6)); Theorem 6 of Chapter II, p. 90 agrees with wlodarczyk2022 line 1346. The rest
  ((3.2), (6.1), (7.1), (10.3); pp. 61, 74, 93, Theorems 9, 10*, 11*) stand on the locator alone.
- Whether the published numbering of the texts cited by arXiv numbering agrees with the versions
  read; the README states the version in each case but one (N01).
- Elaboration of `Suggested.lean`: not run in this pass.

## Questions for the author

- The module docstring lists, as not statable, only the first statement of 1.3 (the normalized
  blow-up as `A_{P,Φ_J}`). The consequence of the third statement, that the normalization of the
  blow-up of `Spec ℤ[P]` along `ℤ[J]` is the blow-up along `ℤ[(nJ)^sat]`, mentions only
  `IdealSheafData.blowup` and a normalization. I did not establish whether the pins have a
  carrier for the normalization of a scheme in its function fields that makes this a short
  statement; if they do, is it meant to be stated, or is the Veronese form in the docstring the
  intended one?

## Source issues

- **Error** in abramovich-temkin2017 at Lemma 5.3.5, proof, printed pp. 43–44: the source says the Rees monoid of an ideal I of P is saturated exactly when P and I are saturated; it should be exactly when P is saturated and every multiple nI is saturated (the README's ideal in ℕ³ is saturated with 2I not saturated); affects the proof.

## For the human reviewers

- Licence: Denef, *Some remarks on toroidal morphisms*, is cited as an arXiv preprint only (README References; manifest key `denef2013`); 9.2 and 9.3 rest on its Propositions 2.1 and 3.3.
- Not tested: `kato1994` and `kkms1973` are uncertified; 23 locators into them were not read against the text.
- Scope: LogCalabiYauPairs §3.1 states the cone complex of a normal crossing pair on another carrier; the README (Scope and ownership) leaves the comparison unowned by any roadmap.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3dd2ff2a5108ad2e21e6f000348e4e40b6af4644", "job": "RT-ToroidalEmbeddings~1a", "model": "fable", "worker": "chris-x26"} -->
