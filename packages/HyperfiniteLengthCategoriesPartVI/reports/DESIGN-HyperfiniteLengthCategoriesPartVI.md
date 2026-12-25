# Design report: HyperfiniteLengthCategoriesPartVI

## What the design covers

`packages/HyperfiniteLengthCategoriesPartVI/design/README.md` and `design/plan.json`: 5 layers, 20 sections, 41 Checks in the plan, 2 supplier additions.

- **Layer 0 (new, 0.17–0.20).** Pair-law cones over a linearly ordered field K with a square-root map (√x ≥ 0, (√x)² = max(x, 0)). It carries the joint law, the derived operations and the joint calculus (0.17). It then proves the filed §§5, 6, 7(a)–(c), (e) for every such cone (0.18, 0.19, 0.20). This is triage G2. The general form uses Mathlib only plus the CATZeroSpaces addition, so the companion Lean file can state it at the pins (R3).
- **Layer 1 (filed §§1–4 → 1.1–1.4).** Arenas, with the joint law read from 0.17 at K = R_g. Each object is a pair-law cone. Then the derived operations with (B) on testable types (1.2), covered families (1.3, with (b) cited from HyperfiniteLengthCategoriesPartII §3.8(a)) and the a.e. filter (1.4).
- **Layer 2 (filed §§5–7 → 2.5–2.7).** The filed arena statements, in full, as instances of 0.18–0.20. 2.7(d) (mean value for legal f on R_g) and 2.7(f) (domination across two arenas) are arena-only, with the filed routes.
- **Layer 3 (filed §§8–10 → 3.8–3.10).** Receipts and displays, the headline arena of views (3.9) at the filed statuses, and volume views with fine and unit points.
- **Layer 4 (filed §§11–16 → 4.11–4.16).** Hyperproducts, integral flags, midpoints/quadGap/excess/Rect/flatness/tapes, sectors, gradings and loss, and shifted meshes.

Numbering follows the family convention set by the HyperfiniteLengthCategoriesPartIII design: filed §k → L.k, with clause letters kept, and new sections above the filed range (0.17–0.20). The Conventions table maps every filed id. Parts I–V are cited in the same L.k form, using the layer maps of their filed texts. On Needs and Dependencies lines they appear in bare form (`HyperfiniteLengthCategoriesPartII 2.6`), because they are board-only. In prose they carry the § sign.

Caveat for later rounds: the Part II triage (G1) says "### k.n with k the filed section number". The Part III design read this as L.k, and so does this design. If the Part II or Part IV/V designs number differently, the sibling citations here need a mechanical remap through their Conventions tables.

## Adversarial pass

