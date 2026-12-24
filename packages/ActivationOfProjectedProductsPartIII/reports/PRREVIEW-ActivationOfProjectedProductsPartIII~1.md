# Review of ActivationOfProjectedProductsPartIII (pull request #8480 at 872a870)
**Verdict:** accepted

**Summary.** Accepted, with no findings. The four headline theorems (the hydro theorem, averaging under two spins, the multinomial loss and the storm estimate) agree with the library declarations they restate. Every sampled locator checks against its text, every Check and worked example recomputes, and the three statements in `Suggested.lean` elaborate and say what the README says. There are two small corrections and no format notes, none blocking: another open pull request also adds a PadicFunctionalAnalysis §1.5, and the description does not mention the declarations added to QueueingNetworksAndReversibility's `Suggested.lean`. One licence fact is listed for the human reviewers.

## C01 — PadicFunctionalAnalysis §1.5 is also added, with a different statement, by the open ArithmeticTensorProductFormulaPartIII pull request, so whichever merges second renumbers its addition and its citations

Pull request #7833 adds "1.5 Descent of max-norm distances" to `TauCetiRoadmap/PadicFunctionalAnalysis/README.md`. This pull request adds "1.5 Distances for weighted max-norms" under the same id. ArithmeticTensorProductFormulaPartIII comes earlier in the merge order. If it merges first, the weighted section becomes §1.6, and this roadmap's citations have to follow: 1.3(a) (line 137), the *Needs:* line of 1.3 (line 142), the Layer 1 Dependencies (line 202), the Downstream consumers (line 614), the Scope (line 625) and the contract under `From TauCetiRoadmap.PadicFunctionalAnalysis`.

## C02 — The description says nothing else changes in the supplier folders, but QueueingNetworksAndReversibility's `Suggested.lean` gains two declarations

The description says "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". At this head, `TauCetiRoadmap/QueueingNetworksAndReversibility/Suggested.lean` also gains `geometricExchange` and `geometricExchange_involutive_map_pi` (24 lines). Suggested wording: "new sections at the end of a layer, cited from this roadmap, with the declarations of QueueingNetworksAndReversibility §3.5 in its `Suggested.lean`; nothing else in those folders changes."

## Verified sound

