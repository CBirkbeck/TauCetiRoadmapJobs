<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43974#issuecomment-8004275664 -->
Red team round 1 pass b (claude) of 3dab7fe

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: mathematics (number theory, functional analysis). The class, the definitions and 1.4(a), (b), 2.8(a), 2.9, 3.10, 3.11 are carried by the OpenAI formal library (read at its repository; unrefereed), which maintainers' decision 1 covers. The lead headline 2.8(b) (budget 2n log n) is in neither development nor any refereed source the README names: it is derived here from ArithmeticTensorPrices §2.5. 1.4(c) is the classical semigroup case, cited to no refereed source. Authors of the sources (OpenAI) do not match the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 2 sources (docstrings and definitions of 10 library files; Theorem 3.5, Definitions 3.56 and 3.57 and the basis-formula paragraph of the manuscript), none shared beyond single forced clauses; largest share OAI26lib, 12 of 13 Locators lines; contents compared with OAI26lib: it has no table of contents; the sections correspond one to one to its files or folders (1.1 ↔ Scene, 1.2 and 1.3 ↔ Config, 1.4 ↔ Mean, 1.5 ↔ Chip, 2.6–2.9 ↔ PF, 3.10 and 3.11 ↔ Aero), in the order the `*Needs:*` lines force (1.2 needs 1.1, 1.3 needs 1.2, 1.5 needs 1.1–1.4, 2.7 needs 1.4 and 2.6, 2.9 needs 2.6–2.8, 3.10 needs 1.5 and 2.6, 3.11 needs 2.9 and 3.10); its folder listing was not read; contents compared with OAI26RHE §§3.4.1–3.4.8: independent.

**Research link:** The README's Summary places the roadmap under the OpenAI (2026) preprint on the Riemann hypothesis for elliptic L-functions and its formal library. 2.8 rests on transference between a lattice and its dual and on covering by adelic balls, and 1.4 on the Markov–Kakutani theorem (Markov 1936, Kakutani 1938), as the supplier READMEs give them.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: clause 2.8(b), a headline, is stated in neither formal development nor a refereed source; decision 1 covers the rest. No finding (P1 or P2) survived verification: accepted with three small corrections and two format notes, none blocking. Every statement written in this README beyond the library's (2.8(b), 1.4(c), the API bullets, the comparison of 1.13 with ⪯₂, all Checks) was recomputed; the library's definitions and headline statements were read against 18 of its files; every supplier section on a `*Needs:*` line was opened.

## Findings

None.

## C01 — The first roadmap of the family describes a different "Part II", and this README does not say so

A reader who comes from PressureLawsAndTaggedPackets is told, in three places of its head (its Downstream consumers, first bullet, and its Scope and ownership, twice), that "the planned PressureLawsAndTaggedPacketsPartII" proves the instances of the world rules and the tag rule, the pressure laws, harvest, rebates and Gaussian coupons. This roadmap states none of those: it states the cost class and the product formula, and its own Downstream consumers give the pressure laws, kits and desks to PressureLawsAndTaggedPacketsPartIV. PressureLawsAndTaggedPacketsPartXI already records the mismatch in its own text (the paragraph that begins "The classes of PressureLawsAndTaggedPackets are hypotheses here", which says the first roadmap "groups the same instances under other names"). The smallest change here is one sentence, in the Conventions or under Boundaries: that the first roadmap's Downstream consumers use an earlier grouping, in which "Part II" names the instances that the family's twelve-part numbering gives to Parts III and IV, and that this roadmap is Part II of the twelve-part numbering.

## C02 — Three supplier sections are named in the text but stand on no `*Needs:*` line and in no supplier contract

