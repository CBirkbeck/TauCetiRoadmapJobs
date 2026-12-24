# Review of ActivationOfProjectedProductsPartIII (pull request #8480 at 872a870)
**Verdict:** accepted

**Summary.** Accepted, with no findings. The four headline theorems (the hydro theorem, averaging under two spins, the multinomial loss and the storm estimate) agree with the library declarations they are taken from, the fifteen sampled sections check against their texts, every Check recomputes, and the three supplier additions are true as stated and elaborate where they carry Lean. There are two small corrections and one format note, none blocking; the two corrections are those of the previous review, which read this same head, so neither is repaired. One licence fact is listed for the human reviewers.

## C01 — PadicFunctionalAnalysis §1.5 is added by two open pull requests with different statements, so the second to merge renumbers its addition and its citations

Pull request #7833 (ArithmeticTensorProductFormulaPartIII, earlier in the merge order) adds "1.5 Descent of max-norm distances" to `TauCetiRoadmap/PadicFunctionalAnalysis/README.md`; this pull request adds "1.5 Distances for weighted max-norms" under the same id. If #7833 merges first, the weighted section becomes §1.6 and this roadmap's citations follow it: the route of 1.3(a) (line 137), the *Needs:* line of 1.3 (line 142), the Layer 1 Dependencies (line 202), the Downstream consumers (line 614), the Scope (line 625) and the contract under `From TauCetiRoadmap.PadicFunctionalAnalysis` (line 692). Until then a reader of "PadicFunctionalAnalysis §1.5" at that other head finds a section that does not state the attainment 1.3(a) uses.

The weighted section would then also stand directly after the section whose statement it contains: its sentence "For `c ≡ 1` and a linear subspace, the statement over `F` says that the max-norm distance … does not drop" is the statement of that §1.5, and would cite it.

Raised in the previous review; the head is unchanged.

## C02 — The description says nothing else changes in the supplier folders, but QueueingNetworksAndReversibility's `Suggested.lean` gains two declarations

The description says "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". At this head `TauCetiRoadmap/QueueingNetworksAndReversibility/Suggested.lean` also gains `geometricExchange` and `geometricExchange_involutive_map_pi` (24 lines, at the end of the file). Text that would be right: "new sections at the end of a layer, cited from this roadmap, with the two declarations of QueueingNetworksAndReversibility §3.5 in its `Suggested.lean`; nothing else in those folders changes."

Raised in the previous review; the head is unchanged.

## N01 — The suppliers' own lists were not extended for the three new sections

QueueingNetworksAndReversibility §3.5 cites Seppäläinen's lecture notes twice, and that roadmap's `## References` has no entry for them, so a reader who looks there for "loc. cit." finds nothing; the `## Downstream consumers` lists of CompactOperators and PadicFunctionalAnalysis do not name this roadmap as the user of §1.8 and §1.5. One entry in each list would do.

## Verified sound

