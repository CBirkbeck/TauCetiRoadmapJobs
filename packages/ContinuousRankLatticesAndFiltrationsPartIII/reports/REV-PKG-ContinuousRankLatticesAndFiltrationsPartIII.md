<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39868#issuecomment-7875552215 -->
Review (claude) of 8fa9c92

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: lattice theory. Isotone and positive valuations and their metric are classical (Birkhoff, Lattice Theory, AMS, 1967, named by Loc10 and LSABC26, not read; Loc10 is an arXiv preprint, no journal verified). The sorting inequality, closed sets, dense extension and outer parts are carried only by LSABC26, an unrefereed GitHub Lean repository; maintainers' decision 1 names another repository, and among the texts held here these notions occur only in files of LSABC26.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 15 passages compared with 2 sources (the sorting sentence of 1.1, the routes of 1.2 and 3.2, 2.1(g), the remark of 2.2(d), 5.1, 5.2, the definition of 6.1, the statement of 6.2, the definition of 7.1, the statement and route of 7.2, the docstrings of `SatisfiesSortingInequality` and `intervalOuterPart`, the valuation terms of the Conventions, the equivalence of 3.1), none copied; longest shared run 8 words (N01); largest share LSABC26, 18 of 23 source notes; contents compared with the sections of LSABC26's three files: independent.

**Research link:** Layers 1–3 are the classical theory of valuations and metric lattices that Lochmann (2010, Definition 3 and Lemma 4) refers to Birkhoff's Lattice Theory; Layers 5–7 are lattice lemmas that LSABC26 (2026) uses for filtrations, subbundles and interval families. Rests on Loc10 and on the module docstrings of LSABC26, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the sorting inequality, closed sets, dense extension and outer parts are carried only by an unrefereed Lean repository that no maintainers' decision names. The package is accepted: I recomputed every statement, Check and route of the seven layers and found nothing false, every sampled locator is where the README says, every cited library declaration exists at the pin, and `Suggested.lean` elaborates with `sorry` as its only warning and states all the headline theorems without padding. There are two small corrections and two format notes, none blocking.

## C01 — The supplier contract places `SeparationQuotient` in a file that does not define it

A reader who opens the file named in the contract to see what the separation quotient is will not find its definition. In "From Mathlib" (line 627) the README lists "`Topology/Inseparable.lean`: `SeparationQuotient`, `SeparationQuotient.lift`". At the pin, `SeparationQuotient` is defined in `Mathlib/Topology/Defs/Filter.lean` (`def SeparationQuotient := Quotient (inseparableSetoid X)`); only `SeparationQuotient.lift` is in `Mathlib/Topology/Inseparable.lean`. The smallest change is to split the entry: "`Topology/Defs/Filter.lean`: `SeparationQuotient`; `Topology/Inseparable.lean`: `SeparationQuotient.lift`".

## C02 — The Conventions say Layers 5–7 are stated on a complete lattice, but the statement of 6.2 is not

The description of the companion file does not match the file for Layer 6. Under "Formal statements" (line 38) the README says "Layers 5–7 take a continuous rank lattice with its complete-lattice structure". In `Suggested.lean`, `IsValPreserving` and `existsUnique_isValPreserving_extension` take `[Lattice L] [BoundedOrder L]` and `[Lattice L'] [BoundedOrder L']`, with no `CompleteLattice`, and the module docstring of the same file says "Layers 5 and 7". The Lean statement is the better one (6.2 needs no complete-lattice structure). The smallest change is in the README: "Layers 5 and 7 take a continuous rank lattice with its complete-lattice structure; Layer 6 takes bounded lattices".

## N01 — The remark after 2.2(d) tracks a docstring of the source

"So the defect of the triangle inequality does not fall when a falls" (line 150) shares a run of eight words with the docstring of `dist_add_dist_sub_le` (LSABC26 Basic.lean line 323). It is one short sentence and the statement itself is the roadmap's, so this is form; a wording of its own would be, for example, "So lowering a can only increase rd(a, c) + rd(c, b) − rd(a, b)".

## N02 — "L̄ is a point" in the last Check of 3.3 needs L nonempty

Mathlib's `Lattice` allows the empty type, and the README is careful about this elsewhere ("nonempty closed sublattice" in 5.3). Adding "for nonempty L" to the Check "A constant valuation" (line 289) makes it literally true.

## Verified sound

