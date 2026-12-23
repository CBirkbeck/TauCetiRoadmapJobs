<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44000#issuecomment-8001542055 -->
Red team round 1 pass b (claude) of 6574443

Verdict: needs_changes

**Source independence:** 16 passages compared with 3 sources (the 9 manuscript locators above, and the docstrings of Small, Pure, Mixture, Comparison, Hit, Flats and Ready in OAI26lib), none shared beyond single terms; largest share OAI26lib, 30 of 31 Locators lines; contents compared with the folder tree of OAI26lib (RankCircuits/Modular, ModGeo, Scene; EllipticRank/Star) and with OAI26RHE Sections 3.3.1–3.3.8: independent, the order of Layers 1–4 and of 3.5–3.12 being forced by the `*Needs:*` lines (3.7 needs 3.5 and 3.6, 3.8 needs 3.7, 3.11 needs 3.8–3.10, 3.12 needs 3.11) and differing from the filed order and from the manuscript's.

**Research link:** Layers 1–4 state, as the formal library of OpenAI (2026) has them, the modular comparison of OpenAI, *Arithmetic tensor geometry* (2026), Definition 5.1, and a form of Theorem 3.43 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026); 1.6 is compared with Strassen's duality. Rests on the README and those sources.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the three headlines are declarations of github.com/openai/math (comparison_iff, growAxes with Rich.sub, prices), read at commit 25d68c0, which meets the tests of published mathematics, personal mathematics, importance and fit. Field: mathematics (metric geometry of tensor functionals). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Sites, steps and mixes of a scene, modular comparison, respecting prices, modular tables and scenes with modular prices have two owners: this roadmap and PressureLawsAndTaggedPacketsPartII, each saying the other cites it

   A reader of the two texts cannot tell which one defines these notions, and the sentence here about the consumer is not true of the consumer as it stands. The accepted design of PressureLawsAndTaggedPacketsPartII on the board (`packages/PressureLawsAndTaggedPacketsPartII/design/README.md`) states, as its own sections, in §1.1 the sites ℝ × Y, core, shift, site_a, Step and Mix_t with the laws (i) and (ii), and in §1.13 heights, pure kernels of height k, mixtures, b-closeness, (b, k, r)-approximation, the comparison ⪯, prices that respect it, modular tables and "a scene has modular prices", with the same Checks (reflexivity, the entry 1 against 0, two step values). It says in both sections that their calculus and theorems are planned for ArithmeticTensorProductFormulaPartX, "which is to cite this section", and lists them under what it owns. That roadmap stands at line 535 of `merge-order/ORDER.txt`, this one at line 564, so it is the earlier of the two. This README states the same definitions and laws again in 1.1(a), 1.2(b), 1.5(a), 2.1(b), 2.4 (with (i), (ii)) and 2.5, lists them under "Owned here" in Scope and ownership (the bullets for 1.1–1.2, 1.5–1.7, 2.1–2.3 and 2.4–2.5), and says under Downstream consumers that PressureLawsAndTaggedPacketsPartII "takes a scene with modular prices (2.5, with the modular tables of 2.1) ... and uses the sites, steps and mixes of 2.4", which that design does not do. The third review of that design already recorded the conflict for its human reviewers; neither review of this roadmap's design raised it.

   The smallest repair that agrees with the merge order: in 1.1, 1.2, 1.5(a), 2.1(b), 2.4 and 2.5 say that the definitions (and, in 2.4, the laws (i) and (ii)) are those of PressureLawsAndTaggedPacketsPartII §§1.1 and 1.13, recalled here, add those two sections to the `*Needs:*` lines of 1.1, 1.2, 1.5, 2.1, 2.4 and 2.5 and to the Dependencies paragraphs, add a `### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII` entry to the supplier contracts, move these items from "Owned here" to "Owned elsewhere" (what stays owned here is the calculus, the duality, the geometry, limits and the theorems), and reword the first Downstream bullet so that it says only that the product formula of that roadmap assumes a scene with modular prices and that 4.2 supplies one for the star scene. The filed statements (the filed text, §§1, 3(a), 4(b) and 5, board issue 40876) are then carried as citations of their owner. If the maintainers decide the ownership the other way (the last section), the repair is made in the other roadmap instead, and here only the Downstream bullet stays as it is.

