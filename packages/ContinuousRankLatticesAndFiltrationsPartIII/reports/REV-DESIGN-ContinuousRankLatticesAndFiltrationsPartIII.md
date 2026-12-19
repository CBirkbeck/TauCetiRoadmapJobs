<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39815#issuecomment-7873165940 -->
Review (claude) of 64f87d1

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: lattice theory. Isotone and positive valuations and their metric are classical (Birkhoff, Lattice Theory, AMS, 1967, named by Loc10 and LSABC26, not read; Loc10 is an arXiv preprint). The sorting inequality, closed sets, extension from dense sublattices and outer parts are carried only by LSABC26, an unrefereed GitHub Lean repository. Maintainers' decision 1 names another repository; LSABC26 says it rewrites that release, and the 814 texts of the release held here contain none of these notions.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 10 passages compared with 2 sources (the sorting sentence of 1.1, 2.2(d), 4.2(a), 5.2, the definition of 6.1, the remark of 6.2, the definition of 7.1, the route of 7.2, the Scope remark on spectral subspaces, the valuation terms of the Conventions), none copied; the longest shared run is 9 words, in the one-sentence statement after 2.2(d) (LSABC26 Basic.lean line 323); largest share LSABC26, about 20 of 25 locators; contents compared with LSABC26's three files: independent (Layer 2 takes the distance lemmas the source proves for metric lattices, 2.3 and 4.3 come from other sections and another file, Layer 6 joins parts of two files, 3.3 and 4.1 are not in the source, and the needs lines force the order).

**Research link:** Layers 1–3 are the theory of metric lattices that Loc10 (Definition 3, Lemma 4) attributes to Birkhoff's Lattice Theory, Chapter X; Layers 5–7 are the lattice lemmas that LSABC26 (2026) uses for subbundles and for its interval families. Rests on Loc10 and on the docstrings of LSABC26's Closure.lean and OuterMeasure.lean, which I read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "Exponent 0 says nothing" of 1.1 concludes that p ≥ 1 is needed, but 1.1(a) holds for every real p > 0

   A reader takes from the last sentence of that Check ("So p ≥ 1 is needed") that the bound 1.1(a) can fail for an exponent between 0 and 1, and an implementer keeps a hypothesis and a library lemma the statement does not need. The example in the Check refutes only p = 0. For any p > 0, put x = x′ in the sorting inequality: the right side is d(y, y′)^p, so d(x ⊓ y, x ⊓ y′) ≤ d(y, y′), since t ↦ t^p is increasing; the same in the other variable and for ⊔. The triangle inequality then gives d(x ⊓ y, x′ ⊓ y′) ≤ d(x ⊓ y, x′ ⊓ y) + d(x′ ⊓ y, x′ ⊓ y′) ≤ d(x, x′) + d(y, y′). With p = 1/2 on the Check's own four-element lattice this is the instance that separates the two readings: there the sorting inequality of exponent 1/2 itself fails at the Check's quadruple (left side 1 + 0 against right side ε^(1/2) < 1), so the lattice is no counterexample for p = 1/2, and by the argument above none exists. The source agrees: it asks only that the natural exponent be nonzero (LSABC26 Basic.lean line 81).

   The smallest change is the sentence: "So the exponent 0 must be excluded." The author may also wish to state 1.1 and 1.2 for every real p > 0, with the route of (a) through x = x′ and the triangle inequality (it then needs no power inequality); that is offered, not required, since the statements as written for p ≥ 1 are true.