**Elaboration.** `lake env lean packages/ContinuousRankLatticesAndFiltrationsPartIII/Suggested.lean`, run from the content repository: 12 warnings, all "declaration uses `sorry`", no error. No `set_option`, no sorry'd data, 20 declarations (8 definitions with real bodies, 12 theorems), every declaration with a docstring, every binder in its own signature (no `variable` line), 243 lines. The three definitions restated from ContinuousRankLatticesAndFiltrations (`IsRealValuedLattice`, `IsContinuousRankLattice`, `rankDist`) have bodies identical, field by field, to those of that roadmap's `Suggested.lean` at its open head, in a different namespace.

**Padding probe.** Each of the 12 theorems was tried, on a copy of the file, with `rfl`, `simp`, `infer_instance`, `exact?` and `simp_all [rankDist, SatisfiesSortingInequality]`: none closes any of them (12 of 12 fall back to `sorry` in each of the five runs). Nothing restates a definition, mirrors a Check or treats a boundary case.

**Headline theorems** (from the Summary) and where they are stated: the pseudometric (`IsIsotoneValuation.exists_pseudoMetricSpace`), the sorting inequality (`IsIsotoneValuation.satisfiesSortingInequality`), the descent to the separation quotient (`IsIsotoneValuation.exists_isPositiveValuation_separationQuotient`), metric exactly when strictly increasing (`strictMono_iff_exists_metricSpace`), modularity (`IsPositiveValuation.isModularLattice`), completeness (`IsPositiveValuation.isRealValuedLattice_iff_completeSpace`, `SatisfiesSortingInequality.completeSpace`), monotone nets (`IsPositiveValuation.exists_isLUB_tendsto_of_monotone`), closed sublattices (`IsContinuousRankLattice.isRealValuedLattice_of_isClosed`), extension (`existsUnique_isValPreserving_extension`), outer parts (`IsContinuousRankLattice.intervalOuterPart_union`, `IsContinuousRankLattice.val_intervalOuterPart_le`). All statable, all stated; all 20 backticked names the README gives as its own are declared.

**Library names.** The 54 Mathlib names I checked (those of the `*Needs:*` lines and of "From Mathlib") all resolve at the pin, each in the file the README gives except `SeparationQuotient` (C01). In particular `zorn_ge_nonempty₀` and `zorn_le_nonempty₀` (`Order/Zorn.lean`), `map_mem_closure₂` (`Topology/Constructions/SumProd.lean`), `dist_le_of_le_geometric_two_of_tendsto₀` (`Analysis/SpecificLimits/Basic.lean`), `DenseRange.induction_on₂` (`Topology/DenseEmbedding.lean`), `IsDirectedOrder` (`Order/Directed.lean`), `IsClosed.sInf_mem` (`Topology/Order/Monotone.lean`, for a complete linear order with its order topology, as 5.1 says). I read the signature of `Besicovitch.exists_closedBall_covering_tsum_measure_le`: an arbitrary set `s`, an s-finite outer regular measure, radii from sets `f x` meeting every `Ioo 0 δ`, a countable `t ⊆ s`, and `∑' μ (closedBall x (r x)) ≤ μ s + ε`, which is what the route of 7.2 uses; and of `Metric.complete_of_convergent_controlled_sequences` (the bound `B N` for `N ≤ n, m`), which is what the route of 1.2 uses. Tau Ceti: `SeparationQuotient.instLattice` (for `[Lattice X] [TopologicalLattice X]`), `mk_sup`, `mk_inf`, `monotone_mk` in `TauCeti/Topology/Algebra/SeparationQuotient/Lattice.lean`; `TauCeti.FiniteMeasuredSets.dist_def` (`dist s t = μ.real (s ∆ t)`) and its `TopologicalLattice` instance in `TauCeti/MeasureTheory/Measure/FiniteMeasuredSets.lean`; `TauCeti.IsSubmodular` (`f (a ⊔ b) + f (a ⊓ b) ≤ f a + f b`) in `TauCeti/Order/Lattice/Submodular.lean`, so that (V1) is submodularity of val and of −val as 2.1 says. No pinned declaration states a target of this roadmap (searched for the sorting inequality, isotone and positive valuations, metric lattices, the outer part).

**Sources: the sample.** I fetched and read `Basic.lean`, `Closure.lean`, `OuterMeasure.lean` of LSABC26 at the commit of the manifest, and the two files the manifest marks "located only", `RealFiltration/Basic.lean` and `RealFiltration/Metric.lean`; and Loc10, Definition 3 and Lemma 4. For each of the 15 sampled targets the declarations named in its source note exist under those names in the file given, with the hypotheses the note reports:

