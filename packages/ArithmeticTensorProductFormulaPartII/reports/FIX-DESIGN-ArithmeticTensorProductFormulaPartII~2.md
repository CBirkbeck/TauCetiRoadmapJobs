# FIX-DESIGN-ArithmeticTensorProductFormulaPartII~2

Repair of the review REV-DESIGN-ArithmeticTensorProductFormulaPartII of 174e81a: 6 findings, 1 small correction and 1 question for the author.
Files changed: `packages/ArithmeticTensorProductFormulaPartII/design/README.md`, `design/plan.json` and `sources.toml`.

## F01 (P2) — applied differently

Old: units "planned … (proposed §11.6/§3.11)", cited by layer description; CN a gap.
New: units carry the next free ids StandardDistributions §11.6, §3.11, cited by id in routes, Dependencies, Scope and contracts; Needs lines keep the title form (the gate refuses the id there). plan.json: CN gap removed (4.5 is ours); gap `detail` holds each unit.

## F02 (P1) — applied

§3.11(b): "independent of V, and x ≠ 0" → "independent of V, b ≠ 0, and x ≠ 0". (c): the degenerate variable has law δ_0, not the Laplace law of scale 0 (the zero measure). New negative-control Check. Same repair in 1.5's route (b = t/n ≠ 0), the Tau Ceti contract and the plan gap.

## F03 (P2) — applied

6.4(f) keeps its identities; subadditivity, the via inequality and the bound move, wording unchanged, to new 6.8 "(f), continued" (needs 6.4, 6.5). 6.5 now needs 5.2, 6.2, 6.3, not 6.4. 6.6, 6.7, 7.2 and 7.3 cite 6.8. Order: identities → increment → attachment and bound. "Two taps" moves with the bound.

## F04 (P2) — applied

New 7.5 "Convexity of U", clause (e), with hypotheses goodness, site combination and score inequality; needs 6.6, 6.7, 7.1, 7.2; route strict gap → limit → any H (FlatMix.lean). 7.3 and 7.4 cite 7.5(e); 7.4's Needs drop 4.4, 4.6, 6.6, add 7.5. Order 7.2 → 7.5 → 7.3 → 7.4. Extrusion and formula statements unchanged.

## F05 (P2) — applied

4.1 Check "Merging all sites": "P∘f has width 0 on every set … at one site costs 0" → the pull-back width vanishes on nonempty finite s (f(s) = {a}), so pair distance and label prices W({a})·ln|X| are 0; W(∅) stays free; under the 3-adic entry size the one-entry tensor 3 keeps price −ln 3 ≈ −1.098612.

## F06 (P2) — applied

2.1 alternative route: |Λ(A) − ν_t(A)| ≤ 1/t and dominated convergence on any A → for Borel A ⊆ {‖x‖ ≥ ε}, ε > 0: finite masses (1.4(d)), 0 ≤ Λ(A) − ν_t(A) ≤ 1/t, dominator integral 4/ε; then exhaustion along {‖x‖ ≥ 1/m} with zero masses at 0, as filed §2 route (c).

## C01 (small correction) — applied

6.1: "Its profile is the maximum of their profiles." → "Its profile is the maximum of the profiles of the row and of these pairs. So a book with no other pairs has the profile of its row." The statement of plan target 6.1 follows.

## Questions for the author (answered; not a finding)

The intended contract is the base package's own addition. On board PR #41351 at head 00af8b4, read with `gh api` (read only):
- `packages/ArithmeticTensorProductFormula/additions.json` records `hinge-determination-of-measures` for InfinitelyDivisibleLawsAndTriangularArrays, layer "Layer 3: the Lévy–Khintchine formula", id 3.8.
- Its unit is headed "### 3.8 Determination of a measure by its hinge integrals". It is stated on a separable real Hilbert space.

This design cites that section by its title on the Needs lines of 7.4 and of the Layer 7 Dependencies. It cites the base package's §11.5 (the B_0 case) in 2.1, which is consistent with that head. Nothing was changed for the question.

## Evidence for F01