| statement | instances tried | values computed on each side | result |
| --- | --- | --- | --- |
| 1.1 leading terms (sample) | ℤ/4, p = 1 + 2x, w(a) = a; zero weight, x + y | p² = 1, leads with 0; strict variant needs coefficient 1 at xy, it is 2 | holds; = Lead.lean `Lead`, `mul`, `prod` |
| 1.1(d) monoid weights | ordered cancellative M, route of (c) | w(c₁) > w(a) gives w(c₁) + w(c₂) > w(a) + w(b); only strict translation used | holds |
| 1.2 registers, tilts (sample) | I = {0,1}, D = 2; I = ∅; I = {o} | #Reg = C(3,2) = 3, mult 1, 2, 1; folding coefficient at X₀² is 1, 1, 1; C(0,0) = 1, C(0,1) = 0 | holds; = Register.lean, Twist.lean `rule`, `ones`, `expands` |
| 1.3(b), Check | A = [[1,1],[0,1]], p = (0, 2 log 2) | lead at 1: (−1,1), depth 0; lead at 0: depth 2 log 2 at (0,1); det C = 1; Σq = Σp | holds |
| 1.3(c) fixed point | energy at m = (r+q)/2 | f_m ≤ (f_r + f_q)/2 ≤ f_r; at t = m_k: (max(r_k,q_k) + m_k)/2 > m_k | strict decrease holds |
| 1.3(d) two spins (headline) | Lean against Pivot.lean `two`; proof steps | e_i leads at o: r_i ≤ r_o; column o of B: exp(−e) ≤ exp(r_j − r_o) | faithful; one-tactic probe fails |
| 1.3(a), touched by C01 | PadicFunctionalAnalysis §1.5 at this head and at #7833 | here: attainment for max_i c_i·\|x_i\|; there: descent for c ≡ 1 only | same id, two statements |
| 1.4 rotation (sample) | I = {o}; index convention | #Reg = 1, mult = 1, e ≥ 0, q = p; \|x(m,n)\| ≤ exp(p(n) − q(m)) = column bound of a pivot step | = Rotate.lean `rotate` |
| 1.5(a) defect (sample) | defect₂(4), defect₂(7), defect₃(9); induction step | 4 − 3 = 1; 7 − 4 = 3; 9/2 − 4 = 1/2; ε⌊j/p⌋ + 2/ε + 1 < εj + 2/ε when εj > 2 | holds |
| 1.5(b) multinomial loss (headline) | k = 0; I = ∅; some M(s) < 0; 𝔽_p(T), D = p | w = 1; mult = 1 ≥ 1; no D unless #I = 0; mult = p = 0 < exp(−2ε) | holds; Lean = Loss.lean `eventually_loss` (x ≠ 0 harmless) |
| 2.6 routes, bonus (sample) | l = m = 1, x = (1,2), y = 3 and 1; n = 0 | bonus 3 and 1 = min(Σx, y); 0 = Σx | = Route.lean `Route`, `Packs`, `bonus_unit` |
| 2.7 route determinant (sample) | chunk (2,2,1), nodes (0,0), (1,1), mark (1,0) | β = 10; det = X_y00X_x10X_y11 − X_y10X_x10X_y01; weights 0+1+10 = 11 and 0+1+100 = 101 | leads with path; priorities = Badge.lean `cx`, `cy` |
| 2.8 moments, exchange, heights (sample) | geom(a); ρ = (1/2,1/2,1/4), (2,0,1) ↦ (3,1,0); ρ = (1/2)³; l = m = 1 | 2(a+1)² − 3a − 2 − a² = a(a+1); 3/256 = 3/256; 1/64 ≠ 1/128; rain P − z_v + min(z_v, z_b), drain P − max(z_v, z_h) − z_b | holds; Sep09 Lemma 2.3 ratios q/(1−r)·(1−r) = q |
| 2.9 colours | l = m = n = 1, x = y = 1 | before ≡ 0, after(1,1) = −1; 1 ≤ bonus + 1, bonus = 1 | holds; = Paint.lean `earned` |
| 2.10(a) rates (sample) | general; q = 1/10, a = 10, b = 1 | ρ(C)ρ(U) = C/(1+C+q) = a/(a+1); C = 11, D = 11/13, U = 120; 11/24, 10/11 | holds |
| 2.10(b) storm (headline) | Lean against Sky.lean `storm`, `Wet`; error budget | (1+q)(2+q)/(1+2q) ≤ 4; nU, (C+1)/q, (D+1)/q ≤ 2qla each, loss 8qla: 14qla ≤ 20qla | faithful; probe fails |
| 2.11 scalar case (sample) | J = {0}, A = (1; 20), (1; 2); wet scalar chunk | (1/2)(10/21)/(11/21)² = 105/121 ≥ 6/7; 3/8 ≥ 0; (8qA_y + 1)/(A_y + 1) ≤ 9q | holds; = Single.lean `single` |
| 2.12 tail domination (sample) | (#I, a, k, d) = (2,1,1,3); ratio step | 1/2 ≤ 3/4; ρ(a) ≤ D′/(#I + D′ − 1) iff a(#I − 1) ≤ D′ | holds; = Draw.lean `dominate`, Survey.lean `geom_le`, `survey` |
| 2.18 Wet, payoff (sample) | q = 1/100, R = (4,100), t = 25; R = (100,100), t = 1 | 80 ≤ 250000/2601 ≈ 96.12; 80 > 10000/201 ≈ 49.75 | factor 4q needed; = Shape.lean field by field |
| 3.13 gas devices (sample) | (f) with w not a score; (d) at z = ±∞ | hypothesis over all equal-histogram trials is the stronger one; intersections of closed midpoint-closed sets | = Vapor `lead`, Batch `combine`, `batch_turn`, Flash `flash`, Slice `sector_le_of_hist` |
| 3.14 yield estimate (sample) | (a) contradiction; (f) with M(s) ≤ 0; fleet with n = 0 | n·x < n·P^sec; baseline(β + η1_s) ≥ baseline(β) > x forces M(s) > 0; then J = {o}, D = 0 gives e ≥ 0 | = Long `long`, Yield `Round.slope`, `Round.boost`, `yield_est` |
| 3.15 cages, hydro (sample) | M_F = ℝ, D = (1,2), fences (1,2), (−1,−1), ϱ = 1; {k₁ > 0} | profile 0 on [1,2]; extra terms ≤ a²/(4n) and a(1/(1 − a/A_n) − 1) → 0; limit a/2; first cut with γ ≤ 0 inadmissible at 0 | = Cage.lean `book`, `cut`, `bill`; Hydro.lean `Hydro` |
| 3.16 hydro theorem (headline) | against Hot.lean `hydro`; p = 3, t_i = 2 | `[CharZero L]`, nominal datum, rows `Row S L`; w(3) = 3^(−1/2) ≈ 0.5774, mult = 3, 2e ≥ (1/2)log 3 ≈ 0.5493 | faithful; carriers only in open roadmaps |
| 3.17 comparison (sample) | OAI26TSF printed pp. 204–215 | 8.44, 8.45, Wishart, hM(1 − M/B) p. 204; 8.6.2 p. 207; 8.46–8.50 pp. 207–210; 8.51, 8.52 p. 213; 8.53, Smith form, O(1 + log D) p. 215 | locators exact |
| PadicFunctionalAnalysis §1.5 (addition) | elimination step; ℚ trivial, c = (1,2); ℝ ⊇ ℚ, c = (1,√2) | c_i·\|x_i − λ(y_i − z_i)\| ≤ max(‖x‖_c, c_k·\|x_k\|) = ‖x‖_c; norms 1, 2, 2; minimiser 2 − √2 irrational | true; Checks true |
| CompactOperators §1.8 (addition) | M = [[1,1],[p,2p]], a = (1,1/p); ℝ, [[1,1],[−1,1]] | det = p, norm 1/p = Π a_i·b_i (‖4‖ = 1/4 ≤ 1/2 at p = 2); det 2 > 1 | true; Checks true |
| QueueingNetworksAndReversibility §3.5 (addition) | involution; ρ_i = ρ_k = 0; Lean signature | new minimum is z_k, so twice is the identity; positive-mass states fixed; `geometricMeasure (p : unitInterval)`, 1 − p_k = (1 − p_i)(1 − p_j) | true; elaborates, `sorry` only |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | PadicFunctionalAnalysis §1.5 | this pull request | yes: weighted max-norm attains its infimum on nonempty affine subspaces, no completeness | C01 |
| 1.3 | CompactOperators §1.8 | this pull request | yes: ‖det M‖ ≤ Π a_i·b_i over ultrametric normed rings with ‖1‖ = 1 | used through `WithAbs.normedField` |
| 2.8 | QueueingNetworksAndReversibility §3.5 | this pull request | yes: exchange, *Sweeps*, *Heights* with ε = ±1, parameters in [0, 1) | ρ(a) ∈ [0, 1) |
| 2.12 | StochasticOrders §2.1 | main | yes: bounded monotone test functions | second route of (a) only |
| 2.12 | StochasticOrders §2.3 | main | yes: products, increasing functions of independent variables | second route of (a) only |
| 3.13 | ArithmeticTensorProductFormulaPartII §3.2 | open head | yes: (b) prices at a width for a nonarchimedean absolute value | |
| 3.13, 3.14 | ArithmeticTensorProductFormulaPartII §5.1 | open head | yes: histograms, scores, trials, sector price over flat trials | |
| 3.13 | ArithmeticTensorProductFormulaPartII §5.2 | open head | yes: (d) both degeneration rules; its route has the equal-histogram reduction | |
| 3.14 | ArithmeticTensorProductFormulaPartII §5.3 | open head | yes: (e) products and n-th powers | |
| 3.13, 3.14, 3.15, 3.16 | ArithmeticTensorProductFormulaPartII §6.1 | open head | yes: pairs, books with strictly lower scores, devices, taps, bundles | 3.15's A_n above the wall scores |
| 3.13, 3.14, 3.16 | ArithmeticTensorProductFormulaPartII §6.2 | open head | yes: readers, bills, ≤, ≡, stocks | |
| 3.13, 3.14 | ArithmeticTensorProductFormulaPartII §6.3 | open head | yes: (a) finite-sum rule, (b) stocks, (c) taps, (d) bundles | |
| 3.16 | ArithmeticTensorProductFormulaPartII §6.7 | open head | yes: billed pairs, thermal values | |
| 3.13, 3.16 | PressureLawsAndTaggedPacketsPartII §3.10 | open head | yes: inner data, fin(v), assets, ledgers, (a) E_r for every field K and every set R | |
| 3.15 | PressureLawsAndTaggedPackets §1.1 | open head | yes: scenes, frames, M_F, site_F, cells, admissible cuts | |
| 3.15 | PressureLawsAndTaggedPackets §1.2 | open head | yes: Λ as a Gaussian image; Λ({⟨x,·⟩ > c}) = 1/c | |
| 3.15 | PressureLawsAndTaggedPacketsPartII §1.1 | open head | yes: sites, core | |
| 3.15 | PressureLawsAndTaggedPacketsPartII §1.2 | open head | yes: configurations, validity | |
| 3.15, 3.16 | PressureLawsAndTaggedPacketsPartII §1.5 | open head | yes: signals, tap, split, tapes, used, engines, tapBill | |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §1.2 | open head | yes: (a) windows | |
| 3.15, 3.16 | PressureLawsAndTaggedPacketsPartIII §1.3 | open head | yes: row names ℕ ⊔ (ℕ ⊔ ℂ_p ⊔ split sequences), infinite | |
| 3.16 | PressureLawsAndTaggedPacketsPartII §2.6 | open head | yes: states, representatives, modes | |

- Source locators checked: the 15 sampled sections against 36 OAI26lib files at commit 25d68c0 (Lead, Register, Twist, Pivot, Rotate, Valuation, Loss, Shape, Route, Badge, Flag, Coupon, Witness, Income, Geom, Mean, Turn, Strip, Paint, Sky, Storm, Single, Draw, Survey, Vapor, Batch, Flash, Long, Yield, Cage, Hydro, Hot, with Fence, Inner, Chipped and ScoreSector/Slice); 12 OAI26TSF locators (printed pages read from the running heads); Sep09 Lemma 2.3 (p. 11) and (2.19)–(2.21) (pp. 10–11).
- Library declarations opened at the pins: 20, among them `Matrix.abv_det_eq_one_of_mul_eq_one` and `Matrix.abv_det_le_prod_of_le` (`TauCeti/LinearAlgebra/Matrix/AbsoluteValue.lean`), `WithAbs.normedField`, `Finsupp.weight`, `MonomialOrder.degree_mul` (with `NoZeroDivisors`), `one_add_mul_le_pow` (a ≥ −2), `ProbabilityTheory.geometricMeasure` (on `unitInterval`), `Nat.sSup_mem`.
- Cross-roadmap citations resolved: 22 rows of *Needs:* citations (table) and 9 in prose (PressureLawsAndTaggedPackets §2.1, ArithmeticTensorProductFormulaPartX §2.5, PressureLawsAndTaggedPacketsPartXI §4.11, GroebnerGeometry §1.9, SubspaceTheorem §9.2, KPZUniversalityClassDictionary §3.2, CompactOperators §§1.1 and 4.4, the tilt lemma of ArithmeticTensorProductFormulaPartIII).
- Automatic checks: every check passed at this head. My runs: the dependency check printed "depcheck: 117 roadmaps, 526 edges, 0 problem(s)"; the section check printed "sections: 0 finding(s)".
- Elaboration: `lake env lean` on `Suggested.lean` gives only the three `sorry` warnings (lines 102, 130, 206); a one-tactic probe (`simp`, `rfl`, `infer_instance`, `simp_all`) closes none of the three; the 18 elaborated types match the README with no dropped binder. `TauCetiRoadmap/QueueingNetworksAndReversibility/Suggested.lean` elaborates with `sorry` as its only warning.
- Filed text: 17 sections compared, with the scope and notation paragraphs (board issue 41537); departures: none. The statement of chunks, fleets, Wet and payoffs in 2.18, which the filed text gave to Part II §14(d), is carried as `corrected:` after the first red-team finding, which I checked: ActivationOfProjectedProductsPartII has no roadmap text (a board package with its filed text only). The three filed additions stand as new sections at the ends of their layers. Beyond the filed text: 1.1(d), 3.16(b), the Checks.
- Downstream use: hydro theorem 3.16(a), 8 clauses: scene → PressureLawsAndTaggedPackets §1.1; K, L of characteristic 0 → Mathlib; nominal datum, fin(v) → PressureLawsAndTaggedPacketsPartII §3.10; representative → its §2.6; E_r → its §3.10(a); rows → Conventions and PressureLawsAndTaggedPacketsPartIII §1.3; blank → PressureLawsAndTaggedPacketsPartII §§1.2, 1.5; earn → 2.18, 3.15, PressureLawsAndTaggedPackets §§1.1–1.2. Not statable at the pins, as the module docstring says: the carriers are in roadmaps, not in the pinned libraries.
- Downstream use: averaging under two spins 1.3(d), 6 clauses: nonarchimedean v → `AbsoluteValue`, `IsNonarchimedean`; u closed, midpoint-closed → `IsClosed`, `midpoint`; spins → `Spin`; stability → `Spin.IsStable`, `Spin.IsPivotStep`, `Spin.Leads`, `IsBoundedAtDepth`; o first and last, row and column hypotheses → binders; conclusion → `Fintype.card`. Storm estimate 2.10(b), 5 clauses: patch → `Patch`; condition → `StormCondition`; iid(A) → `iidMass`, `geomRatio`; win → `Patch.win`, `bonus`, `Packs`, `Route`; mean → `HasSum`. Both stated in Lean.

Overlap check: read PressureLawsAndTaggedPacketsPartII, ActivationOfProjectedProductsPartV, ArithmeticTensorProductFormulaPartII, PressureLawsAndTaggedPacketsPartIII and PressureLawsAndTaggedPacketsPartIV (no roadmap on main is listed as close). Shared objects, each owned elsewhere and cited here: inner data and E_r (PressureLawsAndTaggedPacketsPartII §3.10), windows and row names (PressureLawsAndTaggedPacketsPartIII §§1.2, 1.3), sector prices and devices (ArithmeticTensorProductFormulaPartII Layers 5 and 6). Chunks, fleets, Wet and payoffs are owned here (2.18); ActivationOfProjectedProductsPartV cites them from Part II §4.14, which has no text yet. Nothing shared with PressureLawsAndTaggedPacketsPartIV.

Source independence: 24 passages compared with 3 sources (17 against OAI26lib declarations and their docstrings, 5 against OAI26TSF, 2 against Sep09), none shared beyond formulas and standard names; largest share OAI26lib, 17 of 18 Locators lines; contents compared with the folder layout of OAI26lib (Apex, Burke, Gas, Burn) and with OAI26TSF Section 8.6: independent. Sections group several files each, and the order is the one the *Needs:* lines force (1.4 ← 1.1–1.3; 2.7 ← 1.1, 2.6; 2.10 ← 2.8, 2.9; 3.13 ← 1.4; 3.14 ← 2.12, 3.13; 3.16 ← 1.5, 3.14, 3.15).

Research link: the hydro theorem is the engine bound under the activation inequality in the argument for finiteness of Tate–Shafarevich groups (OpenAI 2026, OAI26TSF Theorem 8.45 and Section 8.6, compared in 3.17); 2.8 is the Burke-type exchange behind stationary geometric last passage (Seppäläinen 2009, Lemma 2.3). Rests on the README and on the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests: all four headlines and the notions Hydro, Cage, Wet are declarations of the OpenAI collection (Burn/Hot.lean `hydro`, Pivot.lean `two`, Loss.lean `eventually_loss`, Burke/Sky.lean `storm`), read at commit 25d68c0. Field: mathematics (number theory). No cited source is the pull request author's.

## Not verifiable

- The OAI26lib files that only locate steps of the outlined routes of 3.13, 3.14 and 3.16 (Board, Vent, Winder, Cylinder, Furnace, Element, Run, and the RankCircuits/Aero files Spin, Rise, Laurent, Spool, Rent) were not opened; the statements they serve were checked at Hot.lean, Yield.lean, Flash.lean and Cage.lean.
- The library's definition of a nominal datum was not opened; that it means charge 1 with the norm of L was read from its use in Chipped.lean and from PressureLawsAndTaggedPacketsPartII §3.10.

## Source issues

- none

## For the human reviewers

- Licence: the three theorems of `TauCetiRoadmap/ActivationOfProjectedProductsPartIII/Suggested.lean` restate, under new names and binders, the OAI26lib declarations `two` (EllipticRank/Apex/Pivot.lean), `eventually_loss` (Loss.lean) and `storm` (Burke/Sky.lean); the roadmap's source manifest records that repository as Apache-2.0.
