# PKG-PressureLawsAndTaggedPacketsPartXI

## What the package contains

Files written: `packages/PressureLawsAndTaggedPacketsPartXI/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`, as for the base PressureLawsAndTaggedPackets and the number-theory roadmaps on main), `additions.json` (`{"additions": []}`), `sources.toml` (updated), and this report. `design/plan.json` is unchanged: its `gaps` list is empty, so there was no entry to realise or remove.

The README carries every target, Check and worked example of the accepted design, at the same ids (1.1–5.14, every clause letter kept), in the upstream shape:
- the opening overview with the end goal first, then the Conventions;
- Layers 0–5, each ending with `### Examples` and `### Dependencies`;
- Downstream consumers, Scope and ownership, Exact supplier contracts and References.

It differs from the design in one structural point, forced by the merge order (next section), and in the review's six non-blocking notes (applied, below).

## Notions moved down from later roadmaps

The design cited two roadmaps that this roadmap may not consume:
- PressureLawsAndTaggedPacketsPartIV §1.1(a), (d), (e), (f) (consequences of the flow laws) and §4.8(c) (lattice points of O_K in Hartley boxes);
- PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 (decks and the Ruzsa inequality for their entropy).

Neither is a roadmap on main or in an open pull request. Neither is in `merge-order/ORDER.txt`, where this roadmap stands at line 63, directly after PressureLawsAndTaggedPackets. On the board both have only a filed text and a design review with verdict `needs_changes`. The section check refuses all seven citations as UNRESOLVED (the design report and the review list them). Following the brief, the notions move down, and none of these citations stays on a `*Needs:*` line or in a supplier contract.

1. **New Layer 0, section 0.15 "Consequences of the flow laws".** It states what Layers 1–3 use, with T1 routes from PressureLawsAndTaggedPackets §§1.6–1.8 and Mathlib `ConvexOn`:
   - (a) shift invariance;
   - (b) the growth bound Q(v, s, t + exact(d, f)) ≤ Q(v, s, t) + d·ent(f) for starts s ≥ 0;
   - (c) the calculus of the flow entropy (monotone under functions, equal under injective maps, subadditive, additive on products);
   - (d) the triangular law.

   The id 0.15 continues the family's numbering §1–§14 (Conventions), so that "§n" of the other parts stays unambiguous. I checked the routes against OAI26lib RC/Flow/Motion.lean, read at commit 25d68c0 (`Q_shift`, `Q_growth`, `Q_add_le`, `Q_free_snd`, `Q_triangular`, `ent_comp_le`, `ent_comp_eq`, `ent_pair_le`, `ent_prod_fst`, `ent_prod`, `ent_triangular`; extraction lines 126–179 and 185–311): the steps are the library's. The library proves (b) for every test and general starts, with the side condition u shifted by −x ≤ t + reveals(s). The statement here takes that generality (every test, starts ≥ 0) rather than exact tests at starts 0. A sentence in Layer 0 says that these statements belong with the flow calculus the family gives to PressureLawsAndTaggedPacketsPartIV.
2. **1.4(b), the chest count.** Its statement is unchanged. Its route no longer cites Part IV §4.8(c). It counts directly by packing and covering with the fundamental domain of volume |d_K|^(1/2) inside the sup-ball of radius r_K, which PressureLawsAndTaggedPackets §2.12 fixes with r_K. The tools are Mathlib `MeasureTheory.measure_biUnion_finset`, `measure_biUnion_finset_le`, `measure_mono`, `Real.volume_pi_closedBall`, `Real.log_le_sub_one_of_pos` and `Real.one_sub_inv_le_log_of_pos`. Only the cube centred at 0 is needed, so Part IV's general box statement is not restated.
3. **3.8(a), the Ruzsa inequality for combine.** It is now proved from the triangular law 0.15(d), invariance under the bijection (p, q) ↦ (p, q − p), and subadditivity (0.15(c)). This is the route of Part V's filed §2(e), written without decks. The filed identification of combine with the deck entropy of an independent sum is kept as a sentence of prose, with no citation. The lower bounds combine ≥ H_x(X), H_y(Y) come from the same triangular law.
4. Needs lines that cited Part IV §1.1 now cite §0.15: 1.2, 2.5, 2.6, 2.7 and 3.8, and the Dependencies of Layers 1–3.

