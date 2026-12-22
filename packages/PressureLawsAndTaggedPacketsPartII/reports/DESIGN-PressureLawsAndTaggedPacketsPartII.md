# Design report: PressureLawsAndTaggedPacketsPartII

**Deliverables.**
- `packages/PressureLawsAndTaggedPacketsPartII/design/README.md`: the design in README shape.
- `packages/PressureLawsAndTaggedPacketsPartII/design/plan.json`: the plan as data, with 24 targets in 3 layers and one gap.
- `packages/PressureLawsAndTaggedPacketsPartII/sources.toml`: `cited_for` set to the README ids; `sources check` gives 0 problems.

**Gates.** The dependency check gives 0 problems, with no UPWARD and no CYCLE line. The section check gives 0 findings. Both outputs are quoted below.

## What the design covers

Three layers. The minor id of each section is its filed number; the triage's G1 recommends this, so consumers' "§n" citations map directly.

- **Layer 1: the cost class and its vocabulary.**
  - 1.1: sites, steps and mixes, with laws (i)–(ii).
  - 1.2: configurations.
  - 1.3: the cost class, with three T1 consequences.
  - 1.4: means, with (a) tests, (b) invariant means on commutative monoids, and (c) the added semigroup form.
  - 1.5: engines and chip agreement.
  - 1.13: modular comparison, modular tables and modular prices of a scene. This section is moved down (below).
- **Layer 2: the product formula.**
  - 2.6: states, representatives and modes.
  - 2.7: menus and formulas, with the convergence Statement (T1).
  - 2.8: characters of the integers over places, (a) at the filed budget (T1) and (b) at the general budget 2n_K·log n_K (T1, added).
  - 2.9: the product formula from modular prices (T2).
- **Layer 3: costs from a formula and chip agreement.**
  - 3.10: inner data, assets and ledgers (the general form, G5), raw ledgers, spots and tolls; (a) engines of fin(v) for every field K, and (b) chip agreement from tolls.
  - 3.11: costs from a formula, with (a) existence and (b) the library's C (both T2), and (c) the composite from modular prices (T1 given 2.9 and (a); G6).
  - 3.12: the comparison with the manuscript.

**The end goal.** The Summary opens with the filed end goal: three results, and the later parts III–XII of the family through which they are reached. The filed names ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness do not exist. The board placed those targets as TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions, RankAndOrderOfVanishingForRationalEllipticCurves and TorsorPointsAndPairingIncrementsForTateShafarevichClasses. All three are in the merge order, and each Summary states the corresponding result. ArithmeticTensorProductFormulaPartII's accepted design names them the same way.

**Suppliers and citation forms.** I checked each id at the stated head or at main.

| Supplier | Where it is | Ids cited | Form |
| --- | --- | --- | --- |
| PressureLawsAndTaggedPackets | open PR #7656, head 4300cfd | §§1.1, 1.2, 2.5; Conventions | signed |
| ArithmeticTensorProductFormula | open PR #7719, head d367250 | §1.1 | signed |
| ArithmeticTensorPricesPartII | open PR #6991, head 571f6d5 | §4.1 | signed |
| ArithmeticTensorProductFormulaPartII | board design only, merge order line 527 | 3.1–3.5, 4.1–4.6, 5.1–5.4, 6.1–6.5, 9.1 | bare: "ArithmeticTensorProductFormulaPartII 3.3", the name before every id |
| ArithmeticTensorPrices | main | §2.5 | signed |
| AmenableGroups | main | §§6.3, 9.2, plus the addition | signed |
| LocallyCompactAbelianGroups | main | §§0.5, 1.4 | signed |
| GeometryOfNumbersAndQuadraticArithmetic | main | §§4.4.12, 4.4.14 | signed |

The bare form for ArithmeticTensorProductFormulaPartII follows the board's practice for a supplier that is only a board package. The candidate check reads it as a supplier edge: it places this roadmap "after ArithmeticTensorProductFormulaPartII".