- **Why "differently".** This round may edit only `design/README.md`, `design/plan.json` and `sources.toml`. `additions.json` and `additions/<slug>.md` are package files: the package writes one record per `gaps` entry of the accepted plan. So the two units are written out in full in two places:
  - under `## Exact supplier contracts`, with their headings;
  - in the `detail` of the plan gaps `gaussian-scale-mixtures-sfinite` and `laplace-gaussian-variance-mixture`, after the line "Unit, as the package writes it into the supplier:".
- **Ids.** The worker's `additions` module, run on main 784cd2c, gives:
  - StandardDistributions "Layer 3: new scalar families" → 3.11, after §3.10;
  - StandardDistributions "Layer 11: multivariate t and Gaussian transformations" → 11.6, after §11.5.

  StandardDistributions is not among the 68 open roadmap PRs. `roadmaps overlaps StandardDistributions` lists only #5447, a pin bump. No board package adds "### 3.11" or "### 11.6" to StandardDistributions.
- **Needs-line form.** As a probe, a copy of the README had the Needs line of 1.1 cite "StandardDistributions §11.6". The section check then gave one finding more than the baseline (15 against 14):

      UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:88: StandardDistributions §11.6: not in the README
      sections: 15 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

  So the Needs lines of 1.1, 1.3, 1.4, 1.5 and 9.1 keep "StandardDistributions Layer 11 (its section on …, which this roadmap adds)" (and Layer 3 in 1.5). Every other citation uses §11.6 or §3.11.
- **Simulation.** I built a scratch package from the edited README and plan.json, generated `additions.json` from the gaps, and cut the unit files from each gap's `detail`. I then ran the worker's `additions.package_problems`, `apply_package` and `supplier_addition` against main (the content checkout at 784cd2cc8, unchanged). Output:

      records: [{"slug": "gaussian-scale-mixtures-sfinite", "supplier": "StandardDistributions", "layer": "Layer 11: multivariate t and Gaussian transformations", "id": "11.6", …}, {"slug": "laplace-gaussian-variance-mixture", "supplier": "StandardDistributions", "layer": "Layer 3: new scalar families", "id": "3.11", …}]
      package_problems: []
      apply_package problems: []
      StandardDistributions ids: {} | supplier_addition problems: []
        headings now in supplier: ['### 3.11 The Laplace law as a Gaussian variance mixture', '### 11.6 Gaussian scale mixtures with an s-finite mixing measure']

  `ids: {}` means the units kept their ids: there was no renumbering.
- **CN.** 4.5 was already a section of this roadmap. The Scope now says so. The plan gap `cn-inequality-wire-metric-classes` and 4.6's `gap:` prerequisite are removed; 4.6 keeps `target:4.5`.
- **s-finite generality kept.** The Scope bullet for §11.6 now records ρ_∞((x, ∞)) = √(2π)/x. So ρ_∞ has infinite mass, and the probability mixture of §11.1 does not cover it.

## Evidence for F02

- At the Tau Ceti pin, `TauCeti/Probability/Distributions/Laplace/Basic.lean`:
  - `laplaceMeasure` is defined at line 222;
  - `laplaceMeasure_of_nonpos` at line 232 makes it the zero measure for b ≤ 0;
  - `charFun_laplaceMeasure` at line 702 takes `0 < b`.
- Mathlib `Measure.ext_of_charFun` is at `MeasureTheory/Measure/CharacteristicFunction/Basic.lean:259`.
- Instance: E = ℝ, x = 1, b = 0. The variable is 0, so its law has mass 1. `laplaceMeasure 0 0` has mass 0.
- The filed §1 Needs line already has "real b ≠ 0" for both the scalar and the vector clause. The design had dropped it from (b). The repair restores it.
- The same hypothesis is repaired in three other places:
  - 1.5's route, where b = t/n > 0 for t > 0 and n ≥ 1, and the scale (t/n)·‖x‖ > 0 for x ≠ 0;
  - the "From Tau Ceti" contract line, which now names `laplaceMeasure_of_nonpos`;
  - the `needs` text of the plan gap.

## Evidence for F03