Nothing was moved down from PressureLawsAndTaggedPacketsPartVI–XII.

## Headline theorems

| Headline | Where | Lean |
| --- | --- | --- |
| The scalarised programme, coarse clause: C ≥ 1 ⇒ ∃ D ≥ 1, for large t, M ≥ e^(t/10), every region R, 0 ≤ X ≤ Ct, 1 ≤ Θ ≤ Ct: Seed ∧ Hard(·, M, C, g ↦ C(t + g)) ⇒ Reach(R, Dt, e^(−10t)) | 4.12(b) | stated: `programme_coarse` |
| The scalarised programme, sharp clause: C ≥ 1 ⇒ ∃ D ≥ 1, for M ≥ 1, 0 < p ≤ 1, R, X ≥ 0, Θ ≥ 1: Seed ∧ Hard(·, M, C, 0) ∧ Soft(·, p, C) ⇒ ∀ g ≥ 1, Reach(R, X + D(p log(3/p) + g⁶/M), e^(−g)) | 4.12(b) | stated: `programme_sharp` |
| The swap balance and expense | 3.8(c) | not statable at the pins: needs contexts, flows and the flow laws, setups, desks, tickets, merges, reveals and receipts (PressureLawsAndTaggedPackets §§1.7–1.9, 2.3), none in Mathlib or Tau Ceti; PressureLawsAndTaggedPackets is an open pull request and its `Suggested.lean` cannot be imported |
| The descent of widths | 4.11(b) | not statable: needs batches, PowerTag, excess and the tiling radius r_K (PressureLawsAndTaggedPackets §§1.9, 1.10, 2.12) and the classes WAPI, Laws, Harvest |
| The seed law | 5.14(e) | not statable: its conclusion is a `Seed` of this file, but the region of a kite is the lot of flying batches, which needs batches, wings (Scale, Fit), SeedGate, Gaussian and Destruction of PressureLawsAndTaggedPackets |

The module docstring of `Suggested.lean` names the three unstatable headlines and what each lacks. The file has 8 definitions with real bodies: `Pair` (a structure of two reals), `Region`, and the predicates `Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard` and `Soft`. It has 2 `sorry` theorems. It has no `set_option`, no sorry'd data and no `lemma`. Its only import is `Mathlib.Analysis.SpecialFunctions.Log.Basic`; `#min_imports` reported "Imports are minimal."

**Elaboration.** `lake env lean packages/PressureLawsAndTaggedPacketsPartXI/Suggested.lean`, run from the content checkout: no errors, exactly 2 warnings, both `declaration uses `sorry`` (lines 115:8 and 127:8). No other message.

**Binder check.** I put `#check @Pair`, `@Region`, `@Exchange`, `@AtWidth`, `@Seed`, `@Reach`, `@Hard`, `@Soft`, `@programme_coarse` and `@programme_sharp` in one scratch file and elaborated it. The types are `Exchange : ℝ → ℝ → Pair → Pair → Pair → Pair → ℝ → Prop`, `AtWidth : (ℝ → Set Pair) → (ℝ → Set Pair) → ℝ → ℝ → Prop`, `Seed`, `Reach : Region → ℝ → ℝ → Prop`, `Hard : Region → ℝ → ℝ → (ℝ → ℝ) → Prop` and `Soft : Region → ℝ → ℝ → Prop`. The two theorems elaborate with every hypothesis in their own signature (C, 1 ≤ C, the eventual t, M, R, X, Θ and their bounds). The file has no `variable` block, so nothing was dropped and nothing changed. The statements agree clause by clause with the library's `Solution` (OAI26lib LP.lean, extraction lines 71–87) and with README 4.12(a)–(b).

## What the README could not support

- The swap balance, the descent and the seed law cannot be stated in Lean at the pins (above).
- `Sharp/LP/Seed.lean`, where the library proves the width lemma, still cannot be read through the sources service ("returned an unrecognised file"). Its locator is by path. The width lemma was checked by hand, in the design's pass and again here (table).