One finding (R01, P2), three small corrections and three format notes. No statement of the README, of `Suggested.lean` or of the three additions was found false.

## C01 — Six `*Needs:*` and Dependencies entries cite the three new CATZeroSpaces sections by layer and a description, while the routes, the statuses and the supplier contracts cite them as §5.3, §6.4 and §6.5

A reader of the `*Needs:*` lines of 3.1, 3.2, 3.4 and 3.10 (lines 415, 442, 484, 622) and of the Layer 3 Dependencies paragraph (line 670) finds "CATZeroSpaces Layer 6 (its section on wedges of rays)" where the route two lines above says "CATZeroSpaces §6.4". The units carry the ids 5.3, 6.4 and 6.5 (`additions.json`), so the needs lines would read `CATZeroSpaces §6.4`, `CATZeroSpaces §6.5` and `CATZeroSpaces §5.3` once the units are in the supplier.

## C02 — The route of 3.1(i) derives "line_(δ,δ′) is an isometric embedding for every δ ≠ δ′" from a section that states only that some geodesic line passes through two given points

CATZeroSpaces §6.4 gives, for two points, one geodesic line through the vertex containing them; it does not say that each of the maps line_(δ,δ′) of 3.1(a) preserves distances, which is the second clause of (i) and what 3.2 (charts) and 3.11 (the filling with line_(1,2)) use. The clause is immediate from the distance of (a) (|τ − τ′| on one ray, τ + |τ′| across the origin); one sentence saying so in the route makes "T1 given CATZeroSpaces §6.4" complete.

## C03 — The supplier contract for ArithmeticTensorProductFormulaPartII lists §3.4, clause (iii) (folding), which no section here uses

No `*Needs:*` line and no route cites ArithmeticTensorProductFormulaPartII §3.4; the routes of 1.6 and 2.6 go through §3.5(v), which rests on it there. Either drop the clause from the contract (line 834) and from the Scope list (line 797), or say that it is used only through §3.5.

## N01 — In `Suggested.lean`, `GroveSpace`, `StarSceneSite` and the `Fact (1 ≤ (2 : ℝ≥0))` instance (README 3.2) stand under the comment "Layer 4", after the theorems of 4.1

## N02 — The route of 3.9 rescales a modular price by d_q(v, root), which is 2.2(iii), and its `*Needs:*` line lists 2.3 but not 2.2

## N03 — The docstring of `pow_card_add_one_le_sum_of_apexGain_le` and README 3.6 would gain from saying that the hypothesis is asked only for c > 0 (the library's form asks it for every real c), since the Lean statement is the stronger one

## Verified sound

Counts: 38 declarations of `Suggested.lean` read (8 theorems, 28 definitions and abbreviations, 2 instances), each against its elaborated signature; 4 declarations of the additions read; 31 numbered README sections and the 3 added units read whole; 172 library declaration names on the 30 `Locators:` lines that cite OAI26lib resolved in the cached files of that library at commit 25d68c0 (every one found); 9 manuscript locators verified (OAI26RHE Section 3.3, Definitions 3.41, 3.44, 3.45, 3.46–3.48, Example 3.42, Theorem 3.43 with its proof in 3.3.2–3.3.7, Theorem 3.27 as described in 4.4; ATG Definition 5.1 and Lemma 5.2), page numbers read from the running heads (156, 157, 158, 166, 172; ATG 12); the 47 Checks of the README and the 9 of the units read against their sections, those with values recomputed (table below); 58 supplier citations on `*Needs:*` lines opened, with the 5 of the units (table below), and 10 comparison citations opened (ArithmeticTensorPricesPartII §§5.1, 5.2; AsymptoticSpectra §1.2; ContinuumRandomTrees §1.1; CATZeroSpacesPartII §3.4 at its open head; ContinuousRankLatticesAndFiltrationsPartII §6.1(a); ArithmeticTensorProductFormulaPartIII §10.1; ArithmeticTensorProductFormulaPartII §6.5; CATZeroSpaces §§1.1, 6.1).

**Restated definitions.** `IsLayout`, `prodData`, `IsSupportedIn`, `IsPureKernel`, `IsBlockFamily`, `PriceFn`, `softMax`, `logCharge` and `IsPrice` are character for character the definitions of `TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/Suggested.lean` at its open head (compared mechanically); `mapData` and `powData` are not in that file and realise the transport and powers of its §3.1; `gaussianWidth` has the normalisation √(2π) of ArithmeticTensorProductFormula §1.1.

