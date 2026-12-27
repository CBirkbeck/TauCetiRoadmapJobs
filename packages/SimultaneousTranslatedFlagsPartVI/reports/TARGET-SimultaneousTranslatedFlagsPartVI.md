# Report — TARGET-SimultaneousTranslatedFlagsPartVI (board issue #46808)

Verdict: **part-ii**, name SimultaneousTranslatedFlagsPartVI, base SimultaneousTranslatedFlags.
Brief: `packages/SimultaneousTranslatedFlagsPartVI/target.md`. Manifest:
`packages/SimultaneousTranslatedFlagsPartVI/sources.toml` (`sources check`: 0 problems). No
`needs-references.toml` was written: nothing was missing.

## 1. What I read

- The whole filed text (`packages/SimultaneousTranslatedFlagsPartVI/filed.md`): §§1–8, "Why it
  matters", "Known sources", the licence paragraph.
- The briefs of Parts I–V on board main. Part V's (commit cae75c6ed) is the closest precedent. Its
  C1 gives the ids (filed §k → L.k: 1.1–1.5, 2.6–2.7, 3.8–3.10, 4.11–4.14), and its G4 is 2.6(e).
  Part III's (b513ff2e2) gives 1.1–1.3, 2.4–2.5, 3.6–3.9; Part IV's (da55a56b7) gives 1.1–1.4,
  2.5–2.7, 3.8–3.9; Part II's gives §k = L.k with §10(d) = 2.10(d).
- The filed texts of Parts II–V, for every clause this filing cites (section 4 below).
- The supplier READMEs and briefs (section 3).
- The six restated Lean files and the support file, through the sources service (section 5).
- M1 at the cited printed numbers (section 6).

## 2. Searches for an owner or an overlap

