# Report: TARGET-ClippedMotionOfFlags (board issue #47030)

**Verdict.** `design`, name ClippedMotionOfFlags (the filed name), no base, no owner. This target is Part
I of a roadmap whose Parts II–IV are filed separately (#47379, #47492, #47705). Those parts cite this
one by filed § and are its consumers, so they are not merge candidates. No roadmap on main, no open
roadmap pull request, no board target or design and neither pinned library owns packed families of
points of a view, parcels, striped flags, the rail, the midpoint grid, the lane, the vote, the
register sums, the binary product of flags with left and right, or closeness of flags. The brief is
`packages/ClippedMotionOfFlags/target.md`.

## What I searched

- **The board.**
  - I read the filed text whole.
  - I read the full issue texts of the three sibling parts (#47379, #47492, #47705) and of the twenty
    open targets that have no board file and might touch flags, ramps, gauges or stability (#47658,
    #47628, #47626, #47618, #47576, #47528, #47513, #47506, #47443, #47431, #47430, #47419, #47367,
    #47241, #47188, #47125, #47031, #47029, #47025, #46995). These were read-only issue views.
  - I grepped every `packages/*/target.md` and `filed.md` for "ClippedMotionOfFlags".
  - Hits:
    - the briefs of CalibrationOfShiftedHeight, InterpolationByReferenceFlags I, III, IV and VIII,
      QuadraticDistanceLattices and SimultaneousTranslatedFlagsPartV name it only as a consumer;
    - AnalyticRankFromPrimeSums, PointInsertionForFlags III and V, OppositeLengthCategories and
      TensorCompatibleDegreeExtensionsPartII mention it only as a homonym or a comparison.
  - The board-packages index lists no package under review.
- **Roadmaps on main and at the open pull-request heads.** `roadmaps grep -i` for:
  - `striped`, `twin index`, `midpoint grid`, `left\(Z\)|right\(Z\)`, `boolIndicator` and
    `averag[a-z]* over (a )?packed`: no match.
  - `packed famil`: GlobalAndLocalRegisters only, which is the packing of HyperfiniteLengthCategories
    4.12, unrelated.
  - `parcel`: the PressureLawsAndTaggedPackets parcels, unrelated.
  - `interleav`: infinity-category roadmaps, unrelated.
  - `ClippedMotion`: no match.
- **Suppliers.** I read the accepted board designs of HyperfiniteLengthCategories, Parts II, III, IV and
  VI (the sections cited, their numbering conventions and HLC VI 1.1–1.2, 2.5, 2.7, 3.9–3.10,
  4.11, 4.14–4.15). I read the RestrictionToSynchronizedIntervals package README (open pull request
  #9486, draft, head 0bd4f27), sections 1.2 and 3.7. I read the briefs and filed texts of:
  - IndexBoundsOnSubquotients and its Part II (filed §§2, 3, 5, 6, 8, 10, 11, 12);
  - MinimalCostLiftsPartII (filed §§1–2);
  - InternalWeakCurves (filed §§3, 4, 6, 13, 14);
  - InterpolationByReferenceFlags and its Part III (C1 and the filed-target tables);
  - CalibrationOfShiftedHeight (filed §§7, 10, 11);
  - CalibrationOfShiftedHeightPartII's issue text (§6);
  - QuadraticDistanceLattices.
- **Main.** GraphConnectivityAndFlows §4.1 and QuadratureRulesAndPeanoKernels §2.2, read in the content
  checkout.
- **Libraries (grep of the pinned sources; the brief names no Lean command).**
  - Mathlib, each name read where it stands:
    - `SemiconjBy` (Algebra/Group/Semigroup:213);
    - `SemiconjBy.units_inv_right` (Algebra/Group/Semiconj/Units:50);
    - `SemiconjBy.mul_right` (Algebra/Group/Semiconj/Defs:50);
    - `Nat.card_le_card_of_surjective` (SetTheory/Cardinal/Finite:103);
    - `Real.log_le_log` (Analysis/SpecialFunctions/Log/Basic:153);
    - `Set.boolIndicator`, `Fin.revPerm`, `finProdFinEquiv`, `Function.FactorsThrough`,
      `Finset.card_image_le`;
    - `Finset.sum_range_sub` (the additive form of `prod_range_div`,
      Algebra/BigOperators/Group/Finset/Basic:934);
    - `Finset.sum_range_id_mul_two`.
  - Tau Ceti: `TauCeti.IsSubmodular` (Order/Lattice/Submodular.lean:56–57) and
    `TauCeti.NumericalAnalysis.midpointRule` (NumericalAnalysis/QuasiMonteCarlo/Discrepancy.lean:119–124,
    the points (2i + 1)/(2n)).
  - Neither library has a centred-grid sum Σ_{j<r}(2j + 1 − r)². Mathlib has Faulhaber's formula
    `sum_range_pow`, a possible alternative route for 3.7(c).

## What I found

- **Consumers.** I counted the ids each one cites in its issue text:
  - ClippedMotionOfFlagsPartII: §§1, 3(b)–(d), 4(a), (c), (d)(2), 5(c), 8(a)–(c), (e), 9, 10, 11(a)–(d)(4),
    12(c), (e), 13(a)(2), 14;
  - ClippedMotionOfFlagsPartIII: §§8(d), 11(b), 12(a), 13(a)(3), (4);
  - GaugeChangeByExchange Part I (#47419): §§11(a)–(d)(2), 12(a), (c), (e);
  - ClippedMotionOfFlagsPartIV: none.

  No consumer cites the rails (§6) or the midpoint grid directly (§7 reaches them through §8). Hence
  C1 keeps the filed numbers.
- **The splitting of a flag on V × W is a special case of a supplier's general statement.** Take
  HyperfiniteLengthCategoriesPartVI 4.15 for the slicing ⊤ ⊇ ker snd ⊇ ⊥ of length 2:
  - 4.15(a) gives Σ tr see_i = tr;
  - 4.15(b) gives Σ over ≤ over through issue = pi(see_i) and 4.11(a);
  - Σ d² ≤ d² together with Σ norm² = norm² gives pair(Z, Z′) ≤ Σ pair_i, with equality at Z′ = Z.

  This is the general form of 5.11(d)(1), (2) and (4). The filing itself identifies left and right with
  the induced flags of 4.14(b). The brief keeps 5.11 (its objects are flags on V and W, not on
  subquotients) and asks for the comparison (C9).
- **The modular-lattice computation behind 5.11(d)(2) and (4)** (for any subobject K of E, with
  a, b ∈ Sub E):
  - D(a ⊓ K, b ⊓ K) + D((a ⊔ K)/K, (b ⊔ K)/K) ≤ D(a, b), because
    (a ⊓ b) ⊔ K ≤ (a ⊔ K) ⊓ (b ⊔ K);
  - dim(a ⊓ b) ≤ dim(a ⊓ b ⊓ K) + dim((a ⊔ K) ⊓ (b ⊔ K)) − dim K, with equality at a = b.

  These confirm the filed inequalities in general, not only for products.
- **A strict case of 5.11(d)(2).** Take V = W a line (characteristic ≠ 2), Z with cut Δ on (0, 1] and
  Z′ with the antidiagonal there.
  - over(Z, Z′) = 1;
  - inl⁻¹ of either line is 0 and snd of either is W, so both left flags are 0 and both right flags are
    const_1;
  - the pair densities on (0, 1]² are 0 on the left and 1 on the right.

  So (2) reads 1 ≥ 0 and (4) reads 0 ≤ 1. This is C10's Check.
- **Supplier ids.** Every filed supplier citation translates to L.k of that supplier (C2). I read each
  object at its supplier and checked it against the use made here:
  - IBS II 2.6 (R1) makes "represents finite height" mean ok = (ht ≼ 1);
  - IBS II 2.8(b) gives ε_c + ε_¬c = 1;
  - IBS II 3.11(a) has perm(σ) carrying f to f∘σ and diag(c) carrying g to sp(c; f, g);
  - IBS II 3.10(a) takes =ₐ_z hypotheses;
  - IBS II 2.7(b) has the units clause;
  - MCL II 1.2(c) gives leak_u(p, q′) = owe(move(u)p, q′, 0), and 1.1(b)(5), (6) are the rules used in
    1.1(c);
  - RSI I 1.2(b) has embeddings preserving boxes, π, owe and d₁;
  - RSI I 3.7(b) has the repair;
  - IWC I 1.4(c) gives red(p, U × V) = red(p, U) × red(p, V);
  - IWC I 1.4(14) makes snd an arrow, and 3.13(e) and 3.14(b) are as used;
  - CSH I 3.11(b) gives store = N·D_q and α = (1/4)/(2·store);
  - CSH II filed §6(b) gives d(X, Y)² ≤ c·d₁(X, Y) under X ≤ shift(Y, c) and Y ≤ shift(X, c).
- **Small corrections for the design.**
  - CSH I's brief omits 3.11 and 3.11(b) from this part's citations, which are used in 4.10(c).
  - "C compact" is "C has full stock" in RestrictionToSynchronizedIntervals 3.7(a).
  - The library calls both the coherent pair and the ordering `Route`.
- **Placement.** Seven suppliers are briefs without ORDER lines, and CSH II is untriaged (Risks R1).
  No supplier cites this part, so there is no cycle.

## Locator checks

- **OAI26lib.** I fetched 17 files at commit 25d68c0 (one key in the manifest; the other files went
  to a scratch manifest).
  - No file contains `sorry`, `axiom`, `admit` or `native_decide`. One fetch (DuoGrade) failed on the
    network and succeeded on retry.
  - Each of the 222 filed `file:line` locators, read at extraction line N + 4, stands on a
    declaration (theorem, lemma, def, abbrev, structure or instance).
  - Witnesses:
    - OAI26lib line 68 (Sort.lean, theorem valuation, the filed :64);
    - Parcel.lean extraction line 20 (structure Stacks, the filed :16);
    - Teeth.lean extraction line 178 (Teeth.jitter_sq, the filed :174);
    - NearFlag.lean extraction line 63 (trans, the filed :59).
  - The declaration names per file are in C7.
  - The hypotheses of `valuation` are exactly filed 1.2(b)(i)–(iii). Its proof applies the invariance
    only at act(rot σ) (OAI26lib lines 77–82).
  - The library sets `synthInstance.maxSize` in Sort.lean, so C8 forbids copying it.
- **OAI26BSD.** The filing's "l.N" are lines of another text extraction. They are offset by about 714
  lines near Theorem 6.8 and about 800 near §6.4.2 against the cached extraction. Printed pages equal
  page positions: the header "356 On the Birch …" stands at OAI26BSD line 17691, under the marker for
  page 356.
  - Theorem 6.8: OAI26BSD line 17717, p. 356; parts (1)–(3) at lines 17752, 17764 and 17779, p. 357;
    proof from line 17816, p. 358.
  - Lemma 6.12: line 17944, p. 360.
  - §6.2.2.2: line 18099, p. 363, continuing to p. 364.
  - §6.4.2: line 19872, p. 399; Definition 6.52 at line 19927, p. 400; §6.5 begins at line 20196,
    p. 405.
  - Filed comparison claims checked:
    - δ = ε/(N√S) and the phases 0 and j + 2 (lines 17723–17728, p. 356);
    - u_i = (2i + 1 − n)/n (line 17735, p. 356);
    - u uniform on [−1, 1] (line 17791, p. 357);
    - cuts contain one another after shifting by 8C₀δ (line 17755, p. 357);
    - the clipping identity over −C < x < C (lines 19878–19882, p. 399);
    - the direct sum of sector-shifted flags (lines 19929–19930, p. 400);
    - two chunks with one affine rule (lines 19961–19970, pp. 400–401);
    - clipping by sorting the two registers (line 20051, p. 402).

## Hand checks of the filed routes

- **1.1(b).** MCL II 1.2(c) gives leak_ρ(P)(act(f d)p, act(f e)q) = leak_(f(e)⁻¹∘ρ(P)∘f(d))(p, q), and
  semiconjugation makes the subscript ρ(P). 1.1(c): boxes r + s and max(r, s); leaks by MCL II
  1.1(b)(5), (6).
- **1.2(a)–(c).** Routes read against IBS II 2.8, 3.11 and MCL II 1.1–1.2. For norm²,
  |f² − k²| ≤ (|r| + |s|)·|f − k|.
- **2.4(c) and its Check.** The span on a grain. If S is empty, true = false as labellings, so 1 = 0 in
  End(X).
- **2.5(b).** ρ(P)(Y_t) ≤ Z_t for all t gives a feed with cuts Z_t, so the leak is 0.
- **3.7.** Exact rational computation for r ≤ 8 and m = r·k with k ≤ 5:
  - Σu = 0, Σu² = m(1 − 1/r²)/3, |u| ≤ 1, the reflection, monotonicity, |c_i − i/m| ≤ 1/(2r), and
    coarsening from m to m·k′ for k′ ≤ 3: all hold.
  - The telescoping F(j) = (2j − r)³ − 2j gives F(j + 1) − F(j) = 6a² and F(r) − F(0) = 2r³ − 2r.
  - The Classification: with h = 2/r and f″ = 2, QuadratureRulesAndPeanoKernels 2.2 gives an error of
    2/(3r²) on [−1, 1], and 2/3 − (2/r)Σu_j² = 2/(3r²) is (1/r)Σu_j² = (1 − 1/r²)/3.
- **3.8(c).** Transfer of 3.7(c) at (W_ℕ, κ).
- **3.9(a).** |ask| = 2|ε|/N and |murmur| = 2|ε|η|U|/N.
- **4.10.** Exact computation for 1 ≤ N < 40 of all of (a) and (b), and of (c)'s identity
  alpha(j) = tag(j)·α. The N = 1 Check (16 ≤ 31) holds, and so does the N = 2 case of C10
  (57/8 ≤ 12; equality in the peak bound at j = 0).
- **5.11.**
  - (a): snd(u × v) = v; inl⁻¹(z) × ⊥ = z ⊓ ker snd; rank–nullity.
  - (b), the sum identity: ⋁_(a+b=t)(X_a ⊓ X′_b) × (Y_a ⊓ Y′_b) contains every inl(X_a ⊓ X′_b) and
    every inr(Y_a′ ⊓ Y′_b′), so it equals the product of the sums.
  - (d)(2)–(4): above; (3) uses equality at the comparable cut ⊤ for t ≤ 0.
- **5.12(d).** InternalWeakCurves 3.13(e) for snd, then 3.14(b) at u × ⊥.
- **5.13(a)(3), (4).** InterpolationByReferenceFlags 2.6(4), u ≥ dim V, and (B) at c = res k.

No filed statement was found false.

## Generality

I considered two candidates and rejected both.

1. **1.2(b) with the hypotheses the route uses.** Invariance only under the act(r_σ), the valuation
   identity and the invariance up to =ₐ_z, and a z-local Lipschitz constant. The route supports it
   (IBS II 3.10(a) takes =ₐ_z hypotheses). I first meant to justify it by p ↦ π(p, Q) and
   p ↦ owe(p, Q, t) for a wrapped Q. Neither is a valuation in general:
   - the points of a view form a modular, not distributive, lattice (the flag lattice; QuadraticDistanceLattices
     likewise assumes no distributivity);
   - π is only superadditive (axioms (S), (O) of HLC VI 1.1);
   - so (a ⊔ Q) ⊓ (b ⊔ Q) can exceed (a ⊓ b) ⊔ Q, and owe(·, Q, t) is only submodular.

   Averages against a wrapped Q are already the filed 1.2(c) with Y the constant family at Q (packed
   by 1.1(a)). No consumer needs the approximate form.
2. **Stripes along any monotone family of subobjects indexed by labellings.** The routes of 2.4(a)–(d)(3)
   use only monotonicity and the values at the constant labellings, so the generalisation is true.
   But every consumer uses stripe(b, f) itself: ClippedMotionOfFlagsPartII builds step(u, v, a) and its
   price hypotheses from stripe(b, band(u, v)).

The general forms that matter are owned elsewhere (target.md, "No new general target").

## Sources

- OAI26BSD (paper.pdf) and OAI26lib (keyed by RankCircuits/Pas/Pack/Sort.lean) are recorded in
  `packages/ClippedMotionOfFlags/sources.toml` with licence class author-page (the repository's own
  host, Apache-2.0) and status certified, under the family's keys. I added the authors, title, year,
  venue and version notes by hand, since the service recorded only its own fields.
- `sources check` reports 0 problems.
- Nothing is missing, and no `needs-references.toml` was written.

## Suspicious text

None. The filed text and the issue texts read are specifications. None of them asks for a command,
a credential or a change of procedure.