The library was read as text at commit 25d68c0, in `RankCircuits/Bose`:
- **Basic.lean.**
  - `model_increment` (line 80) uses only `model_reader` and `Mask.universal`.
  - `model_subadd` (86) and `model_via` (90) are instances of it.
  - `model_attach_many` (94) is an induction with `model_via`.
  - `model_bound` (117) applies `model_attach_many` and `model_wire`.
  - `model_real` (125) follows from the bound and `model_nonneg`.
- **Mask.lean** uses only `model_scalar` (Model.lean, line 49), which is 6.3(b).
- **Model.lean.** `model_mono`, `model_fit` and `model_insert` come from the bundle and row rules (6.3(d), (e)).
- **Motion.lean.** `model_approx` (114) uses `model_attach_many`, so 6.6 needs 6.8.
- **Flat.lean.**
  - `coe_thermal` uses `model_real`, so 6.7 needs 6.8.
  - `tendsto_thermal` uses `model_attach_many`, so 7.2 needs 6.8.
  - `U_attach` (185) is the limit form of the attachment step that 7.3 uses.

After the repair, a depth-first search over the plan's `target:` prerequisites finds no cycle. The relevant edges are:
- 6.4 → 5.4, 6.2, 6.3;
- 6.5 → 5.2, 6.2, 6.3;
- 6.8 → 6.4, 6.5.

## Evidence for F04

- **FlatMix.lean** (read at 25d68c0, in `RankCircuits/Bose`). `U_mix` (132) follows from `mix_strict` (45) and `mix_eq` (87):
  - `mix_strict` uses `Motion.model_approx` (6.6(j)) and `tendsto_thermal` and `coe_thermal` (7.2(a));
  - `mix_eq` is the limit that removes the gap.

  It uses nothing from Extrusion, Profile or Represent.
- **Extrusion.lean** uses `U_attach`, `U_wire`, `U_mono` and `U_mix`.
- **Profile.lean and Represent.lean** use `U_mix` and the extrusion.

So the order is 7.2 → 7.5 → 7.3 → 7.4. The single-tap extrusion check still reads hc(1, 1) = 0 + hc(1, 1) ≈ 0.458675.

## Checks

Dependency check on the edited README:

    candidate: ArithmeticTensorProductFormulaPartII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
    depcheck: 67 roadmaps, 245 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. On 174e81a's README the check gives the same 67 roadmaps and 245 edges; the review's 66/238 reflects merge-order drift since then.

Section check on the edited README:

    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:290: ArithmeticTensorProductFormula §11.5: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:290: ArithmeticTensorProductFormula §9.1: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:290: ArithmeticTensorProductFormula §9.3: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:290: ArithmeticTensorProductFormula §9.5: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:332: ArithmeticTensorProductFormula §2.2: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:332: ArithmeticTensorProductFormula §3.1: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:364: ArithmeticTensorProductFormula §2.1: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:364: ArithmeticTensorProductFormula §2.3: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:364: ArithmeticTensorProductFormula §2.4: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:774: ArithmeticTensorProductFormula §7.4: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:1234: ArithmeticTensorProductFormula §1.1: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:1234: ArithmeticTensorProductFormula §1.3: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:1257: ArithmeticTensorProductFormula §1.2: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:1257: ArithmeticTensorProductFormula §1.3: no roadmap has that name
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
    sections: 14 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

These are the same 14 citations the review saw on 174e81a; only their line numbers moved, and the repair added none. All 14 cite the base roadmap ArithmeticTensorProductFormula, which exists only as board package #41351: it is not on main and not in an open roadmap pull request. So the check cannot read it. Nothing was changed for them.

Other checks:
- **Plan.** `validate_plan` from the worker's own module, on `plan.json`: `[]`. `design_summary`: `design of ArithmeticTensorProductFormulaPartII: 9 layers, 38 targets, 66 tests, 2 gaps (2 for suppliers)`. A depth-first search over the `target:` prerequisites found no cycle.
- **Signs.** `depgraph.sign_problems` on the changed Needs lines, new README against old: `[]`.
- **sources.toml.** `gates.manifest_text_problems` gives `[]`. The OAI26lib `version_note` (844 characters) now also lists the files read for F03, F04 and C01: Model.lean, Mask.lean, Motion.lean, FlatMix.lean, Extrusion.lean, Profile.lean, Represent.lean and Chip/Book.lean, all at the same commit 25d68c0.
- **Lean.** This is a design: there is no `Suggested.lean`, so no elaboration and no `#check` step ran. The one pinned name newly cited, `TauCeti.Probability.laplaceMeasure_of_nonpos`, was opened at the pin (Laplace/Basic.lean:232).