**The library's forms.** `ModularLE`, `HasHeight`, `IsMixture`, `IsCloseToMultiple`, `IsApproximatedBy` agree with Comparison, Small, Mixture, Error, Approx of RankCircuits/Modular/Comparison.lean (0 < c, rate `n / c`, output index first). The one change, a finite product over a set of sites in place of the pointwise `finprod` over all sites, is sound: on finite index sets the factors off the support of L × M are constants, and if infinitely many differ from 1 the `finprod` is 1 at every argument. `modularLE_iff_forall_respectsComparison` has the hypotheses of comparison_iff ([Finite S] [Nonempty S], finite index sets). `IsRichSpace`, `HasEuclideanCharts`, 3.8, 3.7(ii), 3.7(iii), 3.5(iv), the readiness of 3.9 and its conclusion, and 3.11 have the hypotheses of Rich, Flats, Rich.fire, screen, test, dual, Ready, Ready.clone and Rich.step. St/Main.lean (growAxes, step, prices, star_done) is as 3.12, 3.3 and 4.2 describe it.

**Adversarial pass (values computed).**

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 heights, closeness (API and Checks) | 3/4, 5, 1/3; 2^b + 2^(−b); 1.5·2^(−b); e + e′ | 4·3/4 = 3, 2·3/4 = 3/2; 8·5 = 40, 5 > 4; z = 1 error 2^(−b); z ≠ 0 error ≥ 2^b − 1.5·2^(−b) > 2^(−b) iff 4^b > 2.5; sum within 2^(−(b−1)) of 2^(b−1)·2(z + z′) | true | none |
| 1.2 Remark (⪯ against ⪯₂) | c = 1; ε, c given | ε < 1/c gives εn ≤ ⌊n/c⌋ for n ≥ 1/(1/c − ε); c′ = max(c, ⌈1/ε⌉) gives ⌊n/c′⌋ ≤ εn and c′n ≥ cn; all-ones matrix at sites outside s₀ has height 0 | true | none |
| 1.3(i), one-site Check | t = 1/3, u = 1; t = 3, u = 1 on one site | 3^(−n) rounded to a multiple of 2^(−cn): one kernel of height cn; 3^n an integer of height 2n | t ⪯ u both times | none |
| 1.3(iii) | S empty, S′ nonempty | kernels on S are the constants 1; a mixture is an integer m ≤ 2^r; same witness on S′ | true | none |
| ⪯ on the empty site set | t = 3, u = 1 | c = 1: 3^n mod 2^n ∈ [0, 2^n) allowed; c = 2: 3^n > 2^⌊n/2⌋ and 4^n − 3^n > 4^(−n) | fails at c = 2; "finite nonempty" in 1.3 and 1.6 is not idle | none |
| 1.4(vi) | u = 0, t = 2; t = q ≠ 0 | 2^n against 4^n·ℤ: error 2^n or ≥ 4^n − 2^n; q^n against 2^(cn)ℤ with 2^c > \|q\| + 1 | no t ≠ 0 is ⪯ 0, on any site set, empty included | none |
| 1.4(vii) | t = (2, 4); general t | t′ = (1, 2); entry at x ≠ x₀ gets d^(number of differing sites ≥ 1) | integral with entry 1 | none |
| 1.5(i), (i′) | laws (1)–(5); empty family; S empty | block family: x ~ x gives disjoint supports; `softMax 0` of the empty family is ⊥ = value of the zero sum | a price at width 0 | none |
| 1.6(ii) both sides | t = 0; X empty; Y empty with t ≠ 0; one site | −∞ ≤ anything and (L, 0) ⪯ (M, u); u = 0 fails on the left by (vi) and on the right at the price of 1.5(i) | agree | none |
| 1.6 route, step 2 | W(S) = 0; W(S) > 0 | 0 ≤ P ≤ 0; P(t) ≤ P(w) − W(S) ln 2 < ln 2 | as stated | none |
| 1.7 | two sites, I₂ against ⟨1⟩ | log₂ rank: 1 > 0 | separates | none |
| 2.1 Check, 2.1(i) | I empty | (vi) after transport to a point | preserves | none |
| 2.2 Check (ℓ∞) | a = (0,0), b = (2,0), m = (1,1), z = (1,−1) | 4 against 1/2 + 1/2 − 1 = 0 | excluded | none |
| 2.2(iii), (iii′) | compositions | (f∘b)_* = f_*∘b_*; trivial^r = trivial | true | none |
| 2.5 Check | Y = ℝ², c ∈ {1, 2} | r = 1 and r = 1/2 for one pair | no modular prices | none |
| 2.7 Check | P_i = i·P | i·‖a − b‖·ln 2 → ∞ | no limit | none |
| 3.1 Checks | (1,1), (2,2), (2,1); line_(1,1) | 3; 1; 2; 0 against 2 | true | none |
| `TripodSpace` | r·e_δ, r′·e_δ′ in ℓ¹ | \|r − r′\| on one axis, r + r′ across | the tree distance | none |
| 3.2 Check | tip_0(1), tip_1(2) | gap = 1 + 1; chart sends (1,0), (0,1) to them, √2 | true | none |
| `GroveSpace`, `StarSceneSite` | `Finsupp.dist_def` at p = 2, `WithLp.prod_dist_eq_add` | (Σ d(x_i, y_i)²)^(1/2); (\|x₁ − y₁\|² + gap)^(1/2) | the README's D | none |
| 3.3 Checks | three tips; I = ∅ | ⟨v_r, v_s⟩ = −1 forces v₁ = −v₀ = v₂, then ‖v₁ − v₂‖ = 0 ≠ 2; gap(a(1), a(0)) = 0 ≠ 1 | true | none |
| 3.4 Check (base point) | o = (1,1), points (1,2), (1,0) | ‖v‖ = ‖w‖ = ‖v − w‖ = 2; both midpoints go to the origin; ‖v/2 − w/2‖ = 1 | no chart through o | none |
| 3.5 | D < 0; width 0 | a = 0, v one entry: 0 + bD ln 2 < 0, so Hit holds for every D < 0 and (iv) is not contradicted there; at width 0, 0 + bD ln 2 < 0 fails for D ≥ 0 | consistent | none |
| 3.5(v) | A = u, B = s ∪ v; J chain | A ∩ B ⊇ s; W(s∪J∪{z}) − W(s∪J) ≤ W(J∪{z}) − W(J) ≤ 0 | true | none |
| 3.6 | n = 0; c = 0; I empty; n = 1, D = 1.9, a = (1, 1) | gain = a; gain(0, a) = a; hypothesis gain(c, D) ≤ 0 is false; 1.9 ≤ 2 while 3.61 > 2; sup c^n gain(c, a) = a^(n+1)·M | true; Lean hypothesis (c > 0 only) is weaker than the library's | none |
| 3.7 Check, steps 4–5 | ι = ∅ | Loft(∅) = ℝ; d(g(0), w) = a; b_i² = r² + a_i²; D′² − ρ²r² ≤ ρ²A² | true | none |
| 3.8 | pillar from a chart | h(x, τ) = (j(v + τ(v_i − v)), x), squared distance τ-part d(z, w_i)² | height d(z, w_i) | none |
| 3.9 | a or b on the wall | one wall leg at a, or d(a, b) = 0 with a leg at b: P(cv) ≤ 0 = P(λ), so Hit fails for D ∈ [0, 1) | readiness impossible there; the conclusion (0 on together pairs, 2 at (a, b)) is never contradictory | none |
| 3.11 step 2 | z = (o, −H) | d(z, w_i) ≤ H − r_i + d(o, x_i)²/(2(H − r_i)) < 1 + H − D for H large | 3.8 applies | none |
| 4.1 Check (four rays) | speeds per factor | equal on the four rays, Σ v_i² = 1; ≤ 3 directions at a point of T | no embedding | none |
| 4.3 Check | e(i) = e(j) | x = y, then tip(1) = tip(2) | injection needed | none |
| CATZeroSpaces 5.3 | proof steps; ℓ¹ Check; CAT(0) remark | (1 − t)‖x − b‖² ≤ (1 − t)·d(f x, f b)²; pieces isometric, (2,0) and (2,1) at 1 against 5; (1 − t)t² + t(1 − t)² − t(1 − t) = 0 | true | none |
| CATZeroSpaces 6.4 | four-point at (z, m, x, y); p ≥ D and D/2 ≤ p < D | (p − D/2)² ≤ (p² + q²)/2 − D²/4 iff q² ≥ (p − D)² | CAT(0) | none |
| CATZeroSpaces 6.5 | charts; metric clause | Pythagoras on the ℓ² sum of the F_i | true | none |

