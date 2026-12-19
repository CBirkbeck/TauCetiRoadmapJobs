# DESIGN-HeightsOfFilteredBinaryFormsPartII

Design of HeightsOfFilteredBinaryFormsPartII, the Part II of HeightsOfFilteredBinaryForms: 10 layers, 28 targets, 62 tests, 5 gaps, all planned here in sections of their own. Deliverables: `packages/HeightsOfFilteredBinaryFormsPartII/design/README.md`, `design/plan.json`, `sources.toml`, and this report.

## What the design covers

All six filed sections (§§6–11) are planned. The five estimates at integer points are Layers 5–9, and the ten estimates are Layer 10. Layers 1–4 hold the lemmas these routes need, each stated at its own generality.

- **Layer 1** has no arithmetic. 1.1 is the distance of filtrations bounded by R (G5(b)). 1.2 bounds local heights below from a containment. 1.3 gives congruences, rates, comparison, iteration and chains in closed systems: the four closed-system lemmas of filed T9 step 2.
- **Layer 2** is one-prime lemmas for every saturated realisation (G5(c)). 2.1: scaled levels of a dilated filtration. 2.2: the image bound at a point, ingredient (iv) of T7. 2.3: the jet comparison at one prime, the per-degree step of T9.
- **Layer 3** is the reduction-error calculus of filed T8 step 1 (G5(a)), as controlled subspaces.
- **Layer 4** covers:
  - u_v(p), shared divisors and the allocation of primes (G4, T7 clause 5);
  - the local pairing m(u; y, z) (T7(0));
  - multiplication by l_p at a coprime point (T7 step 3 of the filing).
- **Layers 5–10** are T6 (5.1–5.3), T7 (6.1–6.5), T8 (7.1–7.2), T9 (8.1–8.3), T10 (9.1–9.3) and T11 (10.1–10.2).

### Filed numbering → design

| Filed | Design |
|---|---|
| §6, clause 6: e_P, (a), (b), sum bound, threshold 90 | 5.1 (e_P, (a)–(c)), 5.2 ((b)), 5.3 (clause, C ≥ 90) |
| §7 (0) | 4.2 |
| §7 (a), first form | 6.1 (one degree), 6.2 |
| §7 (b), second form | 6.3 |
| §7 ingredient (iv) | 2.1, 2.2, and the local terms of 6.1 |
| §7 comparison step (T2 there) | 6.3, *Comparison* |
| §7 clause 4, 920 | 6.4 |
| §7 clause 5, 570; shared primes | 4.1(c), (d); 6.5 |
| §8 clause 7, 1856; reduction errors | 3.1; 7.1 (levels of fibres); 7.2 |
| §9 step 1 (τ₀ and its bound) | 8.1 |
| §9 step 2 (four closed-system lemmas) | 1.3, 2.3, 8.2 |
| §9 step 3, clause 8, 186 | 8.3 |
| §10 setting, steps 1, 3, 4, clause 9, 1569 | 9.1, 9.3 |
| §10 step 2 | 9.2 (outlined) |
| §11, the ten estimates, thresholds, C = 2000 | 10.1, 10.2 |
| G4 notation u_v, m, π_v, Err₅, Λ₇ | Conventions, 4.1, 4.2 |
| G5(a), G5(b), G5(c) | 3.1, 1.1, Layer 2 |

Consumers' citations translate as follows. "§11" and "the ten estimates at 2000" are 10.2, with the definition 10.1. "§6 with C ≥ 90" is 5.3. "§§6–8, 11" is Layers 5–7 and 10. The same table is in plan.json, under `consumers`.

### Base and supplier texts used