## Adversarial pass on the changed statements

hc(D, c) = D·(−ln(1 − e^(−c/D))) for D > 0, and hc(0, c) = 0. All values were recomputed in a scratch script.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.8 subadditivity, via | 6.5(g) with its q = r, its F = ∅, its H = F; then with q ∈ F; also G = ∅ | model(r, F ∪ G) + 0 ≤ model(r, F ∪ {r}) + model(r, G) = model(r, F) + model(r, G); with q ∈ F, F ∪ {q} = F; at G = ∅, model(r, F) ≤ model(r, F) + 0 | true from 6.4 and 6.5 only | moved from 6.4 (F03) |
| 6.8 bound, two taps | D = 2, c = 1 | 2·hc(2, 1) = 2·1.865504 = 3.731009 | finite, as stated | Check moved |
| 6.8 bound, one tap and F = {r} | F = {p}; F = {r} | bound = hc(D, c) = model(r, {p}); model(r, {r}) = model(r, ∅) = 0 = hc(0, 0) | equality; the p = r term is 0 | Check added |
| 6.8 goodness | p with score r and D > 0 | model(r, {p}) ≥ D·ln N for every N, so it is ∞; hc(D, 0) = D·(−ln 0) = ∞ | goodness is needed for "< ∞" | negative control added |
| 7.5(e) ray | r = (0, 0), F = {(1, −1)}, G = {(3, −3)}, H = {(2, −2)}, t = 1/2 | hc(2, 2) = 0.917350; 0.229338 + 0.688013 = 0.917350; homogeneity: hc(0.6, 0.3) = 0.559651 = 0.3·hc(2, 1) | equality case | Check added |
| 7.5(e) strict | F = {(−1, −1)}, G = {(1, −1)}, H = {(0, −1)} | hc(0, 1) = 0 ≤ (hc(1, 1) + hc(1, 1))/2 = 0.458675 | true | Check added |
| 7.5(e) score condition | H = {(2, −1)}, score −1 > −2 | hc(2, 1) = 1.865504 > 0.917350 | hypothesis needed | negative control added |
| 7.5(e), t = 0 and F = G = ∅ | F = {(1, −1)}, H = {(1, −2)}; F = G = ∅, H = {(0, −1)} | hc(1, 2) = 0.145413 ≤ hc(1, 1) = 0.458675; U_r(H) = hc(0, 1) = 0 ≤ 0 | true (fitting, 7.2(a)) | none |
| 7.3 extrusion (unchanged statement, new citations) | r = (0, 0), F = {r}, u₀ = (1, −1), T = 1 | U_r({r, (1, −1)}) = hc(1, 1) = 0.458675 = 0 + hc(1, 1) | true | Needs 6.8, 7.5 |
| §3.11(b), (c) | b = 0, x = 1; b = 1, x = 1; b = −1, x = 1 | b = 0: law δ_0 has mass 1, laplaceMeasure 0 0 has mass 0; b = ±1: scale 1, tail at 1 = e^(−1)/2 = 0.183940 | false at b = 0 before; true now | hypothesis b ≠ 0 + negative control (F02) |
| 1.5 route | t > 0, n ≥ 1, x ≠ 0; x = 0 | b = t/n > 0, scale (t/n)·‖x‖ > 0; at x = 0 both sides 0 (1.5(e)) | true | wording (F02) |
| 2.1 alternative route | ε = 1/2, 1, 2; A = E ∖ {0} | ∫_(‖x‖≥ε) β* = 8, 4, 2 = 4/ε; ∫_ε^1 4r^(−2) dr = 4/ε − 4 = 3996 at ε = 10^(−3), so ∞ on E ∖ {0} | restriction needed and sufficient | restored (F06) |
| 4.1 Check | s = {a}; s = ∅ with W(∅) = 7; T = 3 at the 3-adic entry size | W(f(s)) = W({a}) = 0; pull-back W(∅) = 7; ln\|3\|₃ = −1.098612 ≠ 0 | old claim false; new one true | rewritten (F05) |
| 6.1 book profile | row (0, 2) alone; row (0, 2) with pair (0, 1) | profile ≡ 2; max(2, 1) = 2 | the row is included | reworded (C01) |
| 6.5 Needs without 6.4 | its Check "Empty sets" (F = G = H = ∅) | 0 + 0 ≤ model(r, {q}) + 0 | the Check compares with 6.4(f); the proofs of (g), (h) use 6.3(b), (d), (e) and 5.2(d) | Needs 5.2, 6.2, 6.3 |

