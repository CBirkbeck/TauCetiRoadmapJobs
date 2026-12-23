<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44000#issuecomment-8004622282 -->
Red team round 2 pass a (claude) of f0b77b3

Verdict: accepted

**Source independence:** 7 passages compared with 3 sources (4.4(a), the three-tips Check and difference 9 with OAI26RHE lines 8011–8040; 1.2 with ATG lines 577–589; the routes of 3.12 and 4.2 and two docstrings with OAI26lib), none shared; largest share OAI26lib, 29 of 31 Locators lines; contents compared with its folders and with OAI26RHE Sections 3.3.1–3.3.8: independent, the order being forced by the `*Needs:*` lines of 3.7, 3.8, 3.11 and 3.12.

**Research link:** The headline 4.2 is the hypothesis on the star scene in the formal assemblies of OpenAI (2026) on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; 1.2 is the comparison of ATG (OpenAI, 2026) Definition 5.1, and 4.4 compares with OAI26RHE Theorem 3.43. Rests on the README and those sources.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are declarations of github.com/openai/math at commit 25d68c0 (`comparison_iff`, `growAxes`, `prices`, read there), which meets published mathematics, personal mathematics, importance and fit. Field: mathematics (metric geometry of tensor functionals). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and two format notes, none blocking. Every remark of round 1 is repaired at this head or was settled with a reason that holds, and no repair introduced an error. The full pass was run again on the README (899 lines, 31 sections), `Suggested.lean` (38 declarations), the three units added to CATZeroSpaces and the filed text; no statement, route, citation or Lean signature was found wrong.

## Round 1, remark by remark

- **Pass b, F01 (P2), two owners for sites, steps, modular comparison, respecting prices, modular tables and scenes with modular prices: repaired.** 1.1 now opens "These definitions are those of PressureLawsAndTaggedPacketsPartII §1.13(a), recalled here" (line 46); 1.2, 1.5(a), 2.1(b) and 2.5 say the same of §1.13(b), (c), (d), (e) (lines 76, 157, 237, 317); 2.4 reads "PressureLawsAndTaggedPacketsPartII §1.1 proves these laws, recalled here with the labels (i) and (ii)" (line 299); Scope has "Owned elsewhere and recalled here" (line 812), the bullet for 2.4–2.5 is gone from "Owned here", and a contract `### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII` stands at line 875. I compared the recalled text with that roadmap's §§1.1 and 1.13 as the board has them (its accepted design): the definitions agree clause by clause; its §1.1(i) states the shift law for every real t and three more shift identities, of which 2.4(i) recalls a part; its §2.9 assumes "a scene with modular prices (1.13…)", as the first Downstream bullet now says. The one difference of form, a finite product over a set of sites here against `finprod` over all sites there, gives the same kernels: ArithmeticTensorProductFormulaPartII §3.1 gives a layout of a finite set a finite support, off which a factor seen at its site is a constant c_s, so the pointwise `finprod` is a finite product when finitely many c_s differ from 1 and is the kernel 1 at every argument otherwise. The `*Needs:*` lines do not name that roadmap; the repair's reason (no roadmap of that name is on main or at an open head, so the section check refuses every form of the citation) holds, and the definitions are recalled in full. See N01.
- **Pass a, C01, 1.6 uses ArithmeticTensorProductFormulaPartIII §10.1 without listing it: repaired.** Line 188: "ArithmeticTensorProductFormulaPartIII §§8.1 and 10.1"; the Layer 1 Dependencies (line 227) and the contract (line 847) follow.
- **Pass a, C02 = pass b, C02, the route of 3.1 took "each line_(δ,δ′) is isometric" from a section that does not state it: repaired.** Line 404 now proves it from the distance of (a): "on each closed half-line its values lie on one ray, where the distance is |τ − τ′|, and for τ ≥ 0 > τ′ they lie on the rays δ and δ′ …, at distance τ + (−τ′) = |τ − τ′|". Recomputed: τ = 2, τ′ = −3 gives 2 + 3 = 5; τ = 0, τ′ = −1 gives the origin and (1, δ′), distance 1.
- **Pass a, C03 = pass b, C01, four `*Needs:*` lines cite CATZeroSpaces by layer: settled, not repaired here, and rightly.** The three sections exist only as this package's units until the port, so the § form cannot resolve before then. See N01.
- **Pass b, C03, the contract listed ArithmeticTensorProductFormulaPartII §3.4, which nothing uses: repaired.** Line 838: "folding, used here only through §3.5, which rests on it"; Scope (line 798) says the same.
- **Pass a, N01: repaired.** Scope has a line for CATZeroSpacesPartII §3.4 (line 807).
- **Pass a, N02 (unit 6.4 makes ContinuumRandomTrees a supplier of CATZeroSpaces): for the port.** A unit cannot carry the supplier's list lines. ContinuumRandomTrees names CATZeroSpaces only in a sentence of its scope prose, so no cycle arises.
- **Pass a, N03 (a consumer earlier in the merge order): repaired by F01.** The first Downstream bullet (line 777) no longer names an earlier roadmap as taking 2.1, 2.4 and 2.5 from here.
- **Pass a, N04: no change was asked.** See C01 for a slip in the same paragraph.
- **Pass b, N01: repaired.** `GroveSpace`, `StarSceneSite` and the `Fact` instance stand in the Layer 3 section of `Suggested.lean` (lines 291–300).
- **Pass b, N02: repaired.** §2.2 is on the `*Needs:*` line of 3.9 (line 607) and in the Dependencies.
- **Pass b, N03: repaired.** 3.6 (line 529) and the docstring of `pow_card_add_one_le_sum_of_apexGain_le` say that the hypothesis is asked only for c > 0. The route uses only c > 0, so the statement is true as typed (table below); what the library's own form asks is under Not verifiable.