| statement | instances tried | values computed on each side | result |
| --- | --- | --- | --- |
| 1.1(c) leading term of a product | ℤ/4, p = 1 + 2x, w(a) = a; zero weight, x + y | p² = 1 leads with 0; the strict variant would need coefficient 1 at xy, but it is 2 | holds; both Checks true |
| 1.1(d) monoid weights | linearly ordered cancellative M | x < y, z gives x + z ≤ y + z, and equality cancels to x = y; route of (c) needs only this | holds |
| 1.2 registers and tilts | I = {0,1}, D = 2; I = ∅; I = {o} | #Reg = C(3,2) = 3, mult 1, 2, 1; folding coefficient at X₀² is 1, 1, 1; C(0,0) = 1, C(0,1) = 0 | holds; agrees with Twist.lean `ones`, `expands` |
| 1.3(b) pivot step | A = [[1,1],[0,1]], wt(0) < wt(1), p = (0, 2 log 2) | lead at 1: (−1,1), depth 0; lead at 0: depth 2 log 2 at (0,1); q = (2 log 2, 0), det C = 1, Σq = Σp | holds |
| 1.3(b) fixed points | p = (2 log 2, 0) and (log 2, log 2) | ultrametric bounds 1 ≤ 4e^(−t), 1 ≤ 2e^(−t) give q = p in both | Check true |
| 1.3(d) two spins (headline) | Lean against Pivot.lean `two` | same hypotheses; midpoint ℝ x y = (x + y)/2; `IsStable` = `Stable`; e ≥ 0 forced by \|B\| ≤ 1 | faithful; one-tactic probe fails |
| 1.4 rotation | I = {o} | #Reg = 1, mult = 1, hypothesis asks e ≥ 0, q = p satisfies it | holds |
| 1.5(a) defect | defect₂(4), defect₂(7), defect₃(9) | 4 − 3 = 1; 7 − 4 = 3; 9/2 − 4 = 1/2: digit sums over p − 1 | holds |
| 1.5(b) multinomial loss (headline) | 𝔽_p(T) T-adic, D = p, m = (1, p−1); trivial v; I = ∅ | mult = p = 0 < e^(−2ε); w(n) = 1; D = 0 gives mult 1 ≥ 1 | Lean = Loss.lean `eventually_loss` (x ≠ 0 harmless) |
| 2.6 bonus | l = m = 1, x = (1,2), y = 3 and 1; n = 0 | bonus 3 and 1 = min(Σx, y); 0 = Σx | holds |
| 2.7(a) route determinant | chunk (2,2,1), nodes (0,0),(1,1), mark (1,0) | det = X_y00X_x10X_y11 − X_y10X_x10X_y01; weights 11 and 101 (β = 10) | leads with path |
| 2.8(a) moments | geom(1); identity (n − a)² | mean 1, variance 2; 2(a+1)² − (3+2a)a + a² − 2 = a(a+1) | holds |
| 2.8(b) exchange | ρ = (1/2,1/2,1/4), (2,0,1) ↦ (3,1,0); ρ = (1/2)³ | 3/256 = 3/256; 1/64 ≠ 1/128 | holds; rate condition needed |
| 2.8(d) heights | l = m = 1, rain and drain | rain: P − z(v) + min(z(v), z(b)); drain: P − max(z(v), z(h)) − z(b) | both recursions hold |
| 2.9 colours | l = m = n = 1, x = y = 1 | after(1,1) = −1; 1 ≤ bonus + 1 with bonus = 1 | holds |
| 2.10(a) rates | q = 1/10, a = 10, b = 1 | C = 11, D = 11/13, U = 120; 11/24 = ρ(11/13); 10/11 = ρ(10) | holds |
| 2.10(b) storm (headline) | Lean against Sky.lean `storm`; q = 1/10, 1/100 | Wet fields = `StormCondition`; factor −1, then 4/5; error terms ≤ 14qlna ≤ 20qlna | faithful; probe fails |
| 2.11(a) scalar case | J = {0}, A = (1; 20) and (1; 2) | mean 105/121 ≈ 0.8678 ≥ 6/7 ≈ 0.8571; 3/8 ≥ 0 | holds |
| 2.11(b) scalar branch | M ≤ 4qA(y), qA(y) ≥ 1 | (2M+1)/(A(y)+1) ≤ 9q ≤ 20q | holds |
| 2.12(b) survey | (\|I\|,a,k,d) = (2,1,1,3), (2,2,3,7), (3,1,2,5) | 1/2 ≤ 3/4; 8/27 ≤ 5/8; 1/4 ≤ 10/21 | holds |
| 2.18 Wet | q = 1/100, R = (4,100), t = 25; R = (100,100), t = 1 | 80 ≤ 250000/2601 ≈ 96.12; 80 > 10000/201 ≈ 49.75 | factor 4q needed; = Shape.lean |
| 3.14(f) yield estimate | against Yield.lean `yield_est`; fleet with n = 0 | same hypotheses; M(s) > 0 by monotone baseline, so e ≥ 0 and x − e < baseline ≤ gross | holds; Check true |
| 3.14(c) slot shifts | η > 0, η < 0 | D(s) < #I·z, D(s) > #I·z; −η at z = TR + 1 gives D ≥ #I·TR + N | holds |
| 3.15(b) cage bill | M_F = ℝ, D = (1,2), fences (1,2), (−1,−1), ϱ = 1 | profile 0 on [1,2]; limit a·Λ(1,2) = a/2; Λ{‖k‖ > ε} = √(2π)E‖g‖/ε | holds |
| 3.15 hydro definition | against Hydro.lean `Hydro`, Cage.lean | blank and earn agree field by field; book row (−(A/ϱ)H, A), lo = (0,0) | faithful |
| 3.16 hydro theorem (headline) | against Hot.lean `hydro`; fin(v), p = 3, t_i = 2 | `[CharZero L]`, `Nominal`; w(3) = 3^(−1/2) ≈ 0.5774, mult = 3, 2e ≥ (1/2)log 3 ≈ 0.5493 | holds; carriers only in open roadmaps |
| 3.17 comparison | OAI26TSF printed pp. 204–215 | Def 8.44, Thm 8.45, Wishart p. 204; 8.6.2 p. 207; 8.51–8.52 p. 213; 8.53 p. 215; hM(1 − M/B) p. 204 | locators exact |
| 1.3(a), touched by C01 | PadicFunctionalAnalysis §1.5 here and at #7833 | both add id 1.5 to its Layer 1, different statements | renumbering on merge |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | PadicFunctionalAnalysis §1.5 | this pull request | yes: weighted max-norm attains its infimum on affine subspaces | see C01 |
| 1.3 | CompactOperators §1.8 | this pull request | yes: ‖det M‖ ≤ Π a_i b_i over ultrametric rings, ‖1‖ = 1 | used via `WithAbs.normedField` |
| 2.8 | QueueingNetworksAndReversibility §3.5 | this pull request | yes: exchange, Sweeps, Heights with ε = ±1 | |
| 2.12 | StochasticOrders §2.1 | main | yes: bounded monotone test | second route only |
| 2.12 | StochasticOrders §2.3 | main | yes: products, increasing functions | second route only |
| 3.13 | ArithmeticTensorProductFormulaPartII §3.2 | head 9ef0e35 | yes: (b) prices at a width for nonarchimedean v | |
| 3.13, 3.14 | ArithmeticTensorProductFormulaPartII §5.1 | head 9ef0e35 | yes: trials, scores, sector price | |
| 3.13 | ArithmeticTensorProductFormulaPartII §5.2 | head 9ef0e35 | yes: (d) both degeneration rules | |
| 3.14 | ArithmeticTensorProductFormulaPartII §5.3 | head 9ef0e35 | yes: (e) product rule | |
| 3.13, 3.14, 3.15, 3.16 | ArithmeticTensorProductFormulaPartII §6.1 | head 9ef0e35 | yes: pairs, books, devices, taps, bundles | 3.15: a book needs walls of strictly lower score than its row, hence A_n above the wall scores |
| 3.13, 3.14, 3.16 | ArithmeticTensorProductFormulaPartII §6.2 | head 9ef0e35 | yes: bills, ≤, ≡, stocks | |
| 3.13, 3.14 | ArithmeticTensorProductFormulaPartII §6.3 | head 9ef0e35 | yes: (a) finite-sum rule, (b)–(d) | |
| 3.16 | ArithmeticTensorProductFormulaPartII §6.7 | head 9ef0e35 | yes: billed pairs, thermal values | |
| 3.13 | PressureLawsAndTaggedPacketsPartII §3.10 | head b8bf580 | yes: assets, ledgers | |
| 3.15 | PressureLawsAndTaggedPackets §1.1 | head 4300cfd | yes: scenes, frames, M_F, site_F, cells, cuts | |
| 3.15 | PressureLawsAndTaggedPackets §1.2 | head 4300cfd | yes: Λ as Gaussian image, Λ{⟨x,·⟩ > c} = 1/c | |
| 3.15 | PressureLawsAndTaggedPacketsPartII §1.1 | head b8bf580 | yes: sites, core | |
| 3.15 | PressureLawsAndTaggedPacketsPartII §1.2 | head b8bf580 | yes: configurations, validity | |
| 3.15, 3.16 | PressureLawsAndTaggedPacketsPartII §1.5 | head b8bf580 | yes: signals, tap, split, tapes, used, engines, tapBill | |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §1.2 | head bc161b8 | yes: (a) windows | |
| 3.15, 3.16 | PressureLawsAndTaggedPacketsPartIII §1.3 | head bc161b8 | yes: row names = ℕ ⊕ (ℕ ⊕ ℂ_p ⊕ split sequences) | |
| 3.16 | PressureLawsAndTaggedPacketsPartII §2.6 | head b8bf580 | yes: states, representatives, modes | |
| 3.16 | PressureLawsAndTaggedPacketsPartII §3.10 | head b8bf580 | yes: inner data, fin(v), (a) E_r and empty-tape values | |

