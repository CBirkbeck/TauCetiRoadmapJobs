<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42518#issuecomment-7979312639 -->
Review (claude) of aeeac24

Verdict: needs_changes

**Source independence:** 19 passages compared with 20 source texts (the manuscript and 19 library files), none shared beyond formulas and the manuscript's title; largest share OAI26lib, 12 of the 13 locator lines; contents compared with OAI26RHE (its 3.1.2–3.1.4 and 3.4.1–3.4.8): independent, and the library is a set of Lean files with no table of contents, whose import order the dependency lines force.

**Research link:** the cost class, chip agreement and the product formula for menus are prerequisites of the packet estimates of the pressure chapter (§3.4) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed); 2.8 applies the transference bound cited from Regev's lectures by GeometryOfNumbersAndQuadraticArithmetic §4.4.12. Rests on the README and OAI26RHE.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics, and importance and fit are met for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits, read at commit 25d68c0) carries every headline target and central notion here. The field is number theory. No source author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The API bullet of 1.5 that pulling back a tape keeps used(t) is false for a map of labels that is not surjective.

   An implementer who states this bullet as written states a false lemma, and a reader who relies on it would carry the disjointness hypothesis of the engine law prod across a pull-back along any map. 1.5 says that tapes "pull back along maps of labels, by composing the coefficients", for any map, and its API then says "pulling back a tape keeps used(t)" (the bullet *Tapes*). Take α = {1, 2}, β = {1}, g : β → α with g(1) = 1, and the signal z = c·X_r with c the indicator function of {2}. Then c ≠ 0, so vars(z) = {r}, and for the tape t with the single tap (z, p), used(t) = {r}. The pulled-back coefficient is c∘g = 0, so the pulled-back signal is 0, with no variable, and the pulled-back tape has used = ∅ ≠ {r}. In the library, pulling back a signal is `MvPolynomial.map` along f ↦ f∘g (OAI26lib Chip/Syntax.lean, signalPull, Extra.pull), which can kill coefficients; the library states no such invariance. The plan's API entry for 1.5 has the same sentence ("used is additive and pull-back invariant").

   The smallest change: "pulling a tape back along g gives a tape whose used set is contained in used(t), with equality when g is surjective (as for a bijection and for the projections of a product of nonempty sets, the maps of the laws pull and prod)". On the instance above this reads ∅ ⊆ {r}, which holds; for a surjective g, f ↦ f∘g is injective on coefficients, so no monomial is lost, and a split keeps its row name in either case. The same wording goes into the plan's API entry.

**Summary.** Both findings of the first round are repaired, and so are its four small corrections and two format notes; the statements again agree with the formal library at every declaration I opened, and every supplier citation resolves at the heads as they are now. Changes are needed for one reason: an API bullet of 1.5 says that pulling a tape back along a map of labels keeps its set of used variables, which fails for a map that is not surjective (R01). There are one small correction and two format notes, none blocking. One matter of ownership is for the human reviewers: the design of ArithmeticTensorProductFormulaPartX now on the board states the definitions of 1.1 and 1.13 as its own.

## The findings of the first round

