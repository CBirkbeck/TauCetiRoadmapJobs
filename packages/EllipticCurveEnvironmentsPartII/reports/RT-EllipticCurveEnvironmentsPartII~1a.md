<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47649#issuecomment-8118133811 -->
Red team round 1 pass a (claude) of 6c3ec3e

Verdict: accepted

**Source independence:** the whole of the README, the Lean file and the units compared by seven-word runs with 19 sources (16 files of OAI26lib, OAI26BSD, OAI26TSF, DLMF23), and 9 passages by hand at their locators; nothing shared beyond formulas and the titles of the manuscripts; largest share OAI26lib, 16 of 16 locator lines of the sections (the manuscripts carry only the eight comparison items); contents compared with OAI26lib: it has no table of contents, the sections correspond one to a file as the filed text asks, their order is forced by the needs lines, the five layers are the roadmap's own: independent.

**Research link:** Layers 1–4 state the theta-model calculus and place-by-place metrics that the formal library of OpenAI's 2026 preprints on the Birch and Swinnerton-Dyer conjecture over ℚ and on finiteness of Tate–Shafarevich groups (OAI26BSD §3.2, OAI26TSF §2.2) uses; the metrics are compared with local Néron functions. Rests on the README and on the sources read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, which carries every headline here and is not refereed (declarations found in its files); field: number theory; no cited author is the pull request's author; the lowest rung is Mathlib's Weierstrass points and Tau Ceti's sigma function.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Two small corrections and four format notes, none blocking. Every statement of the README, of `Suggested.lean` and of the two supplier units was instantiated and recomputed (table below); every supplier citation resolves at main or at the head 597216f of the pull request that adds EllipticCurveEnvironments; every cited library declaration exists at the pins; every collection locator names a declaration of its file. The one thing a reader of the roadmap repository will meet that the README does not prepare them for is a second statement of section 0.17 in a roadmap that has opened a pull request since the design (C01).

## C01 — Section 0.17 is now stated a second time, by LocalDifferentsThroughEmbeddings §4.10 at the head of its open pull request, and the README names neither the overlap nor which of the two is the owner

A reader who holds both pull requests finds the same facts (absolute values of rationals and integers at the places of ℂ, the bounds |n|⁻¹ ≤ |n|_w ≤ |n|, "nonarchimedean exactly over a prime", the loss factor with its two inequalities, roots of unity of absolute value 1) stated twice, with the same collection locators (EC/World.lean: v_inf, v_fin, v_rat_inf, v_rat_fin, v_int_fin, v_int_unit, v_p, v_int_both, not_ultra, loss, v_add, v_sum, v_of_pow), and cannot tell which section the family is to cite. I read LocalDifferentsThroughEmbeddings at the head 233d19e of pull request 9539 of the roadmap repository: its §4.10 "Worlds and their absolute values" has clauses (a) and (b) covering 0.17(a)–(d) and the root-of-unity clause of 0.17(e), for "a place of ℂ in the sense of EllipticCurveEnvironments §4.11(a)", and its consumer list sends EllipticCurveEnvironmentsPartIII to that §4.10. The README of this package says in 0.17 (line 58) and in Scope and ownership (line 597) only that the facts "belong with the places of Part I 4.11(a)".

Nothing here is false, and by the merge order this roadmap (line 173) precedes LocalDifferentsThroughEmbeddings (line 638), so 0.17 stays where it is and cannot become a citation of the later roadmap; the filed citation of that roadmap's §10 was moved down for that reason, and the reason still holds. The smallest change: one sentence at the end of 0.17 and in the Scope paragraph saying that LocalDifferentsThroughEmbeddings §4.10 states the same facts for the same places and that 0.17, the earlier of the two in the merge order, is the section to cite; and an entry for that roadmap under Downstream consumers. The matching change (its §4.10 citing EllipticCurveEnvironmentsPartII §0.17 instead of restating) is in the other pull request; it is listed for the human reviewers.

## C02 — The second theorem of `Suggested.lean` follows from the first by one structure literal

`exists_addSubgroup_carrier_discFunction_le` (Suggested.lean line 74) asks an implementer for nothing beyond `discFunction_add_le_max`: the subgroup with carrier {ρ ≤ r} has `zero_mem'` from ρ(0) = 0 ≤ r, `add_mem'` from the first theorem and `max_le`, and `neg_mem'` because Mathlib's negative of an affine point keeps its x-coordinate, so `discFunction` is unchanged by unfolding the definition. As an acceptance test it repeats the headline it follows. It would be enough to keep the ultrametric law in `Suggested.lean` and leave the subgroup statement where the README has it, in 2.7a(i) and the Summary; if the author prefers to keep the subgroup form as the visible headline, the docstring could say that it is the corollary.

