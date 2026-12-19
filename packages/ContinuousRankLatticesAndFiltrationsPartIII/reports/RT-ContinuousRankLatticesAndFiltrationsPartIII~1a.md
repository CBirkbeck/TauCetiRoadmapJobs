<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39868#issuecomment-7876576654 -->
Red team round 1 pass a (claude) of 8fa9c92

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: lattice theory. Isotone and positive valuations and their metric are classical (Birkhoff, Lattice Theory, AMS, 1967, named by Loc10 and LSABC26, not read; Loc10 is an arXiv preprint, no journal verified). The sorting inequality, closed sets, dense extension and outer parts are carried only by LSABC26, an unrefereed GitHub Lean repository. Maintainers' decision 1 names another repository, which LSABC26 says it rewrites; among the texts held here these notions occur only in LSABC26's files.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 13 passages compared with 2 sources (the sorting sentence of 1.1, 2.2(d), the metric-lattice convention, 4.2(a), 4.3(a), 5.1, 5.2, the definition of 6.1, the statement and remark of 6.2, the definition of 7.1, the statement of 7.2, the valuation terms of the Conventions, the equivalence of 3.1), none copied; the longest shared run is 9 words (C02); largest share LSABC26, 21 of 27 locators; contents compared with the section headings of LSABC26's Basic.lean, Closure.lean and OuterMeasure.lean: independent (2.2 precedes 3.1 and 2.3 is moved forward, 3.3 and 4.1 are not in the source, 4.3 comes from another file, Layer 6 joins parts of two files; the needs lines 2.2 → 1.1 and 3.1 → 2.2 force the order of Layers 1–3).

**Research link:** Layers 1–3 are the classical theory of valuations and metric lattices that Loc10 (Lochmann, 2010, Definition 3, Lemma 4) attributes to Birkhoff's Lattice Theory; Layers 5–7 are lattice lemmas that LSABC26 (Sernau et al., 2026) uses for subbundles and interval families. Rests on Loc10 and on the module docstrings of LSABC26, which I read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the sorting inequality, closed sets, dense extension and outer parts rest only on an unrefereed Lean repository that the maintainers' decision does not name. No finding: all 18 sections and all 20 declarations were recomputed on the instances listed below and hold as stated, every library name resolves at the pins, every citation of ContinuousRankLatticesAndFiltrations resolves at its open head and states what is used, and every source locator was read. Accepted; three small corrections and two format notes, none blocking. The package makes no supplier addition and declares no gap.

## Findings

None.

## Small corrections

## C01 — The attribution after 4.2(b) gives ContinuousRankLatticesAndFiltrations §1.3(b) for continuous rank lattices only, but that section covers every lattice of 4.2

A reader takes the existence of least upper bounds in 4.2(a) to be new outside continuous rank lattices, and an implementer proves it a second time. ContinuousRankLatticesAndFiltrations §1.3(b) is stated for every real-valued lattice (a nonempty directed set with val bounded above has a least upper bound s with val(s) = sup val), and by 4.1 a metric lattice whose metric is complete is exactly a real-valued lattice, with or without ⊥ and ⊤. So for the range of an increasing net the least upper bound of 4.2(a) is that section's, in the full generality of 4.2; what 4.2(a) adds is convergence, rd(u_i, s) = val(s) − val(u_i) → 0. The sentence "For a continuous rank lattice, the existence of the least upper bounds in (a) is ContinuousRankLatticesAndFiltrations §1.3, part (b)" (README line 336) is true but names the smaller class. Smallest change: "By 4.1 the lattices of this section are the real-valued lattices, and the existence of the least upper bound in (a) is ContinuousRankLatticesAndFiltrations §1.3, part (b); (a) adds the convergence of the net." The route may stay as it is (it does not use that section and creates no cycle).

## C02 — Two one-clause remarks stay close to the docstrings of LSABC26

