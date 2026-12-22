<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42200#issuecomment-7940317349 -->
Red team round 1 pass a (claude) of 00e6fd5

Verdict: needs_changes

**Source independence:** 16 passages compared with 4 sources (OAI26TCD at Definition 8.1, display (8.1) and the paragraph after it, Lemma 10.3 and Remark 10.4; StacksMorphisms at 38.7, 39.1, 44.7; StacksVarieties at 48.3; four OAI26lib files), none shared beyond what the mathematics forces; largest share OAI26lib, all 10 Locator lines (about 70 file locators, against 10 of OAI26TCD and 4 of the Stacks project); contents compared with OAI26lib's folder SurfaceDeformation (a flat list of files, with the subfolder HermitianSurfaces): independent, Layer 4 alone coincides with a subfolder and the order 1 → 2 → 3 → 4 is forced by the Needs lines of 2.3, 3.2 and 4.3.

**Research link:** The headline targets are the surface geometry below the geometric deformation statement of OpenAI's 2026 preprint on the Tate conjecture for divisors and its formal library; the endpoint is the Fermat (Hermitian) surface of degree q + 1, whose unirationality is Shioda's (1974). Rests on EllipticSurfacesAndUniruledness §1.5, the README's Relation to the manuscript and OAI26TCD §8.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests for OAI26TCD and OAI26lib (openai/math, not refereed), which carry every headline. Field: algebraic geometry, theorems. No cited author matches the pull request's author. Lowest rung: pinned blow-ups and intersection numbers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The clause "H²(X, 𝔾_m)[n] = 0" of the endpoint headline is statable at the pins on the hypersurface form and is absent from `Suggested.lean`, whose docstring says it needs the Kummer Chern class

   The acceptance test is meant to carry each headline that is statable, and the README's Summary
   lists, in the headline "The endpoint", that H²(X_S, 𝔾_m)[n] = 0 for every n ≥ 1 prime to p
   (`README.md` line 33; statement 4.2(b), line 911). The module docstring of `Suggested.lean`
   (lines 54–60) and Convention (vi) (README lines 165–167) put the whole of 4.2(a)–(c) among the
   statements that are not statable, with the reason that they need the Kummer Chern class
   c₁ : Pic(X) → H²(X_ét, μ_n) and root data. That reason holds for the clauses about c₁ and does not
   hold for this one: its statement mentions neither c₁, nor a root datum, nor a pullback on
   cohomology. Its carriers exist at the pins. The sheaf 𝔾_m on the small étale site is Tau Ceti's
   `AlgebraicGeometry.Scheme.GmEtale`, a `Sheaf (smallEtaleTopology S) AddCommGrpCat`
   (`TauCeti/AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean`); its cohomology groups are
   Mathlib's `CategoryTheory.Sheaf.H` (`Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean`), an
   additive group, under the instance hypotheses `HasSheafify` and `HasExt` that the Tau Ceti files on
   the small étale site themselves carry as binders (for example
   `TauCeti/AlgebraicGeometry/Sites/Etale/Cover/Map.lean`); and the surface is the file's own
   `endpointSurface k (p ^ e + 1)`, on which it already states 4.1(f). The mathematics is the
   README's: by the remark of 4.1(a) the hypersurface is an endpoint model, by 4.1(b) it is smooth and
   integral since p^e + 1 is prime to p, and 4.2(a) with 4.1(f) at the generic point gives the
   vanishing; no sheet, book or spectral cover enters.

   The smallest repair: state it, in the hypersurface form, beside `exists_frobenius_factorization`,
   and narrow the docstring's second bullet and Convention (vi) to the clauses about c₁ (4.2(a), the
   Chern-class clause of 4.2(b), and 4.2(c)). A candidate, to be elaborated by the repair (this pass
   runs no Lean, so I checked the carriers by reading them, not by elaboration):

   ```lean
   theorem endpointSurface_nsmul_eq_zero_imp (k : Type u) [Field k] [IsAlgClosed k] (p : ℕ)
       [Fact p.Prime] [CharP k p] (e : ℕ) (he : 0 < e) (n : ℕ) (hn : (n : k) ≠ 0)
       [HasSheafify (Scheme.smallEtaleTopology (endpointSurface k (p ^ e + 1))) AddCommGrpCat.{u}]
       [HasExt.{w} (Sheaf (Scheme.smallEtaleTopology (endpointSurface k (p ^ e + 1))) AddCommGrpCat.{u})]
       (x : (Scheme.GmEtale (endpointSurface k (p ^ e + 1))).H 2) (hx : n • x = 0) : x = 0
   ```

   Instances: q = 3, n = 2 is the Fermat quartic in characteristic 3, where the statement is the
   vanishing of the 2-torsion of the Brauer group of a supersingular K3 surface (consistent with
   ρ = b₂ = 22, the Example of Layer 4); n = 1 is trivial; n = p is excluded by `hn`, as it must be
   (the README claims nothing at p). If the repair finds that the instance binders cannot be
   discharged or written at the pins, the docstring should say that, in place of the present reason.