- **HeightsOfFilteredBinaryForms.** Read at its board design pull request, head d9f2033 (FIX-DESIGN~2, 9 of 9 findings applied). Every base section cited was opened there: 1.1, 1.2, 2.3, 4.1, 4.3–4.6, 5.1, 5.3–5.5, 6.2, 6.4 and 8.1–8.4. The triage brief cited head 0d88936. The repair changed none of the sections used here; 8.2(b), 8.3 and 8.4 read as the brief says.
- **ArakelovDegreesOnArithmeticGaussianGeometriesPartII.** Read at its board package head 57b9d5b, which red-team round 2 accepted. Sections used: 1.2, 2.1–2.4, 2.6, 2.7, 3.1–3.4, 5.2, 6.1, 6.3, 7.4 and 8.1 (the quantity a only).
- **ArithmeticGaussianGeometries.** Read at its board design; it is in the merge order at 508. Section used: 2.1, the saturated realisations (R1)–(R4).
- **The open roadmap pull requests**, read at their current heads through `roadmaps show`:
  - ArakelovDegreesOnArithmeticGaussianGeometries (#7270);
  - ArithmeticGaussianGeometriesPartII (#7255);
  - EntropyProfilesAndGaussianModels (#7099);
  - ContinuousRankLatticesAndFiltrationsPartII (#7002);
  - LatticeSystemsWithRealScalingAndPlaces (#7030);
  - ContinuousRankLatticesAndFiltrations (#6941).

  Every section cited was opened at those heads. `roadmaps overlaps` on each of the six reports no other open pull request changing it and no dropped or revision-only id.

### Status of the filed routes (G6)

- *T7 ingredient (iv): now complete.* The lead of G6 works, in two one-prime lemmas:
  - 2.1: ev_p maps r_ℓ(S(j+1)) into scale_((R_v−m(z_v))ω)(ev_ℓ(ω·z_v)), by (A5) and the least-upper-bound description of Λ_ℓ;
  - 2.2: the bracket of LatticeSystemsWithRealScalingAndPlaces §13.1(a), through 1.2, turns this containment into (R_v − m(z_v))·ω·rank Y_j − h_ℓ(Y_j, n) ≤ ldef_ℓ.

  I read the source's route (BSF/PadicValIntLog.lean) and it is the same.
- *T7 step 3: now complete.* ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.4(b) with N = 1, the matrix g of the lead, and the scaling law §2.1(b) with q = p₂^j·(p₁/p₂)^R. This gives the constant 2λ(2R + j + 2), where the source has 3λ (BSF/ToTowerConstantsImpl.lean).
- *T9 step 2: now complete.* The four lemmas are 1.3(a)–(e). Each has a complete route from LatticeSystemsWithRealScalingAndPlaces §§3.1, 4.1, 4.2, 4.4 and 5.3 and ContinuousRankLatticesAndFiltrations §10.1. 2.3 assembles them, following FH/Shift.lean and FH/RelLeENNReal.lean, and 8.2 applies 2.3 together with 1.2.
- *T10 step 2: still outlined (9.2).* Its statement is exact, with the source's error terms and the row-tower constant 120 of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.7(c). The route names its three inputs: the restricted preimage, the local bounds at the primes of abc, and the archimedean bound. The outline locates the difficulty in the archimedean step: one rescaling q of the second block must serve all 2R₁ rows uniformly. The source's archimedean lemma (FH/EvalIff.lean) relies on files that are not in the cache (GenEqAlgebraMap, FromColsBound), so I did not complete it.
- *Inherited outlines:* LatticeSystemsWithRealScalingAndPlaces §§13.3(a), (b) and 13.5. They enter through ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.2–3.4 and 4.1 and HeightsOfFilteredBinaryForms Layer 8, and §13.5 also enters 6.2 and 8.3 directly.

### Constants (G2)

The filed thresholds remain the stated theorems: 90, 920, 570, 1856, 186 and 1569, and the bundle at 1856, in particular C = 2000. Every threshold was recounted from the design statements cited:

- **6.2 (T7(a)).** The exact error ε_a = Σ_(j<2ΣR) (2λ(2j+1) + 2λ(j+2)) ≤ 8ΣR·λ(4ΣR + 1) ≤ 160·(ΣR)²·log(2ΣR) is stated, with 200 as a consequence.
- **Clause 4.** The count gives 8·90 + 160 = 880 ≤ 920. It is written in the route of 6.4, and the theorem keeps 920.
- **Clause 5.** The count gives max(364, 360 + 160) = 520 ≤ 570. The allocation costs 2k³R²·log(2H), and so do the primes outside 𝔓_v.
- **Clause 7.** The count is the source's: 16·90 + 416 = 1856. The reduction-error operations use ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.3(a), with the same 2λ as the source.
- **Clause 8.** 90 + 96 = 186, since 8ΣR·λ(4ΣR) = 32(ΣR)²·log(8ΣR) ≤ 96(ΣR)²·log(2HΣR).
- **Clause 9.** The source's count is 200 + 8·90 + 2·160 + 329 = 1569. The count in 9.3, from the statement of 9.2, gives 1191:
  - 1 for log 2·r(z_3)·r(w);
  - 160 for ε_a;
  - 720 for 8.3(A) on E₃;
  - 8 + 2 + 240 + 24 + 36 for the five terms of Err₉, using n ≥ 4.

  The theorem keeps 1569. Since 9.2 is outlined, 1191 is recorded in the route only, as an inference.
- **The bundle.**
  - (3) holds with the factor 3 at C ≥ 18·24·log 24 + 33 ≈ 1405.9, so with the filed factor 5 there.
  - (1) holds at C ≥ κ ≤ 8.31.
  - (2) holds at C ≥ 24·log 24 ≈ 76.3.
  - The maximum, 1856, comes from clause 7.

No recount gave a larger threshold.

### Generality decisions

- **G1.** 10.2(b) states that (0)–(2) and (4)–(9) hold on every coordinate alphabet. Only (3) needs the hypotheses of ArakelovDegreesOnArithmeticGaussianGeometriesPartII Layer 7, and 10.2(c) notes that the mixed alphabet satisfies them.
- **G3.**
  - Clause 5 is stated for every R within which the z_v have integer steps. The route uses the data E^R with all radii R, which have the same specialisation (HeightsOfFilteredBinaryForms §5.5(b)).
  - (5c) and 6.3 are stated for a first row ±(1, 0). The sign changes neither m(u; ·, ·), which is even in u, nor π. The local conditions depend only on the first row up to a scalar (HeightsOfFilteredBinaryForms §1.2(c)).
- **1.1 is wider than filed.** It is stated for filtrations bounded by R, which is how the source states it (PHM/ModelAxioms/DistLeMeasure.lean), and not only for integer steps. The sum forms for integer steps are 1.1(c).

## The adversarial pass

One row per statement, with the instances tried and the values computed. "Kept" means the statement holds on every instance and nothing changed. Absolute values are written abs(·) inside the table.

| Statement | Instances | Values | Result | Change |
|---|---|---|---|---|
| Conventions: r(y)² = ‖y‖² − m(y)² at mass 1 | y = 1_S, S a line of K² | ‖1_S‖² = 1/2, m = 1/2, r² = 1/4 (agrees with ArakelovDegreesOnArithmeticGaussianGeometriesPartII §1.2, Checks: ‖(1_ℓ)°‖ = 1/2) | holds | witness added |
| Conventions: u_v, π_v | point 1 (first row (1, −1)) at p = (2, 3) | u = −1, ht p = log 3, π = log 3 ≈ 1.10 | holds | witness added |
| 1.1(a) d² ≤ 2R∫rd | lines ℓ₁ ≠ ℓ₂ on (−R, R]; R = 0 | ν = (δ_(R,−R) + δ_(−R,R))/2: d² = 4R² = 2R·2R; R = 0: x = y = const_0, 0 ≤ 0 | equality attained | first stated for integer steps; widened to filtrations bounded by R, as in the source |
| 1.1(b) equal moments | x = const_1, y = const_0, R = 1 | d² = 1, ∫rel(y_a, x_a) = 0: 1 ≤ 4·0 false | hypothesis m(x) = m(y) needed | negative Check added |
| 1.1(b) with equal moments | the two lines | 4R·∫rel(y, x) = 4R·R = 4R² = d² | equality | none |
| 1.2 containment bound | S = o, n = shift_c(o), c ≥ 0; φ = 0 | min(φ, c) ≤ c = h(o, n); φ = 0: 0 ≤ 0 | holds, equality for φ ≥ c | none |
| 1.2 direction | scale_(−φ) in place of scale_φ, S = n = o, φ = 1 | 1 − rel(o, shift_1 o) = 1 > h(o, o) = 0 | wrong direction fails | Check pins the direction |
| 1.3(a) congruence | t = (2), t′ = 0, c = 2, scalar condition at 2; c = ±1 | 2o = scale_1(o) ⊆ scale_1(o); c = ±1: tY ⊆ o trivially | holds | none |
| 1.3(b) rate identity | I = o, Y = 0; Y = I = o | q + 0 = q; 0 + q = q | holds | none |
| 1.3(d) iteration | I = o, Y = scale_a(o): a = 1, q = 0.4, n = 3; n = 0 | min(1, 1.2) = 1 ≤ 1.2; n = 0: 0 ≤ 0 | holds | none |
| 1.3(e) chains | 0 ⊆ o ⊆ o, Z = scale_q(o) | rel(o, scale_q o) + 0 = q ≤ q | equality | none |
| 2.1 scaled levels | z = const_c, ω > 0; ω = 0 | containment holds exactly for β ≥ R − c; a shift above (R − c)ω fails at β = R − c; ω = 0: r(level) ⊆ o | holds; shift exact | Check corrected: the shift cannot be raised (I had first written "lowered") |
| 2.2 image bound | t = (ℓ), S = W, n = o, ϑ = 1; ϑ = 0, t = 1 | 1 − 0 ≤ ldef = 1; 0 ≤ 0 | equality | none |
| 2.3 jet comparison | ω = 0; e = n = 1, Γ = H = W, 𝔫 = r(U_0) + scale_ω(o); n = 0 | 0 ≤ n·ldef; ω − ω·rank U_0 + ω·rank U_0 = ω ≤ ω; n = 0: o ⊆ 𝔫 gives 0 ≤ 0 | equality in one coordinate | none |
| 2.3 hypothesis U_i = W for i ≥ n | needed for F_n = H and scale_(nω)(o) ⊆ 𝔫 | without it the chain does not end at H | kept | none |
| 3.1 controlled subspaces | W^ι; scalar q = 6 at P = 2 | W^ι 0-controlled; ldef_2((6), W) = 1, rd(W, 0) = 1 ≤ 2; Σ v_P(6)·log P = log 6 ≤ log 6 + 2λ(2) | holds | none |
| 3.1(e) preimage constant | count of the two operations | c(E) = card ι·log N + 2λ(card κ + 2·card ι); c of the first projection = 2λ(2·card κ + card ι) | matches FH/ComapSubmodule.lean | none |
| 4.1(c) shared divisors | points 0, 1; points 0, 2 at (2, 3) | Δ = −1; values 2, −4, Δ = −2, common divisor 2 divides Δ | holds | none |
| 4.1(d) allocation | the same; k = 1 | Σ_(ℓ∉𝔓_0) v_ℓ(2)·log ℓ = log 2 = log abs(Δ) ≤ 2·2·log 4; k = 1: 0 ≤ 2·log(2H) | holds | none |
| 4.1(b) π ≤ ht p | point 1 at (2, 3) | π = log 3 = ht p | equality | none |
| 4.2 local pairing | u = 0, ±1, 12, −12; y = z | 0; 0; log 2·b²(ev(2z)) + log 3·b³(ev z), bound log 12·r(z)·r(y); m(−12) = m(12); m(u; z, z) = log abs(u)·r(z)² | holds; the bound is sharp on the diagonal | none |
| 4.2(c) b_z(ev(ξz)) = ξ·r(z)² | LatticeSystemsWithRealScalingAndPlaces §12.3(d), (e) | lower bound ξr² from (d); (e): (1 − ξ)²r² ≤ ξ²r² + r² − 2b gives b ≤ ξr² | holds | none |
| 4.3 left inverse of m_p | p = (0, 1); p = (2, 0) not coprime; e = 0 | shift with deletion inverse; ldef_2(−2·incl, W^e) = e ≠ 0; e = 0 empty | coprimality needed | negative Check added |
| 5.1 rank jumps | ΣR = 0; one point; points 0 and P | 0; e_P = 0 by (N1); minor −P, no reduced data | holds | none |
| 5.1(b) norm identity | one point | ‖red_P∘z‖² = ‖z‖² + 0 (ArithmeticGaussianGeometriesPartII §4.1(e)) | holds | none |
| 5.2 distance | k = P + 1 with reduced data; one point | no p̄ ≠ 0 over F_P off the points; distance 0 | holds | none |
| 5.2 level bound rel(y_i, x_i) ≤ jump | rank–nullity count | rank y_i = ρ′_j; rank of the common part ≥ rank E.S(j) − rank E′.S(j − 1) | difference rank E′.S(j) − rank E.S(j) | none |
| 6.1 one degree | j = 0 | ev_p = (1), δ = 0, brackets ≤ ldef((1), S(1)) = 0 | holds | none |
| 6.2 first form | ΣR = 0; one point at 0 with m = 1; ΣR = 1 | 0 ≤ 0; ht p·(‖z‖² − R²) ≤ ε_a since ‖z‖² ≤ R²; ε_a = 10·log 2 + 12·log 6 ≈ 28.4 ≤ 8λ(5) ≈ 92.1 ≤ 160·log 2 ≈ 110.9 | holds | first Check used a general m_0; restricted to m_0 = 1, since deg is not unimodular-invariant (ArakelovDegreesOnArithmeticGaussianGeometries §2.3) |
| 6.2 summation identity Σ_j (rank S(j) − j·rank Y_j) = ‖y‖² − (ΣR)² | y = 1_S with ΣR = 1 | ranks y_0 = 1, y_1 = s: Σ_a (2a − 1)·rank y_a = −1 + s; ‖y‖² − 1 = s − 1 | holds | none |
| 6.2 error bound 8ΣR·λ(4ΣR + 1) ≤ 160(ΣR)²·log(2ΣR) | ΣR = 1, 2 | 40·log 10 ≈ 92.1 ≤ 110.9; 16·9·log 18 ≈ 416 ≤ 640·log 4 ≈ 887 | holds | none |
| 6.3 second form | R_(v₀) = 0; p = (1, 2), j = 2, R = 1 | a = 0 and extra term 0; t·g = (2, 1, 1/2), q = 2, q·t·g = (4, 2, 1) = ev_p | holds | none |
| 6.3 hypothesis abs(p₁) < abs(p₂) | abs(p₁) > abs(p₂) | entries (p₁/p₂)^(c−2R) of g exceed 1, and N = 1 fails | kept | none |
| 6.4 clause 4 | ΣR = 0; one point; count | 0 ≤ 0; D(z) ≤ D(z) + …; 720 + 160 = 880 ≤ 920 | holds | none |
| 6.5 clause 5 | k = 0; one point; all u_v = ±1; count | Err = 0, y = const_0; (ht p − log abs(u))·r(z)² ≤ Err + 4R²π; (5b) 0 ≤ …; 364 and 520 ≤ 570 | holds | none |
| 6.5 G3 forms | R > R_v; first row −(1, 0) | spec_p unchanged (HeightsOfFilteredBinaryForms §5.5(b)); m(−p₁) = m(p₁), π unchanged | equivalent to the filed forms | none |
| 7.1 levels of fibres | one point at 0; ΣR = 0 | V = X^(2R), levels z_(R−j); no j | holds | none |
| 7.2 clause 7 | one point; λ bound at m = H = 1; count | distance 0; λ(4) = 4·log 8 = 12·log 2; 16·90 + 416 = 1856 | holds | none |
| 8.1 τ₀ | one point at ∞; ΣR = H = 1 | S(e) a coordinate product, c₀ a projection, τ₀ = 0; 8λ(4) = 96·log 2, equality | holds | Check sharpened to a computed value |
| 8.2 local bound | ℓ not dividing u; constant hull H_e = const U | −2R′·ldef ≤ 0; ω·M(1_U°, z′°) − 2R′·ldef | holds | none |
| 8.3 clause 8 | u = ±1; ΣR = 0 | −2R′τ₀ ≤ 0; J_1(const(0); z′) = 0, 0 ≤ 0 | holds | none |
| 9.1 four-point data | (a, b, c) = (1, 1, 2); minors; R₁ = 1, e = 3 | values 1, −2, −1, 3; minors 1, 1, −1, −1, −1, −2; column (a², 2a, 1); image rank 2R₁ | holds | none |
| 9.1(b) local coefficients at a/c | g₃ = [[c, −a], [0, 1/c]] | g₃⁻¹ = [[1/c, a], [0, c]], f∘g₃⁻¹ = (f∘γ)(X/c, Y), coefficient j scaled by c^(−j) | levels preserved | none |
| 9.2 lower bound (outlined) | trivial filtrations; R₀ = R₁ = 1 | a = R₁·δ_ℚ(W^(R₀+1), (x^(−R₀), …, 1)); Err₉ ≈ 13.9 + 30.0 + 166.4 + 110.8 + 193.5 ≈ 514.5 | consistent | the numeric Check was recomputed (an earlier draft had 509.6) |
| 9.3 clause 9 | (1, 1, 2); trivial filtrations; count | only ℓ = 2; R₁·δ_ℚ ≤ 2R₁·λ(R₀ + 2) ≤ 2n²·log(2n), holds for C ≥ 1; 1191 ≤ 1569 | holds | none |
| 10.1 monotonicity | B = 0 in (3); k = 0 in (7) (H = 0) | no map from the primes to ∅; log 0 = 0 | every C-term is nonnegative | none |
| 10.1 (1) at the zero path | x = zero | 0 ≤ C·δ exactly for C ≥ 0 | matches (0) | Check added |
| 10.2 thresholds | the constants | (3 + 4√3)π ≈ 31.19 ≤ 44; κ ≤ 8.31; 1405.9 < 1761 < 1856; max 1856 | holds | none |
| 10.2 alphabet | s(0) = 3, otherwise 2 | not rich: (a) not claimed, (b) claimed | scope as G1 | none |

## Notions moved down from later roadmaps

None. Nothing here comes from a roadmap later in the merge order.

## Proposed Part IIs

None.

## Gaps

There are five gaps, each planned here in a section of its own (plan.json `gaps`, supplier HeightsOfFilteredBinaryFormsPartII). Each section's text says where it belongs. All five owners are still pull requests or board packages, not roadmaps on main, so none of the five is written as a supplier addition.

| Slug | Section | Belongs with |
|---|---|---|
| integer-step-distance | 1.1 | ContinuousRankLatticesAndFiltrations Layer 5 |
| containment-local-height | 1.2 | LatticeSystemsWithRealScalingAndPlaces Layer 13 |
| closed-system-rules | 1.3 | LatticeSystemsWithRealScalingAndPlaces Layers 4 and 5 |
| image-bound-at-point | 2.2 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII Layer 3 |
| reduction-errors | 3.1 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII Layer 4 |

## Ownership

- **Search by object.** I ran `roadmaps grep` on main and on the open roadmap pull requests at their heads for these phrases: "ten estimates", "place function", "reduction error", "good reduction of sections", "heights at coprime", "fibres at coprime", "jet comparison", "squared Busemann", "local pairing m(u", and the closed-system patterns scale_(v(c)) and 2R·∫ rd.
  - None of the objects owned here has another owner.
  - "ten estimates", "good reduction of sections", "heights at coprime", "fibres at coprime" and "local pairing" have no match at all.
  - "place function" finds only Laplace functionals of point processes.
  - "rd(x_a, y_a)" finds only ContinuousRankLatticesAndFiltrations §5.2, the reverse inequality, which 1.1 uses.
  - "squared Busemann" finds LatticeSystemsWithRealScalingAndPlaces §12.1 and ContinuousRankLatticesAndFiltrationsPartII §3.1, which are cited, not restated.
- **Board.** packages/*/target.md and the design READMEs name this roadmap only in consumer or "not here" lists: the base, ArakelovDegreesOnArithmeticGaussianGeometries and its Part II, and EntropyProfilesAndGaussianModels. The board-package index is empty.
- **Open pull requests.** Ownership against the 50 open roadmap pull requests of the brief's list, and the other open heads `roadmaps grep` searches, was checked by object as above.
- **Supplier scopes.** ArakelovDegreesOnArithmeticGaussianGeometriesPartII names "heights of filtered binary forms, the further estimates that join the three of Layers 5–7 at a common constant" under *Not in this roadmap*. The base puts all of the filed §§6–11 outside itself.
- **Counterparts over a number field.** #37662 states counterparts over L. The design does not restate them, and it does not cite them. Its consumer line keeps them in that roadmap, as the triage decided.

## Sources

AAC26 is the only source. Every file named in the README was read in the worker's cache at commit 91ea0fd:

- the ten estimates: MDD/ScalarColumnImage.lean;
- the routes and statements:
  - FH/PrimesIsCoprimeCondition, EHp, ComapSubmodule, ExistsLogCard, ErrBound, MatrixMatrix, Range, Shift, RelLeENNReal, PadicValIntBound, AevalIdentity, Disjoint, EvalIff, WeierstrassPIdentity, LogLeComapSubmodule and ExistsIdealMvPolynomial;
  - BSF/RangeEqLog, RBound, PadicValIntLog and ToTowerConstantsImpl;
  - MDD/MDvdMul and DegBound;
  - PHM/ModelAxioms/DistLeMeasure;
- the thresholds: LDP/ArithmeticFinRange2 and ArithmeticDataShare2;
- C = 2000: BFI/DegLog3 and DegLog4.

No source was unreadable and nothing is requested; there is no needs-references.toml. The manifest keeps the one key AAC26. Its locator, version_note and cited_for now give the design's section ids (1.1–10.2). The README cites files only, never extraction lines.

Some witnesses for this report, as extraction lines:

- the ten estimates as one structure, and clauses 4–9: AAC26 ScalarColumnImage.lean lines 80–161;
- the bundle: DegLog4.lean lines 15–20, with the conditions (3 + 4√3)·π ≤ C and 16·90 + 416 ≤ C;
- C = 2000: DegLog3.lean line 28;
- the count 200 + 8·90 + 2·160 + 329: ArithmeticFinRange2.lean lines 60–123;
- 1.1: DistLeMeasure.lean lines 772–796, which has the bound for filtrations bounded by R and the identity ∫ abs(s − t) dν = 2∫ rel for equal moments.

## Checks run

- **Dependency check** (the brief's command):

      candidate: HeightsOfFilteredBinaryFormsPartII is not in the merge order yet; checked as if placed after ArakelovDegreesOnArithmeticGaussianGeometriesPartII (the intake inserts it when its design is accepted)
      depcheck: 48 roadmaps, 168 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. The base is a board design that is not in the merge order, so it draws no edge.
- **Full gate on a scratch copy** of the README, with a placeholder Suggested.lean and metadata.toml. Every check is 0, including latex, tex, readme-ids-missing, round-labels, layer-ids, target-ids and statement-hygiene, except two failures that the scratch copy causes:
  - depcheck=1 "NOT IN ORDER", expected at the design stage;
  - git=1, because the scratch copy is not a repository.
- **plan.json.** The worker's `design.validate_plan` returns []. `design_summary` reports "10 layers, 28 targets, 62 tests, 5 gaps (5 for suppliers)".
- **Reading the citations.** The content repository's reader (`gen_umbrella` Tree.refs) was run on a scratch tree of this README, the base design, the ArakelovDegreesOnArithmeticGaussianGeometriesPartII package, the ArithmeticGaussianGeometries design and the six open suppliers.
  - It found 610 citations, all resolved.
  - It read 68 own-id references, matching the ids written on every *Needs:* line.
  - No own reference points forward. The only flag is the layer-level mention of 3.1 under Layer 3's Dependencies, which is how every layer's Dependencies paragraph is read.
- **`roadmaps resolve`.** Its only leads are HeightsOfFilteredBinaryForms §8.1, ArakelovDegreesOnArithmeticGaussianGeometriesPartII §8.1 and ArithmeticGaussianGeometries §2.1. All three roadmaps are on the board, not on main or in an open pull request, and the sections exist at the heads read.
- **Shorthand and citations in prose.** Shorthand citations ("§x there") were replaced by full roadmap names. Own ids written after another roadmap's singular § in one sentence were reordered. The Mathlib names were checked at the pin: `Real.log_zero`, `Real.log_nat_eq_sum_factorization`, `padicValInt`, `padicValInt.zero`, `padicValInt.eq_zero_of_not_dvd`, `padicValInt.mul`, `IsCoprime`, `IsCoprime.pow`, `Int.gcd_eq_gcd_ab`, `Matrix.adjugate_fin_two`, `Real.pi_le_four` and `Real.sqrt`.

## Suspicious text

None found in the inputs.
