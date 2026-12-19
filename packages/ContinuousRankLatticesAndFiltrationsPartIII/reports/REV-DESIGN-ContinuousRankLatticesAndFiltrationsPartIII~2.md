<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39815#issuecomment-7874235698 -->
Review (claude) of e83960b

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: lattice theory. Isotone and positive valuations and their metric are classical (Birkhoff, Lattice Theory, AMS, 1967, named by Loc10 and LSABC26, not read; Loc10 is an arXiv preprint, no journal verified). The sorting inequality, closed sets, dense extension and outer parts are carried only by LSABC26, an unrefereed GitHub Lean repository. Checked again against maintainers' decision 1: it names another repository, which LSABC26 says it rewrites; the 812 texts of that release held here contain no sorting inequality, convergence class or outer part.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 12 passages compared with 2 sources (the sorting sentence of 1.1, 2.2(d), 4.2(a), 4.3(a), 5.1, 5.2, the definition of 6.1, the statement and remark of 6.2, the definition of 7.1, the statement and route of 7.2, the valuation terms of the Conventions, the equivalence of 3.1), none copied; longest shared run 8 words, in the one-sentence remark after 2.2(d) (LSABC26 Basic.lean line 323); largest share LSABC26, 18 of 22 locators; contents compared with the sections of LSABC26's three files: independent (2.3 and 4.3 are moved from other sections and another file, Layer 6 joins parts of two files, 3.3 and 4.1 are not in the source, and the needs lines force the order).

**Research link:** Layers 1–3 are the classical theory of valuations and metric lattices that Loc10 (Lochmann 2010, Definition 3, Lemma 4) attributes to Birkhoff's Lattice Theory; Layers 5–7 are lattice lemmas that LSABC26 (2026) uses for subbundles and interval families. Rests on Loc10 and on the module docstrings of LSABC26's Closure.lean and OuterMeasure.lean, which I read.

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: sorting inequality, closed sets, extension and outer parts rest only on an unrefereed Lean repository that the maintainers' decision does not name. The design is accepted: both findings of round 1 are repaired, the repaired passages and all eighteen sections were recomputed and hold, and every source locator, library name and supplier citation resolves. Three small corrections and two format notes, none blocking. The scope question is for the maintainers and does not change the verdict.

## Repairs of round 1, finding by finding

- **F01 (the Check "Exponent 0 says nothing" of 1.1 concluded p ≥ 1): repaired.** The Check now ends "So the exponent 0 must be excluded; every p > 0 gives (a), by its route." The author also took the offered generalisation: the Conventions, 1.1, 1.2 and the Scope take real p > 0, and the route of 1.1(a) goes through x′ = x and the triangle inequality. Recomputed below (rows 1.1 and 1.2); the three library lemmas the new route names exist at the pin.
- **F02 (6.1 and ContinuousRankLatticesAndFiltrationsPartII §8.2, no owner named): repaired.** The Scope now reads "This roadmap owns the class of val-preserving maps and the facts of 6.1 and 6.2, among them f(⊥) = ⊥, derived in 6.1(a) from 3.1(a), and the bound for rank distances, derived in 6.1(b) from 2.2(h)", and leaves the bound for rel and the action on filtrations to that roadmap. Each sentence of the paragraph was checked against ContinuousRankLatticesAndFiltrationsPartII §§8.2 and 10.2 at its open head. Looking for the same pattern elsewhere found one more place, in the base (C01 below).
- **C01 (Summary without the bounds): repaired.** "Such a lattice L has a least element ⊥ and a greatest element ⊤, and carries a function val : L → ℝ with val(⊥) = 0 that is modular, …" agrees with ContinuousRankLatticesAndFiltrations §1.1.
- **N01 (e undefined at u ≥ v in the Check of 7.2): repaired.** "for u < v, and ⊥ otherwise".
- **N02 ("val is a continuous rank lattice" in 4.1): repaired.** "then L with val is a continuous rank lattice exactly when …".

