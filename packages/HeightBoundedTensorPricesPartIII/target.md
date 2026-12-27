Verdict: part-ii
Name: HeightBoundedTensorPricesPartIII
Base: HeightBoundedTensorPrices
Owner: none

## Scope

HeightBoundedTensorPrices, Part III: growth by a tripod. Tests of placed tensors by permutations of copies before folding, certificates and the rate, the lower bound for the target, the rate as an almanac, additive limits of increments along an ultrafilter, the layered price on the pages, and readiness of the product with a tripod.

This is the third part of the family that HeightBoundedTensorPrices opens (board design DESIGN-HeightBoundedTensorPrices, #47898, from target #46176; its triage is `packages/HeightBoundedTensorPrices/target.md`). Part I states two propositions without asserting them: the almanac statement (its 3.5(d)) and the step (S2) of its 2.3(g). Part I's brief assigns both proofs to this part. This part proves them. It starts where Part I's Layer 3 stops, and it takes the capacity of a tile from Part II (HeightBoundedTensorPricesPartII, target #46286). It is not the route of the ArithmeticTensorProductFormula family: that family's Part X 4.4(b) says that the collection's height condition on splittings is another notion, which it does not plan.

**Numbering (binding).** Keep the filed section numbers as minor ids and every clause letter, as the briefs of Parts I and II do. The layers are named by their mathematics:
- Layer 1, tests by permutations of copies (filed §§1–3): 1.1 tests, certificates and the rate; 1.2 the lower bound for the target; 1.3 refinement of a test along splittings.
- Layer 2, certificates, the rate and the almanac (filed §§4–5): 2.4 moving the sites of a test, and the laws of certificates and of the rate; 2.5 arithmetic bounds for the rate and the almanac statement.
- Layer 3, windows, layered prices and the tripod (filed §§6–8): 3.6 additive limits of increments; 3.7 the layered price on the pages; 3.8 the product with a tripod.

The Conventions must say that "§n(x)" is clause (x) of the section with minor id n. Headings must be `### k.n`. The design may regroup the layers, but it must keep minor id = filed § number, because Part IV (target #46404) cites "Part III §8(c)" (= 3.8(c)). Cite the siblings at their briefs' ids:
- Part I: §2(a) = 1.2(a); §3(x) = 2.3(x); §4(x) = 2.4(x); §5(x) = 3.5(x).
- Part II: §2(d) = 1.2(d); §5(ME) = 3.5(ME); §6(f) = 3.6(f).

New clauses (the general statements below) take letters not used in their section: 1.2(e), 2.5(e), 3.8(d), 3.8(e).

**This part owns:**
- *1.1:* folding data, tests, the permuted tensor and its value ω_t, certificates Cert(x, b) and rate(x) (definitions (a)–(d)). The laws for one test: monotonicity (i), nonnegativity (ii), subadditivity on products (iii), nonvanishing (iv), the one-page product formula (v) and the wire formula (vi).
- *1.2:* differences of matrices as restrictions of a power of a line (a), routing (b), the bound by the bill for cube tensors (c), and the lower bound 12·log 2 for the target (d).
- *1.3:* refinement of a test along splittings of its tensors, with the bound on tills.
- *2.4:* sending (a1)–(a3), the laws of certificates (b1)–(b8), and the laws of the rate (c), including (contact) through 1.2(d).
- *2.5:* shelves, baskets and approval; transfer (a), from approval to the rate (b), approval from an offer (c), and the almanac statement (d).
- *3.6:* additive limits of increments for a subadditive f on any commutative monoid (a), and windows of an almanac (b).
- *3.7:* layered prices: squaring an offer (a), Balance in a context (b), the laws of a window (c), the cold price Q_p of a window (d), and a layered price from every almanac over a number field (e).
- *3.8:* the distances of a layered price (a), the product distance, homogeneity and the height condition on S ×₂ (tripod) (b), and growth by a tripod (c).

**It does not own:**
- *Part I* (cite, do not re-plan):
  - cone maps, charts, postage, splittings, offers, teams, Balance, the height condition, exact cold prices and readiness (2.3(a)–(d));
  - the calculus of charts and balance (2.3(h));
  - the radius bound, joint convexity, parallels and radial laws (2.4(b), (c), (c3), (c5));
  - the classes Pl_K(S), pages, slots, the target, almanacs and tills (3.5(a)–(c), (e));
  - the statements 2.3(g) and 3.5(d). These stay Part I's, as filed. This part proves them and does not restate them as its own definitions.
- *Part II:* cube tensors and the layout Λ(o, g; C, D) (1.2(d)), and the capacity of a tile (3.6(f), resting on 3.5(ME)). Part II's bill(Q; a, b) is another function than the bill of 1.2 here.
- *Part IV:* (S3)–(S5).
- *The unfiled last part:* the board and table statements of Part I 1.2(g).
- *Supplier objects:*
  - layouts, wires, pure kernels, crude prices, folding, the dictionary with prices and the value of a wire: ArithmeticTensorProductFormulaPartII 3.1–3.5, 4.1;
  - stars and their lines: ArithmeticTensorProductFormulaPartX 3.1;
  - sums, labels, wires and moving legs for local prices: ArithmeticTensorPrices 9.1–9.2;
  - labels, contraction, moving a leg and multiplexing of placed tensors: SpectralPointsOfPlacedTensors 1.2, 1.4, 1.5;
  - the count of types: LargeDeviations 6.1.

## Final targets

Statuses follow the filing. T1: the route is complete from Mathlib, the cited sections and earlier sections. T2: the statement is exact and the route is an outline of the library's steps. "T1 given X" names the T2 sections on the route.

OAI26lib locators are paths under lean/OAI/NumberTheory, with TPM = BSD/RADCOM/C02/TPM, and declaration names. M3 = OAI26RHE, cited by printed number and page. "S ×₂ F ready over K for every finite-dimensional real inner product space F" is abbreviated **(R)**. The filing calls this "S rich over K"; see Risks for the word.

1. **The almanac statement (filed §5(d), 2.5(d); proves Part I 3.5(d); T1 given 2.5(b), (c) and 2.4(c)).**
   - Statement: let K be a number field and S a metric space with a point 0 and a scaling by reals that has charts (Part I 2.3(a)) and satisfies (R). Then the rate of 1.1(d) is an almanac for (S, K) (Part I 3.5(c)). In particular an almanac exists, which is Part I 3.5(d).
   - Of the hypotheses, charts serve (dbl) alone, and the number field serves (contact) alone, through characteristic 0 (filed Check of §5). See G1.
   - Locators:
     - OAI26lib TPM/Foundation.lean (foundation) and TPM/Almanac.lean (Almanac, Rich, AlmanacThm);
     - the closed term `Join.TPM.AlmanacThm` in BSD/RADCOM/Join/Part03.lean, built from `Join.TPM.Bonus` and `Join.TPM.Tile.Capacity`;
     - M3 Section 3.3.7 with (3.23) (pp. 169–172), compared.
2. **Growth by a tripod (filed §8(c), 3.8(c); proves (S2) of Part I 2.3(g); T1 given 2.5(d) and 3.7(e)).**
   - Statement: let K be a number field and S a metric space with 0 and scaling that has charts and satisfies (R). Then S ×₂ T is ready over K (Part I 2.3(d)), where T is the tripod (ArithmeticTensorProductFormulaPartX 3.1(a)).
   - Part I states (S2) for totally complex K. The library's `Grow` asks for totally complex K, but its proof `grow` does not use that instance (checked). So the filed statement, for every number field, is the general one.
   - Locators:
     - OAI26lib TPM/Grow.lean (grow, with place, roster, twos, hom), TPM/Spine.lean (Grow), and the closed term `Join.TPM.Grow` in Join/Part03.lean;
     - M3 Theorem 3.43 (p. 156), with its proof in Sections 3.3.6–3.3.7, compared.
3. **The lower bound for the target (filed §2(d), 1.2(d); T1, by citation of Part II 3.6(f)).**
   - Statement: let K have characteristic 0 and let S satisfy (R); charts are not needed. Let b, c be reals, of any sign, such that ω_t(d ↦ target^(l_d)) ≤ copies(l)·b + c·fee(l) for all folding data for (S, K), all tests t and all l : D_t → ℕ. Then 12·log 2 ≤ b.
   - Hence Cert(target, b) gives b ≥ 12·log 2. This is (contact) for the rate (2.4(c)).
   - The route on the way:
     - (a) is the difference lemma for a power of a line;
     - (b) is routing by masks and flips;
     - (c) bounds 12·H(Λ, T_v) by bill(b, c; #J, d, log #C), via the types of words.
   - The library's `Bonus` assumes a number field and charts, but its proof `bonus` (TPM/Roll.lean) uses neither: it uses only (R) and `Tile.Capacity` (checked).
   - Locators:
     - OAI26lib TPM/Shear.lean (delta_res, Mask, flip, shear_delta, pack_res, play_pack, tray, route);
     - TPM/Fees.lean (fee bounds, Parent.flat, Rich.parent);
     - TPM/Roll.lean (split_bound, hist_size, slice_bound, bound, bill_limit, coarse, bonus) and TPM/Bench.lean (Bonus);
     - M3 Section 3.3.6, (3.21) (p. 167) and Example 3.49 (p. 168), compared as filed.
4. **Additive limits of increments (filed §6(a), 3.6(a); T1).**
   - Statement: let M be a commutative monoid, in any universe, and f : M → ℝ with f(xy) ≤ f(x) + f(y), f(y) ≤ f(xy) and f(x²) = 2·f(x) for all x, y. Put inc_c(y) = f(cy) − f(c). Then for every x ∈ M there are an ultrafilter u on M and p : M → ℝ such that:
     - p(yz) = p(y) + p(z) for all y, z;
     - inc_c(y) → p(y) along u for every y;
     - p(x) = f(x) and 0 ≤ p ≤ f.
   - Windows (3.6(b)): for an almanac over any field and every class x ≠ 0, some window has p(x) = rate(x).
   - Locators:
     - OAI26lib TPM/Extract.lean (Thick, Rate, power, inc, contact, D, nn, path_sum, thicken, go, Window, Almanac.window); TPM/IceLimits.lean (ultrafilter_directed);
     - M3, the paragraph on passing from subadditivity to additivity in Section 3.3.7 (p. 169), compared.
   - It is not ArithmeticTensorProductFormulaPartIII 8.1 (dominated multiplicative homomorphisms; existence only). The filed Check derives from 8.1 an additive p with 0 ≤ p ≤ f and p(x) = f(x). 3.6(a) adds that p is a limit of increments along one ultrafilter, and 3.7(d) uses that.
5. **A layered price from an almanac (filed §7(e), 3.7(e); T1).**
   - Statement: if K is a number field, every almanac for (S, K) gives a layered price for (S, K). A layered price is a cold price on Pg(S) with (lists), (flat), (stitch), (tips) and (dbl). It is Q_p for a window with p(target) = rate(target).
   - (b) and (d) are where a number field is used: clearing denominators, and the nonempty archimedean team of Part I 2.3(h.6).
   - Locators: OAI26lib TPM/Sand.lean (Sand, denom, amplify, strong, context, Window.nn, bal, two, ice, link, Almanac.sand); M3 Section 3.3.7, compared.
6. **The distances and homogeneity of a layered price on S ×₂ T (filed §8(a), (b); T1).**
   - On distinct rays, d((i, x, a), (j, x, b)) = a + b for a, b ≥ 0 when S has charts. The pull-back Q∘place has the distance of S ×₂ T (exponent 2) and is homogeneous. Q∘place satisfies the height condition with r = dist(0, ·), with or without charts.
   - Locators: OAI26lib TPM/Grow.lean (across, contact, dbl_dist, tips_pow, opposite, place, fiber, square); TPM/Ice.lean (parallel_dist, radial_mono, hom_of_nat); EllipticRank/Star/Hub.lean (Hub, isometry_line, pair_line, Tripod).

7. **Generality G1: every field over which the capacity of a tile holds (new clauses 1.2(e), 2.5(e); T1 given Part II 3.6(f) over K, and as items 1 and 3).**
   - Statement: call a field K *capacious* if the conclusion of Part II 3.6(f) holds over K: for every m ≥ 1, every set Y, every cold price P on Y over K and every flat E_m → Y for P. Then for every capacious K the following hold:
     - (i) the conclusion of 1.2(d), for every S with (R);
     - (ii) (contact) of 2.4(c);
     - (iii) for every S with charts and (R), rate is an almanac for (S, K).
   - Every field of characteristic 0 is capacious, by Part II 3.6(f) as filed. So (iii) extends the almanac statement from number fields to all fields of characteristic 0. If Part II's design asserts that brief's G1 (the capacity of a tile over every field), every field is capacious.
   - Route: the filed routes.
     - 1.2(d) uses characteristic 0 only through Part II 3.6(f), applied to the exact cold price on S ×₂ E_m with the flat x ↦ (0, x).
     - (weak) comes from 2.5(b), (c), which are stated over every field.
     - The other laws of 2.4(c) need only (R).
   - Remark, for the design's Check: outside number fields, Arch K is infinite or empty, so no team exists or (weak) quantifies over nothing. Then (weak) and the height condition are vacuous, and the content of (iii) is (contact) and the laws of 2.4(c).
   - The filed statements stay final targets as filed.
8. **Generality G2: a star on any finite set of rays (new clause 3.8(d); T1 by the filed routes, given addition A1 below).**
   - Setting: let R be a finite set with #R ≥ 2, and Star_R the star of ArithmeticTensorProductFormulaPartX 3.1(a) on a set of directions of size #R. Define the pages Pg_R(S) = R × (S ×₂ ℝ), the slots (2·#R(#R − 1) of them), and target_R, the product over the #R(#R − 1) ordered pairs of distinct rays of line(tip i, tip j).
   - Statement:
     - (i) For K and S as in item 3: 2·#R(#R − 1)·log 2 ≤ b for every certified value b of target_R.
     - (ii) For K and S as in item 1, the rate on Pl_K(Pg_R(S)) is an almanac with (contact) read as in (i).
     - (iii) For K and S as in item 2, S ×₂ Star_R is ready over K.
   - The filed statements are the case #R = 3. The case #R = 2 (Star_R = ℝ) is (R) itself, which is the design's sanity Check.
   - Route: the filed routes are uniform in R.
     - Masks live on R × symbols, and (★) needs only i ≠ i′.
     - The 12 of 1.2(b)–(d) and of the bill is the number of slots, and the "six lines" are the #R(#R − 1) ordered pairs.
     - The bound rate(target_R) ≤ 2·#R(#R − 1)·log 2 of the filed Check of §4 is uniform.
     - (tips) of 3.7 reads 2·#R(#R − 1) ≤ Σ d_Q(tip i, tip j), and 3.8(a) forces each term to be 2.
     - Step 3 of 3.8(b) needs a line through two points of the star: ArithmeticTensorProductFormulaPartX 3.1(i), for at least two directions.
   - Support:
     - M3 Section 3.3.6 adjoins a star of r rays (Definition 3.46, p. 166; (3.21), t(F) = r(r − 1), p. 167), and M3 Theorem 3.43 (p. 156) concerns products of finite stars.
     - The library is written over the type `Ray` with `Edge`, `Slot` and `Nat.card Slot` throughout (TPM/Almanac.lean; TPM/Roll.lean). Its contact constant is `Nat.card Edge * (2 * Real.log 2)`. Only `Ray := Fin 3` in EllipticRank/Star/Hub.lean fixes three, and `Hub ρ` is the star on any ρ.
9. **Generality G3: finite products of stars (new clause 3.8(e); T1 given Part I 2.3(i) and item 2, or G2).**
   - Statement: let K be a number field over which every finite-dimensional real inner product space is ready. This holds for totally complex K by the seed (Part I 2.3(i)), and for every number field by Part I's G2 (descent along finite extensions). Then for every E and every finite family of tripods, E ×₂ (their ℓ² product) is ready over K. With G2, the same holds for every finite family of stars with at least two rays. In particular Gr(E) is ready over K for every E.
   - Part IV takes "Gr(F) ready over K for every F" as the hypothesis of its closing statement, and its Check points to the seed and to 3.8(c) for it. No filed part states the iteration.
   - Route: induction on the number of stars. Each step uses:
     - charts of ×₂-products (Part I 2.3(h.1));
     - charts of a star with at least two rays, by its lines through 0 (ArithmeticTensorProductFormulaPartX 3.1(i));
     - that (R) for S gives (R) for S ×₂ F: (S ×₂ F) ×₂ F′ is carried onto S ×₂ (F ×₂ F′) by a cone map, F ×₂ F′ is a finite-dimensional inner product space, and readiness pulls back along cone maps (Part I 2.3(h.5));
     - S ×₂ T ×₂ F ≅ (S ×₂ F) ×₂ T, and item 2.
   - Comparison: M3 Theorem 3.43 (p. 156), whose countable products with finite support are not claimed here.

The other clauses (1.1(i)–(vi), 1.2(a)–(c), 1.3, 2.4(a), (b), 2.5(a)–(c), 3.7(a)–(d)) are supporting statements with the filed statuses, not headlines. The T2 ones are 1.1(i), 1.3, 2.4(b8) and 2.5(a)–(c).

## Suppliers

The base and Part II are board items not yet in ORDER.txt. Every other supplier is on main or earlier in ORDER.txt; the latest is ArithmeticTensorProductFormulaPartX (entry 597 of ORDER.txt). Each clause map below was checked at the head named.

- **HeightBoundedTensorPrices (base; board design #47898, blocked, no README; brief `packages/HeightBoundedTensorPrices/target.md`).** Write "Part I plans …" (Risks).
  - Notation and conventions (layouts, real values, d_P, P∘f, ×₂, cold prices).
  - 1.2(a): flavours, gears and mass.
  - 2.3:
    - (a) cone maps and charts;
    - (b) postage, splittings, offers, teams and Balance;
    - (c) the height condition;
    - (d) exact cold prices and readiness;
    - (g) (S2), stated there and proved here;
    - (h.1)–(h.6) the calculus of charts, transport and balance;
    - (i) the seed (G3 only).
  - 2.4(b) the radius bound; 2.4(c) joint convexity, with (c3) parallels and (c5) the radial laws.
  - 3.5:
    - (a) Pl_K(S), x ≥ y, f_* and line;
    - (b) pages, tip, seam, rad, dilate_r, slots and the target;
    - (c) almanacs;
    - (d) stated there and proved here;
    - (e) tills, ν and cost.
  - Part I's G2 (readiness descends along finite extensions), for G3 over every number field.
  - **Addition A1, recorded as an addition (to Part I 3.5(b)–(c) and 2.3(h.1), at its design).**
    - (i) Take the set of rays as a parameter, a finite set R with #R ≥ 2, for pages, slots, the target and almanacs. Part I's objects are the case R = the three rays of the tripod. (contact) then reads 2·#R(#R − 1)·log 2 ≤ rate(target_R).
    - (ii) A star with at least two rays has charts, by its lines through 0 (ArithmeticTensorProductFormulaPartX 3.1(i)). 2.3(h.1) states this for the tripod only.
    - Searched, and absent: Part I's filing and brief (three rays fixed in 3.5(b); 2.3(h.1) names the tripod, finite ℓ² products of tripods and Gr(E) only); ArithmeticTensorProductFormulaPartX 3.1 (stars on any ρ and their lines, but no pages, almanacs or charts in Part I's sense); the open heads and main ("pages over", "pages of a star", "star with r rays": no match; "r rays", "star of r", "almanac": only unrelated hits, such as rays of toric fans, stars of rays in networks, and one library locator word).
    - Only G2 needs A1. If Part I's design declines it, G2 becomes a recorded gap. The design must not define pages over R a second time here.
- **HeightBoundedTensorPricesPartII (board target #46286, submitted; its triage brief binds ids 1.1–3.6 with the filed letters).**
  - Notation and conventions (the flat E_m, N = 2^(m²), u_σ = σ/m).
  - 1.2(d): cube tensors T_v and the layout Λ(o, g; C, D).
  - 3.6(f): the capacity of a tile, characteristic 0, resting on its 3.5(ME).
  - 3.5's bill: a comparison only.
  - Part II's G1 (capacity over every field) bears on this part's G1 only.
- **ArithmeticTensorProductFormulaPartII (PR #7877).** Its Conventions: §k(x) is Layer k, clause (x); Layer 3 has the series (a)–(c) and (i)–(vi).
  - §3(a) = 3.1(a): layouts, data at sites, labels, wires, pure kernels.
  - §3(b) = 3.2(b): prices at a width function.
  - §3(c) = 3.3(c): crude prices.
  - §3(ii) = 3.3(ii): values of labels.
  - §3(iii) = 3.4(iii): folding, the soft-maximum sum law.
  - §3(v) = 3.5(v): crude prices with the flag on are prices at w_P.
  - §4(a) = 4.1(a): pseudometric, pull-backs, and the value of a wire.
- **ArithmeticTensorProductFormulaPartIII (PR #7833).** 8.1, dominated homomorphisms of a commutative monoid, compared in 3.6.
- **ArithmeticTensorProductFormulaPartX (PR #8408).** Its Conventions map §7 to 3.1–3.3.
  - §7(a) = 3.1(a): the star on a set ρ and the tripod (`TripodSpace` in its Suggested.lean).
  - §7(i) = 3.1(i): lines through 0, and any two points on one line.
  - 3.4 (richness and Euclidean charts) is a homonym; see Risks.
- **ArithmeticTensorPrices (main).**
  - 9.1: simple tensors and the entry bound.
  - 9.2(a): the sum bound, in bits; read it in nats.
  - 9.2(b), (c): labels, wires and moving a leg.
- **SpectralPointsOfPlacedTensors (PR #6836).**
  - 1.2: labels and wires, and contracting two legs at one party, E_ac(q) ≤ E_ab(q) ⊗ E_bc(q). This is the filed Check of §4.
  - 1.4(b): moving a leg, filed for 2.4(b4). That route sums against an equality covector, which reads like the contraction of 1.4(a). The design picks the exact clause.
  - 1.5: multiplexing, for 2.5(c).
- **LargeDeviations (main).** 6.1, finite alphabets. Its route states the count: at most (n + 2)^|α| types for samples of size n + 1. That gives the (k + 1)^n of 1.2(c) and 2.5(c). The exact count is Mathlib `Sym.card_sym_eq_multichoose`.
- **Mathlib, checked at the pin.**
  - `Nat.card_pi`, `Nat.card_fun`, `Fintype.equivOfCardEq`, `WithLp.prod_dist_eq_add`, `Equiv.ofFiberEquiv_map`;
  - `Real.isLittleO_log_id_atTop`, `LinearIsometry.toSpanSingleton`, `Fintype.prod_sum`, `Fintype.prod_fiberwise`;
  - `csInf_le`, `le_csInf` (generated by `to_dual` in Order/ConditionallyCompleteLattice/Basic.lean), `IsIntegral.prod`;
  - `MulLEAddHomClass`, `AddMonoidHom`, `tendsto_atTop_ciInf`, `Ultrafilter.of`, `Ultrafilter.of_le`;
  - `IsCompact.ultrafilter_le_nhds` (an alias in Topology/Compactness/Compact.lean);
  - `Algebra.IsAlgebraic.exists_integral_multiples`, `exists_integral_multiples`, `Sym.card_sym_eq_multichoose`;
  - `Subadditive.lim`, the one-sequence Fekete limit, a comparison for Step 2 of 3.6(a).
- **Tau Ceti, checked at the pin.** `TauCeti.CoordTensor.restrictLE` (LinearAlgebra/CoordTensor/Basic.lean), restriction of coordinate tensors, which the filing names for grouped legs. There is no carrier for layouts, crude prices, Pl_K or almanacs.
- **Additions.** The filing asks no supplier for an addition. A1 above is this triage's, for G2 only.

## Consumers

- **HeightBoundedTensorPricesPartIV (target #46404).** Its Check of the closing statement points to 3.8(c) for readiness ("Part III §8(c)", prose). G3 gives the hypothesis "Gr(F) ready over K for every F" that the statement takes.
- **HeightBoundedTensorPrices (Part I).** Its 2.3(g) and 3.5(d) are proved here. Part I names this part only in prose and must not cite it as a supplier, or the family has a cycle.
- **The unfiled last part** (the board and table statements of Part I 1.2(g)), through (S2), G3 and Part IV.
- **Likely further away:** RankAndOrderOfVanishing (PR #7620), whose assembly lives in the same BSD/RADCOM folder of OAI26lib. There, Join/Part03.lean chains `Tile.Capacity`, `Bonus`, `AlmanacThm` and `Grow`.

## Sources

- **OAI26RHE (M3).** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math at commit 25d68c0, paper.pdf.
  - Apache-2.0, author-page, certified; same sha256 as the family's key. Machine-written, unrefereed. Printed pages equal page positions (running heads read).
  - Locators:
    - Theorem 3.43 (p. 156);
    - Section 3.3.6 (pp. 166–169): Definitions 3.46–3.48 with (3.19), (3.20) on p. 166, (3.21) on p. 167, Example 3.49 and (3.22) on p. 168;
    - Section 3.3.7 (pp. 169–172): the subadditivity-to-additivity paragraph on p. 169, (3.23) on p. 170, the end of the proof of Theorem 3.43 on p. 172;
    - Section 3.3.8 (p. 172), natural logarithms.
  - Comparisons only.
- **OAI26ERH.** OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions*, OpenAI Math Release preprint, December 11, 2026 edition, same repository and commit. This is M3's reference [ERH].
  - Apache-2.0, author-page, certified; the board's existing key, reused.
  - Lemma 16.6 (p. 103), the permutation construction M3 credits; Lemmas 16.7–16.8 (pp. 104–105), the simultaneous tests.
  - Comparison only. No statement rests on it.
- **OAI26lib.** The collection's Lean library, same repository and commit, author-page, certified.
  - Restated, as text: TPM/{Bench, Twist, Shear, Fees, Roll, Expand, Posting, Rate, Fiscal, Foundation, Extract, Sand, Grow}.
  - Located: TPM/{Almanac, Spine, Fabric, Capacity, Lists, Ice, IceLimits, Sigma, Ledger}, BSD/RADCOM/Join/Part03, EllipticRank/Star/Hub, Transcendence/Tensor/{Layout, Price/Sums}, Transcendence/Schanuel/TensorPrice/Labels.
  - All 26 files were fetched at triage. Every filed line locator matches the declaration it names. None of these files has a `sorry` or an `axiom`.
- Recorded in `packages/HeightBoundedTensorPricesPartIII/sources.toml` (three keys, 0 problems at `sources check`). No text is missing and no references request was made.

## Risks

- **Board-only base and sibling.**
  - Part I is a blocked board design with no README, and Part II is a submitted target whose brief is not yet on the board's main. Every Part I and Part II citation stays unresolved until they land.
  - Their ids are fixed by their briefs (above). Re-check them against their designs.
  - Write "Part I plans …", not present-tense ownership.
  - No Lean carrier exists for cold prices, Pl_K(S) or almanacs.
- **Open-PR suppliers.** ArithmeticTensorProductFormulaPartII, PartIII, PartX and SpectralPointsOfPlacedTensors are open pull requests. The overlaps tool shows no revision and no dropped id for ArithmeticTensorProductFormulaPartII and PartX. Re-check the clause maps at design time.
- **Status chain.**
  - 1.2(d), and with it items 1–3 and 5, rest on Part II 3.6(f). That rests on T2 sections of ArithmeticTensorProductFormulaPartII (4.3(e), 4.4(d), 4.6(c)), per Part II's brief.
  - Here, 1.1(i), 1.3, 2.4(b8) and 2.5(a)–(c) are T2.
  - The manuscript and the library are machine-written and unrefereed.
- **Universes.**
  - Cert quantifies over all folding data. The library's `Parent S K` takes Y and J in the lowest universe, so the rate depends on that convention (Part I: "types are of the lowest universe unless said"). The design must say so.
  - 3.6(a) is for monoids in any universe.
- **The generalities.**
  - G1 beyond characteristic 0 depends on Part II's G1.
  - G2 depends on A1 at Part I's design. It is argued from routes uniform in R and from the library's generic `Ray`, not from a build. The design re-reads 1.2(b)–(c) with #R rays before asserting it.
  - G3 over all number fields depends on Part I's G2.
- **Words with other meanings.** These go in a table in the design.
  - edge: the filing uses it both for an ordered pair of rays and for the class edge(a, b; Z) = [wire_ab(Z)]. Rename one of them.
  - folding / folding data: against the folding law ArithmeticTensorProductFormulaPartII 3.4(iii).
  - flat: the law (flat) of almanacs and layered prices, against flats for a price (Part II).
  - bill: against Part II's bill(Q; a, b) and the bills of devices (ArithmeticTensorProductFormulaPartII 6.2).
  - rich: against richness in ArithmeticTensorProductFormulaPartX 3.4 and the library's `Rich`. Part I's brief prefers the explicit hypothesis (R).
  - certificate / Cert: against the certificates Cert(S, α, s) of ArakelovDegreesOnArithmeticGaussianGeometries.
  - test: against the test lemma for means of PressureLawsAndTaggedPacketsPartII 1.4, and Part II's dual tests.
  - window: other roadmaps' windows.
  - mask: SwitchActivationAndDetection's masks.
  - offer, team: Part I's.
- **Suggested.lean.**
  - Statable from Mathlib alone: 3.6(a), on a `CommMonoid` with `Ultrafilter` and `Filter.Tendsto`. It is the natural acceptance test.
  - The headlines (items 1–3, 5) need Part I's objects (Pl_K, cold prices, readiness, almanacs). A roadmap file imports no other roadmap's file. Either restate the minimal price vocabulary under this roadmap's name, as ArithmeticTensorProductFormulaPartX does and as Part II's brief suggests, or keep the headlines README-only, as PressureLawsAndTaggedPacketsPartII chose.