## C01 — The paragraph on clause labels says that the other parts of the family cite this roadmap by §1–§13, and none of them does

A reader who looks in Parts I–IX for a citation in that numbering finds none, and does not learn which texts the correspondence is for. In Conventions, "Clause labels" (line 19) reads "The other parts of the family cite this roadmap in a numbering of their own, §1–§13 with lettered clauses". At the heads of the eight parts that have one, this roadmap is named only in the Family paragraphs and in consumer lines that list those roadmaps' own sections ("ArithmeticTensorProductFormulaPartX uses Layer 2 with 2.1(i) …" in Part III). The citations by §5, §12(a) and §12(b) are in the roadmaps of the Downstream list (PressureLawsAndTaggedPacketsPartV, ActivationOfProjectedProducts, SimultaneousArithmeticRealization, InterpolationAtRetainedPlacesPartV), as the board holds them. The correspondence itself is right (I checked all thirteen entries against the sections). Smallest change: "The roadmaps that use this one (Downstream consumers) cite it in a numbering of their own, §1–§13 …".

## N01 — At the port, six `*Needs:*` lines and two Dependencies paragraphs are to gain the section ids their prose already gives

3.1, 3.2, 3.4 and 3.10 (CATZeroSpaces §§6.4, 6.5, 5.3) once the units are in the supplier, and 1.1, 1.2, 1.5, 2.1, 2.4 and 2.5 (PressureLawsAndTaggedPacketsPartII §§1.13 and 1.1) once that roadmap is on main or in an open pull request. Until then the layer form and the recalling sentences are the forms the section check accepts.

## N02 — "T1 given CATZeroSpaces §6.4" and "T1 given CATZeroSpaces §5.3" use "given" for sections that are not of status T2

Conventions (line 23) says that "T1 given X" names the sections of status T2 on the route; the Statuses of 3.1 and 3.10 name units with complete routes. Plain "T1" would agree with the convention; the filed status of 3.10 ("T1 given the addition") is carried either way.

## Verified sound

