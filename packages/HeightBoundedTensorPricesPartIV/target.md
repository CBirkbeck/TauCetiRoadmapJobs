Verdict: part-ii
Name: HeightBoundedTensorPricesPartIV
Base: HeightBoundedTensorPrices
Owner: none

## Scope

HeightBoundedTensorPrices, Part IV: symmetric laws with exact widths from the height condition. Fair books and their envelope for a cold price at a tariff on any set of sites, the descent, and bids that detect approximation of tensor powers; a sky from the height condition through one mean on joint bids at each scale (S3); finite families of frames and symmetrisation of skies (S4); base widths, their deficits and the parity argument (S5).

This is the fourth part of the family that HeightBoundedTensorPrices opens (board design DESIGN-HeightBoundedTensorPrices, #47898; its triage is `packages/HeightBoundedTensorPrices/target.md`). Part I states the five steps (S1)–(S5) as propositions (its 2.3(g)) without asserting them, and its brief assigns the proofs of (S3)–(S5) to this part. This part proves them. It starts where Part I's Layer 2 stops: it uses Part I's typical points (1.1), gears (1.2), the height condition, quotes, laws and skies (2.3) and the bounds and limits of 2.4. It uses Part II (target #46286, now DESIGN-HeightBoundedTensorPricesPartII, #47948) for one corollary, and Part III (target #46368) only for the unconditional closing statement (item 4). It is not the route of the ArithmeticTensorProductFormula family; that family's Part X 4.4(b) says that the collection's height condition on splittings is another notion, which it does not plan.

**Numbering (binding).** Keep the filed section numbers as minor ids and every clause letter, as the briefs of Parts I–III do. The layers are named by their mathematics, as filed:
- Layer 1, local bounds and bids (filed §§1–2): 1.1 fair books on a set of sites; 1.2 the envelope of a cold price at a tariff, the descent and bids.
- Layer 2, laws from the height condition (filed §3): 2.3 a sky from the height condition, (S3).
- Layer 3, frames and symmetry (filed §§4–5): 3.4 finite families of frames; 3.5 symmetrisation, (S4).
- Layer 4, exact widths (filed §§6–7): 4.6 base widths and their deficits; 4.7 the parity argument, (S5).

The Conventions must say that "§n(x)" is clause (x) of the section with minor id n. Headings must be `### k.n`. Cite the siblings at their briefs' ids:
- Part I: §1(x) = 1.1(x); §2(x) = 1.2(x) (with (h2), (h5)); §3(x) = 2.3(x) (with (h.1), (h.6)); §4(x) = 2.4(x) (with (a1)–(a5), (c4)); (S3)–(S5) are Part I 2.3(g).
- Part II: §1(d) = 1.1(d).
- Part III: §8(c) = 3.8(c).

New clauses (the general statements below) take letters not used in their section: 2.3(h), 3.4(e), 3.5(h), 4.7(i), 4.7(k). The filed "Consequence" of §7 becomes 4.7(j).

**This part owns:**
- *1.1:* books on a set S over a field F, the density condition for a ring map e : K → F and a tariff C, books fair for (H, e, C) with the laws (upper), (fee), (move), (burst), (scalar), folding at a width, shape and minorants; the laws (a1)–(a8) of a fair book; and (b), extension of (fee) from local matrices over K to local matrices over F, for minorants under the density condition.
- *1.2:* pieces, their cost and the envelope Env_w; (a) one-piece bound, (b) folding, (c) the induction rule, (d) products, (e) fairness, (f) the mass bound, (g) shape, (h) descent, (i) approximation, (j) density for totally complex fields, (k) bids and the passage from fair minorants to bids, (l) the bid that detects approximation of all large tensor powers; the soft-maximum calculus used (interchange, log weights, the sum inequality of a tariff).
- *2.3:* the shortfall gap_q of a bid, joint bids and payoffs; (a) the laws of gaps, (b) contact at the cold flavour, (c) extension of a cold price to ℂ, (d) cashing out a bid into offers, (e) feasibility from the height condition, (f) the clearing mean on joint bids at each scale, (g) (S3).
- *3.4:* (a) almost invariant finite families of linear isometries, (b) the Efron–Stein bound on a finite uniform product (an application of Tau Ceti), (c) deviation for functions Hölder in the Hamming distance, (d) the frame estimate and frame families.
- *3.5:* pull-back of a sky along an isometry, defects, invariance and the weight wt(L); (a) pull-backs are skies, (b) invariant limits, (c) the average defect over a frame family, (d) a sky invariant under all linear isometries, (e) approximating an isometry by linear isometries of E ×₂ ℝ, (f) a symmetric sky, (g) (S4).
- *4.6:* base widths b_q, the cold base width, the average base width and the deficit; (a)–(c) their bounds, (d) symmetric and tight skies from widths in mean.
- *4.7:* exact prices subadditive in placements; (a) the lower bound on the parity probe (see addition A1), (b) exact cold prices are subadditive in placements, (c)–(g) the base widths of a symmetric sky, (h) (S5), and the closing statement (j).

**It does not own:**
- *Part I* (cite, do not re-plan): typical points and disintegration (1.1); gears, flavours, mass and tariffs with their laws (1.2(a), (h)); cone maps, charts, Gr(E), postage, splittings, offers, teams, Balance, the height condition, exact cold prices, readiness, quotes, laws, skies, symmetry and tightness (2.3(a)–(f)); the propositions (S3)–(S5) themselves (2.3(g)), which stay Part I's as filed: this part proves them and does not restate them as its own definitions; the calculus of charts and teams (2.3(h)); bearings, the radius bound, joint convexity and translation invariance on Gr(E) (2.4(a)–(c), (c4)); limits of crude prices, quotes, cold prices and skies, the tangent price at the origin and cold quotes (2.4(d)–(h)); the seed (2.3(i)).
- *Part II:* widths of a cold price on E with Euclidean distances (1.1(d)).
- *Part III:* growth by a tripod (3.8(c)) and its iteration over finite products (its brief's G3, 3.8(e)).
- *The unfiled last part:* the board and table statements of Part I 1.2(g).
- *Supplier objects:*
  - tariffs, layouts, atoms, local matrices, prices at a tariff, exact prices, views and boxes: ArithmeticTensorProductFormula 2.1–2.3, 3.1–3.2;
  - the Gaussian width w: ArithmeticTensorProductFormula 1.1;
  - crude prices and folding: ArithmeticTensorProductFormulaPartII Layer 3; the width on a flat: its 9.2(b);
  - books on a set of sites, coefficient fields, the common eigenvector lemma, anchors, grids and the parity probe: ArithmeticTensorProductFormulaPartIII 3.1, 1.1, 8.1, 4.2, 13.1–13.2;
  - the descent of max-norm distances and the tilt lemma: the sections PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9 that ArithmeticTensorProductFormulaPartIII adds;
  - flavours and the test lemma for means: PressureLawsAndTaggedPacketsPartII 1.3, 1.4(a);
  - soft maxima, labels, wires and moving legs: ArithmeticTensorPrices 8.1, 9.1–9.2;
  - the Efron–Stein inequality: Tau Ceti `TauCeti.Probability.efronStein`.

**Relation to ArithmeticTensorProductFormulaPartIII (earlier in the merge order).** Its 9.1 defines fair books for an exact price on E at a coefficient field, with the full inherited cost; its 10.1 extracts a candidate by an envelope (step 1), the eigenvector lemma (step 2), the extension to local matrices over F (step 3) and a descent (step 4), as a T2 outline; its 13.2(i) bounds the probe from below for an anchor over a number field. This part works with a cold price on an arbitrary set of sites, any ring map and any tariff, with (fee) for local matrices over K and a separate (move); its conclusions are bids (quotes of Part I), not candidates. So 1.1–1.2 are a different and more general statement, not a second plan of 9.1 or 10.1: the design compares them and does not restate them. 1.2(j) is the ℂ-family bullet of 1.1(a) there and is cited. 13.2(i) is the one statement whose general form this part needs: see addition A1.

## Final targets

Statuses follow the filing. T1: the route is complete from Mathlib, Tau Ceti, the cited sections and earlier sections. T2: the statement is exact and the route is an outline of the library's steps. "T1 given X" names the T2 sections on the route. OAI26lib locators are paths under lean/OAI/NumberTheory, with TPM = BSD/RADCOM/C02/TPM, and declaration names. M3 = OAI26RHE, cited by printed number and page. Values follow the filing: each section says whether it reads values in ℝ ∪ {−∞} (extended) or reads −∞ as 0 (real, as in Part I).

1. **(S3), the warm-up (filed §3(g), 2.3(g); proves Part I 2.3(g)(S3); T1 given 1.2 and Part I 2.4(e)).**
   - Statement: let K be a totally complex number field and S a metric space with a point 0 and a scaling by reals. If S has charts and is ready over K (Part I 2.3(a), (d)), then for every σ₀ ∈ Arch K a sky on S at σ₀ exists (Part I 2.3(f)).
   - On the way, each a clause of 2.3:
     - (a) gaps vanish at 0, add on products of nonzero tensors, are ≤ 0 at the cold flavour and at fin(w) on integral tensors, so payoffs decrease when a team is enlarged;
     - (b) contact: for T ≠ 0 some bid at (cold, 1) has gap 0;
     - (c) some cold price on S over ℂ has p(L, σ₀∘T) = H(L, T) for all L, T over K, and an exact one when S has charts and H is exact;
     - (d) cashing out: a bid at a flavour v other than cold yields offers for T^⊗n with caps n·δ·(gap + 3ε) for small δ and large n;
     - (e) feasibility: under the height condition with r = dist(0, ·), every team s and integral T ≠ 0 have a joint bid of payoff ≥ 0;
     - (f) the clearing mean: one mean on the joint bids at t with μ(pay_s(L, T)) ≥ 0 for all L, integral T and teams s, by PressureLawsAndTaggedPacketsPartII 1.4(a).
   - Total complexity is used only through 1.2(j), at the archimedean flavours: at a real place σ(K) ⊆ ℝ is not dense in ℂ (ArithmeticTensorProductFormulaPartIII 1.1, Checks). So the filed hypothesis stays.
   - Locators: OAI26lib TPM/Warmup.lean (Bid.gap, gap_zero, gap_tmul, cold_nonpos, fin_nonpos, cold_contact, cold_extend, frost_extend, sub_bound, Bid.mass_pow, Bid.mass_other, cash_out, Joint, payoff, feasible, payoff_enlarge, clearing_mean, warmup); TPM/IceLimits.lean (ultrafilter_directed); TPM/Spine.lean (Warmup); the closed term `Join.TPM.Warmup` in BSD/RADCOM/Join/Part03.lean.
   - Comparison, checked: M3 Section 3.2.2.1 with Definition 3.35 and (3.3) (p. 142) and (3.4) (p. 143), and Section 3.3.2 with Definition 3.44 (p. 157). The manuscript's admissible functionals, attained suprema with short decompositions, and the height condition on two-piece savings are another formulation; no equivalence is claimed, as filed. The clearing mean is distinct in form from the stationary laws of ArithmeticTensorProductFormulaPartIII Layer 11, which is a comparison only.
2. **(S4), symmetrisation (filed §5(g), 3.5(g); proves Part I 2.3(g)(S4); T1 given 3.4 and Part I 2.4(f)).**
   - Statement: for every totally complex number field K and every σ₀ ∈ Arch K, if a sky on Gr(E) at σ₀ exists for every finite-dimensional real inner product space E, then a symmetric sky on Gr(E) at σ₀ exists for every E.
   - Route: 3.5(d) on E ×₂ ℝ (frame families of 3.4(d) and the limit of skies along a typical point), then 3.5(f) (the reflections of 3.5(e) carry invariance under linear isometries of E ×₂ ℝ to invariance under all isometries of E).
   - Locators: OAI26lib TPM/Symmetry.lean (up, Frost.affinePull, Sky.pull, defect, errorMean, Invariant, invariant_limit, weight, rotate_quote, rotated_error, rotational, reflection_cost, tilt, full_sym, symmetrize); TPM/Spine.lean (Symmetrize); `Join.TPM.Symmetrize` in Join/Part03.lean.
   - Comparison, checked: M3 Lemma 4.67 with (4.79) (p. 377), orthogonal invariance in base dimension four by Gaussian frames and Poincaré's inequality. Here every base isometry acts, in every finite dimension, and finite frame averages with typical points replace Gaussian concentration.
3. **(S5), exact widths (filed §7(h), 4.7(h); proves Part I 2.3(g)(S5); T1 given 4.7(a) and Part I 2.4(f)).**
   - Statement: for every totally complex number field K, every σ₀ ∈ Arch K and every E, if a symmetric sky on Gr(E) at σ₀ exists, then a symmetric and tight one exists (Part I 2.3(f)); it may be another sky.
   - Route: 4.7(c) gives b₀(s) = w(s); 4.7(d)–(g) give 0 ≤ Σ_(v∈u) (b̄_(v,t)(s) − w(s) − c_(v,t)) for every team u, letting n → ∞ in the parity probe; 4.6(d) turns widths in mean into a tight sky by a limit along a typical point.
   - Locators: OAI26lib TPM/Parity.lean (PlacementAdd, w_sublinear, w_readout, w_wired_bound, lowerProbe, frost_sublinear, Sky.dawn, morning_eq, base_shift, dawn_exact, lower, raw_eq, upper, excess_le, balance, parity); TPM/Deficit.lean (Quote.baseWidth, Sky.morning, baseWidth_cold, baseWidth_le, baseWidth_bounded, avgWidth, avgWidth_le, clean); TPM/Spine.lean (Parity, Sky.Tight); `Join.TPM.Parity` in Join/Part03.lean.
   - Comparison, checked: M3 Definition 3.4, Theorem 3.5(2) and (3.1) (p. 114): direct sums at the Gaussian width, and (3.1) for nonzero K-tensors at all places of nonintegrality. Here the base widths are w(s) + c_(v,t) for every quote of a limit sky, and (pf) sums excesses of integral tensors over a team; as filed.
4. **The closing statement (filed Consequence of §7, 4.7(j); T1 given items 1–3), and its unconditional form (new clause 4.7(k); T1 given Part I 2.3(i) and Part III 3.8(c)).**
   - (j), as filed: let K be a totally complex number field such that Gr(F) is ready over K for every finite-dimensional F. Then for every σ₀ ∈ Arch K and every E a symmetric and tight sky on Gr(E) at σ₀ exists. Gr(F) has charts (Part I 2.3(h.1)); then (S3), (S4), (S5). It is not a declaration of the library.
   - (k): for every totally complex number field K, every σ₀ ∈ Arch K and every E, a symmetric and tight sky on Gr(E) at σ₀ exists. Route: the hypothesis of (j) holds by the seed (Part I 2.3(i), every F ready over K) and growth by a tripod applied seven times (Part III 3.8(c)). The iteration over a finite product of tripods is the G3 of Part III's brief (its new clause 3.8(e)); if Part III's design does not adopt it, the design writes the iteration here, with Part I 2.3(h.1), (h.5) and the charts of a tripod by its lines through 0 (ArithmeticTensorProductFormulaPartX 3.1(i)).
   - (k) is what the unfiled last part needs. Part III names this part only as a consumer, so citing it here makes no cycle.
5. **The bid that detects approximation (filed §2(l), 1.2(l); T1 given 1.1(b)).**
   - Statement: let K be a totally complex number field, S a metric space with a point 0, H a cold price on S over K whose pair distance d_H is the distance of S, σ₀ ∈ Arch K, v a flavour and t a positive integer; put e = e_v(σ₀) and C = C_(v,t). For every layout L of a finite X and every T : X → K there is a bid q for (H, σ₀) at (v, t) such that for all reals A, B: if the extended value q(L, e∘T) is < A + B, then for all sufficiently large n some Z : X^n → K has H(L^n, Z) ≤ n·A and mass_C(e∘(T^⊗n − Z)) ≤ n·B. Neither integrality of T nor homogeneity of H is assumed.
   - Route: the envelope at w > w_H({0} ∪ supp L) + 2c_C has shape (1.2(g)); ArithmeticTensorProductFormulaPartIII 8.1 on the monoid of classes of placed tensors gives a minorant q; it is fair (1.2(e), 1.1(a7)) and the value of a bid (1.2(k)); approximation (1.2(i)) on L^n concludes.
   - Locators: OAI26lib TPM/Bids.lean (piece, bid, offers, book, le_bid, softBook, induction, submul, fair, mass_le, shape, descend, package, dense, arch_dense, Bid, bundle, bid_for; and DenseArch, Fair, pull, val_smul, val_zero, eq_bot, iso, stable, minor, bits, val_mv for 1.1); HeckeWeil/T/Extract/Minor.lean (Soft, Shape, Minor, Shape.exists_minor); HeckeWeil/T/Extract/{Rules, Ultra, Descend}.lean (IsLocal.induction, ultra_mv, Descent.ultra).
   - 1.1(b) is T2 (the library's induction along a ring map of dense image, and its ultrametric lemma by marginal counts); the rest of 1.1–1.2 is T1 given 1.1.
6. **The frame estimate (filed §4(a), (d), 3.4; T1).**
   - (a) For finite-dimensional E and ε > 0 there are a finite nonempty I and linear isometries r_i of E such that for every linear isometry f of E some permutation π of I has ‖r_i(f(x)) − r_(π(i))(x)‖ ≤ ε·‖x‖ for all i and x.
   - (d) For finite-dimensional E and ε > 0 there are a finite-dimensional real inner product space F, a finite nonempty J and linear isometries R_j : E → F such that for every linear isometry f of E, every C ≥ 0 and every g on the linear isometries E → F that is C-Lipschitz for the operator distance, 𝔼_j |g(R_j∘f) − g(R_j)| ≤ ε·C.
   - Route as filed: a separated family of largest size and Hall's theorem for (a); for (d), F the ℓ² sum of n⁴ copies of E, J = I^(n⁴), and 3.4(b)–(c) for the concentration.
   - Locators: OAI26lib TPM/Concentration.lean (Mesh, Packed, max_packed, Mesh.exists_mesh, mismatch, var_unit, var_power, smooth, center_power, FrameLot, Mesh.frame, frame_near, frame_mismatch, lot, FrameLot.exists_lot).
   - (b) is an application of Tau Ceti `TauCeti.Probability.efronStein` to the uniform probability on each factor; the library proves the instance directly, by induction. State (b) as a corollary and do not re-prove Efron–Stein.
7. **The lower bound on the parity probe (filed §7(a), 4.7(a); T2; see addition A1).**
   - Statement: let K be any field, E a finite-dimensional real inner product space and H an exact price on E over K (ArithmeticTensorProductFormula 2.3(c)) that is subadditive in placements, H((f + g)_*L, T) ≤ H(f_*L, T) + H(g_*L, T). For a nonempty finite I, x : I → E and natural n, with M = (n + 1)^#I: M·w(x(I))·log 2 ≤ H(D_n, P_n).
   - The filed grid layout R_n, its restriction D_n, the row label δ, its product Δ and the probe P_n are raw_n, test_n, δ, sync and the probe of ArithmeticTensorProductFormulaPartIII 13.1.
   - Locators: OAI26lib TPM/Parity.lean (PlacementAdd, w_sublinear, w_readout, w_wired_bound, lowerProbe); HeckeWeil/T/Parity/{Test, Grid, Sublinear, Tilt}.lean.
8. **Generality G1: (S4) and (S5) over every number field (new clauses 3.5(h) and 4.7(i); T1 by the filed routes).**
   - Statement: (S4) and (S5), as in items 2 and 3, hold for every number field K, totally complex or not.
   - Route: the filed routes of 3.4–3.5 and 4.6–4.7 never use total complexity; the filing says that of the three proofs only 1.2(j) uses it, and 1.2(j) lies on the route of (S3) alone.
     - The library's `symmetrize` introduces the instances `NumberField K` and `IsTotallyComplex K` and uses neither: `Sky.rotational` and `Sky.full_sym` are stated over any field (checked in TPM/Symmetry.lean).
     - `parity` uses `NumberField K` only through `clean` (TPM/Deficit.lean), where the team {v} ∪ {arch σ} needs Arch K finite; it does not use `IsTotallyComplex K` (checked).
   - Use: with Part I's G1 (boards descend along finite extensions) the family needs (S3) only over totally complex fields; G1 here makes (S4) and (S5) independent of that choice. The filed statements stay final targets as filed.
9. **Generality G2: almost invariant finite nets (new clause 3.4(e); T1 by the filed route of 3.4(a)).**
   - Statement: let X be a nonempty totally bounded pseudometric space and ε > 0. There is a finite nonempty family (r_i)_(i∈I) in X such that for every map φ : X → X preserving distances some permutation π of I has d(φ(r_i), r_(π(i))) ≤ ε for every i.
   - Route: the filed route of 3.4(a), word for word in X. A family with pairwise distances > ε has at most as many members as an ε/2-net, so one of largest size exists. For φ and s ⊆ I, the images φ(r_i) (i ∈ s) and the r_j with j outside N(s) = {j : d(φ(r_i), r_j) ≤ ε for some i ∈ s} form such a family, φ preserving distances; so #s ≤ #N(s), and Hall's theorem (Mathlib `Finset.all_card_le_biUnion_card_iff_existsInjective'`) gives π.
   - 3.4(a) is the case of the linear isometries of E with the operator distance, which form a compact set (Mathlib `FiniteDimensional.proper_real`, `isCompact_closedBall`), and φ the composition on the right with f, which preserves the operator distance because f is onto (Mathlib `LinearMap.surjective_of_injective`).
   - Searched, and absent: Mathlib (`Metric.IsSeparated`, `Metric.packingNumber` and `IsSeparated.encard_le_packingNumber` in Topology/MetricSpace/CoveringNumbers.lean bound separated sets; nothing pairs a net with its image under an isometry), Tau Ceti (no use of Hall's theorem in a metric setting; its almost invariant vectors in RepresentationTheory/Continuous are another notion), and the roadmaps ("almost invariant": representations and Koopman operators in FactorRigidity, ProbabilisticAndMetricNumberTheory and others; "marriage theorem": AmenableGroups, SurfaceSubgroupsOfHyperbolicThreeManifolds and RankGapsOnThickCrossesPartII, none on nets; "separated family": unrelated). So it is a general statement with no home in the tree; state it here, in its generality, and apply it in 3.4(a).
10. **Generality G3: extension of a cold price along a field map (new clause 2.3(h); T1 by the filed routes at the cold tariff; the design re-reads them).**
    - Statement: let e : K → F be a ring map of fields, S a metric space with a point 0 and H a cold price on S over K whose pair distance is the distance of S. Then:
      - (i) for every layout L and every T ≠ 0 over K, some cold price q on S over F has q(L′, e∘T′) ≤ H(L′, T′) for all L′, T′ over K, with equality at (L, T);
      - (ii) some cold price p on S over F has p(L, e∘T) = H(L, T) for all L and T over K, and d_p = d_H;
      - (iii) if S has a scaling by reals and charts and H is an exact cold price, some exact cold price on S over F has the same values on K-tensors.
    - The filed 2.3(b), (c) are the case K totally complex, F = ℂ, e = σ₀.
    - Route: run 1.1–1.2 at the cold tariff of F (ArithmeticTensorProductFormula 2.1: trivial absolute value, flag off, scale 1).
      - The density condition asks nothing when the flag is off. So 1.1(b) holds by its flag-off branch, 1.2(h) is the descent of max-norm distances (PadicFunctionalAnalysis §1.5, which ArithmeticTensorProductFormulaPartIII adds, for any field with a nonarchimedean absolute value and any ring map from a field), and 1.2(i) needs no density.
      - 1.2(k) at the cold tariff gives cold prices over F: the laws of a crude price for the trivial absolute value with charge 0 (ArithmeticTensorProductFormulaPartII 3.3(c)) come from 1.1(a2)–(a4), the minorant and 1.1(b), every pure kernel being a local matrix of fee ≤ 0 there.
      - Then the routes of 2.3(b) and (c): a nonzero tensor has mass 0 at the cold tariff, and the limit along an ultrafilter of cold prices over F with pair distances ≤ dist is a cold price over F (Part I 2.4(d)–(e)); (iii) by the tangent price at the origin (Part I 2.4(g)).
    - The library's `cold_extend` and `frost_extend` take a totally complex number field and F = ℂ, because `bid_for` is stated at every flavour. The general statement is argued from the filed routes, not from a build: the design re-reads 1.1(b) and 1.2(h)–(l) at the trivial absolute value before asserting it. The filed statements stay final targets as filed.

The other clauses (1.1(a), 1.2(a)–(k), 2.3(a), (d)–(f), 3.4(b), (c), 3.5(a)–(f), 4.6(a)–(d), 4.7(b)–(g)) are supporting statements with the filed statuses, not headlines. The T2 ones are 1.1(b) and 4.7(a); 4.7(b)–(h) are T1 given 4.7(a).

## Suppliers

The base and Parts II–III are board items not yet in ORDER.txt. Every other supplier is on main or earlier in ORDER.txt; the latest is PressureLawsAndTaggedPacketsPartII (entry 559 of ORDER.txt). Each clause map below was checked at the head named.

- **HeightBoundedTensorPrices (base; board design #47898, blocked, no README; brief `packages/HeightBoundedTensorPrices/target.md`).** Write "Part I plans …" (Risks).
  - Notation and conventions (layouts, transports f_*L, local maps, real and extended values, cold prices, d_H, ×₂).
  - 1.1(b), (d): controlled functions tend to 0 along typical points; typical points exist and disintegrate means. Used by 3.5(b), (d), 4.6(d).
  - 1.2(a): flavours and their gears (L_v, |·|_v, k_v, e_v(σ₀), C_(v,t)), mass_v and c_(v,t). 1.2(h): (h2) mass at fin(w) of integral tensors, (h5) the tariffs.
  - 2.3: (a) charts and Gr(E), base, over(f); (b) postage, splittings, offers, teams and Balance; (c) the height condition; (d) exact cold prices and readiness; (e) quotes; (f) laws, skies, symmetric and tight skies; (g) (S3)–(S5), stated there and proved here; (h.1) charts of Gr(F); (h.6) teams exist; (i) the seed (item 4(k) only).
  - 2.4: (a) with (a1)–(a5) bearings and bounds for quotes; (c) joint convexity and (c4) translation invariance on Gr(E); (d) limits of crude prices; (e) limits of quotes and cold prices along an ultrafilter; (f) limits of skies; (g) the tangent price at the origin; (h) cold quotes.
  - Part I's G1 (boards descend along finite extensions) is the reason item 8 is enough for the family.
- **HeightBoundedTensorPricesPartII (DESIGN #47948 from target #46286; brief `packages/HeightBoundedTensorPricesPartII/target.md`).** 1.1(d): a cold price on E with pair distance ‖x − y‖ has widths w. Its brief marks 1.1(d) as an application of ArithmeticTensorProductFormulaPartII 9.2(b) at the trivial absolute value. Used in 4.7(c).
- **HeightBoundedTensorPricesPartIII (target #46368, submitted; brief not yet on the board's main).** 3.8(c), growth by a tripod, and its brief's G3 (new clause 3.8(e), finite products of stars). Item 4(k) only.
- **ArithmeticTensorProductFormula (PR #7719).** Conventions ("Units": soft_w in nats, −∞ entries dropped). The filing's labels convert as follows.
  - §1 = 1.1, the Gaussian width w (√(2π) times that of LowRankRandomizedAndTensorApproximation 3.1).
  - §2(a) = 2.1(a), tariffs, c_C, charge, ‖·‖_C, ‖·‖_op and the cold tariff.
  - §2(b) = 2.2(b), layouts, products, atoms and local matrices.
  - §2(c) = 2.3(c), prices at a tariff, law (5), exact prices.
  - §3(a) = 3.1(a), views. The boxes of 1.1(a8) are in 3.2 (scores, boxes and expansions), which has no clause letter; cite 3.2 for them.
- **ArithmeticTensorProductFormulaPartII (PR #7877).** Its Conventions: §k(x) is Layer k, clause (x).
  - §3 = Layer 3 (3.1–3.5): crude prices on a set of sites; §3(iii) = 3.4(iii), folding, used for two summands in 2.3(d).
  - §9(b) = 9.2(b), the width of a price on a flat (named in 4.7(c), through Part II 1.1(d)).
- **ArithmeticTensorProductFormulaPartIII (PR #7833; board package with its additions).**
  - §3 = 3.1: books on a set of sites.
  - 1.1(a), the ℂ-family bullet: dense at infinity exactly when K is totally complex. This is the first half of 1.2(j), already stated: cite it.
  - §4(b) = 4.2(b): anchors; subadditivity is their first condition, as filed.
  - §8 = 8.1: the common eigenvector lemma (`exists_isDominated_monoidHom`), for 1.2(l).
  - §9(a) = 9.1(a): fair books, compared in 1.1.
  - §10 = 10.1: the extraction. The filed "Route (1)", "(2)", "(3)" are its route steps 1 (the envelope), 2 (extraction) and 3 (local matrices over F); compared in 1.1(b), 1.2, 1.2(l).
  - §11 = Layer 11 (11.1–11.3): stationary laws, compared in 2.3(f).
  - §13 = 13.1–13.2: §13(i), (ii), (iv) are 13.2(i), (ii), (iv), and "Route (i)", "(ii)" are the routes of 13.2(i), (ii). Used in 4.7(a), (e).
  - **Stale filed pointers, already stated as additions of that roadmap.**
    - "The max-norm descent written in ArithmeticTensorProductFormulaPartIII §10 Needs (its addition to PadicFunctionalAnalysis §1.3)": the head's 10.1 and its supplier contract name PadicFunctionalAnalysis §1.5, *Descent of max-norm distances*, which that roadmap adds: PR #7833 writes it into PadicFunctionalAnalysis's README as §1.5, and the board package records it (`packages/ArithmeticTensorProductFormulaPartIII/additions/descent-of-max-norm-distances.md`). Its statement covers every field with a nonarchimedean absolute value and every ring map from a field. Cite it as "PadicFunctionalAnalysis §1.5, added by ArithmeticTensorProductFormulaPartIII"; it is a citation, not an addition of this part. Used in 1.2(h).
    - "The tilt lemma written in ArithmeticTensorProductFormulaPartIII §13 Needs (its addition to ConvexAnalysisAndDuality §3.1)": the head's 13.2 names ConvexAnalysisAndDuality §3.9, *A tilt lemma for subadditive homogeneous functions*, which that roadmap adds in the same way (PR #7833 writes it into ConvexAnalysisAndDuality's README as §3.9; board `additions/tilt-lemma.md`); §3.1 (directional derivatives) is only compared there. Cite §3.9 the same way. Used in 4.7(a).
  - **Addition A1, recorded as an addition (to ArithmeticTensorProductFormulaPartIII 13.2(i)).**
    - Statement: 13.2(i) holds for every field K and every exact price H on E over K that is subadditive in placements (the first condition of an anchor, 4.2(b)): (n + 1)^#I·w(s)·ln 2 ≤ H°(test_n, probe). The adelic height inequality, the number field and the climate are not used by its route, whose only property of the anchor is that the price of a fixed tensor is subadditive and homogeneous in the placement.
    - Searched, and absent: 13.2 at the head extends only (ii) to every exact price ("(ii) holds for every exact price H"); 4.3 (comparisons) does not state it; no other roadmap has the probe ("parity probe": only ArithmeticTensorProductFormulaPartIII; "subadditive in placements": no match on main or at any open head).
    - Fallback: if ArithmeticTensorProductFormulaPartIII does not take A1, this part states it at 4.7(a) as a labelled general statement with the filed outline (T2). It is never stated twice.
- **PressureLawsAndTaggedPacketsPartII (PR #8410).** §3 = 1.3 (flavours cold, fin(v), arch(σ)); §4(a) = 1.4(a), the test lemma for means (`exists_isMean_of_tests`), for 2.3(f).
- **ArithmeticTensorProductFormulaPartX (PR #8408).** 3.1(i): lines through 0 of a tripod, item 4(k) only, if Part III's design leaves the iteration here. 4.4(b): the statement that the height condition on splittings is another notion (scope).
- **ArithmeticTensorPrices (main).** 8.1 soft maxima (in bits; read in nats as filed); 9.1 and 9.2(b), (c): labels, wires and moving a leg (in bits), for (move) of the envelope in 1.2(e).
- **LowRankRandomizedAndTensorApproximation (main).** 3.1, the Gaussian width, normalisation only.
- **EntropyMethodAndProductConcentration (main).** 4.2, bounded differences in quadratic mean: a comparison for 3.4(b).
- **InternalWeakCurves (board design #43396, blocked), not a supplier.** The filing's "addition to ConvexAnalysisAndDuality §2.3 written in InternalWeakCurves §7 Needs, (1)–(3)" is that brief's addition A2 (the Lipschitz envelope of a set of offers on a pseudometric set). 3.4(c) needs only that g(x) = min_z (f(z) + L·d(x, z)) is L-Lipschitz, with g ≤ f and f − g ≤ D, and the first is Tau Ceti `TauCeti.lipschitzWith_sInf_image` (clause (2) of A2 over ℝ, at the pin). Cite Tau Ceti and name A2 as a comparison, so this part takes no board-only supplier for it.
- **Mathlib, checked at the pin.**
  - Limits and density: `csInf_mem_closure`, `closure_pi_set`, `DenseRange.piMap`, `DenseRange.induction_on`, `surjective_extensionEmbedding_of_isComplex` (in `NumberField.InfinitePlace.Completion`), `Ultrafilter.of`, `Ultrafilter.of_le`.
  - Norms: `NNReal.Lp_add_le`, `IsNonarchimedean.apply_sum_le_sup`.
  - Frames: `FiniteDimensional.proper_real`, `isCompact_closedBall`, `Metric.totallyBounded_iff`, `Metric.IsSeparated`, `Metric.packingNumber`, `LinearMap.surjective_of_injective`, `Finset.all_card_le_biUnion_card_iff_exists_injective`, `Finset.all_card_le_biUnion_card_iff_existsInjective'`, `hammingDist`, `hammingDist_triangle`, `Finset.expect_product'`, `Fintype.expect_equiv`, `Finset.expect_mul_sq_le_sq_mul_sq`, `PiLp.norm_sq_eq_of_L2`, `PiLp.dist_sq_eq_of_L2`.
  - Isometries: `Isometry.affineIsometryOfStrictConvexSpace`, `Submodule.reflection_singleton_apply`.
- **Tau Ceti, checked at the pin.**
  - `TauCeti.softMaximum` and `TauCeti.sum_softWeight` (Analysis/SpecialFunctions/Log/SoftMaximum.lean): soft_w at β = 1/w for w > 0 on nonempty real families.
  - `TauCeti.eLpNorm_eLpNorm_swap_le` (MeasureTheory/Function/Lp/MixedNorm/Interchange.lean): Minkowski's inequality for mixed norms, for the interchange of soft maxima.
  - `TauCeti.Probability.efronStein` (Probability/Concentration/EfronStein.lean): for 3.4(b).
  - `TauCeti.lipschitzWith_sInf_image` (Topology/MetricSpace/Lipschitz/Basic.lean): for 3.4(c).
  - There is no carrier for layouts, crude prices, quotes or skies.
- **Additions.** The filing asks three suppliers for statements; each was searched. The descent of max-norm distances and the tilt lemma are already recorded, as PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9 added by ArithmeticTensorProductFormulaPartIII (citations). The Lipschitz minorant is covered at the pin by Tau Ceti (citation). A1 above is this triage's one addition.

## Consumers

- **The unfiled last part of the family** (the board and table statements of Part I 1.2(g)): through item 4(k), symmetric and tight skies on every Gr(E), and the clearing mean of 2.3(f).
- **HeightBoundedTensorPrices (Part I).** Its 2.3(g)(S3)–(S5) are proved here. Part I names this part only in prose and must not cite it as a supplier, or the family has a cycle.
- **Likely further away:** RankAndOrderOfVanishing (PR #7620), whose assembly lives in the same BSD/RADCOM folder of OAI26lib: Join/Part03.lean takes the closed terms `Join.TPM.Warmup`, `Join.TPM.Symmetrize` and `Join.TPM.Parity` of items 1–3.
- **Possibly ArithmeticTensorProductFormulaPartIII's design**, as a comparison only (it is earlier): 1.1–1.2 contain the general forms of its 9.1 and of steps 1–4 of its 10.1.

## Sources

- **OAI26RHE (M3).** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math at commit 25d68c0, paper.pdf.
  - Apache-2.0, author-page, certified; fetched, with the same sha256 as the family's key. Machine-written, unrefereed. Printed pages equal page positions (running heads read at pp. 114, 142, 143, 157, 377).
  - Locators: Definition 3.4, Theorem 3.5 and (3.1) (p. 114); Section 3.2.2.1 (from p. 142) with Definition 3.35 and (3.3) (p. 142) and (3.4) (p. 143); Section 3.3.2 and Definition 3.44 (p. 157); Lemma 4.67 and (4.79) (p. 377).
  - Comparisons only. Each filed comparison was checked against the text.
- **OAI26lib.** The collection's Lean library, same repository and commit, under lean/OAI/NumberTheory; author-page, certified.
  - Restated: TPM/{Bids, Warmup, Concentration, Symmetry, Deficit, Parity}.
  - Located: TPM/{Spine, Gaussian, IceLimits}; BSD/RADCOM/Join/Part03; HeckeWeil/T/Extract/{Minor, Rules, Ultra, Descend}, HeckeWeil/T/Norm/{Mass, Mixed, Scalar, Op, Kron}, HeckeWeil/T/Core/Continuous, HeckeWeil/T/Parity/{Test, Grid, Sublinear, Tilt}; ExtendedRiemannHypothesis/Price/{Defs, Soft}; and TPM/{Defs, Quote, Limits} for Part I's objects.
  - All 29 files were fetched at triage and read as text, not built. Every filed line locator matches the declaration it names; none of these files has a `sorry` or an `axiom`.
- No book or paper beyond these is cited. Hall's theorem, the Efron–Stein inequality and Minkowski's inequality enter through Mathlib and Tau Ceti.
- Recorded in `packages/HeightBoundedTensorPricesPartIV/sources.toml` (two keys, 0 problems at `sources check`). No text is missing and no references request was made.

## Risks

- **Board-only base and siblings.**
  - Part I is a blocked board design with no README; Part II is a design (#47948) whose README is not yet on the board's main; Part III is a submitted target whose brief is not yet on the board's main. Every citation of them stays unresolved until they land.
  - Their ids are fixed by their briefs (above). Re-check them against their designs. Write "Part I plans …", not present-tense ownership.
  - No Lean carrier exists for cold prices, quotes, laws or skies.
- **Open-PR suppliers and additions.** ArithmeticTensorProductFormula, PartII, PartIII, PartX and PressureLawsAndTaggedPacketsPartII are open pull requests. PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9 exist only at the head of ArithmeticTensorProductFormulaPartIII's PR #7833, which adds them to those roadmaps; main has PadicFunctionalAnalysis §§1.1–1.4 and ConvexAnalysisAndDuality §§3.1–3.8. If that PR changes, re-check them. At the package stage they go on *Needs:* lines in the layer form ("PadicFunctionalAnalysis Layer 1 (its section §1.5, …)"), with the exact id in prose.
- **Re-planning risk.** The design must not restate ArithmeticTensorProductFormulaPartIII 9.1, 10.1 or 13.2, nor re-derive:
  - the density of the ℂ-family (its 1.1(a)) in 1.2(j);
  - the Efron–Stein inequality (Tau Ceti) in 3.4(b);
  - the width on a flat (ArithmeticTensorProductFormulaPartII 9.2(b), through Part II 1.1(d)) in 4.7(c);
  - the probe's lower bound (its 13.2(i), with A1) in 4.7(a).
- **Status chain.** 1.1(b) and 4.7(a) are T2. Part I's 2.4(e)–(f) (limits of quotes and skies) are T2 there, and the seed of item 4(k) is T2 given (BAP), which rests on long chains in ArithmeticTensorProductFormula Parts III–IX. The manuscript and the library are machine-written and unrefereed.
- **Universes.** A law's index set lies one universe up (the library's `Law.Ω : Type 1`); the clearing mean of 2.3(f) lives on the joint bids "of the next universe", and the limits of 3.5(b), (d) and 4.6(d) index laws by typical points. The test lemma of PressureLawsAndTaggedPacketsPartII 1.4(a) must be read on sets of any universe, as Part I's brief already asks.
- **The generalities.**
  - G1 is argued from the filed remark and from the library's proofs (which instances they use), not from a build.
  - G2 is the filed route read in a metric space; the design checks the separation bound for pseudometrics (distinct points at distance > ε).
  - G3 is argued from the filed routes at the cold tariff. The design re-reads 1.1(b) (flag off), 1.2(h)–(l) and Part I 2.4(d)–(e), (g) over a general F before asserting it.
  - Item 4(k) depends on Part III 3.8(c) and, for the iteration, on Part III's G3 or on writing the iteration here.
- **Suggested.lean.**
  - Statable from Mathlib alone: 3.4(a), (c), (d), 3.5(e) and G2 (linear isometries `E →ₗᵢ[ℝ] E`, `Finset.expect`, `hammingDist`, `WithLp 2 (E × ℝ)`). The frame estimate 3.4(d) and G2 are the natural acceptance tests.
  - 1.2(h) (descent) and the laws of 1.1 are statable once tariffs, layouts and local matrices are restated under this roadmap's name, as ArithmeticTensorProductFormulaPartIII's Suggested.lean restates them (`Tariff`, `IsLayout`, `IsLocalMatrix`, `soft`, `PriceFn`).
  - The headlines (S3)–(S5) and item 4 need Part I's skies; a roadmap file imports no other. Either restate the minimal vocabulary, or keep them README-only, as PressureLawsAndTaggedPacketsPartII chose for its objects.
- **Words with other meanings.** These go in a table in the design.
  - book, fair: the books of ArithmeticTensorProductFormulaPartIII 3.1 (the same notion) and its fair books 9.1 (another notion, with the inherited cost).
  - envelope: the envelope of ArithmeticTensorProductFormulaPartIII 10.1 (a special case) and the Lipschitz envelope of InternalWeakCurves's addition A2.
  - gap: the filed gap_q is a shortfall of a bid; rename it (for example "shortfall"), since "gap" also names missing statements in the tree's reviews.
  - bid: the bids of SimultaneousFeasibilityOfPricesPartIV.
  - frame, frame family: the SimultaneousGaussianFrames family, frames of GeometryOfPositiveForms (invertible matrices), frames and cells of PressureLawsAndTaggedPackets §1.1.
  - board: the board of ArithmeticTensorProductFormulaPartIII 13.1 (grids with vanishing checks), against Part I's boards. The filing avoids it by D_n; keep that.
  - tilt: the tilt lemma (ConvexAnalysisAndDuality §3.9) and the library's `tilt` (the linear isometries R_n of 3.5(e)).
  - contact: Part III's law (contact) of 2.4(c) there, against 2.3(b) here.
  - clearing: clearing denominators (Part III 3.7(b)) and the clearing of matrices in SimultaneousTranslatedFlags.
  - weight: wt(L) here, against the weights n_v of places.
  - offer, team, quote, law, sky: Part I's.