There is no finding in this round.

## C01 — The base already notes f(⊥) = ⊥ for the same maps, and the ownership paragraph does not say so

The paragraph of the Scope on related statements says that this roadmap owns the class of val-preserving maps with the fact f(⊥) = ⊥, and compares only with ContinuousRankLatticesAndFiltrationsPartII §8.2. A reader who also reads the base finds the same class and the same fact there and cannot tell how the two relate. ContinuousRankLatticesAndFiltrations §3.4 ("Images under maps of controlled rank"), at its open head, lists as its first case "every monotone f with val′∘f = val and f(⊤) = ⊤", and adds that f(⊥) = ⊥ follows from strict monotonicity since val′(f(⊥)) = 0: the argument of 6.1(a). The base does not name the class, states no further fact about it and treats it as one case of a wider class of maps, so I do not count it as a second owner; but the list "Stated by ContinuousRankLatticesAndFiltrations and used here" omits §3.4, and the base is this roadmap's supplier.

One sentence in that paragraph settles it, for instance: "ContinuousRankLatticesAndFiltrations §3.4 uses the same maps as a case of its maps of controlled rank and notes f(⊥) = ⊥ for them; the class and its facts are stated here." No *Needs:* entry is wanted, since 6.1(a) is derived from 3.1(a) alone.

## C02 — The Check "Codirectedness is needed" of 5.1 calls the subspaces of K² a finite lattice

The Check says "In the subspaces of K², a finite lattice in which every set is closed". The README never restricts K (2.1 takes "three distinct lines" in K², and writes 𝔽₂² where it wants exactly three), and for an infinite field the lattice has infinitely many lines. The conclusion of the Check holds for every K: two distinct subspaces are at rank distance at least 1 (0 to a line 1, line to line 2, line to K² 1, 0 to K² 2), so the metric is discrete and every set is closed; {ℓ₁, ℓ₂} is not codirected and its meet 0 lies outside it. Replace the apposition by "whose rank distance is discrete, so that every set is closed", or take 𝔽₂².

## C03 — "The equivalence is this roadmap's" in the source note of 3.1 claims a classical statement

The note under 3.1 says that the equivalence (rd is a metric exactly when val is strictly increasing) is this roadmap's, and then cites Loc10, Lemma 4, part 2, as a comparison "for distributive lattices". Loc10 states exactly this equivalence in part 2 of Lemma 4 and, in the sentence before the lemma, attributes the lemma to Birkhoff's Lattice Theory (Theorem X.1 and a note in X.2) (Loc10 lines 137–146). What is true is that LSABC26 does not state it. Say "The equivalence is not in LSABC26; it is classical (Loc10, Lemma 4, part 2, stated there for distributive lattices and attributed to Birkhoff)".

## N01 — "the base" in the Conventions

The item on sources speaks of "the base's 'real-valued lattice'"; the README never introduces "the base" as a name for ContinuousRankLatticesAndFiltrations. Write the roadmap's name.

## N02 — ε in the Check "Exponent 0 says nothing" of 1.1

"d(b, ⊤) = ε < 1" needs 0 < ε (or 0 ≤ ε for a pseudometric); say "0 < ε < 1".

## Verified sound

**Automatic direction and section checks** (their output, run on this head):

    candidate: ContinuousRankLatticesAndFiltrationsPartIII is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrations (the intake inserts it when its design is accepted)
    depcheck: 52 roadmaps, 179 edges, 0 problem(s)
    sections: 0 finding(s) against d3f372b5ba23 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. Elaboration: not available in this lane, and a design has no Lean file; nothing was elaborated, and the padding probe does not apply.