## N01 — Wording that describes the making of the supplier sections

"a section added to the end of that roadmap's Layer 3 together with this roadmap" and its twin for Layer 0 (Exact supplier contracts, lines 675 and 680), "which this roadmap adds to HeightsRationalPointsAndObstructions" (line 12) and "Written into their owners as new sections" (line 603) describe the change, not the mathematics, and read as out of date once both roadmaps are on main. "CanonicalModelsAndGonality §3.10 (the base-point-free pencil trick)" and "HeightsRationalPointsAndObstructions §0.36" say the same without the history.

## N02 — Sibling parts that are still filed targets are cited in the present tense

"Part III (EllipticCurveEnvironmentsPartIII) compares ρ_w with x/y in its §1(a)", "Part III states the torsion bound in its §1(g)" (Relation to the manuscripts, items 4 and 5) and the lists of Downstream consumers describe sections of EllipticCurveEnvironmentsPartIII, the four EllipticCurveTorsorPoints roadmaps and AmbientAbelianVarietiesPartIII; none of them is on main or in an open pull request of the roadmap repository yet, so a reader cannot open these sections. "plans to" would tell the reader so.

## N03 — Two details of the unit for CanonicalModelsAndGonality §3.10

Its `*Needs:*` line names `dim_eq_degree_of_genus_eq_one` without its namespace (`TauCeti.Divisor.dim_eq_degree_of_genus_eq_one`, in `TauCeti/FieldTheory/FunctionField/Consequences/HighDegree.lean`). Its first Check takes ℓ(D + E) = 2ℓ(E) − ℓ(E − D) from Riemann–Roch in the range deg(E − D) ≥ 2g − 1; that uses exact constants (`hex`), which the Check does not say and which Tau Ceti's `TauCeti.mem_riemannRochSpace_add_poles_iff` assumes.

## N04 — Two pointers between sections that their `*Needs:*` lines do not show

The route of 2.7a is written as "the route of 2.7(b)–(c), on Mathlib's points" while 2.7 says its laws "are the case K = ℂ of 2.7a": each section sends the reader to the other, and only 2.7 writes the argument out. A clause in 2.7a saying that it reuses the argument, not the statement, of 2.7 (where |a|, |b| ≤ 1 came from 0.17(a) and is a hypothesis here) would settle the direction. The second Check of 3.9 names "the raw metric of 3.10(d)", a later section; it is used by the Check only and could say so.

## Remark on a shared id

EllipticCurveTorsorPoints, a design on the board (not yet a package), plans its own HeightsRationalPointsAndObstructions §0.36 (Cauchy–Schwarz for nonnegative quadratic functions). The second to merge renumbers its addition and its citations.

## Headline theorems and `Suggested.lean`

Headlines of the README (Summary): existence and uniqueness of the metric datum (3.13, 3.9(e), 4.14(g)); the addition law with the sections X and Y (1.1); the dimension of S(d, z), the Weierstrass basis and the pencil trick (1.4(c), 1.6(b), 1.5); the disc law (2.7, 2.7a). Stated: the disc law of 2.7a. The other three are named in the module docstring with the carriers they lack. I checked the claim: `MetrizedThetaModel` of EllipticCurveEnvironments rests on about twenty-five definitions of that roadmap's own file (`RealTorus`, `HamelProjection`, `ThetaData.thetaSigma`, `ThetaModel`, `ComplexPlace`, …), none of them in Mathlib or Tau Ceti at the pins, so 3.13, 1.1(a)–(f), 1.4–1.6 are not statable without restating that file. Clause 1.1(g) lives on Tau Ceti's carriers alone (θ₁, the lattice σ and ζ) and could be stated, but the README presents it as a comparison used by the route of 1.1(a), not as a headline, so its absence is no defect. No `set_option`, no sorry'd data, no `lemma`, three Mathlib imports, one definition with a real body.