2. **F02** (P2) 6.1(a) and 6.1(b) state for the val-preserving maps what ContinuousRankLatticesAndFiltrationsPartII §8.2 already states for the same maps, and no owner is named

   Two roadmaps would each formalise the first facts about one class of maps. ContinuousRankLatticesAndFiltrationsPartII §8.2 ("Maps of lattices") opens with a monotone map f of continuous rank lattices with val′∘f = val and f(⊤) = ⊤, states "Then f(⊥) = ⊥" in its first sentence, and in (a) the bound rel′(f(u), f(v)) ≤ rel(u, v). Section 6.1 here defines the same class, states f(⊥) = ⊥ in (a) at the same generality, and in (b) the bound for rank distances, which is the sum of the two instances of the Part II bound (rd = rel + rel, 2.2(a)). The paragraph on Part II under "Related statements elsewhere" mentions the finer bound but not f(⊥) = ⊥, says that Part II states it "for the val-preserving maps of 6.1" although Part II neither uses that name nor cites 6.1, and closes with "Neither roadmap needs the other", which leaves the class of maps and f(⊥) = ⊥ with two owners.

   The smallest change is to name one owner in that paragraph and make the text follow it. Either 6.1 cites ContinuousRankLatticesAndFiltrationsPartII §8.2 for f(⊥) = ⊥ (Part II is earlier in the merge order, so the citation is allowed; the scheduling cost is the author's to weigh), or the paragraph says that this roadmap owns the class of maps with f(⊥) = ⊥ and the rank-distance bound, both derived here from 3.1(a) and 2.2(h) alone, and that the relative-rank bound and the action on filtrations are Part II's. In the second case the matching citation in Part II §8.2 is a change to that roadmap, which is for its own pull request; it is listed for the maintainers below.

**Summary.** Possibly out of scope: the sorting inequality, closed sets, extension and outer parts rest only on an unrefereed Lean repository that the maintainers' decision does not name. The design needs changes on two points: a Check of 1.1 concludes that the exponent must be at least 1, which is false (every p > 0 gives 1.1(a)), and 6.1 states again, at the same generality, what ContinuousRankLatticesAndFiltrationsPartII §8.2 states for the same maps, with no owner named. All eighteen sections were otherwise recomputed and found correct, and every source locator, library name and supplier citation resolves. One small correction and two format notes, none blocking.

## C01 — The Summary describes a continuous rank lattice without its bounds

The second sentence of the Summary says that "such a lattice" (a continuous rank lattice) carries a val that is modular, strictly increasing and has the monotone limits. Those three conditions define a real-valued lattice; ContinuousRankLatticesAndFiltrations §1.1 adds ⊥, ⊤ and val(⊥) = 0 for a continuous rank lattice, and the Conventions here say so. A reader who starts from the Summary meets headline 3 with a different object in mind. Adding "with ⊥ and ⊤ and val(⊥) = 0" to that sentence, or naming real-valued lattices there, settles it.

## N01 — The family e of the Check "Monotonicity (M) is needed" in 7.2 is given by a formula only for u < v

s(v − u) is the fractional part of 1/(v − u), which has no value at v = u, while 7.1 takes e on all of ℝ × ℝ. Say "for u < v, and ⊥ otherwise".

## N02 — "val is a continuous rank lattice" in 4.1

The second sentence of 4.1 reads "then val is a continuous rank lattice exactly when …"; the subject is L with val.

## Verified sound

**Automatic direction and section checks** (their output):

    candidate: ContinuousRankLatticesAndFiltrationsPartIII is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrations (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 175 edges, 0 problem(s)
    sections: 0 finding(s) against 3e7ef4e918c6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. Elaboration: not available in this lane, and a design has no Lean file; nothing was elaborated.

**Principles.** No route-specific shortcut, no algorithm, no gap, no supplier addition, no machine path in the three files. The one supplier is ContinuousRankLatticesAndFiltrations, an open pull request that adds a new roadmap and stands earlier in the merge order. The statements the base makes for real-valued lattices (modularity, the rules of rel, the metric) are stated here for isotone and positive valuations, which is strictly more general, and each such section names the base section it generalises.

**Sources (all 18 sections, which include the 15 sampled).** I read LSABC26's Basic.lean, Closure.lean, OuterMeasure.lean, RealFiltration/Basic.lean and RealFiltration/Metric.lean at commit 6b1a33c, and Loc10. Every declaration the README names exists in the file named: IsSortingLattice with dist_inf_le, dist_sup_le and the two instances (Basic.lean lines 74–101, natural exponent with NeZero); completeSpace_of_monotone_or_antitone (line 110); ValuedLattice (156), val_inf_supermodular (196), relVal to relVal_finset_inf_le_sum (206–264); the ten distance lemmas of 2.2 (275–359) with the exponent-1 instance (342) and the order-dual instance (368, with −val); MetricLattice (169), eq_of_le_of_val_le (279), the modular instance (283), relVal_nonpos_iff (294); the two net theorems and the convergence-class instances (385–414); CompleteMetricLattice (177) and its five lemmas of 2.3 (445–470); MetricLatticeHom and its Lipschitz bound (497–506); Closure.lean: IsClosed.sInf_mem_of_directedOn (37), exists_minimal_of_isClosed (48), ofClosure (58, for ⊥, ⊤ ∈ s), exists_extension_of_dense (76, g monotone on all of L, existence only); OuterMeasure.lean: val_iSup_le (32), outerPart (43, points in U ∩ [0, 1]), outerPart_mono, le_outerPart_sup, outerPart_union (46–61), val_outerPart_le (77, c = val(⊤), dyadic lengths). The README's notes on what the source restricts (natural exponents, metric lattices, U ∩ [0, 1], ⊥ and ⊤ in the generating set) are all accurate. Loc10: Definition 3 (isotone and positive valuations, Loc10 line 134) and Lemma 4 (pseudometric on a distributive lattice, a metric exactly for positive valuations, "valuation metric lattice" after it; Loc10 lines 140–151) support the Conventions, 2.1, 2.2 and 3.1 as comparisons. The author flagged no locator as unverified.

**Library names at the pins (file and declaration opened).** Mathlib: `IsModularLattice` (Order/ModularLattice.lean), `TopologicalLattice`, `OrderClosedTopology` and `isClosed_le` (Topology/Order/OrderClosed.lean), `SupConvergenceClass`, `InfConvergenceClass`, `isLUB_of_tendsto_atTop` (Topology/Order/MonotoneConvergence.lean; the class asks convergence of the inclusion of s for every s with a least upper bound, as 4.2(b) says), `zorn_le_nonempty₀` with its dual `zorn_ge_nonempty₀` (Order/Zorn.lean), `Minimal`, `Maximal`, `latticeClosure`, `Sublattice`, `map_mem_closure₂`, `isClosed_eq` and `Continuous.ext_on` (both under T2), `IsClosed.mem_of_tendsto`, `LipschitzWith.uncurry` (constant Kα + Kβ, so 2 in 1.1(b)), `Real.add_rpow_le_rpow_add` (1 ≤ p, nonnegative reals), `Metric.complete_of_convergent_controlled_sequences`, `cauchySeq_of_le_geometric_two`, `dist_le_of_le_geometric_two_of_tendsto₀`, `uniformContinuous_uniformly_extend`, `uniformly_extend_of_ind`, `IsClosed.completeSpace_coe`, `SeparationQuotient.completeSpace_iff`, `DenseRange.induction_on₂`, `SeparationQuotient.lift`, `SeparationQuotient.instMetricSpace`, `SeparationQuotient.dist_mk`, `MeasureTheory.measure_eq_iInf`, `Real.volume_real_closedBall`, `Besicovitch.exists_closedBall_covering_tsum_measure_le` (s-finite, outer regular, any set s, radii sets accumulating at 0), `IsClosed.sInf_mem` (Topology/Order/Monotone.lean, complete linear orders). Tau Ceti: `SeparationQuotient.instLattice`, `mk_sup`, `mk_inf`, `monotone_mk` (Topology/Algebra/SeparationQuotient/Lattice.lean), `TauCeti.FiniteMeasuredSets.dist_def` (the real measure of the symmetric difference), `TauCeti.IsSubmodular` (f(a ⊔ b) + f(a ⊓ b) ≤ f a + f b). All 40 exist as cited.

**Duplication by object.** Neither pinned library has a sorting inequality, a rank distance of a modular real function, a val-preserving map or an outer part (searched by object in both). Among the roadmaps on main and the open pull requests, the sorting inequality, dense-sublattice extension and outer parts occur nowhere else; "closed sublattice" occurs in ContinuousRankLatticesAndFiltrationsPartII §10.2 (a route step, which 5.3(a) generalises, as the Scope says) and once in a route of EntropyProfilesAndGaussianModelsPartII. No open pull request drops an id this README cites, defines one only in a revision, or changes this roadmap; I confirmed that the base and Part II are open pull requests adding new folders and that this folder is not on main.

Overlap check: read ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, LatticeSystemsWithRealScalingAndPlaces (and looked at ArcwiseConnectedness, unrelated); real-valued and continuous rank lattices, rd, rel and their rules for real-valued lattices: ContinuousRankLatticesAndFiltrations §§1.1–1.3, cited here; the same rules for isotone and positive valuations: this roadmap; val-preserving maps with f(⊥) = ⊥: stated by both this roadmap (6.1) and ContinuousRankLatticesAndFiltrationsPartII §8.2, no single owner (R02); nothing shared with LatticeSystemsWithRealScalingAndPlaces.

**Supplier citations** (every section is new; each citation resolved at the supplier's open head).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | conditions (i)–(iv), rd, rel, continuous rank lattice = bounded with val(⊥) = 0 |
| Conventions | ContinuousRankLatticesAndFiltrations §1.3(d) | yes | yes | the complete-lattice structure with the given order and operations |
| Conventions, 3.3, 4.2, 5.2 Checks | ContinuousRankLatticesAndFiltrations §1.4(b) | yes | yes | separation quotient of the sets of finite measure; Checks only |
| 2.1 | ContinuousRankLatticesAndFiltrations §1.1 and §1.2(a) | yes | yes | rel ≥ 0, rel = 0 iff ≤, triangle, monotonicity, for real-valued lattices |
| 2.2 | ContinuousRankLatticesAndFiltrations §1.2(b), (c) | yes | yes | metric, 1-Lipschitz val, joint Lipschitz inequality |
| 2.3 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | values in [0, val(⊤)], in the route after the theorem |
| 3.1 | ContinuousRankLatticesAndFiltrations §1.1, §1.2(b) | yes | yes | |
| 3.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | theorem "a real-valued lattice is modular"; the valuation on subgroups of ℤ is in its Checks |
| 4.1 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes | (iii), (iv); §1.3(c) completeness of rd |
| 4.2 | ContinuousRankLatticesAndFiltrations §1.3(b) | yes | yes | remark only |
| 4.3 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes | §1.3(b): nonempty directed set with bounded val has a join whose val is the supremum |
| 5.3 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes | §1.3(d); §1.3(e) intervals as the special case |
| 6.1, 6.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | |
| 7.1 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes | §1.3(d) |
| Scope | ContinuousRankLatticesAndFiltrationsPartII §8.2, §10.2 | yes | yes | but see R02 |
| Scope | VonNeumannAlgebras V5.LatticeFinite | yes (main) | yes | finiteness and projection modularity |

**Adversarial pass** (values recomputed here).

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 Check, exponent 1 | subsets of {1, 2}, x = y = ∅, x′ = {1}, y′ = {2} | left 0^p + 2^p, right 2; p = 1: 2 = 2; p = 2: 4 > 2 | holds | none |
| 1.1 Check, exponent 0 | Boolean lattice, d(b, ⊤) = ε; p = 0 and p = 1/2 | p = 0: 2 ≤ 2 and (a) fails, 1 > ε; p = 1/2: sorting itself fails, 1 > ε^(1/2); general p > 0: (a) follows from x = x′ and the triangle inequality | "p ≥ 1 is needed" false | R01 |
| 1.1(b) | Lipschitz constants | 1 in each variable, 1 + 1 = 2 jointly | holds | none |
| 1.1(c), Check | pentagon, values 0, 1, 1, 1, 2 | rd(a, c) = 0, (c, a) in the closure of {(a, a)}, c ≰ a | metric needed | none |
| 1.2 route | controlled sequence, bound 2^(−N−1) | step 2^(−n−k−1) = C/2/2^k with C = 2^(−n); d(u_n, J_n) ≤ 2^(−n); d(J_n, J_(n+1)) ≤ 2^(−n) + 2·2^(−n−1) = 2^(1−n) | holds | none |
| 1.2 Check | atoms a_n, x = x′ = y = a_n, y′ = a_m | left 1 + 1 = 2, right abs(1/n − 1/m)^p < 2; triangle inequality of d checked (sides 1, 1, ≤ 1) | holds | none |
| 2.1(a), (d), (f), (h) | derivation from (V1), (V2); K² with three lines | (a): 0 + 0 ≤ 1 + 0; (f): 1 ≤ 2 and 2 = 2; (h) reduces to val(a ⊓ b) + val(a′ ⊓ b′) = val(join) + val(meet) ≤ val((a ⊔ a′) ⊓ (b ⊔ b′)) + val(a ⊓ a′ ⊓ b ⊓ b′) | holds | none |
| 2.1 Check, pentagon | (V1) at (a, b), (c, b) | 2 + 0 = 1 + 1 twice; rel(c, a) = 1 − 1 = 0, c ≰ a | holds | none |
| 2.2(c) | algebra from (V1) only; K², c = 0 and c = ℓ₃ | identity reduces to val(c) + val(a ⊓ b) = val(a ⊓ c) + val(c ⊓ b), which is (V1) for (a ⊔ c, b); 1 + 1 = 2; 2 + 2 = 4 ≠ 2 with (ℓ₁ ⊔ ℓ₃) ⊓ ℓ₂ = ℓ₂ ≰ ℓ₃ | holds | none |
| 2.2(d) | K²: (K², ℓ₂, K², 0); (K², ℓ₂, ℓ₁, ℓ₁) | defect 0 → 2; 2 → 0 with a ⊓ b = ℓ₂ ≰ ℓ₁ | holds, hypothesis needed | none |
| 2.2(i) | [0, 1], k = 1, (0.3, 0.7) | dual relative rank 0.7 − 0.3 = 0.4 = rel(0.7, 0.3); rank distance 0.4 on both | holds | none |
| 2.3(b), (c) | chain 0 < 1 with val(0) = −1; a = c = ℓ₁, b = ℓ₂ | −1 > −2; 1 ≤ 0 + 1 | holds | none |
| 3.1 | chain 0 < 1 < 2 < 3 with 0, 1/2, 2, 3; decreasing val on 0 < 1; one point | rd(1, 3) = 5/2; rd(0, 1) = −1; one point: both sides true | holds in both directions | none |
| 3.2 | pentagon; route | u ⊔ y = v ⊔ y = x ⊔ y and u ⊓ y = v ⊓ y = y ⊓ z, so val(u) = val(v); pentagon: (a ⊔ b) ⊓ c = c ≠ a | holds | none |
| 3.3 | pentagon; constant val; K² | classes {0}, {a, c}, {b}, {1} with values 0, 1, 1, 2; a point; L̄ = L | holds | none |
| 4.1 | ℚ ∩ [0, 1]; subgroups of ℤ | rd(2ⁿℤ, 2ᵐℤ) = (2^(−n) − 2^(−m))/4; lim val = Σ_(p odd) 2^(−p) > 0 = val(0) | holds | none |
| 4.1 Check, duals | [0, 1] with 1 − x and with −x | new least element has value 0, respectively −1 | holds | none |
| 4.2(b) | s empty or not directed | the filter of tails is ⊥ unless s is nonempty and directed | holds | none |
| 4.3 | empty family; singletons in the Lebesgue algebra; three lines | ⊥ with 0 ≤ C; join ⊥ with C = 0; 2 < 3 | holds | none |
| 5.1, 5.2 | (1/3, 2/3] in [0, 1]; {ℓ₁, ℓ₂}; classes of measure ≥ 1/2 | meet 1/3 ∉ C; meet 0 ∉ C; minimal elements have measure exactly 1/2 (the measure has no atoms), only maximal element ⊤ | holds | none |
| 5.3 | S = {ℓ₁}; ℚ ∩ [0, 1]; S = [b, a] | val − val(s₀) = 0 at s₀, val(s₀) = 1; not closed, not complete; the base's interval | holds | none |
| 6.1 | 𝔽₂², every line to ℓ₁; chains of total ranks (3, 2); [0, 1] → [0, 2] | f(ℓ₂ ⊔ ℓ₃) = 𝔽₂² ≠ ℓ₁, f(ℓ₂ ⊓ ℓ₃) = 0 ≠ ℓ₁; no map; f(⊤) = 1 ≠ 2 | holds; (a), (b) also in Part II §8.2 | R02 |
| 6.2 | S = [0, 1) → [0, 2]; S = {0, K²}; S without ⊤ | extension sends 1 to 1 ≠ 2; two extensions; val(⊤) = sup val on S ≤ val′(⊤) | holds, both hypotheses needed | none |
| 7.1(b), (d) | finite lattice; Lebesgue example | P_e(U) = ⨆ g(x); admissible = classes above O ∩ [0, 1], O open ⊇ U (Lindelöf); val(P_e(U)) = outer measure of U ∩ [0, 1]; P_e(ℚ) = ⊥ not admissible | holds | none |
| 7.2 | c = 0; λ(U) = ∞; radii; e ≡ ⊤ with ℓ_k = 1; s(t) = frac(1/t) | P_e = ⊥; ∞; c·ℓ_k/M < 2r < 2r′ < ℓ_k gives val ≤ c·ℓ_k < 2Mr; 1 > 0; intervals [s(t), s(t) + t], t < 2ε, cover (0, 1) since s maps each (1/(n+1), 1/n] onto [0, 1) | holds | none |
| 7.2 Check, sharpness | U ⊆ [0, 1]; U = [2, 3] | equality; 0 < 1 | holds | none |

**Completeness and organisation.** Every section has its hypotheses, a locator or the sentence that the statement is this roadmap's, a *Needs:* line that lists what its statement and route use, and Checks that could fail. The layers are named by their mathematics. Their order is forced by the needs lines (2.2 needs 1.1; 3.1 needs 2.2; 4.1 and 4.2 need 3.1; 5.3 needs 4.1 and 4.2; 6.1 needs 5.3; 7.1 needs 4.2 and 5.1); only the order of Layers 6 and 7 is free.

**Headline theorems.** Four, from the Summary: metric lattices (3.1, 3.2, 2.2(e), 3.3), completeness (4.1, 4.2), closed sublattices and extension (5.3, 6.2), outer parts (7.1(d), 7.2). Each is stated in the layers with the same hypotheses. There is no Lean file at the design stage, so the padding probe does not apply.

Downstream use: metric lattices (Summary, headline 1), 5 clauses: modular val → Conventions (V1); rd metric iff strictly increasing → 3.1; modular lattice → 3.2 with Mathlib `IsModularLattice`; sorting inequality → 2.2(e); separation quotient → 3.3 with Tau Ceti `SeparationQuotient.instLattice`.
Downstream use: extension from a dense sublattice (headline 3), 6 clauses: continuous rank lattices → ContinuousRankLatticesAndFiltrations §1.1; dense sublattice → Mathlib `Sublattice`, `Dense`; g monotone and val-preserving on S → 6.2; val′(⊤) ≤ val(⊤) → 6.2; existence → 6.2 with 4.1 and Mathlib's uniform extension; uniqueness → 6.1(c).
Downstream use: the bound by Lebesgue outer measure (headline 4), 6 clauses: continuous rank lattice with its complete-lattice structure → ContinuousRankLatticesAndFiltrations §§1.1, 1.3(d); e and P_e → 7.1; (M) → 7.2; (S) with c and ℓ_k → 0 → 7.2; λ on arbitrary sets → Mathlib `MeasureTheory.volume`, `MeasureTheory.measure_eq_iInf`; values in [0, ∞] with 0·∞ = 0 → Conventions. The README names no consumer in the repository; these statements were taken from its Summary.

**Copyright and scope lines.**

Source independence: 10 passages compared with 2 sources (the sorting sentence of 1.1, 2.2(d), 4.2(a), 5.2, the definition of 6.1, the remark of 6.2, the definition of 7.1, the route of 7.2, the Scope remark on spectral subspaces, the valuation terms of the Conventions), none copied; the longest shared run is 9 words, in the one-sentence statement after 2.2(d) (LSABC26 Basic.lean line 323); largest share LSABC26, about 20 of 25 locators; contents compared with LSABC26's three files: independent (Layer 2 takes the distance lemmas the source proves for metric lattices, 2.3 and 4.3 come from other sections and another file, Layer 6 joins parts of two files, 3.3 and 4.1 are not in the source, and the needs lines force the order).

Research link: Layers 1–3 are the theory of metric lattices that Loc10 (Definition 3, Lemma 4) attributes to Birkhoff's Lattice Theory, Chapter X; Layers 5–7 are the lattice lemmas that LSABC26 (2026) uses for subbundles and for its interval families. Rests on Loc10 and on the docstrings of LSABC26's Closure.lean and OuterMeasure.lean, which I read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: lattice theory. Isotone and positive valuations and their metric are classical (Birkhoff, Lattice Theory, AMS, 1967, named by Loc10 and LSABC26, not read; Loc10 is an arXiv preprint). The sorting inequality, closed sets, extension from dense sublattices and outer parts are carried only by LSABC26, an unrefereed GitHub Lean repository. Maintainers' decision 1 names another repository; LSABC26 says it rewrites that release, and the 814 texts of the release held here contain none of these notions.

## Not verifiable

- Birkhoff, Lattice Theory, Chapter X: no legal copy; the README does not cite it, and no statement rests on it.
- LSABC26's NOTICE and licence file were not opened; the licence is for the human reviewers.
- Elaboration: not available in this lane (a design has no Lean file).

## Source issues

- none

## For the human reviewers

- Scope: Layers 1 and 5–7 (sorting inequality, closed sets, extension, outer parts) cite only LSABC26, github lsernau/abc-lean at 6b1a33c, machine-written and unrefereed; it is not the repository that maintainers' decision 1 names.
- Scope: the README's "Downstream consumers" says no roadmap of the repository builds on this one; the uses it names are in LSABC26's RealFiltration and bundle files.
- Personal mathematics: the design names no author of its own; the cited repository's owner is Luke Sernau, and the terms "sorting inequality" and "outer part" have no other source. No match of names could be tested.
- Licence: LSABC26's licence was not read in this review; the design proposes its own names and has no Lean file yet, so nothing was compared for reuse.
- Ownership (R02): if 6.1 is to own f(⊥) = ⊥ for val-preserving maps, ContinuousRankLatticesAndFiltrationsPartII §8.2 needs a citation of it, which is a change to that roadmap's pull request.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "64f87d1ce18df421f92f56c1bffc43d6bbc3bb80", "job": "REV-DESIGN-ContinuousRankLatticesAndFiltrationsPartIII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