**Principles.** No route-specific shortcut, no algorithm, no gap token or "must provide" line, no supplier addition, no machine path, pull-request number or process narrative in the README, the plan or the manifest. The one roadmap supplier, ContinuousRankLatticesAndFiltrations, is an open pull request adding a new folder and stands earlier in the merge order; ContinuousRankLatticesAndFiltrationsPartII is named in the Scope only and no *Needs:* line cites it. The plan file agrees with the README on all 18 statements and their hypotheses (read side by side), including the three repaired ones.

**Sources (the 15 sampled sections; 2.1, 3.2 and 5.3 as well).** Read at commit 6b1a33c: LSABC26 Basic.lean, Closure.lean, OuterMeasure.lean, RealFiltration/Basic.lean and RealFiltration/Metric.lean; and Loc10. The author flagged no locator as unverified.

- 1.1, 1.2: IsSortingLattice (Basic.lean line 74), a natural exponent with NeZero (line 81), dist_inf_le and dist_sup_le (85, 91), the TopologicalLattice and OrderClosedTopology instances (96, 101, the second under T2), completeSpace_of_monotone_or_antitone (110). "For nonzero natural exponents" is accurate; the real exponent p > 0 is the roadmap's and is proved by its own route.
- 2.2: dist_of_le (275), tendsto_iff_tendsto_val (301, for u_i comparable with a and any filter), dist_eq_val_add_sub (311), dist_add_dist_eq (315, hypotheses (a ⊔ c) ⊓ b ≤ c ≤ a ⊔ b), dist_add_dist_sub_le (326, a′ ≤ a and a ⊓ b ≤ c), relVal_eq_dist (333), dist_eq_relVal_add_relVal (336), the exponent-1 instance (342), lipschitzWith_val (348), lipschitzWith_inf (352), dist_apply_le_of_val_sub_le (359), the order-dual instance (368, with −val). All under the MetricLattice variable, as the README says.
- 2.3, 3.1: val_nonneg, val_le_val_top, eq_bot_of_val_nonpos, eq_top_of_val_top_le, val_sup_le, val_finset_sup_le_sum, relVal_le_relVal_sup_add_val (445–470, under CompleteMetricLattice); MetricLattice (169), eq_of_le_of_val_le (279), relVal_nonpos_iff (294).
- 3.3, 4.1: not in the source, as the README says; CompleteMetricLattice (177) is a metric lattice with ⊥, ⊤, val ⊥ = 0 and complete metric.
- 4.2, 4.3: exists_tendsto_of_antitone and exists_tendsto_of_monotone (385, 397, nets on a nonempty directed preorder), the two convergence-class instances (404, 414); OuterMeasure.lean val_iSup_le (32).
- 5.1, 5.2: Closure.lean IsClosed.sInf_mem_of_directedOn (37, a complete lattice with InfConvergenceClass), exists_minimal_of_isClosed (48, stated for complete metric lattices, proved from the former and Zorn).
- 6.1, 6.2: MetricLatticeHom (Basic.lean 497: a bounded order homomorphism preserving val, with f(⊥) = ⊥ derived) and its Lipschitz bound (506); exists_extension_of_dense (Closure.lean 76: g monotone on all of L, existence only, hypothesis val′(⊤) ≤ val(⊤)). The README's "weaker hypothesis on g and the uniqueness are this roadmap's" is accurate.
- 7.1, 7.2: outerPart (OuterMeasure.lean 43, points in U ∩ [0, 1]), outerPart_mono (46), le_outerPart_sup (51), outerPart_union (61), val_outerPart_le (77, rate val(⊤), dyadic lengths, U ∩ [0, 1]). The README's general rate and lengths are proved by its own route.
- Downstream note: RealFiltration/Metric.lean has the exponent-2 instance (line 371), RealFiltration/Basic.lean the mean as a modular, monotone, strictly increasing function on filtrations (lines 24–25, 308–314).
- Loc10: Definition 3 (valuation, isotone, positive; lines 130–134) and Lemma 4 (pseudometric on a distributive lattice, a metric exactly for positive valuations, the name "valuation metric lattice"; lines 141–151).