- 1.2: `completeSpace_of_monotone_or_antitone`, for a natural exponent with `NeZero p` ("nonzero natural exponents" is right).
- 2.1: class `ValuedLattice`, `val_inf_supermodular`, `relVal` and the twelve theorems to `relVal_finset_inf_le_sum` (the last with `[OrderTop L]`, as 2.1(f) has it).
- 2.2: the ten theorems named, the `IsSortingLattice L 1` instance and the order-dual instance; all stand after `variable [MetricLattice L]`, as the note says. Loc10 Lemma 4 is stated for a distributive lattice, as the note says.
- 2.3: the five `CompleteMetricLattice` theorems named.
- 3.1: class `MetricLattice`, `eq_of_le_of_val_le`, `relVal_nonpos_iff`, `eq_bot_of_val_nonpos`, `eq_top_of_val_top_le`. The source has the metric as data, so "the equivalence is not in LSABC26" is right; Loc10 Lemma 4, part 2, states it for distributive lattices, and the text before the lemma refers it to Birkhoff.
- 3.2: the `IsModularLattice` instance. 4.1: class `CompleteMetricLattice` with the four ingredients listed. 4.2: `exists_tendsto_of_antitone`, `exists_tendsto_of_monotone`, both convergence-class instances. 4.3: `CompleteMetricLattice.val_iSup_le` in `OuterMeasure.lean`.
- 5.1: `IsClosed.sInf_mem_of_directedOn`, for a complete lattice with `InfConvergenceClass`. 5.2: `exists_minimal_of_isClosed`. 5.3: `CompleteMetricLattice.ofClosure`, with `⊥ ∈ s` and `⊤ ∈ s`.
- 6.1: `MetricLatticeHom` and `MetricLatticeHom.lipschitzWith`. 6.2: `MetricLatticeHom.exists_extension_of_dense` (g monotone on all of L, existence only) and `DenseRange.exists_continuous_extension`.
- 7.1: `outerPart` (points in `U ∩ Icc 0 1`), `outerPart_mono`, `le_outerPart_sup`, `outerPart_union`. Also 7.2: `val_outerPart_le`, with `2⁻¹ ^ k` and `val ⊤`.
- Located only: `RealFiltration/Basic.lean` has the `ValuedLattice (RealFiltration L)` instance with the mean and the theorem that the mean is strictly increasing; `RealFiltration/Metric.lean` has `IsSortingLattice (RealFiltration L) 2`. The paragraph on downstream consumers reports both correctly.

