# Report: TARGET-SimultaneousVerticalRestrictionPartIV (board issue #46554)

Verdict: **part-ii**, name SimultaneousVerticalRestrictionPartIV, base SimultaneousVerticalRestriction (Part I). The brief
is `packages/SimultaneousVerticalRestrictionPartIV/target.md`. The manifest is
`packages/SimultaneousVerticalRestrictionPartIV/sources.toml` (0 problems). Nothing is requested: no
`needs-references.toml` was written.

## Why this verdict

- **The filing is part of an existing family.** It is the fourth part of SimultaneousVerticalRestriction.
  - Part I's brief assigns "the proof of vertical restriction" to Parts III–IV.
  - Part III's filed Scope (read from its board `filed.md` on the worker that triages it) ends: "The continuation proves
    spectator invariance (D4) and assembles Part II §7(4)." That continuation is this filing.
- **The family's base is Part I.** Part II's brief has Base SimultaneousVerticalRestriction, so this part does too.
- **It supplies in one direction.** It consumes Parts I–III and their suppliers, and only CalibrationOfShiftedHeightPartII
  consumes it.
- **Not a duplicate.** No roadmap, open head, board package or pinned library owns its objects (§2).
- **No merge.** No open target or design plans the same theory (§1).

## §1. Consolidation (open targets and designs, read as data)

I read every open target and design in the brief's list by object, and opened the relevant ones.