Counts: 38 declarations read (8 theorems, 28 definitions and abbreviations, 2 instances); 31 README sections and 3 added units read whole; 16 locators verified (ATG Definition 5.1 and Lemma 5.2; OAI26RHE Section 3.3, Definitions 3.41, 3.44, 3.45, 3.46–3.48, Example 3.42, Theorems 3.43 and 3.27, Sections 3.3.2–3.3.8 with the printed pages 156, 157, 158, 166, 172; OAI26lib `growAxes`, `step`, `prices`, `star_done`, `comparison_iff`, `Goal`, `tripodsOn`, `tripods`); 56 Checks tested (47 of the README, 9 of the units), those with values recomputed below; 46 supplier citations opened (table below).

**Declarations.** The file has no `variable` or `include` line: every binder is in its declaration, so none can be lost; the elaborated signatures supplied with the package agree with the source text.

| declaration | README | context | instances tried, values | result |
| --- | --- | --- | --- | --- |
| `IsLayout`, `prodData`, `IsSupportedIn`, `IsPureKernel`, `IsBlockFamily` | Conventions (PartII §3.1) | explicit `ι X` | ι = ∅: separation forces X subsingleton; `IsPureKernel` with s₀ = ∅ is a constant c | as PartII §3.1 |
| `mapData`, `powData` | Conventions | explicit | no site over b: ⨅ over ∅ = ⊤ (sees nothing); n = 0: ⊤ on the one word | as described |
| `PriceFn`, `softMax`, `logCharge` | Conventions | `[Fintype I]` | `softMax 1 (0, 0)` = ln 2; all ⊥ gives ⊥; w = 0 gives the sup; `logCharge 1 1` = 0, `logCharge 1 0` = ⊥ | soft maximum in nats; law (3) at the trivial value reads P(ct) = P(t), c ≠ 0 |
| `IsPrice` | PartII §3.2(b) | `[Field K]`, v, W, P | the price of 1.5(i′): laws (1)–(5) at W = 0 with ι = ∅, I = ∅ (sum 0 ↦ ⊥ = sup ∅), c = 0 (⊥ + P = ⊥) | holds; five laws as in PartII §3.2 |
| `HasHeight` | 1.1 | k, x | 3/4: 4·3/4 = 3, 2·3/4 = 3/2; 5 ≤ 8, 5 > 4; 1/3: 2^k/3 ∉ ℤ | height 2 not 1; 3 not 2; none |
| `IsPureOfHeight`, `IsMixture` | 1.1 | explicit | s₀ = ∅: kernel 1, height 0; mixture of rank 0 is one pure kernel or 0 (m = 0) | as 1.1; no scalar |
| `IsCloseToMultiple` | 1.1 | b, e | b = 1: 2.5 − 2 = 0.5 ≤ 1/2; 0.75: errors 0.75, 1.25 | close; not close |
| `IsApproximatedBy`, `tensorPow`, `ModularLE` | 1.1, 1.2 | `[Fintype Y]` | `n / c` is ⌊n/c⌋ in ℕ; c ranges over c ≥ 1; precision `c * n`, height `k * n`; t = 1 against u = 0 at c = 1: \|1 − 2^n z\| ≥ 1 > 2^(−n) | 1.2(b); the entry-1 Check holds |
| `ModularLE.trans` | 1.3(ii) | `[Fintype ι] [Nonempty ι]`, finite X, Y, Z, three layouts | composition: Σ_y Π_s f_s g_s = Π_s Σ_(y_s) f_s g_s (Y is the product of its classes, by gluing); ranks ⌊n/2c⌋ + ⌊n/2c⌋ ≤ ⌊n/c⌋; error f·2^(b′)z needs b′ ≥ cn + kn\|S\| | true; second precision after first height, as the Check says |
| `RespectsComparison` | 1.5(a) | `[Finite ι]` | ι = ∅ with the zero-or-nonzero price: needs t ≠ 0 ⇒ u ≠ 0, which is 1.4(vi) | as 1.5(a) |
| `modularLE_iff_forall_respectsComparison` | 1.6(ii) | `[Fintype ι] [Nonempty ι]`, finite X, Y, two layouts | t = 0: left by 1.3(i), right −∞ ≤ ·; t ≠ 0, u = 0: left fails (vi), right fails at the price of 1.5(i) (0 ≤ −∞); \|ι\| = 1: both sides "t = 0 or u ≠ 0" | agree; hypotheses those of the library's `comparison_iff` (Finite S, Nonempty S, Finite X, Y) |
| `PreservesComparison`, `HasModularPrice` | 2.1 | `[PseudoMetricSpace S]` | I = ∅; S one point: W = 0, P of 1.5(i′) | as 2.1(a) |
| `hasModularPrice_of_finiteDimensional` | 2.8 | E with `[FiniteDimensional ℝ E]` explicit | E = 0: one point, zero table | as 2.8 |
| `tripodSet`, `TripodSpace`, `Zero` | 3.1 | — | ℓ¹: ‖e₁ − 2e₂‖ = 3, ‖e₁ − 2e₁‖ = 1; r = 0 is one point for all δ | the tree distance |
| `Fact (1 ≤ (2 : ℝ≥0))`, `GroveSpace`, `StarSceneSite` | 3.2 | — | `Finsupp.dist_def` at p = 2: (Σ d(x_i, y_i)²)^(1/2); tips on two axes: √2; product: (\|x₁ − y₁\|² + gap)^(1/2) | D of 3.2 |
| `IsRichSpace`, `HasEuclideanCharts` | 3.4 | `[MetricSpace P]`; F in the lowest universe | P a point: richness is 2.8; tripod at o = (1, 1): midpoints of charts to (1, 2), (1, 0) both the origin, ‖v/2 − w/2‖ = 1 ≠ 0 | as 3.4; base point matters |
| `gaussianWidth`, `cubeCorners`, `apexGain` | 3.6 | `[Fintype ι]`, Borel structure explicit | ι = ∅: corners {0}, gain(c, a) = √(2π)·E(aξ)⁺ = a; c = 0: one corner, gain(0, a) = a | as 3.6 |
| `pow_card_add_one_le_sum_of_apexGain_le` | 3.6 | D > 0, a_i > 0, hypothesis for c > 0 | sup_(c>0) c^n gain(c, a) = a^(n+1)·M, 0 < M < ∞ (n = 1: c·gain(c, 1) ≤ 1); n = 0: D ≤ Σ a_i; I = ∅: hypothesis gain(c, D) ≤ 0 is false | true |
| `IsRichSpace.withLp_prod_tripod` | 3.11 | P, o, both hypotheses | P a point: the tripod; route recomputed (fold isometric on together pairs; H large gives d(z, w_i) < 1 + H − D) | as 3.11 |
| `isRichSpace_of_isometry`, `exists_isPrice_respectsComparison_of_isometry` | 4.1 | `[Fintype A]`, `[MetricSpace Q]`, φ isometric | m = 0, A = ∅: a point; s = ∅: the price of 1.5(i′) on no sites | as 4.1 |
| `exists_isPrice_respectsComparison_starSceneSite` | 4.2(a′) | I any type, s finite | I = ∅: D = \|x₁ − y₁\|; three tips: 2, 2, 2; s = ∅ | as 4.2(a′) |

