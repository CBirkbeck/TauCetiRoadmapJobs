<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43974#issuecomment-8002360361 -->
Review (claude) of 3dab7fe

Verdict: accepted

**Source independence:** 10 passages compared with 2 sources, none shared; largest share OAI26lib, 12 of 13 locator lines; contents compared with OAI26RHE (3.1.2–3.1.4, 3.4.1–3.4.8): independent, and the library is a set of Lean files whose import order the `*Needs:*` lines force (1.2 needs 1.1, 1.3 needs 1.2, 1.5 needs 1.1–1.4, 2.7 needs 2.6, 2.9 needs 2.6–2.8, 3.11 needs 3.10), with layers that are not its folders.

**Research link:** the cost class, chip agreement and the product formula for menus are prerequisites of the packet estimates in the pressure chapter (3.4) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed); 2.8 uses the transference of GeometryOfNumbersAndQuadraticArithmetic §4.4.12 and the adelic covering of ArithmeticTensorPrices §2.5. Rests on the README and OAI26RHE.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits, read at commit 25d68c0) carries the central notions and the headline forms. The field is number theory. No source author matches the pull request's author.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: the one finding of the first round (1.13 restated the two-error comparison of ArithmeticTensorPrices without citing it) is repaired, and the repaired passages recompute. The thirteen sampled sections agree with the library and the manuscript at their locators, the four Lean statements elaborate with `sorry` as the only warning, and no one-tactic probe closes any of them. There are no findings; one small correction (carried from the first round, for the port) and one format note, neither blocking.

## The findings of the first round

- **F01 (P2), 1.13 and the comparison ⪯₂: repaired.** 1.13(a) now reads "Such an x is a dyadic rational, and this is its height of ArithmeticTensorPrices §3.1 (denominator and absolute value at most 2^k)" and "e and 0 are b-close in the sense of ArithmeticTensorPrices §3.1, where for real numbers the Gaussian integer may be taken in ℤ"; after (b): "This is the two-error comparison ⪯₂ of ArithmeticTensorPrices §4.1, extended in three ways: rational entries in place of dyadic ones, layouts on any set of sites in place of a finite set of at least two parties, and one parameter c in place of the pair ε, c", with the two substitutions; (c) is called "the analogue, for the prices of ArithmeticTensorProductFormulaPartII §3.2, of the modular prices of ArithmeticTensorPrices §4.2". The `*Needs:*` line of 1.13, the Dependencies of Layer 1, the Conventions bullet on the two meanings of "modular price", Scope and ownership (it now owns "the extension of the two-error comparison ⪯₂") and the supplier contracts (§§3.1, 4.1, 4.2) follow. I read ArithmeticTensorPrices §§3.1, 4.1 and 4.2 on main and recomputed each claim (table below). The same pattern in the rest of the package: no other section restates material of ArithmeticTensorPrices; 2.8 cites its §2.5.
- **C01, the `*Needs:*` line of 1.4: not repaired, for a reason that holds.** The line still reads "AmenableGroups §9.2; AmenableGroups Layer 9 (its section on invariant means on commutative semigroups)". The repair says the section check refuses "AmenableGroups §9.7" while the unit is not yet in AmenableGroups on main. I made that change on a copy and ran the section check: it answers that AmenableGroups has no §9.7 and counts one blocking finding. So the line cannot change before the unit is applied; it is carried below as C01 for the port.
- **N01 (the "Route detail" sentences): repaired.** The three sentences are gone from 2.9, 3.10 and 3.11; the statuses T2 remain.
- **N02 (the kernel step of 2.8(b)): repaired.** The step now reads "A finite place v = (p, ι) lies over the prime 𝔭 of O_K made of the integers x with |ι(x)| < 1, and |ι(x)|^(e_𝔭f_𝔭) is the value at x of the finite place of 𝔭, so that |ι(x)| = p^(−v_𝔭(x)/e_𝔭)", naming `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff`, `RingHom.norm_pow_localDegree` and Mathlib `NumberField.FinitePlace.mk`; they are on the `*Needs:*` line and under "From Tau Ceti". I opened the three declarations in `TauCeti/NumberTheory/NumberField/FinitePlace/Padic/Embedding.lean` and applied the third to a ring map K → ℂ_p: it elaborates.
- **The two questions of the first round.** The cold clause of 3.11(b) is now read: the library defines the cold cost as the toll of cold(σ₀) under the formula's cold mean and the cost at a finite place as the toll of fin(ι_v) under the formula's mean there (Aero/Cloud.lean, cold and hot), as 3.11(b) says. Whether some scene has modular prices stays open in this text; the README says the theorems on modular prices are planned elsewhere.

