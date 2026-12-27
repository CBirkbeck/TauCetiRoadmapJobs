# FIX-DESIGN-EllipticCurveEnvironmentsPartII~2

Repair of the design of EllipticCurveEnvironmentsPartII after the review REV-DESIGN-EllipticCurveEnvironmentsPartII (head 11bcfa6). Files changed: `packages/EllipticCurveEnvironmentsPartII/design/README.md`, `packages/EllipticCurveEnvironmentsPartII/design/plan.json`, `packages/EllipticCurveEnvironmentsPartII/sources.toml`. All eight findings were verified and are applied; the small correction C01 is applied too.

## F01 (P1) — applied

Summary: "σ^(d−i)X^aY^b with 2a + 3b = i ≤ d, i ≠ 1" → "σ^(d−2a−3b)X^aY^b with a ∈ ℕ, b ∈ {0, 1} and 2a + 3b ≤ d", the indexing of 1.6 (OAI26lib EC/Weierstrass.lean xpow, ypow). Verified: at d = 6 the old family has 7 members, Y² among them, against dim S(6, 0) = 6.

## F02 (P2) — applied

2.7a(i): balls "{ρ ≤ r}, {ρ < r} for r ≥ 0" → closed for r ≥ 0, strict for r > 0, plus a radius-0 Check. Summary, 2.7 Compare ("0 ≤ r < 1"), 2.7a Compare ("radius r ≥ 0") and the plan's 2.7a entries likewise. Verified: {ρ < 0} = ∅, {ρ ≤ 0} = {O}.

## F03 (P2) — applied

Plan statement fields now carry the README hypotheses: 2.7(b) P ≠ 0; 2.7(c), 2.7a(iii) P + Q ≠ 0; 3.10(a)–(d) nonzero points; 3.12(d)–(e); 4.14(d)–(e) with the range of r. Filtration test includes O. Route 3.10(e): R(2·0) = 4R(0) from R(0) = 0, not c_w; route 3.10(d) at 0 likewise. Counterexamples verified (adversarial pass).

## F04 (P2) — applied

Route of 3.10(b): "ρ(P + Q) = min(s′, 1/|m|)" → "1/ρ(P + Q) = max(1/s′, |m|)", cases split as |m| ≤ 1/s′ or |m| > 1/s′ before inverting. Verified: y² = x³ − 7x + 10, P = (1, 2), Q = (2, 2) over 5 has m = 0, ρ(P + Q) = 1; now a Check. Filed step (row §10).

## F05 (P2) — applied

1.3 Check: "constants … with N = D = 1" → the constant c with N ≡ c, D ≡ 1 in S(0, 0); N = D = 1 works only for c = 1. Plan test likewise. Verified: the old witness reads 1 = 2 at c = 2, the new 2 = 2·1 (OAI26lib EC/Regular.lean ell_const).

## F06 (P2) — applied

2.8 Check: "f_n(x) = x² + 4⁻ⁿ" → "x² + 4⁻ⁿ for x ≠ 0 and f_n(0) = 0", with values 2, 5/4, 17/16 at x = 1 and the bound read for x ≠ 0; plan test records the iterates. Verified: iterates at 0 are all 0. Theorem, limit q = x² and the B = 3 witness unchanged.

## F07 (P2) — applied

1.2(a): "for t ≠ 0 near 0" → "for all t near 0, t = 0 included (with 1/0 = 0)", as filed §2(a) and OAI26lib EC/Zeta.lean zeta_near. Route: at t = 0 it reads ζ(P) = g(0) for P ≠ 0, and 0 = 0 for P = 0 (ζ(0) = 0, Part I 2.5; L₀ odd). Plan likewise.

## F08 (P2) — applied

3.11(d): "for n ≥ 1" → "for n ∈ ℕ", as filed §11(d) and OAI26lib EC/Ratio.lean chi_natural; χ_n read as φ(Q̃, P̃)^(2n), so χ₀ = 1 on G₀ = T² (Part I 1.1(b)) and g(1) = 1. Weil-pairing Compare kept to n ≥ 1 (Tau Ceti `[NeZero N]`); n = 0 Check; Part I §1.1 on Needs.

## Small corrections