- Source locators checked: the 15 sampled sections against 24 OAI26lib files at commit 25d68c0 (Lead, Register, Twist, Pivot, Rotate, Valuation, Loss, Route, Geom, Mean, Sky, Storm, Single, Income, Shape, Yield, Cage, Hydro, Hot, Inner, Chipped, Names, Slice, plus the Bank consumers Earn and FromScene); 11 OAI26TSF locators (printed pages equal page positions); Sep09 Lemma 2.3 (p. 11) and (2.19)–(2.21) (pp. 10–11).
- Library declarations opened at the pins with `#check`: 22, among them `Matrix.abv_det_eq_one_of_mul_eq_one`, `Matrix.abv_det_le_prod_of_le`, `Matrix.abv_det_le_prod_of_le'` (TauCeti/LinearAlgebra/Matrix/AbsoluteValue.lean), `WithAbs.normedField`, `WithAbs.norm_eq_apply_ofAbs`, `Finsupp.weight`, `MonomialOrder.degree_mul` (with `NoZeroDivisors`), `one_add_mul_le_pow` (a ≥ −2).
- Cross-roadmap citations resolved: 23 *Needs:* citations (table) and 8 citations in prose (PressureLawsAndTaggedPackets §2.1, ArithmeticTensorProductFormulaPartX §2.5, PressureLawsAndTaggedPacketsPartXI §4.11, GroebnerGeometry §1.9, SubspaceTheorem §9.2, KPZUniversalityClassDictionary §3.2, CompactOperators §§1.1 and 4.4).
- Automatic checks: every check passed at this head. My runs: the dependency check printed "depcheck: 115 roadmaps, 517 edges, 0 problem(s)", and the section check printed "0 finding(s)".
- Elaboration: `lake env lean` on Suggested.lean gives only the three `sorry` warnings (lines 102, 130, 206). The one-tactic probe (`simp`, `rfl`, `infer_instance`, `aesop`) closes none of them. The 18 elaborated types match the README, with no dropped binders.
- Filed text: 17 sections compared; departures: none. 2.18's statement of the definitions the filed text gave to Part II §14(d) is carried as corrected after the red-team finding on that citation, which I checked: Part II exists only as a design on the board, so the definitions move down to this roadmap. The additions beyond the filed text are 1.1(d), 3.16(b) and Checks, all verified above.
- Downstream use: hydro theorem 3.16(a), 8 clauses: scene → PressureLawsAndTaggedPackets §1.1; K, L of characteristic 0 → Mathlib; nominal datum → PressureLawsAndTaggedPacketsPartII §3.10 and 3.16; representative → PressureLawsAndTaggedPacketsPartII §2.6; E_r → PressureLawsAndTaggedPacketsPartII §3.10(a) and the board of 3.16; rows → Conventions and PressureLawsAndTaggedPacketsPartIII §1.3; blank → PressureLawsAndTaggedPacketsPartII §§1.2, 1.5; earn → 2.18, 3.15, PressureLawsAndTaggedPackets §§1.1–1.2.
- Downstream use: averaging under two spins 1.3(d), 6 clauses: v nonarchimedean → `AbsoluteValue`, `IsNonarchimedean`; u closed and midpoint-closed → `IsClosed`, `midpoint`; spins → `Spin`; stability → `Spin.IsStable`, `Spin.IsPivotStep`, `Spin.Leads`, `IsBoundedAtDepth`; o first/last, row and column hypotheses → binders; conclusion → `Fintype.card`. Stated in Lean.
- Downstream use: storm estimate 2.10(b), 5 clauses: patch → `Patch`; storm condition → `StormCondition`; iid(A) → `iidMass`, `geomRatio`; win → `Patch.win`, `bonus`, `Packs`, `Route`; mean → `HasSum`. Stated in Lean.