| Earlier remark | Repaired passage | State |
| --- | --- | --- |
| F01 (P2), the Gaussian field in 2.8 | "(b) asks 2β ≥ 4·log 2, that is β ≥ 2·log 2 ≈ 1.386294, and then R_w = e^β/2 ≥ 2 exceeds √2/4 ≈ 0.353553" (2.8, Checks); the plan's test of 2.8(b) reads the same | repaired; recomputed: 2n_K·log n_K = 4·log 2 = 2.772589, β ≥ 1.386294, e^β/2 ≥ 2 |
| F02 (P2), unsigned citations of ArithmeticTensorProductFormulaPartII | "ArithmeticTensorProductFormulaPartII §§3.1–3.5, 4.1–4.6 and 5.1–5.4" (2.9), "§§3.3, 3.5, 4.1, 5.1–5.4 and 6.1–6.5" (3.10), and so on every `*Needs:*` line and in the three Dependencies paragraphs | repaired; no unsigned citation of that roadmap is left (0 occurrences), and the section check now reads that supplier at its open head |
| C01, names of the end goals | "(ZerosOfEllipticLFunctions) … (RankAndOrderOfVanishing) … (TateShafarevichFiniteness)" in the Summary | repaired |
| C02, consumers in the present tense | "The consumers below are planned, except the library's assembly and the citations by subject at the end"; "is to use"; "are outside this roadmap: the arenas are planned for …" | repaired |
| C03, two owners of invariant means; remarks on the `*Needs:*` line of 1.4 | "cite AmenableGroups §9.7 for a translation-invariant normalised positive functional on the bounded functions, and 1.4(c) for an invariant mean in the sense of 1.4"; the `*Needs:*` line has prerequisites only, and the sentence after it says which route needs what | repaired |
| C04, two Checks | "no proper filter of states is good" (2.6); "only when α has at most one element" (1.2) | repaired |
| N01, N02 | the narrating clauses are gone; GeometryOfNumbersAndQuadraticArithmetic §4.4.14 is off the `*Needs:*` line of 2.8 and stays in the comparison | repaired |

The pattern of F01 (a budget computed from 2n_K·log n_K) occurs in the Summary, in 2.8(b), in the Check on ℚ and in the Check on ℚ(i); all four agree. The pattern of F02 was looked for on every `*Needs:*` line and Dependencies paragraph and for every supplier; all are signed.

## C01 — 1.3 takes certificates from PressureLawsAndTaggedPackets §2.5 without saying that the standing condition on the bands there is not part of a certificate.

1.3 says that certificates "are those of PressureLawsAndTaggedPackets §2.5 for the family (b_i, z_i), with u in place of the reading r there; that section asks nothing of the values of r". The paragraph of §2.5 that defines certificates opens with a finite place v = (p, ι_v) and bands with b_i ≤ p·a_i, a condition that belongs to spread families. The library's certificate (OAI26lib Config/Cost.lean, Cert) takes any bands and no finite place, and the law cert of 1.3 is meant for all of them. One clause would settle it: "for any bands b_i; the condition b_i ≤ p·a_i of that paragraph concerns spread families and is not asked here".

## N01 — The API of 1.5 cites PressureLawsAndTaggedPackets §1.2 for "Λ gives finite mass to the complement of every ball about 0", which that section does not state in these words.

§1.2 gives Λ({⟨x, ·⟩ > c}) = 1/c for a unit vector x. The complement of the ball of radius ρ in dimension n lies in the 2n half-spaces {±⟨e_j, ·⟩ > ρ/√n}, of total mass 2n·√n/ρ. Saying "by the half-space masses of §1.2" would give the reader the step.

## N02 — The Numbering paragraph of the Conventions refers to "the filed text of this roadmap", which a reader of the roadmap cannot open.

"The numbering §1–§12 that the other parts of the family use" says the same without naming a text outside the roadmap; the column head "Filed" likewise.

## Verified sound