Neither is a copied passage (each is a single clause of about a dozen words), but both are remarks rather than formulas, so the wording is free. In 2.2(d) (line 150), "the defect of the triangle inequality does not fall when a falls" shares a run of 9 consecutive words with LSABC26 Basic.lean line 323, and differs from that clause by one preposition. In 1.1 (line 47), "sorting two pairs of reals … does not increase their ℓ^p distance" follows LSABC26 Basic.lean lines 71–72 (shared runs of 3 and 6 words). Suggested rewording: for 2.2(d), "So replacing a by a smaller element can only enlarge the excess rd(a, c) + rd(c, b) − rd(a, b)"; for 1.1, "the ℓ^p distance between two pairs of reals is not increased when each pair is replaced by its minimum and its maximum".

## C03 — The Conventions say Layers 5–7 take the complete-lattice structure, but the statement of 6.2 does not

The bullet under "Formal statements" (line 38) says "Layers 5–7 take a continuous rank lattice with its complete-lattice structure". The Lean statement of 6.2 (`existsUnique_isValPreserving_extension`) and the definition of 6.1 (`IsValPreserving`) take `[Lattice L] [BoundedOrder L]`, and the module docstring of `Suggested.lean` says "Layers 5 and 7". A reader matching prose to the formal statement of 6.2 looks for a binder that is not there. Change the bullet to "Layers 5 and 7 …; Layer 6 needs only the bounded lattices".

## Format notes

## N01 — Checks that use a later or unlisted section do not say so

The Checks of 1.1 use the pentagon of 2.1 and 2.2(e), which come after it; the Checks of 5.2 use 2.2(f) and 3.1(a), and the remark after the needs line of 5.1 uses 4.2; none is on the section's needs line. No route depends on them and no cycle arises. A phrase "(used by the Checks only)" on those needs lines, or beside the Checks, would tell a reader building in order that 1.1 does not wait for Layer 2.

## N02 — Three library pointers in the supplier contracts are slightly off

`SeparationQuotient` itself is defined in Mathlib `Topology/Defs/Filter.lean` (the contract lists it under `Topology/Inseparable.lean`, where `SeparationQuotient.lift` is). The Besicovitch covering property of ℝ, which the contract of 7.2 invokes in words, is the instance of Mathlib `MeasureTheory/Covering/BesicovitchVectorSpace.lean`. The step "the net is Cauchy, and it converges" in the route of 4.2(a) is Mathlib `cauchySeq_tendsto_of_complete`, which holds for any preorder index and could be named.

## The adversarial pass

