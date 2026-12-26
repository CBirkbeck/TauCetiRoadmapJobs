# DESIGN-EllipticCurveEnvironments: report

## What the design covers

`packages/EllipticCurveEnvironments/design/README.md` and `design/plan.json` design Part I of the three-part family filed as board issue #41709: 4 layers, 14 sections, ids 1.1–1.3, 2.4–2.7, 3.8–3.10 and 4.11–4.14 with the filed § number as minor id (triage C1), and the filed §15 as the closing section "Relation to the manuscript".

- **Layer 1, the real torus** (filed §§1–3): T² = (ℝ/ℤ)² with its norm, grids G_n ≅ (ℤ/n)², division by n (1.1); bicharacters, perfect bicharacters and orthogonality (1.2); Hamel projections, the phase φ and the Weil pairing χ_n with its explicit formula, plus the filed §3 Remark as the stated clause 1.3(d) (comparison with the analytic Weil pairing of ModularCurvesPartII §1.5).
- **Layer 2** (filed §§4–7): θ(τ, w) and L as specialisations of Tau Ceti's θ₁, the uniformisation facts, the chord law with ζ-slope (through the addition to EllipticFunctionsLiouvilleTheory), lattices with given invariants (2.4); theta data, frames, σ, ψ_z, x, y, ζ, ε, μ, lead, multipliers, changes of frame, local expressions, S(d, z), regularity (2.5); the calculus (2.6); division, gluing, factorisation, generic statements, and the filed §7 Remark as the stated clause 2.7(d): S(d, z) ≅ `TauCeti.thetaSections` d τ (d/2 + v(z)) (d/2 − u(z)) for d ∈ ℕ.
- **Layer 3** (filed §§8–10): the coordinates and chord law on T² (3.8); curves given by coordinates, with a curve of type (a, b) defined as an isomorphism onto Mathlib's points (as the filed text now does), transport along ring maps through Tau Ceti `mapAlongHom`, the filed §9 Remark as 3.9(e) and general coefficients as 3.9(f) (3.9); theta data that fit (a, b) and theta models, with ζ(g·P) = g(ζ(P)) at torsion points (3.10).
- **Layer 4** (filed §§11–14): places of ℂ, traces, metrized theta models, the filed §11 Remark as 4.11(d) (4.11); bases, levels, heights and the filed §12 Remark as the rank bound 4.12(a) (4.12); the collection's unramifiedness with the Galois clause of the filed §13(a) Remark kept inside (a), adequate fields, environments, jobs with the auxiliary torsion point as a datum, and the job facts (4.13); angles, matching, admissible curves, the existence statement as a proposition (T3), and the filed §14 Remark as 4.14(e) (4.14).

Choices recorded in the Conventions: the Hamel projection β is a standing parameter, every statement holds for every β, and the existence statement is a proposition attached to β (triage G3); the auxiliary torsion point of a job is a datum and the extensions act(h) are quantified (G3, statement hygiene); the transport of 3.9(d) is the cited Tau Ceti homomorphism, unique, so no choice remains there.