**Summary.** One finding (P2): a clause of the endpoint headline, the vanishing of the n-torsion of
H²(−, 𝔾_m) of the endpoint surface, is statable on carriers the file already uses and is absent,
while the module docstring says that all of 4.2 needs the Kummer Chern class. Every stated result I
recomputed holds; every locator and every cross-roadmap citation I opened supports its use. Four
small corrections and three format notes, none blocking.

## C01 — Two of the four section numbers this package gives its supplier additions are taken, at their open heads, by other additions; the second to merge renumbers its addition and its citations

AlgebraicModuliForArithmeticGeometry §1.10 is cited as "which this roadmap adds" (README lines
438, 451, 1102, 1301; `additions.json`, `additions/amag-very-ample-composites.md`). The open pull
request that adds RankGapsOnThickCrosses, a supplier of this roadmap and earlier in the merge
order, adds §§1.8–1.10 to the same layer; its §1.10 is "Detection of cohomology on thickenings".
So this package is the second to merge there: its unit becomes the next free id (§1.11 as things
stand) and the four citations follow. SchemeAndStackFoundations §4.26 (README lines 434, 1100,
1282) is also the id that the open pull request adding ResolutionInPositiveCharacteristic gives
its own new section ("Ideal sheaves monomial along a strict normal crossings support"); that
roadmap is later in the merge order, so whichever of the two reaches main second renumbers. On
main today both ids are free, and §4.27 and AlgebraicVectorBundles §4.3 have no second adder.

## C02 — The Summary and the consumers paragraph speak of DivisorClassesOnSurfacesOverFiniteFields and of Part III as texts that state and assemble results, and point to "its §7", but neither has a README yet

A reader who looks for the section finds nothing: DivisorClassesOnSurfacesOverFiniteFields is a
filed target on the board whose design is still under review (no README, not in the merge order),
and TwistedBundlesAndHermitianPencilsPartIII is at the design stage. The Summary says the end
results are "both stated by DivisorClassesOnSurfacesOverFiniteFields" (line 7), the consumers
paragraph that the manuscript's Theorem 3.11 is what that roadmap "rests on (its §7)" (line 1082),
and that Part III "assembles" and "consumes" (lines 51, 1075). Part I, at its open head, writes the
same relation as "is planned to deduce" (its lines 7 and 1024). The smallest change: "planned" in
these three places, and the pointer "(its §7)" either dropped or given as the section of the filed
target.

## C03 — The digit lemma in `Suggested.lean` is a statement about three arbitrary abelian groups and names no object of the roadmap

`exists_digit_decomposition` (lines 263–271) is true as typed (the README's route of 4.3(a)
recomputed below) and is not a one-line consequence of the library, but its statement is algebra
on its own hypotheses: A, B, C, g, j, deg are free, and the README itself calls it "elementary
algebra" (line 1020). As an acceptance test of the roadmap it asks for nothing about covers, sheets
or the endpoint surface. The README keeps 4.3(a) as a target in any case. Would the author either
delete it from `Suggested.lean`, or keep it and say in the docstring that it is the algebraic
input of the lattice 4.3(c), which is not statable?