| Declaration | Context | README | Instances and values | Result |
|---|---|---|---|---|
| `discFunction` | `{K} [Field K] (v : AbsoluteValue K ℝ) (W : WeierstrassCurve K)`; no section variables | 2.7a, definition of ρ | point at infinity: 0; y² = x³ − 2 at 5: P = (3, 5), max(1, 1)^(−1/2) = 1; 2P = (129/100, −383/1000), 25^(−1/2) = 1/5 | agrees |
| `discFunction_add_le_max` | adds `[DecidableEq K]`, `IsNonarchimedean v`, `[W.IsShortNF]`, `v W.a₄ ≤ 1`, `v W.a₆ ≤ 1` | 2.7a(i) | 14133 ordered pairs over ℚ at 2, 3, 5, 7, 11, 13, 383: 0 failures; without integrality, y² = x³ + 5⁻⁶ over ℚ₅: ρ(2/25, 3/125) = 1/5, ρ(2P) = ρ(0, 1/125) = 1 > 1/5; characteristic 2: −P = P for every point, so P + P = 0 and the chord case is the only one; trivial absolute value: ρ = 1 off 0, law holds; P + Q = 0: 0 ≤ max | true as typed; hypotheses equal the README's |
| `exists_addSubgroup_carrier_discFunction_le` | same, `{r} (hr : 0 ≤ r)` | 2.7a(i) | r = 0: {0}; r ≥ 1: all points; r < 0: empty, excluded by `hr`; ρ(−P) = ρ(P) by the definition | true; corollary (C02) |
| `pencilTrick_kernel_iff` (supplier unit) | `hF`, `s, t ∈ L(D − B)`, no place P with both in L(D − B − P), `a, b ∈ L(E)` | unit 3.10(a) | t = 0: the hypothesis forces ord_P s = B(P) − D(P) at every P, a = 0, c = −b/s; s = 0: B = D + (t), kernel L(E) × 0 = {(tc, 0)}; s = t = 0: excluded by the place-wise hypothesis as a function field has places; (⇐) s·tc − t·sc = 0 | true as typed |
| `pencilTrick_surjective_of_genus_eq_one` (supplier unit) | `hF`, `hex`, genus 1, no common base point, 1 ≤ deg D, deg D < deg E or (deg E = deg D and E − D not principal) | unit 3.10(c) | deg E > deg D ≥ 1: 2 deg E − (deg E − deg D) = deg D + deg E = ℓ(D + E); deg E = deg D, E − D not principal: ℓ(E − D) = 0, same count; E = D: image of dimension 2 deg D − 1 < 2 deg D | true as typed; hypothesis needed |

## The adversarial pass