**Departures from the triage brief, because the filed text changed after the triage** (the worker re-read board issue #41709 at the start of this job; `requests.log`: "the board's record of its form differs from it"). The current filed text:
- adds a Remark to §7 comparing S(d, z) with Tau Ceti's `thetaSections`. This replaces the triage's G1 (a new 2.5a through `TauCeti.AppellHumbertData.thetaSpace`): the filed Remark is carried as 2.7(d), checked by hand (Adversarial pass), and no 2.5a is added. The dimension of S(d, z), the triage's reason for the Appell–Humbert route, is the filed §4 of EllipticCurveEnvironmentsPartII ("The dimension of the spaces of theta sections", read in `packages/EllipticCurveEnvironmentsPartII/filed.md`), so it is not stated here. With G1 gone, the two ShortGRH roadmaps the triage added as suppliers (AbelianSchemesWithThetaStructuresAndTheirCohomology, ThetaFunctionsAndUnitsOfCMLattices) are not cited.
- defines a curve of type (a, b) in §9(c) as a group isomorphism onto Mathlib's points (the triage's G2) and gives §9(d) through `mapAlongHom` as "the only such map" (the triage's G3 item for §9(d)). The §9 Remark (comparison) is 3.9(e); the triage's "3.9e" id becomes clause (e) of 3.9; general field coefficients (rest of G2) are 3.9(f).
- names the χ_n of §3(c) "the Weil pairing" (the other parts call it the Fourier pairing); carried.
- adds standard terms to the §14 Remark (Tau Ceti Frobenius trace and quadratic twist); carried in 4.14(e).

## Adversarial pass

Absolute values and norms are written abs(·) and norm(·) in the table.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) projection, norm | z = (0.7, 0.2); z = (0.3, −0.4); z = (1, 0) | norm([z]) = 0.3 < 0.7; norm([z]) = 0.4 = norm(z); [z] = 0 and norm(z) = 1 ≥ 1 | holds; equality needs norm(z) ≤ 1/2 | Check added |
| 1.1(b) grids | n = 0, 1, 2, 3 | G₀ = T² infinite; G₁ = {0}, #=1; G₂: 4 points, nonzero ones of norm 1/2, 2·(1/2) = 1 ≥ 1; #G₃ = 9 | holds for n ≥ 1; n = 0 excluded from the finite description | Checks added |
| 1.1(c) order of [(1/n, 0)] | n = 1, 3 | n = 1: the point is 0, order 1; n = 3: 3·(1/3) = 1 ∈ ℤ, 1·(1/3), 2·(1/3) ∉ ℤ | holds | none |
| 1.1(d) division | n = 0, m = 2; n = 2, m = 0 | z/0 = 0, 0·(z/0) = 0 ≠ z; z/(0·2) = 0 = (z/2)/0; z/(2·0) = 0 = (z/0)/2 | cancellation needs n ≥ 1; composition holds for all | Check added |
| 1.2 bicharacter laws | A = {0}; A = (ℤ/2)² with (−1)^(ad − bc) | each sum = 1 = #A; Σ_y B((1,0), y) = (1 − 1)·2 = 0; B((a,b),(a,b)) = (−1)^0 = 1 | holds | Checks added |
| 1.2 orthogonality needs alternation | A = ℤ/3, B = ω^(xy) | B(1,1) = ω; Σ_t ω^(2t) = 1 + ω² + ω⁴ = 0 ≠ 3 | the third relation fails for a non-alternating B | non-example Check |
| 1.2 orthogonality needs nondegeneracy | trivial B on ℤ/2 | Σ_y B(1, y) = 2 ≠ 0 | fails for a degenerate B | non-example Check |
| 1.3(a) Hamel projection | z with 3z ∈ ℤ²; β∘β | β(3z) = 3z = 3β(z), ℝ² torsion-free gives β(z) = z; β(z) ∈ ℚ² lies over a torsion point, so β(β(z)) = β(z) | holds | none |
| 1.3(b) phase | l = (a, b), l′ = (c, d); x with βx = (p, q) | φ(l, l′)² = exp(2πi(ad − bc)) = 1; φ(x, (0,1))² = e(p), φ(x, (−1,0))² = e(q) | holds; converse gives p, q ∈ ℤ | none |
| 1.3(b) role of β | x = (√2, 0), y = (0, 1) without β | exp(πi·√2) has irrational argument, not a root of unity | the projection is needed | non-example Check |
| 1.3(c) explicit formula | n = 3, (i,j,k,l) = (1,0,0,1); n = 1 | area((0,1/3),(1/3,0)) = −1/9, times 2·3·πi gives e(−1/3); χ₁ = φ^2 of integral lifts = 1 | holds | Checks added |
| 1.3(c) argument order | swap P, Q | χ₃(Q, P) = e(1/3) = χ₃(P, Q)⁻¹ | reversed definition is the inverse pairing | Check added |
| 1.3(d) comparison with ModularCurvesPartII §1.5 | basis (1, τ), Im τ > 0; P ↔ (i + jτ)/n, Q ↔ (k + lτ)/n | e_n = e(−(il − jk)/n) = e((jk − il)/n) = χ_n; n = 3: e₃(1/3, τ/3) = ζ₃⁻¹ = χ₃ value | agrees; sign checked against MCPII's own Check | stated clause added |
| 2.4(a) θ = θ₁(πw)/(πθ₁′(0)) | product of both sides | e(−w/2) − e(w/2) = −2i·sin πw; (1 − Qⁿe(w))(1 − Qⁿe(−w)) = 1 − 2Qⁿcos 2πw + Q²ⁿ; both = (sin πw/π)∏(1 − 2Qⁿcos 2πw + Q²ⁿ)/(1 − Qⁿ)² | holds | none |
| 2.4(a) translation by τ | θ₁ law at (m, n) = (0, 1), z = πw | (−1)·e^(−iπτ)·e^(−2iπw) = −e(−τ/2 − w) | holds | none |
| 2.4(a) L laws | log-derivative of the two translation laws; oddness | L(w + 1) = L(w); L(w + τ) = L(w) − 2πi; θ odd so θ′ even so L odd; L(1/2) = L(−1/2) = −L(1/2) = 0 | holds | used in 3.8 Check |
| 2.4(b) ℘″ and the cubic | (℘′/2)² | ℘′²/4 = ℘³ − (g₂/4)℘ − g₃/4 | holds; matches Tau Ceti's weierstrassCurve a₄ = −g₂/4, a₆ = −g₃/4 | none |
| 2.4(c) fourth identity | differentiate the first identity in z, with F′ = ℘(z) − ℘(z + w′) | ℘″(z) = 2(℘(z) − ℘(z + w′))(℘(z) − ℘(w′)) + 2F(z)℘′(z) | holds | none |
| 2.4(c) tangent case | z = w′ with 2w ∉ Λ | 0 term vanishes, m = ℘″/℘′ = (6℘² − g₂/2)/℘′ = dY/dX of Y² = 4X³ − g₂X − g₃ | holds; factor 2 in m confirmed | Check added |
| 2.4(c) ℘ addition | curve (X, y = Y/2): slope m/2 | x₃ = (m/2)² − x₁ − x₂ = m²/4 − ℘(w) − ℘(w′) | holds | none |
| 2.4(d) invariants | (p, q) = (3, 1) | p³ − 27q² = 0; X³ − (3/4)X − 1/4 = (X − 1)(X + 1/2)² | singular, excluded | non-example Check |
| 2.5 Φ(l, ·) = φ(l, ·) | l ∈ ℤ² | v(l)c(y) − v(y)c(l) = v(l)u(y) − v(y)u(l) = −area(l, y); γ([l], ·) = 1; β(l) = l | holds | API bullet |
| 2.5 size of σ | identity place | Im(v(x)c(x)) = v(x)²·Im τ; area real | holds | API bullet |
| 2.5 ε sign | (1,0), (0,1), (1,1), (2,0), (1,−1) | exponents 1, 1, 3, 4, 1 give −1, −1, −1, 1, −1; (−1)^(a+b+ab): −1, −1, −1, 1, −1 | agrees with MCPII §1.4a sign | Check and convention witness |
| 2.5 q not unitary | trivial gauge, x = (0, 1) | q(x, x) = exp(πiτ), abs = exp(−π·Im τ) < 1 | non-unitary frame | Check added |
| 2.6(a) translate keeps degree | l ∈ ℤ², u ∈ ℝ² | μ(l, x+u)^d·φ(du, l) = μ(l,x)^d·φ(l,u)^d·φ(u,l)^d = μ(l,x)^d | holds | none |
| 2.6(a) pull-back degree | n = −1, 2 | ε(nl) = exp(πi·n²(a² + ab + b²)) = ε(l)^(n²); φ(nl, nx) = φ(l,x)^(n²) | degree n²d | Checks added |
| 2.6(c) σ multiplier at (0, 1) and (1, 0) | l = (0, 1): q(l, l) = e(τ/2), λ(l, x) = e(c(x)), Φ(l, x) = φ(l, x), θ(c(x) + τ) = −e(−τ/2 − c(x))θ(c(x)); l = (1, 0): q(l, l) = 1, λ(l, x) = 1, θ(c(x) + 1) = −θ(c(x)) | (0, 1): −e(−τ/2 − c(x))·e(τ/2)·e(c(x))·φ(l, x) = −φ(l, x) = ε(0, 1)φ(l, x); (1, 0): −φ(l, x) = ε(1, 0)φ(l, x) | σ(l + x) = μ(l, x)σ(x) on generators | none |
| 2.6(c) normalisation | 2σ | D_(1,0)(2σ)(0) = 2 | D σ(0) = 1 fixes the scale | Check added |
| 2.7(b) zero count | σ(2·) ∈ S(4, 0) | zeros over G₂: 4 points = d, not more | consistent with "more than d zeros force 0" | Check added |
| 2.7(b) oddness route | y ∈ G₂ ∖ 0 | [−y] = [y], μ(−2y, y) = −1, so f(−y) = −f(y); f(−·) + f vanishes over 3 > 1 points | holds | none |
| 2.7(d) multiplier transport | l = (1, 0): area(l, z) = v(z), ε = −1, q(l,l) = 1 | g(w + 1) = (−1)^d·e(v(z))·g(w) = e(d/2 + v(z))g(w) | α = d/2 + v(z) | none |
| 2.7(d) second law | l = (0, 1): c(l) = τ, area(l, z) = −u(z), q(l,l) = exp(πiτ) | (−exp(−πiτ))^d·e(−u(z) − dw) = e(d/2 − u(z) − dτ/2 − dw) | β = d/2 − u(z), matching Tau Ceti's e(β − kτ/2 − kz) | none |
| 2.7(d) holomorphy | C(0, x+y)/C(x, y) | (q(x,x)λ(x,y))^d·Φ(z,x)φ(z,x), λ(x,y) = e(v(x)t/s) | analytic, no zeros | none |
| 2.7(d) degenerate degrees | d = 0, z = 0; d = 0, [z] ≠ 0 | α = β = 0: Tau Ceti constants (mem_thetaSections_zero_iff_const); α, β not both integral: Tau Ceti 0 (thetaSections_zero_eq_bot_of_not_int) | agree with 2.7(b) | Checks added |
| 2.7(d) wrong sign variant | d = 1, z = (0, 1/4) | α = 3/4 vs d/2 − v(z) = 1/4; difference 1/2 ∉ ℤ; ±d/2 differ by d ∈ ℤ | the sign of v(z) matters, that of d/2 not | non-example Check |
| 2.7(d) σ | d = 1, z = 0 | g = s·θ(τ, ·): e(1/2) and e(1/2 − τ/2 − w) | α = β = 1/2 | Check added |
| 3.8(d) slope scaling | lifts u, w; ℘₁ = ℘_τ(c(u)), ℘₂ = ℘_τ(c(w)), D₁, D₂ the values of ℘′_τ; m_T = (L(c(u + w)) − L(c(u)) − L(c(w)))/s | y(P) − y(Q) = (D₁ − D₂)/(2s³) and m_T(x(P) − x(Q)) = m_T(℘₁ − ℘₂)/s², equal iff D₁ − D₂ = 2s·m_T(℘₁ − ℘₂), and 2s·m_T is the m of 2.4(c) | weights 2, 3, 1 consistent | none |
| 3.8 at P + Q = 0 | Q = −P | m = ζ(0) − ζ(P) − ζ(−P) = 0 | excluded from chord formulas | Check added |
| 3.9(a) smoothness | char 2; char 3 with y² = x³ + 1 | −16·(...) = 0 in char 2; in char 3, −16(4a³) = −64a³ = −a³, zero for a = 0 | char 2 excluded; char 3 needs a ≠ 0 | Check added |
| 3.9(a) discriminant expansion | point (2, 3) on y² = x³ + 1, d = 12 | d²·16(36 − 48) + 36·4(−864 − 243 + 1296) = −27648 + 27216 = −432 = −16·27 | identity holds at a sample point | none |
| 3.9(b) chord identities | (2,3), (2,3), m = 2, X = 0 | xu + uX + Xx = 4 = 0 − 4(3 − 4); xuX = 0 = (3 − 4)² − 1 | holds | Check added |
| 3.9(c) group law | P = (2, 3) on y² = x³ + 1 | 2P = (0, 1); chord (2,3),(0,1): slope 1, X = 1 − 2 − 0 = −1, Y = 1·(2 + 1) − 3 = 0; 3P = (−1, 0), 6P = 0 | order 6 | Check added |
| 3.9(d) image | j injective, P = 0 | x(0) = y(0) = 0 ∈ j(F) and 0 is in the image | holds | none |
| 3.9(f) general coefficients | a, b ∈ F not integral, j : F → K | curve over K is (j(a), j(b)); every step uses only images in F | holds | clause added |
| 3.10(a) discriminant | g₂ = −4a, g₃ = −4b | (−4a)³ − 27(−4b)² = −64a³ − 432b² = −16(4a³ + 27b²) | holds | Check added |
| 3.10(d) ζ equivariance | P torsion of order n; 2-torsion P | n·D(P) = D(nP) = D(0) = 0, D(P) = 0 in torsion-free ℂ; ζ = 0 on G₂ on both sides | holds | Check added |
| 3.10(d) context | non-torsion P | the additive map D need not vanish; no claim made | statement restricted to torsion, as filed | none |
| 4.11(a) existence of ℂ ≅ ℂ_p | cardinalities | #ℂ = 𝔠 (Mathlib), #ℂ_p = 𝔠 (DWP §0.20(v)), both algebraically closed of char 0, uncountable | Tau Ceti exists_ringEquiv_extend applies with K = ℚ | none |
| 4.11(b) trace | y² = x³ + 1 at p = 5, 7, 3 | p = 5: affine points 2+0+2+0+1 = 5, tr = 0; p = 7: 2+2+2+1+2+1+1 = 11, tr = −4; p = 3: nonsingular affine (0, ±1), Mathlib count 3, tr = 1, all projective points 4 give 0 | the collection's trace differs from Tau Ceti's frobeniusTrace at bad primes only | Checks and convention witness |
| 4.11(c) metric law at 0 | z ∈ ℤ² | σ(z) = 0, so δ_w(0)·exp(N_w(0)) = 0 and δ_w(0) = 0 | no constraint at 0 is violated | stated in (d) |
| 4.11(d) quadratic law | P = Q = 0; P = 0; Q = P | 2N(0) = 4N(0) so N(0) = 0; N(Q) + N(−Q) = 2N(Q) so N even; N(2P) = 4N(P) | holds; N(2P) = 2N(P) forces N = 0 | Check added |
| 4.11(d) lift independence | l ∈ ℤ² | μ(l, z) = ε(l)φ(l, z), ε(l) = ±1, φ a root of unity, absolute value 1 at every place | holds | clause added |
| 4.12 definition context | r ≥ 1 vs Γ = 0 | ν(Γ) = {0} cannot be C-dense in ℝ^r, r ≥ 1 | every base has Γ ≠ 0 | Check added |
| 4.12(a) span | unit e ⊥ span ν(Γ) | dist((C + 1)e, ν(P)) ≥ C + 1 > C | ν(Γ) spans | none |
| 4.12(a) rank | r = 2, Γ cyclic | ν(Γ) on a line, far points violate density | density forces r independent seeds | Check added |
| 4.12 levels | n = 0, 1 | Γ_0 = T², Γ_1 = Γ | consistent with 4.13(d) | Check added |
| 4.13(a) Galois clause | K = ℚ(i) at p = 2 and 5 | e(h(i)) − e(i) = −2e(i): norm 1/2 at 2, norm 1 at 5 | not unramified at 2, unramified at 5, matching ramification | Check added |
| 4.13(a) Galois hypothesis | K = ℚ(∛2), p = 3 | Aut(K/ℚ) = 1: condition vacuous; disc ℚ(∛2) = −108 = −2²·3³, 3 ramifies | the equivalence needs Galois | non-example Check |
| 4.13(d) numbers | ℓ = 11, k = C = 100 | d = 11¹⁰⁰ ≥ 100, odd; N′ = 32d⁴ divides N = 32d^32; d⁸ divides N; 32d⁷ < d⁸ as 32 < d | holds | Check added |
| 4.13(d) b_J | 1 ≤ n ≤ d³ | n·b_J ∈ main forces d⁸ dividing 32d⁴n with 0 < 32d⁴n ≤ 32d⁷ < d⁸ | contradiction, so n·b_J ∉ main | none |
| 4.13(d) square root of −1 | φ((1,0),(0,1/2)) | exp(πi·area((1,0),(0,1/2))) = exp(πi/2) = i; [(0,1/2)] ∈ G₂ ⊆ full as 2 divides N | K ∋ i, totally complex | convention witness |
| 4.14(a) arccos | tr(5) = 0 | θ_5 = arccos 0 = π/2 | θ_p ∈ [0, π] | Check added |
| 4.14(e) flipped prime | y² = x³ + 1, ρ = −1, p = 7 | squares mod 7: 0,1,2,4; −1 = 6 not a square; twist y² = x³ − 1: x³ ∈ {0,1,1,6,1,6,6}, x³ − 1 square at x = 1, 2, 4: 3 + 1 = 4 points, trace 4; cos(arccos(−2/√7) + π)·2√7 = 4 = (−1)(−4) | holds | Check and convention witness |
| 4.14(c) discriminant | a₁ = a₂ = a₃ = 0 | b₂ = 0, b₄ = 2a₄, b₆ = 4a₆, b₈ = −a₄²; Δ = −8(2a₄)³ − 27(4a₆)² = −64a₄³ − 432a₆²; y² = x³ + 1: −432 | holds | Check added |
| 4.14(d) existence statement | r = 0 | empty family; matching only the trace clause, untwistedness not asked; r_E ≥ 1 still | as filed; T3, no route | Check added |
| 4.14(e) untwisted case | r ≥ 1 | r = r_E and ρ = 1, so (1/p) = 1 and tr_W(p) = tr(p) | holds | none |
| EFLT §4.5 (addition) | z = w with 2w ∉ Λ; z = w with 2w ∈ Λ | first: m = ℘″/℘′; second: z + w ∈ Λ excluded by hypothesis | hypotheses exclude the half-period case at z = w | Checks in the unit |
| Conventions: area orientation | (1,0), (0,1) | area = 1·1 − 0·0 = 1 | witness | stated |