README targets (18 sections), each with the instances tried and the values on each side.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a) from exponent p > 0 | x′ = x; p = 0 on the skewed Boolean lattice | x′ = x leaves d(x⊓y, x⊓y′)^p ≤ d(y, y′)^p (0^p = 0); p = 0: both sides 2, and d(⊥, a) = 1 > 0 + ε | holds for p > 0, fails at p = 0 as the Check says | none |
| 1.1 Check, exponent 1 exact | subsets of {1, 2}: (∅, {1}, ∅, {2}) and (∅, {1,2}, {1}, {1}) | 0^p + 2^p against 2 (fails p > 1); 2 against 2^p + 0 (fails 0 < p < 1); equal at p = 1 | holds | none |
| 1.1(c) needs a metric | pentagon, values 0,1,1,1,2 | rd(a, c) = 0, (c, a) at distance 0 from (a, a), c ≰ a | holds | none |
| 1.2 completeness | controlled sequence; countably many atoms | d(j(n,k), j(n,k+1)) < 2^(−n−k−1); d(u_n, J_n) ≤ 2^(−n); d(J_n, J_(n+1)) ≤ 2^(−n) + 2·2^(−n−1) = 2^(1−n); atoms: left side 1 + 1 = 2, right side abs(1/n − 1/m)^p < 1 | holds; Check holds | none |
| 2.1(a)–(h) | lines of K²; [0, 1]; pentagon | (a) 0 + 0 ≤ 1 + 0; (d) reduces to val(a⊓b) + val(b⊓c) ≤ val(b) + val(a⊓c); (f) 1 ≤ 2 and 2 = 2; (h) reduces to (V1) on a⊓b, a′⊓b′ and (V2); rel(0.7, 0.3) = 0.4, rel(0.3, 0.7) = 0; rel(c, a) = 0 with c ≰ a | holds | none |
| 2.2(c) triangle equality, (V1) only | a = ℓ₁, b = ℓ₂, c = 0 and c = ℓ₃ | algebra: sum = 2val(a⊔b) − val(a) − val(b) = rd(a, b); 1 + 1 = 2; 2 + 2 = 4 ≠ 2 with (ℓ₁⊔ℓ₃)⊓ℓ₂ = ℓ₂ ≰ ℓ₃ | holds | none |
| 2.2(d) defect | (K², ℓ₂, K², a′ = 0); (K², ℓ₂, ℓ₁, a′ = ℓ₁) | difference = 2(rel(a⊓c, a′) − rel(a⊓b, a′)); 0 → 2; 2 → 0 when a⊓b ≰ c | holds; hypothesis needed | none |
| 2.2(e), (f), (g), (h), (i) | constant family ℓ₂ against ℓ₁; dual of [0, 1] with k = 1 | (e) = 2.1(h) twice; (g) rd = 2 with equal val; dual: values 0.7, 0.3, relative rank 0.4 = rel(0.7, 0.3), rd 0.4 both | holds | none |
| 2.3(a)–(c) | three lines; chain 0 < 1 with val(0) = −1 | 2 < 3; 1 ≤ 0 + 1; −1 > −2 | holds; val(⊥) = 0 needed | none |
| 3.1 metric iff strictly increasing | chain 0<1<2<3 with 0, 1/2, 2, 3; decreasing val on 0 < 1; one point; 𝔽₂² | rd(1, 3) = 5/2; rd(0, 1) = −1; ℓ₁⊓(ℓ₂⊔ℓ₃) = ℓ₁ ≠ 0 | both directions hold | none |
| 3.2 modularity | pentagon; subgroups of ℤ | u⊔y = v⊔y = x⊔y, u⊓y = v⊓y = y⊓z, so val(u) = val(v); pentagon: (a⊔b)⊓c = c ≠ a | holds | none |
| 3.3(a)–(d) | pentagon; K²; constant val | classes {0}, {a, c}, {b}, {1} with values 0, 1, 1, 2; dist(q a, q b) = rd(a, b) = v̄(qa ⊔ qb) − v̄(qa ⊓ qb); constant: one point | holds | none |
| 4.1 equivalence | ℚ ∩ [0, 1]; chain 2ⁿℤ; duals; finite lattices | rd(2ⁿℤ, 2ᵐℤ) = (2^(−n) − 2^(−m))/4; limit of val is Σ over odd p of 2^(−p) > 0 = val(0); dual with −val has least value −val(⊤) | both directions hold | none |
| 4.2(a), (b) | ℚ ∩ [0, 1]; ℕ with val(n) = n; empty and non-directed sets; [0, t], t < 1/2 | rd(u_j, u_n) < η/2 for j ≥ n; filter of tails is ⊥ when two members have no common upper bound; distance 1/2 − t | holds | C01 (attribution) |
| 4.3(a), (b) | empty family; singletons in the measure algebra; three lines | ⊥ and 0 ≤ C; join ⊥ at C = 0; 2 < 3 | holds | none |
| 5.1, 5.2 | (1/3, 2/3] in [0, 1]; {ℓ₁, ℓ₂}; classes of measure ≥ 1/2 | meet 1/3 outside; meet 0 outside; minimal elements are the classes of measure exactly 1/2 | holds | none |
| 5.3(a)–(c) | ℚ ∩ [0, 1]; classes of [0, q]; S = {ℓ₁} | closure [0, 1]; s₀ = s₁ = ℓ₁, val − 1 = 0 at s₀ | holds | none |
| 6.1(a)–(d) | 𝔽₂² with all lines to ℓ₁; chains of ranks (3, 2), (2, 3); [0, 1] ⊂ [0, 2] | f(ℓ₂⊔ℓ₃) = ⊤ ≠ ℓ₁; no map since val′ takes only 0, 2 (or 0, 3); f(⊤) = 1 ≠ 2 | holds | none |
| 6.2 extension | reflection; [0, 1) into [0, 2]; S = {0, K²}; L a point | pair (y, x) in the closed set gives f(x) = f(y⊓x) ≤ f(y); val′(f⊤) = val(⊤) ≥ val′(⊤) with f(⊤) ≤ ⊤; two extensions when S is not dense | existence and uniqueness hold | none |
| 7.1(a)–(d) | finite L; Lebesgue example; U = ∅; U = ℚ | admissible = above the class of O ∩ [0, 1] for an open O ⊇ U (Lindelöf); val(P_e(U)) = outer measure of U ∩ [0, 1]; P_e(ℚ) = ⊥ not admissible; P_e(∅) = ⊥ | holds; (c) also follows from §1.3(d) of the base | none |
| 7.2 bound | c = 0; λ(U) = ∞; U = ∅; U = [2, 3]; non-monotone e; ℓ_k = 1; lattice with a gap | radii: c·ℓ_k/M < 2r < 2r′ < ℓ_k gives val ≤ c·ℓ_k < 2M·r; Σ 2r_x ≤ m; 0 ≤ 1; fractional-part family: P_e({x}) = ⊤ against 0; constant ⊤: 1 > 0 | holds; (M) and ℓ_k → 0 needed | none |