**Overlaps.** `roadmaps overlaps` and `roadmaps show --pr` show that the open PRs touching these suppliers keep every cited id:
- GeometryOfNumbersAndQuadraticArithmetic: #4629, #3027 and #2772 keep 4.4.12 and 4.4.14;
- LocallyCompactAbelianGroups: #7210 keeps 0.5 and 1.4;
- ArithmeticTensorPrices: #5447 and #7134 keep 2.5.

None of these PRs drops a cited id, and no cited id is defined only by an open revision.

**Ownership against open PRs.** I searched main and the 435–437 open heads with `roadmaps grep`, by object:
- no other roadmap has modular comparison of rational tensors on layouts, modular tables or modular prices of a scene (the #6867 hit is SU(2) modular invariants, an unrelated subject);
- none has chip agreement, a cost class or configurations of records;
- none has invariant means on commutative semigroups (the hits are Banach limits as remarks in CStarAlgebras, FactorRigidity and MetricUltraproductsOfNormedRings);
- none has characters of O_K over places.

Tau Ceti's `TauCeti.Mean` and `TauCeti.Amenable` (GroupTheory/Amenable/Mean.lean:80, Basic.lean:216) concern topological groups only. No declaration of the future Suggested.lean takes the fully qualified name of a declaration in another roadmap; the README uses no backticked name of its own.

## Notions moved down from later roadmaps

**From ArithmeticTensorProductFormulaPartX.** That roadmap is a triaged board target (#40876) with no design. It is in neither the merge order nor an open PR, and its triage places it after Part IX. Its filed §§1(a)–(b), 3(a), 4(b) and 5 move here as 1.1 and 1.13:
- heights, pure kernels, mixtures, b-closeness, approximation and ⪯;
- prices that respect ⪯;
- modular tables;
- sites, core, shift, site_a, Step, Mix_t, the laws 5(i)–(ii), and "S has modular prices".

Why the move:
- The filed text cites these as "ArithmeticTensorProductFormulaPartX §§4(b), 5". The brief allows a supplier only on main, earlier in the merge order, or in an open PR that adds the roadmap. A notion needed from a later roadmap moves down.
- ArithmeticTensorProductFormulaPartX's own triage (Risk 2) notes that placing it after Part IX also places after Part IX the consumers that need only the definitions of its §§4–5, among them this roadmap and ActivationOfProjectedProducts. The move removes that wait.
- No cycle results. ArithmeticTensorProductFormulaPartX's suppliers (Parts I, II, III, IX, PressureLawsAndTaggedPackets, CATZeroSpaces and others) come before or beside this roadmap's, and this roadmap needs nothing from it.

What changes for ArithmeticTensorProductFormulaPartX:
- Its design should cite PressureLawsAndTaggedPacketsPartII 1.1 and 1.13 for these definitions. It keeps everything else: the Remark of its §1 comparing ⪯ with ⪯₂, its §2 calculus, its §3 duality including 3(i)–(ii), 4(i)–(v), §6 and §§7–12.
- Its triage's statement that it owns these sections, and that this roadmap should "cite, not restate", now runs the other way.
- ActivationOfProjectedProducts I–V, filed as taking "S has modular prices" from ArithmeticTensorProductFormulaPartX §5, can take it from 1.13.

## Proposed Part IIs

None.

One revision is outside this job: PressureLawsAndTaggedPackets (#7656), *Downstream consumers* and *Scope*. They still describe an earlier three-part plan (triage R2); see Doubts.

## Gaps

There is one, as a plan `gaps` entry: `amenable-commutative-semigroup-means`.
- **Supplier and place.** AmenableGroups, a new section §9.7 at the end of "Layer 9: fixed points of affine actions" (the layer ends at 9.6 on main c7c7b15/3887345).
- **Statement.** Every nonempty commutative semigroup has a translation-invariant mean on its bounded real functions.
- **Route.** Markov–Kakutani (§9.2) on the weak-* compact convex set of means, via Mathlib `WeakDual.isCompact_closedBall` (Analysis/Normed/Module/WeakDual.lean:271).
- **Where it is cited.**
  - On *Needs:* and Dependencies lines, in the layer form: "AmenableGroups Layer 9 (its section on invariant means on commutative semigroups, which this roadmap adds)".
  - As "AmenableGroups §9.7" only in prose and in the contracts.
  - The full unit text is under Exact supplier contracts.
- **Filed status.** The filing asks for this addition, and 1.4(b) is "T1 given the addition".
- **A second route.** 1.4(b) and (c) also have a complete route through 1.4(a), the library's telescoping tests. So no statement of this roadmap waits on the addition.

## Sources

- **OAI26RHE.** Certified, in the cache. I used only the locators the triage checked: printed page = page position, running head at extraction line 8930. All `build/main.tex` lines of the filing are replaced by printed numbers (G9).
- **OAI26lib.** Certified, keyed by Config/Cost.lean. I read these files in the cache in full, at extraction line = file line + 4:
  - Scene.lean, Scene/Prices.lean, Config/Syntax.lean, Config/Cost.lean;
  - Mean.lean;
  - Chip/Book.lean, Syntax.lean, Engine.lean, Interface.lean;
  - PF.lean, PF/Rep.lean, PF/Menu.lean, PF/Characters.lean;
  - Place.lean, Place/Product.lean, GWidth.lean;
  - Modular/Comparison.lean, MNP.lean;
  - Aero/Inner.lean, Chipped.lean, Result.lean;
  - EllipticRank/Apex/Bank/FromScene.lean.

  Witnesses:
  - Costs, OAI26lib(Cost.lean) line 93;
  - Engine, Chip/Engine extraction line 76;
  - Agree, with `I : Type 1` and `[Infinite R]`, Interface extraction lines 22–26;
  - decompose, Characters extraction lines 278–283;
  - gap = 16^finrank ℝ (Arch K → ℂ), Characters line 268–269;
  - Formula, Menu extraction lines 202–208;
  - engine and engine_empty, Chipped extraction lines 28, 49–51;
  - Config.exists_costs, Result extraction lines 113–117;
  - ModularPrices, Scene/Prices extraction lines 16–18.
- **Files not opened.** The other files of PF/ and Aero/ named in the T2 routes of 2.9, 3.10 and 3.11 are not in the cache, among them PF/Query.lean, Separate.lean, Chart.lean, Aero/Hub.lean, Raw.lean, Ticket.lean and Cloud.lean. I did not open them. Their locators are the filing's, and the T2 statuses say so ("Route detail" lines).
  - For PF/Query.lean (Admits), the meaning "‖χ(z)‖ ≤ e^β·|z|" is confirmed by the proof of local_admits in Characters.lean (extraction line 154: `change ‖χ (localMap p β x)‖ ≤ exp β * ‖x‖`).
- **Unread texts.** None. No book or paper is cited. No `needs-references.toml` was written.

## Library names checked at the pins

Mathlib 9a422c5 and Tau Ceti f98bd9c, read in the source; no Lean command was run.

| Name | File and line |
| --- | --- |
| `LinearMap.exists_extend` | LinearAlgebra/Basis/VectorSpace.lean:289 |
| `Module.Baer.of_divisible` | Algebra/Category/Grp/Injective.lean:35 |
| `Module.Baer.extension_property_addMonoidHom` | Algebra/Module/Injective.lean:395 |
| `Algebra.norm_eq_prod_embeddings` | RingTheory/Norm/Transitivity.lean:258: separable extension, algebraically closed target |
| `NumberField.prod_abs_eq_one` | NumberTheory/NumberField/ProductFormula.lean:98: x ≠ 0; product over infinite places with multiplicity and over finite places |
| `PadicComplex` | NumberTheory/Padics/Complex.lean:141 |
| `UnitAddCircle` | Topology/Instances/AddCircle/Real.lean:51 |
| `DivisibleBy (AddCircle p) ℤ` | Topology/Instances/AddCircle/Defs.lean:578 |
| `riesz_extension` | Analysis/Convex/Cone/Extension.lean:144 |
| `exists_extension_of_le_sublinear` | Analysis/Convex/Cone/Extension.lean:158 |
| `Filter.limUnder` | Topology/Defs/Filter.lean:270 |
| `FractionalIdeal.dual` | RingTheory/DedekindDomain/Different.lean:233 |
| `differentIdeal` | RingTheory/DedekindDomain/Different.lean:490 |
| `ProbabilityTheory.stdGaussian` | Probability/Distributions/Gaussian/Multivariate.lean:64 |
| `Setoid.ker` | Order/Setoid/Basic.lean:80 |
| `finprod` | Algebra/BigOperators/Finprod.lean:102 |
| `NumberField.RingOfIntegers` | NumberTheory/NumberField/Basic.lean:106 |
| `MvPolynomial` | Algebra/MvPolynomial/Basic.lean:79 |
| `EReal` | Data/EReal/Basic.lean:36 |
| `AbsoluteValue` | Algebra/Order/AbsoluteValue/Basic.lean:36 |
| `Ultrafilter` | Order/Filter/Ultrafilter/Defs.lean:44 |
| `WithLp` | Analysis/Normed/Lp/WithLp.lean:49 |
| `WithBot` | Order/TypeTags.lean:25 |
| `WeakDual.isCompact_closedBall` | Analysis/Normed/Module/WeakDual.lean:271 |

`roadmaps resolve` reports "Lean names found nowhere: None". Its two cross-roadmap leads are both expected:
- `AmenableGroups §9.7` is the planned addition;
- "ArithmeticTensorProductFormulaPartII Layer 3", in Scope prose, is the board-only supplier.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 Step in the Euclidean scene (Y = ℝ², apartments = linear isometric embeddings) | core 0 and (0, (3, 4)) | ‖p − q‖ = √(0 + 9 + 16) = 5, for every apartment (linear isometries keep ‖p₂ − q₂‖) | Step is the Euclidean distance on ℝ³; Mix is the affine combination | Check added |
| 1.1 Step in the scene of linear functionals (Y = ℝ) | (0, 0), (0, 1); apartment v ↦ v/d on ℝ, p = (0, 0), q = (0, d) | a(d) = 1 and ‖p − q‖ = d, for every d > 0 | Step does not determine distances | Check added; used in 1.3, 1.13, 2.6, 2.9 |
| 1.1(i) t·core(r) = core(tr) | t = −1, with a scaling having (−1)·0 = 1 (allowed: apartments only ask a(tv) = t·a(v) for t ≥ 0) | (−1)·core(r) = (−r, 1) ≠ core(−r) | needs t ≥ 0 | kept t ≥ 0; shift identities for every t (first coordinate only) |
| 1.2 rate | b = (1, 2) | log(9/8) = 0.117783; the variant log((a + b)/(2√(ab))) = 0.058892 | factor 2 pinned | Check |
| 1.2 validity of 0 | #α = 1 and #α = 2 | Sep(0) holds for 1 label and fails for 2 | as filed | Check |
| 1.3 diag against pair | two points, distance 5, two labels | Gaussian width of two points = distance (√(2π)·E(Z⁺)·5 = 5; Monte Carlo 4.9947); both laws give 5·log 2 = 3.465736; without √(2π), 1.382629 | consistent | Check |
| 1.3 C ≡ 0 | pair at Step(core 0, core 1, 1), two labels | 0 versus log 2 = 0.693147 | zero is not a cost system | non-example Check |
| 1.3 on the scene of linear functionals | pair at d = 1 and d = 2, two labels | log 2 versus 2·log 2 | no costs exist | non-example Check |
| 1.3 API: flavours agree without sensors | x valid, total(x) = 0 | arch_le: each C_σ − C_cold ≤ 0; pf at ∅: the sum is ≥ 0, so each = 0; fin_le with pf at {v}: C_fin(v) = C_cold | T1 | API added; it is the library's AE/Cloud.lean step used in 3.11 |
| 1.3 API: excess bounded by fees | valid x, finite s | 0 ≤ Σ_(v∈s)(C_cold − C_fin(v)) ≤ Σ_σ (C_σ − C_cold) ≤ #Arch K·total = n_K·total | T1 | API added |
| 1.3 junk values | rangeLog for α finite nonempty | the range is finite and nonempty, so rangeLog ≥ 0 | no junk | — |
| 1.4 means on ∅ | I = ∅ | E(0) = 0 and E(1) = 1, while 0 = 1 as functions | means force nonempty I | stated |
| 1.4 on two points | I = {1, 2} | E = λδ₁ + (1 − λ)δ₂, with λ = E(1_{1}) ∈ [0, 1] | as stated | Check |
| 1.4(a) hypothesis | 𝒯 = {0, −1, −2, …} | −1 has upper bound −1 < 0, and E(−1) = −1 < 0 for every mean | hypothesis needed | non-example Check |
| 1.4(b) on ℕ | δ₀ and an invariant E | δ₀(1_{0}) = 1 ≠ δ₀(1_{0}(· + 1)) = 0; E(1_{0}) = E(0) = 0; E(1_{k}) = 0 | point masses are not invariant | Check |
| 1.4(c) for semigroups | ∅; (ℕ_(≥1), +); tests Σ(g_k(· + a_k) − g_k) ≤ b | ∅ has no mean; the box average over N^n points is ≥ −Σ 2C_k/N → 0, using a base point and commutativity only | (c) true for nonempty semigroups | clause (c) added; (b) is its case |
| 1.5 tap bill | M_F = ℝ; A = {row (0, 1), other (1, 0)}; p = (1, 1/2); Λ density 1/k² | ∫_(1/2)^1 (k − 1/2)/k² dk + ∫_1^∞ 1/(2k²) dk = (log 2 − 1/2) + 1/2 = log 2 = 0.693147 (quadrature 0.6931472) | value pinned | Check |
| 1.5 bills finite (junk Bochner integral) | TapGood, SplitGood | integrand bounded (by b_p − b_q, resp. SplitGood's bound); vanishes near 0; Λ finite off balls (√(2π)·E‖g‖/ρ) | a genuine integral under goodness; an earlier draft divided by ‖y_p − y_row‖, which is 0 for a single site | API stated without the division |
| 1.5 trivial engines | E ≡ 0, E ≡ +∞; all 16 laws checked | 0: d ≥ 0, rangeLog ≥ 0, width monotone, log(4/3) > 0 at band (1, 2) (bit constant 0.575364 at d = 1), AtMost of nonnegative bills gives b ≥ 0. ∞: real hypotheses vacuous, ∞ + x = ∞ | both satisfy every law | Check: chip agreement excludes them (real values; pair gives log 2 ≠ 0) |
| 1.5 AtMost | x_n = (−1)^n | lim sup = 1: AtMost(x, 1) holds, AtMost(x, 0) fails | AtMost ⇔ lim sup ≤ b | Check |
| 1.5 sensor convention | band (1, 2), c = 0, s = 1 | minus = (core(−1), 2), plus = (core(1), −1); −1 < 2 | split well-formed; a and b not swapped | witness in Conventions and a Check |
| 1.13 reflexivity | kernel Π_s [x ~_s y] | equals [x = y] since layouts separate; height 0; rank 0; error 0 is cn-close to 2^(cn)ℤ | ⪯ reflexive | Check |
| 1.13 non-example | t with an entry 1, u = 0, c = 1 | |1 − 2^n z| ≥ 1 > 2^(−n) for every integer z, n ≥ 1 | (L, t) ⪯ (M, 0) fails | Check |
| 1.13 tables against steps | Step(x, y, r), Step(x, y, r′), r ≠ r′; Step(x, x, 0) | one table value d(x, y); d(x, x) = W({x}) = 0 | modular prices force determined steps; consistent at x = y | Check; API (pseudometric, by ATPF II 4.1(a)) |
| 2.6 representatives | the scene of linear functionals | d(x, y) cannot tend to both 1 and 2 | Cold, Hot and Warm are empty, so no mean and no formula | Check (and 2.9's) |
| 2.6 zoom | r = 2, Step(x, y, d) | Step(2x, 2y, 2d) by 2·site_a(p) = site_a(2p); zoomed distance 2d/2 = d; charge k/(2t) | representatives map to k/r | API added (needed by scale_r of 2.7) |
| 2.6 charges | cold; Hot(S, p, 1) at t = 2 | 0; 1/2 | — | Check |
| 2.7 empty menu | no cards, floor φ | play = φ; c = f = a = φ (means of constants); pf 0 ≤ 0 | laws hold with equality for any means | Check |
| 2.7 constant round | one-point layout, entry 1 | law (2): P(pt, 1) = 2P(pt, 1) with P > −∞ by law (1), so 0; arch bound 1 ≤ e^(t·bill/rate); log#X = 0; one class at each leg | play = sc(t_i) | Check |
| 2.7 scale_r is a menu | leg condition when the scaled site is off the core | r·core(x) = core(rx) for r > 0, so the original site is off the core | the leg bound transfers | API (2.7) |
| 2.8(a) at ℚ | s = ∅, χ(x) = x/2 | gap(ℚ) = 256, threshold log 256 = 5.545177; β = −1 needs 1/2 ≤ e^(−1) = 0.367879, false; ψ(z) = Re(z)/2 works for β ≥ −log 2 | a budget is needed; (a)'s threshold is generous | Check |
| (a) ⇐ (b) | n_K = 1, 2, 3, 4 | (b): 0, 2.772589, 6.591674, 11.090355; (a) ≥ 5.545177, 22.180710, 49.906597, 88.722839 | (a)'s budget ≥ (b)'s, so (a) follows | stated in (b) |
| 2.8(a) route step 3 constant | n_K = 1..4 | 4·n^(3/2) = 4, 11.3, 20.8, 32 against 16^(2n) = 256, 65536, … | ‖u(y)‖ ≤ ‖y‖ | — |
| 2.8(b) reduction to ArithmeticTensorPrices §2.5 | normalised form; ℚ(i) | n^n·|d| ≤ N(𝔟)|d|·Π(e^(β*)/n)^(m_w) ⟺ log N𝔟 + Σ m_w β* ≥ 2n log n; Σ|ℓ_σ| ≤ (r₁ + 2r₂)/n = 1 (ℚ(i): 2/2); at β = log 2, R_w = 1 > √2/4 = 0.353553, the covering radius of (1/2)ℤ[i] | the reduction holds | clause (b) added (G4) |
| 2.8(b) negative budgets at finite places | β(v) < 0 | k_𝔭 = 0, since 0 > e_𝔭β(v)/log p; Σ_(v over 𝔭) β(v) ≤ Σ max(β(v), 0) ≤ k_𝔭 f_𝔭 log p | log N(𝔟) ≥ Σ_s β holds | stated with max |
| 3.10 price of a state | fin(v), p = 3, t = 2; cold | w_i(3) = 3^(−1/2) = 0.577350; k = 0 gives the trivial absolute value; |·|^(k/t) is nonarchimedean (ATPF II 3.5(v)) | — | Check |
| 3.10 two records | record(p, id) + record(q, id) | stamps' product summed is δ_(ab), that is wire_pq(α) at score 0; sector price = P°(wire) (ATPF II 5.2(a)) = d_i(p, q)·log#α (4.1(a)), tending to d·log#α; at p = q it is 0 | agrees with pair and diag | Check |
| 3.10 sensor of size 0 | s_z = 0 | plus = minus, d_i(x, x) = 0, hc(0, 0) = 0 (convention); coin(0) = unit | no junk | Check |
| 3.10(a) context | K of characteristic ℓ > 0 | no ring map K → ℂ_p exists | vacuous but true; any field is the library's generality (Chipped.lean `[Field K]`) | stated for any field; number fields "in particular" |
| 3.10 nominal data | cold(σ): trivial absolute value, k = 0; fin(v): norm, k = 1 | only fin(v) has k = 1 with the norm | "nominal = fin(v)" (G5) | stated |
| 3.11 standard fees | band (1, 2), one-valued reading | span = 4(log 2 + 0 + 1) = 6.772589 ≥ 1; g_f ≥ 0 | fee ≥ 0, as Fees asks | Check |
| 3.11(c) composite | hypotheses | needs S with modular prices (for 2.9) and K a number field | T1 from 2.9 and 3.11(a) | clause added (G6) |
| Generality, both directions | 1.4(c), 2.8(b), 3.10(a) | wider than filed; the filed forms are stated cases | — | listed under Beyond |
| Duplication by object | invariant means; character extension; product formula | Tau Ceti `TauCeti.Mean` is for groups on UCB; Mathlib `Module.Baer.of_divisible`, `NumberField.prod_abs_eq_one` and `Algebra.norm_eq_prod_embeddings` are cited, not restated | no restatement | contracts |

## Dependency-check output

```
candidate: PressureLawsAndTaggedPacketsPartII is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 77 roadmaps, 275 edges, 0 problem(s)
```

This is the final run on the submitted README. An intermediate run gave 75 roadmaps, 274 edges and 0 problems; the counts move with main.

## Section-check output

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at d367250); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against b8c187ef6f48 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Filed text

| Filed section | Where | Status of the carry |
| --- | --- | --- |
| Scope, statuses, "Owned elsewhere", Notation | Summary, Conventions, Scope and ownership, Exact supplier contracts | reworded. The ATPF II "§k(x)" citations are mapped to that README's ids (triage G1). The Part I citations §1(a), §5(d), §3(a), §8 and Notation are mapped to §§1.1/1.2, 2.5, 1.9, 2.10 and Conventions at #7656 (G2). The ATPF X citation is refused by the rules: see §1 and §9 |
| §1 Sites, steps and mixes | 1.1 | moved and reworded. The filing recalls them as owned by ArithmeticTensorProductFormulaPartX §5; that roadmap is not citable (no design, not in the merge order or an open PR), so the definitions and laws are stated here, with its §5(i) added. Status: as filed through ATPF X §5, "definitions; (i), (ii) T1" |
| §2 Configurations | 1.2 | reworded; definitions as filed, API added |
| §3 The cost class | 1.3 | reworded; every law as filed. "Part I §5(d)" → PressureLawsAndTaggedPackets §2.5 (a stale id); its r has unrestricted values, so u : α → B fits. The filed Check is carried |
| §4 Means | 1.4 | same statements (a) and (b), reworded; filed route and library route both carried; status "(b) T1 given the addition" kept. (c) added. The addition "to §9.2" is placed as AmenableGroups §9.7 at the end of Layer 9 |
| §5 Engines and chip agreement | 1.5 | reworded; all sixteen laws and chip agreement as filed. "ATPF II §6(a)" → ArithmeticTensorProductFormulaPartII 6.1. The eight library names are kept as names in prose (no Suggested.lean at the design stage) |
| §6 States, representatives, modes | 2.6 | reworded. "ATPF II §3(c)" → 3.3 |
| §7 Menus and formulas | 2.7 | same Statement and route (T1), reworded |
| §8 Characters over places | 2.8(a) | same statement (a), reworded; steps (1)–(5) carried; T1. The Classification paragraph becomes the route of the added (b); its closing comparison is carried |
| §9 Product formula from modular prices | 2.9 | same Theorem, reworded. The hypothesis "ATPF X §5 with the modular tables of its §4(b)" → 1.13 (moved down: the filed citation is refused by the dependency rules, so it is recorded as the move above). Route (1)–(8) reworded with file locators, without line numbers. T2 |
| §10 Inner tolls and chip agreement | 3.10 | reworded. (a) is stated for every field K, as the filed parenthetical says the library has it, with the number-field form "in particular". (b) the same. Statement T2 as filed. The asset form is added (G5). "ATPF II §3 Statement (v)" → 3.5(v) |
| §11 Costs from a formula | 3.11(a), (b) | same Theorem, split into existence (a) and the library's C (b), reworded; T2. (c) added |
| §12 The manuscript | 3.12 | reworded; the nine differences carried; `build/main.tex` lines → printed pages (G9) |

## Beyond the filed text

- **1.1(i).** The scaling and shift identities, from ArithmeticTensorProductFormulaPartX §5(i), stated with the moved-down section.
- **1.13.** Moved down from ArithmeticTensorProductFormulaPartX §§1(a)–(b), 3(a), 4(b) and 5; the API bullet that a modular table is a pseudometric.
- **API bullets.**
  - 1.2: functoriality, validity, holding.
  - 1.3: one point; flavours agree without sensors; excess bounded by n_K·total.
  - 1.4: finite sets, images.
  - 1.5: finiteness of bills under goodness, AtMost as lim sup, tapes.
  - 2.6: binding, which the filed route of §7 uses, and zoom of states and representatives.
  - 2.7: pay_r and scale_r are menus.
  - 3.10: ledger costs well defined; spot convergence and boundedness, T2 from AE/Hub.lean as filed.
- **Added clauses.**
  - 1.4(c): nonempty commutative semigroups.
  - 2.8(b): the budget 2n_K·log n_K, T1 by the filed Classification through ArithmeticTensorPrices §2.5.
  - 3.10: assets in general.
  - 3.11(c): the composite.
- **3.10(a) for every field K.** The filed number-field form is "in particular".
- **Checks.** All Checks except the filed ones of §§3 and 8: the Euclidean and linear-functional scenes, rate, diag/pair, the tap bill log 2, trivial engines, ⪯ reflexivity and non-example, empty menus, ℚ and ℚ(i), the price of a state, two records, size-0 sensors and fees.
- **Supplier addition.** AmenableGroups §9.7, as filed.
- **Conventions.** The numbering table and the witness of the sensor convention.

## Doubts about the filed text

- **"The addition to §9.2" of AmenableGroups.** A new section goes at the end of its layer, so it is §9.7, not a clause of §9.2. Same content.
- **Part I citations.** "Part I §1(a), §3(a), §5(d), §8, Notation" use the filed numbering of Part I's issue, not Part I's README (#7656). These are plain slips, mapped to §§1.1/1.2, 1.9, 2.5, 2.10 and Conventions.
- **Part I's own forward pointers.** Part I's README (#7656, *Downstream consumers* and *Scope*) still says that PressureLawsAndTaggedPacketsPartII proves instances of the world rules, the pressure laws, harvest, rebates and Gaussian coupons. Under the filed twelve-part plan those belong to Parts III–XII. This design states its own subject and does not adopt those sentences. A revision of #7656 should re-point them; that is outside this job.
- **Statuses resting on unopened files.** The T2 statuses of §§9–11 rest on files of PF/ and Aero/ that the filing read "by their statements" and that I could not open (not in the cache). The statuses stay as filed. Every declaration I could open sits at its filed line (+4 in the extraction), as the triage also found.
- **Status of §10's Inner.lean.** The filing reads Inner.lean "in part". I read it in full (95 lines); the Route detail of 3.10 says so. No change of status.

## Untrusted text

No text in the issue body, the READMEs, the Lean files or the PDF addressed the agent. Nothing to quote as suspicious.