## Notions moved down from later roadmaps

None. Every supplier is on main or, for DeligneWeightsAndPurity §0.20, added by an open pull request that is earlier in the merge order (below).

## Proposed Part IIs

None beyond the family's own Parts II and III, already filed. The route of the existence statement 4.14(d) (the collection's existence term through EC/BuildEnv.lean) is planned by no part of the family; a later part on building environments would plan it.

## Gaps (planned supplier additions)

- `eflt-zeta-slope-chord-law` → **EllipticFunctionsLiouvilleTheory §4.5**, a new section at the end of its Layer 4 (after §4.4), as filed ("addition to EllipticFunctionsLiouvilleTheory §4.3"; the brief places additions at the end of a layer). Its statement, route and Checks are in the README under "Exact supplier contracts" and in the plan's `gaps[].detail`. §4.5 is free on main and in the one open pull request that touches that roadmap (#6810, whose headings equal main's). The off-tangent clauses are cited from Tau Ceti (`PeriodPair.weierstrassZeta_add`, `PeriodPair.weierstrassP_add`, `PeriodPair.derivWeierstrassP_add`), the addition is the tangent case and the ℘″ identity (triage C5). Ownership: `roadmaps grep 'weierstrassZeta_add|ζ-slope|zeta-slope'` finds no other roadmap stating it. On *Needs:* lines the unit is cited in the title form "EllipticFunctionsLiouvilleTheory Layer 4 (its section on the chord law with ζ-slope, which this roadmap adds)"; the id form `EllipticFunctionsLiouvilleTheory §4.5` gives "UNRESOLVED … not in the README" on a scratch copy, as the section check reads main. Routes, Dependencies and the contracts cite §4.5.

