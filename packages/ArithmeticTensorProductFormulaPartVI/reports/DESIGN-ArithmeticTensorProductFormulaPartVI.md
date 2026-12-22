# Design report: ArithmeticTensorProductFormulaPartVI

The design is in packages/ArithmeticTensorProductFormulaPartVI/design/README.md, with the plan in design/plan.json and the manifest in sources.toml. The brief was packages/ArithmeticTensorProductFormulaPartVI/target.md (verdict `part-ii`, base ArithmeticTensorProductFormula), and the filed text packages/ArithmeticTensorProductFormulaPartVI/filed.md, read whole.

## What the design covers

Eight layers, 39 sections. Every filed statement is either carried here or moved, as the Filed text table says.

- **Layer 1, packets and lane fabrics** (filed §2 and the repacking of §11):
  - 1.1 packets of 𝔽₂^k;
  - 1.2 frames and fabrics;
  - 1.3 the potential;
  - 1.4 packet errors and mixedness;
  - 1.5 repacking.
- **Layer 2, Walsh sums and linear mixers** (filed §§9–11):
  - 2.1 characters;
  - 2.2 sums over subgroups and cosets;
  - 2.3 mixers;
  - 2.4 the greedy mixer;
  - 2.5 the short deck;
  - 2.6 dispersion;
  - 2.7 banks and the mixed repacking.
- **Layer 3, patterns, quotes and sound moves** (filed §§3–4):
  - 3.1 markets and shapes;
  - 3.2 patterns;
  - 3.3 validity;
  - 3.4 stencils and moves;
  - 3.5 quotes against a pseudometric family;
  - 3.6 fees;
  - 3.7 outcomes;
  - 3.8 soundness, strategies and the strategy class.
- **Layer 4, bills** (filed §5): 4.1 bills and the packet estimate; 4.2 the potential of an outcome; 4.3 quality, series and soundness.
- **Layer 5, shrinking** (filed §6): 5.1 the market 𝔐_D and fair motions; 5.2 the waist; 5.3 cost tables; 5.4 the shrink stencil; 5.5 the shrink series.
- **Layer 6, meshes and refreshing** (filed §7): 6.1 𝒞-meshes and batches; 6.2 diffusion; 6.3 schedules; 6.4 the refresh pattern; 6.5 the refresh series.
- **Layer 7, strategies from meshes** (filed §8 and the hypothesis (M) of §1): 7.1 (M_𝒞) and (M), with the orientation Remark; 7.2 sizes and room; 7.3 phase weights; 7.4 strategies from meshes.
- **Layer 8, the manuscripts** (filed §12).

The layers follow the dependency order. The mixers need only Layer 1, so they come before the patterns. (M) needs the definition of a mesh, so it moves from the filing's first section to Layer 7, beside its one use.

Generality, from the brief (G1–G5), checked here:
- Quotes, fairness, soundness, bills and strategies are stated for a pseudometric family 𝒞; the waist, cost tables, shrinking and strategies for a class as in ArithmeticTensorPricesPartII §6.2.
- The family's case 𝒞 = 𝒞_ℚ stays a target beside each general statement: 3.5, 5.2(e′), 5.3(f), 5.5, 6.1, 6.5 and 7.4(iv′).
- The routes were read in OAI26lib (Discount.lean waist; RefreshMove.lean quoted; Rates.lean, which treats quotes abstractly). They use only insertion, the CN inequality at the inserted point, the triangle inequality and the centre property of a mesh.

Lean names. Suggested.lean is not a deliverable of a design. The README backticks only Mathlib and Tau Ceti declarations, all checked at the pins. The proposed names in plan.json use none of OAI26lib's declaration names (brief C7); LaneFabric.potential and LaneMixer.dispersion_eq were renamed to weightedPotential and card_mul_dispersion after a check against Net.lean and Discrepancy.lean.

## Decisions that depart from the brief

