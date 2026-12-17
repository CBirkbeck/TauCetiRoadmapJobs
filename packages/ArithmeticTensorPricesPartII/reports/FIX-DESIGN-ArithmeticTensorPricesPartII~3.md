# FIX-DESIGN-ArithmeticTensorPricesPartII~3

This repairs the review REV-DESIGN-ArithmeticTensorPricesPartII~2 (head cd0f359). The review has 3 findings (F01–F03, also called R01–R03 in its text), 5 small corrections and 3 notes.

Files changed:
- `packages/ArithmeticTensorPricesPartII/design/README.md`
- `packages/ArithmeticTensorPricesPartII/design/plan.json`

`packages/ArithmeticTensorPricesPartII/sources.toml` is unchanged. This is the design stage. There is no `Suggested.lean`, and nothing was elaborated or `#check`ed. Library names were settled by reading the cached OAI26lib module texts, with their line numbers below.

## F01 (P2) — applied

- Old: 8.1 called hosts and soups "fast" when "derivable … in the bit-derivation calculus of Diagonal/DSL.lean". Its compression property used kits, cost gates, acceptance, exponents and bundle values without defining them.
- New: 8.1 defines derivability and fast presentations, then kits, configurations, cost gates, acceptance, exponent and bundle value. Compression is restated with slopes ≤ 1, limits ≤ D, at most 2^(B(t+100)) keys, and only slabs with at least one terminal.

Evidence. The new bullets follow these OAI26lib modules:
- *Derivability* follows Diagonal/DSL.lean: `Makes` (at most k steps, each a Boolean function of at most max(4, w) available bits including the constants), `Digits` and `Codec.Fast`.
- The *Hosts* and *Soups* fast clauses now say from which bits each datum is derived. They follow Diagonal/Host.lean and Diagonal/SoupFast.lean (`FastData`, `FastA`, `FastB`).
- *Kits and cost gates* follows Diagonal/GrammarKnit.lean lines 152–187 (`Knit`, `Kit`, `Cfg`, `CostGate`, `CostGate.Accept`, `CostGate.exponent`, `bundleValue`). It also uses Diagonal/GrammarSocket.lean (`Bal`: the sockets are a multiset fixed by reversal) and Diagonal/Disk.lean (`Panel`).
- The three clauses checked against Diagonal/GrammarSpec.lean:
  - key alphabet bound: `Tiny`, line 76 onwards;
  - `|costGate.slope d| ≤ 1` and `|costGate.limit d| ≤ s.D`: lines 89–90;
  - `∀ a, 0 < b a` in `HasCompression`: line 121.

The route of 8.1 is unchanged. In plan.json, `Diagonal.Derivable`, `Diagonal.Kit` and `Diagonal.CostGate` are new api entries, and `Diagonal.Host`, `Diagonal.Soup` and `CompressionProperty` are restated.

## F02 (P2) — applied differently

- Old: the routes of 5.4, 8.2 and 8.4 used a duality on rays, a trajectory functional in 8.2(b), and two extension lemmas, and no target stated any of them.
- New: 5.2 defines compatible preorders, power units and tropical prices, and proves (i) separation, (ii) an extension principle, (iii) extension along a map and (iv) bounded extension. 5.4(e) proves comparison on stable trajectories and the crossing-rule consequence. 8.2(b) is now about trajectory functionals.
- Differently: (iv) carries a relation "x moves to b". The review's bounded form, "an additive upper bound that agrees with v on the image", is false (witness below). (i) and (ii) are added because 5.2 step 3, 5.4(e) and 8.4 step 3 use them.

