<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39868#issuecomment-7877621405 -->
Red team round 2 pass a (claude) of 2074470

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: lattice theory. Isotone and positive valuations and their metric are classical (Birkhoff, Lattice Theory, AMS, 1967, named by Loc10 and LSABC26, not read; Loc10 is an arXiv preprint, no journal in its text). The sorting inequality, closed sets, dense extension and outer parts are carried only by LSABC26, an unrefereed GitHub Lean repository. Maintainers' decision 1 names another repository, which LSABC26 says it rewrites; the files of that release held here contain none of these declarations.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 16 passages compared with 2 sources (the sorting sentence of 1.1, the statement of 1.2, the remark of 2.2(d), 2.2(h), the valuation terms and the metric-lattice convention, the equivalence of 3.1, 4.3(a), 5.1, 5.2, the definition of 6.1, the statement and remark of 6.2, the definition of 7.1 and its Lean docstring, the statement of 7.2, the downstream paragraph), none copied, longest shared run 4 words; largest share LSABC26, 21 of 27 locators; contents compared with the section headings of LSABC26's Basic.lean, Closure.lean and OuterMeasure.lean: independent (Layer 2 gathers lemmas of three sections of the source under weaker hypotheses, 3.3 and 4.1 are not in the source, 4.3 comes from another file, Layer 6 joins parts of two files; the needs of 2.2 on 1.1, 3.1 on 2.2, 4.1 on 3.1, 5.3 on 4.1 and 4.2, 6.1 on 5.3 and 7.1 on 5.1 force the order).

**Research link:** Layers 1–3 are the classical theory of valuations and metric lattices that Loc10 (Lochmann, 2010, Definition 3, Lemma 4) attributes to Birkhoff's Lattice Theory; Layers 5–7 are lattice lemmas that LSABC26 (Sernau et al., 2026) uses for subbundles and interval families. Rests on Loc10 and the module docstrings of LSABC26, both read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the sorting inequality, closed sets, dense extension and outer parts rest only on an unrefereed Lean repository that the maintainers' decision does not name. No finding (P1, P2). All eleven remarks of round 1 are repaired at this head and no repair introduced an error. The full pass was run again: every statement, route and Check of `packages/ContinuousRankLatticesAndFiltrationsPartIII/README.md` was recomputed, every declaration of `packages/ContinuousRankLatticesAndFiltrationsPartIII/Suggested.lean` was compared with its README statement and its elaborated type, and every library name, supplier section and source locator was opened. Accepted; two small corrections and two format notes, none blocking. The package makes no supplier addition and states no gap.

## Round 1 remarks, verified at this head