**Library names at the pins (each opened in its file).** Mathlib: `Real.zero_rpow` (needs x ≠ 0) and `Real.rpow_le_rpow_iff` (0 ≤ x, 0 ≤ y, 0 < z), both in Analysis/SpecialFunctions/Pow/Real.lean; `dist_triangle` (Topology/MetricSpace/Pseudo/Defs.lean); `LipschitzWith.uncurry`; `isClosed_eq` and `Continuous.ext_on` (both under T2); `TopologicalLattice`; `OrderClosedTopology`, `isClosed_le`; `SupConvergenceClass`, `InfConvergenceClass` and `isLUB_of_tendsto_atTop` (the last for a nonempty directed preorder, so it applies to the nets of 4.2 as stated); `zorn_le_nonempty₀` with its generated dual `zorn_ge_nonempty₀`; `Minimal` with its generated dual `Maximal`; `latticeClosure`; `Sublattice`; `map_mem_closure₂`; `IsClosed.mem_of_tendsto` (needs a nontrivial filter, which nonempty and codirected gives); `Metric.complete_of_convergent_controlled_sequences`; `cauchySeq_of_le_geometric_two`, `dist_le_of_le_geometric_two_of_tendsto₀`; `uniformContinuous_uniformly_extend`, `uniformly_extend_of_ind`, `IsClosed.completeSpace_coe`, `SeparationQuotient.completeSpace_iff`; `DenseRange.induction_on₂`; `SeparationQuotient.lift`, `SeparationQuotient.instMetricSpace`, `SeparationQuotient.dist_mk`; `MeasureTheory.measure_eq_iInf`; `Real.volume_real_closedBall`; `Besicovitch.exists_closedBall_covering_tsum_measure_le` (s-finite, outer regular, any set); `IsClosed.sInf_mem` (complete linear orders with the order topology); `IsModularLattice`. Tau Ceti: `SeparationQuotient.instLattice`, `mk_sup`, `mk_inf`, `monotone_mk` (Topology/Algebra/SeparationQuotient/Lattice.lean, for a topological lattice); `TauCeti.FiniteMeasuredSets` (a generalised Boolean algebra of measurable sets of finite measure) with `dist_def` (the real measure of the symmetric difference); `TauCeti.IsSubmodular` (f(a ⊔ b) + f(a ⊓ b) ≤ f a + f b). All exist where the supplier contracts place them.

**Duplication by object.** Neither pinned library has a sorting inequality for lattices, a rank distance of a modular function, a val-preserving map or an outer part (searched by object). In the roadmaps on main and the open pull requests, "sorting inequality", "dense sublattice", the monotone convergence classes and the outer part of an interval family occur nowhere; the maps with val′∘f = val occur in ContinuousRankLatticesAndFiltrations §3.4 (C01) and ContinuousRankLatticesAndFiltrationsPartII §8.2 (named in the Scope). The board package filed as MetricLatticesAndFiltrationsWithFiniteSecondMoment is the target this design answers, under its filed name, not a second plan. No open pull request changes this roadmap, drops an id it cites, or defines one only in a revision; this folder is not on main.

Overlap check: read ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, LatticeSystemsWithRealScalingAndPlaces; real-valued and continuous rank lattices, rd, rel and their rules for real-valued lattices: ContinuousRankLatticesAndFiltrations §§1.1–1.3, cited here; the same rules for isotone and positive valuations: this roadmap; val-preserving maps as a class, with f(⊥) = ⊥ and the rank-distance bound: this roadmap (the bound for rel and the action on filtrations: ContinuousRankLatticesAndFiltrationsPartII §8.2; the remark in ContinuousRankLatticesAndFiltrations §3.4: C01); nothing shared with LatticeSystemsWithRealScalingAndPlaces.