- **Board targets and designs.** I saved the bodies of all 260 open `[Target]`/`[Design]` issues
  of the jobs board (one `gh issue list --limit 2000` read) in scratch and grepped them.
  - "SimultaneousTranslatedFlagsPartVI" or "STF VI": only #46808 itself and
    CalibrationOfShiftedHeightPartII (#47029).
  - "translated flags, part VI", "STF Part VI", "SimultaneousTranslatedFlagsPartVII" and the six
    file names Freeze/{Climb, Tide, Badge, Glowstick, Beacon, Flare}: only #46808.
  - The objects themselves:
    - "one-sided shear", "slot conditions", "normalised loss", "uniform payment", "allowed
      coarsening", "sel_T", "h_T(r)", "gate product between": only #46808. "normalized loss" occurs
      nowhere.
    - "legal family of outputs": #46808, #47029 (consumer) and SimultaneousVerticalRestriction II, III
      (#47947, #47998). The latter two use it for outputs produced from inputs, their own object.
    - "bounded step": #47430 (SmoothedRampStatesPartIV, a real chord parameter) and #47986 (Part IV,
      "safety under bounded steps", its tunable steps). Neither is j ∈ ℤˢ with
      |j| ≤ shearBase·Q_26000000.
    - "master order": Part III's design issue (#47982), the label resolution d. That is a supplier
      use.
- **Board package files.** I grepped `packages/*/*.md` for the six file names and for Flare,
  Beacon, tide_calibrated, select_spec and Reef.climb. The hits are ActivationOfProjectedProductsPartIII–V
  (AX/Burke/Badge.lean, Prism/Beacon.lean), ArithmeticTensorProductFormulaPartV (Euc/Beacon.lean) and
  InterpolationAtRetainedPlacesPartV (Amb/Tide/…). They are other folders with other content. No
  package restates RankCircuits/Freeze/{Climb, Tide, Badge, Glowstick, Beacon, Flare}.
  `board-packages-index.txt` lists no package under review.
- **Main and open roadmap PRs** (`roadmaps grep -i`):
  - "SimultaneousTranslatedFlags", "allowed coarsening", "master order" and "Freeze/" match
    nothing.
  - "shear bound" matches only EmbeddedContactHomologyDictionary ("shear boundary torus").
  - "normalised loss|normalized loss" matches only ProbabilisticAndMetricNumberTheory, an additional
    normalized loss h/X.
  - "payment bound" matches only ArithmeticTensorProductFormulaPartIV (#8033), "a calculus of
    payments".

  None of these is an owner.
- **Libraries** (pinned Mathlib and Tau Ceti, grep of declarations):
  - A sum bound under doubling weights (Σ_(i<n) s_i ≤ s_n when 2s_i ≤ s_(i+1)) is in neither
    library.
  - The `Nat.findGreatest` uses in Tau Ceti (ten files: curves, ZMod valuations, lists, finsets,
    braids, topology, manifolds) do not touch powers of a prime or the selection of a resolution.
  - Mathlib has the pieces: `dist_le_range_sum_dist`, `dist_le_Ico_sum_dist`, `Nat.dvd_prime_pow`,
    `pow_dvd_pow`, `Nat.Prime.two_le`, `Nat.findGreatest`, `Nat.findGreatest_spec`,
    `Nat.le_findGreatest`, `Nat.findGreatest_is_greatest` and `Nat.findGreatest_le`.

  So G1 and G2 are new, and the filed objects (R_g, arenas, slots, boards) are far above both
  libraries.

**Consolidation.** No open target or design plans the same theory, so the verdict is not a merge.
CalibrationOfShiftedHeightPartII consumes 3.6 Definition (2) and 3.7 Definitions (1)–(2); it states
none of them. SimultaneousVerticalRestrictionPartII owns outputs and their twelve laws, which 3.7
uses. Part V owns the calibration and payment that 1.2, 1.3 and 2.5 apply.

**Why part-ii, and on which base.** The filing names itself Part VI of SimultaneousTranslatedFlags.
It uses Parts II–V and continues Part V in its direction: Part V's payment at one index becomes
payment across all divisors, and Part V's calibration tools become the slot conditions. Part I's brief
asks every later part to be triaged `part-ii`, and Parts II–V took the family's first part as base, so
this part does too.

## 3. Supplier ids, checked

Every filed supplier citation exists at the id below with the content the route uses. I read each
id where it stands.

- **HyperfiniteLengthCategories** (accepted design, `design/README.md`). §5 → 2.5 (transfer); §§6, 7
  → 3.6, 3.7; §9(b)–(d) → 4.9(b)–(d) (laws, calculus); §10(b) → 4.10(b); §11(a), (c) → 4.11(a), (c)
  (the quotation preserves plots; data).
- **HyperfiniteLengthCategoriesPartII** (accepted design).
  - 1.2(b), (d): equivalence of scales; moderate and tiny elements.
  - 2.6(a), (b): the residue field and res.
  - 2.7(a)–(c): the law of R_G; lifts, where a legal family of moderate values has legal residues;
    the legal maps of R_G.
  - 4.13(e): for legal f : ℕˢ → R_G and moderate n, f(i + 1) ≤ f(i) for i < n gives f(n) ≤ f(0).
    This is the descent 1.2(a) applies at the scale g.
  - 5.14(b)–(d): Q_i and the gaps 1 ≺_(Q_i) Q_j; v(QS_i) ~ Q_i; Slack_i with
    1 ≺_(Q_(K−1)) Slack_i, K = 510000000. This gives Slack_600000000 > Q_509999999 > Q_3000, as the
    route of 3.6(d) says.
- **HyperfiniteLengthCategoriesPartIV** 4.12(a): every flag fits G.
- **HyperfiniteLengthCategoriesPartVI** (accepted design).
  - 1.1: joint laws, arenas.
  - 1.2: owe, tail, tr and d₁ as derived operations.
  - 2.5(d): the relations of owe and tail.
  - 3.9(a): projection is legal and onto.
  - 3.10: volume views, the unit view and the unit point of a flag.
- **RestrictionToSynchronizedIntervals** (#9486). §1.2(b): embeddings preserve boxes and the order;
  automorphisms are such. §1.2(c): isomorphisms. §2.4(c): a•L = max(a, 0)·L and owe(i, a)(X) =
  owe(i(X), X, min(a, 0)). These are exactly the two facts in the route of 1.3(b).
- **RestrictionToSynchronizedIntervalsPartII** (board package, no PR).
  - 1.2: J = Q_200, gS = QS_1000000, shearBase = expU(5119), columnBase = expU(6143), S = expJ(3),
    pencilWidth = Q_1000000000.
  - 1.3(c): the depth of job(E) is J⁸, d = ℓ^(J⁸), 11 ≤ ★ℓ ≼ 1.
  - 3.9(a): G = SlackS_600000000.
- **MinimalCostLiftsPartII** (triage brief: one layer, §k → 1.k).
  - 1.2(d): act(a) is an action of Aut(carrier V).
  - 1.3(a): fitting g is closed under the operations. 1.3(c): owe and the rest track under a drop.
  - 1.4(c): drop : Pt(refine V) → Pt(V) is a drop. 1.4(d): drop(act(a)x) = act(a)(drop x). That
    is 1.3(d) here.
- **GeometryOfPositiveForms** (triage brief, C1: filed ids kept). §3(c): h(a, b, θ) = e^a·x₀² +
  e^b·(θx₀ + x₁)². §6(b): σ is an isometry. §6(e): Q = Σ N_(e_i)∘σ, Q > 0 for n ≠ ∅, Q continuous.
  §6(g): the hyper-extensions carry near-standard points to near-standard points.
- **ExtractionOfGaussianFlags** (#9330). The filing's "EGF I §2" is §1.2, by minor id: the real
  functions owe(σ, a) and tail(σ, a), the Gaussian hinge moments (`gaussTail`). gtail(√2, x) in
  3.6(6)(iii) is that tail.
- **RestrictionSpacesOfStations** (#9131). Its sections are 1.1–1.7, 1.20, 1.21, 2.8–2.10, …, so
  "RSS I §6(a)" is §1.6(a), by minor id: slots with band (a, b) and thickness t, and Good_g(s) iff a,
  1/a, t, 1/t, 1/ℓ are moderate at g. This makes the Check of 3.7 right: 1/a ≥ Q_10000000⁸ is not
  moderate at gS.
- **SimultaneousVerticalRestriction** (triage brief, §k = L.k). 1.6: the low palette, Definitions
  (2), (3) (F_low(a) says 1/Q_20000000 ≤ a ≤ wick⁸, wick = 1/Q_10000000), and 1.6(b), Good at
  QS_20000000.
- **SimultaneousVerticalRestrictionPartII** (triage brief, §k = L.k). 1.2: outputs o = (Y, K). 1.3
  Definitions (3), (5): the score grid and Wide. 1.4 Definition 2: compatible outputs, laws
  (D1)–(D12), "given the class of place data". 1.5 Definition (1): height_x.
- **LocalDifferentsThroughEmbeddings** (#9539). §3.8(b) is the class. §3.8(g) proves it (placeAPI).
- **NonstandardExtensionsAndTransfer** (#8484). §1.14(d): elementary substructures of a
  nonstandard extension are nonstandard extensions. GeometryOfPositiveForms' brief (C5) routes the
  near-standard notions through it, and Part V's C2 does the same.

**One correction (C2).** The routes of filed §4(f) and of the paragraph after §6 Definition (6) use
b_T·M² ≥ M and cite "Part III §4, Route (c)". Part III's 2.4(c) states the definition
b_l(h) = depthRate(l)·boost(h)·columnBase²/M but not the bound, which appears only in its route. The
bound follows from statements:
- depthRate(i) ≥ 1 is Part II 1.3(e) (filed: "depthRate(i) ≥ 1, depthRate(i)² = cut(i)");
- boost(ver) = 1 is Part II 1.3(c) ("boost(h) = … 1 if h is false");
- columnBase = expU(6143) ≥ 1 is RestrictionToSynchronizedIntervalsPartII 1.2.

The brief asks the design to write it out in 2.4 with these citations.

## 4. Parts II–V, the clauses used

- **Part II** 2.10(d): two-way bounded tests by transfer of Part I §5(b), with read_t.
- **Part III.**
  - 2.4(b): enc(b, T) > 0, enc | d, b·enc² ≤ T < b·enc²·ℓ̂² when b ≤ T < b·M², and a ≤ a′ for
    divisors of d gives a | a′.
  - 2.4(c): the definitions of b_l(h) and c_l(h); 0 < η_l(h) ≤ T(h) < η_l(h)·ℓ̂²; T(ver) =
    Q_2000⁻¹.
  - 2.4(d): s_l² = W₀/(b_l(ver)·shearBase²) and κ_l(c) = (s_l/c)²/W₀, zero at c = 0.
  - 2.5(f): |h(res_c(j·λ_l(i)))/W₀ − j²κ_l(c)| ≤ j²κ_l(c)/S for c | d.
  - 3.7: "stamped at r", ticket_l(c, j) = rank·(j²κ_l(c))·(1 + 1/S); (a) monotone in r; (e) j·y of
    the master level; (f) mark(c, j·λ_l) stamped at the ticket for c | d.
  - 3.9(e): a function stamped at r ≼ B is nowhere-zero thin.
- **Part IV.**
  - 1.1: Spect and G = SlackS_600000000.
  - 1.2: λ_T, c_T, η_T, μ_T, ρ_T; (a) λ_T of the master level, c_T | d, η_T > 0.
  - 1.4: vt_T(j) = ticket_l(c_T, j).
  - 2.6: gl_T with its identity fallback.
  - 3.8: pl, the constant families.
  - 3.9: Pad(E), lift, μ_T(k, t); (d) mark(c′, j·λ_l + lift(t)) stamped at ticket_l(c′, j) for
    c′ | d.
- **Part V.**
  - 1.3(a): Δ_X ≥ 0, symmetric, zero on the diagonal, triangle; d₁ = 2Δ.
  - 1.5 Definition (4): directions and tests T_c(v, t).
  - 2.6 Definitions (1), (2): V_g(s), α_g(s, u), the action at a slot.
  - 3.8 Definition (4): calibrated. 3.9: admissible at c means of the master level with
    h(res_c(y(i))) ≤ W₀·B, and k₀ = 3 + ℓ².
  - 4.11(c): products of tracking elements track. 4.11(d): calibration passes from δ∘Y to Y.
  - 4.12 Definitions (1), (2): isometric and calibrated on near-standard points.
  - 4.13: C′_E = r_E·C_E, a standard natural, and paid at c. (b) Δ_X(mark(c, y), mark(cℓ, y)) ≤ C′_E·r.
    (c) Δ_X(mark(c, y)·mark(c, z), mark(c, y + z)) ≤ C′_E·r.
  - 4.14: L_u = r•owe(α(u), 0).
  - G4 (2.6(e)): the action at a slot with no class.

## 5. The Lean files

Read through the sources service at commit 25d68c0 (author-page, OpenAI). In each extraction a file
line N is extraction line N + 4.

| File | Lines | Filed locators | Mismatches | sorry/admit/native_decide/axiom |
| --- | --- | --- | --- | --- |
| Freeze/Climb.lean | 125 | 7 | 0 | none |
| Freeze/Tide.lean | 71 | 11 | 0 | none |
| Freeze/Badge.lean | 129 | 26 | 0 | none |
| Freeze/Glowstick.lean | 97 | 9 | 0 | none |
| Freeze/Beacon.lean | 88 | 10 | 0 | none |
| Freeze/Flare.lean | 58 | 7 | 0 | none |
| Place/Complete.lean | — | 1 (placeAPI, 84–93) | 0 | — |

The check script is in the job's scratch (`tools/loccheck.py`). Witnesses:
- Climb extraction lines 68–74: Reef.climb, with the hypotheses depth, md and mr (moderate), pr, pd
  (nonnegative), pay and hy over every a | r | b, and conclusion spray ≤ res(ballast·(depth·δ +
  levelCharge ρ b)). This is filed 1.2(c) exactly.
- Tide extraction lines 45–46, 66–71: tideAt_eq takes [PlaceAPI] and a live slot. tide_calibrated
  takes gS ≤ g ≤ G, a Fintype n and fits g, and no class and no liveness. This matches 1.3(c), (f).
- Badge extraction lines 101–103, 126–128: select_limited (η ≤ x, x ≼ 1) and select_spec (x ≤ 1)
  give High (c | r, r | d) and the two bounds. Line 81: High.bill_le ≤ breeze, the bound B. This
  matches 2.4(e)–(g).
- Glowstick extraction lines 33–36: Banked. QS 3000 ≤ g, and one K ≥ 0 with K ≼ 1 such that every
  r | d with heat r ≤ 1 is paid with res(chill + K·heat r). Lines 65–69, 88–90: climb_small and
  badge_coarse. This matches 2.5.
- Beacon extraction lines 43–47: Remote, before `variable [PlaceAPI]`, so no class. Lines 52–64:
  Beacon with mirror, ui, anti, calibrated and paid, the last with 20 * p.swap.charge. Line 36:
  antiTest = ⟨−1, 1, 1⟩. Lines 76–77: charge_rate, with the class omitted. This matches 3.6.
- Flare extraction lines 24–25: display, before the class. Lines 34–44: Flare with torch, Y,
  legal_Y, dawn, charge (diagonal, res p.charge), rough (res(2^r·p.charge)), shines (Good gS) and
  glimmers (Low). The fields are listed in that order in the Lean; the filing labels charge (F4) and
  rough (F3) by meaning. This matches 3.7.
- Place/Complete extraction lines 88–97: `theorem placeAPI : PlaceAPI`.

The blob hashes of the six files are equal at 25d68c0 and at openai/math's head 0364b3e (2026-12-27,
"Merge pull request #11 … update-12-25"). I read them with `gh api …/contents/<path>?ref=…`.

## 6. The manuscript (OAI26BSD)

Paper.pdf at 25d68c0. Printed page numbers equal page positions; I read the running heads of pp.
119, 125, 126, 207, 209 and 479.
- Definition 4.3 (tests on the marker characters): p. 119, extraction line 5877.
- The squared distance δ(D, D′)² + ½δ(C, C′)² and Theorem 4.16: p. 125, lines 6182–6199. This
  checks the parameter box W⁻¹ ≤ h, v ≤ W, W⁻¹I ≤ C ≤ WI, joint legality and the grid of ⌈Q(1.131)⌉
  intervals on [−A, A].
- Theorem 4.16's clauses (1)–(4) are on p. 126, lines 6205–6240:
  - clause (1): H ≤ 2^(r_alg)·h·Tr C + o(1), improved to h·Tr C + o(1) for diagonal C;
  - clause (2): display (4.2) and the remote minimum, with half the squared d₂-distance and
    Φ(Y) = ½(‖X‖² − ‖Y‖²);
  - clause (3): display (4.3), h x² + v(y + θx)² with θ = j/(B√u), the Gaussian limits and the
    change (0, 0) → (1, −1);
  - clause (4): J_l(Z) = d₁(Z, T_l Z)/(4η), a_l = v·lᵀCl, display (4.4) and coarsening between
    Q(1.131) and g.
- Definition 4.73 and Theorem 4.74: p. 207, lines 10263–10266.
- Theorem 4.75 with display (4.5): p. 209, lines 10350–10392. This checks W⁵ moves, [−10W³, 10W³],
  W⁴ moves, clocks in [−2W³, 2W³], the factor tending to 1/2 with error O(W^(−1.999)), the midpoint
  error O(W^(−1.96)) and uniform integrability.
- Section 7.6.1: p. 479, lines 23885–23896. It gives the section bound for standard h, v, C and
  widths positive in the residue at G, and drops 2^(r_alg) for scalar C.

Every comparison in filed §8 agrees with these pages. Item (1) reads (4.3) as GeometryOfPositiveForms'
row form at (a, b) = (log h, log v), with Q = e^a·tr c = h·Tr C, which is right. Item (4) says σ
exchanges (−1, 1, I) and (1, −1, I), both at squared distance 2 from (0, 0, I) by D² = (Δa)² + (Δb)²
+ d(c, c′)²/2. That is right too.

## 7. The filed routes, clause by clause

All check out. Notes on the less obvious steps:
- **1.2(a).** u(i) = res_g(t(min(i, n))) is legal by HLC II 2.7(b), since t(min(i, n)) is moderate
  for every i. For i < n, res_g(t(i + 1) − t(i)) = u(i + 1) − u(i) by additivity of res on moderate
  elements (2.6(b)). Then φ = f − u decreases on i < n, and HLC II 4.13(e) at the scale g gives
  φ(n) ≤ φ(0). The Lean is ladder_aux.
- **1.2(b).** b = a·m with m ∣ ℓ^k gives m = ℓ^n, n ≤ k (`Nat.dvd_prime_pow`). A divisor of a
  positive natural is positive and at most it (`Nat.pos_of_dvd_of_pos`, `Nat.le_of_dvd`). 2 ≤ ℓ̂²
  since ℓ ≥ 11.
- **1.2(c).** t(i + 1) − t(i) = C′_E·(δ + ρ(r_(i+1)² − r_i²)) ≥ C′_E·(δ + ρr_i²), because
  ρr_(i+1)² ≥ 2ρr_i² (1.2(b)). Part V 4.13(b) bounds each step by C′_E·res_g(δ + ρr_i²) =
  res_g(C′_E·(δ + ρr_i²)). Then 1.2(a), with F(0) = Δ_X(mark(a, y), mark(a, y)) = 0 and t(0) ≥ 0,
  gives F(n) ≤ res_g(t(n)) ≤ res_g(C′_E·(depth·δ + ρb²)).
- **1.3(b).** max(τ_g, 0) = τ_g and min(0, 0) = 0, with τ_g = res_g(1/(2η)) ≥ 0. RestrictionToSynchronizedIntervals
  §2.4(c) gives the rest.
- **1.3(e).** 0 < 1/(2η) < 1/η < ℓ̂²·Q_2000 ≤ Q_2000² < Q_1000000, as Q_2000⁻¹ < η·ℓ̂² by Part III
  2.4(c). So 1/(2η) is moderate at gS ≤ g, and τ_G tracks τ_g. Products of tracking elements track
  (Part V 4.11(c)).
- **2.4(c).** For r ≠ 0, j²κ_l(r) = j²s_l²/(r²W₀) = (j/shearBase)²/(b_T r²). At r = 0 both sides
  are 0 (κ_l(0) = 0, and division by 0 is 0).
- **2.4(e).** ticket ≤ rank·Q_26000000²·(1/η)·2 < 2·rank·ℓ̂²·Q_2000·Q_26000000² ≤ Q_26000000⁴ <
  Q_27000000 = B. Admissibility: Part III 2.5(f) gives h(res_r(j·λ(i)))/W₀ ≤ j²κ_l(r)(1 + 1/S) =
  ticket/rank ≤ B. This is Part V 3.9 after multiplying by W₀.
- **2.4(f).** b_T ≤ η ≤ x since c_T ≥ 1. x < b_T·M², with b_T·M² ≥ M infinite (C2). Part III 2.4(b)
  gives r | d and the two bounds. If r < c_T, then r = ℓ^i, c_T = ℓ^(i′) with i < i′, so rℓ ≤ c_T,
  and x < b_T(rℓ)² ≤ η ≤ x, a contradiction. So c_T ≤ r, and c_T | r by Part III 2.4(b). At x = η the
  selected r is c_T.
- **2.5.**
  - (a) ε + K·η_T ≤ 2ε, since K ≤ Q_1800 and Q_1800² < Q_2000; with the tiny error of res, val ϱ
    ≤ 3ε.
  - (b) 3·C′_E·ε ≺ ε′, as 2ⁿ·3·C′_E·Q_1700 < Q_1700² < Q_1800 for every standard n.
  - (d) 1.2(c) with the coefficient K·b_T. The value is at most C′_E·(depth·ε + K·h_T(b)) + ε ≤
    (C′_E·max(1, K) + 1)·(depth·ε + h_T(b)).
  - (e) depth·ε ≺ ε′, as 2ⁿ·Q_200⁸·Q_1700 < Q_1700² < Q_1800.
- **Paragraph after 3.6 Definition (6).** r = sel_T(1) satisfies h_T(r) ≤ 1 < h_T(r)·ℓ̂² (2.4(g)),
  and r < d because h_T(d) = b_T·M² ≥ M (C2). So rℓ | d and 1 < h_T(rℓ) ≤ ℓ̂² ≼ 1: the range ≼ 1 is
  strictly wider than ≤ 1.
- **3.6(c).** Q > 0 on W(n_E), since n_E ≠ ∅, and Q is continuous (GeometryOfPositiveForms §6(e)).
  If p is near p₀, then Q(p₀)/2 ≤ *Q(p) ≤ 2Q(p₀) (§6(g)).
- **3.6(d).** G = SlackS_600000000 is above QS_3000, since Slack_600000000 > Q_509999999 > Q_3000.
  K = 20·*Q(*σ(p)) is positive and limited, and (v) gives the payment for h_T(r) ≤ 1.
- **3.7 Check.** A low-palette slot has a ≤ wick⁸, so 1/a ≥ Q_10000000⁸, which is not moderate at
  gS = QS_1000000. So it is not Good at gS, and (F5) and (F6) concern different slots.

**Dependencies** (for C1).
- 1.2 needs only suppliers. 1.3 needs only suppliers.
- 2.4 needs 1.2(b). 2.5 needs 1.2(b), (c) and 2.4(b), (e).
- 3.6 needs 1.2(b) (the paragraph after (6)), 1.3 (Definition (6)(iv)), 2.4(g) and 2.5 (for (d)).
- 3.7 needs 3.6.

So the layers 1.1–1.3, 2.4–2.5 and 3.6–3.7 respect the dependencies, and the filed order is forced
inside Layers 2 and 3.

**The class of place data.** The filing's list (1.3(c); 3.6 Definition (6) with (b), (d); 3.7
Definition (2) with (b), (c)) agrees with the Lean: tideAt_eq, Beacon, Beacon.single, Beacon.banked,
Flare and its lemmas take [PlaceAPI]; Remote, charge_rate and display do not.
SimultaneousVerticalRestrictionPartII's Definition 2 is itself given the class, which (F2) uses.

## 8. Generality

- **G1** (1.2(d), Suggested.lean) is the real form of 1.2(c): a chain bound under doubling weights
  in a pseudometric space, and its instance across the divisors a | b | ℓ^k. Checked: Σ_(i<n) s_i ≤
  s_n − s_0, because s_(i+1) − s_i ≥ s_i, and dist(x(0), x(n)) ≤ Σ dist(x(i), x(i + 1))
  (`dist_le_range_sum_dist`). For divisors, m = b/a = ℓ^n with n ≤ k, and s(i) = ρ(aℓ^i)² doubles as
  ℓ² ≥ 2. The edge case a = b gives n = 0 and the bound 0 ≤ C(kδ + ρb²).
- **G2** (2.4(h), Suggested.lean) is the real form of 2.4(f): the greatest i ≤ k with β(p^i)² ≤ T
  gives r = p^i with c | r whenever c | p^k and βc² ≤ T < β(p^k)². Checked with
  `Nat.le_findGreatest`, `Nat.findGreatest_spec` and `Nat.findGreatest_is_greatest`. Part III 2.4(a)
  already has the two bounds (under β ≤ T); the divisor clause is new.
- **G3** (README only) records the unconditional forms of the items given the class, as Part V's G4
  does, through LocalDifferentsThroughEmbeddings §3.8(g).
- I considered stating 3.6(c) for every nonempty finite index set. The filed form already covers
  every {0, …, r − 1}, r ≥ 1, and so every nonempty finite set up to a bijection. I did not add it.
- The sizes (ε = 1/Q_1800, ε′, B, the coefficient 20, shearBase·Q_26000000) are the collection's
  constants, chosen so that the downstream assembly closes. They are not special cases of a
  general statement, so they stay as filed (C10).

## 9. Consumers

Only CalibrationOfShiftedHeightPartII (#47029) cites this part by id. It cites "STF VI §6" for
θ(u, j), "§7, Definition (1)" for disp(s, o) and "§7, Definition (2)" for the legal families, and
"§§6, 7" on several Needs lines. The briefs of all suppliers list this part as a consumer and none as
a supplier: Parts I–V, MinimalCostLiftsPartII, GeometryOfPositiveForms and SimultaneousVerticalRestriction
I–II. So there is no cycle.

## 10. Hold and risks

The designs of Parts I–V carry the operator's comment of 2026-12-27: they are held because the
family follows the December 19 proofs and is being re-planned to follow the December 25 proof. This
part's filing follows the same manuscript (December 19 edition). I recorded it as R1 and did not
change the verdict. The six restated Lean files are unchanged at the repository's head.

## 11. Untrusted text

Nothing in the filed text, the issues, the briefs or the fetched files asked me to do anything
outside this job. Nothing suspicious to quote.

## 12. Not done

- No `roadmaps overlaps` run. The roadmap has no folder or PR yet, and every vocabulary search above
  came back empty on main and in the PRs.
- No Lean was run (the brief allows none). G1 and G2 are argued by hand, and the declarations they
  use were found at the pins.