**Headline theorems.** Duality (1.6(ii)), products of lines and tripods (4.1), the star scene (4.2): all three are stated in `Suggested.lean`. Also stated: 1.3(ii), 2.8, 3.6, 3.11. Not statable and named in the module docstring: 2.6 (dual-test prices are defined neither at the pins nor in the Lean file of ArithmeticTensorPricesPartII, checked). No declaration is padding: each definition is used by a stated theorem, and no theorem follows from the library or from another one in one step.

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ArithmeticTensorProductFormulaPartII §3.1 | open head | yes | layouts on any set of sites, transport, pure kernels c·Π f_a, labels, wires, block families |
| 1.1 | ArithmeticTensorPrices §3.1 | main | yes | P-closeness, integer multiple for reals, dyadic heights |
| 1.2 | ArithmeticTensorPrices §3.1 | main | yes | P-closeness, integer multiple for reals, dyadic heights |
| 1.2 | ArithmeticTensorPrices §4.1 | main | yes | ⪯₂ for dyadic tensors on J, |J| ≥ 2 |
| 1.2 | ArithmeticTensorPrices §4.2 | main | yes | modular prices; I_N ⋠₂ ⟨1⟩; flattening ranks |
| 1.3 | ArithmeticTensorProductFormulaPartII §3.1 | open head | yes | layouts on any set of sites, transport, pure kernels c·Π f_a, labels, wires, block families |
| 1.3 | ArithmeticTensorPrices §3.1 | main | yes | P-closeness, integer multiple for reals, dyadic heights |
| 1.4 | ArithmeticTensorProductFormulaPartII §3.1 | open head | yes | layouts on any set of sites, transport, pure kernels c·Π f_a, labels, wires, block families |
| 1.5 | ArithmeticTensorProductFormulaPartII §3.2 | open head | yes | laws (1)–(5) at a nonarchimedean v; dictionary with local prices; entry-size Check |
| 1.6 | ArithmeticTensorProductFormulaPartII §3.2 | open head | yes | laws (1)–(5) at a nonarchimedean v; dictionary with local prices; entry-size Check |
| 1.6 | ArithmeticTensorProductFormulaPartII §3.3 | open head | yes | crude prices of charge k, width w_P |
| 1.6 | ArithmeticTensorProductFormulaPartII §3.5 | open head | yes | (v) flag-on crude price is a price at w_P; (vi) ln 2 · dual-test price |
| 1.6 | ArithmeticTensorProductFormulaPartIII §8.1 | open head | yes | p with p(1)=1, p(xy) ≤ C_x p(y); dominated homomorphism q with p(x₀^n) < b^n for b > q(x₀) |
| 1.6 | ArithmeticTensorPricesPartII §8.4 | open head | yes | objects, dual-test prices, transaction law, (a) laws, (d) the plane |
| 1.6 | ArithmeticTensorPrices §9.3 | main | yes | (a) 0 ≤ F ≤ W(S)·log₂ R_S; (b) price system with shared-bit price W, |S| ≥ 2 |
| 1.7 | ArithmeticTensorPrices §4.1 | main | yes | ⪯₂ for dyadic tensors on J, |J| ≥ 2 |
| 1.7 | ArithmeticTensorPrices §4.2 | main | yes | modular prices; I_N ⋠₂ ⟨1⟩; flattening ranks |
| 1.7 | ArithmeticTensorPrices §9.3 | main | yes | (a) 0 ≤ F ≤ W(S)·log₂ R_S; (b) price system with shared-bit price W, |S| ≥ 2 |
| 1.7 | ArithmeticTensorProductFormulaPartII §3.2 | open head | yes | laws (1)–(5) at a nonarchimedean v; dictionary with local prices; entry-size Check |
| 2.1 | ArithmeticTensorProductFormulaPartII §3.1 | open head | yes | layouts on any set of sites, transport, pure kernels c·Π f_a, labels, wires, block families |
| 2.1 | ArithmeticTensorProductFormulaPartII §3.2 | open head | yes | laws (1)–(5) at a nonarchimedean v; dictionary with local prices; entry-size Check |
| 2.2 | ArithmeticTensorProductFormulaPartII §4.1 | open head | yes | pseudometric, wire value, pull-backs, r·P at r·W for v^r, extensions |
| 2.2 | ArithmeticTensorProductFormulaPartII §4.2 | open head | yes | (b) Busemann convexity and crossing inequality, every price |
| 2.2 | ArithmeticTensorProductFormulaPartII §4.6 | open head | yes | (c) CN inequality at every fraction |
| 2.3 | ArithmeticTensorProductFormulaPartII §4.3 | open head | yes | (e) ultrafilter limits under a bound on pair distances |
| 2.4 | PressureLawsAndTaggedPackets §1.1 | open head | yes | scene, apartments, frames, site_F |
| 2.6 | ArithmeticTensorProductFormulaPartII §3.3 | open head | yes | crude prices of charge k, width w_P |
| 2.6 | ArithmeticTensorProductFormulaPartII §3.5 | open head | yes | (v) flag-on crude price is a price at w_P; (vi) ln 2 · dual-test price |
| 2.6 | ArithmeticTensorPricesPartII §8.4 | open head | yes | objects, dual-test prices, transaction law, (a) laws, (d) the plane |
| 2.6 | PlanarPricesInPositiveCharacteristic §1.2 | open head | yes | API: x ↦ c·q(g_*x) is a dual-test price for every map g of sites |
| 2.7 | ArithmeticTensorProductFormulaPartIII §2.1 | open head | yes | flats over a field, (F_E), (i) pull-backs; Check (F_0) |
| 2.7 | ArithmeticTensorPricesPartII §8.4 | open head | yes | objects, dual-test prices, transaction law, (a) laws, (d) the plane |
| 2.8 | ArithmeticTensorProductFormulaPartIII §2.1 | open head | yes | flats over a field, (F_E), (i) pull-backs; Check (F_0) |
| 2.8 | ArithmeticTensorProductFormulaPartIX §2.2 | open head | yes | (c) (F_k) for every k ≥ 0, status T2 given named inputs |
| 3.1 | CATZeroSpaces Layer 6 (its section on wedges of rays) | addition of this package (§6.4) | yes | wedge of rays: complete, geodesic, four-point, CAT(0), lines through the vertex when |ρ| ≥ 2; cited by layer, see C01 |
| 3.2 | CATZeroSpaces Layer 6 (its section on finite-support ℓ² products) | addition of this package (§6.5) | yes | finite-support ℓ² products: pseudometric, metric, CAT(0), charts through the base point; cited by layer, see C01 |
| 3.3 | PressureLawsAndTaggedPackets §1.1 | open head | yes | scene, apartments, frames, site_F |
| 3.4 | CATZeroSpaces Layer 6 (its section on finite-support ℓ² products) | addition of this package (§6.5) | yes | finite-support ℓ² products: pseudometric, metric, CAT(0), charts through the base point; cited by layer, see C01 |
| 3.5 | ArithmeticTensorProductFormulaPartII §3.2 | open head | yes | laws (1)–(5) at a nonarchimedean v; dictionary with local prices; entry-size Check |
| 3.5 | ArithmeticTensorProductFormulaPartII §3.5 | open head | yes | (v) flag-on crude price is a price at w_P; (vi) ln 2 · dual-test price |
| 3.5 | ArithmeticTensorProductFormulaPartII §4.3 | open head | yes | (e) ultrafilter limits under a bound on pair distances |
| 3.5 | ArithmeticTensorProductFormulaPartIII §8.1 | open head | yes | p with p(1)=1, p(xy) ≤ C_x p(y); dominated homomorphism q with p(x₀^n) < b^n for b > q(x₀) |
| 3.5 | ArithmeticTensorPrices §9.3 | main | yes | (a) 0 ≤ F ≤ W(S)·log₂ R_S; (b) price system with shared-bit price W, |S| ≥ 2 |
| 3.5 | SpectralPointsOfPlacedTensors §7.1 | open head | yes | intersecting submodular ⟺ diminishing increments |
| 3.5 | SpectralPointsOfPlacedTensors §7.2 | open head | yes | (a) the shared-bit price is monotone |
| 3.5 | SpectralPointsOfPlacedTensors §7.3 | open head | yes | shared-bit price of a price system is intersecting submodular |
| 3.6 | ArithmeticTensorProductFormula §1.1 | open head | yes | w(S) = √(2π)∫max⟨g,x⟩dγ, w(∅)=0 |
| 3.7 | ArithmeticTensorProductFormula §1.1 | open head | yes | w(S) = √(2π)∫max⟨g,x⟩dγ, w(∅)=0 |
| 3.7 | ArithmeticTensorProductFormulaPartII §3.2 | open head | yes | laws (1)–(5) at a nonarchimedean v; dictionary with local prices; entry-size Check |
| 3.7 | ArithmeticTensorProductFormulaPartII §4.3 | open head | yes | (e) ultrafilter limits under a bound on pair distances |
| 3.7 | ArithmeticTensorProductFormulaPartII §4.4 | open head | yes | (d) insertion at every fraction |
| 3.7 | ArithmeticTensorProductFormulaPartII §4.6 | open head | yes | (c) CN inequality at every fraction |
| 3.7 | ArithmeticTensorProductFormulaPartII §9.1 | open head | yes | (a) width along an air tends to the Gaussian width |
| 3.7 | ArithmeticTensorProductFormulaPartII §9.2 | open head | yes | (b) W(σ(s)) = w(s) on a Euclidean flat, finite-dimensional E |
| 3.7 | ArithmeticTensorPricesPartII §1.1 | open head | yes | joint convexity of a local price in the placement, nonarchimedean v |
| 3.9 | ArithmeticTensorPrices §9.2 | main | yes | (c) moving a leg costs at most W({a,b})·log₂ q |
| 3.10 | CATZeroSpaces Layer 5 (its section on rigidity across two half-spaces) | addition of this package (§5.3) | yes | rigidity across two half-spaces under CN at every fraction; cited by layer, see C01 |
| 4.3 | PressureLawsAndTaggedPackets §1.1 | open head | yes | scene, apartments, frames, site_F |
| CATZeroSpaces 5.3 (addition) | none (Tau Ceti and Mathlib only) | n/a | n/a | `TauCeti.IsGeodesicSegment.dist_sq_le`, `intermediate_value_Icc`, `AffineMap.lineMap` exist at the pins |
| CATZeroSpaces 6.4 (addition) | ContinuumRandomTrees §1.1 | main | yes | `IsRealTree` |
| CATZeroSpaces 6.4 (addition) | ContinuumRandomTrees §1.3 | main | yes | a nonempty geodesic space is a real tree iff it has the four-point condition; the Gromov-product form |
| CATZeroSpaces 6.4 (addition) | the remark in the Examples of Layer 1 (same roadmap) | main | yes | geodesic + four-point condition gives CAT(0) |
| CATZeroSpaces 6.5 (addition) | 6.1 (same roadmap) | main | yes | binary ℓ² products of CAT(0) pseudometric spaces; midpoints coordinatewise |