**Supplier citations** (each resolved at the supplier's open head, or on main for VonNeumannAlgebras).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Summary, Conventions | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | conditions (i)–(iv); continuous rank lattice = bounded, val(⊥) = 0; rd and rel |
| Conventions | ContinuousRankLatticesAndFiltrations §1.3(d) | yes | yes | complete-lattice structure with the given order and operations |
| Conventions, 3.3, 4.2, 5.2, 7.1 Checks | ContinuousRankLatticesAndFiltrations §1.4(b) | yes | yes | separation quotient of the sets of finite measure; Checks only |
| 2.1 | ContinuousRankLatticesAndFiltrations §1.1, §1.2(a) | yes | yes | rel ≥ 0, triangle inequality, monotonicity, for real-valued lattices |
| 2.2 | ContinuousRankLatticesAndFiltrations §1.2(b), (c) | yes | yes | metric, 1-Lipschitz val, joint Lipschitz inequality |
| 2.3 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | values in [0, val(⊤)], in the route after its theorem |
| 3.1, 3.2 | ContinuousRankLatticesAndFiltrations §1.1, §1.2(b) | yes | yes | modularity theorem; the valuation on the subgroups of ℤ is in its Checks |
| 4.1 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes | §1.3(c): rd complete for a real-valued lattice, no bounds assumed; the Checks of §1.1 show (iii) without (iv) |
| 4.2 | ContinuousRankLatticesAndFiltrations §1.3(b) | yes | yes | remark only |
| 4.3 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes | §1.3(b): a nonempty directed set with bounded val has a join whose val is the supremum |
| 5.3 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes | §1.3(d); §1.3(e) is the interval case |
| 6.1, 6.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | |
| 7.1 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes | §1.3(d) |
| Scope | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | same maps, "Then f(⊥) = ⊥", (a) the bound for rel, then the action on filtrations |
| Scope | ContinuousRankLatticesAndFiltrationsPartII §10.2 | yes | yes | route of (b): a closed sublattice has a greatest element |
| Scope | ContinuousRankLatticesAndFiltrations Layers 3–8; ContinuousRankLatticesAndFiltrationsPartII | yes | yes | filtrations there; cone (Layer 7), functional calculus and maps (8), opposite filtrations (9), canonical filtration (10), ultralimits (6) |
| Scope | VonNeumannAlgebras V5.LatticeFinite | yes (main) | yes | finiteness and projection modularity |

**Adversarial pass** (values recomputed in this round; the repaired passages first).

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), route for p > 0 | x′ = x; p = 1/2, 1, 2 | right side 0^p + d(y, y′)^p = d(y, y′)^p, so d(x ⊓ y, x ⊓ y′) ≤ d(y, y′); triangle through x′ ⊓ y gives d(x, x′) + d(y, y′) | holds for every p > 0 | none |
| 1.1, ℝ and p < 1 | x = 0, x′ = 2, y = y′ = 1 | minima 0, 1 and maxima 1, 2: left 1 + 1 = 2; right 2^p + 0 < 2 | fails, as stated | none |
| 1.1 Check, subsets of {1, 2} | (∅, {1}, ∅, {2}); (∅, {1, 2}, {1}, {1}) | first: left 0 + 2^p, right 2, fails for p > 1; second: left 1 + 1, right 2^p, fails for p < 1; both equal at p = 1; the chain ∅ ⊂ {1} ⊂ {1, 2} has distances 1, 1, 2 as 0 < 1 < 2 | holds | none |
| 1.1 Check, p = 0 | Boolean lattice, d(b, ⊤) = ε | sorting: 2 ≤ 2 always (t^0 = 1); (a): d(⊥, a) = 1 > 0 + ε; triangle inequalities of d: 1 ≤ 1 + ε, ε ≤ 2 | p = 0 excluded | N02 |
| 1.1(c) Check | pentagon, values 0, 1, 1, 1, 2 | rd(a, c) = 0, so (c, a) is at distance 0 from (a, a); c ≰ a | metric needed | none |
| 1.2 route | bound 2^(−N−1) | step d(j(n, k), j(n, k+1)) ≤ d(u_(n+k), u_(n+k+1)) < 2^(−n−k−1) = C/2/2^k with C = 2^(−n); d(u_n, J_n) ≤ 2^(−n); d(J_n, J_(n+1)) ≤ 2^(−n) + 2^(−n−1) + 2^(−n−1) = 2^(1−n) | holds | none |
| 1.2 Check | atoms a_n, x = x′ = y = a_n, y′ = a_m | left d(a_n, ⊥)^p + d(a_n, ⊤)^p = 2; right 0 + abs(1/n − 1/m)^p < 1; d(a_n, a_m) → 1/m ≠ 0, no limit | holds for p > 0 | none |
| 2.1(a), (d), (f), (h) | derivations; K² with three lines | (a): 0 + 0 ≤ 1 + 0; (d) reduces to val(a ⊓ b) + val(b ⊓ c) ≤ val(b) + val(a ⊓ c); (f): 1 ≤ 2, and 2 = 2 for K²; (h) reduces to (V1) for a ⊓ b, a′ ⊓ b′ and (V2) | holds | none |
| 2.2(c) | algebra; K², c = 0 and c = ℓ₃ | reduces to val(c) + val(a ⊓ b) = val(c ⊓ b) + val(a ⊓ c), which is (V1) at (a ⊔ c, b), (a, c), (a, b); 1 + 1 = 2; 2 + 2 = 4 ≠ 2 with (ℓ₁ ⊔ ℓ₃) ⊓ ℓ₂ = ℓ₂ ≰ ℓ₃ | holds | none |
| 2.2(d) | (K², ℓ₂, K², 0); (K², ℓ₂, ℓ₁, ℓ₁) | difference of defects = 2·(rel(a ⊓ c, a′) − rel(a ⊓ b, a′)); 0 → 2; 2 → 0 where a ⊓ b = ℓ₂ ≰ ℓ₁ | holds, hypothesis needed | none |
| 2.2(g), (h), (i) | constant family ℓ₂ against ℓ₁; [0, 1], k = 1 | val equal, rd = 2; rd′(fa, fb) ≤ val′(f(a ⊔ b)) − val′(f(a ⊓ b)); dual rel(0.3, 0.7) = 0.7 − 0.3 = 0.4 = rel(0.7, 0.3) | holds | none |
| 2.3 | a = c = ℓ₁, b = ℓ₂; chain with val(0) = −1 | (c): 1 ≤ 0 + 1; (b) fails: −1 > −2 | holds, val(⊥) = 0 needed | none |
| 3.1 | chain 0, 1/2, 2, 3; decreasing val on 0 < 1; 𝔽₂² | rd(1, 3) = 5/2; rd(0, 1) = −1; ℓ₁ ⊓ (ℓ₂ ⊔ ℓ₃) = ℓ₁ ≠ 0 | both directions hold | C03 |
| 3.3 | pentagon; constant val; K² | classes {0}, {a, c}, {b}, {1} with values 0, 1, 1, 2; one point; L̄ = L; (d): φ(a ⊓ b) ≤ φ(a) with equal w | holds | none |
| 4.1 | ℚ ∩ [0, 1]; subgroups of ℤ; duals | not complete, (iii) fails; rd(2ⁿℤ, 2ᵐℤ) = (2^(−n) − 2^(−m))/4, lim val = Σ_(p odd) 2^(−p) > 0 = val(0); val(⊤) − val gives least value 0, −val gives −val(⊤) | holds | none |
| 4.2 | empty s; non-directed s; ℕ; ℚ | tails filter trivial in the first two; (n) has no limit, val unbounded; {x² < 1/2} has no least upper bound | holds | none |
| 4.3 | empty family; singletons; three lines | ⊥, 0 ≤ C; join ⊥ with C = 0; 2 < 3 | holds | none |
| 5.1, 5.2 | (1/3, 2/3]; {ℓ₁, ℓ₂}; classes of measure ≥ 1/2 | meet 1/3 outside; meet 0 outside, distances ≥ 1 so every set closed; minimal elements have measure exactly 1/2, only maximal element ⊤ | holds | C02 |
| 6.1 | 𝔽₂², lines to ℓ₁; total ranks (3, 2); [0, 1] → [0, 2] | f(ℓ₂ ⊔ ℓ₃) = 𝔽₂² ≠ ℓ₁, f(ℓ₂ ⊓ ℓ₃) = 0 ≠ ℓ₁; none; f(⊤) = 1 ≠ 2 | holds | C01 |
| 6.2 | [0, 1) → [0, 2]; S = {0, K²}; top step | extension sends 1 to 1 ≠ 2; identity and "lines to ℓ₁" both extend; val′(⊤) ≤ val(⊤) = val′(f(⊤)) ≤ val′(⊤) | holds, both hypotheses needed | none |
| 7.1 | finite lattice; Lebesgue example | P_e(U) = ⨆ g(x); admissible = classes above O ∩ [0, 1], O open ⊇ U; P_e(ℚ) = ⊥ not admissible; P_e({x}) = ⊥, P_e([0, 1]) = ⊤ | holds | none |
| 7.2 | c = 0; λ(U) = ∞; radii; U = ∅ | every element admissible, 0 ≤ 0·λ(U); c·∞ = ∞; c·ℓ_k/M < 2r < 2r′ < ℓ_k gives val ≤ c·ℓ_k < 2Mr; T empty, z = ⊥ | holds | none |
| 7.2 Checks | Lebesgue; s(t) = frac(1/t), ⊥ for u ≥ v; e ≡ ⊤, ℓ_k = 1; gap m₀ | equality on [0, 1], 0 < 1 on [2, 3]; s maps (1/(n+1), 1/n] onto [0, 1), so P_e({x}) = ⊤ against 0; 1 > 0; P_e = ⊥ | holds | none |