## C04 — The Needs line of 4.2 does not list the section its first Check uses

The Check "Agreement on ℙ²_k" of 4.2 (line 965) uses the projective bundle formula of
EtaleCohomologyFoundations §0.9; the supplier contracts list that section "for the Check of 4.2"
(line 1343), the `*Needs:*` line of 4.2 (lines 955–958) does not. Add it there, marked as used by
the Check only.

## N01 — The Dependencies paragraphs of Layers 2 and 4 are shorter than the Needs lines they summarise

Layer 2 (line 631) omits StableReduction §2.5 for 2.2; Layer 4 (line 1067) omits
RankGapsOnThickCrosses §1.1, SchemeAndStackFoundations §2.22 and PurityForFlatCohomology §§7.9 and
8.10 for 4.2.

## N02 — In the added unit for AlgebraicModuliForArithmeticGeometry, a Tau Ceti name stands under "Mathlib" without its namespace

`additions/amag-very-ample-composites.md`, Needs line: `ProjectiveBundles.projectiveBundle` is
Tau Ceti's `TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle`
(`TauCeti/AlgebraicGeometry/ProjectiveBundle/Basic.lean`), listed after "Mathlib".

## N03 — The Needs lines cite the three added supplier sections by layer and description, the routes by id

1.1, 2.1 and 2.2 cite "AlgebraicVectorBundles Layer 4 (its section on …)" and the like in
`*Needs:*`, and §4.3, §4.26, §4.27, §1.10 in the routes. Once the sections exist on main the Needs
lines can cite the ids.