| round 1 remark | status | witness at this head |
|---|---|---|
| pass a, C01: the attribution after 4.2(b) named continuous rank lattices only | repaired | README line 336: "By 4.1 the lattices of this section are the real-valued lattices, and the existence of the least upper bound in (a), and of the greatest lower bound in its dual form, is ContinuousRankLatticesAndFiltrations §1.3, part (b); (a) adds the convergence of the net." §1.3(b) of the supplier opens "In a real-valued lattice" and covers directed and codirected sets. |
| pass a, C02 and pass b, N03: two remarks close to the source's docstrings | repaired | 2.2(d), line 150: "under the hypothesis a ⊓ b ≤ c, replacing a by a smaller element can only enlarge the excess rd(a, c) + rd(c, b) − rd(a, b)". 1.1, line 47: "the ℓ^p distance between two pairs of reals is not increased when each pair is replaced by its minimum and its maximum". Against LSABC26 Basic.lean (LSABC26 lines 71–72 and 323–325 of that file's extraction) the longest shared run is now 3 words. Both sentences recomputed: (K², ℓ₂, K², a′ = 0) gives excess 0 → 2; (0, 2, 1, 1) on ℝ gives 2^p + 0 before and 2 after. |
| pass a, C03 and pass b, C03: "Layers 5–7 take the complete-lattice structure" | repaired | Line 38: "Layers 5 and 7 take a continuous rank lattice with its complete-lattice structure … Layer 6 takes continuous rank lattices with their bounded-lattice structure only." The Lean docstring has the same sentence; `IsValPreserving` and `existsUnique_isValPreserving_extension` take `[Lattice L] [BoundedOrder L]`. Scope, line 600, now reads "used in 4.3, 5.3 and 7.1". |
| pass a, N01: Checks that use later sections | repaired (applied differently, soundly) | Labels at lines 61, 315 and 408 name the later sections each Check uses and say the statement and route do not. Putting 2.1 and 2.2 on the needs line of 1.1 would indeed close a cycle with 2.2 → 1.1. |
| pass a, N02: three library pointers | repaired | Line 627 puts `SeparationQuotient` in `Topology/Defs/Filter.lean`; line 628 names `Besicovitch.instHasBesicovitchCovering`; lines 341, 344 and 619 name `cauchySeq_tendsto_of_complete`. All three opened at the pin: they exist in those files, the last with `[Preorder β]` only. |
| pass b, C01: the constant in the Lean statement of 5.3(b) changed nothing | repaired | The conclusion is now `∃ _ : BoundedOrder S, IsContinuousRankLattice (fun x : S => val x - val (sInf (S : Set L)))`, and the declaration is `IsContinuousRankLattice.isContinuousRankLattice_of_isClosed` in both files. Tested on S = {ℓ₁} in the subspaces of K²: value at the least element 1 − 1 = 0, and 1 ≠ 0 without the constant, so the constant is now load-bearing. Any `BoundedOrder` on S has ⊥ = sInf S once sInf S ∈ S, so the existential is not weaker than naming the order. |
| pass b, C02: Loc10, Lemma 4 assumes an isotone valuation | repaired | Line 249: "states it for isotone valuations on distributive lattices and attributes it to Birkhoff". Loc10, Lemma 4 (Loc10 line 141) has exactly this hypothesis; the attribution is in the sentence before the lemma (Loc10 lines 137–139). |
| pass b, N01: "sorting lattice" undefined | repaired | Line 31 ends "Such a lattice is a sorting lattice of exponent p." |
| pass b, N02: statements marked as the roadmap's own | repaired (applied differently, soundly) | Lines 291 and 327: "The formulation … is this roadmap's; no source cited here states it." True of both cited sources: neither LSABC26's three files nor Loc10 states the separation quotient of 3.3 or the equivalence of 4.1. |

No repair introduced a new error: the renamed declaration is cited under its new name at README line 422 and in the module docstring, no other roadmap or package cites the old name, and the changed sentences were recomputed in the table below.

## Findings

None.

## Small corrections

## C01 — The downstream paragraph lists 4.2 among the sections a roadmap on the lattice of filtrations would use, but 4.2 does not apply to that lattice

A reader of the "Downstream consumers" paragraph (line 582) takes 4.2 to apply to the square-integrable filtrations ranked by their mean. It does not: 4.2 assumes that the rank distance is complete, and for that lattice the rank distance of the mean is the L¹ distance, which is not complete on square-integrable filtrations. Witness: over the measure algebra of Lebesgue measure on [0, 1] filtrations are the square-integrable random variables, the mean of max(X, Y) minus the mean of min(X, Y) is E|X − Y|, and for X ≥ 0 integrable but not square-integrable the truncations min(X, n) increase with bounded mean and have no upper bound among square-integrable variables, so the conclusion of 4.2(a) fails. What the source development uses at that place is the convergence class of the underlying lattice L, levelwise (LSABC26, RealFiltration/Metric.lean, exists_tendsto_of_monotone_or_antitone, which calls the monotone convergence of the steps in L), and completeness of the L² distance through 1.2. Smallest change: "… would use 1.1 and 1.2 with p = 2 and Layers 2 and 3 for the filtrations, and 4.2 for the underlying lattice L, levelwise."