**Completeness and organisation.** Every section has its hypotheses, a locator or the sentence that the statement is the roadmap's own, a *Needs:* line covering its statement and route, and Checks that could fail. The Checks of 1.1 use 2.2(e) and say so in the Check; listing it would make a cycle, and the route does not use it. The layers are named by their mathematics, and the needs lines force their order (2.2 needs 1.1; 3.1 needs 2.2; 4.1 and 4.2 need 3.1; 5.3 needs 4.1 and 4.2; 6.1 needs 5.3; 7.1 needs 4.2 and 5.1; 7.2 needs 4.3); only Layers 6 and 7 could be exchanged.

**Headline theorems.** Four, from the Summary: metric lattices (3.1, 3.2, 2.2(e), 3.3), completeness (4.1, 4.2), closed sublattices and extension (5.3, 6.2), outer parts (7.1(d), 7.2). Each is stated in the layers with the hypotheses of the Summary.

Downstream use: metric lattices (Summary, headline 1), 5 clauses: modular val → Conventions (V1); rd a metric iff val strictly increasing → 3.1; modular lattice → 3.2 with Mathlib `IsModularLattice`; sorting inequality → 2.2(e); separation quotient → 3.3 with Tau Ceti `SeparationQuotient.instLattice`.
Downstream use: extension from a dense sublattice (Summary, headline 3), 6 clauses: continuous rank lattices → ContinuousRankLatticesAndFiltrations §1.1; dense sublattice → Mathlib `Sublattice`, `Dense`; g monotone with val′∘g = val on S → 6.2; val′(⊤) ≤ val(⊤) → 6.2; existence → 6.2 with 4.1 and Mathlib `uniformly_extend_of_ind`; uniqueness → 6.1(c).
Downstream use: the bound by Lebesgue outer measure (Summary, headline 4), 6 clauses: continuous rank lattice with its complete-lattice structure → ContinuousRankLatticesAndFiltrations §§1.1 and 1.3(d); e and P_e → 7.1; (M) → 7.2; (S) with c ≥ 0 and ℓ_k → 0 → 7.2; λ on arbitrary sets → Mathlib `MeasureTheory.volume`, `MeasureTheory.measure_eq_iInf`; values in [0, ∞] with 0·∞ = 0 → Conventions. The README names no consumer in the repository, so the statements were taken from its Summary.