3.12 item 5 names ArithmeticTensorProductFormulaPartII §7.4 and item 8 its §1.1 (both exist and say what is attributed to them: §7.4 is the one-row formula, and §1.1 defines ν_t from ρ_t with the factor 2/t); the route of 2.9, step 2, names ConvexAnalysisAndDuality §3.2 (on main, "Existence of subgradients and the max formula"). None of the three is on the `*Needs:*` line of its section, in the layer's Dependencies paragraph or under `## Exact supplier contracts`, so the merge order does not see the edge to ConvexAnalysisAndDuality, and a reader of the contracts cannot tell that §§1.1 and 7.4 are consulted. All three are comparisons, not inputs. The README already has the form for this (ArithmeticTensorPrices §4.2, "named in 1.13(c) … not used"; GeometryOfNumbersAndQuadraticArithmetic §4.4.14, "named in 2.8 in the comparison"): a contract line of that kind for each would do.

## C03 — 1.4 confines the route through AmenableGroups §9.7 to (b), although it proves (c) as stated

The route labels are "(b), first route" and "(b) and (c), second route", the status line reads "(c) T1 by the second route", and the sentence after the `*Needs:*` line says the first route "of (b)" is the one that needs §§9.2 and 9.7. But §9.7 (the unit this package adds) is stated for every nonempty commutative semigroup, and the first route uses nothing else of M: apply §9.7 to M with the discrete topology and extend linearly by `LinearMap.exists_extend`. So an implementer is told that (c), which is the clause stated in `Suggested.lean`, has only the telescoping route, when the supplier section written for it gives it in two lines. Would read correctly as "(b) and (c), first route", with the status "(b) and (c) T1 given AmenableGroups §9.7 by the first route, and T1 by the second".

## N01 — The `*Needs:*` line of 1.4 names the added section by its layer and in words

Everywhere else (route, status, Dependencies, contracts) it is AmenableGroups §9.7. The earlier repair kept the layer form because the supplier on main ends Layer 9 at §9.6 until the unit is applied; that reason holds now and ends at the port, where the line becomes `AmenableGroups §§9.2 and 9.7`. Recorded so that it is not lost; nothing to do before then.

## N02 — The Check *A constant round* of 2.7 omits the condition that makes its card a card

A card must have its play bounded above along every representative; for rounds of the constant 1 the play is sc(t_i), so the scores must be bounded above for large t. Add "with scores bounded above".

## The adversarial pass: declarations and targets, with the values computed