1. **Parts IV and V are not suppliers.**
   - Both are board targets with a triage file only. They are not on main, not in an open pull request and not in board/merge-order/ORDER.txt, so the brief's rule ("may consume only ... roadmaps earlier than it in the merge order") excludes them.
   - Probe: `gate --sections` on a scratch README citing `ArithmeticTensorProductFormulaPartV §1` and `ArithmeticTensorProductFormulaPartIV §10` printed `UNRESOLVED ... no roadmap has that name` for both.
   - The same choice was made for Part II in ArithmeticTensorProductFormulaPartIII's accepted design (its report, decision 2). Consequences:
     - The filed citations of Part V §6 (meshes) give way to 6.1, which defines 𝒞-meshes for every pseudometric family (moved down; see below).
     - The citations of Part V §1 (classes, 𝒞_ℚ, CN) are cited at their existing owners: ArithmeticTensorPricesPartII §6.2, PlanarPricesInPositiveCharacteristic §4.2 (route step 1) and ArithmeticTensorProductFormulaPartII 4.5.
     - Markets and quotes (brief C2) are defined here as filed (3.1, 3.5). The identity with Part IV's stamp markets and quotes is a sentence in Scope and ownership, with no section id.
     - The multiplicative-weights addition (brief C5) becomes a planned addition to RegretMinimizationAndEquilibria (gap `multiplicative-weights-against-best-responses`, a new §2.3 at the end of its Layer 2).
     - Parts IV, V, VII and IX are named in prose only, never on a *Needs:* line or with a section id.
2. **The triage's F2(b) is not a target.** "If 𝒞 excludes a cube, then (M_𝒞) and strategies for every cost" needs Part V §6(e), which cannot be cited and cannot move down: it is Part V's main theorem. The filed paragraph "On the hypothesis (M)" stays as the Remark of 7.4, in prose. Non-vacuity of 7.4 is shown instead by the zero class (7.1, 7.4 Check). See Proposed Part IIs.
3. **ArithmeticTensorProductFormulaPartII is cited without the section sign** ("ArithmeticTensorProductFormulaPartII 4.5") on *Needs:* lines and in Dependencies.
   - It is in the merge order (527) but is a board package with no content pull request. The section check refuses "ArithmeticTensorProductFormulaPartII §4.5" (probe: `UNRESOLVED ... no roadmap has that name`) and accepts the bare form.
   - This roadmap has no section 4.5, so the bare id cannot be read as its own.
   - Restore the sign once Part II reaches a pull request.
   - ArithmeticTensorProductFormulaPartIII 6.1 (merge order 525, earlier than Part II) states the same clause. The filed citation names Part II §4, so Part II 4.5 is carried. Scope and ownership records the duplicate, which is the family's to settle.
4. **Line numbers of OAI26lib files are not written in the README or the plan.** Locators give the path and declaration names; the file lines are recorded below as witnesses. Every filed file:line was checked: file line = extraction line − 4, as the family's memory records.
5. **§9's transform is defined through Tau Ceti.** f̂ = 2^(h+l)·`TauCeti.walshCoeff`, and Needs (a) is `Submodule.sum_addChar_dotProduct` (brief G4/C4). BooleanFunctionAnalysis §1.4 stays on the *Needs:* lines of 2.1 and 2.2 because the filed routes for the correlation identity and for (b) go through the convolution. It is not built in Tau Ceti (no `walshCoeff_convolution` at the pin).

## Notions moved down

- **𝒞-meshes** (filed in Part V §6; filed §7(a) restates what is used). Defined in 6.1 for every pseudometric family, with batches, room and the market and shape of a batch. Part V, once designed, cites 6.1 if it comes after this roadmap. If it is placed before, the ownership returns to it and 6.1 becomes a citation.
- **Multiplicative weights against best responses** (filed in the Needs of Part IV §9). Planned as RegretMinimizationAndEquilibria §2.3, the general statement for every finite J, R > 0 and 0 < ε ≤ 1, with its route; it is not a section of this roadmap. Part IV's target plans the same addition with balanced splits as part (b). Whichever package reaches RegretMinimizationAndEquilibria first writes (a), and the other cites it. The gap entry says so.
- **The statement of filed §1** moves up, not down: its route is ArithmeticTensorProductFormulaPartVII's (its filed §11(ii)), as the brief's C1 decided. 7.1 keeps (M_𝒞) and (M), and the orientation is a Remark naming Part VII in prose.

## Proposed Part IIs

None for this roadmap. One statement for a later roadmap: *strategies from cube exclusion*. For every class 𝒞 that excludes a cube, every cost has a strategy, by Part V §6(e) with s₀ = r and 7.4 here. It belongs in whichever of ArithmeticTensorProductFormulaPartV and ArithmeticTensorProductFormulaPartVII comes later in the merge order, citing 7.4.

## Gaps

One `gaps` entry in plan.json:

- `multiplicative-weights-against-best-responses`
  - supplier RegretMinimizationAndEquilibria, section "Layer 2: two-player zero-sum matrix games (a new §2.3 at its end)", needed by 2.5;
  - full statement and route in the entry and under Exact supplier contracts;
  - the *Needs:* line of 2.5 uses the layer form, so the section check passes.
- Is it already a consequence of §1.2? No. Hedge's additive bound gives an average penalty of v + R·(ln #J/(2T))^(1/2). That reaches 3v only for T ≥ (R/v)²·ln #J/8, about 9.08·10⁵ rounds at n = k = 10, against the filed deck size N = (n + l + 1)·2^k = 11264.
- Does anyone else own it? `roadmaps grep -i "multiplicative weights"` finds only RegretMinimizationAndEquilibria's reference to Freund–Schapire and PolicyGradientMethods' identification of natural policy gradient with multiplicative weights. PolicyGradientMethods states no regret bound and says it uses none (its line 494).

## Sources

- **Read.** OAI26lib at commit 25d68c0, fetched through the sources service (author-page, Apache-2.0) without changing the manifest's entry:
  - Press: Net, Lane, Fee, Pattern, Stencil, Technique, Walsh, Greedy, Deck, Discrepancy, Score, Pack, Facts, Result, FeedbackAPI, Tune, Iteration, Compressed, Finale, Sale, Protocol;
  - Press/Geo: Bill, Energy, Rates, Motion, Discount, ShrinkMove, Shrink, ShrinkRoutes, Bundle, Diffuse, Refresh, RefreshMove, RefreshRoutes, Probe, Strategy;
  - Euc: Mesh, MeshProof, Tools, Frame;
  - Transcendence/Schanuel/TensorPrice/Basic.lean, Transcendence/Schanuel/Cube/Geodesic.lean, HeckeWeil/T/Exact/Laws.lean and HeckeWeil/Flats/Proof.lean.
- **Witnesses** (OAI26lib extraction line, file line = extraction − 4):
  - Technique: Quote 23, Fair 30, Sound 46, Strategy 71, Technique 81.
  - Net: Mixed 137. Lane: Mix 140.
  - Bill: Bill 70. Rates: wRate 128, weighted 139, Quality 151, Quality.sound 158, Series 197, Series.eventually_sound 204. Energy: delta 23, amp 178.
  - Motion: FairMotion 32, exists_motion 50, Cost 96, match_price 135. Discount: waist 31, discount 58.
  - ShrinkMove: quoted 39, exists_series 94.
  - Bundle: Batch 59, encoder 87, spot 104, schedule 141, Room 197, schedule_ok 203.
  - Diffuse: tail 85, nearby 97, total_P 110, cut 125, span 142, span_ratio 157, span_count 180.
  - RefreshMove: cap 85, hub 123, quoted 145, billing 181, exists_series 201.
  - Strategy: dirs 27, size_le 57, batch_exists 74, weight 114, step 124, instance 152.
  - Greedy: loss 24, total 28, greedy 137. Deck: rounds 26, short_deck 78. Discrepancy: dispersion_eq 56, deck 86, best_variance 110. Score: score 35, bank 76, mixed_pack 111.
  - Walsh: ch_vanish 59, delta 71, inversion 81, corr 89, energy 97, ch_positive 104.
  - Mesh: Mesh 20, MeshAPI 33. MeshProof: transport 25.
  - Result: instance 15. FeedbackAPI: class 17. Tune: strategy taken at 65–66. Iteration: compressed 152. Compressed: target 22. Finale: feedback 131.
  - Basic: Laws 336. Laws.lean: hwAssembled 30–50. Proof: line 26. Tools: d_mid 46. Geodesic: addSite 102. Frame: Flat 20.
- **The manuscripts.** ATG and OAI26 are cited only in Layer 8, with the printed pages the brief's triage checked (ATG lines 1879, 1929; OAI26 line 2453).
- **Manifest.** Only cited_for (now section ids) and the OAI26lib locator list (Sale dropped, as it is not cited) were changed. `sources check`: 0 problems.
- **Sources I could not read:** none. No needs-references.toml was written.
- **Not checked:** whether `sorry` or extra axioms lie beneath the OAI26lib declarations; nothing was built.

## Ownership against open work