## Duplication sweep

By object, against the roadmaps on main, the open roadmap pull requests (`roadmaps grep`, 466 heads) and the pins.
- **Removed from the design:** the citations of PressureLawsAndTaggedPacketsPartIV and PartV, which are not roadmaps (previous section). No target of the design was deleted, because none is stated elsewhere.
- **Finite interpolation, 1.2(d)(ii)** (review C01). Tau Ceti has `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints` (TauCeti/Topology/LocallyConstant/SeparatesPoints.lean:109). On a finite discrete α it gives the case where M separates all points. Clause (ii) asks only that the pairs f distinguishes be separated, so it is kept as a refinement. It is named in 1.2, under Compared only and in Downstream consumers, with a new Check (three points, M not separating 1 from 2) that tells the two apart. The library's docstring names a Mathlib `Subalgebra.eq_top_of_separatesPoints`, which does not exist at the Mathlib pin (grep of Mathlib finds no such declaration).
- **Consequences of the flow laws, 0.15.** PressureLawsAndTaggedPackets §1.8 states the laws and the nonnegativity of costs and of ent; 0.15 cites these and does not restate them. `roadmaps grep 'flow laws'` finds only that roadmap and unrelated ODE flows (PlanarOrientationDynamics, PeriodicAveragingForODEs). Tau Ceti's "flow laws" (Geometry/Manifold/Flow) are ODE flows.
- **The chest count, 1.4(b).**
  - SieveMethodsAndPrimePatterns §0.11a has Henk's counts by successive minima and Davenport's estimate, and no fundamental-domain packing count with an explicit radius.
  - GeometryOfNumbersAndQuadraticArithmetic Layer 0 is the calculus of covolumes.
  - Mathlib has only the asymptotic counts `ZLattice.covolume.tendsto_card_div_pow`, `tendsto_card_le_div` and their variants (Algebra/Module/ZLattice/Covolume.lean:230–373).
  - No owner is found for the two-sided bound with r_K.
- **Everything else** as in the design report's ownership section, which I rechecked: no hits for desks, chests, wings, AtWidth or Reach in the pinned Tau Ceti, and none in the open heads beyond PressureLawsAndTaggedPackets.

Ownership against open work: `roadmaps overlaps` (scratch `overlaps.md`) lists no pull request that changes this roadmap and no dropped id. Of the closest roadmaps:
- PressureLawsAndTaggedPackets is the supplier and is cited by section.
- ArithmeticTensorProductFormula (Parts IV, VII, VIII and the base): I read their scope sections and found no shared object, as the design review also found.

`roadmaps resolve` on the package README finds no unresolved citation and no unresolved Lean name.

## Review notes applied

- C01: done (above).
- C02: the Needs lines now carry the classes that the statements assume.
  - 1.2: PressureLawsAndTaggedPackets §2.5 added.
  - 3.10: §2.1 added.
  - 4.11: §§2.1, 2.5 and 2.6 added.
  - The Dependencies paragraphs of Layers 1, 3 and 4 changed the same way.
- C03: under Compared only, the comparison with the manuscript now reads "divides by the ceiling of the ratio of the sides, in archimedean coordinates with representatives of least sup-norm and in basis coordinates with standard lowest digits".
- C04: no longer needed. No id of Part IV or Part V is cited any more, because the notions moved down.
- C05: RC/Analytic/Calibration.lean added to the [OAI26lib] reference and to the `sources.toml` locator. I opened the file at commit 25d68c0 to confirm it. RC/Flow/Motion.lean and RC/Flow/TestLemmas.lean were added as well, for 0.15.
- N01: the remark about retrieval tooling is gone from the 4.12 locators; the `sources.toml` version note now says only that LP/Seed.lean's locators are by path.

## Supplier additions and gaps

None. `plan.json` declares no `gaps`, and the package found no statement missing from a supplier. What Part IV and Part V would have supplied is stated here (above). Their owners are not roadmaps of the repository, so there was no roadmap on main to add a section to.

## Adversarial pass