**Copyright and scope lines.**

Source independence: 12 passages compared with 2 sources (the sorting sentence of 1.1, 2.2(d), 4.2(a), 4.3(a), 5.1, 5.2, the definition of 6.1, the statement and remark of 6.2, the definition of 7.1, the statement and route of 7.2, the valuation terms of the Conventions, the equivalence of 3.1), none copied; longest shared run 8 words, in the one-sentence remark after 2.2(d) (LSABC26 Basic.lean line 323); largest share LSABC26, 18 of 22 locators; contents compared with the sections of LSABC26's three files: independent (2.3 and 4.3 are moved from other sections and another file, Layer 6 joins parts of two files, 3.3 and 4.1 are not in the source, and the needs lines force the order).

Research link: Layers 1–3 are the classical theory of valuations and metric lattices that Loc10 (Lochmann 2010, Definition 3, Lemma 4) attributes to Birkhoff's Lattice Theory; Layers 5–7 are lattice lemmas that LSABC26 (2026) uses for subbundles and interval families. Rests on Loc10 and on the module docstrings of LSABC26's Closure.lean and OuterMeasure.lean, which I read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: lattice theory. Isotone and positive valuations and their metric are classical (Birkhoff, Lattice Theory, AMS, 1967, named by Loc10 and LSABC26, not read; Loc10 is an arXiv preprint, no journal verified). The sorting inequality, closed sets, dense extension and outer parts are carried only by LSABC26, an unrefereed GitHub Lean repository. Checked again against maintainers' decision 1: it names another repository, which LSABC26 says it rewrites; the 812 texts of that release held here contain no sorting inequality, convergence class or outer part.