- `roadmaps grep -i --readme-only`, on main and at every open head, finds no match for "fair motion", "short deck", "linear mixer" or "mean distance at most 3". "Multiplicative weights" is discussed under Gaps. "Repack" matches only unrelated prose (AlgebraicCurves, AdmissiblePairsAndPadicHodgeStructures, bulk pull requests).
- The triage's object comparison with every open target and design stands (target.md, "No merge"); nothing on the board has fabrics, mixers or meshes in this sense.
- `roadmaps overlaps` on RegretMinimizationAndEquilibria, BooleanFunctionAnalysis, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, CATZeroSpaces and FourierDeligneTransform: no open pull request changes them or drops an id cited here, and none defines an id cited here only in a revision. For this roadmap: "no roadmap ArithmeticTensorProductFormulaPartVI on main or in an open roadmap pull request".

## Checks run

Dependency check:

```text
candidate: ArithmeticTensorProductFormulaPartVI is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 75 roadmaps, 267 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 431d14bac6db (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`signs`: 0 problems. `roadmaps resolve`: the only citation found nowhere is "RegretMinimizationAndEquilibria §2.3", the planned addition; no Lean name is missing. Mathlib and Tau Ceti names were checked by grep in the pinned sources (Mathlib 9a422c5, Tau Ceti f98bd9c), with namespaces: `Finset.sum_mul_sq_le_sq_mul_sq`, `AddChar.sum_eq_ite`, `AddSubgroup.toZModSubmodule`, `Equiv.sumArrowEquivProdArrow`, `Fintype.card_fun`, `ZMod.card`, `Real.add_one_le_exp`, `Real.exp_bound_div_one_sub_of_interval`, `tendsto_pow_const_div_const_pow_of_one_lt`, `exists_nat_ge`, `Nat.findGreatest`, `Filter.eventually_all`, `TauCeti.walsh`, `TauCeti.walshCoeff`, `TauCeti.sum_walshCoeff_mul_walsh`, `TauCeti.expect_mul_eq_sum_walshCoeff`, `TauCeti.variance`, `Submodule.sum_addChar_dotProduct`.

## Adversarial pass

| statement | instances tried, values computed | result | change |
|---|---|---|---|
| 1.1(iii) packets | k = 2, u = 1: H_1 = {(0,0),(0,1)}, P_1((0,1)) = {(0,1),(1,1)}, #P = 2, #H·2 = 4 = 2²; k = 0: 1·1 = 1; u = k: H_k = {0}, #P_k(0) = 2^k; r ∉ H_u: P_u(r) = ∅ | holds | Check telling the convention from its mirror ({0, e_1}) |
| 1.2 goodness | ℤ/3, shifts 1 and 2: 1 + 2 ≡ 0, good; shifts 1 and 1: +2, not good; widths 1/0 on the good frame: in-width 0 ≠ 1 | holds | two Checks |
| 1.3(i) Σ load = 2W | loop on ℤ/2: 4 = 2·2. Without goodness (frame ℤ/3 good, widths 1 out, 0 in): Σ load = 3, 2W = 6 | needs goodness, which is in the statement | none |
| 1.3(ii) | a = 1, b = 0: potential = W, equality; a = 1/2 would give W/2 < W | a ≥ 1 used | none |
| 1.3 level, junk value | n = 0: ⌊0/0⌋ + 1 = 1; loop: ⌊4/2⌋ + 1 = 3 | convention fixed | Check |
| 1.3 API n·level ≤ 2W + n | loop: 2·3 = 6 ≤ 4 + 2 = 6 (equality); Σ_b rate(b,∗) = 4/2 = 2 < 3·1 | holds | none |
| 1.4 mixedness | half-loaded pack: loss = 1.5·2^k(2^k − 1); k = 6: 6048 ≤ 7168; k = 7: 24384 > 16384; lane-independent widths: 0 | holds; non-trivial | non-example Check |
| 1.4 API loss bound | k = 7: Σ_ρ Σ vol² = 64·(4 + 1 + 1) = 384, 2^8·384 = 98304 ≥ 24384 | holds | none |
| 1.5(iv) | exchanging 1 and 2 on ℤ/4 conjugates +1 into 0↦2, 1↦3, 2↦1, 3↦0, not a translation | additivity needed | Check |
| 2.1(i) | h = 1, f = (3,1): f̂ = (4,2); Plancherel 20 = 20; correlation 12 = 12; averaged coefficients would give 5 ≠ 20 | holds | Check against `TauCeti.walshCoeff` normalisation |
| 2.1(ii) | s = {1} ⊂ ℤ/2, c = χ_1: −1 (closure needed); s = 𝔽₂: χ_1 gives 0, c = 1 gives 2; c ≡ 0: 0; ℤ: only s = {0}, value c(0) ∈ {0,1} | holds | Check |
| 2.2(a) character | ψ(1) = −1: ψ(1) − 1 = −2, a unit of ℝ (nondegenerate, FourierDeligneTransform §0.1); primitive | holds | none |
| 2.2(c) | H = {00,10}, H^⊥ = {00,01}, f = 1_H: left 4·2² = 16, right 2·(4 + 4) = 16; with H in place of H^⊥: 8 | holds | Check |
| 2.3 existence, (i) | (n,h,k,l) = (1,0,1,0): 2 = 2 elements; (2,0,1,0): 2 ≠ 4, none; L(id,1) = 1, L(id,0) = 3 = 2² − 1 ≤ (k+1)2^k = 4; k = 0: L = 1 ≤ 1 | holds | Check |
| 2.4(ii) greedy | shear S_b(x) = x + x_j(e_j + b) with b_j = 1: (S_b x)_j = x_j, so S_b² = id; k = 2, p = 1 on 3 characters: Σ_w L = 3 + 1 + 1 = 5 ≤ 9; p on one w: L = 1 ≤ 3 | holds | Check |
| 2.5(iii) deck | R/v = 2^k; #columns = 2^(n+l) − 1 ≤ e^(n+l); N = (n+l+1)2^k ≥ 2^k(n+l) ≥ (R/v)·ln #columns; n + l = 0: no column; k = 0: L = 1, Σ = N ≤ 4N | holds | Checks (Hedge comparison 9.08·10⁵ vs 11264) |
| RME §2.3 (addition) | e^y ≤ 1 + y + y² on [0, 1] (y = 1: 2.718 ≤ 3); fails for ε > 1 (y = 2: 7.389 > 7); 1 + y + y² ≤ 1 + (1 + ε)y ⟺ y ≤ ε; at ε = 1, N ≥ (R/v) ln #J gives ≤ (1 + 1)vN + vN = 3vN | holds; ε ≤ 1 needed | none |
| 2.6(i), (ii) | f = (3,1), μ = id: dispersion 26, 2·26 = 52 = 3·16 + 1·4; centred dispersion 2, 26 − 2 = 24 = 3·16/2 | holds | Check |
| 2.6(iii) | centred f: f̂(0) = 0; bound 4N(k+1)Σ(centre)² ≤ 4N(k+1)Σf² since Σ(f − m)² ≤ Σf² | holds | none |
| 2.7(v) | repaired k = 7 pack: loss 128 + 2·32 = 192 ≤ 16384; Σ_ρ vol² ≤ 2 load²: load 2 = 1 + 1 gives 4 + 1 + 1 = 6 ≤ 8 | holds | Check |
| 3.1 connectedness | one-way two-site market: "equals t" passes vacuously, not connected; two-way: connected | the definition quantifies over every starting site | Check |
| 3.5 quotes | two sites, caps 1: least quote 1; caps 1/2: least quote 1/2; zero demand: all x ≥ 0; the set of quotes is nonempty because the market is connected | holds | API and Check |
| 3.6 fairness | zero demand: Σφ ≤ 0 forces φ = 0, and the price clause 0 ≤ x + Aκ + B holds | holds | Check |
| 3.7 best mode | kept_0 = kept_1 gives 0 (strict comparison) | holds | Check |
| 3.8 monotonicity | 𝒞′ ⊆ 𝒞 ⇒ 𝒞-quotes ⊆ 𝒞′-quotes ⇒ fair for 𝒞′ implies fair for 𝒞 ⇒ sound for 𝒞 implies sound for 𝒞′ (the reverse direction is false: fewer quotes allow more fees) | direction fixed | API |
| 4.1 packet estimate, δ, α | Δ² at head i is a term of power(i) ≤ drift²; δ(0) = 8.485, δ(10) = 0.8795, δ(20) = 0.0380; #S = 4, #C = 1, A = 2: α = 20 | holds | Checks |
| 4.2(i) | step 2: (8n/2^k)·9(k+1)·energy = δ(k)²·n·energy; step 3, r = 1: √2·8 = 11.31 ≤ 16, √2 ≤ 2; r = 0: 8V² ≤ 9V²; step 6: 100·8 = 800; W coefficient a(q₀ + r + 1600r + 2ε₀) + 32bαr = OAI26lib's wRate | holds | Check (shrink rates) |
| 4.3(ii) | C′ ≥ a·cost(market), c_n, a·#R; #boxes = #B·#R·#Y ≤ #R·#(B × Y × 𝔽₂^k) | holds | none |
| 4.3(iii) | r = 1 and b_before = 0: needs 0 < 0, false, so the strict hypothesis carries b_before > 0; met in 7.3 since every β_i > 0 | holds | Check (refresh rates) |
| 5.1(d) fair motions | #s = 16, μ = (3,1): labels 2 + 1 ≤ 4; enough 6w₁ + 2w₂ ≤ 8w₁ + 4w₂; Σμ = 0: m = ∗; #s = 4, #D = 2, μ = (1,1): ⌈1/4⌉·2 = 2 > 1, so 8#D ≤ #s is needed | holds | Check |
| 5.2(e) waist | arithmetic 0.00049975 ≤ 0.0025 and 0.75049975 ≤ 0.81; 1/20 + 9/10 = 0.95 ≤ 0.99; Euclidean lens 0.8663 ≤ 0.99; ℓ∞ four points: hypotheses hold and d(c,y) = 1 > 0.99 | holds for classes; fails off classes | Checks (ℓ∞ non-example) |
| 5.3(f), (g) | stationary bound 1 − 8·10⁻⁵ = 0.99992; non-far 0.999 < 0.99992; far 0.99 + 0.01 = 1; pointwise cases (∗,∗) equality, (∗,y) c ≤ 1, (x,∗) bonus, (x,y) +ϱ ≥ 0; weight of ϱ ≥ #s − #s/4 − #s/4 | holds | Check |
| 5.4(h), (i) | τ_u(σ + i) = τ_u σ + τ_u i (additive) so costs are constant on packets; #D = 1, #H_u = 8: one label ≤ 2; in-pin cost q(s,s) = 0 | holds | Check |
| 5.5(j) | #D = 1: b = 4 (b = 3 fails, 8 < 8 is false), G = 16, α = (1 + 2c)·4·2 = 8(1 + 2c) = 2³(1 + 2c); #D = 6: b = 6, G = 384, 2401 edges | holds | Check |
| 6.1 meshes | translation mesh: mean distance (M − 1)/M < 3; max(2,d)^r > M: M = 2 gives 4 > 2, M = 4 gives 9 > 4; path on 25 points: mean ≥ 156/25 = 6.24 > 3 | holds | two Checks (the path non-example is new) |
| 6.2(i), (ii) | k = 3: cut(0) = cut(1) = 3, cut(3) = 1, cut(9) = 0; single base P_j = 2s(1 − 2^(−(j+1))); #H_span ≤ 1 + 2P_k gives Σ ≤ #live + 4#live ≤ 8#live | holds | Checks |
| 6.3(iii) | room M ≥ 16g²: 8g² + M/4 ≤ 3M/4; #D = 0: g = 1, room M ≥ 16; span 0: g ≤ M | holds | Check |
| 6.4(v), (vi) | quote 3M·(16Ξ/M + drift) = 48Ξ + 3M·drift ≤ q₀·out + 3M·drift + 100Ξ | holds | Check |
| 6.5(vii) | field (9): 1 + 1 ≤ 2·1 (cost 1/2 would fail); #D = 6: 16·13² = 2704, e = 12 (4096) yes, e = 11 (2048) no | holds | Check |
| 7.1 (M_𝒞) | zero class: a class (all terms 0); paths on 2^r points with two involutions, d = 2, 2^r ≤ 2^r; translation meshes fail for r ≥ 2 | holds; non-vacuous | instance added |
| 7.2(i), (ii) | d = 0: #D_0 = 6, size_0 = 112 ≤ 1024 = 2^10; d = 2: 144 ≤ 1024, size_1 = 104992 ≤ 144⁴ = 429981696; room 16(2·6 + 1)² = 2704 ≤ 256·49 = 12544 | holds | Check |
| 7.3(iii) | 1.000001·0.999992 = 0.999992999992 < 1; 1.00001·0.999992 = 1.00000199992 > 1; 1633.999992 ≤ 2500; β_(i+1)·3α_i = β_i·3α_i/(3α_i + 1) < β_i | holds | Check |
| 7.4(iv) | least last: ln(10⁴)/ln(1.000001) = 9.210340/9.999995·10⁻⁷ ≈ 9.21·10⁶; under (M_𝒞), r = 20·4^last gives M ≥ 2^r ≥ 2; zero class: strategies exist (every x ≥ 0 is a quote) | holds | Checks |
| Conventions: 𝒞_ℚ is a class | PlanarPricesInPositiveCharacteristic §4.2 route step 1 (closedness by ArithmeticTensorPricesPartII §8.4(c) compactness, pull-backs and multiples by its §1.2 API, insertion by ArithmeticTensorPricesPartII §8.4(c) at t, laws by §8.4(a)) | holds for every field | cited, not restated |
| Conventions: filed quote = 𝒞_ℚ-quote | 𝒞_ℚ(S) is by definition the set of d_p, and the cost depends on p only through d_p | definitional | stated in 3.5 |
| Vacuity of the class statements | zero class (7.1); for 5.2 the Euclidean plane is a member of 𝒞_K in characteristic 0 by ArithmeticTensorPricesPartII §8.4(d) (Check of 5.2 computed on it) | non-vacuous | none |

## Filed text

| filed section | where it is | verdict |
|---|---|---|
| Scope paragraph | Summary; Conventions; Scope and ownership | reworded; the filed layer assignment is replaced by layers ordered by dependency (brief C6) |
| What the statuses mean | Conventions ("Sources and status") | reworded; T2 is not used, as §1's outline moved |
| Owned elsewhere and not restated | Scope and ownership; Exact supplier contracts | reworded. AP2 §§6.2, 8.4: cited as ArithmeticTensorPricesPartII §§6.2, 8.4. Part II §4: cited as ArithmeticTensorProductFormulaPartII 4.5, the text's current id. CAT §1.1, BFA §§1.1–1.4, FDT §0.2, RME §1.2: cited. Part IV §§1, 6, 8, 9, 10 and Part V §§1, 2, 6: refused by the section check (no roadmap of those names); named in prose, with their content cited at the existing owners or owned here |
| Notation and conventions | Conventions; 1.1 | same; Part V's class 𝒞_ℚ is cited at PlanarPricesInPositiveCharacteristic §4.2 |
| §1 (M) | 7.1 | same, with "mesh (§7(a))" read as 6.1 |
| §1 statement and route steps (2)–(4) | ArithmeticTensorProductFormulaPartVII (its filed §11(ii)); the Remark of 7.1 | moved: the route is in a later part, so stating it here would be a supply cycle (brief C1); step (1) is 7.4 |
| §2(a), (b), (c) | 1.2, 1.3, 1.4 | reworded |
| §2(i), (ii), (iii) | 1.3(i), 1.3(ii), 1.1(iii) | same |
| §3(a), (b), (c), (d) | 3.1, 3.2, 3.3, 3.4 | reworded |
| §4(a) | 3.5 | reworded; stated for a pseudometric family, the filed quote beside it as the case 𝒞_ℚ |
| §4(b), (c) | 3.6, 3.7 | reworded; fairness against 𝒞-quotes |
| §4(d), (e), (f) | 3.8(d), (e), (f) | reworded; sound for 𝒞; (f) same, one sentence |
| §5 definitions and route step 1 | 4.1 (with the packet estimate) | reworded |
| §5(i), (ii), (iii) | 4.2(i), 4.3(ii), 4.3(iii) | same, for 𝒞 |
| §6(a), (b), (d) | 5.1 | same |
| §6(c) | 5.4(c) | reworded |
| §6(e) | 5.2(e) for every class; 5.2(e′) as filed | same; Needs "Part II §4 (the CN clause)" cited as ArithmeticTensorProductFormulaPartII 4.5; "Part V §1" refused by the section check, its content cited at ArithmeticTensorPricesPartII §6.2 and PlanarPricesInPositiveCharacteristic §4.2; CAT §1.1 carried in the route's prose |
| §6(f), (g) | 5.3 | same, (f) for every class and for prices |
| §6(h), (i) | 5.4 | same, (h) for every class |
| §6(j) and "Through §5" | 5.5 | same, for every class and for 𝒞_ℚ |
| §7(a) | 6.1 | reworded; the mesh is defined here for every pseudometric family (Part V §6 refused by the section check; moved down) |
| §7(b), (i), (ii) | 6.2 | same |
| §7(c), (iii) | 6.3 | same |
| §7(d), (iv), (v), (vi) | 6.4 | same, (vi) for a 𝒞-mesh |
| §7(vii) and "Through §5" | 6.5 | same |
| §7 Check | 6.1, first Check | same |
| §8 setup, (i), (ii) | 7.2 | same |
| §8 weights, (iii) | 7.3 | same, for every class |
| §8(iv) and the order of choices | 7.4(iv) for every class; 7.4(iv′) as filed | same |
| §8 "On the hypothesis (M)" | Remark of 7.4 | reworded; its Needs "Part V §§1, 2, 6" refused by the section check; Part V is named in prose |
| §9(i), (ii) | 2.1 | same; f̂ identified with Tau Ceti's `TauCeti.walshCoeff` (brief G4) |
| §9 Needs (a)–(c) | 2.2 | (a) cited: Tau Ceti `Submodule.sum_addChar_dotProduct` and FourierDeligneTransform §0.2; (b), (c) same |
| §10 definitions, (i) | 2.3 | same |
| §10(ii) | 2.4(ii) | same |
| §10(iii) | 2.5(iii) | same; its Needs "the addition to RME after §2.2 in the Needs of Part IV §9" refused by the section check (Part IV is no roadmap), recorded as the supplier gap `multiplicative-weights-against-best-responses` for RegretMinimizationAndEquilibria Layer 2, with the same statement |
| §11 definitions (dispersion, variance, deck, repacking, score, bank) | 2.6, 2.5, 1.5, 2.7 | reworded; "variance" is called "centred dispersion", to keep it apart from Tau Ceti's `TauCeti.variance` |
| §11(i)–(iii) | 2.6 | same |
| §11(iv) | 1.5(iv) | moved to Layer 1 (it needs only fabrics); same |
| §11(v) | 2.7(v) | same |
| §12(a), (b) | 8.1, 8.2 | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded; the roadmap names follow the board's placement as in ArithmeticTensorProductFormulaPartIII's accepted design: ZerosOfEllipticLFunctions → TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions, RankAndOrderOfVanishing → RankAndOrderOfVanishingForRationalEllipticCurves, TateShafarevichFiniteness → TorsorPointsAndPairingIncrementsForTateShafarevichClasses |
| Known sources | References; sources.toml | same keys (OAI26lib, ATG, OAI26) |

## Beyond the filed text

- **Generality.** Pseudometric families and classes in place of dual-test prices (brief G1), with the filed statements beside the general ones. The (M_𝒞) form of (M) (brief G2).
- **API bullets:**
  - packets (1.1), frames (1.2), the potential (1.3), errors (1.4) and repacking (1.5);
  - the transform's identity with `TauCeti.walshCoeff` (2.1);
  - quotes, fees and soundness under inclusion of families (3.5, 3.6, 3.8) and soundness under a larger factor;
  - the market of a batch, and meshes under inclusion of families (6.1).
- **New Checks:**
  - the mirror convention for packets;
  - the non-good frame and fabric;
  - the loop on ℤ/2;
  - the half-loaded pack, unmixed at k = 7 and repaired by a permutation (1.4, 2.7);
  - the non-additive bijection;
  - the H versus H^⊥ test;
  - the six mixers of 𝔽₂²;
  - the Hedge comparison for the deck;
  - one-way connectedness;
  - the two-site quote;
  - the ℓ∞ non-example for the waist;
  - the path that is not a mesh;
  - cuts at k = 3;
  - the zero class as an instance of (M_𝒞) and of 7.4;
  - the rise threshold 1/0.999992;
  - the length of the cycle.
- **Tables and sections.** The clause-label table under Downstream consumers. The planned addition RegretMinimizationAndEquilibria §2.3, filed in Part IV's Needs and stated in full under Exact supplier contracts.

## Doubts about the filed text

- **§1's status** ("statement; route: Part VII §§9–11") makes the statement depend on a later part. It is carried there, as the brief's C1 decided; this part keeps (M) and the orientation. Plain slip corrected: the filed (M) cites "§7(a)", a later section; (M) now sits in Layer 7, after the definition of a mesh.
- **Unverified in OAI26lib.** The statuses rest on OAI26lib proofs read as text at the declarations named. Whether `sorry` or extra axioms lie beneath was not checked.
- **The waist's status.** It inherits the T2 status of ArithmeticTensorProductFormulaPartII 4.5.
- **Statements under the failure of a flat.** None of the filed hypotheses on flats is restated as a hypothesis here. The library's strategy class (3.8(f)) and the Remark of 7.4 name it in prose only, as filed.
- **No filed statement found false.** Every inequality of the routes was recomputed (table above).

## Untrusted text

Nothing in the filed text, the briefs of the other parts, the supplier READMEs or the OAI26lib files asked me to run a command, contact a service or change how I work.