**Adversarial table.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 sorting inequality, Checks | subsets of {1, 2} at (∅, {1}, ∅, {2}); at (∅, {1,2}, {1}, {1}); p = 0; skewed Boolean lattice | 0^p + 2^p against 2: fails for p > 1; 1 + 1 against 2^p + 0: fails for 0 < p < 1; p = 0: 2 = 2 (rpow x 0 = 1); d(⊥, a) = 1 > 0 + ε, and the skewed distances satisfy the triangle inequality (1 ≤ 1 + ε, ε ≤ 2) | holds | none |
| 1.1(a)–(c) | route at x′ = x; pentagon for (c) | 0^p = 0 for p > 0, so d(x ⊓ y, x ⊓ y′)^p ≤ d(y, y′)^p; pentagon: rd(a, c) = 1 − 1 = 0, (c, a) at distance 0 from (a, a), c ≰ a | holds; metric needed in (c) | none |
| 1.2 completeness | route constants; lattice of atoms a_n | 2^(−n)/2/2^k = 2^(−n−k−1); d(u_n, J_n) ≤ 2^(−n); d(J_n, J_(n+1)) ≤ 2^(−n) + 2^(−n−1) + 2^(−n−1) = 2^(1−n); atoms: left 1^p + 1^p = 2, right abs(1/n − 1/m)^p < 1; chains ≤ 3; d(a_n, a_m) → 1/m ≠ 0 | holds; sorting needed | none |
| 2.1(a)–(h) | pentagon 0, 1, 1, 1, 2; three lines in K² | (V1) at (a, b): 2 + 0 = 1 + 1; rel(c, a) = 0 with c ≰ a; (a): 0 + 0 ≤ 1 + 0, strict; (f): 1 ≤ 2, and 2 = 2 for K²; (h) reduces to val((a ⊓ b) ⊔ (a′ ⊓ b′)) ≤ val((a ⊔ a′) ⊓ (b ⊔ b′)) | holds | none |
| 2.2(c) | lines, c = 0 and c = ℓ₃; algebra with (V1) only | 1 + 1 = 2; 2 + 2 = 4 ≠ 2 with (ℓ₁ ⊔ ℓ₃) ⊓ ℓ₂ = ℓ₂ ≰ ℓ₃; the identity is val(c) + val(a ⊓ b) = val(a ⊓ c) + val(c ⊓ b), from three uses of (V1) | holds, (V2) not used | none |
| 2.2(d) | (K², ℓ₂, K², 0); (K², ℓ₂, ℓ₁, ℓ₁) | defect 0 → 2; with a ⊓ b = ℓ₂ ≰ c: 2 → 0; difference = 2(rel(a ⊓ c, a′) − rel(a ⊓ b, a′)) | holds; hypothesis needed | none |
| 2.2(e), (g), (i) | subsets of {1, 2}; constant family ℓ₂ against ℓ₁; [0, 1] with k = 1 | equality at p = 1 in both quadruples; val equal, rd = 2; dual rel at (0.3, 0.7) = 0.4 = rel(0.7, 0.3), rd = 0.4 | holds | none |
| 2.3 | lines; chain with val(0) = −1 | 2 < 3; (c): 1 ≤ 0 + 1; −1 > −2 | holds; val(⊥) = 0 needed | none |
| 3.1 equivalence | chain 0, 1/2, 2, 3; decreasing val on 0 < 1; pentagon; empty L | rd(1, 3) = 5/2; rd(0, 1) = −1; pentagon rd(a, c) = 0; converse: a < b gives rd = val b − val a > 0 with (V1) only | holds in both directions | none |
| 3.2 modularity | pentagon; subgroups of ℤ | u ⊔ y = v ⊔ y = x ⊔ y and u ⊓ y = v ⊓ y = y ⊓ z; pentagon: (V1) forces val(a) = val(c); (a ⊔ b) ⊓ c = c ≠ a | holds; strictness needed | none |
| 3.3 quotient | pentagon; K²; constant val | classes {0}, {a, c}, {b}, {1} with values 0, 1, 1, 2; L̄ = L for a positive val; constant: rd = 0 | holds (N02) | none |
| 4.1 equivalence | ℚ ∩ [0, 1]; subgroups of ℤ; dual with val(⊤) − val and with −val; finite | rd(2ⁿℤ, 2ᵐℤ) = (2^(−n) − 2^(−m))/4, values tend to Σ_(p odd) 2^(−p) > 0 = val(0); dual least element has value 0, or −val(⊤) | holds | none |
| 4.2 nets | ℚ; ℕ with val n; [0, t], t < 1/2; a non-directed set {ℓ₁, ℓ₂} | no bound, no limit; distances ≥ 1, no limit; distance 1/2 − t; Ici ℓ₁ ∩ Ici ℓ₂ = ∅ in the subtype, so the filter of tails is ⊥ | holds | none |
| 4.3 | empty family; singletons in the measure algebra; lines | F = ∅ reads 0 ≤ C and the join is ⊥; C = 0 gives ⊥; 2 < 3 | holds | none |
| 5.1, 5.2 | (1/3, 2/3]; {ℓ₁, ℓ₂}; classes with val ≥ 1/2 | meet 1/3 outside; meet 0 outside; minimal elements have value exactly 1/2 by 3.1(a), only maximal ⊤ | holds; both hypotheses needed | none |
| 5.3 | ℚ ∩ [0, 1]; S = {ℓ₁}; S ∋ ⊥, ⊤ | not complete; val − val(s₀) = 0 against value 1 at the least element; ranking is val | holds | none |
| 6.1 | collapse of lines in 𝔽₂²; chains of ranks (3, 2), (2, 3); [0, 1] ⊂ [0, 2] | 𝔽₂² ≠ ℓ₁ and 0 ≠ ℓ₁; no element of value 3, resp. 2, in the target; f(⊤) = 1 ≠ 2 | holds | none |
| 6.2 | S = [0, 1) into [0, 2]; S = {0, K²}; reverse inequality | extension sends 1 to 1 ≠ 2; two extensions; val(a) ≤ val′(⊤) on a dense set | holds; both hypotheses needed | none |
| 7.1 | U = ∅; finite L; Lebesgue example; U = ℚ | P_e(∅) = ⊥; ⨆ g(x); inf over open O ⊇ U of λ(O ∩ [0, 1]) = λ(U ∩ [0, 1]) (enlarge O by ℝ ∖ [0, 1]); P_e(ℚ) = ⊥ not admissible | holds | none |
| 7.2 | c = 0; λ(U) = ∞; U = [2, 3]; s(t) = frac(1/t); e ≡ ⊤ with ℓ_k = 1; gap m₀ | ⊥ and 0 ≤ 0·∞ = 0; ∞; 0 ≤ 1; t = 1/(n + y − η) with η < t gives s(t) < y < s(t) + t, so P_e({x}) = ⊤ against 0; 1 > 0; c·ℓ_k/M < 2r < 2r′ < ℓ_k gives val ≤ c·ℓ_k < 2M·r | holds; (M) and ℓ_k → 0 needed | none |

