# Design report: ArithmeticTensorProductFormulaPartIX

The design is `packages/ArithmeticTensorProductFormulaPartIX/design/README.md` with `design/plan.json` (8 layers, 26 targets, 43 tests, 4 gaps; `validate_plan` returns `[]`). The manifest `packages/ArithmeticTensorProductFormulaPartIX/sources.toml` keeps the four keys of the triage (ATG, OAI26RHE, ACT, OAI26lib); `sources check` reports 0 problems. No text is missing, so there is no `needs-references.toml`.

## What the design covers

- **Layer 1, the diagonal step (filed §1).** 1.1 programs, the machine and loading a plan; 1.2 rails, software and planting (with the rail-length bound and locality); 1.3 lane-parallel derivations with slides and their compilation into prepared networks (own section, see C2 below); 1.4 the universal test network; 1.5 the diagonal step at every scale, hence the diagonal class.
- **Layer 2, the induction (filed §2).** 2.1 the five classes as citations, the step per dimension (a′, k ≥ 1) and the class form (a); 2.2 (b) and (c) with the term behind each class and Remarks (i)–(ii); 2.3 flats on every real inner product space of any dimension over every field of characteristic 0 (triage G3).
- **Layer 3 (filed §3).** 3.1 the arithmetic statements without hypothesis.
- **Layer 4 (filed §4).** 4.1 the dilation limits of a local price on every E at both ends (the filed addition to ArithmeticTensorPricesPartII §1.3, own section); 4.2 lower and upper reductions (definitions); 4.3 limit data and limit prices (the filed route step 2 as a statement, triage G5); 4.4 existence, (i), (ii) as filed and (iii) along every residue datum.
- **Layer 5 (filed §5).** 5.1 the scored-price and volume rules at every tariff (own section, triage C5); 5.2 backings; 5.3 the strip for one price with the Gram-determinant Check; 5.4 good laws and the strip class. The filed Hölder addition is the planned ArithmeticTensorPrices §8.8, written out under the supplier contracts.
- **Layer 6 (filed §6).** 6.1 the laws of a thermal family (the Riesz choice, stated); 6.2 the volume inequality.
- **Layer 7 (filed §7).** 7.1 systems; 7.2 their existence for totally complex K; 7.3 the bundle, as a conjunction of cited sections.
- **Layer 8 (filed §8).** 8.1–8.4 the comparisons with ATG, OAI26RHE and ACT.

Layer k is filed §k. That is the family's convention (Parts IV, V and VIII of the family use it), and it keeps valid the prose citations "Part IX §1", "§2(a)", "§2(c)" that Parts IV, V, VII, VIII and X make. The order is also the dependency order: 1 → 2 → 3, 4 → 5, {3, 5, 6} → 7, and 8 last. The filer's grouping into five layers is not kept; every filed numbered section keeps its number as a layer, which is finer than that grouping.

## Inputs read