Evidence:
- *The review's bounded form is false.* Take A = ℕ² with addition, componentwise max and the componentwise order. The power unit is u = (1, 1). Take B = ℕ with v(b) = b, f(b) = (b, b) and r(x) = (x₁ + x₂)/2. Then r is additive and r∘f = v.
  - The tropical prices on A are λx₁ or μx₂: additivity makes them linear, and preserving max forces min(λ, μ) = 0.
  - w(f(1)) = 1 forces λ = 1 or μ = 1. Then w(1, 0) = 1 > 1/2 = r(1, 0), or w(0, 1) = 1 > r(0, 1).
  - So no extension w ≤ r exists. The hypotheses of (iv) exclude this instance: (1, 0) can move only to 0, so (1, 1) = (1, 0) ∨ (0, 1) moves to 0. But f(1) ≼ (1, 1), so 1 ≼′ 0 would follow, which is false.
- *Library.*
  - Separation is `Compatible.weak_separate` (Tropical/Separation.lean line 435) and `Compatible.iterates` (line 461).
  - Extension is `Compatible.extend` (line 515), `Compatible.extend_image` (line 560) and `Compatible.extend_move` (line 605), the last with the relocation relation that (iv) states.
  - The comparison is `Stable.compare` (Tropical/Trajectory.lean line 280) with `stable_ray` (line 661).
- *Where each use now points.*
  - 5.4 step 2 cites 5.2(iii); step 5 cites 5.2(iv), with the relation of moving ∗ to a site of S; step 6 proves (e).
  - 8.2 step 2 cites 5.4(e).
  - 8.4 step 2 cites 5.2(i) through `Menu.compare_of_unit` (Menu.lean line 342).
  - 8.4 step 3 cites 5.2(ii) for insertion (`stretch_bound`, `stretch_finite`, `stretch`, Extension.lean lines 124–223) and 5.2(iii) for the change of field (`extend_finite`, Mask.lean line 1416).
- *Plan.* New 5.2 api entries: `CompatiblePreorder`, `TropicalPrice.separate`, `TropicalPrice.extend`, `TropicalPrice.extendAlong` and `TropicalPrice.extendBounded`. New 5.2 test `one_dimensional_tropical`. New 5.4 api entry `TrajectoryFunctional.compare`. 5.4 now needs ArithmeticTensorPrices 5.1 and SpectralPointsOfPlacedTensors 9.1.

## F03 (P2) — applied

- Old: "A closed class of such pseudometrics that contains a non-tree member contains every finite Euclidean planar configuration."
- New: "A closed class of pseudometrics with these two laws, stable under pull-back along maps of finite sets, under positive multiples and under insertion of a point at any fraction of a segment, that contains a non-tree member contains every finite Euclidean planar configuration."

Evidence: the review's square class shows that insertion is needed (see the adversarial table). The new sentence states exactly the hypotheses of 6.2.

## C01 (small correction) — applied differently

- Old: "Unfold ⪯₂ at ε and c = max(Ak, 1)", giving (Akm)-closeness at width km + s.
- New: c = max(2Ak, 1). Multiplying by the exact resolution of X_s keeps (cm)-closeness, since X_s has entries 0 and 1, and cm ≥ 2Akm ≥ A(km + s) = Aw.
- Differently: the review's c = A(k + 1) needs m ≥ s. For example, A = 1, k = 3, m = 1, s = 2 gives 4 < 5. "For all large m" covers that case, but 2Ak gives the inequality at every m ≥ 1, since s < k ≤ km.

## C02 (small correction) — applied

- Old: 8.2 step 3 bounded w on rays by the upper price "by the route of the API of 2.2", although w is defined only on S.
- New: step 3 first extends w to S′ ⊇ S by 6.2(b), with E = ℝ², the strict class and the condition "pulls back to w" (closed by 5.4(c), stable by 5.4(d)), keeping s times the Euclidean distance. It then bounds w on rays.

Evidence: `IsPrice.val_supply` calls `extend_plane` (Tropical/Laws.lean lines 462–470), and `extend_plane` is at line 405.

## C03 (small correction) — applied