**Supplier additions.** The three units are placed after the last units of their layers (5.2; 6.3), take the next free ids (5.3, 6.4, 6.5), carry needs lines and no record line, and cite no source. Their statements are true (rows above), general (a pseudometric space with the CN inequality at every fraction; any nonempty index set; any family of pointed pseudometric spaces) and stated nowhere else on main, at the open heads or at the pins (Mathlib has only the one-space ℓ² metric on `I →₀ X`, which 6.5 names). ContinuumRandomTrees mentions CATZeroSpaces only in a sentence of prose, so the new edge from 6.4 makes no cycle.

**Direction of supply.**

```
depcheck: 96 roadmaps, 422 edges, 0 problem(s)
```

**Needs of the sections.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartII; ArithmeticTensorPricesPartII; ArithmeticTensorProductFormulaPartIII; PressureLawsAndTaggedPackets; PlanarPricesInPositiveCharacteristic; ArithmeticTensorProductFormulaPartIX; SpectralPointsOfPlacedTensors; ArithmeticTensorProductFormula
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Policy.** The pull request changes only the package folder (README, `Suggested.lean`, `additions.json`, the six files of `additions/`, `metadata.toml`) and its report. No `set_option`, no `lemma`, no sorry'd data, no pull-request number or process narrative in the README or the docstrings; every section has locators and a `*Needs:*` line.

