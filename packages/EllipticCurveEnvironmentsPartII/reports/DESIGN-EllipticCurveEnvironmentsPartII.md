# Design report: EllipticCurveEnvironmentsPartII

Deliverables: `packages/EllipticCurveEnvironmentsPartII/design/README.md`, `packages/EllipticCurveEnvironmentsPartII/design/plan.json`, `packages/EllipticCurveEnvironmentsPartII/sources.toml` (DLMF23 added; OAI26lib locator and `cited_for` brought to the design's ids).

## What the design covers

A Part II on the base EllipticCurveEnvironments (Part I). Part I is an open roadmap pull request (#9292, merge order line 93); its README was read at that head (`roadmaps show EllipticCurveEnvironments`), and every Part I id cited here is an id at that head: 1.1–1.3, 2.4–2.7, 3.8–3.10, 4.11–4.14. Part I's triage-era ids "2.5a" (comparison with Tau Ceti's theta functions) and "3.9e" (comparison with Mathlib's points) are clauses 2.7(d) and 3.9(e) at the head; this design cites the head's ids.

Five layers, 17 sections, 52 Checks, 3 gaps (`design_summary`):

- Layer 0 (new): 0.17, absolute values of integers and the loss factor at the places of ℂ.
- Layer 1: 1.1–1.6 (filed §§1–6): addition law, X and Y, duplication, Y² = X³ + AXσ⁴ + Bσ⁶, and the new clause 1.1(g), the comparison θ = σ_Λ·exp(αw²/2); zeta sums; regular and elliptic functions; dimension and sampling; the pencil trick; the Weierstrass basis.
- Layer 2: 2.7 (filed §7), 2.7a (the general target G1 of the triage), 2.8 (filed §8).
- Layer 3: 3.9–3.13 (filed §§9–13), with the new clause 3.9(e) (uniqueness of a metric at a place). 3.13 is the headline: every theta model underlies a metrized theta model.
- Layer 4: 4.14–4.15 (filed §§14–15), with the new clause 4.14(g) (the δ_w, N_w of a metrized theta model are determined by its theta model).
- "Relation to the manuscripts" (filed §16).

Ids follow the triage's C1: minor id = filed § number. The new Layer 0 section takes minor id 17, the next free after the family's §§1–16, so that "§n(x)" in the family's numbering stays unambiguous.

The README contains no backticked name of this roadmap's own (there is no Suggested.lean at the design stage). The proposed Lean names are in plan.json, under the namespace `TauCetiRoadmap.EllipticCurveEnvironmentsPartII`. They avoid OAI26lib's names and Part I's declarations.

The acceptance test the package should write (triage C8): 1.1(a), (e), (f); 1.4(c); 1.5; 1.6(b); 2.7a; 2.8(b); 3.10(e); 3.11(c); 3.12(g); 3.13 (the headline); 4.15(d). The plain definitions it needs are X, Y, ρ_w, "metric at w", quadratic functions, the raw metric and the weight. It imports Part I's Suggested.lean.

## Library names checked at the pins

A scratch file `#check`ed every Mathlib and Tau Ceti name the README cites, with `lake env lean` from the content checkout at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c). All elaborated.

- `analyticAt_dslope` does not exist. It is not cited.
- Seven Tau Ceti modules have no `.olean` on this host: ReducedSigma, JacobiTheta/Sections, Theta/Vanishing, AppellHumbert/LatticeSigma, AppellHumbert/Frobenius, Height/TateLimit, RiemannRoch/Pencil. Their names were confirmed in the pinned source instead (namespace and statement read):
  - `TauCeti.finrank_thetaSections` (hypotheses 0 < k, 0 < Im τ) and `TauCeti.finrank_thetaSections_zero`;
  - `PeriodPair.reducedSigma_add_mul_reducedSigma_sub` and `PeriodPair.reducedSigma_two_mul`;
  - `ZLattice.finrank_thetaSpace_nsmul_appellHumbertData`;
  - `TauCeti.AppellHumbertData.IsPositive.finrank_thetaSpace_add_ofAddChar`;
  - `TauCeti.tateLimit` and its four lemmas;
  - `TauCeti.riemannRochSpace_add_poles_eq_sup` and `TauCeti.mem_riemannRochSpace_add_poles_iff`.

One correction to the triage. `WeierstrassCurve.Affine.Point.canonicalHeight_parallelogram_law` is the exact parallelogram law of the canonical height, ĥ(P + Q) + ĥ(P − Q) = 2(ĥ(P) + ĥ(Q)). It is not an approximate law for the naive height, which the triage described. The README states it as exact.

## The adversarial pass

The computations are pure-Python scripts: θ-series numerics at τ = 0.3 + 1.1i, s = 1.3 − 0.4i with the trivial gauge; exact rational arithmetic for the p-adic checks; and the checks of quadratic functions, weights and slack. The values below are their outputs.

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| 0.17(b) \|n\|⁻¹ ≤ \|n\|_w ≤ \|n\| | n = 12 over 2, 3; n = 8 over 2; n = 35 over 5; n = 7 over 2; archimedean | 1/12 ≤ 1/4 ≤ 12; 1/12 ≤ 1/3; 1/8 = 1/8 (attained); 1/35 ≤ 1/5; 1/7 ≤ 1; \|n\|_g = n (upper bound attained) | true, both bounds sharp | Checks added |
| 0.17(d) loss | x = y = 1 at an archimedean place | \|2\| = 2 = loss(2)·1 | sharp; ultrametric fails there | Check added |
| 1.1(a) addition law | u = (0.2, 0.15), v = (0.35, −0.1) | 0.0399079899354129 + 0.1442997694330798i on both sides (difference 1.8e−16) | true; reversed difference gives the negative | Conventions witness |
| 1.1(a) at [u] = [v] | u = v | both sides 0 (σ(0) = 0, x − x = 0) | true | Check |
| 1.1(e) duplication | u = (0.2, 0.15) | 0.4919272229 + 0.0982407651i vs 0.4919272235 + 0.0982407642i (finite-difference ℘′) | true | Check |
| 1.1(e) 2-torsion | lifts (1/2, 0), (0, 1/2), (1/2, 1/2) | ε(2u) = −1; −(3x² + A)σ⁴ = −0.99999998, −0.99999998, −1.00000004 | true; the sign is right | Conventions witness and Check |
| 1.1(f) | u = (0.2, 0.15) | \|Y² − (X³ + AXσ⁴ + Bσ⁶)\| = 4.7e−9 | true | — |
| 1.1(b) Y(0) | definition | Y(0) = −ε(0) = −1 = h(0)/(−2), h(0) = 2 | the +ε variant gives +1 | non-example Check |
| 1.1(g) θ = σ_Λ e^(αw²/2) | addition law of θ at w = 0.23 + 0.31i, w′ = −0.17 + 0.12i (α cancels); w = 1/2; the τ-period | \|θ(w+w′)θ(w−w′) − θ²θ′²(℘(w′) − ℘(w))\| = 6e−17; L(1/2) = 0 gives α = −2ζ_Λ(1/2) = −η(1); the τ-period reduces to η(1)τ − η(τ) = 2πi | consistent with Legendre's relation (ModularCurvesPartII §1.4a) and DLMF (23.6.9) with 2ω₁ = 1 | new clause; Check |
| 1.2(a) tail | t and it | tail(it) − i·tail(t) = 2πi(Im(it/s) − i·Im(t/s))/(s·Im τ) ≠ 0 when Re(t/s) ≠ 0 | ζ is not meromorphic, so the tail must be removed | non-example Check |
| 1.2(c) junk at n = 0 | n = 0, P = 0 | the hypothesis forces f = 0; the filling is 0; defect 0·f = 0 | consistent | convention x/0 = 0 stated in (c) |
| 1.2(c) residue section of σ at 0 | f = σ, n = 1, P = 0 | D_(1,0)σ(u) = σ(u)ζ([u]) off ℤ² (Part I 3.8(c)); ε(u) on ℤ² | the filling equals D_(1,0)σ everywhere | compatibility Check |
| 1.2(f) | f = ψ_aψ_b | f(−a) = 0, c = 1 | true | Check |
| 1.3(c),(d) x elliptic | U = T² ∖ {0}; U = T² | N = X, D = σ² ∈ S(2, 0); on T², a zero-free D has degree 0 (Part I 2.7(b)), and x is nonconstant | elliptic on T² ∖ {0}, not on T² | Check (first draft wrong, rewritten) |
| 1.4(c) | d = 0 with [z] = 0; d < 0; d = 1 | dim S(0, z) = 1 ≠ 0; dim = 0 ≠ d; S(1, z) = ℂψ_z | the hypotheses [z] ≠ 0 at d = 0 and d ≥ 0 are needed | Checks |
| 1.5 pencil | h₁ = σ², h₂ = X, d = e = 2, z = 0, with [w] ≠ 0 and with w = 0 | [w] ≠ 0: 4 = 2·2 − 0 = dim S(4, w), onto; w = 0: kernel ⊇ (Xc, −σ²c), image dimension 3 < 4 | the hypothesis [w] ≠ [z] at e = d is needed | Checks |
| 1.6 weights | i = 0, …, 7 | (a, b) = (0,0), (0,1)*, (1,0), (0,1), (2,0), (1,1), (3,0), (2,1); 2a + 3b = 0, 3*, 2, 3, 4, 5, 6, 7 | i = 1 is the only failure (*: truncated subtraction) | Check |
| 2.7(b) ultrametric | y² = x³ − 2, ±nP for P = (3, 5), n ≤ 6 (13 points, 169 pairs) at p = 2, 3, 5, 7, 11, 383; y² = x³ − x + 1, ±n(1, 1) at p = 2, 3, 5, 23; y² = x³ − 7x + 10, 26 points from (1, 2), (2, 2) at p = 2, 3, 5, 7, 13 | 0 violations in 1014, 676 and 3380 checks; ρ²max(1,\|x\|) = 1 and ρ³max(1,\|y\|) = 1 at every point | true | Check |
| 2.7(c) | all pairs with ρ = 1 at those primes | slope, distance, discriminant and lower bounds hold at every pair | true | — |
| 2.7(a) archimedean | ℝ, y² = x³ − 2, P = (3, 5), 2P = (1.29, …) | max(1, \|x\|)^(−1/2) = 0.577 at P and 0.880 at 2P | the ultrametric form fails at archimedean places, as (a) says | non-example Check |
| 2.7(d) good primes | y² = x³ + 1, Δ = −432 | \|Δ\|_5 = 1, \|Δ\|_3 = 1/27 | true | Check |
| discriminant identity (Part I 3.9(a), used in 2.7(c)) | 5 random rational (x, y, a) with b = y² − x³ − ax | both sides equal (exact) | true | — |
| 2.7a without integrality | ℚ₅, y² = x³ + 5⁻⁶, P = (2/25, 3/125) | ρ(P) = 1/5, ρ(2P) = ρ((0, 1/125)) = 1 | the law fails; \|a\|, \|b\| ≤ 1 is needed | non-example Check |
| 2.7a Δ = 0 | y² = x³ | x/y identifies the nonsingular points with (K, +); ρ = min(1, \|x/y\|) | the law holds with no condition on Δ | Check |
| 2.7a characteristic 2 | route | the identity (X − x₁)(X − x₂)(X − x₃) = X³ + aX + b − (mX + t)² holds in every characteristic (Mathlib `addPolynomial_slope`); \|2\| ≤ 1 | no characteristic hypothesis needed | — |
| 2.8(b) | G = ℤ, f = x² + [x ≠ 0] | upper law on [−30, 30]²; B = 3 works, B = 2 fails (6 > 5); f_n(1) → 1.00000024 at n = 11; f − 3 ≤ x² ≤ f | true, with q = x² | Check |
| 2.8(b) without the lower bound | f = \|x\| | upper law holds; iterates of 10: 10, 5, 2.5, 1.25, 0.625 → 0 | f − B ≤ q fails | non-example Check |
| 2.8(b) B = 0 | — | f(2x) = 4f(x), q = f | degenerate case | Check |
| A2 (HRPO §0.36) bounds | f = x² + 1 on ℤ, A = −2, B = 3; f = x² + [x ≠ 0], A = 0, B = 3 | f − B/3 = x² = q = f + A/2; f − 1 = x² = q at x ≠ 0 | both bounds attained | Checks in the supplier contract |
| A1 (CMG §3.10) corollary | genus one, E = D | ℓ(0) = 1, so the image has dimension 2 deg D − 1 < ℓ(2D) = 2 deg D | non-surjective, as excluded | Check |
| 3.9(e) uniqueness | two metrics at w | δ′/δ ∈ [1/C², C²] gives \|N − N′\| ≤ 2 log C; a bounded quadratic f has \|f(P)\| = \|f(nP)\|/n² → 0 | true | new clause; non-example (N + λ², δe^(−λ²)) for an additive λ fails ρ_w ≤ Cδ |
| 3.10(c) correction | y² = x³ + 1, P = (2, 3), p = 3 | c = max(\|12\|₃, \|6\|₃) = 1/3 ≥ \|Δ\|₃ = 1/27; c·ρ(2P) = 1/3 = \|6\|₃·1 | true; R(2P) − 4R(P) = log(1/3) < 0, so R is not quadratic | Check |
| 3.10(a)–(c) | every sampled point and pair above | min c: 1 (y² = x³ − 2 at all primes), 1/2 (p = 2) and 1/3 (p = 3) on y² = x³ + 1, 1/4 at 2 on y² = x³ − 7x + 10; c ≥ \|Δ\|, c = 1 when ρ < 1, cρ(2P) = \|2y\|ρ⁴, chordal bounds all hold | true | Check |
| 3.10(e) constants | \|Δ\| ≥ 1 | D ∈ [ρ, \|Δ\|ρ], D²max(1, \|x\|) ∈ [1, \|Δ\|²] | constant \|Δ\|² suffices | — |
| 3.11(c) r(nx) = r(x)^(n²) | n = 0, 1, 2 | r(0) = 1; r; r(2x) = r(x)⁴ | consistent with doubling | Check |
| 3.11(d) | n = 1, 2 | G₁ = {0}; χ₂ = ±1 fixed by every g | consistent | Check |
| 3.12(e) near 0 | P → 0 | x ~ 1/κ², δ_∞ ~ \|κ\|, so δ²\|x\| → 1 | consistent with (e) | Check |
| 3.13 constants | (a, b) = (0, 1) | \|Δ\|² = 186624; C_geo ≥ 186627 ∈ ℕ; \|a\| + \|b\| = 1 ≤ C_geo | fits Part I 4.11(c) | Check |
| 4.14(e) slack | s = 1, 1.5, 2, 3, 10 | 3s⁴ ≤ s¹⁰: F, T, T, T, T; 3s ≤ s⁴: F, T, T, T, T; s³ + 2s⁴ = 3, 13.5, 40, 189, 21000 | needs s ≥ 3^(1/3); max(2, C_geo) suffices | Check |
| 4.14(g) uniqueness | two metrized models over E | (δ′/δ)² ∈ [1/C², C²] from the x-laws; N − N′ bounded and quadratic, so 0 | true | new clause |
| 4.15(b) weight laws | toy N = x² on ℤ, 200 random tuples (d, e, z, t, x, y, m, n) | log W additive in (d, z); translation, pull-back and power laws exact | true | Check |
| 4.15(d) | f = σ | n = 1, P₁ = 0, c = exp(N(0)) = 1 | consistent with Part I 4.11(c) | Check |

Context (pass item 2). Every statement of Layers 1–4 is stated under its standing data: theta data, a theta model or a metrized theta model, and a place. A Lean signature has to carry that data explicitly, and also the Hamel projection, which Part I's Suggested.lean takes as an explicit argument. 2.7a carries `IsNonarchimedean` and the two integrality bounds as hypotheses.

Generality (pass item 3).

- 2.7a is stated at the generality its route supports: every field, every nonarchimedean absolute value, |a|, |b| ≤ 1. Its Checks show that the integrality and the nonarchimedean hypotheses are needed and that Δ = 0 is allowed.
- 3.9(e) and 4.14(g) use only the stated laws.

Duplication by object (pass item 9).

- The objects of 1.1(g), 1.4(c) and 2.8(a) exist in Tau Ceti. 1.4(c) and 2.8(a) cite them, as filed. 1.1(g) is the relation of θ₁ to σ_W at the lattice Λ_τ. A search of Tau Ceti for any lemma linking `jacobiThetaOne` with `weierstrassSigma` or `reducedSigma` found none, and SpecialFunctionsTheta (Layers 1–7) has no such relation.

## Notions moved down

- **0.17** (Layer 0). The filing cites LocalDifferentsThroughEmbeddings §10 for the absolute values of integers at the places of ℂ and for loss_w.
  - LocalDifferentsThroughEmbeddings is a board design only (commit 8c82c9424 on the board). It is not on main, not in an open pull request, and not in the merge order, so it cannot be a supplier.
  - The facts belong with the places of Part I 4.11(a), and Part I is still in a pull request. They are therefore stated here, in a section that says where they belong. They restate OAI26lib EC/World.lean.
  - Gap entry `ece-integers-at-places` (supplier: this roadmap).
- **1.1(g).** The filed route of §1(a) uses a step from inside Part I's route of 2.4(c): that L − ζ_Λ is w ↦ αw. A route step is not a citable statement, so (g) states the comparison θ = σ_Λ·exp(αw²/2) with its own route, from Part I 2.4(a), the Tau Ceti σ and ζ declarations and EllipticFunctionsLiouvilleTheory §2.1. It cites DLMF (23.6.9) for the classical form. It is marked *argued here*.

## Proposed Part IIs

None. One observation, which is not a request: DLMF (23.6.9) for every lattice and basis (σ through θ₁) would sit naturally in SpecialFunctionsTheta or ModularCurvesPartII §1.4a. 1.1(g) is its case Λ_τ in the normalisation of Part I 2.4(a). The roadmap needs only that case, so the clause stays here.

## Gaps

`plan.json` declares three. None of them is a route input of this roadmap.

- `ece-integers-at-places`, supplier EllipticCurveEnvironmentsPartII, Layer 0 §0.17. This roadmap states it itself (see above).
- `cmg-base-point-free-pencil-trick`, supplier CanonicalModelsAndGonality, new §3.10 at the end of its Layer 3. This is the filed addition "to CanonicalModelsAndGonality §3.7, as a statement before Max Noether's theorem".
  - Additions go in a new section at the end of a layer. Layer 3 ends at §3.9 on main and at the head of #6810, the one open pull request that changes that roadmap; its Layer 3 is identical to main's (diff empty).
  - §3.7 names the trick as a target of its own section, so §3.7 can cite §3.10.
  - 1.5 keeps its own route.
- `hrpo-tate-limit-upper-parallelogram`, supplier HeightsRationalPointsAndObstructions, new §0.36 at the end of its Layer 0.
  - Layer 0 ends at §0.35 on main and at the heads of #3027, #6810, #7685 and #8224. §§0.18 and 0.21–0.24 are identical at all four heads.
  - No board package adds to that Layer 0; the two board additions to that roadmap are §2.30.
  - 2.8(b) keeps its own route.

The statements, routes and Checks of both additions are in the README under "Exact supplier contracts". The section check does not see them yet: `roadmaps resolve` lists exactly `CanonicalModelsAndGonality §3.10` and `HeightsRationalPointsAndObstructions §0.36` as found nowhere, which is expected for planned additions. Neither appears on a `*Needs:*` line.

## Sources

- OAI26lib: all sixteen files the filing restates, plus World.lean, read from the worker's sources cache at commit 25d68c0. Every declaration in the README's locators was found in its file.
  - Spot checks: `exists_geo` at OAI26lib (MetricExists.lean) line 17, `finite_metric` (FiniteMetric.lean) line 147, `arch_metric` (ArchMetric.lean) line 176, `MetricAt` (MetricAt.lean) lines 35–42, `rho` (Disk.lean) line 29, `chord_rule` (Disk.lean) line 80, `v_int_both` and `loss` (World.lean) lines 60 and 89.
- OAI26BSD, read from the cache. §3.2 at line 1130 (p. 24); Definition 3.4 at line 1155 (p. 25); Definition 3.6 at line 1174; Theorem 3.7 at line 1180; §3.2.2 on canonical metrics, the distance at least a constant over n at infinity, and ‖σ‖ = |u| on the formal open unit disc at lines 1225–1243 (p. 26).
- OAI26TSF, read from the cache. Definition 2.7 at line 971 (p. 20); Definition 2.9 at lines 1047–1049 (p. 22). Printed pages equal page positions, as the triage recorded.
- DLMF23, fetched through the sources service (institutional, certified). Equation (23.6.9) at DLMF23 line 357. The page states its version and release date (Version 1.2.9, 2026-12-15) and names no chapter authors, so the manifest's `authors` is the Library itself.
- No text was missing. `needs-references.toml` was not written.
- The classical source of the base-point-free pencil trick is the one CanonicalModelsAndGonality §3.7 gives. The README does not cite it directly, so it was not fetched. It names §3.7 as the section that gives the source.

Statements new with the collection. These are the collection's own and have no classical citation in this README:

- the theta-section calculus of Layer 1 in its normalisation: X, Y, ζ-fillings, ellipticity on sets, sampling and the monomial sections;
- the disc function at places of ℂ, and its ultrametric law proved from the chord identities (2.7, 2.7a);
- the one-sided doubling limit with a safe clause (2.8(b));
- metrics at a place, the raw metric, the doubling correction, the transport ratio, the archimedean metric, the existence theorem, the slack and the weights (Layers 3–4);
- the uniqueness clauses 3.9(e) and 4.14(g), argued here.

The classical facts they rest on are cited to Tau Ceti, Mathlib, the roadmaps above and DLMF: the addition, duplication and quasi-periodicity of σ; the θ₁–σ relation; dimensions of theta spaces; Tate's limit; the formal filtration.

## Dependency check

    candidate: EllipticCurveEnvironmentsPartII is not in the merge order yet; checked as if placed after EllipticCurveEnvironments (the intake inserts it when its design is accepted)
    depcheck: 169 roadmaps, 954 edges, 0 problem(s)

One intermediate run printed "154 roadmaps, 850 edges, 0 problem(s)". It was not reproducible: three later runs on the same README, ORDER.txt and content checkout gave 169/954. The supplier edges of this README, read with the tool's own `depgraph.supplier_edges`, are the same eleven roadmaps in every variant.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
    sections: 0 finding(s) against b5fa11bdffc5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

A probe on a scratch copy added bogus ids to one `*Needs:*` line: EllipticCurveEnvironments §9.99, ThetaFunctionsAndUnitsOfCMLattices §9.98, ModularCurvesPartII §9.97 and HeightsRationalPointsAndObstructions §0.99. It gave exactly these four UNRESOLVED lines, so all four names, including the ShortGRH sub-roadmap and Part I at its pull-request head, are read.

Gate text scans, run with the worker's `gates` module, all returned no hits: `scan_process_residue`, `scan_private_paths`, `scan_tex_residue`, `scan_latex`, `scan_pr_numbers`, `scan_long_fences`, `scan_layer_ids`, `scan_target_ids`, and `readme_identifiers_missing` against an empty Suggested.lean. No name from `dropped-names.txt` occurs. `validate_plan` returned no problems.

## Ownership and overlaps

- `roadmaps overlaps EllipticCurveEnvironmentsPartII`: "no roadmap … on main or in an open roadmap pull request" (new roadmap).
- `roadmaps overlaps EllipticCurveEnvironments`: no other open pull request changes it, it drops no id, and no id is defined only by an open revision. The closest roadmaps are EllipticFunctionsLiouvilleTheory and SpecialFunctionsJacobiElliptic by vocabulary, with no result overlap.
- `roadmaps overlaps CanonicalModelsAndGonality`: #6810 changes it. Its Layer 3 is unchanged and §3.10 is free.
- `roadmaps overlaps HeightsRationalPointsAndObstructions`: #3027, #6810, #7685 and #8224 change it. The cited §§0.18 and 0.21–0.24 are unchanged at all four heads, and §0.36 is free.
- Ownership by object: `roadmaps grep -i` over the READMEs on main and at all 547 open heads for metrized theta, theta model, doubling correction, raw metric, disc function, transport ratio, pencil trick, upper parallelogram, ultrametric disc/ball and 23.6.9.
  - The only hits are other objects that share the words: unit-disc inequalities, Coleman discs, exceptional theta models, metrized theta bundles in ArakelovGeometryAndAbelianHeightsPartII.
  - The other hits are CanonicalModelsAndGonality §3.7's mention of the pencil trick and Part I itself.
  - No other roadmap owns these objects. The triage's comparison with board targets and designs stands: the board targets that name them are consumers.
- The roadmaps cited on Needs lines that are on main are ModularCurvesPartII, SpecialFunctionsLame, ThetaFunctionsAndUnitsOfCMLattices and EllipticFunctionsLiouvilleTheory, plus EllipticCurveEnvironments at #9292. None is a never-cite name.

Suspicious text: none. Nothing in the filed text, the issue-derived files, the fetched pages or the library asked for an action.

## Beyond the filed text

- Layer 0, §0.17: moved down from the filed LocalDifferentsThroughEmbeddings §10 citation; it adds (c) "nonarchimedean iff over a prime", (d) the finite-sum form, and (e) roots of unity.
- 1.1(g): the θ–σ comparison, argued here (DLMF (23.6.9)).
- 2.7a: the general target G1 of the triage, over every nonarchimedean valued field, argued here.
- 3.9(e) and 4.14(g): uniqueness of metrics at a place and of the metric datum of a metrized theta model, argued here. A bounded quadratic function is zero.
- The Checks of every section, the conventions with witnesses, and the API bullets of 3.9.
- The supplier contracts, with the addition statements rewritten in the suppliers' terms and given Checks.
- The DLMF23 source.

## Doubts about the filed text

1. **LocalDifferentsThroughEmbeddings §10.** The filed citation (in the conventions, §7's Needs and its Source) cannot be carried as a supplier citation. That roadmap is a board design that is not in the merge order and not on main. The facts are stated here as 0.17 (gap `ece-integers-at-places`). The filed status of the facts is unaffected.
2. **"the Remark of Part I §7"** (filed §4(c)). Part I's comparison of S(d, z) with Tau Ceti's theta functions is clause 2.7(d) at Part I's head; there is no Remark. Corrected as a slip: 1.4(c) cites Part I 2.7(d).
3. **Filed §6 Compare line** ("Tau Ceti has the monomials … without pole orders"). This is out of date at the pin. Tau Ceti has the Riemann–Roch spaces of multiples of the point at infinity, with pole orders, for every elliptic Weierstrass curve over every field (`WeierstrassCurve.Affine.mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff`, `WeierstrassCurve.Affine.dim_natCast_zsmul_ofPoint_infinity`). The Compare paragraph of 1.6 cites them. It is a remark, not a filed statement.
4. **The route of filed §1(a)** relies on a step inside Part I's route of 2.4(c), not on a stated result. It is now clause 1.1(g) with its own route. The statement and status of §1(a) are unchanged.
5. **The statuses.** The filing says the collection's Lean proves §§1–15. The Lean was read as text and not built, as in the triage. The statuses stay T1 as filed.

## Filed text

| Filed section | Where in the roadmap | Carried |
|---|---|---|
| Scope; statuses; notation and conventions; owned elsewhere | Summary, Conventions, Scope and ownership, Exact supplier contracts | reworded. Part I §§n are cited by Part I's ids at its head (2.4–4.11); LocalDifferentsThroughEmbeddings §10 → 0.17 (a gap: not a supplier, see Doubts 1); the HRPO §0.23 comparison is kept in Relation item 7 and the contracts |
| §1 | 1.1(a)–(f) | reworded (same statements; new clause (g) added beside them). Needs carry ModularCurvesPartII §1.4a, SpecialFunctionsLame §5.1 and ThetaFunctionsAndUnitsOfCMLattices §6.1 (the filed §6.1(c) is clause (c) of that section) |
| §2 | 1.2(a)–(f) | reworded: "f_ζ" is the ζ-filling, the residue is the residue section, and the convention x/0 = 0 is written into (c). The EllipticFunctionsLiouvilleTheory §3.1 comparison is kept as Compare |
| §3 | 1.3(a)–(d) | reworded (a subset s ⊆ T² is written U) |
| §4 | 1.4(a)–(d) | (a), (b), (d) same, with 𝒫 for the property. (c) cited: Tau Ceti `TauCeti.finrank_thetaSections` through Part I 2.7(d) (the filed "Remark of Part I §7"; Doubts 2), with d = 0 from Part I 2.7(b). The comparisons with ThetaFunctionsAndUnitsOfCMLattices §1.2, AbelianSchemesWithThetaStructuresAndTheirCohomology §1.2 and SpecialFunctionsTheta §1.5 are kept as Compare |
| §5 | 1.5 | reworded (s, t → h₁, h₂; a, b → k₁, k₂). The filed addition to CanonicalModelsAndGonality §3.7 is moved to CanonicalModelsAndGonality §3.10, a new section at the end of its Layer 3 (gap `cmg-base-point-free-pencil-trick`), with the filed statement, corollary and route |
| §6 | 1.6(a)–(b) | reworded ("weights" → "Weierstrass weights"); the Compare line is corrected (Doubts 3); the ModularCurves §1.3 comparison is kept |
| §7 | 2.7(a)–(d) | reworded: the two rearrangements are written out; the LocalDifferentsThroughEmbeddings §10 Needs is replaced by §0.17 (Doubts 1); the EllipticCurves §§1.10 and 4.2 comparison is kept |
| §8 | 2.8(a)–(b) | same. (a)'s laws other than finite order cited: Tau Ceti's parallelogram lemmas, as filed. The filed addition to HeightsRationalPointsAndObstructions §0.18 is moved to HeightsRationalPointsAndObstructions §0.36, a new section at the end of its Layer 0 (gap `hrpo-tate-limit-upper-parallelogram`), with the filed statement and route |
| §9 | 3.9(a)–(d) | reworded ((q, d) → (N, δ)); clause (e) added |
| §10 | 3.10(a)–(e) | reworded (c(P) → c_w(P), D → δ, R(0) by the junk value) |
| §11 | 3.11(a)–(d) | reworded (β → Ω_g, avoiding the Hamel β) |
| §12 | 3.12(a)–(g) | reworded (q_g → N_g; constants A, C → C_∞, C_x, C_arch) |
| §13 | 3.13 | same (the integer N → n₀); the remark that Part I 4.12's laws are not supplied is kept |
| §14 | 4.14(a)–(f) | same; the comparison with HeightsRationalPointsAndObstructions §0.24 is kept, argued here, as filed; clause (g) added |
| §15 | 4.15(a)–(d) | same |
| §16 | Relation to the manuscripts, items 1–8 | reworded: build/main.tex line numbers replaced by printed numbers and pages (triage C2); the Part III §§1(a), 1(g), 2–4 mentions kept in prose, not on Needs lines (triage C4) |