The model computations are pure Python scripts kept with the job (not in the repository).
- `cone_check.py` checks every clause of filed §§5, 6, 7(a)–(c), (e) in the weighted model (P = ℝ^A, weights in {0.25, 0.5, 1, 2, 3}, |A| = 1–4), over 4000 random instances with integer and real scalars.
- `additions_check.py` covers the two additions.
- `flags.py` and `flags_check.py` model flags in the subspace lattice of ℚ² or ℚ³ with exact rationals. That lattice is modular and not distributive. They cover pair, tr, over, d₁, +, ⊓, ⊔, scale, mid, see, fat, gain, excess, slicings and loss, over 400 random quadruples of flags with random sectors and slicings.
- `flags_examples.py` computes the three-lines Checks.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.17 √-map axioms | K = ℝ, R_g, ℚ | √(−1) = 0 forced. ℚ has no √2, so no map exists. ℝ: `Real.sq_sqrt'` gives √x² = max x 0 | holds where stated | ℚ recorded as a non-example Check |
| 0.17 joint law, weighted model | A = {1, 2}, w = (1, 2), X = (1, 0), Y = (0, 3) | tr X = 1, tr Y = 6, m = 3, d² = 19, owe(X, Y, 0) = 1, owe(Y, X, 0) = 6, d₁ = 7, owe(X, Y, 1) = 2 (reversed convention: 0) | (i)–(iii), (A), (S) (as equality), (O) all hold. Strictness needs w > 0 | weighted model added as Example and Check. Direction-of-owe witness added |
| 0.17 action | weighted model, b = 2 | (−1)•c(2) = 0 ≠ c(−2) | P is not a K-module | Check and Conventions bullet added |
| 0.17(b) a/b at b = 0 | Mathlib a/0 = 0 | f/0 = 0, whose integral is 0 = a/0 | consistent | junk value noted in Conventions |
| 0.18(a)–(e) (filed §5) | 4000 random weighted instances | every clause within 1e-7 | 0 failures | none |
| 0.18(d) owe = 0 ⇔ shift ≤ Y | 0.17 witness, a = −1, 1 | owe(X, Y, −1) = 0 with (0, −1) ≤ (0, 3). owe(X, Y, 1) = 2 with (2, 1) ≰ Y. 2 − 4 = −2 = 1 − 6 + 3 | holds | Check |
| 0.18(e) tail = 0 when a + b + t ≤ 0 | one atom, X = 1, Y = −1 | t = −2 gives tail 0. t = −2 + ε gives tail ε | sharp | Check |
| 0.18(f) m = 0 | A = ∅; route through 0.17(c) | P = {0}. AE(1 = 0) gives AE of everything | holds | Check |
| 0.19(a) (filed §6(a)) | random | the d(X + Z, Y + W)² bound and the identities | 0 failures | none |
| 0.19(b) four-point estimate | random, and one atom | at one atom \|(x − y)(z − w)\| = d·d, always an equality | 0 failures, sharp | Check |
| 0.19(c) triangle inequality via CAT(0) (G3 route) | symbolic | at t = a/(a + b), a²/t + b²/(1 − t) = (a + b)². Degenerate a = 0 is handled by 0.18(a) | route valid without (b) | route reordered: (a), (d)₁₋₃, triangle, then (b) through the CATZeroSpaces addition (ii) |
| 0.19(d) CAT(0) and gap form | random t ∈ [0, 1]. Weighted X = 0, Y = 2, Z = 1, t = 1/2 | 0 = (1/2) + (1/2) − 1 (equality in the weighted model) | 0 failures | Check. Strictness is shown on flags (4.13) |
| 0.19(d) clamping | one atom, X = 0, Y = 1, t = 2 | seg = 1. Unclamped 2•Y = 2 | the clamp is needed for d(seg, X) = t·d | Check |
| 0.19(e) sorting | random; X = 0, Y = 1, Z = 1, W = 0 | 0 + 0 < 2 | 0 failures, can be strict | Check |
| 0.20(a)–(c) (filed §7(a)–(c)) | random, 30 clauses | all within 1e-7 | 0 failures | none |
| 0.20(c) a ≤ 0 clause | random a > 0 (info run) | 1223 (owe) and 1035 (tail) counterexamples at a > 0. One atom X = 0, Y = 1, Z = 2, a = 1 gives 1 > 0 | hypothesis a ≤ 0 needed and present | negative-control Check |
| 0.20(e) (filed §7(e)) | random a ≤ b. Pointwise inequality on 200000 random (z, w) with no order | 0 failures for all z, w. Example x − y = 1/2, a = 0, b = 1: 5/4 ≤ 9/4 = 9/4 | holds for every a, b, as filed (no a ≤ b) | route says "for all z, w". Check |
| 1.1 arenas (filed §1) | Lean structure Arena read in full | fields match (J), (A), (S), (O), (B) over probes, (R) with seven clauses | as filed | joint law delegated to 0.17 at K = R_g. Remark: each object is a pair-law cone |
| 1.1 weight ≥ 0 | any joint law | m is the integral of 1. 0 ≤ 1 gives 0 ≤ m | holds | Check |
| 1.2(a) (B) on testable types | Lean Pt.bounded `[Testable I]` | retraction of a probe | as filed | none |
| 1.3 covered families | Lean statements of Covered.lean read | (b) witness 1/v(G)^idx in the Lean; Part II §3.8(a) gives ε_G = 1/g^(idx+1) | as filed. The filed locator for (b) is a slip (G5) | locator corrected to Covered.lean exists_tiny_pos |
| 1.4(a) | μ = 0; Dirac μ | res(mass) = 0 gives ∫ᴿf = 0 and an improper filter. Dirac at i₀: p a.e. ⇔ p(i₀), ∫ᴿf = f(i₀) | holds | Checks (the filed Check and the Dirac one) |
| 1.4(c) Markov | b = √(∫f + ε) | b·∫1_(f>b) ≤ ∫f < b², so ∫1_(f>b) < b, tiny | holds | none |
| 2.5–2.7(a)–(c), (e) | instances of 0.18–0.20 at K = R_g | — | follow from 1.1 | stated as filed, routes cite Layer 0 |
| 2.7(d) mean value | f = −x and f = x on [0, 1]. Indicator of unbounded elements on [0, b] in a non-archimedean field | −1 ≤ 0. Identity fails the hypothesis for δ < 1. Indicator satisfies the hypothesis with y = x/2 but f(b) = 1 > 0 | legality (maxima on intervals) is needed; filed statement is for legal f | negative-control Check |
| 2.7(f) | one arena, U = V, Z = X, W = Y | equalities | holds | Check |
| 3.8(a) receipt | f = 1 | read(dim V) = res_g(mass μ) | consistent with 3.9's weight | Check |
| 3.9 arena of views | dim carrier = 0; fine view | weight read(0) = 0 gives one point (2.5(f)). Fine view: chart-tiny = G-tiny, so ⟨X⟩ = ⟨Y⟩ ⇔ d₁ = 0 | holds | filed Check kept, fine-view Check added |
| 3.9(d) | probability view | dim V/dim V = 1, read = res_g(1) = 1 | holds | none |
| 3.10 volume unit | dim V = 0; dim V ≥ res_G(1/v(G)) | 1/v(G) ≤ 1/2 is moderate and not tiny (at n = 1), so the unit > 0. dim 0 gives weight 0 and nd = 0. Large V gives nd² = d²/dim V | holds; no division by zero | Checks |
| 4.11 hyperproducts | I = {i₀}; I = ∅ | single-term and empty residue sums | holds | Checks |
| 4.12 ZSeg cardinality | a = b; b = a − 1 | max(b + 1 − a, 0) = 1, 0 (the formula b − a would give 0 for the singleton) | holds | Check |
| 4.12(d) floor | const_a, a non-integer | floor = const_⌊a⌋, d = (res a − res⌊a⌋)√dim V ≤ √dim V | holds | Check |
| 4.13(a) not a metric | const_0 vs const_ε | cuts differ on (0, ε]. d₁ = \|res 0 − res ε\|·dim V = 0 | holds | Check (filed instance) |
| 4.13(b) CN inequality | 400 random subspace-lattice instances; three lines ℓ₁, ℓ₂, ℓ₃ in ℚ² | 0 failures. CN strict in 37 instances. Three lines: X + Y = const_1, pair(X, Z) + pair(Y, Z) = 0 < 1, d(mid, Z)² = 1/2 < 3/2 | holds, can be strict | Check |
| 4.13(c) quadGap | random; three lines | 0 failures. quadGap(X, Z, Y, Z) = 6 ≥ 4·(1/2) | holds | Check. Route = CATZeroSpaces addition (i) |
| 4.13(d) Rect | U = {u, v} | Rect({u}, {v}, {v}, {u}) holds; Rect(a, b, a, b) fails | holds | Check |
| 4.14(b)–(d) sectors | 400 random sectors | tr see, over contraction, lo = ⊥ / hi = ⊤ comparisons, fat ≥ 0, trace defect, d₁ bound, Huber bound, excess of mid, gain bound: 0 failures. max fat 7/4, max gain 6 | holds | none |
| 4.14 three lines | sectors (⊥, ℓ₃), (ℓ₃, ⊤) | fat(ℓ₃) = 1/2, fat(ℓ₁) = 0. (⊥, ℓ₃): d₁ = 1/2 = bound, gain −1/4. (ℓ₃, ⊤): gain 3/4 | gain can be negative; d₁ bound attained | Checks |
| 4.15 loss | random length-2 slicings | loss ≥ 0, loss = 4Σgain, Σnorm² = norm², Σtr = tr, Σexcess ≤ excess, (d) at c = 0: 0 failures | holds | none |
| 4.15 three lines | slicing ⊤ ⊇ ℓ₃ ⊇ ⊥; ⊤ ⊇ ℓ₁ ⊇ ⊥ | loss = 2 = 4(3/4 − 1/4). Bound 8r + 4max(1 − r, 0)² ≥ 4 ≥ 2. Compatible chain: loss 0 | holds | Checks |
| 4.16 shifted meshes | n = 0; k = 1 | n = 0: trim = const_a, both moment terms 0. k = 1: err = ht | holds | filed Check kept; k = 1 added |
| CATZeroSpaces addition (i)–(iii) | 20000 Euclidean (ℝ¹–ℝ³) and 20000 tripod-tree quadruples. Circle of length 4 | 0 failures. Circle: 8 ≰ 4 | holds; the CN-point hypothesis is needed | contract Checks |
| StochasticOrders addition (i)–(ii) | 89677 random discrete pairs satisfying the hypothesis (exact check at t₀ and the atoms), φ = max(x − s, 0)^p for s ≥ t₀, p ∈ {1, 1.5, 2, 3} | 0 failures. Window does not give half-line in 1437 cases | holds; (ii) is weaker than (i) | contract Check |