## C01 — The `*Needs:*` line of 1.4 cites a whole layer, with a remark in parentheses, where the section it uses has an id

A scheduler that reads the line holds 1.4 behind all of Layer 9 of AmenableGroups, of which the first route of 1.4(b) uses the one section this package adds; the route, the status, the Dependencies paragraph and the supplier contracts all write §9.7. The section check accepts only the layer form while that unit is not on main (it refuses the id; I ran it on a copy). When the unit stands in AmenableGroups, write "AmenableGroups §§9.2 and 9.7" on that line (line 191) and drop the parenthesis.

## N01 — In the module docstring of `Suggested.lean` (line 19) the threshold is written `log 16 ^ (2 n_K)`, which reads as a power of log 16; the declaration's own docstring and its hypothesis have log(16^(2n)). Write `log (16 ^ (2 n_K))`.

## Verified sound

**Principles.** No `set_option`, no sorry'd data (`IsMean`, `PadicEmbedding` and `AdmittedAt` have real bodies), no computational algorithm, no copied passage, no upward or cyclic supply, no gap token and no "must provide" line, no machine path, no pull-request number in the roadmap text.

**Sources: the seeded sample, 13 of 13 sections,** read in the library at commit 25d68c0 (19 files of the authors' repository read through the sources service; the manifest is unchanged) and in the manuscript.
- 1.1: Scene.lean. Site, core, shift, Apt.site, Step and Mix as stated; the scaling laws carry the sign conditions of (i) (smul_core and mul_smul_site for nonnegative factors, smul_shift for every real t).
- 1.2: Config/Syntax.lean. rate, Record, Sensor, Config with its monoid, Sep, Good, Valid, Holds, record, sensor, mask, pull, prod, shift, scale and the four clauses of Mix: as stated.
- 1.3: Config/Cost.lean (OAI26lib lines 20–160). All twenty fields of Costs with their hypotheses: diag and pair without a validity hypothesis, copy, held_sensor and mask_zero at the nonarchimedean flavours only, arch_held with 100·e^(−β)/a, cert for all large s.
- 1.4: Mean.lean. Bounded, Mean, map, exists_by_tests (three hypotheses, the empty set excluded at f = 0 and the bound −1), invariant for commutative monoids through the tests.
- 1.5: Chip/Syntax.lean (Split, signals as `MvPolynomial` over the functions α → L, Extra, the tape relation Mix, minus, plus, the split of a sensor, reading), Chip/Engine.lean (tapBill, splitBill, TapGood, SplitGood with its three siting cases, AtMost, the six rules of Free, and the seventeen laws field by field, every configuration good), Chip/Interface.lean (Agree: R infinite, the index set in the next universe, real bounded values at the empty tape, the mean equal to the cost at the finite flavour).
- 1.13: Modular/Comparison.lean (Small, Pure, Mixture with at most 2^r terms, Error, Approx, Comparison with the parameters (c·n, k·n, n/c)), MNP.lean (Respects for the trivial absolute value of ℚ, Distances), Scene/Prices.lean (ModularPrices).
- 2.6, 2.7: PF/Rep.lean (State with charge k/t, the four clauses of Good, Rep, Cold, Hot, Warm, bind, zoom), PF/Menu.lean (the three modes, Round, the four conditions of Card, Menu, pay, scale, Means, the four laws of Formula).
- 2.8: PF/Characters.lean (detect_one, extend_spaced with 16^n, ball, local_admits, spots, spots_log_nonneg, gap = 16 to the real dimension of ℂ^(Arch K), decompose with the budget #spots·log gap), PF/Query.lean (Admits).
- 2.9: PF.lean (exists_formula from ModularPrices, for every number field).
- 3.10: Aero/Inner.lean (Inner, cold, fin with charge 1, the absolute value w with log w = k·log v/t), Aero/Chipped.lean (engine for a datum over any field K, engine_empty, agree).
- 3.11: Aero/Result.lean (cost by flavour, costs, Config.exists_costs with the hot clause closed by definition), Aero/Cloud.lean (cold, hot, the warm cost as a limit of tickets of swollen configurations).
- 3.12: OAI26RHE Theorem 3.5 and (3.1) on p. 114, 3.1.2 p. 115, (3.2) p. 116, 3.1.3 p. 117, 3.1.4 p. 119, Definition 3.19 p. 120, 3.4.1 p. 173, 3.4.1.2 p. 174, 3.4.2 p. 175, 3.4.3 p. 176, Definition 3.56 p. 177, 3.4.4 and Definition 3.57 p. 178, 3.4.5 p. 181, 3.4.6 p. 183, 3.4.7 and 3.4.8 p. 184 (OAI26RHE lines 5714–9483). No locator was flagged as unverified by the author.

**Adversarial pass.** The rows are my own computations: every passage the repair changed, the headline theorems, and the Checks I recomputed. For the unchanged text I also rely on the first round's table, whose rows carry values.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.13(a), height against ArithmeticTensorPrices §3.1 | x = 3/4, k = 2; x = 1/3; x = 0, k = 0 | 3/4: 4x = 3 ∈ ℤ, \|x\| ≤ 4, denominator 4 ≤ 4; 1/3: 2^k/3 ∉ ℤ for every k and not dyadic; 0: denominator 1 ≤ 1 | the two heights agree | none |
| 1.13(a), closeness against §3.1 | e = 2.5 and 0.75 at b = 1; a real e with a Gaussian g | \|2.5 − 2\| = 0.5 ≤ 0.5; \|0.75 − 2z\| ≥ 0.75 > 0.5; real part of e = 2^P·g + e′ gives Re g ∈ ℤ and \|Re e′\| ≤ 2^(−P) | agree | none |
| 1.13(b), ⪯₂ gives ⪯ (ε = 1/(2c), k = max(⌈C⌉, 0)) | c = 3 at n = 3, 5, 6; C = −1.5 | 2^0.5 ≤ 2^1, 2^0.83 ≤ 2^1, 2^1 ≤ 2^2; ⌊y⌋ ≥ y/2 for y ≥ 1; k = 0 ≥ C | holds for n ≥ c | none |
| 1.13(b), ⪯ gives ⪯₂ (c′ ≥ max(c, 1/ε)) | ε = 0.3, c = 2, c′ = 4 at n = 4, 7 | ⌊4/4⌋ = 1 ≤ 1.2; ⌊7/4⌋ = 1 ≤ 2.1; (c′n)-close gives (cn)-close by §3.1 | holds | none |
| 1.13(b), pure kernel on dense layouts | two parties, f = A(x_a, y_a)·B(x_b, y_b) | Σ_y f(x, y)·u(y) = ((A ⊗ B)u)(x), one matrix per party | a restriction, as §4.1 asks | none |
| 1.13 Checks | reflexivity; an entry 1 against u = 0 at c = 1 | identity kernel of height 0, one term; \|1 − 2^n·z\| ≥ 1 > 2^(−n) for n ≥ 1 | true | none |
| 2.8(b), kernel step | ℚ, p = 3, x = 9; ℚ(i), p = 2, x = 1 + i | \|9\|_3 = 3^(−2) with e = f = 1; \|ι(1 + i)\|² = \|2\|_2 = 1/2, so 2^(−1/2) = p^(−1/2) with e = 2 | \|ι(x)\| = p^(−v/e) | none |
| 2.8(b), `exists_decomposition_of_budget` | ℚ, s = ∅, χ = x/2, β = 0 and β = −1; ℚ with the 3-adic place once at budget 8 and β_∞ = −8; ℚ(i) with budgets (10, −7.2) | β = 0: ψ = Re(z)/2 works; β = −1: e^(−1) = 0.3679 < 1/2, none; 3-adic: k = 8 > 8/log 3 = 7.28, c = 1/(2·3⁸) = 7.6·10⁻⁵ ≤ e^(−8) = 3.35·10⁻⁴; ℚ(i): R_w = e^10/2, ℓ at the embedding of budget 10 with \|ℓ\| ≤ 2e^(−10)·R_w = 1 | true at these instances | none |
| 2.8(b), route | covering hypothesis; the linear form | n^(2n) ≤ N(𝔟)·e^(Σ m_w·β*(w)) is log N(𝔟) + Σ m_w·β*(w) ≥ 2n·log n; log N(𝔟) = Σ k_𝔭·f_𝔭·log p ≥ Σ_(v∈s) β(v) (at most e·f places over 𝔭, each β(v) < k·log p/e); Σ_σ \|ℓ_σ\| ≤ (r₁ + 2r₂)/n = 1 | complete from ArithmeticTensorPrices §2.5 | none |
| 2.8(a), `exists_decomposition_of_gap_budget`, from (b) | n = 1, 2, 3 | 2n²·log 16 = 5.55, 22.18, 49.91 against 2n·log n = 0, 2.77, 6.59; 4n^(3/2) = 4, 11.3, 20.8 ≤ 16^(2n) | (a) follows; route (a) closes | none |
| 2.8 Check, a place listed twice | 3-adic twice at budget 4, β_∞ = −8 | 2e⁴·3^(−6) = 0.1498 < 1/4; e^(−8)·729 = 0.2446 < 1/2 | no decomposition; a finite set excludes it | none |
| 1.4, `IsMean` | I = ∅; I = {1, 2}; E(f) = 2f(1) − f(2) | 1 = 0 on ∅; λf(1) + (1 − λ)f(2); E(δ_2) = −1 < 0 excluded | determines the object | none |
| 1.4(a), `exists_isMean_of_tests` | I = ∅; 𝒯 = {0, −1, −2, …}; cone of 𝒮 | hypothesis fails at f = 0, b = −1; −1 has the upper bound −1; rational combinations of 𝒮 have sup ≥ 0 | hypotheses needed; true | none |
| 1.4(c), `exists_isMean_add_invariant` | ℕ; the positive integers; {u, w} with x + y = y | δ_k(· + k) = δ_0 and δ_0(· + 1) = 0, so E(δ_k) = 0; no zero needed; f(· + a) ≡ f(a) forces f(u) = f(w) | true; commutativity needed | none |
| AmenableGroups §9.7 (the addition) | ℕ; ∅; {u, w}; the route | δ_k(· + k + 1) = 0; 1 = 0 on ∅; non-commutative fails; \|m(f)\| ≤ ‖f‖, the set is weak-* closed in the unit ball, T_a affine and commuting | follows from §9.2 | none |
| 1.3, diag against pair | two points at distance 5, two labels | w({p, q}) = 5; 5·log 2 = 3.4657; without √(2π): 1.3826 | laws agree | none |
| 1.5 Check, a tap bill | row (0, 1), pair (1, 0), p = (1, 1/2), density 1/k² | ∫_(1/2)^1 (k − 1/2)/k² dk = log 2 − 1/2; ∫_1^∞ 1/(2k²) dk = 1/2; total 0.6931 | true | none |
| 1.5 Check, constant engines | 0 and +∞ against the laws read in Chip/Engine.lean | +∞: laws with real hypotheses vacuous, ∞ ≤ ∞ + x; 0: d ≥ 0, rangeLog ≥ 0, w(r) ≥ w(s), log((2a + b)/(a + b)) > 0 | both pass; chip agreement excludes them | none |
| 1.1 Checks | linear functionals, apartment v ↦ v/d; Euclidean scene | site of (0, d) is (0, 1) at distance d; distance of core 0 and (0, (3, 4)) is 5 | true | none |
| 3.10, 3.11 Checks | p = 3, t = 2; hc(2, 1); band (1, 2) | 3^(−1/2) = 0.5774; 2·(−ln(1 − e^(−1/2))) = 1.8655; 4(log 2 + 1) = 6.7726 | true | none |
| 3.12 item 8 | ν_t against Λ | (2/t)·Σ_n Law((t/n)U) is the Riemann sum of 2∫ Law(U/s) ds at s = n/t, step 1/t | the factor 2/t is the consistent one | none |

**Lean.** `lake env lean` on `Suggested.lean`: four warnings, each "declaration uses `sorry`" (lines 60, 71, 105, 122), nothing else. The seven elaborated types equal the README statements; every binder is in its own signature. One-tactic probe on four copies of the file (`simp`, `rfl`, `infer_instance`, and a combination of `trivial` and `aesop`): none closes any of the four theorems; none restates a definition or computes a value. The unit `additions/amenable-commutative-semigroup-means.lean`, appended to a copy of the supplier's `Suggested.lean`, elaborates: ten `sorry` warnings, nine of the supplier and one of the new theorem, no error.

**Headline theorems.** Characters over places: 2.8(b) and its library case 2.8(a), both stated. Means: 1.4(a) and 1.4(c), both stated. Costs from modular prices (2.9, 3.11): not statable, named in the module docstring with the missing carriers; I searched the pinned Mathlib and Tau Ceti for scenes, the Gaussian width, layouts and crude prices and found none.

**Library names at the pins.** All 31 Mathlib names of the README and of the addition resolve at the pin (one `#check` each), among them `LinearMap.exists_extend`, `riesz_extension`, `Algebra.norm_eq_prod_embeddings`, `NumberField.prod_abs_eq_one`, `Module.Baer.of_divisible`, `FractionalIdeal.dual`, `NumberField.FinitePlace.mk` (`Mathlib/NumberTheory/NumberField/Completion/FinitePlace.lean`), `MvPolynomial.vars_map_of_injective`, `WeakDual.isCompact_closedBall`, `BoundedContinuousFunction.compContinuous`. The three `RingHom` declarations of Tau Ceti resolve, and so do `TauCeti.Amenable` and `TauCeti.Mean`. Tau Ceti has a module named `PadicEmbedding` and no declaration of that name; no pinned declaration is named `IsMean` or `AdmittedAt`. Every backticked name the README gives as its own is declared in `Suggested.lean`.

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | AmenableGroups §9.2 | main | yes: a pairwise commuting family of continuous affine self-maps of the compact convex set of its Layer 9, any index type, maps not assumed invertible, has a common fixed point | used by the first route of 1.4(b) only |
| 1.4 | AmenableGroups §9.7 | the unit this package adds at the end of Layer 9 (main ends at §9.6) | yes: on a nonempty commutative semigroup, a normalised positive linear functional on the bounded real functions invariant under every translation; no neutral element or cancellation assumed | the `*Needs:*` line of 1.4 names it as the Layer 9 section on invariant means on commutative semigroups, the prose as §9.7 |
| 1.4 | AmenableGroups §6.3 | main | yes: every commutative group is amenable, with every group topology | a remark after 1.4 only: (b) for a discrete commutative group is this amenability read on bounded functions |
| 1.13 | ArithmeticTensorPrices §3.1 | main | yes: P-closeness with a Gaussian integer, in ℤ for reals; P-close gives P′-close for P′ ≤ P; height of a dyadic rational | |
| 1.13 | ArithmeticTensorPrices §4.1 | main | yes: ⪯₂ for every ε and c with some C, at most 2^(εn) restrictions of height at most Cn, one matrix per party; its Check on the identity restriction | |
| 1.13 | ArithmeticTensorProductFormulaPartII §§3.1, 3.2 and 4.1 | open head | yes: layouts on any set, pure kernels with a factor seen at each site; prices at a width function with pair distance W({a, b}); the distance is a pseudometric (4.1(a)) | "dense layout" is defined in ArithmeticTensorProductFormula §2.2 and explained in 1.13 in a parenthesis |
| 2.8 | GeometryOfNumbersAndQuadraticArithmetic §4.4.12 | main | yes: λ₁(L) > √n, no translate of L* avoids the closed √n-ball | |
| 2.8 | ArithmeticTensorPrices §2.5 | main | yes: balls with any centres, the normalised form r^r·\|d_K\| ≤ ΠR_v·ΠR_w^(m_w) | |
| 2.8 | LocallyCompactAbelianGroups §§0.5 and 1.4 | main | yes: closed subgroups of a finite-dimensional real space in a basis; characters of a closed subgroup extend | |
| AmenableGroups §9.7 | AmenableGroups §9.2 | main | yes: commuting continuous affine self-maps of a nonempty compact convex set, any index set | the unit has the form of the layer's sections: a heading, an inline `*Needs:*`, Route, Checks, no record line |

Also resolved at the open heads, for the unchanged sections: PressureLawsAndTaggedPackets §§1.1, 1.2, 1.9, 2.5 and 2.10, ArithmeticTensorProductFormula §§1.1 and 3.3, ArithmeticTensorProductFormulaPartII §§3.1–3.5, 4.1–4.6, 5.1–5.4, 6.1–6.5, 7.4 and 9.1 (hc(D, c) = D·(−ln(1 − e^(−c/D))) in its 6.2), ArithmeticTensorPricesPartII §§2.2 and 4.1 (the minimax lemma with the three hypotheses 1.4 uses); on main, AmenableGroups §§2.1, 6.3 and Convention 3, GeometryOfNumbersAndQuadraticArithmetic §4.4.14, ConvexAnalysisAndDuality §3.2.

**Supplier order.** Dependency check: `depcheck: 97 roadmaps, 414 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s)`, the four suppliers that are open pull requests (PressureLawsAndTaggedPackets, ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII, ArithmeticTensorProductFormulaPartII) read at their heads. The one planned addition is written as a unit with its record (AmenableGroups, Layer 9: fixed points of affine actions, id 9.7); Layer 9 on main ends with §9.6, and no sentence of that README names 9.7.

**Duplication.** By object, across main and the open heads: chip agreement, modular prices of a scene, characters of the integers over places and invariant means on commutative semigroups are stated nowhere else; the two-error comparison has its owner on main, now cited. No overlap fact is listed for this roadmap (no other pull request changes it, no cited id is dropped, no id is added twice).

Overlap check: read ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartIII (summary), PressureLawsAndTaggedPacketsPartXI (scope), ArithmeticTensorProductFormulaPartIX (scope), ArithmeticTensorPrices; PortfolioTheory not read (no shared vocabulary beyond "price"); shared objects and owners: scenes, frames, Λ, certificates (PressureLawsAndTaggedPackets), the Gaussian width (ArithmeticTensorProductFormula), layouts, prices, crude prices, devices (ArithmeticTensorProductFormulaPartII), heights, closeness and ⪯₂ (ArithmeticTensorPrices), all cited here; no object has two owners.

**Downstream use.**
- Downstream use: costs with chip agreement from modular prices (3.11(c)), 6 clauses: a scene → PressureLawsAndTaggedPackets §1.1; modular prices → 1.13 with 1.1; a number field → Mathlib; costs → 1.3; a ring map K → ℂ_p → Mathlib `PadicComplex`; chip agreement → 1.5 with 1.4. Not statable at the pins; the docstring's reasons hold.
- Downstream use: characters over places (2.8(b)), 5 clauses: the field and its integers → Mathlib; finite places → `PadicEmbedding`; the budget → the hypothesis; admitted characters → `AdmittedAt`; the decomposition → the conclusion. Stated in Lean; the elaborated type needs nothing the README lacks.
- Downstream use: the cost class as the carrier of the later parts (1.3), clauses as in the first line.

**Completeness.** Every section has a `*Needs:*` line, a locator line and a status; `metadata.toml` has the topic and `core = true`; both cited works are in the manifest.

**Copyright.** Set beside the source: the docstrings of Step and Mix (Scene.lean), Sep and Holds (Config/Syntax.lean), exists_by_tests (Mean.lean), Comparison (Modular/Comparison.lean), ModularPrices (Scene/Prices.lean), Card and Formula (PF/Menu.lean), and OAI26RHE Theorem 3.5 and Definition 3.56 against items 1 and 6 of 3.12. Nothing is shared beyond formulas, field lists and the standard phrase "linear programming duality".

Source independence: 10 passages compared with 2 sources, none shared; largest share OAI26lib, 12 of 13 locator lines; contents compared with OAI26RHE (3.1.2–3.1.4, 3.4.1–3.4.8): independent, and the library is a set of Lean files whose import order the `*Needs:*` lines force (1.2 needs 1.1, 1.3 needs 1.2, 1.5 needs 1.1–1.4, 2.7 needs 2.6, 2.9 needs 2.6–2.8, 3.11 needs 3.10), with layers that are not its folders.

Research link: the cost class, chip agreement and the product formula for menus are prerequisites of the packet estimates in the pressure chapter (3.4) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed); 2.8 uses the transference of GeometryOfNumbersAndQuadraticArithmetic §4.4.12 and the adelic covering of ArithmeticTensorPrices §2.5. Rests on the README and OAI26RHE.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits, read at commit 25d68c0) carries the central notions and the headline forms. The field is number theory. No source author matches the pull request's author.