- **Principles.** No route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no copied passage, no algorithm. The design has no Lean file. Elaboration: not available (this lane does not elaborate; nothing to elaborate at the design stage).
- **Sources, the seeded sample (13 of 13).** I read in the cached text of the library Scene.lean, Config/Syntax.lean, Config/Cost.lean, Mean.lean, Chip/Book.lean, Chip/Syntax.lean, Chip/Engine.lean, Chip/Interface.lean, Modular/Comparison.lean, MNP.lean, Scene/Prices.lean, PF.lean, PF/Rep.lean, PF/Menu.lean, PF/Characters.lean, Place/Product.lean (finsum_log), Aero/Inner.lean, Aero/Chipped.lean, Aero/Result.lean and EllipticRank/Apex/Bank/FromScene.lean. 1.1 (Site, core, shift, Apt.site, Step, Mix and the eleven laws), 1.2 (Band.rate, Record, Sensor, Config, Sep, Good, Valid, Holds, record, sensor, mask, pull, prod, shift, scale, Mix), 1.3 (Flavor, NA, Fees, total, cluster, Cert, bound, and the twenty fields of Costs with their hypotheses), 1.4 (Bounded, Mean, map, exists_by_tests, invariant), 1.5 (the sixteen laws of Engine, Free with its six rules, tapBill, splitBill, TapGood, SplitGood, AtMost, Has, HasBook, Mix, minus, plus, sensorSplit, reading, Agree with `I : Type 1` and `[Infinite R]`), 1.13 (Small, Pure, Mixture, Error, Approx, Comparison, Respects, Distances, ModularPrices), 2.6 (State, Good, Rep, Cold, Hot, Warm, bind, Mode), 2.7 (Round, cost, Card with its four conditions, Menu, play, eval, tendsto, bounded, pay, scale, Means, Formula), 2.8(a) (gap = 16 to the real dimension of ℂ^(Arch K), spots, spots_log_nonneg, local_admits, decompose), 2.9 (exists_formula), 3.10 (Inner, cold, fin, w with log w = k·log v/t, engine under the nominal hypothesis, engine_empty, agree) and 3.11 (Config.exists_costs, from_scene) say what those declarations say. In the manuscript (OAI26RHE) the locators of 3.12 hold: Theorem 3.5 and (3.1) on p. 114, 3.1.2 p. 115, (3.2) p. 116, 3.1.3 p. 117, 3.1.4 p. 119, Definition 3.19 p. 120, 3.4.1 p. 173, 3.4.1.2 p. 174, 3.4.2 p. 175, 3.4.3 p. 176, Definition 3.56 p. 177 (with the linear programming duality of item 6), 3.4.4 and Definition 3.57 p. 178, the basis formula p. 179 (its greedy argument on p. 181, still in 3.4.4), 3.4.5 p. 181, 3.4.6 p. 183, 3.4.7 and 3.4.8 p. 184.
- **Supplier citations, resolved at the heads as they are now.** ArithmeticTensorProductFormulaPartII (open pull request): §§1.1, 3.1 (layouts separate and glue; finite support for finite X), 3.2 (laws (1)–(5), pair distance), 3.3 (crude prices of charge k with a flag, width, distance), 3.5(v), 4.1(a) (d a pseudometric; P(wire) = d·ln#X), 4.2(b), 4.3(e), 4.4(d) (S ⊔ I for any set I), 4.6(c), 5.2(a), 6.1 (pairs, fitting, profiles, books, devices, mask(r, F, G, z)), 6.2 (≤, ≡, hc(D, c) = D·(−ln(1 − e^(−c/D))), hc(0, c) = 0), 6.3(a), 6.4(f), 7.4 and 9.1(a) exist and state what is used. ArithmeticTensorProductFormula §1.1 (its open head has moved since the first round): w(S) = √(2π)·∫ max ⟨g, x⟩ dγ, w(∅) = 0, w({x}) = 0, w({0, e}) = ‖e‖, unchanged. PressureLawsAndTaggedPackets §§1.1, 1.2, 2.5, 2.10 and its Conventions (Arch K, finite places, bands, log#, rangeLog): as cited (C01, N01). ArithmeticTensorPricesPartII §4.1: the minimax lemma with the three hypotheses restated in 1.4. On main: AmenableGroups §6.3 and §9.2 (index type arbitrary, maps need not be invertible); LocallyCompactAbelianGroups §§0.5 and 1.4; GeometryOfNumbersAndQuadraticArithmetic 4.4.12 and 4.4.14; ArithmeticTensorPrices §2.5 (centres c_v in K_v, normalised form r^r·abs(d_K) ≤ Π R_v·Π R_w^(m_w)) and §4.2; ConvexAnalysisAndDuality §3.2; ArithmeticTensorPricesPartII §2.2.
- **The planned addition.** AmenableGroups is on main; its Layer 9, "fixed points of affine actions", ends at §9.6 and its README mentions no 9.7. The statement is general (any nonempty commutative semigroup), belongs to that layer (a direct application of §9.2 on the weak-* compact convex set of means), and is stated by no roadmap on main or open pull request, nor by Mathlib or Tau Ceti (searched by object; Tau Ceti's `TauCeti.Mean` and `TauCeti.Amenable` are on uniformly continuous bounded functions of a topological group). The plan declares it and the README lists it under AmenableGroups as the section the package adds.
- **Library names at the pins.** `NumberField.prod_abs_eq_one` (NumberTheory/NumberField/ProductFormula.lean), `Algebra.norm_eq_prod_embeddings` (RingTheory/Norm/Transitivity.lean), `Module.Baer.of_divisible` (Algebra/Category/Grp/Injective.lean), `Module.Baer.extension_property_addMonoidHom` (Algebra/Module/Injective.lean), `FractionalIdeal.dual` (RingTheory/DedekindDomain/Different.lean), `PadicComplex` (NumberTheory/Padics/Complex.lean), `riesz_extension` (Analysis/Convex/Cone/Extension.lean), `WeakDual.isCompact_closedBall` (Analysis/Normed/Module/WeakDual.lean), `LinearMap.exists_extend` (LinearAlgebra/Basis/VectorSpace.lean), `Filter.limUnder` (Topology/Defs/Filter.lean), `UnitAddCircle` (Topology/Instances/AddCircle/Real.lean), `NumberField.RingOfIntegers` (NumberTheory/NumberField/Basic.lean).
- **Duplication.** No roadmap on main or open roadmap pull request states chip agreement, modular tables, configurations with costs, engines or the decomposition of characters of O_K over places (searched by object). The design of ArithmeticTensorProductFormulaPartX on the board does state the definitions of 1.1 and 1.13; see the next point.
- **Ownership against the board.** The design of ArithmeticTensorProductFormulaPartX (board pull request 43492, opened after the first round) states, as owned there, heights, pure kernels, mixtures and approximation (its 1.1), modular comparison (1.2), respecting prices (1.5), modular tables (2.1), sites, steps and mixes (2.4) and scenes with modular prices (2.5), and lists this roadmap as a consumer of its 2.4 and 2.5. This design states the same definitions in 1.1 and 1.13 and expects that roadmap to cite them. The two texts agree on every definition I compared (the finite product of that 1.1 and the `finprod` of 1.13 give the same pure kernels on tensors of finite index set). This roadmap is the owner by the rule on a notion needed from a later roadmap: that roadmap needs ArithmeticTensorProductFormulaPartIX and is not in the merge order, while this one is placed right after ArithmeticTensorProductFormulaPartII, so it cannot cite it, and the definitions are stated here. The design of PressureLawsAndTaggedPacketsPartIII on the board (board pull request 43491) cites this roadmap's §§1.1 and 1.13 for them. The change, a citation in place of the restatement, is for the design of ArithmeticTensorProductFormulaPartX; nothing changes here. It is listed for the human reviewers.
- Overlap check: read ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormula, PressureLawsAndTaggedPackets, ArithmeticTensorPricesPartII, ArithmeticTensorPrices and AmenableGroups; shared objects and owners: scenes, frames, Λ and certificates (PressureLawsAndTaggedPackets, cited); pairs, books, devices and crude prices (ArithmeticTensorProductFormulaPartII, cited); the minimax lemma on bounded functions (ArithmeticTensorPricesPartII §4.1, cited; means on all functions are 1.4 here); invariant functionals on bounded functions of a commutative semigroup (AmenableGroups, the planned §9.7; 1.4(c) owns the means in the sense of 1.4); nothing owned twice among roadmaps on main and open roadmap pull requests.
- **Completeness.** Every section has a `*Needs:*` line, a status and locators; the layers end with Examples and Dependencies; the organisation (cost class, product formula, costs) is the roadmap's own and is forced by the dependency lines (2.9 needs 1.4, 1.13, 2.6–2.8; 3.11 needs 2.9 and 3.10).
- Downstream use: costs with chip agreement from modular prices (3.11(c); the statement the later parts and the library's assembly take), 5 clauses: scene → PressureLawsAndTaggedPackets §1.1; modular prices → 1.13, on ArithmeticTensorProductFormulaPartII §§3.1, 3.2; number field K and v : K → ℂ_p → Mathlib `NumberField`, `PadicComplex`; costs → 1.3; chip agreement → 1.5 (engines 1.5, means 1.4, valid c 1.2).
- Downstream use: characters over places (2.8, the first headline), 5 clauses: O_K, ℂ, ℂ_p, ℝ/ℤ → Mathlib; places and spots → Conventions and 2.8; admitted at β → 2.8; the budget → 2.8(a), (b); the sum formula → 2.8.
- Downstream use: the cost class (1.3; what Parts III and IV are to take), 6 clauses: scene and sites → PressureLawsAndTaggedPackets §1.1 and 1.1; configurations, validity, holding → 1.2; flavours and fees → 1.3; Gaussian width → ArithmeticTensorProductFormula §1.1; Step and Mix → 1.1; certificates → PressureLawsAndTaggedPackets §2.5 (C01).
- The Summary opens with the end goals and the chain to them, as the filed text gives them.
- Filed text: 12 sections compared; departures: none. As in the first round: the filed citations of ArithmeticTensorProductFormulaPartX §§4(b) and 5 (filed text §§1 and 9, board issue 40893) name a roadmap that cannot be a supplier, and its definitions are stated here as 1.1 and 1.13 with a sentence saying whose subject they are; the filed Classification of §8 is carried as the route of the added 2.8(b), with the filed statement kept as (a); the filed statement of §10(a) for a number field is kept as the case of (a) stated for any field, which the filed text itself records for the library; statuses are as filed, and 1.4(b) gains a route that does not need the addition.

### Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 Step, Euclidean scene | core 0 and (0, (3, 4)); E = ℝ², a = id | ‖p − q‖ = √(0 + 9 + 16) = 5; a linear isometry keeps it | Step is the distance of ℝ³ | none |
| 1.1 Step, linear functionals | a(v) = v/d, p = (0, 0), q = (0, d) | site(q) = (0, 1), ‖p − q‖ = d for every d > 0 | steps do not determine distances | none |
| 1.1(i) | t = −1 in t·shift_r(x) | (−x₁ − r, (−1)·y) on both sides | holds for all real t, as stated | none |
| 1.2 rate | (1, 2) | log(9/8) = 0.117783; half of it 0.058892 | as stated | none |
| 1.2 validity of 0 | #α = 0, 1, 2 | Sep(0) holds, holds, fails | "at most one element" true | none |
| 1.2 API, pull keeps validity | injective e | related by all pulled records ⟹ e(a) = e(b) ⟹ a = b | holds | none |
| 1.3 diag against pair | two points at distance 5, two labels | w({p, q}) = √(2π)·E(⟨g, q − p⟩⁺) = 5; both laws 5·log 2 = 3.465736; without √(2π), 1.382629 | consistent | none |
| 1.3 API, flavours agree | valid x, no sensor | arch_le: C_σ − C_cold ≤ 0; pf at ∅: Σ ≥ 0, so all 0; pf at {v} with fin_le: 0 | holds | none |
| 1.3 non-example | linear-functional scene, d = 1, 2 | log 2 against 2·log 2 | no costs | none |
| 1.3 consistency of diag | two apartments through one finite set of sites | w depends on the pairwise distances only (isometry class, translation invariant since E⟨g, c⟩ = 0) | no clash when steps determine distances | none |
| 1.4(a) at I = ∅ | f = 0, bound −1 | −1 is an upper bound and −1 < 0 | hypothesis fails, as it must | none |
| 1.4(c) telescoping | n summands, box of N^n points | k-th sum ≥ −2C_k·N^(n−1); average ≥ −Σ 2C_k/N → 0 | b ≥ 0; no neutral element used | none |
| 1.4 Check on ℕ | 1_{0}, 1_{k} | 1_{0}(· + 1) = 0; 1_{k}(· + k) = 1_{0} | invariant means vanish on finite sets | none |
| 1.5 tap bill | row (0, 1), other (1, 0), p = (1, 1/2) | ∫_(1/2)^1 (k − 1/2)/k² dk = log 2 − 1/2; ∫_1^∞ dk/(2k²) = 1/2; total 0.693147 | as stated | none |
| 1.5 trivial engines | E ≡ 0, E ≡ +∞ against the sixteen laws | 0: d ≥ 0, rangeLog ≥ 0, w(r) ≥ w(s), log((2a + b)/(a + b)) > 0, AtMost of bills ≥ 0 gives b ≥ 0; ∞: real hypotheses fail, ∞ + x = ∞ | both are engines; neither witnesses agreement (pair gives log 2) | none |
| 1.5 API, used under pull-back | α = {1, 2}, β = {1}, z = 1_{2}·X_r | used(t) = {r}; pulled coefficient 0, used = ∅ | false as stated | R01 |
| 1.5 API, bills finite | TapGood | integrand ≤ max(0, b_p − b_q), zero where (b_p − b_row) + ⟨y_p − y_row, k⟩ < 0; mass off a ball ≤ 2n·√n/ρ | finite | N01 |
| 1.13 reflexivity | kernel Π_s [x ~_s y] | entries 0 or 1, height 0, one pure term; equals [x = y] since layouts separate; error 0 | holds | none |
| 1.13 non-example | entry 1, u = 0, c = 1 | abs(1 − 2^n·z) ≥ 1 > 2^(−n) for n ≥ 1 | fails as stated | none |
| 2.6 zoom | r > 0 | charge (k/t)/r; distance d(rx, ry)/r → rρ/r = ρ; core abs(rx − ry)/r; log-rate term divided by r | a representative at k/r | none |
| 2.6 no representatives | Step(x, y, 1) and Step(x, y, 2); the filter ⊥ | a proper filter has one limit; ⊥ meets all four conditions | "no proper filter" true | none |
| 2.7 empty menu | floor φ | c = f = a = φ; 0 ≤ 0 in each law | laws hold | none |
| 2.7 constant round | entry 1 on one point | P = 2P and P ≠ −∞ (T ≠ 0), so P = 0 | cost 0 | none |
| 2.8(a) step 2 | x ≠ 0, G(x) = 0, ‖F(x)‖ < gap | Σ_w (log abs(x)_w + β(w)) < #spots·log gap ≤ Σ β | contradicts step 1 | none |
| 2.8(a) step 3 | n_K = 1, 2 | abs(ℓ) ≤ 2r/gap; 4·n^(3/2) = 4, 11.31 against 16^(2n) = 256, 65536 | ‖u(y)‖ ≤ ‖y‖ | none |
| 2.8(b), headline | K = ℚ, s = {v} at p, β(∞) = −B, β(v) = B | k = least integer > B/log p; 𝔟 = p^k·ℤ, N(𝔟) > e^B; θ + p^(−k)·ℤ has a point within p^(−k)/2 < e^(−B) = R; ψ_v vanishes where abs(z) < e^(−B), else 1/2 < e^B·abs(z) | decomposition exists at budget sum 0 = 2n·log n | none |
| 2.8(b) reduction | general K | n^n·abs(d) ≤ N(𝔟)·abs(d)·e^(Σ m_w β*)/n^n ⟺ log N(𝔟) + Σ m_w β* ≥ 2n·log n; per 𝔭 at most e·f places, each β(v) < k·log p/e, sum ≤ k·f·log p; Σ abs(ℓ_σ) = (r₁ + 2r₂)/n = 1 | holds | none |
| 2.8 Check, ℚ | χ(x) = x/2, s = ∅ | ‖ψ(1)‖ = 1/2; e^(−1) = 0.367879 < 1/2; log 256 = 5.545177 | as stated | none |
| 2.8 Check, ℚ(i) | equal budgets | 4·log 2 = 2.772589; β ≥ 1.386294; R_w ≥ 2 > 0.353553 | repaired text true | none |
| 2.8, (a) from (b) | n = 1, 2, 3 | (b): 0, 2.772589, 6.591674; (a) at least 5.545177, 22.180710, 49.906597 | (a) is a case | none |
| 2.9 hypothesis | linear-functional scene | no representative, no mean on Cold(S), no formula; no modular prices | consistent | none |
| 3.10 price of a state | fin(v), p = 3, t = 2; cold | 3^(−1/2) = 0.577350; k = 0 gives the trivial absolute value | as stated | none |
| 3.10 mask | F = ∅ | bundle(∅, X) = pure(1), unit of the product | row(rear, tap(front, z + X)) up to ≡ | none |
| 3.10 coin | D = 2, c = 1; size 0 | 2·(−log(1 − e^(−1/2))) = 1.865504; hc(0, 0) = 0 | as stated | none |
| 3.11 fee | band (1, 2), one value | 4·(log 2 + 0 + 1) = 6.772589 ≥ 1 | as stated | none |
| 3.11(c), headline | S with modular prices, K a number field | 2.9 gives F; (a) at F | follows | none |
| 3.12(8) | the factor of ν_t | (2/t)·Σ_n Law((t/n)U) is a Riemann sum of step 1/t for 2∫ Law(U/s) ds = Λ; the factor 2t would diverge | 2/t | none |

### Dependency check and section check

```
candidate: PressureLawsAndTaggedPacketsPartII is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 87 roadmaps, 353 edges, 0 problem(s)
```

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 0 finding(s) against 8ea83c6325cc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD and no CYCLE line. The one citation found nowhere, AmenableGroups §9.7, is the planned addition.

Source independence: 19 passages compared with 20 source texts (the manuscript and 19 library files), none shared beyond formulas and the manuscript's title; largest share OAI26lib, 12 of the 13 locator lines; contents compared with OAI26RHE (its 3.1.2–3.1.4 and 3.4.1–3.4.8): independent, and the library is a set of Lean files with no table of contents, whose import order the dependency lines force.

Research link: the cost class, chip agreement and the product formula for menus are prerequisites of the packet estimates of the pressure chapter (§3.4) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed); 2.8 applies the transference bound cited from Regev's lectures by GeometryOfNumbersAndQuadraticArithmetic §4.4.12. Rests on the README and OAI26RHE.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics, and importance and fit are met for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits, read at commit 25d68c0) carries every headline target and central notion here. The field is number theory. No source author matches the pull request's author.

## Not verifiable

- The files of PF/ and Aero/ named in the outline routes of 2.9, 3.10 and 3.11, other than PF.lean, PF/Rep.lean, PF/Menu.lean, PF/Characters.lean, Aero/Inner.lean, Aero/Chipped.lean and Aero/Result.lean, are not in the sources cache; the outline steps (markets, auctions, charts, games, books, germs, boards, tickets, meshes) were not checked against them. The statements and their final declarations were.
- PF/Query.lean (Admits) is not in the cache; its meaning is read from local_admits in PF/Characters.lean.
- In the text extraction of the manuscript the fraction of Definition 3.57 is flattened (OAI26RHE line 9173), so 2/t was not read on the page; it is the only factor consistent with the Λ of the same definition (the last row of the table).
- PressureLawsAndTaggedPacketsPartIV to PartXII and ActivationOfProjectedProducts are nowhere I can read.

## Source issues

- none

## For the human reviewers

- Ownership: the design of ArithmeticTensorProductFormulaPartX (board pull request 43492, its 1.1, 1.2, 1.5, 2.1, 2.4, 2.5) and this design (1.1, 1.13) each state sites, steps, mixes, modular comparison, modular tables and modular prices of a scene, and each names the other as the one that cites.
- PressureLawsAndTaggedPackets (open pull request, Downstream consumers and Scope) says the planned Part II would prove instances of the world rules, pressure laws, harvest, rebates and Gaussian coupons; this design assigns those to later parts.
- Licence: the definitions restate Lean declarations of openai/math (Apache-2.0, the copyright placeholder unfilled, files without a copyright line); a later `Suggested.lean` would follow those declarations closely.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "aeeac248b816c165f0410205cf57702283d211ad", "job": "REV-DESIGN-PressureLawsAndTaggedPacketsPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