**README statements recomputed.**

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.2 Remark (⪯ against ⪯₂) | ε = 1/3, c = 2; a kernel on s₀ ⊊ S | c′ = 3: ⌊n/3⌋ ≤ n/3, 3n ≥ 2n; given c = 2 take ε = 1/3 < 1/2: n/3 ≤ ⌊n/2⌋ for n ≥ 4; factor 1 off s₀ is the all-ones matrix, height 0 | both directions | none |
| 1.2 Check, wire against scalar | I₂, ⟨1⟩ on two sites | flattening ranks 2 > 1; ⟨1⟩ = e₀ᵀ I₂ e₀ | I₂ ⋠ ⟨1⟩, ⟨1⟩ ⪯ I₂ | none |
| 1.4(v) remark, any u | u = 0; u ≠ 0 not integral | u = 0 forces t = t′ = 0 by (vi); else u′ from (vii), then 1.3(iv), (ii) | holds for every u | none |
| 1.4(viii), one p | p = 2, c = 3 | the comparison of squares at c′ = cp = 6, on n copies: precision 6n = cpn, rank ⌊n/6⌋ ≤ ⌊2n/3⌋ = ⌊pn/c⌋, height k′n ≤ k′pn | suffices | none |
| 1.6 route, step 2 | W(S) = 0; W(S) > 0 | 0 ≤ P ≤ 0 by ArithmeticTensorPrices §9.3(a), which asks nothing of \|S\|; P(β) = soft_W(0, 0) = W(S)·ln 2, so P(t) ≤ P(w) − W(S) ln 2 < ln 2 | as stated | none |
| 1.7(a) | \|S\| = 2 | §9.3(b) needs \|S\| ≥ 2, which 1.7 assumes; log₂ rank: 1 > 0 on (I₂, ⟨1⟩) | consistent | none |
| 2.1 Check, zero table | I = ∅ | transport to a point, then (vi) | preserves | none |
| 2.2(ii) Check | ℓ∞: a = (0,0), b = (2,0), m = (1,1), z = (1,−1) | 4 against 1/2 + 1/2 − 1 = 0 | excluded | none |
| 2.2(iii) multiples | r > 0 | PartII §4.1(a): r·P at r·W for v^r; trivial^r = trivial | modular price | none |
| 2.5 Check | Y = ℝ², c ∈ {1, 2} | q = (0, v): r = 1; q = (0, v/2): r = 1/2 | no modular prices | none |
| 2.7 Check | P_i = i·P | i·‖a − b‖·ln 2 → ∞ | no limit, bound needed | none |
| 3.1 Checks | (1,1),(2,2); (1,1),(2,1); line_(1,1)(±1) | 3; 1; 0 against 2 | true | none |
| 3.2 Check | tip_0(1), tip_1(2) | gap = 1 + 1 = 2; chart images of (1,0), (0,1) | √2 | none |
| 3.3 Checks | three tips; I = ∅ | ⟨v_r, v_s⟩ = (2 − 4)/2 = −1 forces v₁ = −v₀ = v₂, ‖v₁ − v₂‖ = 0 ≠ 2; gap(a(1), a(0)) = 0 ≠ 1 | true | none |
| 3.5(v) | A = u, B = s ∪ v; chain over J | W(u∪v) + W(u∩(s∪v)) ≤ W(u) + W(s∪v), W(s) ≤ W(u∩(s∪v)); W(s∪J∪{z}) − W(s∪J) ≤ W(J∪{z}) − W(J) ≤ 0 | true | none |
| 3.5 Check, width 0 | D ≥ 0, b ≥ 0 | 0 + bD ln 2 < P(cv) ≤ 0 is false | no Hit | none |
| 3.6 | density of \|ξ_j\|; simplex | 2φ ≤ √(2/π); volume R^n/n! with R = ξ_∗⁺/c | c^n gain(c, 1) bounded | none |
| 3.6 Check | n = 1, D = 1.9, a = (1, 1), c = 0 | 1.9 ≤ 2; 3.61 > 2 | one c is not enough | none |
| 3.7 steps 2–5 | pillar over g′; maximality | h′(x, τ) = h(Λ((1−τ)r, x), τ): d² = ‖x − y‖² + (τ−σ)²(r² + a_i²); D′ ≤ \|I\|^(1/(n+1))(r² + A²)^(1/2) ≤ ρ(r² + A²)^(1/2); d(g(0), z)² ≤ D′² − ρ²r² ≤ ρ²A² | as stated | none |
| 3.7 Check | ι = ∅, \|I\| = 1 | W({w, z}) ≤ 0 gives d(w, z) = 0; d(g(0), w) = a ≤ ρA | consistent with (iii) | none |
| 3.8 | A > 0, D + A < d(t, z) | (d(t, z) − D)/A > 1; h(x, τ) = (line(τ), x), height d(z, w_i) | 3.7(ii) applies | none |
| 3.9 Checks | root; x ∈ left, y ∈ right | root lies in neither side; (x, y) fails both clauses | true | none |
| 3.10 Check | f(τ) = ray_1(\|τ\|) | 0 against 2 at (1, −1) | cross pair needed | none |
| 3.11 route | cut, fold, filling | together pairs lie in ray 0 ∪ ray 1 or ray 0 ∪ ray 2, each folded isometrically onto a line; tips are images of (0, ±1) under j × line_(1,2), d_p = 2 = ‖(0,1) − (0,−1)‖ | 3.10 applies with k = τ | none |
| 3.12, 4.1, 4.2 routes | A = ∅; m = 0 | e = 0, Σ over ∅ = 0; T^A embeds by e (take I = A), so ℝ^m × T^A is rich from the statement of 3.12 and 3.4(ii) | as stated | none |
| 4.1 Check, four rays | speeds per factor | one speed v_i for all four rays, Σ v_i² = 1; at most 3 directions at a point of T, 2 in ℝ | no embedding | none |
| 4.3 Check | e(i) = e(j) | x = y, then tip(1) = tip(2) | injection needed | none |
| CATZeroSpaces 5.3 | proof; CAT(0) remark; ℓ¹ Check | a = (1 − 1/s)x + (1/s)y; (1−t)‖x − b‖² ≤ (1−t) d(fx, fb)²; (1−t)t² + t(1−t)² − t(1−t) = 0; (0, u₁) to (u₂ − 1, 1): u₂ − u₁; (2,0),(2,1): 1 against 5 | true | none |
| CATZeroSpaces 6.4 | four-point at (z, m, x, y); tripod Check | d(z, m) ≤ max(p, q) − D/2; (p − D/2)² ≤ (p² + q²)/2 − D²/4 iff (p − D)² ≤ q²; 1 ≤ 4 − 1 = 3 | CAT(0) | none |
| CATZeroSpaces 6.5 | charts; I one point; I = ∅ | Pythagoras on the ℓ² sum of the F_i, 0 ↦ (o_i); X = X_i; a point | true | none |