Source independence: 16 passages compared with 3 sources (the 9 manuscript locators above, and the docstrings of Small, Pure, Mixture, Comparison, Hit, Flats and Ready in OAI26lib), none shared beyond single terms; largest share OAI26lib, 30 of 31 Locators lines; contents compared with the folder tree of OAI26lib (RankCircuits/Modular, ModGeo, Scene; EllipticRank/Star) and with OAI26RHE Sections 3.3.1–3.3.8: independent, the order of Layers 1–4 and of 3.5–3.12 being forced by the `*Needs:*` lines (3.7 needs 3.5 and 3.6, 3.8 needs 3.7, 3.11 needs 3.8–3.10, 3.12 needs 3.11) and differing from the filed order and from the manuscript's.

Research link: Layers 1–4 state, as the formal library of OpenAI (2026) has them, the modular comparison of OpenAI, *Arithmetic tensor geometry* (2026), Definition 5.1, and a form of Theorem 3.43 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026); 1.6 is compared with Strassen's duality. Rests on the README and those sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the three headlines are declarations of github.com/openai/math (comparison_iff, growAxes with Rich.sub, prices), read at commit 25d68c0, which meets the tests of published mathematics, personal mathematics, importance and fit. Field: mathematics (metric geometry of tensor functionals). No cited author matches the pull request's author.