Points with no numeric model: Layer 1, legality, and Layer 3, receipts and views over R_g. These live in the collection's nonstandard universe. I checked them against the Lean statements: Arena.lean, Covered.lean, AE.lean, Receipt.lean, View.lean, VolView.lean and RawPts.lean were read declaration by declaration. I also checked the degenerate cases above.

Context check (pass item 2). The Lean signatures carry the standing hypotheses the README states:
- Testable I in Covered.min/max/zeros/lift and Pt.bounded.
- g.ModMass μ in Scale.ae.
- 0 ≤ t ≤ 1 via `include h k` in Curvature.lean's segment section.
- a ≤ 0 in owe_sup and the related lemmas.
- r ≥ 0 in gain_bound and loss_bound, with monotone c in loss_bound.

The 27 restated library files contain no sorry, axiom or native_decide (grep).

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None.

## Gaps (supplier additions)

Both suppliers are on main (active), so each gap entry becomes a supplier addition in the package. No section of the roadmap states a missing prerequisite in its own name.

1. `gap:ordered-field-reshetnyak-quadrilateral`. Supplier CATZeroSpaces, section "Layer 1: three definitions of CAT(0)". This is the filed addition "Metrics with values in an ordered field" with its clauses (i)–(iii). It is needed by 0.19 (clauses (ii) and (iii)), by 2.6 through 0.19, and by 4.13(c) (clause (i)).
   - `additions.accepted_ids` gives 1.4 and 1.5.
   - Open PR #8409 (ArithmeticTensorProductFormulaPartV with a CATZeroSpaces revision) adds a CATZeroSpaces §1.4, "The averaged quadrilateral inequality", a different subject. So the package should use 1.5. No roadmap cites CATZeroSpaces §1.5 (roadmaps grep).
   - The README cites the addition in layer form, "CATZeroSpaces Layer 1 (its section on metrics with values in an ordered field)", which the depcheck reads as a Layer 1 edge.