| statement | instances tried | values on each side | result |
| --- | --- | --- | --- |
| `IsMean` (1.4) | I = ∅; I = {1, 2} | ∅: the functions 0 and 1 coincide, so E 1 = 1 fails for linear E: no mean. {1, 2}: E = λ·ev₁ + (1 − λ)·ev₂ passes iff λ ∈ [0, 1]; λ = 2 fails monotonicity at (0, 1) ≥ 0, value −1 | determines the object; `Bornology.IsBounded (Set.range f)` ⇔ ∃ C, \|f\| ≤ C, also on ∅ |
| `exists_isMean_of_tests`, 1.4(a) | I = ∅, T = {0}; T = {0, −1, −2, …}; T = ℕ·(1, −1) on {1, 2} | ∅: `hub` at f = 0, b = −1 has a vacuous premise and asks 0 ≤ −1: hypothesis false, statement vacuous-true, consistent with no mean. Constants: −1 has upper bound −1 < 0: excluded. ℕ·(1, −1): upper bounds ≥ n ≥ 0; ev₁ gives n ≥ 0 | true; general case by the cone argument (integer, rational, then real combinations of bounded members have sup ≥ 0) |
| `exists_isMean_add_invariant`, 1.4(c) | M = ℕ; positive integers; right-zero semigroup {u, w} (not commutative) | ℕ: δ₀(· + 1) = 0 so E δ₀ = 0, δ_k(· + k) = δ₀ so E δ_k = 0; point mass at 0 gives 1 ≠ 0, not invariant. Telescoping: average of Σ_k (g_k(· + a_k) − g_k) over N^n points ≥ −Σ 2C_k/N, uses commutativity and a point only. {u, w}: f(· + a) ≡ f(a) forces f(u) = f(w): fails, so commutativity is needed and is assumed | true |
| 1.4(b) | commutative monoid | case of (c) | true |
| `PadicEmbedding` | K = ℚ; K = ℚ(i), p = 3 (inert), p = 5 (split) | ℚ: one per prime. ℚ(i), 3: two embeddings, one prime ideal, same absolute value on K, two elements of the type (finer than `NumberField.FinitePlace`, as the README says) | as intended |
| `AdmittedAt` (2.8) | ψ = 0; ψ(z) = Re z/2 on ℂ, β = 0 and β = −1 | 0: passes every β. Re z/2: ‖ψ(z)‖ ≤ \|z\|/2 ≤ \|z\|; at β = −1, z = 1: 1/2 > e⁻¹ ≈ 0.3679 fails | as intended |
| `exists_decomposition_of_budget`, 2.8(b) | K = ℚ, s = ∅, χ = x/2; K = ℚ, s = {3}, β₃ = 8, β_∞ = −8; K = ℚ(i), s = ∅; K = ℚ(i), s = the two embeddings over 3, budget B each; general K | threshold 2·1·log 1 = 0. ℚ, {3}: ker G = 3⁸ℤ (3⁷ = 2187 < e⁸ ≈ 2981 < 3⁸), ℓ ∈ 1/2 + 3⁻⁸ℤ with \|ℓ\| ≤ 3⁻⁸/2 ≈ 7.6·10⁻⁵ ≤ e⁻⁸ ≈ 3.35·10⁻⁴: exists. ℚ(i): 2β ≥ 4 log 2, R = e^β/2 ≥ 2 > √2/4. Inert pair: 𝔟 = (3)^k, k > B/log 3, log N(𝔟) = 2k·log 3 > 2B = Σ_(v∈s) β(v): the count "at most e·f embeddings over 𝔭" is what makes the double budget honest. General: \|ℓ_σ\| ≤ 1/n (real), 2/n at one of a complex pair, sum (r₁ + 2r₂)/n = 1; covering needs log N(𝔟) + Σ m_w β*(w) ≥ 2n log n; a direct transference estimate (AM–GM on 𝔟, μ·λ₁* ≤ n) gives the covering already at (3/2)·n log n, so the stated threshold has room | true as typed; `Finset` excludes the repeated-place counterexample (budget 4 + 4 − 8 = 0, 2e⁴·3⁻⁶ ≈ 0.1498 < 1/4, e⁻⁸·729 ≈ 0.2446 < 1/2: recomputed) |
| `exists_decomposition_of_gap_budget`, 2.8(a) | K = ℚ, s = ∅ | hypothesis β ≥ log 256 ≈ 5.5452; (#spots)·2n·log 16 ≥ 2n²·log 16 ≥ 2n·log n, so (a) ⇐ (b). Library form: `decompose` in PF/Characters.lean with `gap` = 16^finrank ℝ (Arch K → ℂ) = 16^(2n) | true; the filed statement, kept beside (b) |
| route of 2.8(a), steps 1–5 | — | step 2: sum over spots of log\|x\|_w + β(w) < #spots·log gap contradicts budget and step 1. Step 3: c = gap/(2√r), λ₁(c⁻¹Γ) ≥ 2√r > √r, \|ℓ\| ≤ 2r/gap, ‖u(y)‖ ≤ 2r√n/gap ≤ 4n^(3/2)/16^(2n) ≤ 1. Step 5: off the ball ‖ψ_v(z)‖ ≤ 1/2 < 1 ≤ e^β\|z\| | sound |
| 1.1 (i), (ii) and Checks | Euclidean scene Y = ℝ²; functionals scene Y = ℝ | Step(core 0, (0, (3, 4)), 5); functionals: v ↦ v/d, p = (0, 0), q = (0, d) gives Step((0, 0), (0, 1), d) for every d > 0. Both satisfy the five axioms of a scene | true |
| 1.2 API and Checks | α with 0, 1, 2 labels; rate(1, 2) | Sep(0) ⇔ #α ≤ 1; rate = log(9/8) ≈ 0.117783; scale_t∘shift_r: centre t(c + r) = tc + tr | true |
| 1.3 class, API and Checks | one point; two points; no sensors; s = ∅ in pf; functionals scene | w({p}) = 0 so C = 0; diag = pair = 5·log 2 ≈ 3.465736, without √(2π): 1.382629; pf at ∅ with arch_le forces C_σ = C_cold, then pf at {v} with fin_le forces C_fin = C_cold; log 2 = 2 log 2 contradiction in the functionals scene. Laws compared one by one with the library's `Costs` | consistent; class matches Config/Cost.lean |
| 1.5 definitions, API, Checks | tap bill example; constants 0 and +∞; AtMost at (−1)^n; pull-back along a non-surjection | ∫_(1/2)^1 (k − 1/2)k⁻² dk + 1/2 = (log 2 − 1/2) + 1/2 = log 2; half-space cover of {\|k\| > ρ}: 2m half-spaces at ρ/√m, mass 2m√m/ρ; 0 passes every law (d ≥ 0, rangeLog ≥ 0, width monotone, bills ≥ 0 force b ≥ 0), +∞ passes, both excluded by chip agreement; sensor witness (core(−1), 2), (core 1, −1) agrees with the library's `minus`, `plus` | true; engine laws match Chip/Engine.lean law by law |
| 1.13 (a)–(e), comparison with ⪯₂, Checks | c = 1, t with an entry 1 against u = 0; t against 2t; n/c ∈ [1, 2) and ≥ 2 | \|1 − 2ⁿz\| ≥ 1 > 2⁻ⁿ; kernel ½·id has height 1, so t ⪯ 2t ⪯ t, consistent with law (3) at the trivial absolute value; n/(2c) ≤ ⌊n/c⌋ for n ≥ c in both ranges; ⌊n/c′⌋ ≤ εn for c′ ≥ 1/ε. Reflexivity kernel reproduces t because layouts separate (ArithmeticTensorProductFormulaPartII §3.1) | true; matches Modular/Comparison.lean, MNP.lean, Scene/Prices.lean |
| 2.6 definitions, API, Checks | zoom by r; two steps of different length | charge (k/t)/r = (k/r)/t; d(rx, ry)/r → ρ for Step(x, y, ρ); no proper good filter when r ≠ r′ | true; matches PF/Rep.lean |
| 2.7 Statement and Checks | empty menu; constant round | play ≡ floor, four laws are equalities; P(1) = 2P(1), finite and not −∞, so 0 | true; matches PF/Menu.lean (`tendsto`, `bounded`, `Formula`) |
| 2.9 Theorem | scene of functionals | no representatives, no formula, no modular prices: hypothesis cannot be dropped | statement matches `exists_formula`; proof not verifiable (below) |
| 3.10 definitions, Statement, Checks | p = 3, t = 2; size 0; d = 2, c = 1 | 3^(−1/2) ≈ 0.577350; hc(0, 0) = 0; hc(2, 1) = −2·ln(1 − e^(−1/2)) ≈ 1.865504; two stamps multiply to the wire | statements match `engine`, `engine_empty`, `agree`; proof not verifiable |
| 3.11 Theorem and Checks | band (1, 2), one value | span = 4(log 2 + 1) ≈ 6.772589 | (a) matches `Config.exists_costs`; (c) is 2.9 then (a) |
| 3.12 | — | nine differences, locators below | comparison only |
| AmenableGroups §9.7 (addition) | ℕ; ∅; right-zero {u, w} | δ_k(· + k + 1) = 0; on ∅ the space is 0 and 1 = 0; f(· + a) ≡ f(a) | true; the set of normalised positive functionals is weak-* compact convex, T_a affine continuous and commuting, §9.2 applies |

## Supplier citations of the `*Needs:*` lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | yes | scenes, apartments, frames, M_F, site_F; scaling by all reals, apartments homogeneous for t ≥ 0 |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | yes | yes | certificates and bound; the definition mentions neither p nor b_i ≤ p·a_i, as 1.3 says |
| 1.3 | ArithmeticTensorProductFormula §1.1 | yes | yes | w with √(2π), w({0, e}) = 1 for unit e |
| 1.4 | ArithmeticTensorPricesPartII §4.1 | yes (open head) | yes | hypotheses as quoted in the route |
| 1.4 | AmenableGroups §9.2 | yes (main) | yes | commuting family, arbitrary index, no local convexity |
| 1.4 | AmenableGroups Layer 9 (the added section, §9.7) | the unit of this package | yes | §9.7 is free on main (Layer 9 ends at §9.6; the id occurs nowhere in that README) |
| 1.5 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | yes | yes | Λ({⟨x, ·⟩ > c}) = 1/c |
| 1.5 | ArithmeticTensorProductFormula §1.1 | yes | yes | |
| 1.5 | ArithmeticTensorProductFormulaPartII §6.1 | yes (open head) | yes | pairs, fitting, profiles, books |
| 1.13 | ArithmeticTensorPrices §§3.1 and 4.1 | yes (main) | yes | heights, P-closeness with g ∈ ℤ for reals, ⪯₂ |
| 1.13 | ArithmeticTensorProductFormulaPartII §§3.1, 3.2 and 4.1 | yes | yes | layouts separate; prices at a width function on any set; d a pseudometric (4.1(a)) |
| 2.6 | ArithmeticTensorProductFormulaPartII §3.3 | yes | yes | crude prices of charge k with a flag, width, distance |
| 2.7 | ArithmeticTensorProductFormulaPartII §§3.1 and 3.3 | yes | yes | law (2) used in the Check |
| 2.8 | GeometryOfNumbersAndQuadraticArithmetic §4.4.12 | yes (main) | yes | λ₁(L) > √n ⇒ every translate of L* meets the closed √n-ball |
| 2.8 | ArithmeticTensorPrices §2.5 | yes | yes | arbitrary centres, normalised form as quoted |
| 2.8 | LocallyCompactAbelianGroups §§0.5 and 1.4 | yes (main) | yes | discrete ⇔ a = 0; characters of a closed subgroup extend |
| 2.9 | ArithmeticTensorProductFormulaPartII §§3.1–3.5, 4.1–4.6 and 5.1–5.4 | yes | 3.1–3.5, 4.1, 4.2(b), 4.4(d), 4.6(c), 5.2(a) read; 4.3, 4.5, 5.1, 5.3, 5.4 by heading | outline route |
| 3.10 | ArithmeticTensorProductFormulaPartII §§3.3, 3.5, 4.1, 5.1–5.4 and 6.1–6.5 | yes | 3.5(v), 6.1, 6.2 (hc, ≤, ≡), 6.3(a), 6.4(f) read; 6.5 by heading | mask(r, ∅, {p}, z) = row(r, tap(p, z + X)) by the definition of 6.1 |
| 3.11 | ArithmeticTensorProductFormulaPartII §§4.2, 4.4, 4.6, 6.1–6.5 and 9.1 | yes | yes | 9.1(a) read |
| AmenableGroups §9.7 | AmenableGroups §9.2 | yes | yes | with Mathlib `WeakDual.isCompact_closedBall`, `BoundedContinuousFunction.compContinuous`, both at the pin |

## Verified sound

- Declarations read: 7 of `Suggested.lean` and 1 of the addition; each elaborated type compared with its README statement (binders, `Finset` for s, the split of β, `𝓞 K` coerced to K, the norm of `ℂ_[p]`). No `set_option`, no `lemma`, no sorry'd data; the three headlines not stated (2.9, 3.10, 3.11) are named in the module docstring with the carriers they lack, and those carriers (scenes, layouts, crude prices, devices) are in neither pinned library.
- Padding: none found. `exists_decomposition_of_gap_budget` follows from `exists_decomposition_of_budget` by a short inequality, but it is the filed statement, kept beside the general one as the rules on the filed text ask.
- Targets read: 13 sections (1.1–1.5, 1.13, 2.6–2.9, 3.10–3.12), every line; the addition, every line.
- Checks tested: 41 (the 38 of the README and the 3 of the addition; values in the table above).
- Pinned declarations opened: Mathlib `LinearMap.exists_extend`, `riesz_extension`, `MvPolynomial.vars_map`, `MvPolynomial.vars_map_of_injective`, `Algebra.norm_eq_prod_embeddings`, `NumberField.prod_abs_eq_one`, `Module.Baer.of_divisible`, `Module.Baer.extension_property_addMonoidHom`, `FractionalIdeal.dual`, `NumberField.FinitePlace.mk`, `PadicComplex` with its `IsAlgClosed` instance, the `DivisibleBy` instance of `AddCircle`, `WeakDual.isCompact_closedBall`, `BoundedContinuousFunction.compContinuous`; Tau Ceti `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff`, `RingHom.norm_pow_localDegree`, `TauCeti.Mean` (a positive functional on UCB(G), not the mean of 1.4). No pinned declaration states 1.4(a), 1.4(c) or 2.8.
- Locators verified, OAI26RHE: 19 of 19 (Theorem 3.5 and (3.1) on p. 114, 3.1.2 p. 115, (3.2) p. 116, 3.1.3 p. 117, 3.1.4 p. 119, Definition 3.19 p. 120, 3.4.1 p. 173, 3.4.1.2 p. 174, 3.4.2 p. 175, 3.4.3 p. 176, Definition 3.56 p. 177, 3.4.4 and Definition 3.57 p. 178, the basis formula p. 179, 3.4.5 p. 181, 3.4.6 p. 183, 3.4.7 and 3.4.8 p. 184).
- Locators verified, OAI26lib: 18 files read at the commit the manifest records (Config/Cost, Config/Syntax, Scene, Scene/Prices, Modular/Comparison, MNP, Mean, Chip/Syntax, Chip/Engine, Chip/Interface, PF/Rep, PF/Menu, PF/Characters, PF/Query, PF, Aero/Inner, Aero/Chipped, Aero/Result): every declaration the Locators lines of 1.1–1.5, 1.13, 2.6–2.8 name in those files is there, and `exists_formula`, `engine`, `engine_empty`, `agree`, `Config.exists_costs` state what 2.9, 3.10 and 3.11(a) say.
- Sibling citations checked: 20 rows above, all resolved at the supplier's current text. Ownership by object searched over main and the 462 open heads: "chip agreement", "commutative semigroup", `PadicEmbedding`, modular comparison of tensors: no second owner. ArithmeticTensorProductFormulaPartX, PressureLawsAndTaggedPacketsPartIII and PartIV and the ActivationOfProjectedProducts parts have targets only on the board, so "planned" is the right word for them.
- The addition: placed as the next unit of Layer 9 (§9.7 after §9.6), in the form of the layer's units (heading, statement with its names, inline `*Needs:*`, Route, Checks); general (no neutral element, no cancellation); not stated in AmenableGroups, another roadmap, Mathlib or Tau Ceti; no source line, no record line, no gap wording; its declaration is fully qualified and adds no command.
- Policy: no pull-request number, no machine path, no line number of a library file, no computational algorithm in README, `Suggested.lean` or the addition. The change is the package folder and the addition only.
- Dependency check: `depcheck: 99 roadmaps, 423 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)` (citations of roadmaps not on main read at the heads of PressureLawsAndTaggedPackets, ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII, ArithmeticTensorProductFormulaPartII).
- Filed text: 12 sections compared (with the scope, statuses, notation and "owned elsewhere" paragraphs); departures: none. §1 and the modular tables of §9 are stated here because the filed owner, ArithmeticTensorProductFormulaPartX, exists only as a target; §4's addition "to §9.2" is the unit §9.7; statuses T1/T2 as filed; §8's statement is 2.8(a) with (b) added beside it; §10(a) is stated for every field, as the filed parenthesis says the library has it; §11 is 3.11(a), (b) with (c) added.

Source independence: 14 passages compared with 2 sources (docstrings and definitions of 10 library files; Theorem 3.5, Definitions 3.56 and 3.57 and the basis-formula paragraph of the manuscript), none shared beyond single forced clauses; largest share OAI26lib, 12 of 13 Locators lines; contents compared with OAI26lib: it has no table of contents; the sections correspond one to one to its files or folders (1.1 ↔ Scene, 1.2 and 1.3 ↔ Config, 1.4 ↔ Mean, 1.5 ↔ Chip, 2.6–2.9 ↔ PF, 3.10 and 3.11 ↔ Aero), in the order the `*Needs:*` lines force (1.2 needs 1.1, 1.3 needs 1.2, 1.5 needs 1.1–1.4, 2.7 needs 1.4 and 2.6, 2.9 needs 2.6–2.8, 3.10 needs 1.5 and 2.6, 3.11 needs 2.9 and 3.10); its folder listing was not read; contents compared with OAI26RHE §§3.4.1–3.4.8: independent.

Research link: The README's Summary places the roadmap under the OpenAI (2026) preprint on the Riemann hypothesis for elliptic L-functions and its formal library. 2.8 rests on transference between a lattice and its dual and on covering by adelic balls, and 1.4 on the Markov–Kakutani theorem (Markov 1936, Kakutani 1938), as the supplier READMEs give them.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics (number theory, functional analysis). The class, the definitions and 1.4(a), (b), 2.8(a), 2.9, 3.10, 3.11 are carried by the OpenAI formal library (read at its repository; unrefereed), which maintainers' decision 1 covers. The lead headline 2.8(b) (budget 2n log n) is in neither development nor any refereed source the README names: it is derived here from ArithmeticTensorPrices §2.5. 1.4(c) is the classical semigroup case, cited to no refereed source. Authors of the sources (OpenAI) do not match the pull request's author.

## Not verifiable

- The proofs behind the T2 statements 2.9, 3.10(a) and 3.11(a), (b): their routes name about sixty files of PF and Aero, of which I read PF.lean, PF/Rep, PF/Menu, PF/Characters, PF/Query, Aero/Inner, Aero/Chipped and Aero/Result. The statements match; the outlines' file-by-file attributions (which lemma is in which file) were not checked beyond those.
- Place/Product.lean (`finsum_log`) and EllipticRank/Apex/Bank/FromScene.lean (`from_scene`): not read.
- Whether any scene has modular prices, so that 2.9 and 3.11(c) are not vacuous: the README defers the theorem (finite-support products of tripods) to the planned ArithmeticTensorProductFormulaPartX, and nothing I can read proves it. The scene of linear functionals has none; the Euclidean scene is not claimed either way.
- Elaboration: I ran no Lean. The comparison of `Suggested.lean` with the README uses the elaborated types supplied with the review; the addition's declaration was read, not elaborated.
- The folder listing of the library (for the arrangement check) and the venues of the classical results behind 1.4(c) and the transference theorem: not read from a source.

## Source issues

- none

## For the human reviewers

- **Scope.** 2.8(b), the first headline of the Summary and of `Suggested.lean`, is stated in neither formal development of decision 1 nor a refereed source; README 2.8 derives it from ArithmeticTensorPrices §2.5. 1.4(c) likewise has no source line.
- **Licence.** `exists_isMean_of_tests` in `Suggested.lean` has the statement shape and the binder names `h0`, `hadd` of `exists_by_tests` in openai/math, lean/OAI/NumberTheory/RankCircuits/Mean.lean (the manifest records Apache-2.0).
- **Licence.** By its filing the roadmap restates that library file by file, and the routes of 2.9 and 3.11 list the files of its PF and Aero folders in order; the manifest classes the repository as an author's page.
- **Not tested.** The library's folder listing was not read, so the arrangement was compared with the 18 files opened and with the file names the README gives, not with the whole tree.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3dab7fe22d617b72ced764cae02ef5c8925f67dd", "job": "RT-PressureLawsAndTaggedPacketsPartII~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x27"} -->