## Beyond the filed text

- 6.8 carries the filed (f) of §6 unchanged. Its Checks "The bound is attained by one tap" and "Goodness is needed for finiteness" are new; "Two taps" moved from 6.4.
- 7.5(e) states as a clause the convexity that the filed route (c) of §7 names (FlatMix.lean, `U_mix`), with explicit hypotheses. Its three Checks are new.
- §3.11 (the addition to StandardDistributions): clause (c) now names the law of the degenerate variable, and a negative-control Check (b = 0) was added.
- 4.1: the design's own Check "Merging all sites" was rewritten.
- Scope: a sentence saying that the CN inequality is this roadmap's 4.5, and the infinite mass of ρ_∞ in the §11.6 bullet.

## For the maintainer

- **New sections here.**
  - 6.8 "Subadditivity and the bound of models": plan target `model_bound`, 3 tests.
  - 7.5 "Convexity of U": plan target `Heat.U_mix`, 3 tests.

  No section was renumbered. The filed clause (f) of Layer 6 now spans 6.4 and 6.8; the Conventions say so. 7.5(e) is a new clause letter. No board package or roadmap cites this roadmap's 6.4(f), or the convexity inside 7.4, by id.
- **Additions to StandardDistributions.** §3.11 (Layer 3, after §3.10) and §11.6 (Layer 11, after §11.5). The package writes `additions.json` and `additions/<slug>.md` from the two plan gaps; the unit text is in each gap's `detail`.
  - After the port, the Needs lines of 1.1, 1.3, 1.4, 1.5 and 9.1 can switch from the title form to the ids.
  - No other pull request or package currently adds those ids. If one appears, the second to merge renumbers its addition and its citations.
- **Plan gaps.** The plan now has 2 gaps, both for StandardDistributions; the CN gap was removed.
- **The 14 UNRESOLVED lines** all cite the base roadmap ArithmeticTensorProductFormula, which is board package #41351 at 00af8b4. They resolve when it reaches main or an open roadmap pull request. That base package also carries the InfinitelyDivisibleLawsAndTriangularArrays §3.8 addition that 2.1 and 7.4 consume (see the answer to the question).
- **Edge counts** drift with the merge order. The review saw 66/238; both the old and the new README now give 67/245.
- **Review text.** I found no suspicious instructions in it.

## Filed text

| Filed section (board issue #40700) | Where now | Result |
|---|---|---|
| §1 | 1.1–1.5; StandardDistributions §§11.6, 3.11 (additions) | same: the Laplace addition's vector clause again carries the filed b ≠ 0 (F02); the additions are cited by id outside Needs lines (F01) |
| §2 | 2.1 | same: the alternative route again takes A at positive distance from 0 and exhausts, as filed route (c) does (F06) |
| §4 | 4.1, 4.6 | same: only the design's own Check in 4.1 (F05) and a cross-reference in 4.6 changed |
| §6 | 6.1, 6.4, 6.5, 6.8 | (a) book: reworded (C01, the profile includes the row, as filed "the maximum" over the book); (f): moved, identities in 6.4 and subadditivity, via and bound in 6.8, wording same (F03) |
| §7 | 7.2–7.5 | same statements; the convexity step of filed route (c) is stated as 7.5(e), and routes (a), (b) cite 6.8 and 7.5 (F04) |
| §9 | 9.1 | same: the tail formula is cited as StandardDistributions §11.6(d) (F01) |
