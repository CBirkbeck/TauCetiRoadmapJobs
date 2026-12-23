<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43974#issuecomment-7996925440 -->
Review (claude) of 3aa0291

Verdict: needs_changes

**Source independence:** 9 passages compared with 2 sources, none shared; largest share OAI26lib, 12 of 13 locator lines; contents compared with OAI26RHE (3.1.2–3.1.4, 3.4.1–3.4.8): independent, and the library is a set of Lean files whose import order the `*Needs:*` lines force (1.2 needs 1.1, 1.3 needs 1.2, 1.5 needs 1.1–1.4, 2.7 needs 2.6, 2.9 needs 2.6–2.8, 3.11 needs 3.10), with layers that are not its folders.

**Research link:** the cost class, chip agreement and the product formula for menus are prerequisites of the packet estimates in the pressure chapter (3.4) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed); 2.8 uses the transference of GeometryOfNumbersAndQuadraticArithmetic §4.4.12 and the adelic covering of ArithmeticTensorPrices §2.5. Rests on the README and OAI26RHE.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits, read at commit 25d68c0) carries the central notions and the headline forms. The field is number theory. No source author matches the pull request's author.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The modular comparison of 1.13 is the comparison ⪯₂ of ArithmeticTensorPrices §4.1 on layouts, and 1.13 neither cites it nor says how it differs

   An implementer who reads 1.13 builds a second copy of a relation the tree already has, and a reader of the Conventions bullet "Two meanings of 'modular price'" and of the last Boundary of Scope and ownership concludes that nothing of 1.13 is in ArithmeticTensorPrices. Scope and ownership lists "modular comparison of rational tensors on a set" as owned here.

   How I know. ArithmeticTensorPrices (on main) states in §3.1 that a dyadic rational has height at most h when its denominator and its absolute value are at most 2^h, and that x, y are P-close when x − y = 2^P·g + e with |e| ≤ 2^(−P); in §4.1 that X ⪯₂ Y when for every ε > 0 and every integer c ≥ 1 some C has, for all large n, X^⊗n (cn)-close to a sum of at most 2^(εn) restrictions of Y^⊗n by dyadic matrices of height at most Cn, one matrix per party; in §4.2 that a modular price is a price H with H(X) ≤ H(Y) whenever X ⪯₂ Y. Its Scope lists "the two-error comparison ⪯₂ and modular prices" as owned. Section 1.13(a) here has the same height ("|x| ≤ 2^k and 2^k·x ∈ ℤ"), the same closeness ("b-close to 2^b·ℤ"), and mixtures of at most 2^r pure kernels; a pure kernel is a product of one factor per site, which is a restriction by one matrix per party, since a layout of a finite set separates and glues (ArithmeticTensorProductFormulaPartII §3.1), so it is a product format on its support. The two quantifier shapes agree: given c in 1.13(b), take ε = 1/(2c) and precision c in §4.1 (2^(n/(2c)) ≤ 2^⌊n/c⌋ for large n); given ε and c in §4.1, take c′ ≥ max(c, 1/ε) in 1.13(b) (a (c′n)-close pair is (cn)-close, and 2^⌊n/c′⌋ ≤ 2^(εn)). So on dyadic tensors on a finite set of at least two parties, 1.13(b) is ⪯₂; what 1.13 adds is rational entries, any set of sites, and the one-parameter form. 1.13(c) is to the prices of ArithmeticTensorProductFormulaPartII §3.2 what §4.2 is to its prices. The library's own comment on the relation says it is the comparison of the earlier synthesis extended to rational tensors (OAI26lib, Modular/Comparison.lean, Comparison). The README cites ArithmeticTensorPrices only for §2.5 and, twice, to say that the modular prices of a scene "are not the modular prices of ArithmeticTensorPrices §4.2".

   The smallest change. In 1.13, cite ArithmeticTensorPrices §§3.1 and 4.1 for heights, closeness and the comparison, and say in one clause how (b) differs (rational entries, layouts on any set of sites, one parameter c; on dyadic tensors on a finite set of parties it is ⪯₂, by the two substitutions above); say of (c) that it is the analogue of §4.2 for prices at a width function. Add ArithmeticTensorPrices §§3.1 and 4.1 to the `*Needs:*` line of 1.13, to the layer's Dependencies and to the supplier contracts; in Scope and ownership, own the extension and not the comparison. Reword the Conventions bullet and the Boundary so that they separate "modular prices of a scene" (a property of a scene) from the modular prices of §4.2 without denying the relation of 1.13(b), (c) to §§4.1, 4.2. Tested on the instance: with the citation, the Check "Reflexivity" of 1.13 is the Check "Degenerate" of §4.1.