## C02 — The remark after 5.1 says the statement "becomes" Mathlib's `IsClosed.sInf_mem`, which is the case s = C only

At the pin `IsClosed.sInf_mem` (Mathlib `Topology/Order/Monotone.lean`) says that a nonempty closed set of a complete linear order contains its own infimum. 5.1 is about every nonempty codirected subset s of the closed set C; in a linear order that case follows by applying the Mathlib statement to the closure of s. A reader who searches Mathlib for 5.1 in a linear order finds the narrower statement. Write "the case s = C is Mathlib's `IsClosed.sInf_mem`".

## Format notes

## N01 — In the Scope list "Stated by ContinuousRankLatticesAndFiltrations and used here" (lines 598–601) the four bullets open with a bare §1.1, §1.2, §1.3, §1.4

This roadmap has sections 1.1 and 1.2 of its own, and the first two bullets go on with "Above, 2.1(b) …", so the bare sign reads for a moment as this roadmap's section. Writing the supplier's name once in each bullet, as the needs lines do, removes the doubt.

## N02 — The title of Layer 4, "Complete metric lattices", is the name the locator paragraph of 4.1 gives to the source's narrower class

Line 327 says LSABC26 calls a metric lattice with ⊥, ⊤, val(⊥) = 0 and complete metric a complete metric lattice; 4.2 assumes neither ⊥ nor ⊤. "Metric lattices with complete metric", the phrase the Conventions fix, would match.

## The adversarial pass