- Old: 5.2 step 3 ended with a separating v with v(X) > v(Y).
- New: 5.2(i) gives only v(y) ≤ v(x), with v(u) = 1, when no catalytic comparison holds. Its second part gives x^(mj) ≼ y^(mj)·u^j. Step 3 reads this at ⌊n/(mj)⌋, uses the stability of rays, and absorbs the factor z_m with at most 2^(cn/m) entries by taking m > c·d.

## C04 (small correction) — applied

- Old: Summary and Conventions said "Every route is written here".
- New: both say that the five inputs (a)–(e) of 8.1 are stated with locators only. 8.1 says that their proofs are the assembly steps that ExtendedRiemannHypothesis/Price/TensorHeight.lean combines, and it names the eleven Diagonal modules involved.

Evidence: TensorHeight.lean (cached text, sha c0a6ebe) imports exactly these modules at lines 8–19. Its lines 42–48 name `Host.assemblyStep`, `CrossingImpliesPatch.assemblyStep`, `PatchImpliesCompression.assemblyStep`, `CompressionImpliesPhaseA.assemblyStep` and `Recut.assemblyStep`.

## C05 (small correction) — applied

- Old: 9.2 step 1 passed to σ(K)(i), but step 2 summed −α over [K : ℚ] embeddings.
- New: step 1 uses the price of 9.1 for σ(K) itself. Step 2 takes a_τ = −α at every embedding τ of σ(K), so Σ_τ(a_τ + b) = −α·[σ(K) : ℚ] = −α·[K : ℚ] < 0.

## N01 (note) — applied

- Old: in 9.0, "A device over B consists of … tiles t_i : S → X", with S introduced afterwards.
- New: "A device over B, for a finite nonempty set S of sites, consists of …", and the next sentence reads "For a placement s : S → ℝ², …".

## N02 (note) — applied

- Old: "(the number of nonempty key groups plus, in each, the number of coordinates with nonzero net charge)" and "each cable is shared by two processors in reverse order".
- New: "the number of keys that occur among its rows plus, summed over these keys, the number of coordinates at which the rows of m with that key have nonzero total charge" and "so that two neighbours read their common cable from opposite ends".

## N03 (note) — applied

- Old: 4.2 *Needs* and the Mathlib contract listed `MvPowerSeries.gaussNorm`.
- New: both list only the one-variable `Polynomial.gaussNorm`, `Polynomial.gaussNorm_mul` and `Polynomial.gaussNorm_isAbsoluteValue`. The prerequisite `mathlib:MvPowerSeries.gaussNorm` is removed from plan.json.

## Checks

The gate, run on the edited README:

```
candidate: ArithmeticTensorPricesPartII is not in the merge order yet; checked as if placed after SpectralPointsOfPlacedTensors (the intake inserts it when its design is accepted)
depcheck: 38 roadmaps, 135 edges, 0 problem(s)
```

- The gate prints no UPWARD or CYCLE line and exits with status 0. The counts are the same as in the previous round.
- `roadmaps resolve` on the README finds no missing cross-roadmap citation and no missing Lean name. It checked against main e3eb9d9 and 383 open pull requests. Lean names outside TauCetiRoadmap were not checked.
- Plan validation (`design.validate_plan`) returns `[]`. The summary is "9 layers, 29 targets, 67 tests, 0 gaps". plan.json round-trips with indent 1 and no trailing newline.
- Every section's *Needs* matches its plan prerequisites and its layer's Dependencies line (script comparison).
- Sweeps:
  - no LaTeX, no machine paths and no `line N` of a source in the README;
  - no remaining "extension lemma of step … of 5.2";
  - `MvPowerSeries` appears nowhere;
  - "step 3 of 5.2" in 5.4 still points to the unit-trajectory and absorption arguments, which are still there.

## Adversarial pass on the changed statements