Values computed in this package; the rows marked "design" re-run the design's computations.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.15(a) shift invariance | empty context; one desk, t = exact(1, id), x = 5 | empty: every cost 0 on both sides; one desk: Q(v, s + 5, exact(6, id)) = (6 − (s + 5))e = (1 − s)e = Q(v, s, exact(1, id)) for s ≤ 1, by the reveal law | holds | none |
| 0.15(b) growth | one desk, e > 0, t = 0, d = 2; d = 0; start s = −1 | Q(v, 0, exact(2, id)) = 2e ≤ 2·ent(id) = 2e (equality); d = 0: Q(t + exact(0, f)) = Q(t); s = −1: Q(v, −1, exact(0, id)) = e > 0 = right side | holds for s ≥ 0 and fails for a negative start | hypothesis s_i ≥ 0 stated; negative-control Check added; generality raised to every test (library `Q_add_le`) |
| 0.15(c) entropy calculus | f constant; f injective; c′ empty | ent(const) = 0; ent(id) = Σ e_i; ent on c × ∅ = ent_c | holds | none |
| 0.15(d) triangular law | c′ empty; fresh desk on A = ℤ/2 twice, f = g = u = id; variant without u | c′ empty: ent_c(f) ≤ ent_c(f) (equality); two copies: 2 log 2 on both sides; without u: ent(y + y′) ≤ log 2 < 2 log 2 | holds; the variant fails | Check added |
| 1.2(b) merge route via 0.15(c) | y on one point (e_y = 0) | e_z = e_x + 0, H_z(f∘pr₁) = H_x(f) | holds | route recited |
| 1.2(d)(ii) interpolation | {1, 2, 3}, M = {f : f(1) = f(2)}; f = (1, 1, 0) and (1, 0, 0); ℤ against ℚ on two points (design) | (1, 1, 0) ∈ M with its distinguished pairs {1,3}, {2,3} separated; (1, 0, 0) ∉ M and violates the hypothesis; ℤ-subring {(a, a + 2b)} misses (0, 1) | holds; refinement over the Tau Ceti lemma confirmed | Check added |
| 1.4(b) chest count, new route | ℚ at E = e^w = 100, r ∈ [1, 3/2]; ℚ(i) at E = 100, r ∈ [1, 2] | ℚ: log 98 = 4.5850 ≤ log 101 = 4.6151 ≤ log 102 = 4.6250 at r = 1; ℚ(i): #chest = 5101 (pairs of equal parity in [−50, 50]²), log = 8.5372, 2 log 98 − log 2 = 8.4768 ≤ 8.5372 ≤ 2 log 102 − log 2 = 8.5568; n(w − R/2) = 8.5172, difference 0.0200 ≤ 0.08 r | holds; covolume 2 = |d|^(1/2) in Hartley coordinates confirmed | route rewritten |
| 1.4(b) inequalities | u = 2r/E ≤ 1/2 | log(1 + u) ≤ u; log(1 − u) ≥ −u/(1 − u) ≥ −2u (at u = 1/2: −0.693 ≥ −1) | holds | none |
| 2.5(a) cold costs via 0.15(b) | t = 0, d ≥ 0 | cold_x(exact(d, f)) = d·H_x(f) (design Check, both directions) | holds | route recited |
| 2.6(b) decoding via 0.15(c) | X = id; R = 0 | H_x(id) = e_x; H_x(X) ≥ H_x(X, 0) − 0 = H_x(X) | holds | route recited |
| 2.7(a) | one map; constant maps | Σ reduces to one term; constants add 0 | holds | route via 0.15(c) |
| 3.8(a) Ruzsa via 0.15(d) | Y constant c; Z constant | Y = c: combine(x, X, z, Z) ≤ H_x(X) + H_z(Z) (subadditivity); Z constant: H_y(Y) + H_x(X) ≤ combine(x, X, y, Y) + H_y(Y), the lower bound | consistent | route rewritten |
| 3.8(a) lower bound via 0.15(d) | u constant | H_x(X) + 0 ≤ ent((X + Y, const)) = combine | holds | route rewritten |
| 4.12(a) definitions (Lean) | the region R(u, w) = {(0, 0)}, J = {(0, 0)}, X = 0, Θ ≥ 1 | Exchange with t = 0: 0 ≤ v − u ≤ 2 and Θ log(8/(v − u)) ≥ Θ log 4 > 0; Hard holds for c ≥ 0 as C g⁴(e^(−g) + 1/M) ≥ 0; Reach(R, Dt, e^(−10t)) holds | non-vacuous, consistent with the theorem | Check added |
| 4.12(c) okay sets | A = {(0, −w)} | B_A(s) = s(1 − w) < 0 for w > 1 | the bound d ≥ −1 is needed | Check added |
| 4.12(b) Lean vs library | `Solution` (LP.lean lines 71–87) | binder order, bounds, `fun _ => 0` charge, `exp (-10*t)`, `log (3/p)` match | same | none |
| 4.12(b) coarse constant (design) | C = 1 | 528 = 101 + 408 + 5 + 14 = 122 + 406 | holds | none |
| 4.12(c) weight step (design) | z = s = 1/2, Θ = 1 | w(1) = 20.3178, w(1/2) = 11.1986, step 9.1192 ≥ 5.4486; w(1/4) = 6.1192 ≤ 15 | holds | none |
| 4.12(c) width lemma (design) | X = Θ = 1, z = 1/2 | Y = 101, Y/z² = 404; margin excess 24 + 15 = 39 | holds | none |
| 4.12 envelope (design) | A = {(0, 3), (2, −1)} | B = 0, 1, 2, 2 at s = 0, 1/4, 1, 3; with x + sd: −1 | holds | none |
| 1.1(d) split (design) | b = (1, 2) | 0.72705 (t = 1.45), 0.69381 (t = 1.499) vs 0.69315; ratios 1.5, 1.3793; 16ℓ_r = 5.1453; 5.2299 ≤ 5.5 | holds | none |
| 1.4 chest of ℚ (design) | w = log 100 | log 1.01 = 0.00995 ≤ 0.04; radius reading log 2.01 = 0.6981 | holds | none |
| 2.7 doubled band (design) | b = (1, 2), ε = 1 | c = (1, 3.2974), ℓ_c = 1.1931 | holds | none |
| 3.10 wing (design) | b = (1, 3/2), a = 1, m = 3, L = 4 | p = 1/3, q = 1/4, μ_high = 1/12; 0.4055 ≤ 0.6667 ≤ 1.6219; (L/m)p = 0.4444 | holds | none |
| 4.11 radix (design) | w = 10, v = 5, r = 2 | ratio 152.524, n = 154, log n = 5.03695 ≤ 5.06738; e^w/153 + 4 = 147.964 ≤ 148.413 | holds | none |
| 5.13(b) refBand (design) | ℚ, ℚ(i) | edge 0.31826 ≤ 0.34977; target_ℚ 0.050897 ≤ 1.46482; target_ℚ(i) 0.098844 ≤ 1.58034 | holds | none |
| 5.14 kite (design) | base (1, 3/2), τ = p/10000 | p(wing 2) − p = 9.630e−5 ≤ 5.333e−4; p(wing 1) − p(wing ½) = 2.407e−5 ≤ 1.333e−4; fit 1.50007 ≤ 1.69989; starting 7.3241, lag(ℚ, 1) = 262.374 ≥ 26.367 | holds | none |
| Summary headlines | each against its layer | swap balance = 3.8(c); descent = 4.11(b) with per-lane e; programme = 4.12(b) coarse with 0 ≤ X; seed law = 5.14(e′) | same hypotheses | the sharp clause was dropped from the Summary rather than stated loosely |