README targets: 18 sections, 56 Check bullets. Values on each side are given for every instance.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 definition and remark on ℝ | (0, 2, 1, 1); p = 0 in Lean's real power | left 1^p + 1^p = 2, right 2^p + 0: fails for p < 1, equal at p = 1; at p = 0 both sides 1 + 1 = 2 (0^0 = 1) | as the text says | none |
| 1.1(a)–(c) | x′ = x; skewed Boolean lattice at p = 0; pentagon | d(x⊓y, x⊓y′)^p ≤ d(y, y′)^p as 0^p = 0 for p > 0; the skewed distances satisfy the triangle inequality (1 ≤ 1 + ε, ε ≤ 2) and d(⊥, a) = 1 > 0 + ε; rd(a, c) = 0 with c ≰ a | holds; p > 0 and a metric needed | none |
| 1.1 Check on subsets of {1, 2} | (∅, {1}, ∅, {2}); (∅, {1, 2}, {1}, {1}) | 0 + 2^p against 2; 1 + 1 against 2^p + 0 | fails for p > 1 and for 0 < p < 1, equality at 1 | none |
| 1.2 | controlled sequence with B_N = 2^(−N−1); lattice of atoms | d(j(n,k), j(n,k+1)) ≤ d(u_(n+k), u_(n+k+1)) < 2^(−n−k−1) = C/2/2^k with C = 2^(−n); d(u_n, J_n) ≤ 2^(−n); d(J_n, J_(n+1)) ≤ 2^(−n) + 2^(−n−1) + 2^(−n−1) = 2^(1−n); atoms: left 1 + 1 = 2, right abs(1/n − 1/m)^p < 1, and the distances form a metric (1 ≤ abs(1/n − 1/m) + 1) | holds; Check holds | none |
| 2.1(a)–(h) | three lines of K²; [0, 1]; pentagon with 0, 1, 1, 1, 2 | (a) 0 + 0 ≤ 1 + 0; (d) reduces to val(a⊓b) + val(b⊓c) ≤ val(b) + val(a⊓c); (f) 1 ≤ 2 and 2 = 2, empty meet rel(a, ⊤) = 0; (g) rel(b⊔c, c) = rel(b, c); (h) reduces to val(a⊓b) + val(a′⊓b′) ≤ val(a⊓a′⊓b⊓b′) + val((a⊔a′)⊓(b⊔b′)); rel(0.7, 0.3) = 0.4, rel(0.3, 0.7) = 0; rel(c, a) = 1 − 1 = 0 | holds | none |
| 2.2(a)–(c) | a = ℓ₁, b = ℓ₂, c = 0 and c = ℓ₃ | (a⊔c)⊓b = c⊓b and a⊔c⊔b = a⊔b under the hypothesis, sum = 2val(a⊔b) − val(a) − val(b); 1 + 1 = 2; 2 + 2 = 4 ≠ 2 with ℓ₂ ≰ ℓ₃ | holds, with (V1) only for (c) | none |
| 2.2(d) | (K², ℓ₂, K², 0); (K², ℓ₂, ℓ₁, ℓ₁) | difference of excesses 2(rel(a⊓c, a′) − rel(a⊓b, a′)); 0 → 2; 2 → 0 when a⊓b = ℓ₂ ≰ ℓ₁ | holds; hypothesis needed | none |
| 2.2(e)–(i) | constant family ℓ₂ against ℓ₁; dual of [0, 1] with k = 1; sets of finite measure | (e) is 2.1(h) twice; (g) rd = 2 with equal val; dual values 0.7 at 0.3, relative rank 0.7 − 0.3 = 0.4 = rel(0.7, 0.3); μ(s ∪ t) − μ(s ∩ t) = μ(s △ t) | holds | none |
| 2.3(a)–(c) | three lines; a = c = ℓ₁, b = ℓ₂; chain 0 < 1 with val(0) = −1 | 2 < 3; 1 ≤ 0 + 1; −1 > −2 | holds; val(⊥) = 0 needed | none |
| 3.1 | chain 0 < 1 < 2 < 3 with 0, 1/2, 2, 3; decreasing val on 0 < 1; 𝔽₂²; empty and one-point lattice | rd(1, 3) = 5/2; rd(0, 1) = −1; ℓ₁ ⊓ (ℓ₂ ⊔ ℓ₃) = ℓ₁ ≠ 0; both sides of the equivalence true on the empty and the one-point lattice | both directions hold | none |
| 3.2 | pentagon; subgroups of ℤ | u⊔y = v⊔y = x⊔y and u⊓y = v⊓y = y⊓z, so val(u) = val(v); pentagon: val(a) = val(1) + val(0) − val(b) = val(c), (a⊔b)⊓c = c ≠ a; val(nℤ) modular through min and max of v_p | holds | none |
| 3.3(a)–(d) | pentagon; K²; constant val; sets of finite measure | classes {0}, {a, c}, {b}, {1} with 0, 1, 1, 2; q(a) ≤ q(b) iff rd(a⊓b, a) = rel(a, b) = 0; lines have equal val but ℓ₁⊓ℓ₁ = ℓ₁, ℓ₁⊓ℓ₂ = 0; rel(s, t) = μ(s ∖ t) | holds | none |
| 4.1 | ℚ ∩ [0, 1]; chain 2ⁿℤ; duals; 𝔽₂³ | forward direction also follows from 1.2 at p = 1 (an increasing Cauchy sequence has bounded val, and rd(u_n, b) = val(b) − val(u_n) → 0); rd(2ⁿℤ, 2ᵐℤ) = (2^(−n) − 2^(−m))/4; limit of val is Σ over odd p of 2^(−p) > 0 = val(0); dual with −val has least value −val(⊤) | both directions hold | none |
| 4.2(a), (b) | ℚ ∩ [0, 1]; ℕ with val(n) = n; a set with two members without common upper bound; classes of [0, t], t < 1/2 | rd(u_i, u_j) ≤ rd(u_i, u_n) + rd(u_n, u_j) < η for i, j ≥ n; Ici a ∩ Ici b = ∅ makes the filter of tails ⊥; distance 1/2 − t | holds | none |
| 4.3(a), (b) | empty family; singletons of [0, 1]; three lines | join ⊥ with 0 ≤ C; join ⊥ at C = 0 while the union is [0, 1]; 2 < 3 | holds | none |
| 5.1, 5.2 | (1/3, 2/3]; {ℓ₁, ℓ₂}; classes of measure ≥ 1/2 | meet 1/3 outside; meet 0 outside; minimal elements have measure exactly 1/2, the only maximal one is ⊤ | holds | C02 (pointer) |
| 5.3(a)–(c) | ℚ ∩ [0, 1]; classes of [0, q]; S = {ℓ₁}; S = ∅; S = (1/3, 2/3] | closure [0, 1]; closure the classes of [0, t]; val − 1 = 0 at s₀; sInf ∅ = ⊤ ∉ ∅; 1/3 ∉ S | holds; nonempty and closed needed | none |
| 6.1(a)–(d) | 𝔽₂² with all lines to ℓ₁; dimension map to 0 < 1 < 2; chains of ranks (3, 2), (2, 3); [0, 1] ⊂ [0, 2] | f(ℓ₂⊔ℓ₃) = ⊤ ≠ ℓ₁ and f(ℓ₂⊓ℓ₃) = 0 ≠ ℓ₁; val′ takes only 0, 2 (or 0, 3); f(⊤) = 1 ≠ 2 | holds | none |
| 6.2 | reflection on finite unions of intervals; [0, 1) into [0, 2]; S = {0, K²} | pair (y, x) in the closed set gives f(x) = f(y⊓x) ≤ f(y) for x ≤ y; val′(f⊤) = val(⊤) ≥ val′(⊤) with f(⊤) ≤ ⊤; extension sends 1 to 1 ≠ 2; identity and "all lines to ℓ₁" both extend | existence and uniqueness hold; both hypotheses needed | none |
| 7.1(a)–(d) | finite L; Lebesgue example; U = ∅; U = ℚ; singletons | admissible elements are those above the class of O ∩ [0, 1] for an open O ⊇ U (Lindelöf), and the infimum of λ(O ∩ [0, 1]) is the outer measure of U ∩ [0, 1] (replace O by O ∪ (ℝ ∖ [0, 1])); P_e(ℚ) = ⊥ not admissible; P_e({x}) = ⊥ but P_e([0, 1]) = ⊤ | holds | none |
| 7.2 | c = 0; λ(U) = ∞; U = ∅; U = [2, 3]; fractional-part family; ℓ_k = 1; lattice with a gap | radii: c·ℓ_k/M < 2r < 2r′ < ℓ_k gives val ≤ c·ℓ_k < 2M·r; (M) used with x − r′ ≤ y − δ < y + δ ≤ x + r′ for δ < r′ − r; Σ 2r_x ≤ λ(U) + ε ≤ m; [2, 3]: 0 ≤ 1; fractional parts: for y ∈ (0, 1) take 1/t = n + y − η with η < t, so P_e({x}) = ⊤ against 0; constant ⊤: 1 > 0 | holds; (M) and ℓ_k → 0 needed | none |
| Downstream consumers | truncations of an integrable, not square-integrable X ≥ 0 | mean bounded, no square-integrable upper bound | 4.2 does not apply to the filtration lattice | C01 |