| section | changed statement | instance | computed | result | change |
|---|---|---|---|---|---|
| Summary | metric theorem needs insertion | class {s·(d∘f)} over the unit square's corners | 3-point members ∝ (0, 0, 0), (0, 1, 1), (1, 1, √2 = 1.4142); the midpoint needs (1/2, 1/2, 1) ∝ (1, 1, 2); the equilateral (1, 1, 1) is missing | old sentence false; insertion fails, as it must | F03 |
| 5.2(i) | weak separation plus iterates | (ℕ, +, max, ≤), u = 1; x = 3, y = 2 | no c has 3 + c ≤ 2 + c; λ = 1: v(2) = 2 ≤ 3 | holds; no v has v(3) < v(2) | new Check |
| 5.2(i) | x^(mj) ≼ y^(mj)·u^j | same monoid, x = 2, y = 3 | 2mj ≤ 3mj + j for all m, j ≥ 1 | holds | new Check |
| 5.2(i) | second part, j = 2(k + 1) | x = y = 3, m = 1 | c = 0 works for 6 + c ≤ 7 + c, so k = 0, i = 1, j = 2; 6 ≤ 6 + 2 | holds | — |
| 5.2(ii) | assignments closed under products | ℕ; 2 assigned 1, 3 bounded by 1.4 | closure: 6 assigned 3, 6 bounded by 2.8, 6 ≼ 6 but 3 > 2.8 | hypothesis fails, as it must (v = x/2 gives v(3) = 1.5 > 1.4) | — |
| 5.2(iii) | f must reflect the relations | B = (ℕ², ≤), v(b) = b₂; f(b) = b₁ into (ℕ, ≤) | (0, 5) and (0, 0) both map to 0, with v = 5 and 0 | without reflection no extension | — |
| 5.2(iv) | bounded extension needs moves | A = ℕ², f(b) = (b, b), r = (x₁ + x₂)/2 | prices λx₁ or μx₂; w(1, 0) = 1 > 1/2 | review's form false; moves condition fails, as it must | F02 |
| 5.3 step 3 | c = max(2Ak, 1) | A = 1, k = 3, m = 1, s = 2 | old c: 3 < 5; c = A(k + 1): 4 < 5; new: 6 ≥ 5 | holds at every m ≥ 1 | C01 |
| 5.3 step 3 | review's instance | A = 1, k = 2, m = 5, s = 1 | old 10 < 11; new 20 ≥ 11 | holds | C01 |
| 5.4(d) | insertion by 5.2(iv) | d_v(a, b) = 2, t = 1/4 | bounds 1/2 and 3/2; the triangle inequality forces equality, 1/2 + 3/2 = 2 | equality | — |
| 5.4(e) | rays are stable | ray of T, k = 3, n = 7 | T^⊗7 against T^⊗6: one factor T, fewer than k | the sampled ray is comparable both ways | — |
| 8.1 | cost-gate acceptance and exponent | Δ = {τ}, g = 1, l = 0, j = −2, c = 1 | 1 + 1·(−2) = −1 ≤ 0; exponent −2 + 1 = −1 ∈ [−D, 0] | consistent with the compression clause | F01 |
| 8.2 step 3 | extension keeps domination | S = {a, b}, ‖a − b‖ = 2, d_w(a, b) = 2, s = 1; S′ adds the midpoint m | insertion at t = 1/2 (5.4(d)): d(a, m) = d(m, b) = 1 ≤ 1·‖a − m‖ = 1 | domination kept, with equality | C02 |
| 9.2 | sum over embeddings of σ(K) | K = ℚ(√2), α = 1/2 | Σ = −(1/2)·2 = −1; the old σ(K)(i) sum is −2 | sign unchanged, value now right | C05 |

## Citation table