**Lean against README.** Each of the 12 theorems has the hypotheses of its README statement: `hp : 0 < p` in 1.2; the metric and `hd` in 4.1, 4.2 and 5.3; nonempty directed index in 4.2; `Dense`, monotone `g`, `hgv` and `htop` in 6.2; `u < v` in both (M) and (S), `0 ≤ c`, `0 < ℓ k` and `ℓ → 0` in 7.2, with the conclusion in `ℝ≥0∞`.

- Downstream use: the dyadic bound of the source (val(P_e(U)) ≤ val(⊤)·λ(U) when short intervals get at most 2^(−k)·val(⊤)), 6 clauses: continuous rank lattice with complete-lattice structure → ContinuousRankLatticesAndFiltrations §§1.1, 1.3(d); P_e → 7.1; (M) → 7.2; (S) with c = val(⊤), ℓ_k = 2^(−k) → 7.2; 0 ≤ val(⊤) → 2.3(a); outer measure → Mathlib `MeasureTheory.volume`. Written as an `example` after the declarations of the file and closed from `IsContinuousRankLattice.val_intervalOuterPart_le` with `h.val_bot ▸ h.strictMono.monotone bot_le` and `tendsto_pow_atTop_nhds_zero_of_lt_one`; no further hypothesis needed.
- Downstream use: completeness of a lattice with a metric and the sorting inequality of exponent 2 (the filtration lattice named under the downstream consumers), 3 clauses: sorting inequality at p = 2 → 1.1; monotone Cauchy sequences converge → hypothesis of 1.2; complete → 1.2. `h.completeSpace (by norm_num) hm ha` elaborates.
- Downstream use: extension of a val-preserving map from a dense sublattice, 5 clauses: continuous rank lattices → ContinuousRankLatticesAndFiltrations §1.1; dense sublattice → Mathlib `Sublattice`, `Dense`; monotone val-preserving g on S → 6.2; val′(⊤) ≤ val(⊤) → 6.2; val-preserving map → 6.1. Stated in `Suggested.lean` as it stands.

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | conditions (i)–(iv) |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (c): a real-valued lattice is complete for rd |
| 4.3 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | continuous rank lattice |
| 4.3 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b): value of a directed join is the supremum; (d): complete lattice |
| 5.3 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes | definition; (d) |
| 6.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | definition |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | definition |
| 7.1 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes | definition; (d) |

Read at the open head of ContinuousRankLatticesAndFiltrations. The non-supplier references also resolve: its §1.2(a)–(c), §1.4(b) and §3.4 (first case: monotone f with val′∘f = val and f(⊤) = ⊤, with the remark f(⊥) = ⊥); ContinuousRankLatticesAndFiltrationsPartII §8.2 (same maps, the rel bound) and §10.2 (route (b) takes a greatest element of a closed sublattice); VonNeumannAlgebras V5.LatticeFinite on main (modularity of the projection lattice from the centre-valued trace). All citations on `*Needs:*` lines carry the full name and `§` or `§§`.