- C01 (applied): verified at OAI26BSD line 1202 (running head of printed p. 26) and line 1213 (clause (iv)). Relation to the manuscripts: "Definitions 3.4–3.5 and Theorem 3.7, p. 25" → "Definitions 3.4–3.5, p. 25, and Theorem 3.7, pp. 25–26"; item 2 → "Definition 3.6 (p. 25) and Theorem 3.7(iv) (p. 26)"; the References entry and the `sources.toml` locator likewise.

## Checks

Dependency check (`gate --candidate … --only EllipticCurveEnvironmentsPartII`), after the edits:

```text
candidate: EllipticCurveEnvironmentsPartII is not in the merge order yet; checked as if placed after EllipticCurveEnvironments (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 954 edges, 0 problem(s)
```

Section check (`gate --sections … --name EllipticCurveEnvironmentsPartII`), after the edits:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 432677686cec (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. The worker's citation leads list only the two planned additions (CanonicalModelsAndGonality §3.10, HeightsRationalPointsAndObstructions §0.36), which the package writes. There is no `Suggested.lean` at the design stage, so no `#check @` pass was run and no signature changed.

## Supplier citations of the changed sections

Part I (EllipticCurveEnvironments) is read at the head 597216f of its open pull request, against which the section check reads it.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | EllipticCurveEnvironments §2.4 | yes: "The theta and Weierstrass functions used" | yes: 2.4(a), θ entire and odd with simple zeros on Λ_τ and θ′(0) = 1; L odd and analytic off Λ_τ | route of (a) at t = 0 uses L odd |
| 1.2 | EllipticCurveEnvironments §2.5 | yes: "Theta data and theta sections" | yes: c, κ, local expressions, D_(d,z), S(d, z), and ζ(0) = 0 | ζ(0) = 0 used at t = 0 |
| 1.2 | EllipticCurveEnvironments §2.6 | yes: "The calculus of theta sections" | yes: 2.6(b) products of sections; 2.6(c) D_(1,z)ψ_z at its zero | unchanged use |
| 1.2 | EllipticCurveEnvironments §2.7 | yes: "Division and factorisation" | yes: 2.7(a) division by ψ_a, 2.7(b) degree one | unchanged use |
| 1.2 | EllipticCurveEnvironments §3.8 | yes: "Coordinates and the chord law on T²" | yes: 3.8(c), ζ([u]) = (L(τ, c(u)) + 2πi·v(u))/s for [u] ≠ 0 | gives g(0) = ζ(P) for P ≠ 0 |
| 1.3 | EllipticCurveEnvironments §2.5 | yes: "Theta data and theta sections" | yes: regularity on a set | unchanged use |
| 1.3 | EllipticCurveEnvironments §2.6 | yes: "The calculus of theta sections" | yes: 2.6(b), constants lie in S(0, 0) | used by the corrected Check |
| 1.3 | EllipticCurveEnvironments §2.7 | yes: "Division and factorisation" | yes: 2.7(b), sections of degree 0 | unchanged use |
| 1.3 | EllipticCurveEnvironments §3.8 | yes: "Coordinates and the chord law on T²" | yes: x, y, ζ and the slope | unchanged use |
| 2.7 | EllipticCurveEnvironments §1.1 | yes: "The torus and its grids" | yes: 1.1(a), the norm of T² | unchanged use |
| 2.7 | EllipticCurveEnvironments §3.8 | yes: "Coordinates and the chord law on T²" | yes: 3.8(b) points of the curve, 3.8(d) the chord law | unchanged use |
| 2.7 | EllipticCurveEnvironments §3.9 | yes: "Curves given by coordinates" | yes: 3.9(a)–(b) chord slopes and the discriminant identity | unchanged use |
| 2.7 | EllipticCurveEnvironments §3.10 | yes: "The theta model of a short integral curve" | yes: 3.10(a) T² as the points of the curve, 3.10(c)–(d) the action | unchanged use |
| 2.7 | EllipticCurveEnvironments §4.11 | yes: "Places, traces and metrized theta models" | yes: 4.11(a) places, 4.11(b) good primes | Compare radius corrected only |
| 2.7a | EllipticCurveEnvironments §3.9 | yes: "Curves given by coordinates" | yes: 3.9(a) chord slopes and discriminant identity, 3.9(f) for a, b ∈ K | radii corrected only |
| 3.10 | EllipticCurveEnvironments §3.8 | yes: "Coordinates and the chord law on T²" | yes: 3.8(d), y(P) − y(Q) = m·(x(P) − x(Q)) and x(P + Q) = m² − x(P) − x(Q) | used in the corrected route of (b) |
| 3.10 | EllipticCurveEnvironments §3.9 | yes: "Curves given by coordinates" | yes: 3.9(a) the second chord relation | unchanged use |
| 3.10 | EllipticCurveEnvironments §4.11 | yes: "Places, traces and metrized theta models" | yes: 4.11(a) places over primes | unchanged use |
| 3.11 | EllipticCurveEnvironments §1.1 | yes: "The torus and its grids" | yes: 1.1(b), G_n the kernel of n for n ∈ ℕ, so G₀ = T² | added with the n = 0 case |
| 3.11 | EllipticCurveEnvironments §1.3 | yes: "Hamel projections, the phase and the Weil pairing on grids" | yes for n ≥ 1: 1.3(c) χ_n(P, Q) = φ(Q̃, P̃)^(2n); the formula at n = 0 is read here | Part I defines the pairing for n ≥ 1 only |
| 3.11 | EllipticCurveEnvironments §2.5 | yes: "Theta data and theta sections" | yes: lead, ε, μ | unchanged use |
| 3.11 | EllipticCurveEnvironments §2.6 | yes: "The calculus of theta sections" | yes: 2.6(c) lead(l + x) = μ(l, x)lead(x) | unchanged use |
| 3.11 | EllipticCurveEnvironments §3.10 | yes: "The theta model of a short integral curve" | yes: 3.10(c) the action, x(g·P) = g(x(P)) | unchanged use |

## Adversarial pass

Exact rational arithmetic, absolute values normalised by abs(p)_p = 1/p; "abs" is written in cells for the absolute value.

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary basis (F01) | d = 0, 1, 2, 3, 6, 7 | restricted count 1, 1, 2, 3, 6, 7 = dim S(d, 0) (1 at d = 0); unrestricted count at d = 6 is 7 and at d = 7 is 8 | restricted family has the right size | Summary restricted |
| Summary and 2.7a(i) radii (F02) | r = −1, 0, 1/5, 1 on y² = x³ − 2 over ℚ₅ | closed balls: empty, {O}, contains 2P = (129/100, −383/1000) with ρ = 1/5, everything; strict ball at 0 empty | subgroup only for closed r ≥ 0, strict r > 0 | statement, Summary, Compare, plan; Check added |
| 2.7(b) in the plan at O (F03) | P = O | ρ(O)²·max(1, abs x(O)) = 0, not 1 | needs P ≠ 0 | plan hypothesis |
| 2.7(c) in the plan with P + Q = O (F03) | y² = x³ − 2 over 5, P = (3, 5), Q = −P | both radii 1, max(1, abs m)·ρ(O) = 0, not 1 | needs P + Q ≠ 0 | plan hypothesis; same in 2.7a(iii) |
| 3.10(c) in the plan at O (F03) | any prime place, P = O | c_w(O) = max(abs(3x² + a)·0, abs(2y)·0) = 0; claimed 1 when ρ < 1 and ≥ abs(Δ)_w = 1 at a good place | needs P ≠ 0 | plan hypothesis |
| 3.10(e) safe origin (F03) | y² = x³ + 1 over 3, P = O | R(0) = 0 gives R(2·0) = 4R(0) = 0; −log abs(Δ) = −log 432 ≈ −6.07 ≤ 0 | holds without c_w | route corrected |
| 3.10(b) route (F04) | y² = x³ − 7x + 10 over 5, P = (1, 2), Q = (2, 2) | m = 0, P + Q = (−3, −2), P − Q = (13, 46), all ρ = 1; 1/max(1, 0) = 1 versus min(1, 1/0) = 0; abs(x(P) − x(Q)) = 1 ≤ 1·1 | reciprocal maximum right, minimum wrong | route corrected, Check added |
| 3.10(a)–(b), whole route | multiples of (3, 5) on y² = x³ − 2, of (1, 1) on y² = x³ − x + 1, and P, Q, P ± Q on y² = x³ − 7x + 10, at 2, 3, 5, 7, 11, 13 | squared reciprocal identity on 2256 equal-radius pairs (120 with m = 0, 192 with abs m > 1/s′); (b) on 2316 pairs | holds | none |
| 3.12(d)–(e) in the plan (F03) | P = O | δ_∞(O) = 0, so 0 is outside [1/C_x, C_x], and the chord identity at P = O gives 0 = δ_∞(Q)δ_∞(−Q) > 0 | needs P ≠ 0, P, Q ≠ 0 | plan hypotheses |
| 4.14(d) in the plan (F03) | y² = x³ − 2 over 5, P = O, Q = (3, 5) | left side 0, right side δ(Q)δ(−Q) = 1 | needs P, Q ≠ 0 | plan hypothesis |
| 4.14(e) in the plan (F03) | same place, P = Q = (3, 5) | abs m = 5; r = 1 gives 5 > 1 = s_w²; r ≤ δ(2P) = 1/5 gives 1 ≤ 1 | needs the README's range of r | plan hypothesis |
| 1.3 constants Check (F05) | c = 0, 1, 2 | N ≡ c, D ≡ 1: 0 = 0·1, 1 = 1·1, 2 = 2·1; N = D = 1 at c = 2: 1 = 2 | corrected witness right | Check and plan test |
| 2.8 Check iterates (F06) | x = 0, 1, 3 | 0, 0, 0, 0; 2, 5/4, 17/16, 65/64; 10, 37/4, 145/16, 577/64 → 9 | x² + 4⁻ⁿ only off 0 | Check corrected |
| 1.2(a) at t = 0 (F07) | P = 0; P ≠ 0 | P = 0: ζ(0) − tail(0) = 0 − 0 and 1/0 + L₀(0)/s = 0 + 0; P ≠ 0: ζ(P) = (L(τ, c(x)) + 2πi·v(x))/s = g(0) | holds with t = 0 | statement and route |
| 3.11(d) at n = 0 (F08) | n = 0, g complex conjugation; n = 2 | G₀ = T², χ₀ = φ^0 = 1, g(1) = 1; χ₂ = ±1 fixed by g | holds; χ₀ not perfect as T² ≠ 0 | statement, route, Compare (n ≥ 1), Check |
| Summary basis and 1.6 (F01) | i = 1 | a(1) = 0, b(1) = 1 give weight 3 ≠ 1; no (a, b) with b ∈ {0, 1} has 2a + 3b = 1 | i = 1 excluded automatically | none |

## Notes for the maintainer

- No name that another roadmap cites changed: section ids, clause letters and the planned addition ids (CanonicalModelsAndGonality §3.10, HeightsRationalPointsAndObstructions §0.36) are as before. The `gaps` entries of the plan are unchanged.
- 3.11(d) now covers n = 0 through Part I's formula. It does not extend Part I's Weil pairing (perfect for n ≥ 1 only). Consumers using 3.11(d) at n ≥ 1 are unaffected.
- The F04 step came from the filed proof route; the README now carries the corrected step.

## Beyond the filed text

Added in this round: the Checks on radius 0 (2.7a), on the zero slope (3.10) and at n = 0 (3.11); the explicit choices of g at t = 0 in the route of 1.2(a); the safe-origin case in the route of 3.10(e); and EllipticCurveEnvironments §1.1 on 3.11's Needs line, for G₀ = T².

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §2 | 1.2(a) | reworded; the domain "for t near 0" restored as filed (F07) |
| §3 | 1.3 | reworded; the statement is unchanged, only the design's added Check on constants is corrected (F05) |
| §6 | 1.6 | reworded; section unchanged; the Summary's form of the basis is corrected to the filed indexing (F01) |
| §7 | 2.7 | reworded; README statements unchanged; plan fields now carry the filed clause hypotheses (F03); Compare radius 0 ≤ r < 1 (F02) |
| §8 | 2.8 | reworded; statement unchanged; the design's added Check on iterates is corrected (F06) |
| §10 | 3.10 | corrected: F04, filed route step "ρ(P + Q) = min(s, 1/abs m)" now "1/ρ(P + Q) = max(1/s, abs m)"; corrected: F03, filed route "R(2P) = 4R(P) (c(P) = 1 …)" for safe P now treats P = 0 by R(0) = 0 |
| §11 | 3.11(d) | reworded; "n ∈ ℕ" restored as filed in the χ_n consequence (F08), with χ₀ = 1 read from the formula of Part I 1.3(c) |
| §12 | 3.12 | reworded; README unchanged; plan fields carry the filed P ≠ 0 hypotheses (F03) |
| §14 | 4.14 | reworded; README unchanged; plan fields carry the filed hypotheses (F03) |
| §16 | Relation to the manuscripts | moved; page of M1 Theorem 3.7(iv) corrected to p. 26 (C01) |