2. `gap:stop-loss-half-line-window`. Supplier StochasticOrders, section "Layer 4: Convex-type orders and martingale couplings". This is the filed addition "Stop-loss comparison on a half-line or a window".
   - Accepted id 4.6; no citation of StochasticOrders §4.6 exists.
   - Filed as an addition written for the library (G10). No section of this roadmap needs it, so it is on no Needs line.
   - 2.7(f)'s comparison names it, and the plan lists neededBy 2.7 for that reason.

## Ownership against open work

- Checked with `roadmaps grep` and `roadmaps overlaps`. Overlaps reports that this roadmap is not yet in any pull request.
- Searched by object: joint laws, pair-law/ordered-field pseudometrics, stop-loss on a half-line. Only unrelated "joint law" uses of probability turned up (PointProcesses, KalmanLQGAndSeparation, ChannelPolarization, ArithmeticStatisticsPartI), plus the CATZeroSpaces §1.4 of #8409 noted above.
- The triage's object-by-object comparison (CRLF I–IV, CATZeroSpaces, StochasticOrders, NonstandardExtensionsAndTransfer, MetricPoincareInequalities) was rechecked at the current heads:
  - CRLF I §4.2 at #6941; CRLF II §§1.1, 4.1, 7.2 at #7002; CRLF III Conventions and §§1.1, 2.1, 2.2, 3.1 at #7443; CRLF IV §§2.1–2.3 at #7652. All exist.
  - NonstandardExtensionsAndTransfer's null sets are §5.11(f) at #8484.