**Supplier order.** The dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`. The section check: `sections: 0 finding(s)`. The only roadmap supplier is ContinuousRankLatticesAndFiltrations, earlier in the merge order; ContinuousRankLatticesAndFiltrationsPartII is later and is cited on no `*Needs:*` line. No gap, no supplier addition (`additions.json` is empty), no machine path, pull-request number or process word in the four files.

**Duplication and ownership.** No roadmap on main or open states the sorting inequality, the monotone-sequence completeness criterion, val-preserving maps as a class, closed or dense sublattices of these lattices, or outer parts (searched by object). ContinuousRankLatticesAndFiltrations §§1.1–1.2 states modularity, the metric and the rules of rel for real-valued lattices; 2.1, 2.2, 3.1 and 3.2 here state them without the limit conditions, say so at each place, and the Scope section lists the pairs. Section 4.1 uses §1.3(c) of that roadmap for one direction and does not restate it.

Overlap check: read ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, LatticeSystemsWithRealScalingAndPlaces; real-valued and continuous rank lattices, rd, rel and their rules under conditions (i)–(iv): ContinuousRankLatticesAndFiltrations, cited here; the same rules for isotone and positive valuations: this roadmap; the class of val-preserving maps with f(⊥) = ⊥ and the rank-distance bound: this roadmap, earlier in the merge order than ContinuousRankLatticesAndFiltrationsPartII, whose §8.2 keeps the rel bound and the action on filtrations; nothing shared with LatticeSystemsWithRealScalingAndPlaces, which imports the base and owns shift lattices and lattice systems.

**Organisation.** The layers are the roadmap's own: Layer 2 gathers, for isotone valuations, material that the source proves for metric and complete metric lattices in four places; 3.3 and 4.1 are not in the source; 4.3 comes from the source's third file; Layer 6 joins the maps of its first file with the extension of its second. The order is forced by the needs lines (2.2 needs 1.1; 3.1 needs 2.2; 4.1 needs 3.1; 5.3 needs 4.1 and 4.2; 6.1 needs 5.3; 7.1 needs 4.2 and 5.1; 7.2 needs 4.3).

Source independence: 15 passages compared with 2 sources (the sorting sentence of 1.1, the routes of 1.2 and 3.2, 2.1(g), the remark of 2.2(d), 5.1, 5.2, the definition of 6.1, the statement of 6.2, the definition of 7.1, the statement and route of 7.2, the docstrings of `SatisfiesSortingInequality` and `intervalOuterPart`, the valuation terms of the Conventions, the equivalence of 3.1), none copied; longest shared run 8 words (N01); largest share LSABC26, 18 of 23 source notes; contents compared with the sections of LSABC26's three files: independent.

Research link: Layers 1–3 are the classical theory of valuations and metric lattices that Lochmann (2010, Definition 3 and Lemma 4) refers to Birkhoff's Lattice Theory; Layers 5–7 are lattice lemmas that LSABC26 (2026) uses for filtrations, subbundles and interval families. Rests on Loc10 and on the module docstrings of LSABC26, which I read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: lattice theory. Isotone and positive valuations and their metric are classical (Birkhoff, Lattice Theory, AMS, 1967, named by Loc10 and LSABC26, not read; Loc10 is an arXiv preprint, no journal verified). The sorting inequality, closed sets, dense extension and outer parts are carried only by LSABC26, an unrefereed GitHub Lean repository; maintainers' decision 1 names another repository, and among the texts held here these notions occur only in files of LSABC26.

## Not verifiable

- Birkhoff, Lattice Theory: named by Loc10 and by the source as the origin of the classical statements of Layers 2 and 3; not cited by the README and not read (no legal copy). Nothing in the package rests on it.
- "Without a greatest element", said of the lattice of filtrations under the downstream consumers: the source file states the valuation and its strictness but not this; it is not a target and I did not prove it.
- LeanSearch was not available for the library near-matches; the duplication search used the pinned sources and the roadmaps' search by object.

## Source issues

- none

## For the human reviewers

- Scope: Layers 1 and 5–7 cite only LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, machine-written, unrefereed); maintainers' decision 1 names a different repository, which LSABC26 says it rewrites.
- Scope: "Downstream consumers" names no roadmap of the repository; the uses it names are files of LSABC26. The pull request's author matches no author of the two sources.
- Licence: the bodies of `SatisfiesSortingInequality` and `intervalOuterPart` in `Suggested.lean` agree with `IsSortingLattice.sort` (`Basic.lean`) and `outerPart` (`OuterMeasure.lean`) of LSABC26 up to the exponent's type and the restriction to [0, 1]; names differ. I did not read that repository's licence.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8fa9c9215acb1f8c7bbd788c9752bb3c76e6b2be", "job": "REV-PKG-ContinuousRankLatticesAndFiltrationsPartIII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