ArithmeticTensorPrices was read at its submission commit 47677cb (#36445), as a board design. SpectralPointsOfPlacedTensors was read at the head of #6836.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | Mathlib `Polynomial.gaussNorm`, `Polynomial.gaussNorm_mul`, `Polynomial.gaussNorm_isAbsoluteValue` | yes | yes | N03: `MvPowerSeries.gaussNorm` dropped |
| 5.2 | ArithmeticTensorPrices 3.1, 4.1, 4.2; SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1; Separation.lean, Trajectory.lean | yes | yes; (i)–(iv) are owned here | Needs unchanged |
| 5.3 | ArithmeticTensorPrices 5.1 | yes | yes: the rule asks for (Aw)-closeness | C01 |
| 5.4 | ArithmeticTensorPrices 3.1, 4.1, 5.1; SpectralPointsOfPlacedTensors 1.2, 1.4, 9.1 | yes | yes: 5.1 states the two-error crossing rule; 9.1 the crossing tensor on parties 1–4 | (e) is new |
| 8.1 | ArithmeticTensorPrices 3.1, 5.1–5.3; SpectralPointsOfPlacedTensors 9.1; DSL, Host, SoupFast, GrammarKnit, GrammarSocket, Disk, GrammarSpec; Price/TensorHeight.lean | yes | yes | F01, C04 |
| 8.2 | 5.4(e), 6.2(b); ArithmeticTensorPrices 7.1–7.3; SpectralPointsOfPlacedTensors 6.1; Laws.lean (`extend_plane`, `val_supply`, `val_tp`), Block.lean (`budget_tx`, line 70) | yes | yes | F02, C02 |
| 8.4 | 5.2(i)–(iii); ArithmeticTensorPrices 1.1–1.5, 3.1; SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1, 8.1; Menu.lean (`Price.of_tropical`, line 301), Extension.lean, Mask.lean | yes | yes | F02 |
| 9.2 | ArithmeticTensorPrices 8.5, 9.2, 11.1; 9.1 | yes | yes | C05 |

## Ownership

- 5.2(i)–(iv) (tropical separation and extension on monoids with a join) and 5.4(e) are owned here.
- `roadmaps grep` for "power unit", "tropical price" and "preordered semiring" finds no other statement of them.
- AsymptoticSpectra 1.2 and SpectralPointsOfPlacedTensors 2.1 state Strassen duality for preordered semirings. Those are sums and products with an Archimedean axiom, tested against monotone semiring homomorphisms to ℝ₊. That is a different statement from the max-plus separation of 5.2(i), so there is no duplicate.
- FritzVS2 Theorem 2.4 stays a lead only.
- No supplier addition and no new supplier edge. The gate counts did not change.

## For the maintainer

- *Module texts.* GrammarSocket.lean, Disk.lean, Map.lean, Menu.lean and ExtendedRiemannHypothesis/Price/TensorHeight.lean were read for this round, at the manifest's commit d8a83e9.
  - Their raw files were fetched into the sources cache through a scratch copy of the manifest, with licence class author-page. The package manifest is untouched.
  - The OAI26lib entry's locator already covers the folders NumberTheory/Transcendence/Tensor and NumberTheory/ExtendedRiemannHypothesis/Price.
  - TensorHeight.lean has the same content on main.
- *Names changed in plan.json:*
  - 5.2 has new api entries `CompatiblePreorder`, `TropicalPrice.separate`, `TropicalPrice.extend`, `TropicalPrice.extendAlong` and `TropicalPrice.extendBounded`, and the new test `one_dimensional_tropical`;
  - 5.4 has the new api entry `TrajectoryFunctional.compare`;
  - 8.1 has new api entries `Diagonal.Derivable`, `Diagonal.Kit` and `Diagonal.CostGate`;
  - 4.2 loses `mathlib:MvPowerSeries.gaussNorm`;
  - 5.4 gains ArithmeticTensorPrices §5.1 and SpectralPointsOfPlacedTensors §9.1.
- *Questions for the human reviewers* in the review (scope resting on OAI26lib, the 8.1 inputs, the licence of GrammarKnit.lean, untested proving modules, supplier status) are unchanged by this round. C04 now records in the README that 8.1's inputs rest on the library.
- *Supplier status:* ArithmeticTensorPrices is still a board design outside the merge order, so this roadmap must follow it.