`Suggested.lean`: 20 declarations (8 definitions and structures, 12 theorems). The file has no `variable` or `include` line, so every binder is in the declaration's own signature; I compared each elaborated type as recorded for this head with the README statement and ran no Lean.

| declaration | section | instance context | value or instance on each side | result |
|---|---|---|---|---|
| `IsRealValuedLattice`, `IsContinuousRankLattice`, `rankDist` | restated | `[Lattice L]`, `[BoundedOrder L]` | bodies identical, line for line, to those of `TauCetiRoadmap/ContinuousRankLatticesAndFiltrations/Suggested.lean` at its open head; namespaces differ | agree |
| `SatisfiesSortingInequality` | 1.1 | `[Lattice X] [PseudoMetricSpace X]`, p : ℝ | real power of a nonnegative distance | agrees |
| `SatisfiesSortingInequality.completeSpace` | 1.2 | `[MetricSpace X]`, 0 < p | atoms lattice excluded by the inequality; p = 0 excluded by `hp` | true as typed |
| `IsIsotoneValuation`, `IsPositiveValuation` | Conventions | `[Lattice L]` | (V1) with `Monotone`, or with `StrictMono` | agree |
| `IsIsotoneValuation.exists_pseudoMetricSpace` | 2.2(b) | none | pentagon: rd(a, c) = 0 allowed by a pseudometric | true |
| `IsIsotoneValuation.satisfiesSortingInequality` | 2.2(e) | `[PseudoMetricSpace L]`, hd | exponent (1 : ℝ), x^1 = x | true |
| `strictMono_iff_exists_metricSpace` | 3.1 | (V1) only | decreasing val on 0 < 1: no metric (rd = −1), not strictly increasing | true both ways |
| `IsPositiveValuation.isModularLattice` | 3.2 | none | pentagon carries no positive valuation | true |
| `IsIsotoneValuation.exists_isPositiveValuation_separationQuotient` | 3.3(a)–(c) | `[PseudoMetricSpace L] [TopologicalLattice L]`, hd | lattice of the quotient is `SeparationQuotient.instLattice` (asks for `TopologicalLattice`), metric is Mathlib's; 3.3(b) follows from the stated properties | true |
| `IsPositiveValuation.isRealValuedLattice_iff_completeSpace` | 4.1 | `[MetricSpace L]`, hd | ℚ ∩ [0, 1]: neither side; [0, 1]: both | true |
| `IsPositiveValuation.exists_isLUB_tendsto_of_monotone` | 4.2(a) | `[MetricSpace L] [CompleteSpace L]`, directed nonempty ι | ℕ with val(n) = n excluded by `BddAbove` | true |
| `IsContinuousRankLattice.isContinuousRankLattice_of_isClosed` | 5.3(a), (b) | `[CompleteLattice L] [MetricSpace L]`, hd, S closed nonempty | S = {ℓ₁}: sInf = sSup = ℓ₁, function 0 at ⊥; S = L: val − 0 | true; the constant is tested |
| `IsValPreserving` | 6.1 | bounded lattices | the three conditions of 6.1 | agrees |
| `existsUnique_isValPreserving_extension` | 6.2 | `[MetricSpace L]`, hd on L only | [0, 1) into [0, 2] excluded by `htop` (2 ≤ 1 false); density gives S nonempty | true |
| `intervalOuterPart` | 7.1 | `[CompleteLattice L]` | `∀ᶠ δ in 𝓝[>] 0` is "for all small δ > 0" | agrees |
| `IsContinuousRankLattice.intervalOuterPart_union` | 7.1(d) | `[CompleteLattice L]` | any e; no metric binder needed | true |
| `IsContinuousRankLattice.val_intervalOuterPart_le` | 7.2 | `[CompleteLattice L]` | c = 0 with volume ∞ gives 0 in `ℝ≥0∞` and P = ⊥; `hmono` and `hshort` carry u < v as (M) and (S) do | true |

