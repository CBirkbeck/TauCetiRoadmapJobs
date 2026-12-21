Verdict: part-ii
Name: ArithmeticTensorProductFormulaPartII
Base: ArithmeticTensorProductFormula
Owner: none

## Scope

This is Part II of the ten-part family whose Part I is ArithmeticTensorProductFormula. Part I is a board package: its design was accepted, its package is in review, and it sits at position 518 of the merge order. The family restates the formal library OAI26lib that stands behind the tensor chapter of the manuscript OAI26RHE. Part II holds what needs neither a flat nor arithmetic. It restates a second development of that library (RankCircuits/Momentum, QPrice, PriceGeometry, ScoreSector, Chip and Bose), at the generality the library uses: every field, every nonarchimedean absolute value, every set of sites and every width function. The whole filed text is in `packages/ArithmeticTensorProductFormulaPartII/filed.md`; read it whole.

Part I's accepted package already gives Part II its boundary. Its "Scope and ownership" assigns to Part II:
- the measures ν_t and Λ, and their relation to B_0;
- crude prices and folding at every absolute value;
- the geometry of the pair distance;
- sector prices and devices;
- the one-row formula on a Euclidean flat;
- doubling and widths on a flat.

It also requires Part II to cite Part I 2.3 (prices) and 11.5 (hinge uniqueness) rather than restate them. This triage keeps that boundary and adds one more owner found by the search: PressureLawsAndTaggedPackets §1.2 (see D2).

**What this roadmap owns.** The filed sections keep their numbers §1–§9 and their filed clause letters. Parts III, V, VI and X of the family and PressureLawsAndTaggedPacketsPartII and PartIV cite them by number (Consumers).
- Layer 1, measures on Euclidean spaces:
  - §1: ν_t, the theta defect D, the defect law δ_t and the defect ∂_t; the comparison Λ = ν_t + ∂_t; half-space masses and the hinge formula for ν_t.
  - §2: ν_1 = B_0, and the other relations to Part I's Bose measures.
- Layer 2, prices on sets of sites:
  - §3: crude prices, their width, the crude sum bound, folding, the exact direct-sum law, and the passage between crude prices and prices;
  - §4: the geometry of the pair distance of a price;
  - §5: sector prices of scored tensors.
- Layer 3, devices and widths:
  - §6: pairs, books, devices, taps, bundles, rows, masks, models and thermal values;
  - §7: airs, heats and the one-row formula;
  - §8: doubling;
  - §9: the width of a price on a Euclidean flat.

**Boundaries: what is cited, not restated.**
- *Part I, by its package numbering.* Part I's README says that "§k(x)" in the later parts means clause (x) of Layer k. The map is:

  | Filed citation | Part I clause | Content |
  | --- | --- | --- |
  | Part I §1 | 1.1, 1.3(a) | w, and w = W |
  | — | 1.2(c) | the Gaussian formula of W in every real inner product space |
  | Part I §2(b) | 2.2(b) | layouts, products, atoms, supports; local matrices, which are the filed "pure kernels" |
  | — | 2.3(c) | prices at a tariff on any set of sites at any width function |
  | Part I §2(d) | 2.4(d) | the dictionary with local prices; law (6) as a consequence |
  | Part I §3(a) | 3.1(a) | views and the push-forward f_* |
  | Part I §7 (Needs) | 7.4(m) | countable soft maxima |
  | Part I §9(a)–(d) | 9.1 and 9.3(a)–(d) | β, β_q, B_q, β*, σ_q, F_(q,s) and Z_q; positivity, scaling, splitting, integrability |
  | Part I §9(f), (g) | 9.5(f), (g) | hinge integrals of B_q and the values of Z_q |
  | Part I §11(5) | 11.7(5) | the one-row formula for features, for comparison in §7 |
  | — | 11.5(6) | the determination of a measure by its hinge integrals |