**Headline theorems.** Duality (1.6(ii)), products of lines and tripods (4.1) and the star scene (4.2) are stated; so are 1.3(ii), 2.8, 3.6 and 3.11. 2.6 is named in the module docstring as not statable (dual-test prices are defined nowhere at the pins). None of the eight theorems follows from the library or from another by one step, and each definition is used by a stated theorem: no padding.

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.3, 1.4, 2.1 | ArithmeticTensorProductFormulaPartII §3.1 | open head | yes | layouts on any set of sites, finite support for finite X, pure kernels, labels, wires |
| 1.5, 1.6, 1.7, 2.1, 3.5, 3.7 | ArithmeticTensorProductFormulaPartII §3.2 | open head | yes | laws (1)–(5) for a nonarchimedean v; pair distance |
| 1.6, 2.6 | ArithmeticTensorProductFormulaPartII §3.3 | open head | yes | crude prices of charge k with a flag |
| 1.6, 2.6, 3.5 | ArithmeticTensorProductFormulaPartII §3.5 | open head | yes | (v), (vi) |
| 2.2 | ArithmeticTensorProductFormulaPartII §4.1 | open head | yes | pseudometric, wire value, pull-backs, r·P at r·W for v^r, extensions |
| 2.2 | ArithmeticTensorProductFormulaPartII §4.2 | open head | yes | (b), every price |
| 2.3, 3.5, 3.7 | ArithmeticTensorProductFormulaPartII §4.3 | open head | yes | (e), under the bound on pair distances that 2.3(iv) carries |
| 3.7 | ArithmeticTensorProductFormulaPartII §4.4 | open head | yes | (d) insertion at every fraction |
| 2.2, 3.7 | ArithmeticTensorProductFormulaPartII §4.6 | open head | yes | (c) CN at every fraction |
| 3.7 | ArithmeticTensorProductFormulaPartII §§9.1, 9.2 | open head | yes | (a) along an air; (b) finite-dimensional E, as Loft(ι) is |
| 2.7, 2.8 | ArithmeticTensorProductFormulaPartIII §2.1 | open head | yes | flats on a metric space of sites; (i) |
| 1.6, 3.5 | ArithmeticTensorProductFormulaPartIII §8.1 | open head | yes | p(1) = 1, p(xy) ≤ C_x p(y); p(x₀^n) < b^n for b > q(x₀) |
| 1.6 | ArithmeticTensorProductFormulaPartIII §10.1 | open head | yes | the route's monoid, tensors up to sitewise bijections |
| 2.8 | ArithmeticTensorProductFormulaPartIX §2.2 | open head | yes | (c), every k ≥ 0 |
| 3.6, 3.7 | ArithmeticTensorProductFormula §1.1 | open head | yes | w with the factor √(2π) |
| 1.1, 1.2, 1.3 | ArithmeticTensorPrices §3.1 | main | yes | P-closeness, integer multiple for reals, heights |
| 1.2, 1.7 | ArithmeticTensorPrices §§4.1, 4.2 | main | yes | ⪯₂ on at least two parties (locator ATG Definition 5.1); modular prices; I_N ⋠₂ ⟨1⟩ |
| 3.9 | ArithmeticTensorPrices §9.2 | main | yes | (c) |
| 1.6, 1.7, 3.5 | ArithmeticTensorPrices §9.3 | main | yes | (a) for every S; (b) for \|S\| ≥ 2, with singletons in the price system |
| 3.7 | ArithmeticTensorPricesPartII §1.1 | open head | yes | joint convexity, nonarchimedean v |
| 1.6, 2.6, 2.7 | ArithmeticTensorPricesPartII §8.4 | open head | yes | objects, transaction law, d_p, w_p |
| 3.5 | SpectralPointsOfPlacedTensors §§7.1, 7.2, 7.3 | open head | yes | nonempty intersection, as the Check of 3.5 says |
| 2.6 | PlanarPricesInPositiveCharacteristic §1.2 | open head | yes | API "Pull-backs and multiples", any map of sites |
| 2.4, 3.3, 4.3 | PressureLawsAndTaggedPackets §1.1 | open head | yes | scenes, apartments, frames, site_F |
| 3.1 | CATZeroSpaces Layer 6 (wedges of rays) | unit 6.4 of this package | yes | metric clause only; the lines are proved in 3.1 |
| 3.2, 3.4 | CATZeroSpaces Layer 6 (finite-support ℓ² products) | unit 6.5 of this package | yes | metric; charts through the base point |
| 3.10 | CATZeroSpaces Layer 5 (rigidity) | unit 5.3 of this package | yes | hypothesis supplied by 2.2(ii) |
| unit 6.4 | ContinuumRandomTrees §§1.1, 1.3 | main | yes | `IsRealTree`; four-point characterisation |
| unit 6.4 | CATZeroSpaces Layer 1, Examples | main | yes | geodesic + four-point gives CAT(0), a remark |
| unit 6.5 | CATZeroSpaces 6.1 | main | yes | binary ℓ² products of CAT(0) pseudometric spaces |
| unit 5.3 | Tau Ceti `TauCeti.IsGeodesicSegment.dist_sq_le` | pin | yes | `IsCATZeroSpace` is on pseudometric spaces |
| 1.1, 1.2, 1.5, 2.1, 2.4, 2.5 (prose) | PressureLawsAndTaggedPacketsPartII §§1.1, 1.13 | the board's accepted design | yes | recalled; not on the `*Needs:*` lines (N01) |