## Not verifiable

- Birkhoff, Lattice Theory, Chapter X: no legal copy was read; the README does not cite it and no statement rests on it.
- Whether Loc10 appeared in a journal: not determined; the manifest and this review cite arXiv v1.
- The files of the release of Alpöge et al. that are not held here: the scope check above covers the 812 texts held.
- Elaboration: not available in this lane (a design has no Lean file).

## Source issues

- none

## For the human reviewers

- Scope: Layers 1 and 5–7 cite only LSABC26 (GitHub lsernau/abc-lean at 6b1a33c, machine-written, unrefereed); maintainers' decision 1 names the release it rewrites, and the texts of that release held here lack these notions.
- Scope: LSABC26's own README (LSABC26 lines 5–30) presents the repository as Lean proofs of the Riemann hypothesis, abc and related statements; the roadmap uses only its lattice library files.
- Scope: the README's "Downstream consumers" names no roadmap of the repository; the uses it names are in LSABC26's RealFiltration and bundle files.
- Personal mathematics: the cited repository's owner is Luke Sernau; the board's git user is CBirkbeck; no name matches. "Sorting inequality" and "outer part" have no other source.
- Licence: LSABC26's README states Apache 2.0, copyright Anthropic PBC, "except where noted" (LSABC26 line 134); its LICENSE and NOTICE files were not opened. The design has no Lean file, so nothing was compared for reuse.
- Ownership (C01): ContinuousRankLatticesAndFiltrationsPartII §8.2 and ContinuousRankLatticesAndFiltrations §3.4 each note f(⊥) = ⊥ for the same maps; a citation of 6.1 from them is a change to those roadmaps' own pull requests.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e83960b02dff283890719b83f0661c78d77305ef", "job": "REV-DESIGN-ContinuousRankLatticesAndFiltrationsPartIII~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
