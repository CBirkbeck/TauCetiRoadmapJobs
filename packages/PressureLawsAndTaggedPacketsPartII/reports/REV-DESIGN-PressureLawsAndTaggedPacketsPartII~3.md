<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42518#issuecomment-7993837898 -->
Review (claude) of 034c948

Verdict: accepted

**Source independence:** 19 passages compared with 2 sources (the manuscript and 33 files of the formal library), none shared beyond formulas and the library's identifiers given as locators; largest share OAI26lib, 12 of the 13 locator lines; contents compared with OAI26RHE (its 3.1.2–3.1.4 and 3.4.1–3.4.8): independent, and the library is a set of Lean files with no table of contents, whose import order the dependency lines force.

**Research link:** the cost class, chip agreement and the product formula for menus are prerequisites of the packet estimates of the pressure chapter (§3.4) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed); 2.8 applies the transference bound cited from Regev's lectures by GeometryOfNumbersAndQuadraticArithmetic §4.4.12. Rests on the README and OAI26RHE.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics, and importance and fit are met for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits, read at commit 25d68c0) carries every headline target and central notion here. The field is number theory. No source author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the one finding of the second round (the set of used variables of a tape under pull-back) is repaired, and so are its small correction and its two format notes. I found no new finding, no small correction and no format note. Every sampled section again agrees with the formal library and the manuscript at the declarations and pages I opened, and the roadmap's own statement 2.8(b) was recomputed step by step. Three questions of ownership and licence are left to the human reviewers, as in the second round.

## The remarks of the second round

| Earlier remark | Repaired passage | State |
| --- | --- | --- |
| F01 (P2), "pulling back a tape keeps used(t)" is false for a map that is not surjective | 1.5, API, *Tapes*: "gives a tape whose used set is contained in used(t) (Mathlib `MvPolynomial.vars_map`), with equality when g is surjective, as for a bijection and for the projections of a product of nonempty sets … and a split keeps its row name in either case"; new Check *Pull-backs can lose variables*; the plan's API entry and test say the same | repaired. Recomputed: α = {1, 2}, β = {1}, g(1) = 1, z = 1_{2}·X_r gives used = {r} before and ∅ after, and ∅ ⊆ {r}. For surjective g the map c ↦ c∘g is injective, and `MvPolynomial.vars_map_of_injective` gives equality |
| C01, certificates taken from PressureLawsAndTaggedPackets §2.5 without setting aside the condition on the bands | 1.3, *Certificates*: "where the b_i are any bands … the condition b_i ≤ p·a_i of its opening sentence concerns spread families and is not asked here"; the supplier contract for §2.5 says the same | repaired. §2.5 at its open head opens with "b_i bands with b_i ≤ p·a_i" and defines "spread" in the next sentence; the library's Cert (OAI26lib Config/Cost.lean, Cert) has neither a prime nor that condition |
| N01, the citation of §1.2 for the finite mass of Λ off a ball | 1.5, API, *Bills*: "the points at distance more than ρ > 0 from 0 lie in the 2m half-spaces {±⟨e_j, ·⟩ > ρ/√m}, of total mass 2m·√m/ρ" | repaired. If every abs(k_j) ≤ ρ/√m then ‖k‖² ≤ ρ², so the inclusion holds; each half-space has mass √m/ρ by §1.2 |
| N02, "the filed text of this roadmap" in the Numbering paragraph | "The other parts of the family cite the sections of this roadmap by the numbers §1–§12. Here the minor id is that number"; column head "Family" | repaired. The README no longer mentions a filed text |