Headline theorems of the README (its four summary bullets and the completeness criterion of Layer 1): 1.2, 2.2(b), 2.2(e), 3.1, 3.2, 3.3, 4.1, 4.2(a), 5.3, 6.2, 7.1(d), 7.2. All twelve are stated, none through a stand-in, and the module docstring says that none is unstatable. One-tactic probe: none of the twelve follows from one library lemma or by unfolding (3.2, the shortest, needs four lattice identities and (V1) twice); the eight definitions are each used by a stated theorem. No padding.

Supplier citations (every section is new, so every citation is listed; all opened again at this round).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ContinuousRankLatticesAndFiltrations §1.1 | yes, at its open head | yes: conditions (i)–(iv), continuous rank lattices, rd, rel | |
| Conventions | ContinuousRankLatticesAndFiltrations §1.3(d) | yes | yes: the complete-lattice structure with the given order, ⊔, ⊓, ⊥, ⊤ | |
| Conventions, Checks of 3.3, 4.2, 4.3, 5.x, 6.2, 7.x | ContinuousRankLatticesAndFiltrations §1.4(b) | yes | yes: the separation quotient of the sets of finite measure, real-valued for every measure, continuous rank for a finite one | Checks only |
| 2.1, 2.2, 2.3, 3.1, 3.2 (remarks) | ContinuousRankLatticesAndFiltrations §§1.1 and 1.2 | yes | yes: the facts on rel, the metric, the Lipschitz bound, the joint inequality, modularity, 0 ≤ val ≤ val(⊤) in the route of the theorem of §1.1 | comparisons, not needs |
| 3.2, 4.1 (Checks) | ContinuousRankLatticesAndFiltrations §1.1, Checks | yes | yes: the valuation on the subgroups of ℤ, for which (i)–(iii) hold and (iv) fails | |
| 4.1 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes: §1.3(c), completeness of rd for a real-valued lattice, no ⊥ or ⊤ assumed | |
| 4.2 (remark) | ContinuousRankLatticesAndFiltrations §1.3(b) | yes | yes: for every real-valued lattice, directed and codirected | a comparison, not a need |
| 4.3 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes: §1.3(b), val of a directed join is the supremum; §1.3(d) | |
| 5.3 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes: §1.3(d); §1.3(e) is the interval case of the remark | |
| 6.1, 6.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes: definitions | |
| 7.1 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes: §1.3(d) | |
| Scope | ContinuousRankLatticesAndFiltrations §3.4 | yes | yes: its first case is the monotone maps with val′∘f = val and f(⊤) = ⊤, with f(⊥) = ⊥ noted | not a need |
| Scope | ContinuousRankLatticesAndFiltrationsPartII §§8.2 and 10.2 | yes, at its open head | yes: §8.2 opens with f(⊥) = ⊥ and has the bound for rel; §10.2 is about a sublattice with a closed degree | related statements only, never on a needs line |
| Scope | VonNeumannAlgebras V5.LatticeFinite | yes, on main | yes: finiteness and modularity of the projection lattice | not a need |

Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`. No UPWARD or CYCLE line.

Needs of the sections: `sections: 0 finding(s) against 8a4bf0efa673 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Verified sound

