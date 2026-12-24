<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44368#issuecomment-8020731869 -->
Review (claude) of 48b4e02

Verdict: needs_changes

**Source independence:** 14 passages compared with 2 sources, none shared; largest share ADH, 17 of 25 locators; contents compared with ADH: independent.

**Research link:** Layers 2 and 3 are the theory of convex valuations of ordered fields of Aschenbrenner, van den Dries and van der Hoeven (2017), §3.5 (Theorem 3.5.16, Corollary 3.5.17); Layer 4 is the general form of the scales of the OpenAI formal library (2026), used by the planned roadmaps on hyperfinite length categories. Rests on the README's sources, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for headline 3 (density of growth classes), carried by openai/math RankCircuits/NSA/Between.lean and Scale.lean, read. Headlines 1 and 2 are ADH, Princeton University Press 2017 (venue from the manifest; arXiv v7 read). Field: mathematics. No cited author matches the pull request's author. Lowest rung: Mathlib's `ArchimedeanClass`.

1. **F01** (P2) The convention Check of 1.1 says that under "the reversed order of ADH" the element t has positive value; under the order ADH reverses to, t has negative value, exactly as in Mathlib

   The Check exists to tell the two sign conventions apart, and an implementer who reads the valuation-ring formulas of the book beside this roadmap (the ring `{x : v(x) ≥ δ for some δ ∈ Δ}` of 2.2 is the book's, in the same direction) would conclude from it that the book's valuation has the opposite sign.

   How I know. The book orders the classes of an ordered abelian group by `[a] ≤ [b]` when `|a| ≤ n|b|` for some n, so `[1] < [t]` in ℝ(t); it then equips the set of classes "with the reversed ordering", making `[0]` the largest element, and calls the resulting map the standard valuation (ADH §2.4, p. 84, ADH line 4628; the Example on p. 149, ADH line 8144, says again that the standard valuation takes values in the classes with the reverse ordering). Under that reversed ordering `v(t) < v(1) = 0`: the same sign as Mathlib's `ArchimedeanClass.mk_le_mk`, for which I computed `|1| ≤ 1·t`, so `v(t) ≤ v(1)`, and `t ≤ n·1` for no n, so `v(t) < 0`. The Conventions say this correctly ("orders the classes the other way and reverses that order to define its standard valuation"). The Check (README line 132) says "Under the reversed order of ADH the same element would have positive value", and the plan's test of 1.1 says "the reversed order of ADH would give v(t) > 0", which is false for the book's valuation. The same sentence goes on "and (a) would put the infinite elements in the valuation ring", but (a) of 1.1 is the archimedean criterion, which says nothing about a valuation ring.

   Smallest change: in the Check and in the plan's test, replace the sentence by one that names the unreversed order, for instance "Under the opposite order on the classes (the one ADH starts from, before reversing it) t would have positive value, and the set `{x : v(x) ≥ 0}` would contain the infinite elements instead of the finite ones." Tested on ℝ(t): in the unreversed order `[1] < [t]`, so t is "positive" and lies in `{v ≥ 0}`, while 1/t does not.

**Summary.** The design is mathematically sound in every stated result I recomputed, carries the filed text without departure, and its suppliers, library names and source locators resolve. One finding blocks: the Check of 1.1 that is meant to pin the sign convention says the opposite of the Conventions about the book's valuation, and the plan's copy of it is false as written. There are two small corrections (a Check of the planned QuadraticFormInvariantsPartII section that tests nothing, and a missing hypothesis in the description of a Mathlib declaration) and two format notes, none blocking.

## C01 — The last Check of the planned section QuadraticFormInvariantsPartII §6.6 does not show that residue characteristic zero is needed

The Check (supplier contracts, README lines 945–946, and the plan's entry for this section) offers ℚ_p: no subfield of ℚ_p lies in ℤ_p. But then the stated equivalence (a subfield of O is a coefficient field exactly when it is maximal) and its consequence (every subfield of O lies in a coefficient field) both hold vacuously; what fails for ℤ_p is the existence of a coefficient field, which is §6.1's statement and not this section's.

An instance on which the statement itself fails: K = 𝔽_p(s)((t)), O = 𝔽_p(s)[[t]], henselian with residue field 𝔽_p(s). The field 𝔽_p(s^p + t) lies in O (a nonzero polynomial g over 𝔽_p has `g(s^p + t)` with residue `g(s^p) ≠ 0`), so it lies in a maximal subfield C. If C mapped onto 𝔽_p(s), some y ∈ C would have residue s; then y^p ∈ C has residue s^p, and injectivity of the residue map on C gives y^p = s^p + t, which is not a p-th power in K (the p-th powers are the series in t^p). So C is maximal and not a coefficient field.

## C02 — The supplier contract describes Mathlib's `FiniteArchimedeanClass.closedBall` and `FiniteArchimedeanClass.ball` as "submodules over an ordered scalar field"; Mathlib requires archimedean scalars

An implementer reading the contract (README lines 848–850) could try the scalar field K itself. Mathlib's file Algebra/Order/Module/Archimedean.lean declares the scalars with `[Ring K] [LinearOrder K] [IsOrderedRing K] [Archimedean K]`, and the hypothesis matters: in ℝ(t), `O(1) = O_fin` is not closed under multiplication by t. The statement 2.3(b) itself is right (it asks for ℝ ⊆ K and ℝ-subspaces). Say "submodules over an archimedean ordered scalar ring" in the contract.

## N01 — `Filter.Germ.coe_nonneg` is declared in Order/Filter/Germ/Basic.lean, not in Order/Filter/FilterProduct.lean, where the supplier contract places it with `Filter.Germ.coe_pos` and `Filter.Germ.const_lt_iff`.

## N02 — `ArchimedeanClass.FiniteElement K` is a type (the valuation subring coerced), so where O_fin is used as a `ValuationSubring K` (2.1(a)(iii), 2.1(b)(iv), and V = O_fin in the planned LocalFieldsRamificationPartII §5.7) the package will want to name the subring `(ArchimedeanClass.addValuation K).toValuation.valuationSubring`; one clause in the Conventions would do.

## Verified sound

**Principles.** No route-specific shortcut (every section is stated for every ordered field, or under the hypothesis it names), no re-planned roadmap, no upward or cyclic supply, no algorithm, no copied passage. The design stage has no `Suggested.lean`; this lane does not elaborate, and nothing was elaborated.

**Sources (all 11 sampled sections; every ADH locator of the README and the manifest).** Read in the text at its locator, printed page = file page − 18 confirmed at each running head: §2.4, pp. 83–85 (classes and reversed order, ADH lines 4563–4630; convex subgroups, cuts and principal convex subgroups, p. 85, ADH lines 4698–4717); Lemmas 3.1.4 and 3.1.5, p. 98 (ADH lines 5296, 5301); Proposition 3.3.8 and Lemma 3.3.9, p. 117, proof p. 118 (ADH lines 6494–6516); §3.4, p. 134 (ADH lines 7424–7445); Theorem 3.5.4, p. 147, with (ii) the euclidean-and-odd-degree condition (ADH line 8037); Proposition 3.5.7(ii), p. 147 (ADH line 8058); Lemmas 3.5.10 and 3.5.11, p. 148, the README's (iv) and (v) being the book's (v) and (iv), as the README says (ADH lines 8110–8128); the remarks, the Example and Lemma 3.5.14, p. 149 (ADH lines 8131–8173); Theorem 3.5.16 and Corollary 3.5.17, p. 150 (ADH lines 8186–8212); Theorem B.7.7, p. 646 (ADH line 33834). 17 locators, all correct, each supporting what it is cited for. OAI26lib: the seven files were read at the commit of the manifest; each description holds (the four relations and `scale` for any field with a linear order; `Mod`, `Tiny`, the setoid, `BelowHorizon`, the representative `v` equal to 2 at the least scale; `sts x = sSup {a | up a ≤ x}`; Zorn with `zorn_le_nonempty₀` and `Subfield.mem_iSup_of_directed`, then a Newton step with the intermediate value theorem and an induction on degree; the residue field as the coefficient subfield; density from a saturation statement with the conditions `2 ≤ t`, `G.v ^ n < t`, `t ^ n < b`).

**Library declarations opened at the pins** (name and file): Mathlib `ArchimedeanClass.addValuation`, `mk_pow`, `mk_ratCast`, `mk_eq_zero_of_archimedean` (Algebra/Order/Ring/Archimedean.lean); `ArchimedeanClass.mk_le_mk`, `mk_lt_mk`, `mk_antitoneOn`, `archimedean_of_mk_eq_mk`, `closedBallAddSubgroup`, `ballAddSubgroup` with their membership lemmas, both `⊥` at `⊤` (Algebra/Order/Archimedean/Class.lean); `FiniteElement`, `FiniteElement.isUnit_iff_mk_eq_zero`, `FiniteResidueField` with its order, `FiniteResidueField.ofArchimedean`, `stdPart`, `stdPart_add`, `stdPart_mul`, `stdPart_one`, `stdPart_monotoneOn`, `stdPart_map_real`, `stdPart_eq_zero`, `ofArchimedean_stdPart`, `mk_sub_stdPart_pos` (Algebra/Order/Ring/StandardPart.lean); `FiniteArchimedeanClass.closedBall`, `ball` (Algebra/Order/Module/Archimedean.lean); `ValuationSubring.ValueGroup`, `mapOfLE`, `idealOfLE`, `primeSpectrumOrderEquiv` (RingTheory/Valuation/ValuationSubring.lean); `HenselianLocalRing` (monic polynomials) and `HenselianLocalRing.TFAE` (RingTheory/Henselian.lean); `IsRealClosed` with its two fields, `of_linearOrderedField`, `exists_eq_pow_of_isSquare`, `exists_eq_pow_of_nonneg`, `nonneg_iff_isSquare` (FieldTheory/IsRealClosed/Basic.lean); the instance `IsRealClosed ℝ` (FieldTheory/IsRealClosed/Real.lean); `IsSemireal`; `Polynomial.binomExpansion`; `Quotient.instLinearOrder`, `Quotient.mk_monotone` (Order/Quotient.lean); `Filter.Germ.instField`, `instLinearOrder`, `instIsStrictOrderedRing`, `coe_pos`, `const_lt_iff` (Order/Filter/FilterProduct.lean); `Filter.hyperfilter`; `Hyperreal`; `zorn_le_nonempty₀`; `Subfield.mem_iSup_of_directed`. Tau Ceti `Polynomial.exists_root_Ioo` (FieldTheory/RealClosure/IVT.lean, under `IsRealClosed`), `TauCeti.ConvexSubgroup`, `closure`, `mem_closure_singleton`, `quotientLinearOrder`, `quotientMk_monotone` (Algebra/Order/Group/ConvexSubgroup.lean), `Valuation.coarsenByUnits` (RingTheory/Valuation/Coarsen.lean), `ValuationSubring.convexKerMapOfLE` (RingTheory/Valuation/Composite/ValueGroup.lean). Some sixty names, all present; N01 is the one misplaced file.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Convention; 1.1 Check 1 | ℝ(t), t above ℝ; ADH's two orders | Mathlib: `1 ≤ 1·t`, `t ≤ n` for no n, so v(t) < 0; ADH class order `[1] < [t]`, reversed order `v(t) < v(1)` | Conventions true; the Check's sentence false as written | R01 |
| 1.1(a) | ℝ; ℚ(t) | ℝ: every nonzero class is 0; ℚ(t): v(t) < 0 | holds both ways | none |
| 1.1(b) | ℚ(t); real closure of ℚ(t) | v(p/q) = (deg p − deg q)·v(t), Γ = ℤ·v(t), no v(t)/2; real closure: Γ = ℚ·v(t) | holds; hypothesis needed | none |
| 1.1(c) | ℝ(t) | `1 = (1/t)·t` with 1/t ∈ O_fin, so class of 1 ≤ class of t in Mathlib's value group; v(t) < v(1) | order reverses | none |
| 1.2(a), (b) | ℝ(t); ℚ(t); x = 0, infinite x | st(p/q) = leading ratio or 0; st(t)·st(1/t) = 0, st(1) = 1; image ℚ on ℚ(t); `stdPart_eq_zero` gives 0 at 0, at infinitesimals and at infinite x | holds on O_fin; onto ℝ only with f | none |
| 2.1(a)–(c) | ℚ with ℤ_(p); O = K; ℝ(t) | p ∈ m, p ≥ 1, 1/p ∈ [0,1] ∖ ℤ_(p); O = K: m = 0, all six of (b) hold; ℝ(t): b with deg p > deg q gives t ≤ b/c, so A = K | holds | none |
| 2.1(d), (e) | O_fin of ℝ(t); ℤ_(p); A = K | π(1/t) = 0 with 1/t > 0; π(0) ≤ π(1) ≤ π(p) = 0 forces 1 = 0 in 𝔽_p; A = K: the order of K | holds; converse sharp | none |
| 2.2(a)–(d) | ℝ(t, w), Γ = ℤ² lexicographic; Δ = {0}, Γ, 2ℤ·v(t) | (−1, 0) < (0, −n) for all n; convex subgroups {0}, {0}×ℤ, ℤ² ↔ O_fin, bounded by a power of t, K; `0 ≤ v(x) + δ` iff `v(x) ≥ −δ`; 2ℤ·v(t) gives K = O_Γ; k_Δ = ℝ(t̄), value group ℤ | holds; convexity needed | none |
| 2.3(a) | g = 0, 3, t, 1/t | s = 2, 3, t, 2; P = O_fin, O_fin, K, O_fin; v(s_g) = min(v(g), 0) in each; `s_g ≤ s_h^0 = 1` never | holds | none |
| 2.3(b), (c) | R = 0, 1, t; A = K; finite g | O(0) = o(0) = {0} = Mathlib's `⊥` at `⊤`, not a ring and v(0) = ⊤ ≠ 0; t² ∉ O(t); x ∉ o(x); ∩ O(2^(−n)) = O_fin ≠ m_fin | holds | none |
| 2.3(d) | y = 0; x = 0; g = t, 2 in ℝ(t) | `x ≼_g 0` iff x = 0 = membership in 0·P_g; `x ≺_g 0` never; `0 ≺_g y` for y ≠ 0; `1 ≼_t t⁵ ≼_t 1`; `t ≼_2 1` fails | holds including the degenerate cases | none |
| 3.1 | ℤ_(p) ⊆ ℚ; real algebraic numbers over ℤ_(p); O = K | ℤ; ℚ (v(p^(1/n)) = 1/n); trivial group | holds without an order | none |
| 3.2(a), (c) (headline 1) | O = K; real algebraic numbers over ℤ_(p); O_fin of the real closure of ℚ(t) | all four hold; all four fail (residue characteristic p); all four hold | consistent | none |
| 3.2(b) | f(a) = 0; u < 0; f = X² − (2 + t), a = √2; O = K | b = a; with e = −1, f(a − δ) = f(a) + abs(u)·δ + cδ² ≥ abs(f(a))/2 > 0; b − a = t/(b + a) < t/(2√2) < t/√2; m = 0 | bound and signs correct | none |
| 3.2(d) (headline 1, second sentence) | ℚ(s), s − √2 infinitesimal; ℚ; ℝ(x) at x; residue characteristic 2 in (ii) ⇒ (i) | no root of X² − 2; ℚ not real closed; x ∈ m, x ≥ 1, k = ℝ; derivative 2X + 1 is ±1 at the residue roots 0, −1 | each excluded implication fails; (ii) ⇒ (i) holds in general | none |
| 3.3(a)–(c), (e) (headline 2) | real closure of ℚ(t); real closure of ℝ(t), r + t; ℚ(s) with s ↦ √2 + t; ℚ((t)) | unique maximal subfield = real algebraic numbers; ℝ and C′ ∋ r + t both maximal; only ℚ, not onto ℚ(√2); ℚ onto k = ℚ, not real closed | holds; uniqueness fails; hypotheses needed | none |
| 3.4 | principal ultrafilter; ℚ along a nonprincipal one; leading coefficient vanishing off a member of U | K₀; no y with y_i² = 2 for U-most i; degree d at U-most i suffices | holds along every ultrafilter | none |
| 4.1(a)–(c) | archimedean K; ℝ(t); ℝ(t, w); n = 0 in the strict criterion | 1, 2, 3 classes; `[2] ↦ ⊤`, `[t] ↦` class of (0, 1), `[w] ↦` class of (1, 0), order reversed; `1 < s_h` always | holds | none |
| 4.2(a)–(c) (headline 3) | ℝ; principal ultrafilter; ℝ(t); (n), (2ⁿ), (n^⌈log₂ n⌉); H finite | X − n unsolvable at once; midpoint (a_N + b_N)/2 solves the first N + 1; `s_g^(N+1)` solves the first N of each family, `t^n = s_g^(n(N+1)) < s_h`; `k < ⌈log₂ n⌉` and `k⌈log₂ n⌉log₂ n < n` for large n; empty set below [2] | holds; (S) and countable incompleteness needed | none |
| planned LocalFieldsRamificationPartII §5.7 | ℚ_p((t)) composite; V = K; p^(2ℤ) for ℤ_(p) | three convex subgroups ↔ composite, ℚ_p[[t]], ℚ_p((t)); one ↔ one; S_Δ = ℚ twice | holds; convexity needed | none |
| planned QuadraticFormInvariantsPartII §6.6 | ℚ((t)); ℚ(s)((t)); ℚ[x] at x² − 2; O = K; ℤ_p; 𝔽_p(s)[[t]] | ℚ only; ℚ(s), ℚ(s + t); ℚ maximal, not onto ℚ(√2); K itself; vacuous; maximal C ∋ s^p + t not onto 𝔽_p(s) | holds; the ℤ_p Check tests nothing | C01 |

**Duplication audit.** Mathlib has the classes, the natural valuation, the finite elements, the standard part and the balls, all cited and not restated; its file on real closed fields lists the hyperreals as not done. Tau Ceti has convex subgroups, the coarsening and the convex kernel, cited; it has no order isomorphism between overrings and convex subgroups (the only order isomorphism near it is `ValuationSubring.comapResidueOrderIso`), and nothing on valuations of ordered fields. Searched by object over main and the open roadmap pull requests: convex subrings of ordered fields, henselian implies convex, real closed ultrapowers, maximal subfields of valuation rings, overrings and convex subgroups. The one hit is GaloisCharacterizationOfPadicallyClosedFields §3.3, which uses "henselian valuation rings are convex for every ordering" as a step of a route and states no target for it. The two planned supplier sections are general (any valuation subring of any field; any henselian valuation ring of residue characteristic zero), their suppliers are on main, the layers named exist there, the ids 5.7 and 6.6 are free at main and at the open revisions of both suppliers, and the README lists each under its supplier as a section the package adds.

Overlap check: read MetricUltraproductsOfNormedRings, AxKochenErshov, GaloisCharacterizationOfPadicallyClosedFields, PadicallyClosedFields, DefectOfValuedFields; nothing shared (the finite part of an algebraic ultraproduct and countable saturation for norm conditions are MetricUltraproductsOfNormedRings §§3.6 and 5.3, compared and not restated; the lifting of residue fields is AxKochenErshov Layer 4 and QuadraticFormInvariantsPartII §6.1, cited).

**Supplier order.** Each cited section was opened where it is cited and states what is used: RealRootCountingAndIsolation §1.1 (the characterisation and the uniqueness of the order); SaturationAndQuantifierElimination §0.1 (finitely satisfiable partial types over fewer than κ parameters) and §0.4 (comparison); LocalFieldsRamificationPartII §5.1 (composites, the exact sequence with convex kernel); QuadraticFormInvariantsPartII §6.1 (sections of the residue map, algebraic closedness of coefficient fields); MetricUltraproductsOfNormedRings, at the head of its open pull request, Conventions, §3.6, §5.1 and §5.3; AxKochenErshov Layer 4, first item; Completed/RealAlgebraicGeometry, "Polynomial signs over real closed fields". Output of the dependency check:

    candidate: ValuationsOfOrderedFields is not in the merge order yet; checked as if placed after MetricUltraproductsOfNormedRings (the intake inserts it when its design is accepted)
    depcheck: 108 roadmaps, 497 edges, 0 problem(s)

Output of the section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Completeness.** 11 sections, each with a `*Needs:*` line, hypotheses in the sentence and a locator or a written route; the 38 Checks of the layers evaluated, 37 true and testing something and one false as written (R01); of the Checks of the two planned supplier sections, one is vacuous (C01). The four layers are the filed ones and their order is forced: 2.1 needs 1.2, 3.2 needs 2.1, 4.1 needs 2.3, 4.2 needs 3.4.

**Headline theorems.** (1) the four equivalent conditions for a valuation ring of a real closed field, and henselian implies convex in every ordered field: 3.2(a), (d). (2) maximal subfields of a convex ring of a real closed field: 3.3(a), (b). (3) density of growth classes under (S), (S) for ultrapowers, real closed ultrapowers: 4.2(c), 4.2(b), 3.4. Each Summary statement has the hypotheses of its section. No Lean file at this stage, so no padding probe.

Downstream use: the comparison relations at a scale are divisibility and residue order in P_g (HyperfiniteLengthCategoriesPartII), 4 clauses: P_g a convex valuation ring → 2.3(a); m_g its maximal ideal, convex → 2.3(a), 2.1(b); ordered residue field k_g → 2.1(d); the four relations → 2.3(d).
Downstream use: a field of representatives at a scale of the hyperreals, 4 clauses: the ultrapower is real closed → 3.4; P_g convex → 2.3(a); maximal subfield containing ℝ exists → 3.3(a); it maps isomorphically, with the order, onto k_g with retraction ρ → 3.3(b) through the planned QuadraticFormInvariantsPartII §6.6.
Downstream use: between two scales below a horizon lies a third, 3 clauses: scales are growth classes → 4.1(a), (c); the ultrapower has (S) → 4.2(b) through MetricUltraproductsOfNormedRings §5.1; density → 4.2(c).

**Copyright.** Twelve passages of the README were set beside ADH at their locators (the proofs of 3.5.10, 3.5.11, 3.5.14, 3.5.16, 3.5.17, 3.3.8 with 3.3.9, the statements of 3.1.4, 3.1.5, 3.5.4, B.7.7, the coarsening of §3.4 and the convex subgroups of §2.4) and two beside OAI26lib docstrings. The route of (ii) ⇒ (i) in 3.2 and the route of the planned §6.6 use the book's ideas in other words and are cited as such; the longest shared run is three words. ADH's contents (§2.4, §3.1, §3.3, §3.4, §3.5, Appendix B) do not map onto the layers: Layer 1 draws on §2.4 and §3.5, Layer 2 on §3.5 and §3.4, Layer 3 on §3.5, §3.3 and Appendix B, Layer 4 on §2.4.

Source independence: 14 passages compared with 2 sources, none shared; largest share ADH, 17 of 25 locators; contents compared with ADH: independent.

Research link: Layers 2 and 3 are the theory of convex valuations of ordered fields of Aschenbrenner, van den Dries and van der Hoeven (2017), §3.5 (Theorem 3.5.16, Corollary 3.5.17); Layer 4 is the general form of the scales of the OpenAI formal library (2026), used by the planned roadmaps on hyperfinite length categories. Rests on the README's sources, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for headline 3 (density of growth classes), carried by openai/math RankCircuits/NSA/Between.lean and Scale.lean, read. Headlines 1 and 2 are ADH, Princeton University Press 2017 (venue from the manifest; arXiv v7 read). Field: mathematics. No cited author matches the pull request's author. Lowest rung: Mathlib's `ArchimedeanClass`.

Filed text: 10 sections compared, with the scope paragraph, the closing exclusions and the end goal; departures: none. (Board issue 41518: §1(a) and §6(a) are carried as citations of Mathlib and of RealRootCountingAndIsolation §1.1; the filed addition to QuadraticFormInvariantsPartII §6.1 is carried as the planned §6.6 at the end of its layer; the filed MetricUltraproductsOfNormedRings §3(d), §6 and §7 follow that text to its §3.6, Conventions with §5.1, and §5.3; every status stays a complete route.)

## Not verifiable

- The Princeton edition of ADH was not opened; the roadmap cites the arXiv copy's numbers and says so.
- The author's report says two other board designs (ResolutionInPositiveCharacteristicPartII and PartIII) also plan a section 5.7 of LocalFieldsRamificationPartII. Their designs are not in the checkout I could read. If it holds, the second to merge renumbers its addition and its citations.
- Elaboration: not available in this lane, and the design has no Lean file.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "48b4e02bbd134147046a2cb7f7508891f91350db", "job": "REV-DESIGN-ValuationsOfOrderedFields", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