- **SimultaneousVerticalRestrictionPartIII** (#46491, claimed on another worker, no brief yet). I read its filed text.
  - It owns: nearness ≈_g (§1), the tilted distance, the setup mesh M(z) and g₀ (§4), Ψ (§5), exact mesh minimisers (§7),
    trios of pairs (§9), runs (§10), lag and the cell cost (§12), rounded response cores (§15), crossing mass (§16),
    out(Z) and the laws (D1)–(D3), (D5)–(D12), (P2) (§§17–20).
  - Part IV cites these and restates none. Part III names Part IV only as "the continuation". So this is the preceding
    part, not an overlap.
- **CalibrationOfShiftedHeightPartII** (#47029). I saved its issue body to scratch and searched it.
  - It cites "SimultaneousVerticalRestrictionPartIV (SVR IV) §13(b): the theorem that simultaneous vertical restriction
    holds, under the four assumptions named there".
  - Its own sections are integral matrix representations, tuned diagonal actions, clamps, heights of flags, graph
    transport, the output family with spectator factors, and the existence and recovery conditions (files Pas/Cockpit,
    Assembly).
  - It has no short units, four summands or descent, so it is a consumer.
- **SimultaneousTranslatedFlags III–VI** (#46405, #46449, #46648, #46808) and the STF II design (#47953).
  - I searched their bodies for left inverse, affine line, short unit, four summands, (D4), spectator matrix, lineMap and
    U⟨. The only hit is an unrelated "left inverse gives Full" in STF III.
  - Their spectator objects are spectator families, pads and branch matrices of board functions: other objects.
- **SimultaneousNearMinimizers.** Its board files mention "the finite tree of §14". Its §14 is a tree of responses for
  ledgers indexed by lists of queries, not the descent tree of filed §9.
- **RestrictionToSynchronizedIntervalsPartVI** (content PR #9546, ORDER 661).
  - Its §1.4 owns lifts modulo N, which filed §5 cites as "RSI VI §4(b)". That is a supplier.
  - Its §1.8 (interpolation trees, a maximum principle on graded trees) is another statement than filed §9.
- **HorizontalLengthAndPrimeStencils** (brief). Its §3.3 owns scalar-stable subobjects and reduces stability to integral
  scalars of moderate home(c)/n.
  - That is the scalar analogue of filed §11(g), where integral matrices pass to moderate price by clearing.
  - The filing does not cite it. The brief records it as a comparison.
- **Other suppliers.** Parts I–II, SpecializationToCommonQuotients II–IV, InterpolationByReferenceFlags I and VI,
  InternalWeakCurves, the HyperfiniteLengthCategories designs, RestrictionSpacesOfStations I–III and LDTE are suppliers.
  - Each brief that lists consumers names this part as a consumer: SCQ Part I's brief, "names this part only"; RFL VI's
    unsubmitted brief, "5.10, 5.11(d)".
  - Their filed texts do not name this part (grep for "SimultaneousVerticalRestriction" and "SVR": no hits in SCQ II, III,
    IV, RFL I or RFL VI).
- **Who cites this part.** `gh issue list --search '"SimultaneousVerticalRestrictionPartIV" in:body'` returns only #46554
  and #47029.
  - The fuzzy search `"SVR IV"` also returned #47618, #47367 and #47125. Their bodies cite only SVR I (checked by grep).
  - So the only consumer is #47029.

## §2. Ownership searches

**Roadmaps on main and at every open head.** I ran `roadmaps grep -i --fixed`, one phrase per call, in a background
batch:
- "short unit", "rowHt(N", "modulo a natural number", "SimultaneousVerticalRestrictionPartIV", "spectator matrix",
  "U⟨f⟩" and "rounded response core": no match on main or at any open head.
- "four summands", "sum of four", "sum of units", "natural factor", "splitting modulo", "pre-stable", "descent rule",
  "vertical restriction" and "isSublattice_minimizers": only unrelated hits. Examples: tensor products with four
  summands; sums of tensor units; DirectSummandsAndBigCohenMacaulay §2.2 "Splitting modulo pᵐ"; pre-stable log curves;
  Hecke descent rules; symplectic "vertical".
- "left inverse" (201 lines), "finite tree" (201), "relative rank" (180) and "lineMap" (131): filtered for matrix and
  number-field context. Only unrelated objects appear: fractional-calculus left inverses, a Hecke integral left inverse,
  Galton–Watson trees, König's lemma, secretary-problem relative ranks.

**Board packages.** A grep over every `packages/*/filed.md` and `target.md` for the same objects found only the near
objects listed in §1. The board-packages index of this job is empty (header only).

**Pinned libraries.**
- Mathlib and Tau Ceti have no decomposition into sums of units.
  - Grep for "sum of … units", sumOfUnits, isSumOfUnits, unitSum and exists_isUnit_add: nothing relevant.
  - The only hit is `Int.isUnit_add_isUnit_eq_isUnit_add_isUnit`, a statement about integers.
- Neither library has rowHt or a row-sum size over number fields. RestrictionSpacesOfStations (PR #9131) defines them in
  its `Suggested.lean`.
- Tau Ceti has `TauCeti.IsSubmodular.isSublattice_minimizers` at Order/Lattice/Submodular.lean:133, as filed. It is a
  comparison only.
- Checked Mathlib names:
  - `norm_smul` (Analysis/Normed/MulAction.lean:110);
  - `Equiv.Perm.permMatrix` (LinearAlgebra/Matrix/Permutation.lean:36);
  - `PEquiv.toMatrix` (Data/Matrix/PEquiv.lean:57);
  - `Fintype.equivOfCardEq` (Data/Fintype/EquivFin.lean:142);
  - `Matrix.diagonal_mul` and `Matrix.mul_diagonal` (Data/Matrix/Mul.lean:393, :398);
  - `AffineMap.lineMap` and `AffineMap.lineMap_apply_module` (LinearAlgebra/AffineSpace/AffineMap.lean:526, :538);
  - `Real.log_le_self` (Analysis/SpecialFunctions/Log/Basic.lean:318);
  - `Matrix.kronecker` (LinearAlgebra/Matrix/Kronecker.lean:273);
  - `NumberField.house` (NumberTheory/NumberField/House.lean:40) and `house_intCast`;
  - `Matrix.mul_eq_one_comm` (LinearAlgebra/Matrix/NonsingularInverse.lean).

## §3. Supplier ids and the cited clauses

Every clause the filing cites was checked where the supplier's text is available:
- **Part I** (board `filed.md`). §3 (a)(ii), (c)(iii), (c)(iv), (d) exist (price(F(A)) ≤ price(A) is in (d)), as do
  §6(b), (e), (1)–(3), §8(4), (b)(ii), (d)(iii), §9(3), (4), §10(1), (3), (c), §13(b) and §15(2), (g). Ids follow the
  brief's C1: 1.1–1.6, 2.7–2.15.
- **Part II** (board `filed.md` and brief C1). §1(c) exists ("Given the class of place data: main…") and §17(2) defines
  the spectator matrices. The ids are 1.1–1.8, 2.9–2.15, 3.16–3.18.
- **Part III** (its `filed.md`, copied read-only to scratch). These all exist: §1(a), (b); §4(a); §5(a); §6(f) (the
  reduction to mesh inputs); §7(c); §9; §10; §12(e); §15(b), (d); §16(c); §17(a)–(g); §18(b); §19(c); §20(b), (e).
  - The filed §12 route of Part IV maps (D1)–(D12) onto these clauses exactly as Part III states them. For example, (D7)
    is the first statement of Part III §18(b), (D8) is §19(c), and (D12) is §20(b).
- **HyperfiniteLengthCategories I–IV, VI** (accepted designs, read from the board's main). The headings give layer.filed§.
  - HLC III 4.16(d) is the join criterion.
  - HLC IV 3.10(e) is the invariance of moment and pair under an isomorphism.
  - HLC II 3.8 is extrema of legal families, and 5.14 is the collection's sequences of scales.
- **RestrictionSpacesOfStations** at #9131 (headings 1.1–1.7, 1.20, 1.21, 2.8–5.19).
  - rowHt = log⁺ N with N the row-sum size (1.1, 1.20).
  - 1.1(b) has the scalar law rowHt(xA) ≤ logHouse(x) + rowHt(A), which G1 sharpens.
  - 1.4 is kits; 3.12 is ⊆ₐ[g].
- **RestrictionSpacesOfStationsPartII** at #9230: 1.2(d) is step; 3.9 (13) is the commutation of rad(s)(a) with br(s, A);
  3.16(b) is dim X(s) = res μ_s in a factory.
- **RestrictionSpacesOfStationsPartIII** at #9112: 1.1 scalars and clearing, 1.2 integrality at a prime, 1.4 branch
  actions.
- **RestrictionToSynchronizedIntervalsPartIII** at #9483. 1.7(a) is the discrete mean value. 1.7(d) says the internal maps
  from a G-small I to a J with log|J| G-moderate form a testable type at a pocket scale.
- **RestrictionToSynchronizedIntervalsPartVI**, board package (PR #9546): 1.4(b) gives a lift b with
  logHouse(b) ≤ log n_K + C₀ + log N, and x ≡ y mod N gives x − y = N·t.
- **ExtractionOfGaussianFlags** at #9330: 3.10(c), where round(·, p) commutes with ⊓, ⊔ and cut maps.
- **InternalWeakCurves** (board `filed.md`): §1(b) is stop/pass with dim stop + dim pass = dim U + dim V, as filed. Ids
  follow its brief's C1.
- **SpecializationToCommonQuotientsPartII** (board `filed.md` and brief C2): §5(b)(iv) is the depictions clause (5.2(iv)).
  - SCQ III brief: 4.2 = Soundness, its seventh headline.
  - SCQ IV brief: 6.2 = Tight, filed §6(b).
- **InterpolationByReferenceFlags** (board `filed.md` and brief C1). These exist: §13 (2), (4), (5) (vertical maps; Status
  T2); §16(a)(4) (depthRatio, highRatio); §16(b)(5); §17(a)(4), (b) (Route T2); §8(c)–(e); §11(a), (b).
- **InterpolationByReferenceFlagsPartVI** (unsubmitted brief of its triage, read-only). Its C1 makes filed §10 = 5.10 and
  §11(d) = 5.11(d). Its filed §11(d) reads "Theorem (the joint optimum). Given Soundness and Tight, the statement of §10
  holds."
- **LocalDifferentsThroughEmbeddings**: the correction "Remark → §3.8(g)" is Part II's C5. It was verified in that triage
  and is unchanged.
- **Merge order** (ORDER.txt):
  - HLC II 528, HLC I 530, HLC III 531, HLC IV 532, HLC VI 534;
  - RSS I 625, EGF 627, RSS II 636, RSS III 637, LDTE 638;
  - RSI II 656, RSI III 658, RSI VI 661.
  - Parts I–III, SCQ II–IV, RFL I, RFL VI and IWC have no ORDER line.

## §4. Library locators (OAI26lib, commit 25d68c0)

I fetched 17 files through the sources service, cache only and without the manifest: VF/Forge/{Spin, Spun, Quench, Lump,
Four, Radiate, Scratch, Boughs, Lance, Seek, Solver, Fired, Cool, Frost}, VF/Dawn, VF/Producer and VF/Cost.
- A declaration lister (file line = extraction label − 4) checked every filed `:line`. All land.
- Quench :28 and :34 are the `omit [PlaceAPI] in` lines that open weave_hazy and card (OAI26lib Quench extraction, labels
  32 and 38).
- Solver:
  - :26 is Fired.chilled, :37 is Fired.dawn, and :43 is the field `spectator := …` inside Fired.dawn (label 47).
  - :56 is Fired.produced and :62 is solver (label 66).
- Dawn.lean :49–51 is the field spectator, which is (D4) (labels 53–55).
- Producer.lean :49 is the class Producer.
- Private: Four bits (:43), Radiate base (:49) and digit (:63), Scratch step (:55), and Spin ram (:83, not cited).
- Solver carries `variable [PlaceAPI]`, `[SQ.Soundness] [SQ.Tight]` and `[SQ.VFSweep]`, the four instance arguments, as
  filed.
- No file contains `sorry`, `admit` or an axiom.
- The Lean of filed §4 (Lump.row_low) is stated for `Matrix S S K` with `0 < N`, as filed.
- The Lean of filed §6 (Four.gate, halves, four) is stated over a number field only through `Dot` (integral, rowHt ≤ 0).
  Its algebra is ring-general, which is the basis of G2.

## §5. Checks of the mathematics

**Size comparisons in the filed routes.** These all follow from the power gaps of HLC II §5.14:
- 1.1(a): b = 1/Q_38000000 is tiny at g₀ = QS_35000000.
- 1.2(c): 4·Q_1100·Q_10000000/Q_38000000 is tiny at g₀.
- 2.7(b): b/2 + 1/n ≤ b needs 2·Q_38000000 ≤ Q_1000000000.
- 3.11(b): Q_31000000 < Q_39000000·b″ = Q_39000000/Q_38000200.
- 3.11(c): 2μ_s + 1 < Q_39000000/Q_38500000, with μ_s moderate at pin.
- 3.11(d): 2/Q_38500000 ≤ b″/Q_32000000 = 1/(Q_38000200·Q_32000000), and the reciprocal of the gap,
  2·Q_38000200·Q_32000000, is moderate at trim = QS_39500000.
- 3.11(f): Q_31000000/Q_32000000 is tiny at pin.

**G1.** For x ≠ 0, Σ_j|σ(B_ij)| ≤ |σ(x⁻¹)|·Σ_j|σ(xB_ij)| ≤ H(x⁻¹)·N(xB). Then log⁺ gives
rowHt(B) ≤ max(0, rowHt(xB) + log H(x⁻¹)).
- Witness over ℚ: B = (3), N = 2. H1 gives log 3 ≤ max(0, log 6 − log 2) = log 3, with equality. RSS I 1.1(b) gives only
  log 3 ≤ logHouse(1/2) + log 6 = log 6.

**G2.** (x − xrx)(r + x) = xr + 1 − x(rxr) − xr = 1 and (r + x)(x − xrx) = rx − (rxr)x + 1 − rx = 1, using x² = 1 and
rxr = 0.
- Worked case: S = {0, 1}, D = diag(1, 0), E = diag(0, 1), X the swap, P = [[a, b], [c, d]] over ℤ.
- The summands are [[a, 1], [1, 0]], [[0, −1], [−1, d]], [[1, b], [0, 1]] and [[−1, 0], [c, −1]], with determinants −1,
  −1, 1, 1. Their sum is P.
- Henriksen's three-unit theorem for matrix rings was considered as a comparison. `sources fetch` of
  10.1016/0021-8693(74)90013-1 reports a paywalled publisher, run without the manifest and with a scratch missing file,
  so the job is not parked. It is not cited, and the brief claims nothing from it.

**G3.** The chain of four supplier statements is in the brief. It is the filed Remark of §13 made into a clause, with
LDTE's closed term at §3.8(g) (Part II's C5).

## §6. Sources

**OAI26BSD** (M1, certified, author-page). The printed pages equal page positions: the running head "310 On the Birch and
Swinnerton-Dyer Conjecture…" is at OAI26BSD line 15362.
- Standing data with the spectator option: p. 122 (OAI26BSD line 6017).
- Theorem 4.14 head: p. 123 (OAI26BSD line 6062).
- (G)(3) and (G)(4): p. 124 (OAI26BSD lines 6126–6137).
- Lemma 3.11: p. 32 (OAI26BSD line 1534).
- §5.1 begins on p. 299 (OAI26BSD line 14834).
- The scalar expansion with its entrywise form for spectator invariance: pp. 309–310 (OAI26BSD lines 15359–15375), at the end of
  §5.1.2.4.
- §5.1.2.5: p. 310 (OAI26BSD line 15383).
- Definitions 5.8 and 5.9: p. 312 (OAI26BSD lines 15466, 15486).
- §5.1.2.6: p. 314 (OAI26BSD line 15617).
- The filed "l." numbers run about 66 to 620 below these extraction lines, growing with the page. They are the filer's own
  lines and are not used.

**OAI26lib** (certified, author-page), keyed by VF/Forge/Solver.lean.

Both keys are the sibling manifests' keys. `sources check`: 0 problems. Nothing is requested.

## §7. Untrusted text

The filed text, the issue bodies and the library files were read as data. None contains an instruction to me, and
nothing suspicious was found.