- Declarations read: 20 of 20. Targets read: 18 sections with every lettered part and every route recomputed. Checks tested: 56 of 56, none false, none vacuous.
- Library names opened at the pins: 39 Mathlib declarations that the supplier contracts give with a file, and `IsClosed.sInf_mem`; 7 Tau Ceti declarations (`SeparationQuotient.instLattice`, `mk_sup`, `mk_inf`, `monotone_mk`, `TauCeti.FiniteMeasuredSets`, its `dist_def`, `TauCeti.IsSubmodular`). All exist in the files named, with the hypotheses the routes use: `isLUB_of_tendsto_atTop` takes a nonempty directed preorder and an order-closed topology; `Besicovitch.exists_closedBall_covering_tsum_measure_le` asks for no measurability of the set and gives centres in the set; `Metric.complete_of_convergent_controlled_sequences` takes any positive sequence of bounds. No pinned declaration states any of the twelve theorems (no modularity from a strictly monotone modular real function, no sorting inequality, no outer part).
- Source locators verified: 27 of 27 (21 into LSABC26 by file and declaration, 6 into Loc10). Every declaration named in the locator paragraphs exists in the file named, in the namespace given, and under the hypotheses the README reports ("for nonzero natural exponents", "stated there for metric lattices", "for a set containing ⊥ and ⊤", "for g monotone on all of L", "points taken in U ∩ [0, 1]", c = val(⊤) and ℓ_k = 2^(−k)). Loc10, Definition 3 and Lemma 4 and the sentences around them support the terminology and the attribution.
- Sibling citations checked: 14 rows above.
- Ownership: searched the roadmaps on main, the open pull requests and the board's packages by object (sorting inequality, isotone and positive valuations of lattices, val-preserving maps, outer parts, closed and dense sublattices). No second owner. No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap.
- Policy: the pull request changes only this folder; no supplier addition, no gap, no `lemma`, no `set_option`, no sorry'd data, no pull-request number, no process narrative, no machine path. Every section has a needs line and a locator.