The units take the next free ids of their layers on main (last units 5.2 and 6.3; CATZeroSpaces mentions no 5.3, 6.4 or 6.5), follow the form of the layer's units (a `###` heading, "Prove `name`: … (Proved here.)", route, Checks, needs line last), carry no record line and no source, and are stated at the supplier's generality. Mathlib has only the one-space ℓ² metric on `I →₀ X`, which 6.5 names.

**Direction of supply.**

```
depcheck: 98 roadmaps, 424 edges, 0 problem(s)
```

**Needs of the sections.**

```
sections: 0 finding(s) against 5aa91f90c1c5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

with the eight suppliers that are open pull requests read at their heads.

**Policy.** The change is the package folder alone. No `set_option`, `lemma`, sorry'd data, pull-request number, machine path or gap in the README, the Lean file or the units; every section has a `*Needs:*` line and locators (1.7 says it has none in the library and is written here).

**Ownership.** Searched by object on main, at the open heads and on the board: no other owner of preserving prices, modular prices of a site set, stars, groves, the star scene, richness, capacity or clones. The definitions shared with PressureLawsAndTaggedPacketsPartII are cited to it.

Source independence: 7 passages compared with 3 sources (4.4(a), the three-tips Check and difference 9 with OAI26RHE lines 8011–8040; 1.2 with ATG lines 577–589; the routes of 3.12 and 4.2 and two docstrings with OAI26lib), none shared; largest share OAI26lib, 29 of 31 Locators lines; contents compared with its folders and with OAI26RHE Sections 3.3.1–3.3.8: independent, the order being forced by the `*Needs:*` lines of 3.7, 3.8, 3.11 and 3.12.

Research link: The headline 4.2 is the hypothesis on the star scene in the formal assemblies of OpenAI (2026) on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; 1.2 is the comparison of ATG (OpenAI, 2026) Definition 5.1, and 4.4 compares with OAI26RHE Theorem 3.43. Rests on the README and those sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are declarations of github.com/openai/math at commit 25d68c0 (`comparison_iff`, `growAxes`, `prices`, read there), which meets published mathematics, personal mathematics, importance and fit. Field: mathematics (metric geometry of tensor functionals). No cited author matches the pull request's author.

Filed text: 13 sections compared; departures: none (§§1(a), (b), 3(a), 4(b) and 5 of the filed text, board issue 40876, are carried as citations of PressureLawsAndTaggedPacketsPartII §§1.13 and 1.1, recalled in full; groves on any set of axes and tripods data on any J are added beside the filed cases ℕ and {0, …, 6}).

## Not verifiable

- The library's `amplification` (St/Screen/Cube.lean) was not among the texts I could open, so the sentence of 3.6 that its hypothesis is asked for every real c is unconfirmed; the statement of 3.6 does not depend on it.
- The other OAI26lib locators were not opened this round (round 1, pass b, resolved all 172 names); "proved in the collection's Lean development" rests on that library's text, which was not built.
- The routes of status T2 (1.3, 1.4, 1.6, 2.6, 3.5(iv), 3.7, 3.9, 3.11) were checked step by step for consistency of statements, hypotheses and cited sections, not proved end to end.
- PressureLawsAndTaggedPacketsPartII was read as its accepted design on the board; its section numbers may still change before it reaches the roadmap repository.
- No Lean was elaborated in this pass; the elaborated signatures supplied with the package were read.
- In OAI26RHE Theorem 3.27 the extraction does not show whether the field is ℚ or its algebraic closure (difference 6 of 4.4).

## Source issues

- none

## For the human reviewers

- Scope: the three sources are one organisation's machine-written, unrefereed collection (`sources.toml`); in scope by decision 1 only. No outside source confirms the statements.
- Order: the README cites PressureLawsAndTaggedPacketsPartII §§1.1, 1.13 and 2.9, which exists only as an accepted design on the board (merge order line 535, this roadmap 564); its numbering must hold until it merges.
- Licence: `HasHeight`, `IsCloseToMultiple`, `IsApproximatedBy`, `ModularLE` and `pow_card_add_one_le_sum_of_apexGain_le` have the statement shape of declarations of openai/math (RankCircuits/Modular/Comparison.lean, EllipticRank/Star/Screen/Cube.lean); Apache-2.0 per the manifest.
- Port: unit 6.4 cites ContinuumRandomTrees §§1.1 and 1.3, so the supplier list and the Layer 6 Dependencies of CATZeroSpaces need an entry.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f0b77b30be5f1760e379acc4118a97ef72f43a93", "job": "RT-ArithmeticTensorProductFormulaPartX~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