`Suggested.lean` (20 declarations: 8 definitions, 12 theorems; no `variable` or `include` line, so every binder is in the declaration's own signature). I compared each elaborated type the worker recorded with its README statement; I ran no Lean.

| declaration | section | instance context | compared with README | result |
|---|---|---|---|---|
| `IsRealValuedLattice`, `IsContinuousRankLattice`, `rankDist` | restated | `[Lattice L]`, `[BoundedOrder L]` | bodies identical, token for token, to `Suggested.lean` of ContinuousRankLatticesAndFiltrations at its open head | agree |
| `SatisfiesSortingInequality` | 1.1 | `[Lattice X] [PseudoMetricSpace X]`, p : ℝ | real power; 0^p = 0 for p > 0 | agrees |
| `SatisfiesSortingInequality.completeSpace` | 1.2 | `[MetricSpace X]`, 0 < p | empty X; controlled sequence | true as typed |
| `IsIsotoneValuation`, `IsPositiveValuation` | Conventions | `[Lattice L]` | (V1) with (V2), or with strict monotonicity | agree |
| `IsIsotoneValuation.exists_pseudoMetricSpace` | 2.2(b) | none | pentagon: rd(a, c) = 0 allowed | true |
| `IsIsotoneValuation.satisfiesSortingInequality` | 2.2(e) | `[PseudoMetricSpace L]`, hd | exponent (1 : ℝ) | true |
| `strictMono_iff_exists_metricSpace` | 3.1 | (V1) only | decreasing val on 0 < 1: no metric, not strictly increasing | true both ways |
| `IsPositiveValuation.isModularLattice` | 3.2 | none | pentagon excluded by strictness | true |
| `IsIsotoneValuation.exists_isPositiveValuation_separationQuotient` | 3.3(a)–(c) | `[PseudoMetricSpace L] [TopologicalLattice L]`, hd | lattice of the quotient is Tau Ceti's `SeparationQuotient.instLattice` (needs `TopologicalLattice`), metric is Mathlib's | true |
| `IsPositiveValuation.isRealValuedLattice_iff_completeSpace` | 4.1 | `[MetricSpace L]`, hd | ℚ ∩ [0, 1]: neither side | true |
| `IsPositiveValuation.exists_isLUB_tendsto_of_monotone` | 4.2(a) | `[MetricSpace L] [CompleteSpace L]`, directed nonempty ι | ℕ with val(n) = n excluded by `BddAbove` | true |
| `IsContinuousRankLattice.isRealValuedLattice_of_isClosed` | 5.3(a), (b) | `[CompleteLattice L] [MetricSpace L]`, hd, S nonempty closed | S = {ℓ₁}: sInf = sSup = ℓ₁, function 0 | true; states 5.3(b) as README says |
| `IsValPreserving` | 6.1 | bounded lattices | three fields as in 6.1 | agrees |
| `existsUnique_isValPreserving_extension` | 6.2 | `[MetricSpace L]`, hd on L only | L a point forces L′ a point | true |
| `intervalOuterPart` | 7.1 | `[CompleteLattice L]` | `∀ᶠ δ in 𝓝[>] 0` is "for all small δ > 0" | agrees |
| `IsContinuousRankLattice.intervalOuterPart_union` | 7.1(d) | `[CompleteLattice L]` | no metric needed | true |
| `IsContinuousRankLattice.val_intervalOuterPart_le` | 7.2 | `[CompleteLattice L]` | c = 0 with volume ∞ gives 0 in `ℝ≥0∞`; U = ∅ | true |

Headline theorems of the README (its four summary bullets and Layer 1): 1.2, 2.2(b), 2.2(e), 3.1, 3.2, 3.3, 4.1, 4.2(a), 5.3, 6.2, 7.1(d), 7.2. All twelve are stated; none is forced through a stand-in. One-tactic probe: none of the twelve follows from one library lemma or by unfolding (the shortest, 3.2, needs four applications of (V1)); no padding found.

Supplier citations (every section is new, so every citation is listed).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ContinuousRankLatticesAndFiltrations §1.1 | yes, at its open head | yes: (i)–(iv), continuous rank lattices, rd, rel | |
| Conventions | ContinuousRankLatticesAndFiltrations §1.3(d) | yes | yes: the complete-lattice structure with the given order | |
| Conventions, Checks | ContinuousRankLatticesAndFiltrations §1.4(b) | yes | yes: measure algebra, real-valued for every measure, continuous rank for a finite one | Checks only |
| 2.1, 2.2, 2.3, 3.1, 3.2 | ContinuousRankLatticesAndFiltrations §§1.1, 1.2 | yes | yes: the special cases named (rel facts, metric, Lipschitz, joint inequality, modularity, 0 ≤ val ≤ val(⊤)) | comparison remarks, not needs |
| 3.2, 4.1 Checks | ContinuousRankLatticesAndFiltrations §1.1, Checks | yes | yes: the valuation on subgroups of ℤ, (iii) holds and (iv) fails | |
| 4.1 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes: §1.3(c), completeness of rd for a real-valued lattice | |
| 4.2 | ContinuousRankLatticesAndFiltrations §1.3(b) | yes | yes, and for more than the README says | C01 |
| 4.3 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes: §1.3(b), val of a directed join is the supremum | |
| 5.3 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes: §1.3(e) is the interval case | |
| 6.1, 6.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | |
| 7.1 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes: §1.3(d) | |
| Scope | ContinuousRankLatticesAndFiltrations §3.4 | yes | yes: the maps with val′∘f = val and f(⊤) = ⊤ as its first case, with f(⊥) = ⊥ noted | not a need |
| Scope | ContinuousRankLatticesAndFiltrationsPartII §§8.2, 10.2 | yes, at its open head | yes: §8.2 opens with f(⊥) = ⊥ and has the rel bound; the route of §10.2(b) takes a greatest element of a closed sublattice | later in the merge order; named as a related statement only, no need |
| Scope | VonNeumannAlgebras V5.LatticeFinite | yes, on main | yes: modularity of the projection lattice of a finite algebra from the centre-valued trace | not a need |

Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`. Needs of the sections: `sections: 0 finding(s) against 9cc001b0749e`. No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

## Verified sound

- Declarations read: 20 of 20. Targets read: 18 sections, with every lettered part and every route recomputed.
- Checks tested: 56 Check bullets, each recomputed; none false, none vacuous (each names an instance where the wrong variant fails).
- Library names: the 37 Mathlib declarations the contracts give with a file, `IsClosed.sInf_mem`, and the 7 Tau Ceti declarations were opened at the pins; all exist with the hypotheses the routes use; the 13 basic notions of the last Mathlib bullet (`PseudoMetricSpace`, `Dense`, …) were not opened one by one (`zorn_ge_nonempty₀` and `Maximal` are generated as duals in `Order/Zorn.lean` and `Order/Defs/Unbundled.lean`; `Besicovitch.exists_closedBall_covering_tsum_measure_le` asks for no measurability of the set; `isLUB_of_tendsto_atTop` takes a directed nonempty preorder). No pinned declaration states any of the twelve theorems.
- Source locators verified: 27 of 27 (21 into LSABC26, 6 into Loc10). LSABC26: Basic.lean lines 74–113, 156–180, 196–264, 275–359, 368–415, 445–470, 497–506; Closure.lean lines 37–93; OuterMeasure.lean lines 32–79; RealFiltration/Basic.lean lines 24–25; RealFiltration/Metric.lean lines 23–41. Loc10: Definition 3 (lines 129–136), Lemma 4 and the text after it (lines 137–151). Each supports the claim made of it, including "for nonzero natural exponents", "for a set containing ⊥ and ⊤", "for g monotone on all of L" and "points taken in U ∩ [0, 1]".
- Sibling citations checked: 15 rows above, all resolved at the cited roadmap's current text.
- Ownership: searched the roadmaps on main and the open pull requests for the sorting inequality, isotone and positive valuations, metric lattices in this sense, val-preserving maps, dense and closed sublattices, and outer parts. No second owner; the only neighbours are the two roadmaps the Scope section already names. No declaration shares a fully qualified name with another roadmap's file.
- Policy: the pull request changes only this folder; no supplier addition, no gap wording, no `lemma`, no `set_option`, no pull-request number, no process narrative, no machine path; every section has a locator and a needs line.

## Not verifiable

- That `Suggested.lean` elaborates: I ran no Lean (read-only pass) and relied on the elaborated signatures the worker recorded for the 20 declarations.
- Birkhoff, *Lattice Theory*, Chapter X, which Loc10 and LSABC26 name as the classical source: no legal copy; the README does not cite it and no route rests on it.

## Source issues

- none

Source independence: 13 passages compared with 2 sources (the sorting sentence of 1.1, 2.2(d), the metric-lattice convention, 4.2(a), 4.3(a), 5.1, 5.2, the definition of 6.1, the statement and remark of 6.2, the definition of 7.1, the statement of 7.2, the valuation terms of the Conventions, the equivalence of 3.1), none copied; the longest shared run is 9 words (C02); largest share LSABC26, 21 of 27 locators; contents compared with the section headings of LSABC26's Basic.lean, Closure.lean and OuterMeasure.lean: independent (2.2 precedes 3.1 and 2.3 is moved forward, 3.3 and 4.1 are not in the source, 4.3 comes from another file, Layer 6 joins parts of two files; the needs lines 2.2 → 1.1 and 3.1 → 2.2 force the order of Layers 1–3).

Research link: Layers 1–3 are the classical theory of valuations and metric lattices that Loc10 (Lochmann, 2010, Definition 3, Lemma 4) attributes to Birkhoff's Lattice Theory; Layers 5–7 are lattice lemmas that LSABC26 (Sernau et al., 2026) uses for subbundles and interval families. Rests on Loc10 and on the module docstrings of LSABC26, which I read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: lattice theory. Isotone and positive valuations and their metric are classical (Birkhoff, Lattice Theory, AMS, 1967, named by Loc10 and LSABC26, not read; Loc10 is an arXiv preprint, no journal verified). The sorting inequality, closed sets, dense extension and outer parts are carried only by LSABC26, an unrefereed GitHub Lean repository. Maintainers' decision 1 names another repository, which LSABC26 says it rewrites; among the texts held here these notions occur only in LSABC26's files.

## For the human reviewers

- Scope: the headline targets of Layers 1 and 5–7 have LSABC26 (GitHub repository lsernau/abc-lean, unrefereed) as their only source; decision 1 names the Alpöge release, not this rewriting. No cited author or owner matches the pull request's author.
- Licence: `intervalOuterPart` and `SatisfiesSortingInequality` have the binder names and body of `outerPart` (OuterMeasure.lean) and `IsSortingLattice.sort` (Basic.lean) of LSABC26, under other names; its README states Apache 2.0, copyright Anthropic PBC, "except where noted".

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8fa9c9215acb1f8c7bbd788c9752bb3c76e6b2be", "job": "RT-ContinuousRankLatticesAndFiltrationsPartIII~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