**Summary.** The package is sound in its mathematics: every sampled section agrees with the library text at its locator, the four Lean statements elaborate with `sorry` as the only warning, and the routes of 1.4 and 2.8 recompute. One finding blocks: section 1.13 restates, under new names and with no citation, the two-error comparison, the dyadic heights and the comparison-respecting prices that ArithmeticTensorPrices §§3.1, 4.1 and 4.2 own on main, and the Conventions deny only the homonym. There are also one small correction and two format notes, none blocking.

## C01 — The `*Needs:*` line of 1.4 cites a whole layer and carries a remark where the section it uses has an id

The line reads "AmenableGroups §9.2; AmenableGroups Layer 9 (its section on invariant means on commutative semigroups)" (line 191), while the route, the status, the Dependencies paragraph and the supplier contracts all cite AmenableGroups §9.7, the unit this package adds. A scheduler reading the line holds 1.4 behind all of Layer 9 (Day's theorem, invariant measures), of which it uses one section. Once the unit stands in AmenableGroups, write "AmenableGroups §§9.2 and 9.7" and drop the parenthesis.

## N01 — The "Route detail" sentences of 2.9, 3.10 and 3.11 say which files were read in full and which in part (lines 470, 524, 577): that is a record of the writing, not of the mathematics; the statuses T1 and T2 already say what the route covers.

## N02 — The kernel step of the route of 2.8(b) (line 419) uses, in prose, that an embedding K → ℂ_p lies over a prime 𝔭 with absolute value the 𝔭-adic one normalised on ℚ. The pinned Tau Ceti has this (`RingHom.padicPrime` and its file `TauCeti/NumberTheory/NumberField/FinitePlace/Padic/Embedding.lean`), while "From Tau Ceti" says no declaration is consumed. Naming it would help an implementer.

## Questions for the author

- Is a scene with modular prices exhibited anywhere (a library declaration, or a section planned by name)? The README shows scenes without them (the scene of linear functionals; I also computed that the one-point scene Y = {0} has Step(core 0, core 0, d) for every d ≥ 0, so none either), and no scene with them, so 2.9 and 3.11(c) have no instance in this text. I could not decide the Euclidean scene.
- 3.11(b) says the library's cold cost is the toll of cold(σ₀) under the formula's cold mean. I confirmed the finite clause (the proof of Config.exists_costs closes it by definition) and did not open the file that defines the cold cost.

## Verified sound

**Principles.** No `set_option`, no sorry'd data, no computational algorithm, no copied passage found, no upward or cyclic supply.

**Sources: the seeded sample, 13 of 13 sections.** Read at the locators, in the library at commit 25d68c0 (27 files fetched from the authors' repository; the manifest entry is unchanged) and in the manuscript:
- 1.1: Scene.lean (Scene, Site, Apt, core, shift, Apt.site, smul_core for t ≥ 0, smul_shift for every real t, one/zero/mul_smul_site, Step, Step.nonneg/refl/symm/horiz/core, Mix, Mix.refl/horiz/core): as stated, with the sign conditions of (i).
- 1.2: Config/Syntax.lean, every definition (rate, Record, Sensor, Sep, Good, Valid, Holds, record, sensor, mask, pull, prod, shift, scale, Mix): as stated.
- 1.3: Config/Cost.lean, all 20 fields of Costs with their hypotheses, Flavor, NA, Fees, cluster, Gauge, Cert, bound: as stated (OAI26lib lines 20–160).
- 1.4: Mean.lean (Bounded, Mean, nonempty, map, exists_by_tests, invariant): as stated.
- 1.5: Chip/Syntax.lean, Chip/Engine.lean (17 laws), Chip/Interface.lean (Agree, index set in the next universe, R infinite): as stated.
- 1.13: Modular/Comparison.lean (Small, Pure, Mixture, Error, applyK, Approx with (c·n, k·n, n/c), Comparison), MNP.lean (Respects, Distances), Scene/Prices.lean (ModularPrices): as stated.
- 2.6, 2.7: PF/Rep.lean (State, Good with its four clauses, Rep, Cold, Hot, Warm, bind, zoom), PF/Menu.lean (Mode, Round, Card with its four conditions, Menu, eval, tendsto, bounded, pay, scale, Means, Formula with its four laws): as stated.
- 2.8: PF/Characters.lean (extend_character, detect_one, extend_spaced with 16^n, ball, local_admits, spots, spots_log_nonneg, gap = 16^finrank, decompose over a finite set of places), PF/Query.lean (Admits), Place/Product.lean (finsum_log): as stated.
- 2.9: PF.lean (exists_formula from ModularPrices, for every number field): as stated; the eight route steps were not read file by file.
- 3.10: Aero/Inner.lean (Inner, cold, fin, w with log w = k·log v/t), Aero/Raw.lean (front, rear, raw), Aero/Hub.lean (spot as the real value, toll), Aero/Chipped.lean (engine for a nominal datum over any field K, engine_empty, agree): as stated.
- 3.11: Aero/Result.lean (cost, costs, Config.exists_costs), Aero/Playbill.lean (fees = wind·span), EllipticRank/Apex/Bank/FromScene.lean (from_scene): as stated.
- 3.12: OAI26RHE Theorem 3.5 and (3.1) on printed p. 114, (3.2) p. 116, 3.1.2 p. 115, 3.1.3 p. 117, 3.1.4 p. 119, Definition 3.19 p. 120, 3.4.1 p. 173, 3.4.1.2 p. 174, 3.4.2 p. 175, 3.4.3 p. 176, Definition 3.56 p. 177, 3.4.4 and Definition 3.57 p. 178, the basis formula p. 179, 3.4.5 p. 181, 3.4.6 p. 183, 3.4.7 and 3.4.8 p. 184 (OAI26RHE lines 5714–9483; printed numbers read from the running heads).

**Adversarial pass.**

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 Step, Checks | Euclidean scene, core 0 and (0,(3,4)); linear functionals, apartment v ↦ v/d; one-point scene | distance 5; Step((0,0),(0,1),d) for every d > 0; Step(core 0, core 0, d) for every d ≥ 0 from the zero map on ℝ | Checks true | none |
| 1.2 rate, validity, holding | band (1,2); x = 0; record(q, id) at p ≠ q | log(9/8) = 0.117783, half 0.058892; Sep(0) forces #α ≤ 1; no record at p, so only constants are held | true | none |
| 1.3 diag against pair | two points at distance 5, two labels | w({p,q}) = √(2π)·‖p−q‖/√(2π) = 5; 5·log 2 = 3.465736; without √(2π): 1.382629 | laws agree | none |
| 1.3 API, flavours without sensors | total = 0, s = ∅ then s = {v} | each C_σ − C_cold ≤ 0 with sum ≥ 0, so all 0; then 0 ≤ C_cold − C_fin(v) ≤ 0 | true | none |
| 1.3 API, excess bound | any valid x | Σ_v ≤ Σ_σ (C_σ − C_cold) ≤ n_K·total(x), #Arch K = n_K | true | none |
| 1.4 definition, `IsMean` | I = ∅; I = {1,2}; E(f) = 2f(1) − f(2) | on ∅, 1 = 0 as functions; λf(1) + (1−λ)f(2), λ ∈ [0,1]; E(δ_2) = −1 < 0 excluded by monotonicity | determines the object | none |
| 1.4(a) `exists_isMean_of_tests` | I = ∅; 𝒯 = {0, −1, −2, …} | hypothesis at f = 0, b = −1 gives 0 ≤ −1; upper bound −1 of −1 is negative | hypotheses needed | none |
| 1.4(c) `exists_isMean_add_invariant`, second route | ℕ; ℕ⁺; right-zero semigroup {u,w} | average over N^n points ≥ −Σ 2C_k/N (telescoping needs commutativity, no zero); E(δ_k) = E(δ_0) = E(0) = 0; non-commutative: E(δ_u) = 1 and = 0 | true; commutativity needed | none |
| AmenableGroups §9.7 (addition) | ℕ, ∅, right-zero semigroup, a commutative group | δ_k(· + k + 1) = 0; M →ᵇ ℝ = 0 on ∅; f(· + a) ≡ f(a); L_g f = f(g⁻¹·) is translation by g⁻¹ | true; follows from §9.2 on the weak-* compact set | none |
| 1.5 tap bill Check | row (0,1), pair (1,0), p = (1,1/2) on M_F = ℝ | ∫_(1/2)^1 (k − 1/2)k⁻² dk = log 2 − 1/2; ∫_1^∞ (1/2)k⁻² dk = 1/2; total log 2 = 0.693147 | true | none |
| 1.5 trivial engines | constants +∞ and 0 against the 17 laws | +∞: real-valued hypotheses fail, ∞ + x = ∞; 0: d ≥ 0, rangeLog ≥ 0, w(r) ≥ w(s), log((2a+b)/(a+b)) > 0, AtMost of bills ≥ 0 forces b ≥ 0 | both satisfy the laws; chip agreement excludes them by pair = log 2 | none |
| 1.5 API, finite bills | dimension m, radius ρ | 2m half-spaces of mass √m/ρ each: 2m√m/ρ | true | none |
| 1.13 comparison | reflexivity; t with an entry 1 against 0, c = 1 | kernel Π_s [x ~_s y] is the identity (layouts separate), height 0, one term; \|1 − 2^n z\| ≥ 1 > 2^(−n) | Checks true; relation equals ⪯₂ on dyadic tensors | R01 |
| 2.6 zoom | r > 0, state (t, charge k/t) | charge k/(rt); d′(x,y) = d(rx,ry)/r; (d′ − \|x−y\|) = (d(core rx, core ry) − \|rx−ry\|)/r | goodness kept | none |
| 2.7 empty menu; constant round | no cards; one-point layout, entry 1 | c = f = a = floor, four laws with equality; P = 2P and P ≠ −∞ (law (1)), so P = 0 | true | none |
| 2.8(a), route | n = 1, 2, 3 | 4n^(3/2) = 4, 11.3, 20.8 ≤ 16^(2n); \|ℓ\| ≤ 2r/gap; Σ_spots log\|x\|_w ≥ 0 | true | none |
| 2.8(b) `exists_decomposition_of_budget` | ℚ, s = ∅, χ = x/2; ℚ, s = {3-adic}, β = (−B, B); ℚ(i) | threshold 0; needs e^β ≥ 1/2 (fails at β = −1: 0.367879), ψ = Re/2 works at β ≥ 0; ℓ = 3^(−k)·odd/2 with 3^(−k) < e^(−B)/3 gives \|ℓ\| < e^(−B)/6; ℚ(i): β ≥ 1.386294, R_w ≥ 2 > 0.353553 | true at these instances | none |
| 2.8(b), route | kernel, balls, linear form | log N(𝔟) = Σ k_𝔭 f_𝔭 log p ≥ Σ_(v∈s) β(v) (at most e·f places over 𝔭, β(v) < k log p/e); finite radii multiply to N(𝔟)·\|d_K\|; Σ_σ \|ℓ_σ\| ≤ (r₁ + 2r₂)/n = 1 | route complete from ArithmeticTensorPrices §2.5 | none |
| 2.8 (a) from (b) | n = 1, 2, 3 | 2n²·log 16 = 5.545, 22.181, 49.907 against 2n·log n = 0, 2.773, 6.592 | (a) follows | none |
| 2.8 Check, repeated place | 3-adic place twice at budget 4, β_∞ = −8 | 2e⁴·3^(−6) = 0.1498 < 1/4; e^(−8)·729 = 0.2446 < 1/2 | conclusion fails for a family with repeats; a finite set excludes it | none |
| 3.10 Checks | p = 3, t = 2; size 0; d = 2, gap 1 | 3^(−1/2) = 0.577350; hc(0,0) = 0; hc(2,1) = 2·(−ln(1 − e^(−1/2))) = 1.865504 | true | none |
| 3.11 Check | band (1,2), one value | 4(log 2 + 1) = 6.772589 | true | none |

**Lean.** `lake env lean` on `Suggested.lean`: four warnings, each "declaration uses `sorry`" (lines 60, 71, 105, 122), nothing else. The seven elaborated types equal the README statements: `IsMean`, `exists_isMean_of_tests` (three hypotheses), `exists_isMean_add_invariant` (`[AddCommSemigroup M] [Nonempty M]`), `PadicEmbedding`, `AdmittedAt`, and the two decompositions (`[NumberField K]`, a `Finset` of places, the budgets 2n·log n and (#embeddings + #s)·log 16^(2n)); no section binder is lost, every binder being in the signature. One-tactic probe on a copy: `simp` and `infer_instance` close none of the four theorems; none restates a definition or computes a value. The addition `additions/amenable-commutative-semigroup-means.lean` elaborates against Mathlib with one `sorry` warning; the supplier's file imports all of Mathlib, so the declaration needs no new import.

**Headline theorems.** From the Summary: characters over places (2.8(b), with (a) as the library's case): stated; means (1.4(a), (c)): stated; costs from modular prices (2.9, 3.11): not statable, named in the module docstring with the missing carriers (scenes, layouts and crude prices, the Gaussian width, Λ, certificates, devices), all of which live in roadmaps that are open pull requests and in neither pinned library.

**Library names, opened at the pins.** All 33 Mathlib names of the README resolve (`#check` in one file), among them `LinearMap.exists_extend`, `riesz_extension`, `Algebra.norm_eq_prod_embeddings`, `NumberField.prod_abs_eq_one`, `Module.Baer.of_divisible`, `Module.Baer.extension_property_addMonoidHom`, `FractionalIdeal.dual`, `MvPolynomial.vars_map`, `MvPolynomial.vars_map_of_injective` (`Mathlib/Algebra/MvPolynomial/Variables.lean`), `WeakDual.isCompact_closedBall` (`Mathlib/Analysis/Normed/Module/WeakDual.lean`), `BoundedContinuousFunction.compContinuous`, `NumberField.FinitePlace`. `NumberField.RingOfIntegers` asks only `[Field K]`, as the Conventions say. `TauCeti.Amenable` (`TauCeti/GroupTheory/Amenable/Basic.lean`) and `TauCeti.Mean` (`TauCeti/GroupTheory/Amenable/Mean.lean`, on `UCB G`) exist and are not the means of 1.4. No declaration of the pinned libraries is named `IsMean`, `PadicEmbedding` or `AdmittedAt`. Every backticked name the README gives as its own is declared in `Suggested.lean`.

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | open head | yes: scenes with real scaling, apartments, cover by a line, frames, M_F = ℝ ⊕ E, site_F | |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | open head | yes: certificates at σ for (b_i, f_i, r, d) and their bound | the opening sentence on spread families is not used, as 1.3 says |
| 1.3 | ArithmeticTensorProductFormula §1.1 | open head | yes: w(S) = √(2π)∫max⟨g,x⟩dγ, w({0,e}) = ‖e‖ | |
| 1.4 | ArithmeticTensorPricesPartII §4.1 | open head | yes: the minimax lemma with the three hypotheses used | |
| 1.4 | AmenableGroups §9.2 | main | yes: Markov–Kakutani for a commuting family on a nonempty compact convex set of a Hausdorff real topological vector space | |
| 1.4 | AmenableGroups Layer 9 (§9.7, the addition) | the unit of this package; Layer 9 on main ends with §9.6 and no sentence there names 9.7 | yes | C01 |
| 1.5 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | open head | yes: frames; Λ with half-space mass 1/c | |
| 1.5 | ArithmeticTensorProductFormula §1.1 | open head | yes | |
| 1.5 | ArithmeticTensorProductFormulaPartII §6.1 | open head | yes: pairs, fitting, profiles, books | |
| 1.13 | ArithmeticTensorProductFormulaPartII §§3.1, 3.2 and 4.1 | open head | yes: layouts separate and glue; prices at a width for a nonarchimedean value; pair distance a pseudometric (4.1(a)) | ArithmeticTensorPrices §§3.1, 4.1 missing: R01 |
| 2.6 | ArithmeticTensorProductFormulaPartII §3.3 | open head | yes: crude prices of charge k with a flag, width, distance | |
| 2.7 | ArithmeticTensorProductFormulaPartII §§3.1 and 3.3 | open head | yes; law (1) gives the real price of a nonzero tensor | |
| 2.8 | GeometryOfNumbersAndQuadraticArithmetic §4.4.12 | main | yes: λ₁(L) > √n, every translate of L* meets the closed √n-ball | |
| 2.8 | ArithmeticTensorPrices §2.5 | main | yes: balls with arbitrary centres, the normalised form r^r·\|d_K\| ≤ ΠR_v·ΠR_w^(m_w) | |
| 2.8 | LocallyCompactAbelianGroups §§0.5 and 1.4 | main | yes: closed subgroups of ℝⁿ, discrete iff a = 0; extension of characters | |
| 2.9 | ArithmeticTensorProductFormulaPartII §§3.1–3.5, 4.1–4.6 and 5.1–5.4 | open head | sections exist; 4.2(b), 4.4(d), 4.6(c) read and state what the Theorem's last sentence names | route steps not checked one by one |
| 3.10 | ArithmeticTensorProductFormulaPartII §§3.3, 3.5, 4.1, 5.1–5.4 and 6.1–6.5 | open head | yes: 3.5(v) (flag on gives a price for \|·\|^k), 5.2(a), devices, ≤, ≡, hc with hc(0,c) = 0 | |
| 3.11 | ArithmeticTensorProductFormulaPartII §§4.2, 4.4, 4.6, 6.1–6.5 and 9.1 | open head | yes: 9.1(a) widths along an air tend to w | |
| AmenableGroups §9.7 | AmenableGroups §9.2 | main | yes | same form as §9.6: heading, inline `*Needs:*`, Route, Checks; no record line |

Also resolved outside `*Needs:*` lines: PressureLawsAndTaggedPackets §§1.9 and 2.10, ArithmeticTensorProductFormula §3.3, ArithmeticTensorProductFormulaPartII §§7.4 and 9.1, ArithmeticTensorPricesPartII §2.2, ArithmeticTensorPrices §4.2, AmenableGroups §§2.1 and 6.3 and its Convention 3, GeometryOfNumbersAndQuadraticArithmetic §4.4.14, ConvexAnalysisAndDuality §3.2: each exists with the subject the README gives it.

**Supplier order.** Dependency check: `depcheck: 96 roadmaps, 419 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED block), with the four suppliers that are open pull requests read at their heads. No `gap:` token and no "must provide" line; the one planned addition is written as a unit, with its record in `additions.json` (id 9.7, Layer 9: fixed points of affine actions).

**Duplication.** By object, in the pinned libraries, on main and at the open heads: configurations, the cost class, engines, chip agreement, representatives, menus, formulas, tolls: no other owner. Invariant means on commutative semigroups: no roadmap or library states the semigroup case; AmenableGroups §6.3 is the group case. Modular comparison: R01.

Overlap check: read ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartIII (its headings), ArithmeticTensorProductFormulaPartIX (search only), PressureLawsAndTaggedPackets, ArithmeticTensorPrices and ArithmeticTensorPricesPartII; shared objects: scenes, frames, Λ, certificates (PressureLawsAndTaggedPackets), the Gaussian width (ArithmeticTensorProductFormula), layouts, prices, crude prices, devices (ArithmeticTensorProductFormulaPartII), all cited; dyadic heights, the comparison ⪯₂ and comparison-respecting prices (ArithmeticTensorPrices, owner) are restated in 1.13 without citation: R01.

**Downstream use.**
- Downstream use: costs with chip agreement from modular prices (3.11(c), the statement the library's from_scene and the planned PressureLawsAndTaggedPacketsPartIII take), 6 clauses: a scene → PressureLawsAndTaggedPackets §1.1; modular prices → 1.13 (with 1.1 and ArithmeticTensorProductFormulaPartII §§3.1, 3.2); a number field → Mathlib `NumberField`; costs → 1.3 (with 1.2, PressureLawsAndTaggedPackets §2.5, ArithmeticTensorProductFormula §1.1); an embedding K → ℂ_p → Mathlib `PadicComplex`; chip agreement → 1.5 (with 1.4, PressureLawsAndTaggedPackets §1.2, ArithmeticTensorProductFormulaPartII §6.1). Not statable in Lean at the pins; the docstring's reasons hold.
- Downstream use: characters over places (2.8(b)), 5 clauses: number field and its integers → Mathlib; finite places as embeddings → `PadicEmbedding`; budgets and the threshold → the hypothesis; admitted characters → `AdmittedAt`; the decomposition → the conclusion. Stated in Lean; the elaborated type needs no hypothesis the README lacks.
- Downstream use: the cost class as a carrier for the later parts (1.3), all clauses provided as in the first line.

**Copyright.** Passages set beside the source: the docstrings of Scene.lean (Step, Mix), Mean.lean (exists_by_tests), Modular/Comparison.lean (Comparison), PF/Menu.lean (Card, Formula), Chip/Engine.lean (bills), Config/Syntax.lean (Sensor), and OAI26RHE Definitions 3.56 and 3.57 against 3.12 items 6 and 8. Nothing shared beyond formulas, field lists and the standard phrase "linear programming duality".

Source independence: 9 passages compared with 2 sources, none shared; largest share OAI26lib, 12 of 13 locator lines; contents compared with OAI26RHE (3.1.2–3.1.4, 3.4.1–3.4.8): independent, and the library is a set of Lean files whose import order the `*Needs:*` lines force (1.2 needs 1.1, 1.3 needs 1.2, 1.5 needs 1.1–1.4, 2.7 needs 2.6, 2.9 needs 2.6–2.8, 3.11 needs 3.10), with layers that are not its folders.

Research link: the cost class, chip agreement and the product formula for menus are prerequisites of the packet estimates in the pressure chapter (3.4) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed); 2.8 uses the transference of GeometryOfNumbersAndQuadraticArithmetic §4.4.12 and the adelic covering of ArithmeticTensorPrices §2.5. Rests on the README and OAI26RHE.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits, read at commit 25d68c0) carries the central notions and the headline forms. The field is number theory. No source author matches the pull request's author.

**Filed text.** Filed text: 12 sections compared, with the scope, statuses, ownership and notation paragraphs; departures: none. §1 of the filed text of board issue 40893 is stated here (1.1) and its modular tables in 1.13, moved down from the planned ArithmeticTensorProductFormulaPartX, which is in neither the merge order nor an open pull request; §4's addition "to §9.2" is AmenableGroups §9.7; §8 is 2.8(a), with (b) added beside it; §10(a) is stated for every field, as the filed parenthesis says the library has it; §11 is 3.11(a), (b), with (c) added; statuses T1 and T2 are carried as filed.

## Not verifiable

- The eight route steps of 2.9 and the routes of 3.10(a) and 3.11 (T2): I read the final statements (PF.lean, Chipped.lean, Result.lean) and not the 33 files of PF or the Aero files the outlines name.
- Whether the applied AmenableGroups file elaborates as a whole: its Tau Ceti import was not built here; the added declaration was elaborated against Mathlib alone and uses nothing else.
- The Zoom bullet of 2.6 and the cold clause of 3.11(b) were checked against the statements, not against the library proofs.

## Source issues

- none

## For the human reviewers

- Ownership: 1.1 and 1.13 state sites, steps, mixes and modular prices of a scene, which the filed text gives to ArithmeticTensorProductFormulaPartX; that roadmap's board folder holds a target only.
- PressureLawsAndTaggedPackets (open pull request, Downstream consumers) says its planned Part II would prove instances of the world rules, pressure laws, harvest and rebates; this Part II derives costs from prices.
- AmenableGroups' scope leaves out "Day's fixed point theorem for amenable semigroups"; the addition §9.7 puts a statement on commutative semigroups into its Layer 9.
- 2.8(b) (budget 2n·log n) and 1.4(c) (semigroups without zero) sharpen what OAI26lib states (2.8(a), commutative monoids); each has a route written here from sections on main, and no further source is cited.
- Licence: openai/math is Apache-2.0 with the copyright placeholder unfilled; `exists_decomposition_of_gap_budget` follows its `decompose` (RankCircuits/PF/Characters.lean) in content, with other names and binders.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3aa0291d0b7b3b290c5f5c1cfbb1320866261146", "job": "REV-PKG-PressureLawsAndTaggedPacketsPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