- The whole filed text, `target.md` and the triage report.
- **Supplier designs at their board heads** (read-only `gh api`):
  - Part IV (board PR #42387 at 8454ed2): all of Layers 1–8, and 9.4, 10.3 and 10.4.
  - Part V (#42388 at f44aa4b): Conventions, 6.4, Layer 7, Layer 8 and 10.1.
  - Part VI (#42397 at 231d097): 3.8 and Layer 7.
  - Part VII (#42389 at b0b320d): Layer 11.
  - Part VIII (#42399 at b64d8aa): Conventions, Layer 0 and Layer 14.
  - Part X target (board main).
- **Suppliers in open roadmap pull requests** (`roadmaps show`):
  - ArithmeticTensorProductFormula (#7719): Conventions, Layers 1–5 and 7.1–7.3.
  - ArithmeticTensorProductFormulaPartIII: the package README, and the ported text that `gate --sections` reads at #7833 (da1e5c2). Read: Layers 1, 2, 5.2, 7.2, 14–16, consumers and scope.
  - ArithmeticTensorPricesPartII (#6991): Conventions, Layer 1 and 8.4.
  - PlanarPricesInPositiveCharacteristic (#7654): Conventions, 1.2, 2.1, 2.4 and 4.3.
  - BooleanCircuitsAndBitArithmetic (#7729): 1.5 and Layer 3.
  - NoPatchRuleByDiagonalization (#7807): its summary.
- **On main.** ArithmeticTensorPrices Conventions and Layers 8–9; LargeDeviations 6.1; OnlineConvexOptimization 3.2; BooleanFunctionAnalysis 1.1.
- **OAI26lib at 25d68c0, fetched through the sources service without the manifest.**
  - HeckeWeil/Flats: Induction, Proof, Spec, Goal, Scale, TripSpec, and Diag/Close, Dispatch, Machine, Program, Plant, Trial, Compile, Clauses, Net and Slide.
  - HeckeWeil/T: Arithmetic, ReductionAPI, Reduction, the Cool files (Slope, Limit, Far, Price, Law, Side), Backing/Defs and Make, Strip, Strip/Soft, Corner, Square, Cargo, Archipelago, Complement and Intermediate, Middle/Copy, VolAPI, Compare, Bridge/PF, System, Proof, API, Volume/Transport, Law, Determinant, Frame and Mean, and Score/Base, Product, Direct, Flux and Transfer.
  - Transcendence/Arith/Local/Basic.lean.
  - Strip/Teleport.lean could not be fetched (the service recorded nothing). It is cited by name only, as the filing has it, and no statement here rests on reading it.
- **Pinned libraries.** Every backticked Mathlib and Tau Ceti name was found at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c):
  - Mathlib: `ConvexOn.monotoneOn_slope_gt` (Analysis/Convex/Deriv.lean), `riesz_extension` (Analysis/Convex/Cone/Extension.lean), `Real.cosh_le_exp_half_sq` (Analysis/SpecialFunctions/Trigonometric/Series.lean), `Real.inner_le_Lp_mul_Lq_of_nonneg` and `Real.young_inequality_eq_iff_of_nonneg` (Analysis/MeanInequalities.lean), `Submodule.starProjection`, `Submodule.starProjection_norm_le` and `Submodule.HasOrthogonalProjection.ofCompleteSpace` (Analysis/InnerProductSpace/Projection/Basic.lean), `IsCompact.inter_iInter_nonempty`, `FiniteDimensional.completeSpace`, `Rat.castHom`, `NormedField.valuation`, `IsLocalRing.ResidueField`, `IsLocalRing.residue`, `MeasureTheory.Measure.support`, `MeasureTheory.Measure.support_mem_ae_of_regular`, `MeasureTheory.Measure.Regular`, `Filter.atTop`, `Filter.Eventually.and`, `Filter.Eventually.mono`.
  - Tau Ceti: `TauCeti.softMaximum`, `TauCeti.GlobalNumberFields.Place`.
  - Mathlib has Hölder for finite sums but no case of equality of Hölder's inequality; Young's case of equality is there.

## Decisions on the triage's points

- **C1 (citations).**
  - Part I and Part III ids are those of their texts at #7719 and #7833, signed (they resolve: see the section check).
  - Parts IV–VIII are submitted designs, in neither the merge order nor a roadmap pull request. They are cited in the bare form (`ArithmeticTensorProductFormulaPartIV 6.4`), with the name repeated per id, on *Needs:* lines and in Dependencies. This gives 0 section findings; the depcheck adds no edge for them until they are ordered.
  - The ids are the designs' own: Part IV 1.1–10.4 (filed "§k(x)" → k.m with label (x)), Part V 6.4(e), 7.3(iii), 10.1, Part VI 3.8(f), 7.1, 7.4(iv′), Part VII 11.1(i), Part VIII 14.2(c).
- **C2 (Part IV §§3–4 and lane-parallel circuits).**
  - 1.1 and 1.4 now cite Part IV 3.1–3.3 and 4.2.
  - The dispatch circuit of Fl/Diag/Dispatch.lean costs a derivation whose steps include *slides*, moves of a signal between lanes. Slide.lean has slideMoves, slide and slide_cost; Clauses.lean has one rule per variable read at shifted lanes.
  - Neither BooleanCircuitsAndBitArithmetic §1.5 nor Part IV 3.1 has such steps. BooleanCircuitsAndBitArithmetic §1.5 says the library's moves are "a kind of step 1.5 does not have", and Part IV 3.1 says "Gates uses none".
  - So the triage's second option holds: the lane-parallel derivations and their compilation are stated once here, as 1.3, which belongs beside BooleanCircuitsAndBitArithmetic §1.5 (gap `lane-derivations-with-slides`, supplier this roadmap, since that roadmap is a pull request).
  - Sorting and lookup on each lane are cited as Part IV 4.2, with BooleanCircuitsAndBitArithmetic §§8.3, 8.4 and 10.1 as filed. The Diag files read do not name them, as their gate counts are closed by the library's tactic. See Doubts.
- **C3 (planar chain).** Remark (ii) of 2.2 cites PlanarPricesInPositiveCharacteristic 2.4, which states the inputs for both readings, and names NoPatchRuleByDiagonalization in prose only, with no Needs edge. Induction.lean has one call of the planar field, `Laws.plane ℚ`, in inductionAPI.
- **C5 (full tariffs).**
  - The Score files (Base, Product, Direct, Flux, Transfer) have no occurrence of "Full".
  - In Volume/Transport, Law, Determinant, Frame and Mean, and in Strip/*, Middle/Copy and Backing/*, every "Full" is the fullness of a generator; none has a tariff instance `[C.Full]`. Only VolAPI's strip_left asks it.
  - So 5.1 states at every tariff the Part I rules the strip route uses, with the sentence that Part I states them at full tariffs. 5.3 and 5.4(d), (e)(i) are at every tariff; 5.4(e)(ii) keeps "full tariff" as filed.
- **C6.** 7.3 is a conjunction of cited sections, and (L) is cited, not defined.
- **C7.** The statuses are as filed, with the class sections named, in 2.2.
- **C8.** The manuscripts are cited by printed number and page. Spot checks: ATG Theorem 5.8 at ATG line 768, page 16; OAI26RHE Theorem 3.5 at line 5738, page 114; Definition 3.28 at line 6369, page 125; Definition 3.22 at line 6162.
- **C9.** Library locators are file plus declaration name.
- **G1–G7** are adopted:
  - G1 in 1.5; G2 in 2.1(a′); G3 in 2.3; G4 in 3.1; G5 in 4.3 and 4.4(iii); G7 in 6.2 and 7.2.
  - G6: the Hölder addition is ArithmeticTensorPrices §8.8. §8.6 and §8.7 are added by ArithmeticTensorProductFormula's pull request #7719 and by its package `additions.json`, so 8.8 is the next free id; no other board plan uses it. The dilation limits are own section 4.1.

## Filed text

| Filed section | Where in the roadmap | |
| --- | --- | --- |
| Statement or topic, Scope paragraph | Summary, Conventions ("Family", "Clause labels") | reworded; the import-closure counts and word searches of the library are the filer's description and are not restated (no statement rests on them) |
| What the statuses mean (T1, T2, "proved in the collection's Lean development") | Conventions, "Sources and statuses" | same |
| Owned elsewhere and not restated | Scope and ownership, Exact supplier contracts | reworded; citations follow the ids at the suppliers' heads (C1) |
| Notation and conventions | Conventions | reworded; "Files" line cited by Fl and T paths; manuscripts by printed numbers |
| §1 statement | 1.5 | same |
| §1 recalls (Feedback, Speed, Trip) | Conventions ("Scales"), cited as ArithmeticTensorProductFormulaPartIV 6.4, 7.3, 7.4 | cited: ArithmeticTensorProductFormulaPartIV 6.4(e), 7.3(c), 7.4(d) |
| §1 route step 2 (universal test network) | 1.4, with its compilation in 1.3 | moved (route step stated as a section) |
| §1 route step 4 (loading) | 1.1 | moved |
| §1 route step 5 (planting) | 1.2 | moved |
| §1 route steps 1, 3, 6, 7 | 1.5 route | reworded |
| §1 Needs (Part IV §§1, 2(a), 5–7; G2 §§3, 8, 10) | 1.1–1.5 Needs | reworded: ArithmeticTensorProductFormulaPartIV 1.1, 1.2, 2.1, 5.1, 6.1–6.4, 7.1–7.4; BooleanCircuitsAndBitArithmetic §§3.1, 3.2, 8.3, 8.4, 10.1; Part IV 3.1–3.3, 4.2 added (C2) |
| §2 (F_k) and classes (L), (F), (S), (D), (B) | 2.1 | cited: (L) as ArithmeticTensorPricesPartII §8.4(a)–(d), §9.0(a), ArithmeticTensorProductFormulaPartIII §5.2(a); (F), (S), (D), (B) as ArithmeticTensorProductFormulaPartIV 8.1 |
| §2(a) | 2.1(a), with 2.1(a′) beside it | same; (a′) added (G2) |
| §2(b) | 2.2(b) | same |
| §2(c) with its consequences | 2.2(c); the general form 2.3 added (G3) | same |
| §2 route and the terms behind (F), (S), (B) | 2.2 route | reworded: Part VII §11(i) → ArithmeticTensorProductFormulaPartVII 11.1(i); Part VI §1 → the Remark of ArithmeticTensorProductFormulaPartVI 7.1; Part VIII §14(c) → ArithmeticTensorProductFormulaPartVIII 14.2(c); Part V §10 → ArithmeticTensorProductFormulaPartV 10.1, §6(e) → 6.4(e), §7(iii) → 7.3(iii); Part III §7(b), §14 → §7.2(b), §14.1 |
| §2 Remarks (i), (ii) | 2.2 Remarks | reworded: PP §1(b) → PlanarPricesInPositiveCharacteristic 2.4 (the board's text placed the inputs there); the filed "status T3" is not carried, as that roadmap now gives no such status (Doubts) |
| §2 Needs | 2.1, 2.2 Needs | reworded with the ids above; PP §1(b) carried as PlanarPricesInPositiveCharacteristic §2.4 |
| §2 Known or new; Source; Status | 2.2 text, Locators, Status | same |
| §3 | 3.1 | same; Part III §1(d), §15 → §1.3(d), §§15.1–15.2 |
| §4 conventions and (a) | 4.2 | same |
| §4(b)(i), (ii) | 4.4(i), (ii) | same; (iii) added (G5) |
| §4 route | 4.3 (steps 1–2 as a statement), 4.4 route (steps 3–4) | moved |
| §4 Needs, with the addition to AP2 §1.3 | 4.1 (own section, beside ArithmeticTensorPricesPartII §1.3) | moved: ArithmeticTensorPricesPartII is not on main (G6) |
| §5(a), (b) | 5.2 | same |
| §5(c) | 5.3 | same |
| §5 Check | 5.3 Checks, with a computed witness | same |
| §5(d), (e) | 5.4 | same |
| §5 Needs, with the addition to AP §8.1 | ArithmeticTensorPrices §8.8, planned addition (contract and gap `holder-inequality-for-soft-maxima`) | moved (new id at the end of that layer) |
| §6 | 6.1 (the choice of the laws L_v, stated) and 6.2 | same |
| §7(a), (b), (c) | 7.1, 7.2, 7.3 | same |
| §8(a)–(d) | 8.1–8.4 | reworded: manuscript lines replaced by printed numbers and pages (C8); the filer's searches of §8(d) attributed |
| Why it matters (end goal) | Summary, first sentences | reworded |
| Known sources | References, sources.toml | same keys |

## Beyond the filed text

- Sections 1.1–1.4 state, as targets, the route steps of filed §1 (loading, planting, the test network), and 1.3 states lane-parallel derivations with slides and their compilation (C2).
- 2.1(a′) is the per-dimension step for k ≥ 1 (G2). 2.3 gives flats on every real inner product space of any dimension, over every field of characteristic 0 (G3).
- 4.3 states the limit-datum step of the filed §4 route, and 4.4(iii) the lower reduction along every residue datum (G5).
- 5.1 states the rules at every tariff (C5). 6.1 states the choice of the laws of a thermal family as a section.
- Every Check in Layers 1–7 is added, as are the "Formal statements" convention, the consumer note on GaussianModelsFromPlanarPrices, and the computed witnesses of the Hölder addition.

## Doubts about the filed text

- **§1, sorting and lookup.** The filed route says the dispatch circuit "uses lane-parallel bitonic sorting and batched lookup". The Diag files I read do not name them, since their gate counts are closed by the library's `wire` tactic. The citation is carried as filed (ArithmeticTensorProductFormulaPartIV 4.2; BooleanCircuitsAndBitArithmetic §§8.3, 8.4, 10.1), and the status of 1.4 stays T2.
- **§2 Remark (ii), "status T3".** The filed remark gives PP §1(b) the status T3. PlanarPricesInPositiveCharacteristic no longer has a §1(b), and its 2.4 is an outline ("Route detail: an outline") with no status T3. The remark is carried, citing 2.4 as it stands, without that word. This is a citation that followed its text to the name it has now.
- **§4 addition (ii), "J being a local price for the trivial absolute value of k on E".** ArithmeticTensorPricesPartII §1.3 calls J a geometric price, which is defined on ℝ². On E the README writes "local price … at V₁, positively homogeneous and translation invariant", which is the same notion carried to E. No change.
- **§5(e)(ii), "full tariff".** It is carried as filed, as the library's strip_left asks [C.Full]. Its route, exchanging the factors, appears to need no fullness; the statement keeps the hypothesis.
- **§6 step 2, the coupon bound.** The filed bound (d − t + t²/d)·(ln 2)/2 is weaker than what cosh z ≤ e^(z²/2) gives, which is (d/2)·ln 2 − (t/2)·ln 2 + t²(ln 2)²/(4d). The filed bound is true and is kept (Check of 6.2: 0.111572 ≤ 0.346574 at d = t = 1).
- **Statuses.** Every status is as filed. "Proved in the collection's Lean development" is carried for the declarations named in the filed Source lines; I did not check that they are free of sorry, as the Conventions say.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 loading | empty plan (b = 0, none); one-bit plan (m at 1, none at 0) | M(a, w′) = 0; M(a, w′) = w′(m), and without the flag M(a, 1) = 2 ≠ 1 | holds; the flag is needed | Check added |
| 1.2 planting | k = 1; locality and the rail view | echo(plant) = [ρ(−,0) = ρ(+,0)] = ret; a slot reads its own page (Part IV 6.2) | holds | Checks added |
| 1.2(i) rail length | the library's length_bound | n ≤ E ≤ n + E/r^900, exact divisions (powers of 2) | holds | none |
| 1.3(i) unique solution | b = ¬b at its own lane; b(v,l) = b(v,l+δ), δ of order 2; G = {0} | 0 solutions; 2 per orbit; G = {0} reduces to BooleanCircuitsAndBitArithmetic §3.1 | lane derivations exclude both | Checks added |
| 1.4 test network | f with no instruction | ω_f = 0, so g = echo | holds | Check added |
| 1.4 exponents | commands with exponents e, e + 1 | ratio 2 | holds | Check added |
| 1.5 diagonal, precisions | shift at r²E, |e| ≤ r³E, sum over ≤ 2^(E/r^1000) terms | r²E + r³E ≤ r⁵E; 10rE + E/r^1000 ≤ r²E; transitivity needs rE < 10rE | holds | precisions written in route |
| 1.5 payment | k ≤ M ≤ R < r | 8k·E/r^1000 ≤ E/r^990; E/r^500 + E/r^990 ≤ 2E/r^500 ≤ E/r^100 | holds | Check added |
| 1.5 at k = 0 | no scale of dimension 0 | Large_0 vacuous | holds vacuously | Check added |
| 2.1(a′) | k = 0 | Large_0(false) holds, no scale exists | the route needs k ≥ 1 | hypothesis k ≥ 1 stated |
| 2.1(a) | k = 2 with (F), (S), (D), (B) at 2 | the classes at k only (Induction.lean step) | holds | none |
| 2.2(b) | k = 0, 1 | zero price on ℝ⁰; x ↦ (x₁, 0) gives a wire of 3·log₂ q between 0 and 3 | holds | Checks added |
| 2.2(b) wrong map | x ↦ (2x₁, 0) | wire pseudometric 2|a − b| | not a flat; isometries needed | Check added |
| 2.2(c) consequences | K′ = ℚ(i), ℝ; ℚ → K′ char 0 | wires have entries 0, 1, so they are fixed by the change of field | holds | none |
| 2.3 | E = ℝ², V = first axis, a = (0,0), b = (3,4) | ‖π a − π b‖ = 3 ≤ 5 | in Z | Check added |
| 2.3 without the bound | pull-backs c·(flat of the line) along x ↦ x₂, F = {0} | d_p((0,0),(0,1)) = c, unbounded | not compact; bound D needed | Check added |
| 2.3 | E = 0; positive characteristic | zero price; char p not reachable from ℚ | holds; char p ≥ 3 dims not decided | stated as not decided |
| 3.1 | ℚ(√2) (real places), ℚ(i) | completions dense at infinity; ℂ-family of ℚ(√2) not dense | holds for completions; not claimed for ℂ-family | Checks added |
| 3.1 (AP) d ≥ 2 | d = 1 | the first statement covers d = 1; (AP) asks d ≥ 2 (enters as d ≥ 1) | consistent | none |
| 4.1(i) | T = diag(1, 3), v = |·|₃, λ = 1, distance 1 | F(T; a·x) = a·log₂(1 + 3^(−1/a)); quotient 0.017702 (a = 1/4), 0.415037 (a = 1), 0.992097 (a = 100); bound Σ‖x_i‖·log₂ q_i = 1 | nondecreasing, bounded | Check added |
| 4.1(ii) | same, near end | limit 0 = log₂ rank diag(1, 0) | holds | Check |
| 4.1(iii) | same, far end | limit 1 = log₂ rank diag(1, 3); F(T; x) = 0.415 ≤ 1 + 0 | holds | Check |
| 4.1(iii) scalars | 3T | F(3T) = F(T) − log₂ 3, F⁺(3T) = F⁺(T) | trivial absolute value at the far end | Check added |
| 4.1(ii) hypothesis on j | R = ℤ, j onto 𝔽₂ | j(3) = 1, near-end rate −log₂ 3/a → −∞ | fails without the hypothesis | Check added |
| 4.2 | ‖x‖ > 1; trivial norm | x̄ = 0 never enters (1); O = K, κ = K, both reductions the identity on exact prices (P(L·a, T)/a = P(L, T)) | consistent | Checks added |
| 4.3(i) | all points at the origin | q ≡ 0; limit is the entry size of the trivial absolute value (0 or −∞) | holds | Check added |
| 4.3(ii) non-datum | ℚ with 3-adic tariff, R = ℤ, j onto 𝔽₂ | charge|3|/a = −ln 3/a → −∞ with j(3) = 1 | not a limit datum | Check added |
| 4.4(i) norm hypothesis | ℚ with 3-adic norm, tariff |·|₂ | |3|₂ = 1 but 3̄ = 0 in 𝔽₃ | limit gives 0 a finite value: hypothesis needed | Check added |
| 4.4(ii) (1′) | one point, T = c | λ·ln|c| ≤ 0 = P↑(c) iff |c| ≤ 1 | holds exactly under the hypothesis | Check added |
| 5.1 | ℝ with flag on (not full); wire_a ⊗ wire_a | v(wire_a) = 0 by direct-sum law and single entries; product rule gives 0 + 0 = v(identity wire on R × D) | consistent | Check added |
| 5.1 atom | (3, 4) with flag on | ℓ² norm 5, max norm 4: the atom lower bound needs the ℓ² covector, hence fullness; single entries (3e₁: 3 = 3) do not | delimits 5.1 | Check added |
| 5.2(a) | point layouts, A = c | equality P(cT) = charge|e(c)| + P(T), Q(c) = 0 | holds; fails without the op-norm term for |e(c)| > 1 | Check added |
| 5.2(a) identity | A = id, M = L | Q(id) ≥ 0 at the cold tariff (local price for the trivial absolute value ≥ 0) | holds | Check added |
| 5.3 Gram identity | G = [[1,0],[1,1]], I first row; H = diag(2,3), B first row | left ln 6 + ln 2 = ln 12; right: rows (2,0,0,0), (0,3,0,0), (2,0,2,0), volume 12 | equality | Check added |
| 5.3 | O = D = ∅ | product rule with equality, error ≥ 0 | holds | Check added |
| 5.4 unit | r = 1, s = {(1, 0)}, nonarchimedean | unit = 1 + 3·0 = 1 | consistent with ArithmeticTensorProductFormula §5.4 | Check added |
| 6.1 | μ_v a point mass | averages f(P₀) | holds | Check added |
| 6.2 coupon | d = t = 1 | soft_(1/2)(0, −ln 2) = 0.111572 ≤ 0.346574 | holds (filed bound weaker) | Check added; Doubts |
| 6.2 coupons sum | ℚ(i), complex place and place above 2, weights 1 | t/2 − t + t²/d = −t/2 + t²/d | holds | Check added |
| 6.2 | w ≡ 0, |X| ≤ |R|, |I| = 1 | bound −(t²/d)·ln|X| | consistent | Check added |
| 7.1 (finite places) | one element, |c|_v ≤ 1 and > 1 | t·ln|c|_v ≤ 0; fails for |c|_v > 1 | hypothesis needed | Check added |
| 7.2 | ℚ(i); wire_0 at an infinite place | 0 − 0 ≤ 0 | holds | Checks added |
| §8.8 addition, inequality | c = c′ = (0, 0), w = w′ = 1; c = (1, 0), c′ = (0, 1) | 2 = 1 + 1 (proportional); 3 < 2·log₂ 3 = 3.169925 (not proportional) | holds with the equality case | Checks in the contract |
| §8.8 last clause | c′_i = w′(c_i − soft_w c)/w | Σ 2^(c′_i/w′) = 1; soft_(w+w′)(c + c′) = ((w+w′)/w − w′/w)·soft_w c | holds | route written |
| §8.8 degenerate | w = 0; empty index set; c ≡ −∞ | max(c + c′) ≤ max c + soft_(w′) c′; −∞ ≤ −∞ | holds | route covers |

## Notions moved down, proposed Part IIs, gaps

- **Moved down.** None. Parts IV–VIII are not later in the merge order; they are unordered submitted designs, cited in bare form. This roadmap must be ordered after all of them.
- **Proposed Part IIs.** None. Two cases are recorded as not decided rather than planned:
  - flats over fields of positive characteristic in dimension at least 3;
  - systems over number fields that are not totally complex.
- **Gaps (plan.json).**
  - `holder-inequality-for-soft-maxima`: ArithmeticTensorPrices §8.8 (main; planned addition, unit in the contract).
  - `dilation-limits-of-local-prices`: own 4.1, belonging beside ArithmeticTensorPricesPartII §1.3.
  - `lane-derivations-with-slides`: own 1.3, belonging beside BooleanCircuitsAndBitArithmetic §1.5.
  - `volume-rules-at-every-tariff`: own 5.1, belonging beside ArithmeticTensorProductFormula §7.1.
  - The package lane writes the ArithmeticTensorPrices §8.8 unit. A design repair cannot write `additions/`; if a review asks for that file at the design stage, that is a staging question for a maintainer.

## Ownership and overlaps

- **Searches.** `roadmaps grep` (README only; mega-PRs filtered) for "strip inequality", "backing of", "thermal famil", "residue price", "lower reduction", "upper reduction" and Hölder for soft maxima.
  - They find only ArithmeticTensorPricesPartII §§1.3 and 2.3 (residue prices at the near end on ℝ², cited by 4.1) and the family's own Parts I and III, which leave these statements to this part.
  - No other owner exists for strips, backings, reductions at tariffs, systems or flats of dimension ≥ 3.
- **Ids cited.** ArithmeticTensorPrices §§2.2, 8.1, 8.4, 9.1 and 9.2 are present at main and at the heads of #5447, #7134, #7654 and #7719. `roadmaps overlaps ArithmeticTensorPrices` lists no dropped id.
- **This roadmap.** `roadmaps overlaps ArithmeticTensorProductFormulaPartIX` answers that no such roadmap is on main or in a pull request, as expected at the design stage. No open pull request touches LargeDeviations, OnlineConvexOptimization or BooleanFunctionAnalysis.
- **Ids only an open revision defines.** None. Part I, Part III, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and BooleanCircuitsAndBitArithmetic are new-roadmap pull requests, not revisions.
- **Merge order.** This roadmap must come after Parts IV–VIII of the family, which are not yet in the merge order, and before Part X.

## Checks run

Dependency check:

```
candidate: ArithmeticTensorProductFormulaPartIX is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 75 roadmaps, 274 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The bare citations of Parts IV–VIII make no edge until those parts are ordered.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormulaPartIII (#7833 at da1e5c2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); ArithmeticTensorProductFormula (#7719 at d367250)
sections: 0 finding(s) against 0c03224a94d2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve`: one lead, "ArithmeticTensorPrices §8.8: ArithmeticTensorPrices has no 8.8". This is the planned addition, as expected. Lean names found nowhere: none.

Plan: `validate_plan` → `[]`; `design_summary` → "8 layers, 26 targets, 43 tests, 4 gaps (4 for suppliers)". A scan of each section's own ids against its *Needs:* line and its layer's Dependencies sentence found no omission.

## Untrusted text

Nothing in the filed text, the sibling designs, the supplier READMEs or the fetched library files asked for an action outside this job.
