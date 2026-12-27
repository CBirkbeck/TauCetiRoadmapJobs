<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47649#issuecomment-8118124962 -->
Red team round 1 pass b (claude) of 6c3ec3e

Verdict: accepted

**Source independence:** 15 passages compared with 4 sources, none shared (the collection's files carry almost no prose: file titles and one docstring); largest share OAI26lib, 17 of 27 locator places; contents compared with OAI26lib's file list: the sections correspond to its files (1.1–1.3, 1.6, 2.8, 3.9–3.13, 4.14, 4.15 one file each; 1.4 and 1.5 one file; 2.7 two files), as the filed text specifies, the files have no order of their own, and the order here is forced by the needs lines (1.1 before 1.2–1.3, 1.4 before 1.5–1.6, 2.7–2.8 before 3.9–3.10, 3.11 before 3.12–3.13, 4.14 before 4.15): independent.

**Research link:** Layers 1–4 are the theta-section calculus and local metrics used in OpenAI (2026), OAI26BSD §3.2 and Theorem 3.7, and OAI26TSF Definition 2.9; 1.1(g) is the classical σ–θ₁ relation (DLMF (23.6.9)); 4.14 meets the elliptic Néron functions of HeightsRationalPointsAndObstructions §0.24. Rests on the README and on those sources as read.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose files carry the headlines (EC/MetricExists, Addition, RR, Weierstrass, read). Field: arithmetic geometry. The field-general disc law 2.7a extends the collection's rho_ultra (EC/Disk) by the same argument; no author of a source matches the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding. One small correction and five format notes, none blocking. Every statement of the README, the three declarations of `Suggested.lean` and the two supplier units were recomputed on the instances listed below; every supplier citation was opened at main or at the open head of Part I; every cited library declaration was opened at the pins; every locator into the collection's files, the manuscripts and the DLMF was read.

## Findings

None.

## C01 — The first Check of 4.14 says a slack of 1 would make (e) false "whenever" the quantities are near their bounds; it can fail, but it does not always

A reader takes from the sentence (the Check that begins "The archimedean bounds use s_w ≥ 2", line 535) that with slack 1 the bound δ³|y| ≤ s_w⁵ fails as soon as δ²|x|, δ², |a| and |b| are near 1. It fails only when the three terms of x³ + ax + b do not cancel. With δ = 1, x = 1, a = 1, b = 1 one gets |y|² = 3 and δ³|y| = √3 > 1, so the bound fails; with δ = 1, x = 1, a = −1, b = 1 one gets |y|² = 1 and δ³|y| = 1 ≤ 1, so it holds, although all four quantities sit on their bounds. What fails at s = 1 is the estimate of the route (3s⁴ ≤ s¹⁰ and 3s ≤ s⁴), as the first half of the same sentence says. The smallest change: "so with a slack of 1 at the archimedean places the route's bounds fail, and (e) itself can fail (δ = 1, x = a = b = 1 gives δ³|y| = √3)". Nothing in 4.14 depends on it.

## N01 — The comparison 1.1(g) is statable at the pins

Clause 1.1(g), θ₁(πw|τ)/(πθ₁′(0|τ)) = σ_Λ(w)·exp(−η(1)w²/2) for Λ = ℤτ + ℤ, involves only `TauCeti.jacobiThetaOne`, `PeriodPair.weierstrassSigma` and the quasi-period of `PeriodPair.weierstrassZeta_add_coe`, all at the pins; neither library nor any roadmap on main states it (searched by object: no file of the pinned Tau Ceti mentions both functions). The README does not list it among its headline theorems, so its absence from `Suggested.lean` is no defect; it would be a second acceptance statement beside the disc law if the author wants one.

## N02 — A board design plans the same new id in HeightsRationalPointsAndObstructions

The design of EllipticCurveTorsorPoints (a package at the design stage, later in the merge order) plans its own section 0.36 at the end of Layer 0 of HeightsRationalPointsAndObstructions. The second to merge renumbers its addition and its citations.

## N03 — Library names without their namespace in the unit for CanonicalModelsAndGonality

In `additions/cmg-base-point-free-pencil-trick.md` the route of (c) and the needs line name `dim_eq_degree_of_genus_eq_one`, and the first Check names `mem_riemannRochSpace_add_poles_iff`; the declarations are `TauCeti.Divisor.dim_eq_degree_of_genus_eq_one` and `TauCeti.mem_riemannRochSpace_add_poles_iff`.

## N04 — Sentences that describe the act of adding the supplier sections

"which this roadmap adds to HeightsRationalPointsAndObstructions" (Summary, line 12), "Written into their owners as new sections" (Scope and ownership, line 603) and "a section added to the end of that roadmap's Layer 3 together with this roadmap" (supplier contracts, lines 675 and 680) narrate the change; once the sections are on main, "CanonicalModelsAndGonality §3.10 states …" says the same without a history.

## N05 — The routes of 2.7 and 2.7a each point to the other

2.7 closes with "the route above is the route of 2.7a read on T²" (line 267) and 2.7a opens its route with "The route of 2.7(b)–(c), on Mathlib's points" (line 294). The argument is written out once, in 2.7, and 2.7a adds the three Mathlib inputs, so nothing is missing; saying in 2.7 only that its clauses are the case K = ℂ of 2.7a (which line 298 already says) would remove the loop.

## Declarations of `Suggested.lean` and of the supplier unit

| declaration | context | README statement | instances computed | result |
|---|---|---|---|---|
| `discFunction` (def, real body) | `{K} [Field K] (v : AbsoluteValue K ℝ) (W : WeierstrassCurve K)`; no section variables | 2.7a: ρ(0) = 0, ρ(P) = max(1, v(x))^(−1/2) | y² = x³ − 2, v = 5-adic: ρ(3, 5) = 1, ρ(129/100, −383/1000) = 25^(−1/2) = 1/5; trivial v: ρ = 1 off 0 | agrees; pattern `.some x _ _` matches Mathlib's `Point.some (x y) (h)` at the pin |
| `discFunction_add_le_max` | `[Field K] [DecidableEq K]`, `IsNonarchimedean ⇑v`, `[W.IsShortNF]`, `v W.a₄ ≤ 1`, `v W.a₆ ≤ 1` all in the signature | 2.7a(i) | P = 0: ρ(Q) ≤ max(0, ρ(Q)); Q = −P: 0 ≤ max; 14133 ordered pairs on three curves at 7 primes: 0 failures; without integrality, ℚ₅, y² = x³ + 5⁻⁶, P = (2/25, 3/125): ρ(P) = 1/5, 2P = (0, 1/125), ρ(2P) = 1 (hypothesis needed); characteristic 2: every affine point has P = −P, only chords occur; cusp y² = x³: ρ = min(1, |x/y|) | true as typed, at the README's generality |
| `exists_addSubgroup_carrier_discFunction_le` | same, `0 ≤ r` | 2.7a(i), closed balls | r = 0: ball {0}; r ≥ 1: whole group; r < 0 excluded (empty set has no identity) | true; not a one-line consequence (needs ρ(−P) = ρ(P) and the law) |
| `pencilTrick_kernel_iff` (supplier unit) | fully qualified in the supplier's namespace; `hF`, B given by `hs`, `ht`, `hB` | unit 3.10(a) | s = 0, t ≠ 0: B = D + (t), kernel L(E) × 0 = image of c ↦ (tc, 0); s = t = 0 excluded by `hB` (a function field has places); order count at a place: ord c ≥ −E + D − B | true |
| `pencilTrick_surjective_of_genus_eq_one` (supplier unit) | `hF`, `hex`, `hg`, `hB`, `hD`, `hE` | unit 3.10(c) | E = D: image of dimension 2 deg D − 1 < 2 deg D (non-principal needed); deg E > deg D: 2 deg E − (deg E − deg D) = deg D + deg E | true |

## Adversarial pass (statement, instances, values, result, change)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 0.17(b) | n = 12, 8 at a place over 2; archimedean | 1/4 ∈ [1/12, 12]; 1/8 = 1/\|8\|; 12 = \|12\| | holds | none |
| 0.17(d) | empty family, r ≥ 0; \|1 + 1\| archimedean | 0 ≤ loss·r; 2 = 2·max(1, 1) | holds | none |
| 1.1(a) | τ = 0.3 + 1.1i, s = 1.3 − 0.4i, u = (0.2, 0.15), v = (0.35, −0.1), product formula for θ, lattice sums to 150 | 0.039908 + 0.144300i on both sides | holds (7 digits) | none |
| 1.1(c) | [v] = 0; [u] = 0 | σ(u)² = σ(u)²·1 − X·0; −σ(v)² = 0 − 1·σ(v)² | holds | none |
| 1.1(e) | same data; u = (1/2, 0), (0, 1/2), (1/2, 1/2) | 0.491927 + 0.098241i both sides; −1.00000 three times = ε(2u) | holds | none |
| 1.1(d) | value at 0 | h(0) = 2, Y(0) = −1 = −ε(0); h(u) = 2ε(u)³ = 2ε(u) on ℤ² | holds | none |
| 1.1(g) | period 1 and period τ; w = 1/2; DLMF (23.6.9) at 2ω₁ = 1 | α = −η(1); −2πi − η(τ) = −η(1)τ is Legendre for (1, τ); σ = exp(ζ_Λ(1/2)z²)θ | consistent | none |
| 1.2(a) | P = 0 at t = 0; P ≠ 0 | 0 − 0 = 0 + L₀(0)/s = 0; g(0) = ζ(P) | holds | none |
| 1.2(c) | n = 0, P = 0; n = 0, P ≠ 0; n < 0 | f = 0, filling 0; f·ζ(P); tail(nt) = n·tail(t) | holds | none |
| 1.2(e)–(f) | f = ψ_aψ_b | f(−a) = 0, c = 1; value of the built section at −a is ψ_b(−a) | holds | none |
| 1.3(d) | n = 0 | D = σ(p̃)ψ_q̃ ∈ S(1, q̃), needs p ≠ 0, which 0·P + p ≠ 0 gives | holds | none |
| 1.4(b)–(c) | n = 0; d = 0, [z] = 0; d < 0; d = 1 | S(0, z) = 0 iff [z] ≠ 0; dimension 1; 0; ℂψ_z | holds | none |
| 1.5 | d = e = 2, z = 0, h = σ², X, w = 0 and [w] ≠ 0; d = e = 1 | kernel 1, image 3 < 4; 4 = 4; hypothesis empty | holds | none |
| 1.6 | i = 1, 3, 5, 7; d = 0, 1, 2, 3 | (0, 1) of weight 3 ≠ 1; (0, 1); (1, 1); (2, 1); bases 1; σ; σ², X; σ³, σX, Y | holds | none |
| 2.7(b) chord argument | assume \|x₁\| ≥ \|x₂\| > max(1, \|x₃\|) | \|x₁x₂\|² ≤ \|x₁\|·max(\|x₁x₂x₃\|, 1) gives \|x₂\| ≤ \|x₃\| or \|x₁\|\|x₂\|² ≤ 1 | contradiction, law holds | none |
| 2.7(b), (c) samples | y² = x³ − 2 (13 points), y² = x³ − x + 1 (13), y² = x³ − 7x + 10 (41), primes 2, 3, 5, 7, 11, 13, 383 | 14133 pairs, 0 failures; 448 identities ρ³·max(1, \|y\|) = 1, 0 failures | holds; counts as stated | none |
| 2.7(c) discriminant identity | 200 random rational (x, a, y²) | both sides equal | polynomial identity | none |
| 2.7a | see the table above | | holds | none |
| 2.8(b) | f = x² + [x ≠ 0] on ℤ; B = 0; f = \|x\| | B = 3 works, B = 2 fails (6 > 5); f_n = x² + 4⁻ⁿ → x²; iterates \|x\|/2ⁿ → 0 with no lower bound | holds | none |
| unit 0.36 | f = x² + 1, A = −2, B = 3; A = −3 | both hypotheses with equality, q = x² = f − B/3 = f + A/2; 2 ≤ 1 fails | holds | none |
| 3.9(e) | (N + λ², δe^(−λ²)) with λ additive | ratio to ρ_w at most C·e^(−n²λ(P)²) → 0 | wrong model excluded by the comparison with ρ_w | none |
| 3.10(a)–(c) | y² = x³ + 1, P = (2, 3) over 3; y² = x³ − 7x + 10, P = (1, 2), Q = (2, 2) over 5 | c = 1/3 ≥ 1/27, 2P = (0, 1), c·ρ(2P) = 1/3 = \|6\|; m = 0, P + Q = (−3, −2), P − Q = (13, 46), 1/ρ = max(1, 0) = 1 | holds | none |
| 3.10(d) upper inequality | P = Q of order 2 | 0 ≤ 4R(P), as e^(−4R(P)) = c(P) ≤ 1 | holds | none |
| 3.10(e) | constant \|Δ\|² | δ ∈ [ρ, \|Δ\|ρ], δ²max(1, \|x\|) ∈ [1, \|Δ\|²] | holds | none |
| 3.11(b)–(d) | [u] = 0; x = y + l; n = 0, 2 | r² = 1, r(2x) = r² = 1 = r⁴; both sides r(y)⁴r(l)²t²; g(1) = 1, values ±1 | holds | none |
| 3.12(b)–(g) | z = 0; trivial gauge; g = id | F(0) = 1; N_∞ = 0; N_g = N_∞ | holds | none |
| 3.13 | (a, b) = (0, 1) | Δ = −432, \|Δ\|² = 186624, C_geo ≥ 186627 | holds | none |
| 4.14(e) | s = 2; s = 1 | 8 + 32 = 40 ≤ 1024, 6 ≤ 16; 3 > 1 | holds for s ≥ 2 | C01 on the wording of the Check |
| 4.14 comparison | ν = −log δ | ν(2P) = 4ν(P) − log\|2y\|, the equation of HeightsRationalPointsAndObstructions §0.24 without the log\|Δ\|/4 term, as that section's ν_v | consistent | none |
| 4.15(b)–(d) | N = x² on ℤ; f = σ; d < 0 | exponents dx² + 2xz; c = 1, P₁ = 0; 0 = 0 | holds | none |

## Supplier citations of the `*Needs:*` lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.17 | EllipticCurveEnvironments §§1.3, 2.5 and 4.11 | yes (open head) | yes | root-of-unity values of φ, ε, μ; places of ℂ |
| 1.1 | EllipticCurveEnvironments §§2.4, 2.5, 2.6, 2.7 and 3.8 | yes | yes | θ, L and their periods; σ, q; division; x, y through ℘ |
| 1.1 | ModularCurvesPartII §1.4a | yes (main) | yes | sigma, quasi-periods, Legendre η(ω₁)ω₂ − η(ω₂)ω₁ = 2πi |
| 1.1 | SpecialFunctionsLame §5.1 | yes (main) | yes | σ′/σ = ζ off the lattice, stated there as an auxiliary result |
| 1.1 | ThetaFunctionsAndUnitsOfCMLattices §6.1 | yes (main, under ShortGRH) | yes | clause (c): addition and duplication of σ_W |
| 1.1 | EllipticFunctionsLiouvilleTheory §2.1 | yes (main) | yes | entire and lattice-periodic implies constant |
| 1.2 | EllipticCurveEnvironments §§2.4, 2.5, 2.6, 2.7 and 3.8 | yes | yes | 3.8(c) for ζ at every lift |
| 1.3 | EllipticCurveEnvironments §§2.5, 2.6, 2.7 and 3.8 | yes | yes | regularity is defined in 2.5 |
| 1.4 | EllipticCurveEnvironments §§2.6 and 2.7 | yes | yes | 2.7(d) gives α, β real, as `TauCeti.finrank_thetaSections` takes |
| 1.5 | EllipticCurveEnvironments §2.7 | yes | yes | gluing |
| 1.6 | EllipticCurveEnvironments §§2.6 and 2.7 | yes | yes | |
| 2.7 | EllipticCurveEnvironments §§1.1, 3.8, 3.9, 3.10 and 4.11 | yes | yes | chord relations of 3.9(b) |
| 2.7a | EllipticCurveEnvironments §3.9 | yes | yes | 3.9(f): coefficients in the field |
| 3.9 | EllipticCurveEnvironments §§2.6, 3.10 and 4.11 | yes | yes | |
| 3.10 | EllipticCurveEnvironments §§2.6, 3.8, 3.9 and 4.11 | yes | yes | |
| 3.11 | EllipticCurveEnvironments §§1.1, 1.3, 2.5, 2.6 and 3.10 | yes | yes | lead and its period law |
| 3.12 | EllipticCurveEnvironments §§1.1, 2.4, 2.5, 2.6, 3.8 and 3.10 | yes | yes | the size of σ in 2.5 |
| 3.13 | EllipticCurveEnvironments §§3.10 and 4.11 | yes | yes | the six laws of 4.11(c) |
| 4.14 | EllipticCurveEnvironments §§2.6, 3.8 and 4.11 | yes | yes | |
| 4.15 | EllipticCurveEnvironments §§2.6, 2.7 and 4.11 | yes | yes | factorisation of 2.7(b) |
| unit 0.36 | HeightsRationalPointsAndObstructions §0.18 | yes (main) | yes | limit, C/(d − 1), f̂∘φ = d·f̂ |
| unit 3.10 | no roadmap section (Tau Ceti and Mathlib only) | — | — | `TauCeti.Divisor.dim_eq_degree_of_genus_eq_one` needs 0 < deg, as used |

The sections cited for comparison only were opened as well and state what the README says of them: ThetaFunctionsAndUnitsOfCMLattices §1.2(a), AbelianSchemesWithThetaStructuresAndTheirCohomology §1.2(c), SpecialFunctionsTheta §1.5, EllipticFunctionsLiouvilleTheory §3.1, ModularCurves §1.3, EllipticCurves §§1.10 and 4.2, CanonicalModelsAndGonality §3.7, HeightsRationalPointsAndObstructions §§0.18, 0.21, 0.23 and 0.24.

## Mechanical checks

Direction of supply:

```text
depcheck: 176 roadmaps, 1039 edges, 0 problem(s)
```

Needs of the sections:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 0ae314757956 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The two new supplier sections, CanonicalModelsAndGonality §3.10 and HeightsRationalPointsAndObstructions §0.36, are not on main yet, as expected of additions: main's last units there are 3.9 and 0.35, so both ids are the next free ones, and neither README mentions the new id.

## Verified sound

- Declarations read: 3 of `Suggested.lean` and 2 of the supplier unit. Padding: none. Headline theorems of the README: existence and uniqueness of the metric datum (3.13, 3.9(e), 4.14(g)), the addition law (1.1), theta sections (1.4(c), 1.5, 1.6(b)), discs (2.7a). The first three need Part I's carriers, which the pins lack, and the module docstring says so for each; the fourth is stated.
- Targets read: 17 sections of the README (0.17, 1.1–1.6, 2.7, 2.7a, 2.8, 3.9–3.13, 4.14, 4.15), the comparison with the manuscripts, and the 2 supplier units.
- Locators verified: all of them. 240 declaration names in 15 files of OAI26lib at commit 25d68c0 (every name the README lists is declared in its file; EC/Regular.lean, cited by description, exists); `exists_geo` has no hypothesis (OAI26lib EC/MetricExists.lean line 17); 8 manuscript items (OAI26BSD lines 1130, 1155, 1165, 1174, 1180, 1243, 1253, 1327; OAI26TSF lines 971, 1022, 1047–1052) on the printed pages given; DLMF23 (23.6.9) (line 357).
- Checks tested: 54 Checks and 5 convention witnesses of the README and 6 Checks of the units, by the computations in the tables; one wording slip (C01), none false in its stated values.
- Sibling citations checked: 22 rows of the table above, and 12 sections cited for comparison.
- Library declarations opened at the pins: 24 of Mathlib (the five further Mathlib names are the basic notions `AbsoluteValue`, `AnalyticAt`, `FiniteDimensional`, `Module.finrank` and the point type, met in the statements read) and 33 of Tau Ceti named in the README, each under the name and namespace the README gives, and 2 named in the unit (N03).
- Duplication by object: no pinned declaration and no roadmap states the disc law for a general nonarchimedean field (Tau Ceti's `WeierstrassCurve.formalPointFiltration` is the special case the README compares with), the θ₁–σ relation, the base-point-free pencil trick beyond the pencil 1, z, or a quadratic Tate limit under an approximate parallelogram inequality.
- Policy: nothing outside the folder but the two units; no pull-request number, machine path, `lemma` or `set_option` in the README, the Lean file or the units.
- Filed text: 16 sections compared (§§1–16, with the scope, statuses, conventions and ownership paragraphs before them); departures: none. The filed citation of LocalDifferentsThroughEmbeddings §10 is carried as section 0.17 of this roadmap, that roadmap being later in the merge order; the rows `corrected: F03` and `corrected: F04` of the package's report change two steps of the route of 3.10 and no statement, and both corrected steps were recomputed (m = 0 on y² = x³ − 7x + 10; R(0) = 0). The filed additions to CanonicalModelsAndGonality and HeightsRationalPointsAndObstructions are carried as the units §3.10 and §0.36 with the filed statements.

Source independence: 15 passages compared with 4 sources, none shared (the collection's files carry almost no prose: file titles and one docstring); largest share OAI26lib, 17 of 27 locator places; contents compared with OAI26lib's file list: the sections correspond to its files (1.1–1.3, 1.6, 2.8, 3.9–3.13, 4.14, 4.15 one file each; 1.4 and 1.5 one file; 2.7 two files), as the filed text specifies, the files have no order of their own, and the order here is forced by the needs lines (1.1 before 1.2–1.3, 1.4 before 1.5–1.6, 2.7–2.8 before 3.9–3.10, 3.11 before 3.12–3.13, 4.14 before 4.15): independent.

Research link: Layers 1–4 are the theta-section calculus and local metrics used in OpenAI (2026), OAI26BSD §3.2 and Theorem 3.7, and OAI26TSF Definition 2.9; 1.1(g) is the classical σ–θ₁ relation (DLMF (23.6.9)); 4.14 meets the elliptic Néron functions of HeightsRationalPointsAndObstructions §0.24. Rests on the README and on those sources as read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose files carry the headlines (EC/MetricExists, Addition, RR, Weierstrass, read). Field: arithmetic geometry. The field-general disc law 2.7a extends the collection's rho_ultra (EC/Disk) by the same argument; no author of a source matches the pull request's author.

## Not verifiable

- Elaboration of `Suggested.lean` and of the unit's declarations: no Lean was run in this pass; the signatures were read against Mathlib and Tau Ceti at the pins and against the elaborated types recorded for the three declarations.
- "Agree to fifteen digits" in the second Check of 1.1: recomputed to seven digits only (truncated lattice sums for ℘).
- The lists of sections that the consumers use (Downstream consumers): those roadmaps exist on the board only as filed targets; Part III's filed text does cite the sections named, but its own section numbers (§1(a), §1(g)) are not yet a README.
- A refereed statement of 2.7a at its generality (every nonarchimedean absolute value, no condition on Δ): the README gives none and argues it; the argument was checked in full above.

## Source issues

- none

## For the human reviewers

- **Licence.** The README's sections correspond file by file to sixteen files of openai/math (folder lean/OAI/NumberTheory/RankCircuits/EC, Apache-2.0, commit 25d68c0), restated in prose; the filed text (board issue 42588) fixes that correspondence.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6c3ec3eeaa8e4959b22a6a9b9162dd06d480564d", "job": "RT-EllipticCurveEnvironmentsPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x75"} -->