## Merge order and open pull requests

- **Only an open revision defines: DeligneWeightsAndPurity §0.20.** The filed text cites "DeligneWeightsAndPurity §0.5 with the items (v)–(vii) added in GlobalAndLocalRegisters Part I §1". That text now stands as DeligneWeightsAndPurity §0.20, clauses (v)–(vii), which the pull request adding GlobalAndLocalRegisters (#9167, at 53ac7d2) adds to DeligneWeightsAndPurity at the end of Layer DWP.0. The citation follows it there. The worker should name #9167 in the merge-order paragraph: this roadmap must merge after it. The dependency check places this roadmap after RankAndOrderOfVanishing only and does not see GlobalAndLocalRegisters (ORDER.txt line 623), because the citation names DeligneWeightsAndPurity, which is on main. Only clause (v), #ℂ_p = 𝔠, is a real need; clauses (vi) and (vii) are also Tau Ceti declarations (`TauCeti.IsAlgClosed.exists_ringEquiv_extend`, `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`), cited beside it (triage C3). On *Needs:* lines this section is cited in the title form "DeligneWeightsAndPurity Layer DWP.0 (its section on cardinalities through dense subsets, …)", the form the GlobalAndLocalRegisters design uses. The id form gives three "UNRESOLVED … DeligneWeightsAndPurity §0.20: mentioned in the README, never defined" lines on a scratch copy, as the section check reads DeligneWeightsAndPurity at main.
- **RankAndOrderOfVanishing** (open pull request #7620) is named in prose in 4.14 and in the Summary, as filed: its §5.3 takes the existence statement as a hypothesis. It is not on a *Needs:* line, but the dependency check counts the mention as an edge ("checked as if placed after RankAndOrderOfVanishing"). That roadmap is earlier in the merge order (line 61), so this is no defect. §5.3 "The arithmetic joint statement" exists at its head (12317da).
- **Open pull requests touching the suppliers**, read at their heads (`roadmaps show <Name> --pr N`), with the cited ids checked:
  - #6810 touches EllipticFunctionsLiouvilleTheory, SpecialFunctionsTheta, SpecialFunctionsLame, ModularCurvesPartII, DeligneWeightsAndPurity and HeightsRationalPointsAndObstructions. Their headings equal main's.
  - #6810 also touches ModularForms. It renames ModularForms §2.1 only, and §10D is unchanged.
  - #4629 and #6810 touch EllipticCurves. #4629 divides Layer 3 into §§3.1–3.6, and "Layer 3" stays valid.
  - #7284 touches DeligneWeightsAndPurity, and its headings equal main's.
  - #3027, #7685 and #8224 touch HeightsRationalPointsAndObstructions, and §§0.19, 0.23 and 0.24 remain.
  - No cited id is dropped.
- **Ownership against open pull requests.** I ran `roadmaps grep` for the ζ-slope addition and `roadmaps resolve` on the README. The resolver gave "Cross-roadmap citations found nowhere: None. Lean names found nowhere: None." Its index covers 525 open pull requests, and its Lean check skipped non-roadmap names, which I checked at the pins myself. `roadmaps overlaps` refuses a design-stage name, so it was not run for this roadmap. The board was compared by object in the triage (`reports/TARGET-EllipticCurveEnvironments.md`): no target plans theta data on ℝ², a Hamel phase, theta models, metrized theta models, bases, adequate fields or environments. The homonymous "environments" of ActivationOfProjectedProducts and SimultaneousArithmeticRealization are other objects, recorded in the Conventions.

## Dependency-check output

```
candidate: EllipticCurveEnvironments is not in the merge order yet; checked as if placed after RankAndOrderOfVanishing (the intake inserts it when its design is accepted)
depcheck: 147 roadmaps, 769 edges, 0 problem(s)
```

No UPWARD or CYCLE line. (An earlier run the same morning read 153 roadmaps and 791 edges, also with 0 problems; the merge order changed between the runs.)

## Section-check output

```
sections: 0 finding(s) against 560e1bfa50db (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

A first run gave one HELD line, because 2.5 had no *Needs:* line. I added one. A negative control on a scratch copy changed `SpecialFunctionsLame §5.1` to §5.97 and `ModularCurvesPartII §1.5` to §1.95, and gave two "UNRESOLVED … not in the README" lines: the check reads the supplier ids.

Other local checks, each giving nothing:
- the worker's `validate_plan`, with summary "4 layers, 14 targets, 46 tests, 1 gap (1 for suppliers)";
- `gates.scan_*` (LaTeX, TeX residue, pull-request numbers, process residue, private paths, layer and target ids, long fences): 0 each;
- `board.file_problems` on the three deliverables;
- `gates.manifest_text_problems` on sources.toml;
- `depgraph.sign_problems` on the README.

## Sources

- **OAI26BSD** (manuscript), cached. I checked the page markers of §3.2 (p. 24), Definitions 3.4–3.6 and Theorem 3.7 (p. 25), §3.3 (p. 30), §3.3.1.1 and Definition 3.8 (p. 31), Definitions 3.9–3.10 and Lemma 3.11 (p. 32), §3.3.1.5 with display (3.5) (p. 36) and Definition 3.15 (p. 37) at OAI26BSD lines 1110–1797. It is used only in "Relation to the manuscript".
- **OAI26lib**, the cached files EC/Torus, Bichar, Phase, Theta, Section, Sigma, Division, Factor, Coord, Curve, Model, Atlas, Job, World, Extend and Existence, RankCircuits/Place.lean and Analytic/HW.lean. I read the statements of every restated declaration. `existence` is at EC/Existence.lean; `arithmetic_of_window` at Analytic/HW.lean takes `hec : EC.Existence`.
- EC/Monomial.lean is not in the cache and was not read; the triage did not read it either. The filing says it is a proof tactic and states nothing of this roadmap, and the README carries that remark. No other text was needed, and no `needs-references.toml` was written.
- `sources.toml`: `cited_for` now names the design's ids (1.1–4.14 for OAI26lib; "Relation to the manuscript" for OAI26BSD); nothing else changed.
- References. The README's References list only the two collection texts. Classical facts are cited to the Mathlib and Tau Ceti declarations that state them and to the supplier roadmaps, which carry their own sources: orthogonality of characters, θ₁, ℘, ζ, the uniformisation, the Hasse bound, quadratic twists, inertia groups, extensions of embeddings and fixed fields. Statements I take to be new with the collection: the whole presentation on ℝ²: theta data with gauge and Hamel phase, σ, ψ_z, multipliers, changes of frame, local expressions, S(d, z) and their calculus, division and factorisation in this normalisation; the periodic ζ on T² and its slope law; theta models with the Aut(ℂ)-action and ζ-equivariance at torsion; places of ℂ as isomorphisms, metrized theta models, bases, levels, the collection's unramifiedness, adequate fields, environments, jobs, angles, matching and the existence statement. The clauses argued here (1.3(d), 2.7(d), 3.9(e)–(f), 4.11(d), 4.12(a), the Galois clause of 4.13(a), 4.14(e)) are this roadmap's, from the filed remarks.

## Untrusted text

Nothing read in the filed text, the triage, the library or the manuscript asked for any action; nothing to quote.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope, statuses, Owned elsewhere, Notation | Summary, Conventions, Scope and ownership, Exact supplier contracts | reworded; citations of DeligneWeightsAndPurity §0.5 with GlobalAndLocalRegisters Part I §1 follow the text to DeligneWeightsAndPurity §0.20 (see below); HeightsRationalPointsAndObstructions §§0.19, 0.23–0.24 kept as comparisons |
| §1 The torus and its grids | 1.1 | same (reworded); Check kept and extended |
| §2 Bicharacters | 1.2 | same (reworded); EC/Monomial.lean remark kept in the Locators |
| §3 The phase and the Weil pairing on grids | 1.3 (a)–(c); the Remark as clause 1.3(d) | same; Remark moved to a stated clause with its route; ModularCurvesPartII §1.5 on the Needs line for (d) only |
| §4 The theta and Weierstrass functions used | 2.4 (a)–(d) | same; the filed route of (d) kept in parentheses beside the shorter route through Tau Ceti `PeriodPair.exists_g₂_g₃_eq`; the addition to EllipticFunctionsLiouvilleTheory §4.3 carried as the planned EllipticFunctionsLiouvilleTheory §4.5 (end of its Layer 4), cited in title form on the Needs line; the cited sections also named by their Tau Ceti declarations (triage C3) |
| §5 Theta data and theta sections | 2.5 | same; the Remark split into API bullets (Φ(l, ·) = φ(l, ·), the size of σ) and a Check (the sign of ModularCurvesPartII §1.4a) |
| §6 The calculus of theta sections | 2.6 (a)–(c) | same |
| §7 Division and factorisation | 2.7 (a)–(c); the Remark as clause 2.7(d) | same; Remark moved to a stated clause; the Compare line kept as a Compare sentence; EllipticFunctionsLiouvilleTheory §3.2 and SpecialFunctionsTheta §1.5 moved from the Needs line to that sentence, as they are compared only |
| §8 Coordinates and the chord law on T² | 3.8 (a)–(d) | same |
| §9 Curves given by coordinates | 3.9 (a)–(d); the Remark as 3.9(e); general coefficients 3.9(f) | same; Remark moved to a stated clause; (f) added (Beyond) |
| §10 The theta model of a short integral curve | 3.10 (a)–(d) | same |
| §11 Places, traces and metrized theta models | 4.11 (a)–(c); the Remark as 4.11(d) | same; the Remark's comparison with HeightsRationalPointsAndObstructions §§0.23–0.24 kept as a Compare sentence; the cited "items (v)–(vi) of GlobalAndLocalRegisters Part I §1" follow the text to DeligneWeightsAndPurity §0.20, clauses (v)–(vi) |
| §12 Bases, levels and heights | 4.12; the Remark as the rank bound 4.12(a) | same; item (vii) follows the text to DeligneWeightsAndPurity §0.20(vii), cited with Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`; HeightsRationalPointsAndObstructions §0.19 as a Compare sentence |
| §13 Adequate fields, environments and jobs | 4.13 (a)–(d), the Remark of (a) inside (a) | same; the auxiliary torsion point "chosen once" is a datum of the job and act(h) "the chosen extension" is quantified over all extensions (statement hygiene; the filed statements hold for every choice) |
| §14 Angles, matching and the existence statement | 4.14 (a)–(d); the Remark as 4.14(e) | same; (d) stated as a proposition attached to the standing Hamel projection, status T3 as filed; the RankAndOrderOfVanishing §5.3 and HW.lean context kept in prose |
| §15 What the manuscript states | Relation to the manuscript | reworded; locators by printed number and page, not lines of build/main.tex |
| Why it matters for the library | Summary (end goal) | reworded: the three end goals ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, reached through Parts II and III |
| Known sources | References, sources.toml | carried; the filed main.tex line numbers are replaced by printed numbers (triage C2) |

The filed "Owned elsewhere" also lists "DeligneWeightsAndPurity §0.5 with the items (v)–(vii) added in GlobalAndLocalRegisters Part I §1". That text was placed by the board in DeligneWeightsAndPurity §0.20 (clauses (v)–(vii), the section the GlobalAndLocalRegisters pull request adds at the end of Layer DWP.0), and the citations follow it there.

## Beyond the filed text

- Clause 3.9(f): §9 for coefficients a, b in any field, with the filed integral statements said to be its case through ℤ → F (triage G2).
- Clause letters for the filed remarks: 1.3(d), 2.7(d), 3.9(e), 4.11(d), 4.12(a) and 4.14(e). The statements are the filed remarks, made precise.
- In 4.11(d), N_w(−P) = N_w(P) and δ_w(0) = 0, beside the filed N_w(0) = 0 and N_w(2P) = 4N_w(P).
- A shorter route for 2.4(d) through Tau Ceti `PeriodPair.exists_g₂_g₃_eq`, beside the filed route.
- The Hamel projection as a standing parameter, and the auxiliary torsion point of a job as a datum (triage G3).
- Checks beyond the filed ones, as listed in the adversarial table: the χ₃ value against ModularCurvesPartII, the root-of-unity non-example, the bicharacter non-examples, the θ₁′(0) normalisation, the tangent slope, singular invariants, the non-unitary frame, the degree-4 pull-back, the comparisons of 2.7(d) in degree 0 and 1 with the characteristic-sign non-example, the y² = x³ + 1 computations (order 6, traces at 3, 5 and 7, the twist by −1 at 7, Δ = −432), the ℚ(i) and ℚ(∛2) examples for 4.13(a), and the density non-examples for bases.
- Supplier contracts stating exactly what each Mathlib, Tau Ceti and roadmap item supplies, and the planned EllipticFunctionsLiouvilleTheory §4.5 unit.

## Doubts about the filed text

- *SpecialFunctionsLame §5.1 for the oddness of ζ.* That section is Hermite's product. It uses the oddness of Tau Ceti's ζ (`PeriodPair.weierstrassZeta_neg`) in its route and does not state it as a target. The citation stays as filed, and the declaration is cited beside it (triage C3).
- *No doubt about the truth of a filed statement.* Every clause was recomputed (table above), including the filed §7 Remark (both characteristics), the §3 Remark (the sign against ModularCurvesPartII §1.5 and its own Check) and the §13(a) Remark (it needs the Galois hypothesis, which the filing states).
- *The existence statement and β.* The filing states §14(d) for the collection's fixed Hamel projection, and the library proves it there by a closed term. This roadmap attaches it to every β, as a proposition. Whether it holds at every β is not known to me. Nothing is claimed either way, as the proposition is not asserted (status T3 as filed).

## Risks for the reviewer

- **The family's first headline has no route.** 4.14(d) is T3 by the filing.
- **Machine-written, unrefereed sources.** Every T1 route here is self-contained from Mathlib, Tau Ceti and the cited roadmaps, so the risk is confined to 4.14(d) and to the faithfulness of the restatement.
- **Discontinuous sections.** Theta sections are discontinuous functions on ℝ² (the Hamel projection and the gauge enter the frame). 2.7(d) confines the non-analytic part to the frame C_(d,z)(0, ·).