Overlap check: read PressureLawsAndTaggedPacketsPartII, ActivationOfProjectedProductsPartV, ArithmeticTensorProductFormulaPartII, PressureLawsAndTaggedPacketsPartIII and PressureLawsAndTaggedPacketsPartIV. The shared objects are cited here and owned elsewhere: inner data and E_r (PressureLawsAndTaggedPacketsPartII §3.10), windows and row names (PressureLawsAndTaggedPacketsPartIII §§1.2, 1.3), sector prices and devices (ArithmeticTensorProductFormulaPartII Layers 5–6). Chunks, fleets, Wet and payoffs are owned here (2.18); ActivationOfProjectedProductsPartV attributes them to Part II §4.14, which exists only as a design on the board. Nothing is shared with PressureLawsAndTaggedPacketsPartIV.

Source independence: 22 passages compared with 3 sources. Only standard names are shared (Chernoff bound, stars and bars, Smith form, in 3.17's list of the manuscript's tools). Largest share is OAI26lib, 19 of 26 key mentions. Contents compared with OAI26lib and with OAI26TSF Section 8.6: independent. The layer order is the one the *Needs:* lines force (1.4 ← 1.1–1.3; 2.7 ← 1.1; 2.12 ← 1.2; 3.13 ← 1.4; 3.14 ← 2.12; 3.16 ← 1.5, 3.14, 3.15), and 3.17 lists where the routes depart from the manuscript.

Research link: the hydro theorem is the engine bound beneath the activation inequality in the argument for finite Tate–Shafarevich groups (OAI26TSF, OpenAI 2026, Theorem 8.45 and Section 8.6, compared in 3.17). 2.8 is the Burke-type exchange of geometric variables (Seppäläinen 2009, Lemma 2.3). This rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI mathematics collection) meets the published, personal and importance tests: all four headlines are OAI26lib declarations (Burn/Hot.lean `hydro`, Pivot.lean `two`, Loss.lean `eventually_loss`, Burke/Sky.lean `storm`), as are the central notions (Shape, Hydro, Cage). Field: mathematics (number theory). No cited source is the author's.

## Not verifiable

- The OAI26lib files that only locate the T2 routes (Board, Vent, Winder, Cylinder, Long, Furnace, Batch, Vapor, Element, Flash, Rise, Spin) were not opened. They lie outside the sample, and the statements they support were checked against Hot.lean, Yield.lean and Cage.lean.

## Source issues

- none

## For the human reviewers

- Licence: the three theorems of `Suggested.lean` restate, under new names and binders, the OAI26lib declarations `two` (EllipticRank/Apex/Pivot.lean), `eventually_loss` (Loss.lean) and `storm` (Burke/Sky.lean). sources.toml records the repository as Apache-2.0.