Filed text: 13 sections compared; departures: none (R01 asks for six filed definitions to be carried as citations of their owner, which is no departure).

## Not verifiable

- The routes of status T2 (1.3, 1.4, 1.6, 2.6, 3.5(iv), 3.7, 3.9, 3.11) were compared with the library at the level of statements and of the steps named, not proved here; the library was read as text and not built.
- That some m has x ⪯ w^m in step 1 of the route of 1.6 (so that κ is defined) was not derived; it is the library's (RankCircuits/Modular/Cost.lean).
- No Lean was elaborated in this pass (read-only): the elaborated signatures supplied with the package were read instead, and the three declarations of the additions were read as text against `TauCetiRoadmap/CATZeroSpaces/Suggested.lean` on main (its `open Set Metric MeasureTheory TauCeti` covers `Icc`, `range`, `IsCATZeroSpace`, `IsGeodesicSpace`).
- PressureLawsAndTaggedPacketsPartII was read as the design on the board; it has no package and no pull request yet, so its section numbers 1.1 and 1.13 are those of its design.
- ActivationOfProjectedProducts, PressureLawsAndTaggedPacketsPartV, SimultaneousArithmeticRealization and InterpolationAtRetainedPlacesPartV exist on the board as filed targets only; that they cite this roadmap's filed §§5, 12(a), 12(b) was read there, nothing more.