## Adversarial pass: statements and computed values

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a), (e) cover of degree d | k ⊔ k with fibres of rank 1 and 2; d = 0; d = 1 | rank function (1, 2) not constant; d = 0 gives ∅; d = 1 gives O_S → p_*O_X bijective | holds | none |
| 1.1(d)(iii) scaling P^(s) | P = T² + a₁T + a₀, s = 0 and s = 1 | P^(0) = T², P^(1) = P; with s^i instead: 0·T² + 0·T + a₀, not monic | holds | none |
| 1.1(d)(iv) characteristic polynomial | Spec(k × k), u = (α, β), α = β | (T − α)², degree 2; minimal polynomial T − α | holds | none |
| 1.1(f), (d)(v) local isomorphism | Y = X = Spec k[T]/(T²), ν: T ↦ 0; K ⊋ κ(s) | ν^*u = 0, one value, ν not an isomorphism; with d distinct values the Vandermonde determinant ∏(a_j − a_i) ≠ 0 makes B ⊗ K → K^d bijective, so B ⊗ K → A ⊗ K is injective between spaces of dimension d | holds | none |
| Convention (ii) corners | c_Y, c_W; the point (0 : 1 : −1) | c_Y = (0:0:1): x = y = 0, w = z = 1; c_W = (0:1:0): x = w = 0, y = z = 1; z = 0 at (0:1:−1) | holds | none |
| 1.2 sheets, Checks | T² − y² − w²; T² − yw; (x²:y²:w²); T² − x²; endpoint d = 2 over 𝔽₃ | corner restrictions T² − 1, T² − 1; T², T²; D = {x² = 0}; T², T²; T² + 1 with values 1, 2, 2 on 𝔽₃ | holds | none |
| 2.1(b) threshold | h = 1, d = 65; general h, d > 64h³ | m = 9, 81 − 65 = 4², r = 4 < 9, A·A = 81 − 16 = 65; in general (a+b+c+e)² ≤ 4(hm² − d) < 4h(2m − 1) < 8hm < m² as m > 8h | holds | none |
| 2.1(a) and the step | K·K − 2n(E·p^*K) + n²(E·E) | = K·K − n² with E·E = −1, E·p^*K = 0; (f∘p)^*H^r ⊗ A′ = p^*K ⊗ E^(−n) | holds | none |
| 2.1 pairing normalisation | ℙ², O(1) | χ(O) − 2χ(O(−1)) + χ(O(−2)) = 1 − 0 + 0; χ(O(2)) − 2χ(O(1)) + χ(O) = 6 − 6 + 1 | both 1 | none |
| 2.2(a), (e) projection | characteristic 2 quadric t² + xt + yw | partials (t, w, y, x) vanish only at 0, smooth; D = {t² = yw} purely inseparable over the line; with y first D = {t(t + x) = 0} | the Check holds: generality is needed | none |
| 2.2(f) connectedness of D | ℙ² ⊔ ℙ²; T² − x² | two lines; double line connected, not reduced; depth 2 from a regular sequence of O_(ℙ²,p(ξ)) in a flat extension | holds | none |
| 2.2(d) degree p^e + 1 | threshold m, e = m + 1 | p^(m+1) + 1 ≥ 2^(m+1) + 1 > m | holds | none |
| 2.3 projected sheet | a spectral sheet; quadric with u = t | charpoly of T on R[T]/(P) is P; a section in the span of x, y, w takes equal values at the two points over a corner, so u is a fourth form | holds | none |
| 3.2(a) base(a) | c_Y, c_W | at c_Y (w = 1, y = 0): ∏(T − a_(Y,i)); at c_W: ∏(T − a_(W,i)) | holds | none |
| 3.2(c) marks | d = 2, b = Y, i = 0; count of N-factors | (u − a_(Y,1))(a_(Y,1) − a_(Y,0))(a_(W,0) − a_(W,1))(a_(W,1) − a_(W,0)) = δ at u = a_(Y,0), 0 at u = a_(Y,1); (d − 1) + 2d(d − 1) − (d − 1) = 2d(d − 1) | holds | none |
| 3.2(d) pencil | φ = (1:0); the d = 2 example | P = base(a^A) + (P_A − base(a^A)) + (T^d − T^d) = P_A; δ = (2μ_A + 2μ_Z)(−2μ_A − 2μ_Z)(2μ_A + 2iμ_Z)(−2μ_A − 2iμ_Z), zero at (1:−1) and (−i:1) = (1:i) | holds | none |
| 4.1(a)–(c) endpoint book | d = 0, 1, 2, p; corners | F_0 = 0; F_1 a plane; F_p = (T − x + y + w)^p (p odd: −(−w)^p = w^p; p = 2: −w² = w²); F_d at c_Y is T^d − (−1)^d, at c_W is T^d + 1; ∂F_d/∂X_i = ±d·X_i^(d−1) | holds | none |
| 4.1(d)–(f) factorisation | the identity with c^q + c = −1; D ≠ 0 and D = 0; q = 2 | T^(q+1) − x^(q+1) = U^q a^q + U a^(q²), y^(q+1) − (−w)^(q+1) = W^q + W, sum = v^q + v + DU with v = W + aU; with v = r + Db′, U = −(D^(q−1)b′^q + b′): v^q + v + DU = r^q + r = 0; D ≠ 0: U = −(v^q + v)/D; D = 0: D^(q−1) = 0 uses q > 1; q = 2: (c² + c + 1)b³ = 0 | holds | none |
| `exists_frobenius_factorization` | K = k; K the function field | for K = k a constant β; for the function field the residue-field map κ(η) → K is the identity, so no factorisation through a k-point; β is not asked to be over k, as in the README | true as typed, same generality as 4.1(f) | none |
| 4.2(a) criterion | Spec ℝ, n = 2; ℙ² with ψ = id | Br(ℝ)[2] = ℤ/2 and a factorisation would factor an isomorphism of ℤ/2 through 0; on ℙ²: ℤ/n generated by c₁(O(1)) | holds | none |
| 4.2 Check 3 | ψ = id, q = 3 | κ(η) → κ(y) → K with composite the identity, so K ≅ κ(y); with β over k, trdeg 2 forces y generic and X_S rational; a K3 surface is not | holds | none |
| 4.3(a) digit lemma | A = B = ℤ; A = ℤ², B = ℤ; t = 0; r = 0 with t = 0 | induction step: δ + ℓv′ ≤ 1 + ℓ(ℓ^t − 1) < ℓ^(t+1) for ℓ ≥ 2; D₀x = r(uy′) + ℓ^t(u′y′ + c′H); second Check: Σ i·v_i ≡ r⁻¹x₂ mod ℓ^t, at most ℓ²N/2 + 1 values for digits ≤ N | holds | none |
| `exists_digit_decomposition` | m ≥ 1 always (0 represents itself); t = 0; A = ℤ², j the first projection; A = ℤ ⊕ ℤ[1/ℓ] with B = ℤ ⊕ ℤ[1/ℓ]/ℤ (a divisible part) | ℓ⁰ = 1, c·x = 0 + 1·(c·x); L = (0, 1), c = 1, v ≡ r⁻¹x₂ mod ℓ^t; the divisible summand lies in ℓ^t·A; in general c = c₁·deg(jH), c₁ the exponent of the completion of A modulo the span of ker j and H, since ℓ^t divides λ·deg(jH) for the coefficient λ of H | true as typed, with one c for all t | C03 |
| 4.3(c) lattice | ℓ = char k; t = 0; k not closed | no root datum of order ℓ^t for t ≥ 1 (μ_p is trivial on reduced rings of characteristic p); ℤ/1 = 0; degree-0 classes on an integral proper curve over an algebraic extension of 𝔽_p are torsion | holds | none |
| 4.3 Examples | q = 3; p = 2, e = 1 | T⁴ = 1 at c_Y, T⁴ = −1 at c_W; F_3 = T³ + x³ + y³ + w³ in characteristic 2, cube roots of 1 on both sides | holds | none |
| Added unit, AlgebraicVectorBundles §4.3 | T² over k; e replaced by w·e | Spec k[T]/(T²); c_i ↦ w^(−(d−i))c_i | holds | none |
| Added unit, SchemeAndStackFoundations §4.26 | 𝔸² at the origin; 𝔸¹ at a point; 𝔾_m | {xT₁ = yT₀}; chart (u, t) ↦ (u, ut) has fibres a line, a point, ∅ over (0,0), (1,0), (0,1); units of k[s] are constants | holds | none |
| Added unit, SchemeAndStackFoundations §4.27 | ℙ² ⊔ ℙ²; a curve; xy on ℙ² | two lines; two points (depth 1); two lines meeting | holds | none |
| Added unit, AlgebraicModuliForArithmeticGeometry §1.10 | blow-up of ℙ² at a point | (p^*O(1) ⊗ O(−E))² = 0; (p^*O(2) ⊗ O(−E))² = 4 − 1 = 3 | holds | C01 |