## Not verifiable

- That `Suggested.lean` elaborates: this pass runs no Lean; the elaborated types recorded for the 20 declarations at this head were read instead.
- Birkhoff, *Lattice Theory*, Chapter X, named by Loc10 and by LSABC26 as the classical source of Layers 1–3: no legal copy; the README does not cite it and no route rests on it.
- Whether the release of Alpöge et al. that LSABC26 says it rewrites contains the notions of Layers 1 and 5–7: the files of that release held here are a part of it, and none of them has these declarations.

## Source issues

- none

Source independence: 16 passages compared with 2 sources (the sorting sentence of 1.1, the statement of 1.2, the remark of 2.2(d), 2.2(h), the valuation terms and the metric-lattice convention, the equivalence of 3.1, 4.3(a), 5.1, 5.2, the definition of 6.1, the statement and remark of 6.2, the definition of 7.1 and its Lean docstring, the statement of 7.2, the downstream paragraph), none copied, longest shared run 4 words; largest share LSABC26, 21 of 27 locators; contents compared with the section headings of LSABC26's Basic.lean, Closure.lean and OuterMeasure.lean: independent (Layer 2 gathers lemmas of three sections of the source under weaker hypotheses, 3.3 and 4.1 are not in the source, 4.3 comes from another file, Layer 6 joins parts of two files; the needs of 2.2 on 1.1, 3.1 on 2.2, 4.1 on 3.1, 5.3 on 4.1 and 4.2, 6.1 on 5.3 and 7.1 on 5.1 force the order).

Research link: Layers 1–3 are the classical theory of valuations and metric lattices that Loc10 (Lochmann, 2010, Definition 3, Lemma 4) attributes to Birkhoff's Lattice Theory; Layers 5–7 are lattice lemmas that LSABC26 (Sernau et al., 2026) uses for subbundles and interval families. Rests on Loc10 and the module docstrings of LSABC26, both read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: lattice theory. Isotone and positive valuations and their metric are classical (Birkhoff, Lattice Theory, AMS, 1967, named by Loc10 and LSABC26, not read; Loc10 is an arXiv preprint, no journal in its text). The sorting inequality, closed sets, dense extension and outer parts are carried only by LSABC26, an unrefereed GitHub Lean repository. Maintainers' decision 1 names another repository, which LSABC26 says it rewrites; the files of that release held here contain none of these declarations.

## For the human reviewers

- Scope: Layers 1 and 5–7 cite only LSABC26 (GitHub lsernau/abc-lean at 6b1a33c, machine-written, unrefereed); decision 1 names the release it says it rewrites, not this repository. No cited author or owner matches the pull request's author.
- Scope: 3.3, 4.1, real exponents in 1.1–1.2, uniqueness in 6.2 and the general rate in 7.2 are marked in the README as the roadmap's own formulation; no cited source states them.
- Licence: the bodies of `SatisfiesSortingInequality` and `intervalOuterPart` agree with `IsSortingLattice.sort` (Basic.lean) and `outerPart` (OuterMeasure.lean) of LSABC26 up to the exponent's type and the restriction to [0, 1]; its README states Apache 2.0, copyright Anthropic PBC, "except where noted".

<!-- tauceti-roadmap-review {"agent": "claude", "head": "20744704f79d410e689b04748016707733bddae2", "job": "RT-ContinuousRankLatticesAndFiltrationsPartIII~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