- All of these are comparisons, not suppliers.
- G4 was considered and decided. The a = 0 clauses of owe and d₁ are instances of the relative-rank laws, read in an ordered abelian group by HyperfiniteLengthCategoriesPartIII §0.21. That section is a board design under review, and CRLF III does not carry the reading. So the filed routes stand (G4's fallback), and 0.20 names §0.21 as a comparison.
- G8: the real-valued homes (CRLF I §4.2, II §§1.1, 7.2, IV §§2.1–2.3) are named in the Locators of 0.17 and 0.19.
- G8's optional Example (the L² filtrations of a continuous rank lattice as a pair-law cone over ℝ) is omitted. I did not verify that the sup-convolution and the dilations act pointwise in the joint rank measure. The weighted models are given instead.

## Sources

- OAI26TSF: the locators of sources.toml were re-checked at the running heads.
  - Prop 3.7, p. 44 (OAI26TSF line 2173)
  - Lemma 3.9, p. 45 (OAI26TSF line 2211)
  - Def 3.11, Lemmas 3.12 and 3.13, p. 46 (OAI26TSF lines 2249, 2256, 2280)
  - §7.3.6, from p. 138 (OAI26TSF line 6810)
  - "The triangle and four-point inequalities", p. 140 (OAI26TSF line 6947)
  - the rescaling passage and Def 7.22, p. 141 (OAI26TSF lines 6981, 6990)
- OAI26lib, keyed by RC/Flags/View.lean as before.
  - The other 25 restated files were fetched through the sources service into scratch manifests (one per file) at commit 25d68c0. File line = extraction line − 4.
  - Locators in the README are file plus declaration names (the family convention, Part I triage C5). There are no line numbers.
- sources.toml: only `cited_for` was updated, to the new ids, and the OAI26lib locator wording. No key was added.
- **Could not read:** lean/OAI/NumberTheory/RankCircuits/Flags/Flat.lean, the tactic flat. The triage found the sources service refuses it as not a document; I did not retry by hand. 1.2 names it only as the home of the tactic, and no statement depends on it. No references request is needed.
- **Statements new with the source.** OAI26TSF and OAI26lib are the only references, so these statements are taken to be new with them:
  - the arena and pair-law-cone axiomatics;
  - covered families, the a.e. filter in the collection's legality form, receipts and views;
  - the R_g-valued geometry;
  - hyperproducts, integral flags, quadGap/excess/Rect/flatness, sectors and fat/gain/charge, the loss bounds, and shifted meshes.

  Classical facts are cited through roadmaps that carry their classical sources: the CN inequality, Reshetnyak and Busemann (CATZeroSpaces §§1.1, 1.3, 2.1), the stop-loss form (StochasticOrders §4.1) and Koksma (ProbabilisticAndMetricNumberTheory §2.7).

## Dependency check and section check

```
candidate: HyperfiniteLengthCategoriesPartVI is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartIV (the intake inserts it when its design is accepted)
depcheck: 121 roadmaps, 554 edges, 0 problem(s)

sections: 0 finding(s) against 552aee69c373 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

An earlier run of the same check, before one negation sentence was dropped from a Dependencies paragraph, gave 125 roadmaps and 563 edges, also with 0 problems. The graph also depends on the open-pull-request index, which refreshed between the two runs.

Further checks:
- `gates.scan_process_residue` on the README returns [].
- No name of dropped-names.txt occurs in the README.
- `roadmaps resolve` lists only the five sibling parts, which are board-only ("no roadmap … on main or in an open pull request"). This is expected, and they are cited in bare form on Needs lines.
- The citereader on the Needs and Dependencies spans reads these edges: Part IV 76, Part II 60, Part I 32, Part III 12, Part V 10, and CATZeroSpaces Layer 1.
- Library names in backticks were checked at the pins in the source files: `Real.sq_sqrt'` (√x ^ 2 = max x 0), `Real.sqrt_nonneg`, `Finset.card_biUnion_le`, `IsStrictOrderedRing`, `Filter`, `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`, `MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi`.
- `lanes.design.validate_plan` returns []. Summary line: "5 layers, 20 targets, 41 tests, 2 gaps (2 for suppliers)".

## Filed text

| Filed section | Where | Carried |
| --- | --- | --- |
| Scope, statuses, notation | Summary, Conventions | reworded; statuses T1/definition/cited carried; 3.9's relative status carried as filed |
| §1 Arenas | 1.1 (joint law: 0.17 at K = R_g) | reworded (joint law stated once, over K, and read at R_g); axioms (J), (A), (S), (O), (B), (R) as filed |
| §2 Derived operations; joint calculus | 1.2; general form 0.17 | same; (a)–(c) as filed; the tactic flat described, not a target |
| §3 Covered families | 1.3 | same; (b) cited: HyperfiniteLengthCategoriesPartII §3.8(a) (as filed); locator slip corrected (Doubts) |
| §4 a.e. filter | 1.4 | same; filed Check kept |
| §5 Identities and order | 2.5; general form 0.18 | same |
| §6 Metric, four-point, CAT(0) | 2.6; general form 0.19 | same; routes of (b) and the gap form through the filed CATZeroSpaces addition (G3), the collection's cone-algebra route named |
| §7 Hinge functionals | 2.7; general form of (a)–(c), (e) in 0.20 | same; (d), (f) arena-only with the filed routes |
| §8 Receipts | 3.8 | same |
| §9 Arena of views (headline) | 3.9 | same; status as filed (T1 from Part IV §4.13 opening/(a)/(b)/(d), and Part IV §4.13(c) and Part V §4.17(a)–(b) T2 there); filed Check kept |
| §10 Volume views | 3.10 | same |
| §11 Hyperproducts | 4.11 | same |
| §12 Integral flags | 4.12 | same |
| §13 Midpoints, quadGap, Rect, tapes | 4.13 | same; (c) routed through addition (i) as filed |
| §14 Sectors | 4.14 | same |
| §15 Gradings and loss | 4.15 | same |
| §16 Shifted meshes | 4.16 | same; filed Check kept |
| Addition to CATZeroSpaces §1.3 | Exact supplier contracts, From TauCetiRoadmap.CATZeroSpaces (end of Layer 1, id 1.5 at the package); gap ordered-field-reshetnyak-quadrilateral | same (statement and route as filed) |
| Addition to StochasticOrders §4.1 | Exact supplier contracts, From TauCetiRoadmap.StochasticOrders (end of Layer 4, id 4.6); gap stop-loss-half-line-window | same |
| Citation NonstandardExtensionsAndTransfer §11(f) | 1.4 Locators | same text, cited at its present id §5.11(f) (its pull request numbers its filed §11 as §5.11, L.k form) |
| Citations of CATZeroSpaces §§1.1, 1.3, 2.1; CRLF III Conventions, §§1.1, 2.1–2.2; StochasticOrders §4.1; RealFunctionsDerivativesAndVariation §2.2; ProbabilisticAndMetricNumberTheory §2.7 | Locators of 0.19, 0.20, 2.6, 2.7, 4.16; Scope (comparisons) | same |
| Citations of Parts I–V | Needs lines (bare L.k form) and prose (§L.k) | same sections, at their L.k ids |
| End goal (Why it matters) | Summary, first paragraph | reworded |

## Beyond the filed text

- Layer 0 (0.17–0.20): pair-law cones over an ordered field with square roots, with the joint calculus, identities, metric, CAT(0), sorting and hinge geometry. This is triage G2.
- The remark in 1.1 that each object of an arena is a pair-law cone over R_g.
- The route order of 0.19 under G3: CAT(0) first, then the triangle inequality, then (b) through the addition.
- Checks marked "added" in the table above:
  - the weighted model;
  - the direction of owe;
  - the truncated action and the √ map;
  - the box-tail sharpness;
  - four-point sharpness, strict sorting, the clamp;
  - a ≤ 0 needed in 0.20(c), 2.7(d)'s need for legality, 2.7(f) in one arena;
  - receipt mass, fine view, the volume-unit cases;
  - hyperproducts over one and no index, ZSeg cardinality, floor of a constant;
  - the three-lines computations of 4.13–4.15, and k = 1 in 4.16.
- Comparisons named beyond the filing, per triage G8: CRLF I §4.2, CRLF II §§1.1, 7.2, CRLF IV §§2.1–2.3, and HyperfiniteLengthCategoriesPartIII §0.21.
- Downstream consumers listed with their ids mapped to L.k.

## Doubts about the filed text

- **Plain slip, corrected.** The §3(b) Source places the library's own tiny positive at "F/MeanValue.lean:19–26". Those lines are Scale.covered_Icc, the interval clause of §3(a). The library's tiny positive is exists_tiny_pos in RC/Flags/Covered.lean, with witness 1/v(G)^idx as filed. 1.3's Locators say so (triage G5).
- **Unread tooling.** RC/Flags/Flat.lean, the tactic flat that the filed §2 describes, could not be read through the sources service. Its status is unaffected, since no statement rests on it.
- No filed statement was found false.
  - Every clause of §§5–7 and §§13–15 passed the model checks above.
  - §7(e) holds for every a, b, as filed with no order hypothesis.
  - The status "a declaration with a closed term in files with no sorry, axiom or native_decide" holds for the 27 files read.