## Source issues

- none

## For the human reviewers

- Ownership: PressureLawsAndTaggedPacketsPartII (merge order line 535, accepted design, §§1.1 and 1.13) and this roadmap (line 564; 1.1, 1.2, 1.5, 2.1, 2.4, 2.5) both state sites, steps, modular comparison and modular prices of a scene. R01 follows the merge order.
- Licence: the definitions of `Suggested.lean` and the statement of `pow_card_add_one_le_sum_of_apexGain_le` (binders D, hD, I, a, ha) agree with openai/math, lean/OAI/NumberTheory/RankCircuits/Modular/Comparison.lean and EllipticRank/Star/Screen/Cube.lean, Growth/Fire.lean; Apache-2.0, files without copyright header.
- Port: CATZeroSpaces §6.4 cites ContinuumRandomTrees §§1.1 and 1.3; the supplier list and the Layer 6 Dependencies of CATZeroSpaces need an entry for it, which the package cannot carry.
- Overlap: CATZeroSpaces §6.5 (finite case) and ContinuousRankLatticesAndFiltrationsPartII §6.1(a), an open roadmap that consumes CATZeroSpaces, both state finite ℓ² products of CAT(0) spaces; the README's Scope names it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6574443e96327cd30000e13632c8d4301bc9a746", "job": "RT-ArithmeticTensorProductFormulaPartX~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