The pattern of F01 (an invariance claimed along a map of labels that need not be a bijection) was looked for in the rest of the design. The other statements along maps of labels are: validity under pull_e for a bijection e and under prod (1.2, API), the laws pull of 1.3 and 1.5 (bijections), and the law prod of 1.5, whose disjointness hypothesis is on the tapes before pull-back, as in the library (OAI26lib Chip/Engine.lean, Engine.prod). None claims more than holds. The pattern of C01 (a standing hypothesis of a supplier's paragraph carried silently) was looked for in the other supplier citations: the Gaussian width, Λ, crude prices, pairs and books are taken with the hypotheses their sections state.

## Verified sound

- **Principles.** No route-specific shortcut, no roadmap planned again, no upward or cyclic supply, no copied passage, no algorithm. A design has no Lean file. Elaboration: not available (this lane does not elaborate; there is nothing to elaborate at the design stage).
- **Sources, the seeded sample (13 of 13).** Read again in the library (openai/math at commit 25d68c0), declaration by declaration:
  - 1.1: Scene.lean (Site, core, shift, Apt.site, the eight laws of (i), Step, Step.nonneg, refl, symm, horiz, core, Mix, refl, horiz, core).
  - 1.2: Config/Syntax.lean (Band.rate, Record, Sensor, plus, minus, Config with its monoid, Sep, Good, Valid, Holds, record, sensor, mask, pull, prod, shift, scale, Mix with its four rules).
  - 1.3: Config/Cost.lean (Flavor, NA, Fees, total, cluster, Gauge, Cert, bound, rangeLog, and the twenty fields of Costs, each with its hypotheses).
  - 1.4: Mean.lean (Bounded, Mean with monotonicity between bounded functions only, nonempty, map, exists_by_tests, invariant for a commutative monoid).
  - 1.5: Chip/Book.lean, Chip/Syntax.lean, Chip/Engine.lean, Chip/Interface.lean (the sixteen laws of Engine, the six rules of Free, tapBill, splitBill, TapGood, SplitGood with its three siting cases, AtMost, Has, HasBook, Mix, minus, plus, sensorSplit, reading, signalPull as `MvPolynomial.map`, Agree with an index type one universe up and an infinite R).
  - 1.13: Modular/Comparison.lean (Small, Pure, Mixture, Error, applyK, Approx, Comparison at (c·n, k·n, n/c)), MNP.lean (Respects, Distances), Scene/Prices.lean (ModularPrices).
  - 2.6: PF/Rep.lean (State, Good with its four conditions, Rep, Cold, Hot, Warm, bind, zoom with charge k/c and distance c⁻¹·d(c·x, c·y)), PF/Menu.lean (Mode, Mode.zoom).
  - 2.7: PF/Menu.lean (Round, cost, Card with its four conditions, Menu, play, eval, tendsto, bounded, pay, scale, Means, Formula with its four laws).
  - 2.8: PF/Characters.lean (extend_character, detect_one, extend_spaced with the hypothesis ‖f a‖ < 16^n ⟹ f a = 0 and χ a = 0, ball, localMap, local_admits, spots, spots_log_nonneg, gap, decompose), PF/Query.lean (Admits: ‖χ z‖ ≤ e^β·v(z)), which the second round could not open.
  - 2.9: PF.lean (exists_formula). Of the outline: PF/Query.lean (Market, Session, Good, q), PF/Compare.lean (raw_upper, Q_upper, raw_product with the term k·log gap(K), Q_product), PF/Chart.lean (Chart), PF/Ray.lean (ray_menu for a factor in (0, 1] at a cold representative), PF/Germ.lean (germ as an infimum over dilations, germ_diff, germ_scale, germ_warm), PF/Separate.lean (the invariant mean on bags, the additive H, the two uses of exists_by_tests) agree with steps 1, 3, 4, 7 and 8.
  - 3.10: Aero/Inner.lean (Inner, cold, fin with k = 1, log_w), Aero/Raw.lean (front, rear, the raw ledger), Aero/Hub.lean (spot, spot_nonneg, stable_spot, toll), Aero/Gratis.lean (Nominal: k = 1 and the absolute value the norm), Aero/Chipped.lean (engine for any field K, engine_empty for valid c, agree).
  - 3.11: Aero/Result.lean (cost, costs field by field, Config.exists_costs), Aero/Cloud.lean (the ultrafilter on pairs (r, n), the warm cost), Aero/Strict.lean (swelling keeps the plus end), Aero/Case.lean (Mesh), Aero/Playbill.lean (the fee as a product), Aero/Return.lean (the standard mesh and its ratio), EllipticRank/Apex/Bank/FromScene.lean (from_scene).
  - 3.12, in the manuscript: Theorem 3.5 and (3.1) on p. 114; 3.1.2 p. 115; (3.2) p. 116; 3.1.3 p. 117; 3.1.4 p. 119; Definition 3.19 p. 120; 3.4.1 p. 173; 3.4.1.2 p. 174; 3.4.2 p. 175; 3.4.3 p. 176; Definition 3.56 p. 177, with the linear programming duality of item 6 (OAI26RHE line 9109); 3.4.4 and Definition 3.57 p. 178; the basis formula p. 179, its greedy argument on p. 181; 3.4.5 p. 181; 3.4.6 p. 183; 3.4.7 and 3.4.8 p. 184. The printed page numbers equal the page positions.
- **Supplier citations, resolved now.** The open heads of PressureLawsAndTaggedPackets, ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII and ArithmeticTensorProductFormulaPartII are the ones the second round read. Opened again: PressureLawsAndTaggedPackets §1.2 (Λ({⟨x, ·⟩ > c}) = 1/c for a unit vector) and §2.5 (certificates, the bound θ + Σ(E_(a_i) g_i + E_(b_i) h_i)); ArithmeticTensorProductFormula §1.1 (w with the factor √(2π), w(∅) = 0); ArithmeticTensorProductFormulaPartII §3.3 (crude prices of charge k with a flag; "the scalar 1 on the one-point layout has value 0, by law (2)", which the Check of 2.7 uses) and the headings of §§3.1–3.5, 4.1–4.6, 5.1–5.4, 6.1–6.5, 7.4, 9.1; ArithmeticTensorPricesPartII §4.1 (the three hypotheses restated in 1.4) and §2.2. On main: AmenableGroups §§6.3 and 9.2 (index type arbitrary, maps need not be invertible), Layer 9 ending at §9.6; LocallyCompactAbelianGroups §§0.5 and 1.4; GeometryOfNumbersAndQuadraticArithmetic 4.4.12 and 4.4.14; ArithmeticTensorPrices §2.5 (the normalised form r^r·abs(d_K) ≤ Π R_v·Π R_w^(m_w)) and §4.2; ConvexAnalysisAndDuality §3.2.
- **The planned addition.** AmenableGroups is on main; its Layer 9, "fixed points of affine actions", ends at §9.6, and its README names no 9.7 and states no theorem on semigroups (its Scope leaves Day's theorem for amenable semigroups out). The statement is general (every nonempty commutative semigroup), belongs to that layer (an application of §9.2 on the weak-* compact convex set of means), and no roadmap on main or open roadmap pull request, Mathlib or Tau Ceti states it (searched by object; the Tau Ceti files under GroupTheory/Amenable concern topological groups). The plan declares it, 1.4(b) names it as a prerequisite, and the README lists it under AmenableGroups as the section the package adds.
- **Library names at the pin.** `MvPolynomial.vars_map` and `MvPolynomial.vars_map_of_injective` (Algebra/MvPolynomial/Variables.lean), `LinearMap.exists_extend` (LinearAlgebra/Basis/VectorSpace.lean), `riesz_extension` (Analysis/Convex/Cone/Extension.lean), `WeakDual.isCompact_closedBall` (Analysis/Normed/Module/WeakDual.lean), `Module.Baer.of_divisible` (Algebra/Category/Grp/Injective.lean), `Module.Baer.extension_property_addMonoidHom` (Algebra/Module/Injective.lean), `NumberField.prod_abs_eq_one` (NumberTheory/NumberField/ProductFormula.lean), `Algebra.norm_eq_prod_embeddings` (RingTheory/Norm/Transitivity.lean), `FractionalIdeal.dual` (RingTheory/DedekindDomain/Different.lean), `PadicComplex` (NumberTheory/Padics/Complex.lean), `Filter.limUnder` (Topology/Defs/Filter.lean), `UnitAddCircle` (Topology/Instances/AddCircle/Real.lean), `NumberField.RingOfIntegers` (NumberTheory/NumberField/Basic.lean), `finprod` (Algebra/BigOperators/Finprod.lean).
- **Duplication.** No roadmap on main or open roadmap pull request states chip agreement or modular tables (searched by object); the objects shared with suppliers are cited, not restated.
- Overlap check: read ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormula, PressureLawsAndTaggedPackets, ArithmeticTensorPricesPartII, ArithmeticTensorPrices and AmenableGroups (ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartVIII and PortfolioTheory by their scope: nothing shared); scenes, frames, Λ and certificates: PressureLawsAndTaggedPackets; the Gaussian width: ArithmeticTensorProductFormula; layouts, crude prices, pairs, books and devices: ArithmeticTensorProductFormulaPartII; the minimax lemma on bounded functions: ArithmeticTensorPricesPartII §4.1; invariant functionals on bounded functions of a commutative semigroup: AmenableGroups (the planned section), with the means on all functions of 1.4 owned here; nothing owned twice among the roadmaps on main and the open roadmap pull requests.
- **Completeness.** Every section has a `*Needs:*` line, a status and locators; every theorem has its hypotheses; the layers are forced by the dependency lines (2.9 needs 1.4, 1.13 and 2.6–2.8; 3.11 needs 2.9 and 3.10). Every Check I recomputed is true and separates the object from a wrong variant (the table below).
- Downstream use: costs with chip agreement from modular prices (3.11(c), what the later parts and the library's assembly take), 5 clauses: scene → PressureLawsAndTaggedPackets §1.1; modular prices → 1.13, on ArithmeticTensorProductFormulaPartII §§3.1, 3.2; number field K and a ring map v : K → ℂ_p → Mathlib `NumberField`, `PadicComplex`; costs → 1.3; chip agreement → 1.5 (engines 1.5, means 1.4, valid configurations 1.2).
- Downstream use: characters over places (2.8, the first headline), 5 clauses: O_K, ℂ, ℂ_p, ℝ/ℤ → Mathlib; places and spots → Conventions and 2.8; admitted at β → 2.8; the budget → 2.8(a), (b); the sum formula → 2.8.
- Downstream use: the cost class (1.3, what Parts III and IV are to take), 6 clauses: scene and sites → PressureLawsAndTaggedPackets §1.1 and 1.1; configurations, validity, holding → 1.2; flavours and fees → 1.3; Gaussian width → ArithmeticTensorProductFormula §1.1; Step and Mix → 1.1; certificates → PressureLawsAndTaggedPackets §2.5, read for any bands.
- The Summary opens with the three end goals and the chain to them, as the filed text gives them.
- Filed text: 12 sections compared; departures: none. As recorded in the earlier rounds: the filed citations of ArithmeticTensorProductFormulaPartX (the filed text, §§1 and 9, board issue 40893) name a roadmap that cannot be a supplier, and its definitions are stated here as 1.1 and 1.13 with a sentence saying whose subject they are; the filed statement of §8 is kept as 2.8(a), and its Classification is the route of the added 2.8(b); the filed §10(a) for a number field is kept as the case of (a) stated for any field, as the filed text itself records for the library; the filed Theorem of §11 is 3.11(a) and (b), with (c) added; the statuses are as filed, and 1.4(b) gains a second route that does not need the addition. The repair of this round touched §§3 and 5 by a clarifying clause and by an API bullet that is not filed.

### Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.5 API, used under pull-back (repaired) | α = {1, 2}, β = {1}, g(1) = 1, z = 1_{2}·X_r; a split (r, 1_{2}·X_s, ·) | {r} ↦ ∅; {r, s} ↦ {r}; both contained | holds | none |
| 1.5 API, equality for surjective g | pr₁ : α × β → α with β = {1} and with β = ∅ | surjective, so c ↦ c∘pr₁ injective; for β = ∅ the product is empty, and the laws take nonempty label sets | holds as worded | none |
| 1.5 API, half-space masses | m = 1, ρ = 1; m = 2, ρ = 1 | 2 = 2·1·1; four half-planes of mass √2, total 5.656854 = 2·2·√2 | holds | none |
| 1.5 Check, tap bill | row (0, 1), other (1, 0), p = (1, 1/2), density 1/k² | ∫_(1/2)^1 (k − 1/2)/k² dk = log 2 − 1/2; ∫_1^∞ dk/(2k²) = 1/2; total 0.693147 | as stated | none |
| 1.5 Check, constant engines | E ≡ 0 and E ≡ +∞ against the sixteen laws | 0: d ≥ 0, rangeLog ≥ 0, w monotone, log((2a + b)/(a + b)) > 0, AtMost of bills ≥ 0 gives b ≥ 0; ∞: the laws with real hypotheses are vacuous, ∞ + x = ∞ | both are engines; agreement excludes them (pair gives log 2) | none |
| 1.3 certificates for any bands | band (1, 3) at p = 2 | 3 ≤ 2·1 fails, and the library's Cert has no p; with g_i = h_i = 0 the bound is θ | certificate defined | none |
| 1.3 diag against pair | two points at distance 5, two labels | 5·log 2 = 3.465736 from both; without √(2π), 1.382629 | consistent | none |
| 1.3 API, excess bounded by fees | valid x, finite s | 0 ≤ Σ_s (C_cold − C_fin) ≤ Σ_σ (C_σ − C_cold) ≤ n_K·total(x), Arch K having n_K members | holds | none |
| 1.1 Step, two scenes | Euclidean: core 0 and (0, (3, 4)); linear functionals: a(v) = v/d | √(9 + 16) = 5; Step((0, 0), (0, 1), d) for every d > 0 | as stated | none |
| 1.2 rate; validity of 0 | band (1, 2); #α = 0, 1, 2 | log(9/8) = 0.117783; Sep(0) holds, holds, fails | as stated | none |
| 1.4(a) | I = ∅; the constants {0, −1, −2, …} | f = 0 has the upper bound −1 < 0 on ∅, so the hypothesis fails; −1 has the upper bound −1 | hypothesis needed, as stated | none |
| 1.4(c), second route | n summands, a box of N^n points | average ≥ −Σ 2C_k/N → 0, so b ≥ 0; a point of M and commutativity used, no neutral element | holds | none |
| 1.13 reflexivity and non-example | kernel Π_s [x ~_s y]; an entry 1 against u = 0 at c = 1 | entries 0 or 1, one pure term, error 0; abs(1 − 2^n·z) ≥ 1 > 2^(−n) for n ≥ 1 | as stated | none |
| 2.6 zoom; no representatives | r > 0; Step(x, y, 1) and Step(x, y, 2) | charge k/(rt), distance d(rx, ry)/r → ρ; a proper filter has one limit | as stated | none |
| 2.7 empty menu; constant round | floor φ; entry 1 on one point | c = f = a = φ, the four laws 0 ≤ 0; price 0 by law (2) of the supplier's §3.3 | as stated | none |
| 2.8(a), step 3 | n_K = 1, 2 | abs(ℓ) ≤ 2r/gap with r ≤ 2n; 4·n^(3/2) = 4, 11.31 against 256, 65536 | ‖u(y)‖ ≤ ‖y‖ | none |
| 2.8(b), the kernel | a place v over 𝔭 with β(v) < 0; with β(v) > 0 | k_𝔭 > e·β(v)/log p in both cases, so β(v) < k·log p/e; at most e·f places over 𝔭, sum ≤ f·k·log p | log N(𝔟) ≥ Σ_s β(v) | none |
| 2.8(b), the balls | R_w = e^(β*(w))/n | Π R_w^(m_w) = e^(Σ m_w β*)/n^n; the hypothesis becomes log N(𝔟) + Σ m_w β* ≥ 2n·log n | holds under the budget | none |
| 2.8(b), the linear form | a real σ; a complex pair | real: e^(−β)c·e^β σ(x) = c_σ σ(x); pair: Re(2·conj(c_σ σ(x))) = c_σ σ(x) + its conjugate; abs(ℓ_σ) ≤ 1/n and 2/n, sum (r₁ + 2r₂)/n = 1 | u∘F = Tr(c·), ‖u(y)‖ ≤ ‖y‖ | none |
| 2.8, (a) from (b), headline | n = 1, 2, 3 | 2n·log n = 0, 2.772589, 6.591674; (a) asks at least 5.545177, 22.180710, 49.906597 | (a) is a case | none |
| 2.8 Checks | ℚ with χ = x/2; ℚ(i) | 1/2 > e^(−1) = 0.367879; log 256 = 5.545177; β ≥ 1.386294, R_w ≥ 2 > 0.353553 | as stated | none |
| 2.9, headline | the scene of linear functionals | no representative, no mean on Cold(S), no formula; no modular prices | hypothesis needed | none |
| 3.10 definitions | fin(v), p = 3, t = 2; D = 2, c = 1; size 0 | 3^(−1/2) = 0.577350; 2·(−log(1 − e^(−1/2))) = 1.865504; hc(0, 0) = 0 | as stated | none |
| 3.10, "exactly the data fin(v)" | an inner datum with k = 1 and the norm | cold has k = 0, so the mode is finite, L = ℂ_p, and the datum is fin(σ) | holds | none |
| 3.11 fee; 3.11(c), headline | band (1, 2), one value; S with modular prices | 4·(log 2 + 0 + 1) = 6.772589 ≥ 1; 2.9 gives F, (a) at F gives the costs | as stated | none |
| 3.12(8) | the factor of ν_t | the projected density is e^(−abs(r))/2; (2/t)·Σ_n (n/(2t))·e^(−n·abs(r)/t) has the prefactor 1/t², which the manuscript's next display shows | 2/t | none |

### Dependency check and section check

```
candidate: PressureLawsAndTaggedPacketsPartII is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 93 roadmaps, 393 edges, 0 problem(s)
```

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 0 finding(s) against 254ae9bacb7d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD and no CYCLE line. The one citation found nowhere, AmenableGroups §9.7, is the planned addition. No open pull request changes this roadmap or drops an id it cites.

Source independence: 19 passages compared with 2 sources (the manuscript and 33 files of the formal library), none shared beyond formulas and the library's identifiers given as locators; largest share OAI26lib, 12 of the 13 locator lines; contents compared with OAI26RHE (its 3.1.2–3.1.4 and 3.4.1–3.4.8): independent, and the library is a set of Lean files with no table of contents, whose import order the dependency lines force.

Research link: the cost class, chip agreement and the product formula for menus are prerequisites of the packet estimates of the pressure chapter (§3.4) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed); 2.8 applies the transference bound cited from Regev's lectures by GeometryOfNumbersAndQuadraticArithmetic §4.4.12. Rests on the README and OAI26RHE.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics, and importance and fit are met for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits, read at commit 25d68c0) carries every headline target and central notion here. The field is number theory. No source author matches the pull request's author.

## Not verifiable

- Of the files named in the outline routes of 2.9, 3.10 and 3.11, these were not opened: in PF, Rules, Digits, Kernel, Goods, Stock, Rate, Value, Penalty, Stable, Prices, Cold, Pattern, Calibration, Game, Reservoir, Listings, Books, Cool, Relocate, Fit and Dilation; in Aero, Sector, Notes, Scope, Quote, Board, Rent, Wire, Contact, Moving, Decode, Lift, Truss, Peak, Plain, Sky, Rig, Latch and Ground. The statements, their final declarations and the steps listed under the sample above were checked; the remaining steps of the outlines were not.
- The design of ArithmeticTensorProductFormulaPartX that the second round read is not among the texts I could open this round, so the first question for the human reviewers is carried as that round recorded it.
- PressureLawsAndTaggedPacketsPartIII to PartXII and ActivationOfProjectedProducts are nowhere I can read; the consumers are stated as planned.
- In the text extraction of the manuscript the fraction of Definition 3.57 is flattened (OAI26RHE line 9173); the factor 2/t is confirmed by the display that follows it (the last row of the table).
- Automatic checks set aside as false positives: the citation "AmenableGroups §9.7" reported as found nowhere is the planned addition.

## Source issues

- none

## For the human reviewers

- Ownership: the second round found that a design of ArithmeticTensorProductFormulaPartX on the board and this design (1.1, 1.13) each state sites, steps, mixes, modular comparison, modular tables and modular prices of a scene, each naming the other as the one that cites.
- PressureLawsAndTaggedPackets (open pull request, Downstream consumers and Scope) says the planned Part II would prove instances of the world rules, pressure laws, harvest, rebates and Gaussian coupons; this design assigns those to later parts.
- Licence: the definitions restate Lean declarations of openai/math (Apache-2.0, the copyright placeholder unfilled, files without a copyright line); a later `Suggested.lean` would follow those declarations closely.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "034c9485958dd83811dc1576320a907998bac06d", "job": "REV-DESIGN-PressureLawsAndTaggedPacketsPartII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