Filed text: 12 sections compared, with the scope, statuses, ownership, notation and end-goal paragraphs; departures: none. §1 of the filed text of board issue 40893, filed as recalled from ArithmeticTensorProductFormulaPartX, is stated here (1.1, with its modular tables in 1.13), because that roadmap is neither in the merge order nor an open pull request; the addition filed "to §9.2" is AmenableGroups §9.7; §8 is 2.8(a), with the filed Classification stated beside it as (b); §10(a) is stated for every field, as the filed parenthesis says the library has it; §11 is 3.11(a) and (b), with (c) added; the statuses T1 and T2 are as filed; the three end goals of the filed text open the Summary.

## Not verifiable

- The eight route steps of 2.9 and the routes of 3.10(a) and 3.11 (status T2): I read the final statements and the definitions they rest on, not the files of PF and Aero that the outlines name step by step.
- The factor 2/t of Definition 3.57 (3.12, item 8): the text extraction flattens the fraction (OAI26RHE line 9173); the value is confirmed by the Riemann-sum computation in the table, not by reading the printed formula.
- Whether the supplier's Lean file still elaborates as a whole after the port: elaborated here on a copy with the unit appended, at the present main.

## Source issues

- none

## For the human reviewers

- Ownership: 1.1 and 1.13 state sites, steps, mixes and modular prices of a scene, which the filed text gives to ArithmeticTensorProductFormulaPartX; that roadmap's board folder holds a target only, and ArithmeticTensorProductFormulaPartIX (open pull request, scope) also names it as their planned place.
- PressureLawsAndTaggedPackets (open pull request, Downstream consumers) says its planned Part II would prove instances of the world rules, pressure laws and harvest; this Part II derives costs from prices.
- AmenableGroups' scope leaves out "Day's fixed point theorem for amenable semigroups"; the addition §9.7 puts a statement on commutative semigroups into its Layer 9.
- 2.8(b) (budget 2n·log n) and 1.4(c) (semigroups without zero) sharpen what OAI26lib states (2.8(a), commutative monoids); each has a route written here from sections on main, and no further source is cited.
- Licence: openai/math is Apache-2.0 with the copyright placeholder unfilled; `exists_decomposition_of_gap_budget` follows its `decompose` (RankCircuits/PF/Characters.lean) in content, with other names and binders.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3dab7fe22d617b72ced764cae02ef5c8925f67dd", "job": "REV-PKG-PressureLawsAndTaggedPacketsPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