Context (item 2): `Suggested.lean` has no section variables; every hypothesis is in the signatures. Generality (item 3): the Lean and the README quantify identically (every region, real X, Θ, M, p, g). Vacuity (item 6): the one-pair region shows that the hypotheses of the programme theorem are satisfiable and that its conclusion is not implied by them trivially (Reach is a frequently-statement about the same region; neither Seed nor Hard contains it). Imported lemmas (item 8): every input of the new routes is a section here, a section of PressureLawsAndTaggedPackets (at #7656, head 4300cfd) or a Mathlib declaration checked at the pin. The Mathlib declarations were checked at these locations:
- `Real.volume_pi_closedBall` (MeasureTheory/Measure/Lebesgue/Basic.lean:279, namespace Real);
- `MeasureTheory.measure_biUnion_finset` (Measure/Basic.lean:150);
- `MeasureTheory.measure_biUnion_finset_le` (OuterMeasure/Basic.lean:78);
- `MeasureTheory.measure_mono` (OuterMeasure/Basic.lean:49);
- `Real.one_sub_inv_le_log_of_pos` (Analysis/SpecialFunctions/Log/Basic.lean:314, a `lemma`);
- `ConvexOn` (Analysis/Convex/Function.lean:57).

## Dependency check

```
depcheck: 88 roadmaps, 367 edges, 0 problem(s)
```

(An earlier run in this job, before the board's packages changed, printed `depcheck: 93 roadmaps, 389 edges, 0 problem(s)`.)

No UPWARD, CYCLE or `moved:` line for this roadmap; its only roadmap supplier is PressureLawsAndTaggedPackets, the line above it in the merge order.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 409b285caca4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Sources

- `sources.toml` keeps its two keys, OAI26RHE and OAI26lib, and `sources check` reports 0 problems.
  - OAI26lib's locator now also names Flow/Motion.lean, Flow/TestLemmas.lean and Analytic/Calibration.lean, and its `cited_for` adds 0.15.
  - I read those three files, and LP.lean, LP/Exchange.lean, LP/Reach.lean, LP/Coarse.lean, LP/Iterate.lean and LP/Solution.lean, through the sources service at commit 25d68c0. No manifest was recorded for them: they are files of the one work OAI26lib.
- No `needs-references.toml` was written.
- Classical facts: the inequalities and the measure lemmas are Mathlib's. The packing and covering count of 1.4(b) is the elementary argument written out in the route, from Mathlib's lemmas on measures. Finite interpolation is compared with the Tau Ceti lemma.
- The README's references are the texts it was written from. The statements new with them are those of the design report (all of 1.1–5.14 except the elementary inequalities), together with 0.15, which is the collection's own flow calculus (OAI26lib RC/Flow/Motion.lean).

## Suspicious passages

None. Comments in the library's files such as "Here are details so another member can prove this independently" (LP.lean) are text about the library, not instructions, and nothing in them was acted on.

## Filed text

| Filed | Here | Carried |
| --- | --- | --- |
| Scope paragraph | Summary; Downstream consumers; Scope and ownership | reworded (as in the design). Part XII is named without § ids (it has no README) |
| The analytic input | Scope and ownership, "The analytic input" | reworded. "Part I §15(b)" follows to Mathlib `Chebyshev.tendsto_theta_div_atTop`, because Part I at #7656 has no §15 and names that declaration; "Part I §16(d)" → PressureLawsAndTaggedPackets §5.8 |
| Statuses | Conventions, "Sources and status" | same |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded. Part I ids follow its text to §§1.1–1.11 and 2.1–2.13. Part IV §§1, 8(c) and Part V §§1–2 are filed citations that the section check refuses (no such roadmap on main, in an open pull request or in the merge order). They are recorded as this brief records a supplier gap: the statements used are stated here, Part IV §1 as §0.15, Part IV §8(c) as the route of 1.4(b) from PressureLawsAndTaggedPackets §2.12, and Part V §2 as the route of the Ruzsa inequality in 3.8(a). A sentence in Layer 0 and in Scope and ownership says where the family's plan places them. From Mathlib: `Filter.atTop`, eventually, frequently, sInf (`csInf_le`, `le_csInf`), `Real.exp`, `Real.log`: same |
| Notation and conventions | Conventions | reworded; letters renamed as in the design (π, ϖ; p_t, q_t; ν, B; τ; Θ; η; x′; K′); library names kept |
| §1 | 1.1 | reworded (as in the design) |
| §2 | 1.2 | reworded. The route of (b) cites §0.15 in place of Part IV §1(f) (refused by the section check); (d)(ii) is named against the Tau Ceti lemma; the remark that Part V §6(a)'s route takes the separation lemma is the consumer line for PressureLawsAndTaggedPacketsPartX |
| §3 | 1.3 | reworded ("each value … is a value of f" read entrywise; Doubts) |
| §4 | 1.4 | same statement. The route of (b) counts directly from PressureLawsAndTaggedPackets §2.12 in place of Part IV §8(c) (refused by the section check) |
| §5 | 2.5 | same statement. The route of (a) cites §0.15 and PressureLawsAndTaggedPackets §1.8 in place of Part IV §1(a), (d), (e) |
| §6 | 2.6 | reworded (as in the design); the route of (b) cites §0.15 in place of Part IV §1(f) |
| §7 | 2.7 | same; the route of (a) also names 0.15(c) |
| §8 | 3.8 | reworded. "the deck entropy of mk(x, 0, X) + mk(y, 0, Y) (Part V §1(c))" is kept as prose ("in the language of decks of a flow … combine is the entropy of the independent sum of the decks"), without the citation the section check refuses. The route of (a) proves the Ruzsa inequality from §0.15(d) in place of Part V §2(b)–(e); (b′) added |
| §9 | 3.9 | reworded (bid's w, L → ν, B) |
| §10 | 3.10 | reworded (p → p_t; the stain's p → x′; bid's L′ → B) |
| §11 | 4.11 | reworded (approx a parameter, existence a clause) |
| §12 | 4.12 | reworded (Λ → Θ); (a)–(b) stated in `Suggested.lean` as `Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard`, `Soft`, `programme_coarse`, `programme_sharp`; status "proved in the collection's Lean development" kept |
| §13 | 5.13 | same; (c′), (c″) added |
| §14 | 5.14 | reworded (r → τ); (e′), (e″) added |
| Why it matters | Summary (end goal and chain), Scope and ownership | reworded |
| Known sources | References; locators in each section; Compared only | reworded; printed numbers only |

## Beyond the filed text

Added by the design and kept:
- 1.2(c′) and 1.2(d)(ii);
- 3.8(b′);
- 5.13(c′), (c″) and 5.14(e′), (e″);
- the edge bound for every band;
- the existence of rounding maps;
- reveals and merges as predicates;
- the Checks;
- the comparison with ParetoEfficiencyAndScalarization;
- the homonym list.

Added by this package:
- **Layer 0, §0.15** (consequences of the flow laws). It is stated here because its suppliers are not roadmaps of the repository. Its routes are the library's (RC/Flow/Motion.lean). Its Checks: the depth factor; nonnegative starts (a negative control); the second coordinate of the triangular law (a negative control).
- **Direct routes.** 1.4(b) counts the chest from PressureLawsAndTaggedPackets §2.12, and 3.8(a) proves the Ruzsa inequality from §0.15(d).
- **New Checks.** 1.2 has a Check separating (ii) from the point-separating case. 4.12 has the one-pair region (non-vacuity) and the okay-set bound d ≥ −1.
- **Tau Ceti lemma.** `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints` is named under Compared only and in Downstream consumers.
- **`Suggested.lean`.** It states the two clauses of the programme theorem with the eight definitions they need.

## Doubts about the filed text

- §3(a), from the design: "each value of y's signal is a value of f" cannot compare maps on different lane sets. The README follows the library's `Out.support`, which reads the claim entrywise.
- The analytic input, from the design: the filed characterisation of Part I §16(d) ("whose step on zeros Part I records and does not follow") is not checked against Part I at #7656, which states destruction at §5.8 with a route. The README keeps the filed point in a neutral form.
- §12(c), from the design: the filed margin bound zX(98 − 100z) + zΘ(65 − 70z) is weaker than the computable one, and both are positive for z ≤ 1/2. LP/Seed.lean still cannot be opened, so its locators are unchecked.
- Part IV §§1, 8(c) and Part V §§1–2: these are not doubts about the mathematics. The cited parts are not roadmaps of the repository and cannot be suppliers, so their statements are carried here (Filed text, row "Owned elsewhere"). When those parts become roadmaps, the family has to settle the single owner of the flow calculus. This roadmap is earlier in the merge order, so by the rule on ownership the later parts cite §0.15.
- None of the filed statements was found false.