- *PressureLawsAndTaggedPackets* (open pull request #7656, merge order 61), §1.2: the measure Λ_E on every finite-dimensional real inner product space, with its elementary API (D2).
- *Main and open roadmaps:*
  - ArithmeticTensorPrices §§8.1–8.4 and 9.2;
  - ArithmeticTensorPricesPartII (#6991) §§1.1, 6.1, 6.2 and 8.4, with §9.0 for comparison;
  - SpectralPointsOfPlacedTensors (#6836) §§4.2, 4.4, 8.1 and 8.3, for comparison;
  - PlanarPricesInPositiveCharacteristic (#7654) §§1.4, 5.1 and 5.2 (D5);
  - LargeDeviations §6.1, CATZeroSpaces §1.1, ArithmeticInterpolationDeterminants §§1.1 and 1.3, StandardDistributions §§3.1 and 11.1, ThetaSeries Layer 1 (cross-reference only).
- *Later parts.* Flats over ℚ, anchors and thermal families, the classes of the induction, the press, speed, the diagonal step, reduction, modular prices and stars all belong to Parts III–X. The packet calculus belongs to the PressureLawsAndTaggedPackets parts.

### Decisions binding on the design

**D1. Prices are Part I's.** A price on S at W for a nonarchimedean v (filed §3(b)) is a price, in the sense of Part I 2.3(c), at the tariff (v, flag off, scale 1) on S at W. Part I 2.4(d) gives three facts:
- these prices, read on dense layouts and divided by ln 2, are the local prices of ArithmeticTensorPrices §8.4;
- law (6) follows from the other laws;
- dense layouts determine a price.

So §3(b) defines nothing new. It states, as a T1 clause, that the filed law (4) is equivalent to Part I's law (4) together with law (3): a pure kernel with entries of absolute value at most 1 is a local matrix of operator norm at most 1, and conversely after normalising each factor (the route of Part I 2.4). Pure kernels are Part I's local matrices, and the transport f_* is Part I's push-forward of 3.1(a).

The objects that remain Part II's own in §3 are these: crude prices of charge k with a flag at any absolute value; the width w_P; the clauses (i)–(v); and (vi) as a corollary of PlanarPricesInPositiveCharacteristic §1.4 with Part I 2.4(d).

**D2. Λ is PressureLawsAndTaggedPackets §1.2.** That section (open pull request #7656, earlier in the merge order) owns Λ_E on every finite-dimensional real inner product space. It is the image of γ_E ⊗ (Lebesgue measure on (0, ∞)) under (g, r) ↦ (√(2π)/r)·g, restricted to E ∖ {0}, with:
- σ-finiteness and invariance under linear isometries;
- the scaling Λ(t·U) = Λ(U)/t;
- Λ{⟨x, ·⟩ > c} = 1/c for unit x.

Its scope paragraph says that other roadmaps needing Λ cite §1.2. So Part II:
- states, as a remark with a one-line route, that the filed Λ = M_E(ρ_∞) is that measure;
- cites §1.2 for the Λ-halves of filed (c) and (e), the general x following by scaling;
- keeps as its own only what §1.2 lacks: the tail formula and absolute continuity of filed (d), the decomposition (b), everything about ν_t, D, δ_t and ∂_t, and the density clause of G3.

PressureLawsAndTaggedPacketsPartIV cites "ArithmeticTensorProductFormulaPartII §1 (Λ on every Euclidean space)". The design records that this citation is served by §1.2 there together with §1 here.

**D3. Hinge uniqueness is Part I's.** The filing asks for an addition to InfinitelyDivisibleLawsAndTriangularArrays §3.2. Part I owns that statement as 11.5(6), because its own route of 11.7(5) needs it and Part I comes first. Part II cites 11.5(6) and files no addition of its own; otherwise supply would run in a cycle.

Part I's package review (REV-PKG round 2, F01) asks Part I to move 11.5(6), and 7.4(m), into additions to InfinitelyDivisibleLawsAndTriangularArrays (proposed §3.8) and ArithmeticTensorPrices (proposed among §§8.6–8.7). If Part I's repair does so, Part II cites the new ids instead. Either way the statement is supplied from outside Part II.

**D4. The CN clause for classes is Part II's own clause.** The filing asks for an addition to ArithmeticTensorPricesPartII §6.2: route step 2 there, read as a statement. ArithmeticTensorPricesPartII is an open new roadmap (#6991), not on main, so it cannot receive a supplier addition. This is the exception that Part I's package review applies to SpectralPointsOfPlacedTensors.

So the clause becomes §4(f): every member d of a class 𝒞 as in ArithmeticTensorPricesPartII §6.2 satisfies the CN inequality of CATZeroSpaces §1.1 whenever o is at fraction t between x and y. The section names §6.2, route step 2, as its natural home. Parts V and VI cite this clause as "Part II §4 (the CN clause in its Needs)".

**D5. Renumbered supplier ids.** PlanarPricesInPositiveCharacteristic at its head (#7654) has no §4(a), (b). The map is:

| Filed citation | Section at #7654 | Content |
| --- | --- | --- |
| §4(a)(iii) | §1.4 | dual-test prices as local prices |
| §4(b) | §5.1 | joint convexity |
| §4(b)(ii) | §5.2 | the shared-bit price on convex sets |

The ids filed for ArithmeticTensorPrices, ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, LargeDeviations, CATZeroSpaces, ArithmeticInterpolationDeterminants and StandardDistributions exist as filed. The design reruns `roadmaps overlaps` and `resolve` before citing.

**D6. The two StandardDistributions additions stay as filed.** StandardDistributions is an active roadmap on main, so the design plans both as supplier additions (`gaps` entries with full units), not as sections of its own:
- the Gaussian scale mixture M_E(ρ) for an s-finite mixing measure ρ carried by (0, ∞), with linearity, countable additivity, dilations, absolute continuity and the tail formula for positively homogeneous f, at the end of Layer 11 (proposed §11.6, after §11.5);
- the Laplace law as the Gaussian variance mixture b·√(2V)·Z, with its corollary for ⟨x, b·√(2V)·G⟩ on E, at the end of Layer 3 (proposed §3.11, after §3.10).

No board package plans other additions to StandardDistributions; the reserved-id check is the design's. Part I's package review insists on this placement for general statements whose home is an active roadmap on main. Tau Ceti has the Laplace law as a difference of exponentials (Probability/Distributions/Sums.lean) but not as a Gaussian variance mixture. The mixture of StandardDistributions §11.1 has a probability as mixing law.

**D7. Relate, do not duplicate.** Part I's ownership sentence requires Part II to relate its forms to Part I's general objects:
- Sector prices (§5) are a supremum over flat trials. Part I's scored prices (3.3, rules in Layer 4) are a supremum over boxes of views at constant total score.
- Devices, taps, rows and masks (§6) are the sector-price calculus on any set of sites. They parallel Part I's features, test profiles, taps and masks (Layers 10–11).
- §7(d) on Site at T = 1, through §2(a), is the integral ∫ gain dB_0 of Part I 11.7(5).

The README gives these comparisons as remarks. It states a relation as a clause only where it writes a route. The library's comparison (BSD/RADCOM/C02/Flight/Landing.lean) is read as context, not used.

**D8. Layouts of infinite sets.** §5 takes layouts of a set X "finite or not", and taps have the word set ℕ. Part I 2.2(b) defines layouts of finite sets only. Part I 3.1(a) defines views of any set with finite support, but without gluing. The design defines a layout of any set as a view of finite support that separates and glues, which reduces to Part I 2.2(b) for finite X. It checks this against Transcendence/Tensor/Layout.lean (Layout).

**D9. Keep the filed numbering.** Keep §1–§9 and the filed letters. Added clauses take new letters after the filed ones: G3 as §1(g), D4 as §4(f), G2 as §9(c).

## Final targets

Conventions as filed and as in Part I:
- natural logarithms; prices in nats;
- soft_w as in Part I's Conventions;
- values in ℝ ∪ {−∞}, with P° the real value;
- E a finite-dimensional real inner product space, γ_E its standard Gaussian;
- Site = ℝ × ℝ²;
- types in the lowest universe.

Library locators are paths under lean/OAI/NumberTheory at commit 25d68c0 with declaration names. Status words are those of the filing:
- T1: complete route from Mathlib, Tau Ceti, cited roadmaps and earlier sections;
- T2: exact statement with the library's route named step by step, with a "Route detail" line on what was read.

**§1 The measures ν_t and Λ (T1).**
- *Definitions.*
  - M_E(ρ) is the Gaussian scale mixture of an s-finite Borel measure ρ on (0, ∞) (D6).
  - R(u) = √(−2 ln u) on (0, 1].
  - ρ_t = max(2/t, 0)·Σ_(n≥1) law(t·R/n), and ρ_∞ is the image of Lebesgue measure under r ↦ √(2π)/r.
  - ν_t = M_E(ρ_t), and Λ = M_E(ρ_∞), which is PressureLawsAndTaggedPackets §1.2's Λ_E (D2).
  - Θ(x) = Σ_(n≥1) e^(−πn²x²), D(x) = 1/x − 2Θ(x), δ_t is the dilation by t√(2π) of the law with tail D, and ∂_t = (1/t)·M_E(δ_t).
- *Statements (a)–(f), as filed:*
  - (a) the functional equation D(x) = 1 − (2/x)·Θ(1/x); D is continuous and antitone, 0 ≤ D ≤ 1, with limits 1 at 0⁺ and 0 at ∞, and 1 − D(x) ≤ e^(−1/x) for x ≤ 1/2;
  - (b) Λ = ν_t + ∂_t for t > 0, ∂_t finite of mass ≤ 1/t, the small-ball bound on δ_t, and ν_t ≤ Λ for every t;
  - (c) the dilation laws;
  - (d) Λ{‖x‖ > s} = (√(2π)/s)·∫ ‖g‖ dγ_E; σ-finiteness, no mass at 0, absolute continuity;
  - (e) ν_t{⟨x, ·⟩ > a} = q/(t(1 − q)) with q = e^(−a/(t‖x‖)), and Λ{⟨x, ·⟩ > a} = ‖x‖/a;
  - (f) the hinge formula: ∫ (⟨x, z⟩ − a)⁺ dν_t(z) = −‖x‖·ln(1 − e^(−a/(t‖x‖))), and 0 at x = 0.
- *Added clause (g), G3:* for dim E = n ≥ 1, Λ has the Lebesgue density Γ((n + 1)/2)·π^(−(n−1)/2)·‖x‖^(−(n+1)). This is 1/(π‖x‖⁴) on Site, as in §2(c).
- *Locators:* OAI26RHE Definition 3.57 (p. 178), compared; OAI26lib RankCircuits/Momentum:
  - Defs.lean (ν, Λ, blend, radialLaw);
  - Theta.lean (D_dual, D_anti);
  - Defect.lean (defectLaw, defect, Λ_eq, defect_univ_le, ν_le_Λ, map_ν);
  - Homogeneous.lean (map_Λ, Λ_tail);
  - Absolute.lean;
  - Laplace.lean;
  - Tails.lean (ν_halfspace, Λ_halfspace, integral_hinge_ν).

**§2 The Bose measure of Part I in this family (T1).**
- *Statements, on Site:*
  - (a) ν_1 = B_0;
  - (b) ν_t = F_(0,1/t), with density t^(−4)·β(‖x‖/t);
  - (c) Λ = F_(0,0), with density 1/(π‖x‖⁴);
  - (d) B_q + ν_(1/q) = ν_1 for integers q ≥ 1, and F_(q,s) + ν_(1/(qs)) = ν_(1/s) for s > 0;
  - (e) ν_t and Λ on any three-dimensional E are the images of those on Site under a linear isometry.
- *Route.* No single library statement says this; it is derived here. The route compares §1(f) with Part I 9.5(f), (g), checks integrability in a, and applies Part I 11.5(6) (D3). Then it uses §1(b)–(d) and Part I 9.3(a)–(d).
- *Locators:* OAI26lib RankCircuits/Momentum/Tails.lean (integral_hinge_ν), HeckeWeil/Prism/KernelAPI.lean (bose_hinge, partition_full), RankCircuits/Bose/Hinge.lean, HeckeWeil/Prism/Root/Unique.lean, HeckeWeil/Prism/Pupil/Kernel.lean.

**§3 Prices on a set of sites; crude prices; folding and direct sums.**
- *Definitions:*
  - (a) layouts on S (D8), the transport f_*, labels Δ_s(X), wires, pure kernels and block families;
  - (b) prices, which are Part I 2.3(c) at (v, off, 1) (D1), and the pair distance d(a, b) = W({a, b});
  - (c) crude prices of charge k with a flag at any absolute value: laws (1), (2), (3′), (4′), (5′), with width w_P(s) = P°(Δ_s(2))/ln 2.
- *Statements, for P crude and L supported in a nonempty finite s:*
  - (i) the logarithmic sum bound P(Σ_(i≤m) T_i) ≤ b + c·ln m (T1);
  - (ii) w_P ≥ 0, P(Δ_s(X)) = w_P(s)·ln|X|, and w_P({a}) = 0 with the flag on (T2);
  - (iii) folding: P(Σ T_i) ≤ soft_(w_P(s))(P(T_i)) (T2);
  - (iv) equality in (iii) for block families on s (T2);
  - (v) the passage between crude prices with the flag on and prices for v′ = v^k (T2);
  - (vi) ln 2 times a dual-test price is a price for the trivial absolute value at width w_p (T1, from PlanarPricesInPositiveCharacteristic §1.4 and Part I 2.4(d)).
- (iii) and (iv) at every absolute value, charge and flag are stated nowhere in the tree. Its cases at the trivial absolute value are SpectralPointsOfPlacedTensors §§4.2 and 4.4, ArithmeticTensorPricesPartII §9.0 and PlanarPricesInPositiveCharacteristic §1.4.
- *Locators:*
  - OAI26RHE §3.2.1.2, the paragraph on the direct sum rule (p. 127), compared;
  - OAI26lib RankCircuits/QPrice: Defs.lean (ColumnBound, QPrice, width, dist), Crude.lean (crude), Width.lean, Bounds.lean, Block.lean, Direct.lean (fold, direct), Nonarch.lean (toPrice, ofPrice, ofPrice_width);
  - OAI26lib ExtendedRiemannHypothesis/Price/Defs.lean (soft, IsBlock, FlexPrice, Price) and Transcendence/Tensor/Layout.lean.

**§4 The geometry of a price (T2).**
- *Setting:* for every K, nonarchimedean v, S, W and price P.
- *Statements:*
  - (a) d is a pseudometric with P(wire_ab(X)) = d(a, b)·ln|X|; pull-backs P∘f are prices at W∘f; rP is a price at rW for v^r; extensions preserve W and d;
  - (b) Busemann convexity and the crossing inequality of ArithmeticTensorPricesPartII §6.1 for d;
  - (c) the CN inequality at every fraction;
  - (d) insertion of points at prescribed fractions, for any index set I;
  - (e) limits of prices along an ultrafilter under bounded distances;
  - (f), D4: the CN clause for every class as in ArithmeticTensorPricesPartII §6.2, as an own T1 clause.
- (b)–(d) are one proposition of the library proved by its own term, so §§6(j), 7, 8 and 9 carry no hypothesis.
- The API of ArithmeticTensorPricesPartII §6.1 is for functions monotone under every restriction, so it does not apply to prices at nontrivial v. The route goes through crude prices (§3(v), k = 1).
- *Locators:*
  - OAI26RHE §3.3.3 (p. 158), compared;
  - OAI26lib RankCircuits/PriceGeometry: Interface.lean (Geometry), Assembly.lean (geometry), Basic.lean (d, pull, Extends, scalePow), Insert.lean (insert_many), Compact.lean (compact), Cut.lean, Crossing.lean, Landscape.lean;
  - OAI26lib Transcendence/Tensor/WireGeometry: Defs.lean (Between, WireLaws), Comparison.lean (Family.cat).

**§5 Sector prices (T2).**
- *Definitions:* same histograms, scores, trials, flat trials, and the sector price P^sec(L, w, T) ∈ [−∞, ∞] as the supremum over flat trials.
- *Statements (a)–(h), as filed:*
  - (a) basic values;
  - (b) local maps;
  - (c) multipliers and contractions;
  - (d) monotonicity in the score and degeneration;
  - (e) additivity under ⊗ and powers;
  - (f) sums, with soft_(W(s)) bounds;
  - (g) wires, including the series value D·(−ln(1 − e^(−c/D))) for X = ℕ, w(n) = −cn;
  - (h) placement and convex combinations.
- *Locators:* OAI26RHE Definition 3.54 (p. 176), compared; OAI26lib RankCircuits/ScoreSector (Defs.lean: SameHist, IsScore, Trial, Flat, payoff, sector; Basic, Mono, Slice, Refine, Product, Sum, Wire, Move).

**§6 Devices (T2; definitions for (a)–(c) and the thermal values).**
- *Definitions:*
  - pairs and books;
  - devices with values in a commutative K-algebra: pure, tap, products, shifts, images, bundle, row, the model device and masks;
  - price, readers, bills, ≤ and ≡, stocks and scalars;
  - model(r, F), defined as the sector price of an explicit tensor on ℕ^m × ℕ;
  - hc(D, c) = D·(−ln(1 − e^(−c/D))), and good sets.
- *Statements (a)–(j), as filed:*
  - (a)–(e) preorder, products, stocks, tap and bundle rules, rows and the Taylor shift;
  - (f) model rules, with the one-wire value hc and the bound by Σ hc;
  - (g) increments;
  - (h) masks;
  - (i) convexity of the model along fractions;
  - (j) the same up to Σ hc(δ_i, ·) without the fraction condition, through §4(c), (d).
- *Thermal values:* thermal_P(σ, t, r, F).
- *Locators:* OAI26RHE Definitions 3.55–3.56 (p. 177) and the paragraph on a universal bound on the increment (p. 178), compared; OAI26lib RankCircuits/Chip/Book.lean (Pair, Fits, profile, Book) and RankCircuits/Bose (Device, Stock, Unit, Atom, Tap, Bundle, Row, Model, Mask, Basic: model_wire, model_increment, hingeCost; Motion; Flat: billPair, thermal, Good).

**§7 The one-row formula (T2).**
- *Definitions:* gain_(r,F); airs (an ultrafilter with maps σ_i, absolute values, widths and prices whose pair distances converge to a given pseudometric); heats (temperatures t_i → T > 0); U_r(F) as the limit of thermal values.
- *Statements:*
  - (a) convergence and the model rules for U;
  - (b) extrusion;
  - (c) gain_(r,F) is ν_T-integrable and U_r(F) = ∫ gain_(r,F) dν_T;
  - (d) the formula for airs, for one price with Euclidean pair distances on σ(E), and, for S = E with d the Euclidean distance, model(r, F) = ∫ gain_(r,F) dν_1.
- *Generality, G1:* state (a) on every pseudometric space and (b) on every real normed space, as the library does; (c) and (d) on finite-dimensional E.
- *Locators:* OAI26RHE paragraphs 'One row and one tap' (p. 179) and 'A general profile on one row' (p. 180) with Definitions 3.58–3.59, compared; OAI26lib RankCircuits/Bose (Flat: Air, Heat, U; Profile; Extrusion; FlatMix; Linearize; Represent; Formula: Heat.formula, Air.formula, thermal_formula, model_formula).

**§8 Doubling (T2).**
- *Definition:* f doubles with width w and constant c if |f(2t) − f(t) − w·ln 2| ≤ c/t for all t > 0.
- *Statement:* take r and F good for r on a set Y, a lower bound b of the scores, and c = max(Σ_F (score p − b), Σ_F (score r − score p))/2. Then for every S, K, W, nonarchimedean v, price P and σ : Y → S, t ↦ thermal_P(σ, t, r, F) doubles with width W(σ(sites of F ∪ {r})) and constant c.
- *Locators:* OAI26RHE (4.83) (p. 384), compared; OAI26lib RankCircuits/Bose (Doubling: Doubles, Doubling; Digit: thin, thick, thick_le, thin_le, thick_eq; Jet: reconstruction; JetMove; Assembly: doubling).

**§9 The width of a price on a Euclidean flat (T1 from §§1, 7, 8).**
- *Statements, for s ⊂ E nonempty and finite, with w(s) = W(s) by Part I 1.3(a):*
  - (a) W_i(σ_i(s)) → w(s) along u for every air on E;
  - (b) W(σ(s)) = w(s) for every price P at any nonarchimedean v and every σ : E → S with d(σ(x), σ(y)) = ‖x − y‖.
- *Added clause (c), G2:* (a) and (b) hold on every real inner product space E, with W(s) the first intrinsic volume. Restrict σ, or the air, to the span of s, and use Part I 1.2(c).
- *Locators:* OAI26RHE §3.2.1.2, the paragraph on the width on a Euclidean flat (p. 130), compared; OAI26lib RankCircuits/GWidth.lean (gwidth) and RankCircuits/Bose (Echo; Width: ridge_tail, integral_cap, Air.width_of_doubling; Assembly: Air.width_limit, width_formula, read at their statements).

**Planned supplier additions (D6), each with a full unit:**
- StandardDistributions §11.6 (proposed): Gaussian scale mixtures with an s-finite mixing measure;
- StandardDistributions §3.11 (proposed): the Laplace law as a Gaussian variance mixture.

**Generality (step 3 of the brief).** The filed statements are already at the generality of the library: every field, every nonarchimedean absolute value (any absolute value in §3), every set of sites, every width. Three clauses go beyond the filing, and the filed forms stay targets as filed:
- G1, §7 on pseudometric and normed spaces;
- G2, §9 on every real inner product space;
- G3, the density of Λ in every dimension, which PressureLawsAndTaggedPacketsPartIV uses in its §10(c) (a density c/|p|^(d+2) on its momentum space).

**Comparison the design must record (§9).** SpectralPointsOfPlacedTensors §8.3 characterises W by five laws, and PlanarPricesInPositiveCharacteristic §5.2 applies it to price systems with Euclidean distances. Two of those laws, intersecting submodularity and the triangle bound, are not established for prices at a nontrivial absolute value; ArithmeticTensorPricesPartII §1.1 gives only joint convexity. So §9(b) at nontrivial v is not a corollary of that route, and the route through §§7–8 is needed.

**Suggested.lean.** The headline theorems with sorry:
- §1(b) Λ = ν_t + ∂_t and ν_t ≤ Λ;
- §1(f);
- §2(a);
- §3(iii) and (iv) for crude prices;
- §4(c);
- §7(d) for one price;
- §8;
- §9(b).

It restates, token for token, the Part I definitions it uses (`IsLayout`, `prodData`, `atomData`, `IsLocalMatrix`, `IsBlockFamily`, `soft`, `PriceFn`, `IsPrice`, `boseMeasure` and the Bose density). It defines ν_t, Λ, the crude price structure, the sector price and model(r, F) directly as a sector price, which avoids the device calculus in the Lean file. Airs and thermal values use Mathlib `Ultrafilter` and `limUnder`.

## Suppliers

All are earlier in the merge order or on main. Insert this roadmap after PlanarPricesInPositiveCharacteristic, its last supplier in the merge order (position 520).

- **ArithmeticTensorProductFormula** (base; board package, merge order 518): 1.1, 1.2(c), 1.3(a), 2.2(b), 2.3(c), 2.4(d), 3.1(a), 7.4(m), 9.1, 9.3(a)–(d), 9.5(f), (g), 11.5(6); 11.7(5) for comparison. If Part I's repair of F01 moves 7.4(m) and 11.5(6) to supplier additions, cite those ids (D3).
- **PressureLawsAndTaggedPackets** (#7656, merge order 61): §1.2, Λ_E and its elementary API (D2).
- **ArithmeticTensorPrices** (main): §8.1 soft maxima; §8.2 block families; §§8.3–8.4 flexible and local prices; §9.2 sums, labels, wires, moving legs and the consequences for W.
- **ArithmeticTensorPricesPartII** (#6991, merge order 517):
  - §1.1 joint convexity in the placement (for §6(i));
  - §6.1 the wire laws (for §4(b));
  - §6.2 classes of pseudometrics, the home of the CN clause §4(f) (D4);
  - §8.4 dual-test prices and their insertion and compactness (for §3(vi) and §4(d), (e));
  - §9.0 for comparison.
- **SpectralPointsOfPlacedTensors** (#6836, merge order 515): §§4.2 and 4.4 (sum constants; a case of §3(iii), (iv)), §8.1 (W) and §8.3 (five laws; comparison in §9).
- **PlanarPricesInPositiveCharacteristic** (#7654, merge order 520): §1.4 (§3(vi)); §§5.1 and 5.2 (comparison in §9) (D5).
- **StandardDistributions** (main): §3.1 (Laplace) and §11.1 (scale mixtures), with the two planned additions (D6).
- **LargeDeviations** (main): §6.1, the method of types (§3(iii), (iv); §5(c), (g)).
- **CATZeroSpaces** (main): §1.1, the CN inequality (§4(c), (f)).
- **ArithmeticInterpolationDeterminants** (main): §§1.1 and 1.3, Hermite interpolation and the confluent Vandermonde determinant over every commutative ring (§8).
- **ThetaSeries** (main): Layer 1, as a cross-reference only.
- **InfinitelyDivisibleLawsAndTriangularArrays** (main): §3.2, context for D3.
- **Mathlib:** `ProbabilityTheory.stdGaussian`, `Real.tsum_exp_neg_mul_int_sq` (the functional equation of §1(a)), `MeasureTheory.Measure.ext_of_charFun`, `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul`, `riesz_extension`, `RealRMK.rieszMeasure`, `geometric_hahn_banach_compact_closed`, `Ultrafilter`, `limUnder`, `EReal`, `Polynomial` with its Taylor shift. All of these were found at the pin.

## Consumers

Filed board targets cite this roadmap by section number:
- **ArithmeticTensorProductFormulaPartIII** (#40701): §§3–4.
- **ArithmeticTensorProductFormulaPartV** (#40863): the CN clause of §4, extended there to classes on sets of any size.
- **ArithmeticTensorProductFormulaPartVI** (#40867): §4, the CN clause.
- **ArithmeticTensorProductFormulaPartX** (#40876): §3(a)–(c), (v), (vi); §4(a)–(e); §6(g); §8; §9.
- Parts IV and VII–IX use it through these parts.
- **PressureLawsAndTaggedPacketsPartII** (#40893): §1, §3 (crude prices of charge k with a flag, and their width and distance), §4(b)–(d), §5, §6 (pairs, books, devices, ledgers), §7 and §9(a).
- **PressureLawsAndTaggedPacketsPartIV** (#40900): §1, Λ and its density (G3).
- Possible later consumers: roadmaps on Lévy-type measures or Gaussian mixtures (the StandardDistributions additions), and continuations of ArithmeticTensorPrices at nontrivial absolute values (§§3–4).

## Sources

| Key | Work | Locators | Licence class |
| --- | --- | --- | --- |
| OAI26RHE | OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed; repository openai/math at commit 25d68c0, file paper.pdf | §3.2.1.2, paragraphs on the direct sum rule (p. 127) and on the width on a Euclidean flat (p. 130); §3.3.3 (p. 158); §§3.4.3–3.4.4 (pp. 176–180) with Definitions 3.54 (p. 176), 3.55–3.56 (p. 177), 3.57 (p. 178), 3.58 (p. 179) and 3.59 (p. 180) and the paragraphs on p. 178, p. 179 and p. 180; equation (4.83) (p. 384) | author-page, Apache-2.0 |
| OAI26lib | OpenAI, the formal library in the same repository, folder lean/OAI/NumberTheory, at commit 25d68c0; machine-written, unrefereed, read as text and not built | the files and declarations named under Final targets | author-page, Apache-2.0 |

- OAI26RHE: printed page numbers equal page positions, checked at pp. 127, 178 and 384. The filing's build/main.tex line numbers are not used.
- OAI26lib: RankCircuits/Bose/Assembly.lean (the fetched file), Momentum/Tails.lean, QPrice/Defs.lean and PriceGeometry/Interface.lean were read and match the filed locators.
- Both are recorded in `packages/ArithmeticTensorProductFormulaPartII/sources.toml` under the keys Part I uses for the same files.
- No book or paper beyond these is cited.
- Every text was read legally. No reference request was needed.

## Risks

- **Part I is not settled.** Its package is in review (REV-PKG round 2, needs changes, F01 on supplier additions). Ids that Part II cites (7.4(m), 11.5(6)) may move to additions of ArithmeticTensorPrices and InfinitelyDivisibleLawsAndTriangularArrays. The design must cite Part I at the head of its package branch, and follow any move (D3).
- **Double ownership of Λ.** If the design defines Λ again instead of citing PressureLawsAndTaggedPackets §1.2, two owners exist (D2).
- **Staging of the StandardDistributions additions.** A design repair cannot write the additions files. At the package stage, the section check does not apply additions, so a citation of a new id on a *Needs:* line is reported as unresolved. Cite each new id on *Needs:* lines by the layer it ends, as other packages on the board do, and keep the exact ids elsewhere. Never withdraw the filed additions (D6).
- **Unrefereed, unbuilt source.** The manuscript and its library are machine-written and not refereed, and the library was not built. The T2 sections take the library's routes as guides, and each T2 statement is this roadmap's target. Part I's review raised a scope question for the maintainers about general analytic headlines beyond the library's forms. G1–G3 are of that kind, though each has a short complete route.
- **Size of the T2 sections.** §4(b) at nontrivial v reproves the wire laws for crude prices through cuts, crossing factorisations with integer entries and two-leg landscapes. §5–§7 carry long library developments. The design must name each route step and what it takes, and say in a "Route detail" line which proofs were read.
- **Lean acceptance file.** Sector prices (a supremum over flat trials in [−∞, ∞]), airs and thermal values are definable from Mathlib (`WithBot ℝ`, `EReal`, `Ultrafilter`, `limUnder`). Nothing far above the library is missing. The file is long, and must avoid sorry'd data.
- **Infinite layouts.** D8 needs a definition that Part I does not give. A mismatch with the library's Layout type would change §5–§6.