Exact rational arithmetic unless marked numerical. Numerical rows: τ = 0.3 + 1.1i, s = 1.3 − 0.4i, trivial gauge, θ from the product of Part I 2.4(a) with 80 factors, ℘ from its q-series, g₂ from E₄. Samples for the disc rows: the thirteen points n(3, 5), |n| ≤ 6, on y² = x³ − 2; the thirteen points n(1, 1) on y² = x³ − x + 1; 41 points on y² = x³ − 7x + 10 from P = (1, 2), Q = (2, 2); places over 2, 3, 5, 7, 11, 13, 383.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.17(a)–(b) and Checks | 12 at 2, 3, 5; 8 at 2; n = ±1 | 1/4, 1/3, 1; 1/8 = 1/\|8\|; \|±1\|_w = 1 = \|n\|⁻¹ = \|n\| | true | none |
| 0.17(c)–(d) | archimedean x = y = 1; empty family; one-element family | \|2\| = 2 = loss(2)·1; \|0\| = 0 ≤ loss(0)·r needs r ≥ 0, which is stated; over a prime loss = 1 | true | none |
| 1.1(a) (numerical) | u = (0.2, 0.15), v = (0.35, −0.1) | left 0.0399079899354 + 0.1442997694331i, right 0.0399079899354 + 0.1442997694331i; the reversed difference gives the negative | true, sign as stated | none |
| 1.1(b)–(c) | [v] = 0; [u] = 0 ≠ [v] | μ(v, u)μ(−v, u) = ε(v)² = 1, both sides σ(u)²; both sides −σ(v)² | true | none |
| 1.1(d), value of Y at 0 (numerical) | z = (0.01, 0.007) | σ²x = 0.99936 − 0.00008i, σ³y = −0.99904 + 0.00012i; h(0) = 2 gives Y(0) = −1 | extension by 1 and −ε is the continuous one | none |
| 1.1(e) (numerical) | u as above; lifts (1/2, 0), (0, 1/2), (1/2, 1/2) | σ(2u) = 0.49192722 + 0.09824077i = −2yσ⁴ (to 9 digits, y by central difference); −(3x² + A)σ⁴ = −1.000000000000002, −0.9999999999999986, −0.9999999999999993 against ε(2u) = −1 | true | none |
| 1.1(g) (numerical) | α from ℘ + L′ at two points; periods | α = −3.31436 + 0.07467i at both, equal to −(π²/3)E₂(τ) = −3.3143658 + 0.0746731i; L(w + τ) − L(w) = −6.2831853i, L(w + 1) − L(w) = 0, L(1/2) = 0; Legendre η(1)τ − η(τ) = 2πi is the form of ModularCurvesPartII §1.4a at (ω₁, ω₂) = (1, τ) | true; DLMF (23.6.9) with 2ω₁ = 1 gives the same constant | none |
| 1.2(a), (c) | P = 0 at t = 0; n = 0 with P ≠ 0 and with P = 0 | 0 − 0 = 1/0 + L₀(0)/s = 0; filling f·ζ(P), defect 0·f; f = 0 forced, filling 0 | true | none |
| 1.2(e)–(f) | value at −a; f = ψ_aψ_b | D(ψ_aψ_b)(−a) = 1·ψ_b(−a) + 0; f(−a) = 0, c = 1 | true | none |
| 1.3(a), (c) | 1/f; translate; constant c | (1/f)·g = h with g ∈ S(d + k, z + w) nonzero on S; label z + w + (d + k)u − (w + ku) = z + du; N = c, D = 1 | true | none |
| 1.4(b)–(c), 1.5 | n = 0; d = 0, [z] = 0; d < 0; pencil σ², X with e = 2, w = 0 and [w] ≠ 0 | S(0, z) = 0 iff [z] ≠ 0; dimension 1; dimension 0; kernel of dimension 1, image 3 < 4; kernel 0, image 4 | true; hypotheses needed | none |
| 1.6 | d = 0, …, 8 | weights other than 1 number 1, 1, 2, 3, 4, 5, 6, 7, 8; (a(i), b(i)) = (0,0), –, (1,0), (0,1), (2,0), (1,1), (3,0), (2,1), (4,0); a(1) = 0, b(1) = 1 with 2·0 + 3·1 = 3 ≠ 1 | true | none |
| 2.7(b), 2.7a(i)–(ii) | the three samples | 14133 ordered pairs, 0 failures of ρ(P + Q) ≤ max; ρ³·max(1, \|y\|) = 1 at 448 point–place pairs | true | none |
| 2.7(c), 2.7a(iii) | pairs with ρ(P) = ρ(Q) = 1; P = Q; Q = −P | 11484 pairs, 0 failures of the two distance bounds, \|Δ\| ≤ max(…)² and √\|Δ\|ρ(P − Q) ≤ max(…); 0 ≤ ρ(0) = 0; \|2y\|·\|m′\| = \|3x² + a\| ≤ 1 | true | none |
| discriminant identity (Part I 3.9(a)), used in 2.7(c) | 200 random rational (x, y, a), b from the curve | 0 mismatches | true | none |
| 2.7(d), Check | y² = x³ + 1 | Δ = −432 = −2⁴·3³; \|Δ\| = 1 over 5, 1/27 over 3 | true | none |
| 2.7a Checks | cusp y² = x³; r = 0; r < 0 | ρ = min(1, \|x/y\|) with (x, y) = (t⁻², t⁻³); closed ball {0}, strict ball empty | true | none |
| 2.8(b) and Checks | f = x² + [x ≠ 0] on ℤ, \|x\|, \|y\| ≤ 30 | upper inequality holds; 4f − 3 ≤ f(2x) holds, 4f − 2 ≤ f(2x) fails (6 > 5); iterates x² + 4⁻ⁿ; q = x² = f − 1 = f − B/3 off 0 | true | none |
| HeightsRationalPointsAndObstructions §0.36 (unit) | f = x² + g, g periodic modulo 3, 4, 5, 7, 8, 12, 600 random rational g, A and B the least admissible | q = x²; least value of q − (f − B/3) is 0, of (f + A/2) − q is 1/40; never negative | true; lower constant attained | none |
| §0.36 Checks | f = x² + 1; A = −3 | both hypotheses with equality at A = −2, B = 3, q = x² = f − 1 = f + A/2; at x = y = 0, 2 ≤ 1 fails | true | none |
| CanonicalModelsAndGonality §3.10 (unit), Check 1 | s = 1, t = z, D = (z)_∞ | B = 0; with exact constants and deg(E − D) ≥ 2g − 1: deg D + deg E + 1 − g on both sides; hypothesis of Tau Ceti's lemma is 2g − 1 ≤ deg(A − (z)₀) with deg (z)₀ = deg (z)_∞ | true with `hex` (N03) | none |
| 3.9(e), Check 3 | N + λ², λ additive nonzero | δe^(−λ²)/ρ ≤ C·exp(−n²λ(P)²) → 0 along nP | uniqueness needs the comparison with ρ | none |
| 3.10(a)–(c) | the samples | (a) 11168 pairs, (b) 12320 pairs, (c) 448 point–place pairs: 0 failures; y² = x³ + 1, (2, 3) over 3: c_w = 1/3 ≥ 1/27, 2P = (0, 1), c_wρ(2P) = 1/3 = \|2y\|ρ⁴ | true | none |
| 3.10 zero-slope Check | y² = x³ − 7x + 10, (1, 2), (2, 2), over 5 | m = 0, P + Q = (−3, −2), P − Q = (13, 46) with 13³ − 91 + 10 = 46²; all ρ = 1 | true | none |
| 3.10(d)–(e) | P = 0; 2P = 0 ≠ P; safe points | R(0) = 0 on both sides; c_w = \|3x² + a\|ρ⁴ = e^(−4R); δ²max(1, \|x\|) = e^(2(R − N)) ∈ [1, \|Δ\|²] | true | none |
| 3.11(b)–(d) | lattice pairs; 2P = 0; n = 0 | r(2l) = r(l)² = 1 = r(l)⁴; g(A) = A as A = a ∈ ℤ; t⁰ = 1 | true | none |
| 3.12(b), (e) | z = 0; P = 0 | F(0) = 1 from θ′(τ, 0) = 1 (numerical 0.99999999999834); H(0) = δ(Q)δ(−Q)/δ(Q)² = 1 > 0 | true | none |
| 3.13 and Check | (a, b) = (0, 1) | \|Δ\|² = 186624, C_geo ≥ 186627, \|a\| + \|b\| = 1 | true | none |
| 4.14(c), (e) | s = 1, 2, 3 | s³ + 2s⁴ = 3, 40, 189; 3s⁴ ≤ s¹⁰: false, true, true; 3s ≤ s⁴: false, true, true | slack 2 suffices, 1 does not | none |
| 4.14 comparison with ν_v | HeightsRationalPointsAndObstructions §0.24 | that section has ν_v(2P) = 4ν_v(P) − log\|ψ₂(P)\|_v for P, 2P ≠ O and a bounded difference from ½log⁺\|x\|_v; ψ₂ = 2y on a short equation | the comparison uses the normalisation ν_v, not the one with log\|Δ\|/12 | none |
| 4.15(b)–(d) | exponents; d < 0; f = σ | d(N(x) + N(y) + ⟨x, y⟩) + ⟨x, z⟩ + ⟨y, z⟩ on both sides; 0 = 0·(empty product); c = e^(N(0)) = 1 | true | none |