## Supplier citations of the Needs lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicVectorBundles §4.1 | yes, main | yes: linear schemes, V(L) | |
| 1.1 | AlgebraicVectorBundles §4.2 | yes, main | yes: relative Spec as a right adjoint | |
| 1.1 | AlgebraicVectorBundles Layer 4, the added §4.3 | in this package | yes: (a) spectral cover, (b) characteristic polynomial, (c) local isomorphism | no other adder of §4.3 |
| 1.2 | RankGapsOnThickCrosses §1.1 | yes, open head | yes: flags, U_z, D_m | |
| 1.2 | RankGapsOnThickCrosses §1.2 | yes, open head | yes: flag over a base in degree d, split flags, panels | conditions compared with 1.2(a) and 3.1(e) |
| 1.2 | StableReduction §2.5 | yes, main | yes: relative ampleness | |
| 1.2 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, main | yes: relative very ampleness | |
| 2.1 | SchemeAndStackFoundations §0.3 | yes, main | yes: Proj and relative Proj | |
| 2.1 | SchemeAndStackFoundations §4.11 | yes, main | yes: modifications | |
| 2.1 | SchemeAndStackFoundations §5.9 | yes, main | yes: χ(O) − χ(L⁻¹) − χ(M⁻¹) + χ(L⁻¹ ⊗ M⁻¹) | |
| 2.1 | SchemeAndStackFoundations Layer 4, the added §4.26 | in this package | yes | C01 |
| 2.1 | StableReduction §4.1 | yes, main | yes: blow-up projective, O(1) the exceptional ideal | |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, main | yes | |
| 2.1 | AlgebraicModuliForArithmeticGeometry Layer 1, the added §1.10 | in this package | yes | C01 |
| 2.1 | CyclotomicClassGroupsAndStickelberger §4.3 | yes, main | yes: numerical intersection and its projection formula with the degree of the function-field extension | |
| 2.1 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | yes, main | yes: E² = −1, π^*D·E = 0 | |
| 2.2 | SchemeAndStackFoundations §4.13 | yes, main | yes: `bertini_smoothness` over an infinite field | |
| 2.2 | SchemeAndStackFoundations Layer 4, the added §4.27 | in this package | yes: (a) is what 2.2(f) uses | |
| 2.2 | ModularCurves §0.9 | yes, main | yes: miracle flatness, local constancy of rank | |
| 2.2 | StableReduction §2.5 | yes, main | yes | |
| 2.2 | CyclotomicClassGroupsAndStickelberger §4.3 | yes, main | yes | |
| 3.1 | RankGapsOnThickCrosses §1.1 | yes, open head | yes | |
| 3.1 | RankGapsOnThickCrosses §1.2 | yes, open head | yes | |
| 4.1 | SchemeAndStackFoundations §0.9a | yes, main | yes: the certificate, smoothness when N is a unit, geometric integrality for c < n | |
| 4.2 | TwistedBundlesAndHermitianPencils §1.1 | yes, open head | yes: (a) the Kummer sequence | |
| 4.2 | TwistedBundlesAndHermitianPencils §1.2 | yes, open head | yes: (c) finite generation | |
| 4.2 | TwistedBundlesAndHermitianPencils §1.3 | yes, open head | yes: (a) ker κ | |
| 4.2 | TwistedBundlesAndHermitianPencils §3.1 | yes, open head | yes: noetherian integral with regular local rings, as 4.2(a) assumes | |
| 4.2 | RankGapsOnThickCrosses §1.1 | yes, open head | yes | |
| 4.2 | EtaleCohomologyFoundations §F.0.4 | yes, main | yes: a universal homeomorphism gives an equivalence of étale sites | |
| 4.2 | EtaleCohomologyFoundations §F.3 | yes, main | yes: finiteness for proper schemes over a separably closed field | |
| 4.2 | EtaleCohomologyFoundations §F.10.2 | yes, main | yes: absolute Frobenius acts as the identity | not needed once §F.0.4 is used |
| 4.2 | LefschetzPencilsAndVanishingCycles §2.5 | yes, main | yes: cones, so H^i(𝔸^m_k, F) = 0 for i > 0 | |
| 4.2 | SchemeAndStackFoundations §2.22 | yes, main | yes: the Brauer group | |
| 4.2 | PurityForFlatCohomology §7.9 | yes, main | yes, through Part I §3.1 | |
| 4.2 | PurityForFlatCohomology §8.10 | yes, main | yes, through Part I §3.1 | |
| 4.3 | TwistedBundlesAndHermitianPencils §1.1 | yes, open head | yes | |
| 4.3 | TwistedBundlesAndHermitianPencils §4.3 | yes, open head | yes: pairs, π, the exact sequence | |
| 4.3 | SchemeAndStackFoundations §3.3 | yes, main | yes: degrees on curves | |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes, main | yes: (i) Nakai–Moishezon | |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | yes, main | yes: (b) torsion over algebraic extensions of finite fields | |
| 4.3 | EtaleCohomologyFoundations §F.3 | yes, main | yes | |
| 4.26 | StableReduction §4.1 | yes, main | yes: the blow-up of a quasi-coherent ideal of finite type is the relative Proj of the Rees algebra, with 𝒪(1) the invertible ideal I·𝒪 of the exceptional divisor | the section the package adds to SchemeAndStackFoundations Layer 4; hypotheses (quasi-coherent, finite type) agree |
| 4.26 | SchemeAndStackFoundations §0.3 | yes, main | yes: `relativeProj_closedImmersion`, the closed immersion from a graded surjection out of a symmetric algebra, pulling 𝒪(1) back to 𝒪(1) | the added unit's own roadmap |
| 4.26 | SchemeAndStackFoundations §0.8 | yes, main | yes: `etale_coordinates` at a point where the morphism is smooth | the added unit's own roadmap |
| 4.26 | SchemeAndStackFoundations §4.11 | yes, main | yes: modifications | the added unit's own roadmap |
| 4.27 | SchemeAndStackFoundations §4.13 | yes, main | yes: Serre's criterion, a normal Noetherian ring satisfies (S_2) | the added unit's own roadmap |
| 1.10 | SchemeAndStackFoundations §0.3 | yes, main | yes: `relativeProj_veronese` and `relativeProj_closedImmersion` (a surjection of graded algebras generated in degree one gives a closed immersion), which the Veronese step uses | the section the package adds to AlgebraicModuliForArithmeticGeometry Layer 1 |
| 1.10 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, main | yes: relative very ampleness through an immersion into a projective bundle, with no properness assumed | the added unit's own roadmap |
| 4.3 | AlgebraicVectorBundles §4.1 | yes, main | yes: linear schemes | the section the package adds to AlgebraicVectorBundles Layer 4 (not this roadmap's 4.3); its own roadmap |
| 4.3 | AlgebraicVectorBundles §4.2 | yes, main | yes: relative Spec as a right adjoint | the same added unit; its own roadmap |

## Dependency and section checks

The direction check printed `depcheck: 76 roadmaps, 276 edges, 0 problem(s)`: no UPWARD or CYCLE
line. The section check printed that citations of roadmaps not on main were read at the heads of
the open pull requests that add RankGapsOnThickCrosses and TwistedBundlesAndHermitianPencils, and
`sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS, UNSECTIONED).

## Headline theorems

Positioning (2.2(d)): stated, twice. The pencil (3.2(d)): not stated, named in the docstring
(books and spectral covers are not carriers at the pins; I read the two declarations the docstring
names, `CategoryTheory.CommMon.gCommRingSections` and
`TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra.pullbackGradedSections`, and found no book or
spectral cover in the pinned libraries). The endpoint (4.2(b), 4.3(e)): the Chern-class and
lattice clauses are named in the docstring; the clause on H²(−, 𝔾_m)[n] is R01. No declaration is
a one-line consequence of the library; the fifteen definitions are each used by a stated theorem.

## Verified sound

- Declarations read: 20 of 20 (15 definitions, 5 theorems), each against its elaborated type and
  its README statement; no section binder is lost (the file has no `variable`), no `set_option`,
  no `lemma`, no sorry'd data.
- Targets read: the 10 sections of the README with every clause, the Conventions, and the 4 added
  supplier units.
- Checks tested: 37 Checks and 7 Examples of the README and 14 Checks of the added units, each
  recomputed; none false, none vacuous.
- Locators verified: every file and declaration name of the 10 Locator lines and of Convention
  (iii) against OAI26lib (two are anonymous instances, read in HermitianSurfaces/Proof.lean and
  Spectral.lean; no `sorry` in the four files I read in full or in part: Proof, Param, Digits,
  Position); StacksMorphisms Lemma 38.7 (p. 85), Definition 39.1 (p. 86), Lemma 44.7 (p. 103);
  StacksVarieties Lemmas 48.2 and 48.3; OAI26TCD Definition 8.1 and display (8.1) (p. 40),
  Definition 8.2 and Proposition 8.3 (p. 41), Lemma 8.4 (p. 42), Lemma 8.5 (p. 44), Lemma 10.3
  (p. 49), Remark 10.4 (p. 50), Theorem 3.11 (p. 21), with printed page numbers read from the
  running heads.
- Pinned declarations: 38 Mathlib and Tau Ceti names of the README, the docstring and the added
  units opened at the pins, with their hypotheses (for example `finrank_pullback_snd` assumes finite and
  flat only; `isLocallyConstant_finrank` assumes local finite presentation, as the README says).
- Sibling citations checked: 51 rows above, and the comparison citations
  (EndoscopicTransferAndUnitaryTraceComparison §3.8, K3Surfaces §0.2 and its sub-target (i),
  EllipticSurfacesAndUniruledness §1.5, EtaleCohomologyFoundations §0.9).
- Ownership: no roadmap on main or open pull request states the three general additions
  (searched by object: Enriques–Severi–Zariski and tag 0FD9, Veronese and Segre under relative
  very ampleness, blow-ups embedded by generators, spectral covers over a general base); spectral
  curves over a curve are EndoscopicTransferAndUnitaryTraceComparison §3.8's, which the README
  cites as a comparison.
- Policy: the pull request changes only the package folder; no pull-request number, process
  narrative or machine path in the README or the Lean file.
Filed text: 16 sections compared; departures: none

(The sixteen: Scope, Owned elsewhere, Conventions, §§7–16, The manuscript, Relation to Part III,
and Why it matters, of the filed text of board issue 40708. The four filed additions to other
roadmaps are carried as the three added units and one citation of a pinned Tau Ceti declaration,
`AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback`, which states the filed addition to
StableReduction §2.5 in greater generality: any proper morphism, no field.)

Source independence: 16 passages compared with 4 sources (OAI26TCD at Definition 8.1, display (8.1) and the paragraph after it, Lemma 10.3 and Remark 10.4; StacksMorphisms at 38.7, 39.1, 44.7; StacksVarieties at 48.3; four OAI26lib files), none shared beyond what the mathematics forces; largest share OAI26lib, all 10 Locator lines (about 70 file locators, against 10 of OAI26TCD and 4 of the Stacks project); contents compared with OAI26lib's folder SurfaceDeformation (a flat list of files, with the subfolder HermitianSurfaces): independent, Layer 4 alone coincides with a subfolder and the order 1 → 2 → 3 → 4 is forced by the Needs lines of 2.3, 3.2 and 4.3.

Research link: The headline targets are the surface geometry below the geometric deformation statement of OpenAI's 2026 preprint on the Tate conjecture for divisors and its formal library; the endpoint is the Fermat (Hermitian) surface of degree q + 1, whose unirationality is Shioda's (1974). Rests on EllipticSurfacesAndUniruledness §1.5, the README's Relation to the manuscript and OAI26TCD §8.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests for OAI26TCD and OAI26lib (openai/math, not refereed), which carry every headline. Field: algebraic geometry, theorems. No cited author matches the pull request's author. Lowest rung: pinned blow-ups and intersection numbers.

## Not verifiable

- That the candidate statement of R01 elaborates as written: this pass runs no Lean. The carriers
  were read at the pins.
- That every OAI26lib declaration named in the Locator lines has a closed proof down to its
  imports: I confirmed the names and read four files; nothing was built.
- The source statements behind SGA and the other texts cited by the suppliers' own sections: not
  this roadmap's locators.

## Questions for the author

- None.

## Source issues

- none

## For the human reviewers

- Licence: `exists_digit_decomposition` and `exists_planeSheet_birational_pow_add_one` agree in binder names and statement shape with `lattice_digits` (HermitianSurfaces/Digits.lean) and `position` (Position.lean) of openai/math, lean/OAI; names differ. The filed text records Apache 2.0.
- Licence: OAI26TCD and OAI26lib are not refereed and say of themselves that they are machine-written; the README cites them by number and file and quotes no passage.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "00e6fd57e8effe2bf8fd046253fd07ea67000631", "job": "RT-TwistedBundlesAndHermitianPencilsPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