## Supplier citations

EllipticCurveEnvironments was read at the head 597216f of the pull request that adds it; the other roadmaps on main at 0ae3147.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.17 | EllipticCurveEnvironments §1.3 | yes | yes | (b): φ takes root-of-unity values |
| 0.17 | EllipticCurveEnvironments §2.5 | yes | yes | ε, μ = ε·φ |
| 0.17 | EllipticCurveEnvironments §4.11 | yes | yes | (a): places and their absolute values, ‖p‖ = 1/p |
| 1.1 | EllipticCurveEnvironments §2.4 | yes | yes | (a): θ entire, odd, simple zeros on Λ_τ, θ′(0) = 1, laws of L |
| 1.1 | EllipticCurveEnvironments §2.5 | yes | yes | σ = s·θ(τ, c)·q, q a bicharacter, local expressions |
| 1.1 | EllipticCurveEnvironments §2.6 | yes | yes | (b) products and pull-backs, (c) σ odd, zero set, multiplier, D σ(l) = ε(l) |
| 1.1 | EllipticCurveEnvironments §2.7 | yes | yes | (a): division by ψ_a |
| 1.1 | EllipticCurveEnvironments §3.8 | yes | yes | (a)–(b): x, y through ℘, the equation, the derivatives 2y and 3x² + A |
| 1.1 | ModularCurvesPartII §1.4a | yes | yes | lattice σ, quasi-periods, Legendre relation with the sign used in the Check |
| 1.1 | SpecialFunctionsLame §5.1 | yes | yes | σ′/σ = ζ off the lattice, stated there as an auxiliary result |
| 1.1 | ThetaFunctionsAndUnitsOfCMLattices §6.1 | yes | yes | (c): addition and duplication for σ_W, off the lattice; Tau Ceti's duplication lemma is for all z |
| 1.1 | EllipticFunctionsLiouvilleTheory §2.1 | yes | yes | entire and lattice-periodic implies constant |
| 1.2 | EllipticCurveEnvironments §2.4 | yes | yes | L − 1/w analytic at 0 |
| 1.2 | EllipticCurveEnvironments §2.5 | yes | yes | ζ(0) = 0, local expressions |
| 1.2 | EllipticCurveEnvironments §2.6 | yes | yes | (b) frames of products; (c) D ψ_z at its zero |
| 1.2 | EllipticCurveEnvironments §2.7 | yes | yes | (a) division, (b) S(1, b) = ℂψ_b |
| 1.2 | EllipticCurveEnvironments §3.8 | yes | yes | (c): ζ at every lift |
| 1.3 | EllipticCurveEnvironments §2.5 | yes | yes | regularity on a set |
| 1.3 | EllipticCurveEnvironments §2.6 | yes | yes | (b) |
| 1.3 | EllipticCurveEnvironments §2.7 | yes | yes | (b): sections of degree 0 |
| 1.3 | EllipticCurveEnvironments §3.8 | yes | yes | (b), (d): values of x, the slope |
| 1.4 | EllipticCurveEnvironments §2.6 | yes | yes | (b), (c) |
| 1.4 | EllipticCurveEnvironments §2.7 | yes | yes | (a)–(d); (d) gives real characteristics α, β, and Tau Ceti's dimension holds for all of them |
| 1.5 | EllipticCurveEnvironments §2.7 | yes | yes | (a): gluing, with g₁ = h₂, g₂ = h₁ |
| 1.6 | EllipticCurveEnvironments §2.6 | yes | yes | (b) |
| 1.6 | EllipticCurveEnvironments §2.7 | yes | yes | (b), (c) |
| 2.7 | EllipticCurveEnvironments §1.1 | yes | yes | the norm of T² (Mathlib's norm of the product of circles), \|P\| ≤ 1/2 |
| 2.7 | EllipticCurveEnvironments §3.8 | yes | yes | (b), (d) |
| 2.7 | EllipticCurveEnvironments §3.9 | yes | yes | (a) chord slopes and the discriminant identity, (b) the two symmetric relations |
| 2.7 | EllipticCurveEnvironments §3.10 | yes | yes | (a), (c): additive bijections g·P, A = a, B = b |
| 2.7 | EllipticCurveEnvironments §4.11 | yes | yes | (a), (b): good means p ≥ 5 and p ∤ 4a³ + 27b² |
| 2.7a | EllipticCurveEnvironments §3.9 | yes | yes | (a), (f): the identity for a, b ∈ K; the route does not use smoothness |
| 3.9 | EllipticCurveEnvironments §2.6 | yes | yes | (c) |
| 3.9 | EllipticCurveEnvironments §3.10 | yes | yes | (c) |
| 3.9 | EllipticCurveEnvironments §4.11 | yes | yes | (a), (b) |
| 3.10 | EllipticCurveEnvironments §2.6 | yes | yes | (c) |
| 3.10 | EllipticCurveEnvironments §3.8 | yes | yes | (d) |
| 3.10 | EllipticCurveEnvironments §3.9 | yes | yes | (a) |
| 3.10 | EllipticCurveEnvironments §4.11 | yes | yes | (a), (b) |
| 3.11 | EllipticCurveEnvironments §1.1 | yes | yes | (b): G_n for n ∈ ℕ, G₀ = T² |
| 3.11 | EllipticCurveEnvironments §1.3 | yes | yes | (b), (c): χ_n for n ≥ 1, lift independence |
| 3.11 | EllipticCurveEnvironments §2.5 | yes | yes | lead |
| 3.11 | EllipticCurveEnvironments §2.6 | yes | yes | (c): lead(l + x) = μ(l, x)lead(x) |
| 3.11 | EllipticCurveEnvironments §3.10 | yes | yes | (c): g(x(P)) = x(g·P), g(y(P)) = y(g·P) |
| 3.12 | EllipticCurveEnvironments §1.1 | yes | yes | (a) |
| 3.12 | EllipticCurveEnvironments §2.4 | yes | yes | (a) |
| 3.12 | EllipticCurveEnvironments §2.5 | yes | yes | the size of σ, with the factor exp(−πv²·Im τ) |
| 3.12 | EllipticCurveEnvironments §2.6 | yes | yes | (c) |
| 3.12 | EllipticCurveEnvironments §3.8 | yes | yes | (a) |
| 3.12 | EllipticCurveEnvironments §3.10 | yes | yes | (c) |
| 3.13 | EllipticCurveEnvironments §3.10 | yes | yes | (b), (c) |
| 3.13 | EllipticCurveEnvironments §4.11 | yes | yes | (c): every law is checked in the route |
| 4.14 | EllipticCurveEnvironments §2.6 | yes | yes | (c) |
| 4.14 | EllipticCurveEnvironments §3.8 | yes | yes | (b), (d) |
| 4.14 | EllipticCurveEnvironments §4.11 | yes | yes | (c) |
| 4.15 | EllipticCurveEnvironments §2.6 | yes | yes | (c) |
| 4.15 | EllipticCurveEnvironments §2.7 | yes | yes | (b): factorisation |
| 4.15 | EllipticCurveEnvironments §4.11 | yes | yes | (c) |
| unit §0.36 | HeightsRationalPointsAndObstructions §0.18 | yes | yes | \|f(φs) − d·f(s)\| ≤ C, d > 1; applied with C = max(\|B\|, 3\|A\|/2) |

The comparison citations (not on `*Needs:*` lines) were opened as well: EllipticFunctionsLiouvilleTheory §3.1, ThetaFunctionsAndUnitsOfCMLattices §1.2(a), AbelianSchemesWithThetaStructuresAndTheirCohomology §1.2(c), SpecialFunctionsTheta §1.5, ModularCurves §1.3, EllipticCurves §§1.10 and 4.2, CanonicalModelsAndGonality §3.7, HeightsRationalPointsAndObstructions §§0.18, 0.21, 0.23, 0.24; each exists and says what the README reports of it.

The two supplier units. CanonicalModelsAndGonality: Layer 3 ends at 3.9 on main, 3.10 is free, and the README's only "3.10" is inside "Hartshorne IV.3.10–3.11"; the statement is that roadmap's subject (its §3.7 names the trick as a step and does not state it), is general (any function field, any divisors, a base divisor), is in neither library (Tau Ceti has the pencil 1, z in degree at least 2g − 1 only) nor in another roadmap, and its route derives it. HeightsRationalPointsAndObstructions: Layer 0 ends at 0.35 on main, 0.36 occurs nowhere; no section of that roadmap, no roadmap on main and no declaration at the pins states that a limit under an approximate parallelogram inequality is quadratic (Tau Ceti proves the exact law for the elliptic canonical height inline, from Mathlib's `WeierstrassCurve.Affine.approx_parallelogram_law`). Neither unit carries a record line, a gap or a source line.

## Checks of direction and sections

The outputs of the two checks, the second with its pull-request number written out:

```text
depcheck: 176 roadmaps, 1039 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (pull request 9292 at 597216f)
sections: 0 finding(s) against 0ae314757956 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- Declarations read: 3 of `Suggested.lean` and 2 of the supplier unit, each against its README statement and its elaborated type; no section variable is in play, every hypothesis is in the signature.
- Targets read: 17 sections (0.17, 1.1–1.6, 2.7, 2.7a, 2.8, 3.9–3.13, 4.14, 4.15), every clause, route and Check, and the two supplier units; 30 rows of computed values above and 5 in the table of declarations.
- Checks tested: the 54 Checks of the README and the 6 of the units, each against its section, those with numbers recomputed; none false, none vacuous (each names the variant it excludes or a boundary case that fails).
- Locators verified: 236 declaration names in 16 files of the collection's library (all found in the file named); 13 manuscript locators with their printed pages (OAI26BSD §3.2 p. 24, Definitions 3.4–3.6 p. 25, Theorem 3.7 pp. 25–26 with (iv) on p. 26, §3.2.2 p. 26, §3.2.3 p. 27, §3.2.4 p. 28; OAI26TSF §2.2 and Definition 2.7 p. 20, Definition 2.9 p. 22); DLMF (23.6.9).
- Library declarations: the 62 backticked library names of the README and 3 more of the units found at the pins (`addOrderOf_nsmul_eq_zero` is made by `to_additive`); signatures opened for the sigma addition and duplication laws (sign and "for all z" as the README says), `TauCeti.finrank_thetaSections` (0 < k, all real α, β), `TauCeti.mem_riemannRochSpace_add_poles_iff`, `TauCeti.Divisor.dim_eq_degree_of_genus_eq_one`, the parallelogram lemmas (doubling injective on the target, true for ℝ), Tate's limit, the Riemann–Roch spaces of multiples of the point at infinity (every elliptic Weierstrass curve over a field).
- Sibling citations checked: 58 rows above and 13 comparison citations.
- Ownership: searched main and the open heads by object (disc function, loss factor, pencil trick, upper parallelogram inequality, the relation of θ₁ and σ); one overlap (C01); no declaration name of `Suggested.lean` is declared by another roadmap.
- Policy: no pull-request number, machine path, gap or process word in the README, the Lean file or the units beyond N01; the pull request changes only this folder.
- Filed text: 16 sections and the preamble compared; departures: none. The three rows marked corrected in the earlier reports (the limit t = 0 in 1.2(a), the zero-slope form in the route of 3.10(b), the point 0 in the route of 3.10(e)) were recomputed and are right; the filed citation of LocalDifferentsThroughEmbeddings §10 is carried as section 0.17 because that roadmap is later in the merge order (C01); the filed additions "to CanonicalModelsAndGonality §3.7" and "to HeightsRationalPointsAndObstructions §0.18" are the units 3.10 and 0.36, at the ends of the layers of those sections, with the filed statements.

## Not verifiable

- The filed status "proved in the collection's Lean development": the library was read as text; nothing was built.
- Whether the supplier unit's Lean declarations elaborate: I ran no Lean; I compared them with the declarations they use at the pin (`riemannRochSpace`, `Divisor.degree`, `IsFunctionField`, `IsIntegrallyClosedIn`) and with the package report's record that they do.
- The sections of EllipticCurveEnvironmentsPartIII, the EllipticCurveTorsorPoints roadmaps and AmbientAbelianVarietiesPartIII that the README describes: those roadmaps have no text I could open (N02).

## Source issues

- none

Source independence: the whole of the README, the Lean file and the units compared by seven-word runs with 19 sources (16 files of OAI26lib, OAI26BSD, OAI26TSF, DLMF23), and 9 passages by hand at their locators; nothing shared beyond formulas and the titles of the manuscripts; largest share OAI26lib, 16 of 16 locator lines of the sections (the manuscripts carry only the eight comparison items); contents compared with OAI26lib: it has no table of contents, the sections correspond one to a file as the filed text asks, their order is forced by the needs lines, the five layers are the roadmap's own: independent.

Research link: Layers 1–4 state the theta-model calculus and place-by-place metrics that the formal library of OpenAI's 2026 preprints on the Birch and Swinnerton-Dyer conjecture over ℚ and on finiteness of Tate–Shafarevich groups (OAI26BSD §3.2, OAI26TSF §2.2) uses; the metrics are compared with local Néron functions. Rests on the README and on the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, which carries every headline here and is not refereed (declarations found in its files); field: number theory; no cited author is the pull request's author; the lowest rung is Mathlib's Weierstrass points and Tau Ceti's sigma function.

## For the human reviewers

- LocalDifferentsThroughEmbeddings §4.10, at the head 233d19e of pull request 9539 of the roadmap repository, states what section 0.17 here states; by the merge order (lines 173 and 638) that section should cite this one, a change in the other pull request.
- Section 2.7a and both theorems of `Suggested.lean` are the roadmap's generalisation (any nonarchimedean valued field, no condition on Δ) of the collection's `chord_rule` and `rho_ultra`, which are over ℂ with integer coefficients; the README marks it "argued here" and cites no refereed source for it.
- Sections correspond one to a file of lean/OAI/NumberTheory/RankCircuits/EC of openai/math (Apache-2.0, machine-written), as the filed text of board issue 42588 arranges them; the grouping into layers is the roadmap's.
- After the port, CanonicalModelsAndGonality §3.7 will still call the base-point-free pencil trick a target of its own section while the new §3.10 states it; the rule for additions forbids touching the old line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6c3ec3eeaa8e4959b22a6a9b9162dd06d480564d", "job": "RT-EllipticCurveEnvironmentsPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
