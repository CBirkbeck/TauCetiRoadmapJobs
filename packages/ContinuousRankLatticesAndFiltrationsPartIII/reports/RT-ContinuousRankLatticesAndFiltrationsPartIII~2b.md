<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39868#issuecomment-7877825172 -->
Red team round 2 pass b (claude) of 2074470

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: lattice theory. Isotone and positive valuations and metric lattices are classical (Birkhoff, Lattice Theory, AMS, 1967, ch. X, named by Loc10 and LSABC26, not read; Loc10 is an arXiv preprint, no journal found in its text). The sorting inequality, closed sets, dense extension and outer parts are carried only by LSABC26, an unrefereed GitHub Lean repository. Maintainers' decision 1 names the release that LSABC26 says it rewrites, not LSABC26; the 812 files of that release held here contain none of these notions.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 15 passages compared with 2 sources (the sorting sentence of 1.1, the remark of 2.2(d), the valuation terms and the metric-lattice convention, the locator sentence of 3.1, 4.3(a), 5.1, 5.2, 5.3(c), the definition of 6.1, the statement and the remark of 6.2, the definition of 7.1 in the Summary and in 7.1, the statement of 7.2, the docstrings of `intervalOuterPart` and `IsValPreserving`), and a run comparison of the README and the Lean file with the three LSABC26 library files, its repository README and Loc10: none copied; outside formulas and library names the longest shared run is 6 words, a defining phrase of 7.1; largest share LSABC26, 20 of 26 locators; contents compared with the sections of LSABC26's Basic.lean, Closure.lean and OuterMeasure.lean: independent (Layer 2 gathers, under weaker hypotheses, lemmas of four source sections; 2.3 and 4.3 are moved; 3.3 and 4.1 are not in the source; Layer 6 joins two files; the order of Layers 1 to 5 and 7 is forced by the needs of 2.2 on 1.1, 3.1 on 2.2, 4.1 on 3.1, 5.3 on 4.1 and 4.2, 7.1 on 5.1).

**Research link:** Layers 1–3 are the classical theory of valuations and metric lattices that Loc10 (Lochmann, 2010, Definition 3, Lemma 4) attributes to Birkhoff's Lattice Theory; Layers 5–7 are lattice lemmas that LSABC26 (Sernau, after Alpöge et al., 2026) uses for subbundles and interval families. Rests on Loc10 and the module docstrings of LSABC26, both read.

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the sorting inequality, closed sets, dense extension and outer parts are carried only by an unrefereed Lean repository that no maintainers' decision names. No finding (P1, P2). One small correction, not blocking. All nine repairs of round 1 hold at this head and none introduced an error. Every statement, route and Check of `packages/ContinuousRankLatticesAndFiltrationsPartIII/README.md` was recomputed, every declaration of `Suggested.lean` was read against its README statement and its elaborated type, and every library name, sibling citation and source locator was opened again at the pins, at the open heads and in the source texts.

Source independence: 15 passages compared with 2 sources (the sorting sentence of 1.1, the remark of 2.2(d), the valuation terms and the metric-lattice convention, the locator sentence of 3.1, 4.3(a), 5.1, 5.2, 5.3(c), the definition of 6.1, the statement and the remark of 6.2, the definition of 7.1 in the Summary and in 7.1, the statement of 7.2, the docstrings of `intervalOuterPart` and `IsValPreserving`), and a run comparison of the README and the Lean file with the three LSABC26 library files, its repository README and Loc10: none copied; outside formulas and library names the longest shared run is 6 words, a defining phrase of 7.1; largest share LSABC26, 20 of 26 locators; contents compared with the sections of LSABC26's Basic.lean, Closure.lean and OuterMeasure.lean: independent (Layer 2 gathers, under weaker hypotheses, lemmas of four source sections; 2.3 and 4.3 are moved; 3.3 and 4.1 are not in the source; Layer 6 joins two files; the order of Layers 1 to 5 and 7 is forced by the needs of 2.2 on 1.1, 3.1 on 2.2, 4.1 on 3.1, 5.3 on 4.1 and 4.2, 7.1 on 5.1).

Research link: Layers 1–3 are the classical theory of valuations and metric lattices that Loc10 (Lochmann, 2010, Definition 3, Lemma 4) attributes to Birkhoff's Lattice Theory; Layers 5–7 are lattice lemmas that LSABC26 (Sernau, after Alpöge et al., 2026) uses for subbundles and interval families. Rests on Loc10 and the module docstrings of LSABC26, both read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: lattice theory. Isotone and positive valuations and metric lattices are classical (Birkhoff, Lattice Theory, AMS, 1967, ch. X, named by Loc10 and LSABC26, not read; Loc10 is an arXiv preprint, no journal found in its text). The sorting inequality, closed sets, dense extension and outer parts are carried only by LSABC26, an unrefereed GitHub Lean repository. Maintainers' decision 1 names the release that LSABC26 says it rewrites, not LSABC26; the 812 files of that release held here contain none of these notions.

## Findings

None.

## The repairs of round 1

Each earlier remark, the passage at this head, and the result. No repair introduced a new error (the changed statements are recomputed in the tables below).

| earlier remark | passage at this head | result |
|---|---|---|
| 1a/C01, attribution after 4.2(b) | "By 4.1 the lattices of this section are the real-valued lattices, and the existence of the least upper bound in (a), and of the greatest lower bound in its dual form, is ContinuousRankLatticesAndFiltrations §1.3, part (b); (a) adds the convergence of the net." (README line 336) | repaired; §1.3(b) of that roadmap is stated "in a real-valued lattice", for nonempty directed and codirected sets |
| 1a/C02 and 1b/N03, two remarks close to the source | 2.2(d): "under the hypothesis a ⊓ b ≤ c, replacing a by a smaller element can only enlarge the excess rd(a, c) + rd(c, b) − rd(a, b)" (line 150); 1.1: "the ℓ^p distance between two pairs of reals is not increased when each pair is replaced by its minimum and its maximum" (line 47) | repaired; neither shares a run of more than 3 words with LSABC26 Basic.lean lines 71–72 and 323; both recomputed below |
| 1a/C03 and 1b/C03, Layers 5–7 and the complete-lattice structure | "Layers 5 and 7 take a continuous rank lattice with its complete-lattice structure … Layer 6 takes continuous rank lattices with their bounded-lattice structure only." (line 38); Scope: "the complete-lattice structure, used in 4.3, 5.3 and 7.1" (line 600) | repaired; `IsValPreserving` and `existsUnique_isValPreserving_extension` take `[Lattice L] [BoundedOrder L]`, and the three users of §1.3(d) are 4.3, 5.3 and 7.1 |
| 1a/N01, Checks that use a later section | 1.1: "The first and the last Check also use 2.2(e), and the last the pentagon of 2.1." (line 61); 4.1: "The second Check also uses the valuation of 3.2, Checks" (line 315); 5.2: "The second Check also uses 2.2(f) and 3.1(a)" (line 408) | repaired (applied on the Checks labels, which keeps the needs acyclic); each label matches its Checks |
| 1a/N02, three library pointers | `Topology/Defs/Filter.lean`: `SeparationQuotient`; `Besicovitch.instHasBesicovitchCovering`; `cauchySeq_tendsto_of_complete` (lines 619, 627, 628, and the route and needs of 4.2) | repaired; each opened at the pin in the named file |
| 1b/C01, the constant in the Lean form of 5.3(b) | `sInf ↑S ∈ S ∧ sSup ↑S ∈ S ∧ ∃ _ : BoundedOrder S, IsContinuousRankLattice (fun x : S => val x - val (sInf ↑S))` | repaired; on S = {ℓ₁} the value at the least element is 1 − 1 = 0, and 1 without the constant, so the constant is now tested |
| 1b/C02, the hypothesis of Loc10, Lemma 4 | "states it for isotone valuations on distributive lattices and attributes it to Birkhoff" (line 249) | repaired; Loc10 line 141 and lines 137–139 |
| 1b/N01, "sorting lattice" undefined | "Such a lattice is a sorting lattice of exponent p." (line 31) | repaired |
| 1b/N02, statements marked as the roadmap's own | "The formulation is this roadmap's; no source cited here states it." (lines 291, 327) | repaired (applied differently); true of both cited sources: Loc10 has neither the quotient nor the equivalence, LSABC26 treats metric lattices only |

## Small corrections

## C01 — Part (c) of 7.1 is the codirected distributive law of ContinuousRankLatticesAndFiltrations §1.3(d), which the route does not use

The route of 7.1(c) (README line 526) proves that y ≤ b ⊔ w for every admissible b gives y ≤ P_e(U) ⊔ w by showing that the set of such b is closed and then applying 4.2 and 5.1. The supplier already states the fact behind it: §1.3(d) of ContinuousRankLatticesAndFiltrations says that in a continuous rank lattice b ⊔ ⨅_i a_i = ⨅_i (b ⊔ a_i) for every codirected family. The admissible elements are a nonempty codirected set A (the route says so), hence w ⊔ P_e(U) = ⨅_(b∈A) (w ⊔ b), and y lies below every term. An implementer who follows the route as written rebuilds, through five sections of this roadmap, a law the supplier owns, and the needs line of 7.1 (1.1, 2.2, 3.1, 4.1, 4.2, 5.1) is longer than the statement requires. §1.3 is already on that line. The route would be shorter as "by §1.3(d) of ContinuousRankLatticesAndFiltrations, applied to the nonempty codirected set A"; the present route is correct and may stay.

## Declarations of Suggested.lean

The file has no `variable` line; every binder is in the declaration's own signature. I ran no Lean in this pass; I compared the elaborated type of each of the 20 declarations with its README statement, and nothing differs.

| declaration | section | context | values computed |
|---|---|---|---|
| `IsRealValuedLattice` | restated | `[Lattice L]` | body equal, field by field, to the one in the Lean file of ContinuousRankLatticesAndFiltrations at its open head; holds on the empty type |
| `IsContinuousRankLattice` | restated | `[Lattice L] [BoundedOrder L]` | body equal; one point with val = 0 passes; [0, 1] with val = 1 − x fails `strictMono` |
| `rankDist` | restated | `[Lattice L]` | body equal; lines of K²: 2 − 0 = 2 |
| `SatisfiesSortingInequality` | 1.1 | `[Lattice X] [PseudoMetricSpace X]`, p real | subsets of {1, 2}: holds at p = 1, fails at p = 2 (0 + 4 > 2) and p = 1/2 (2 > √2) |
| `SatisfiesSortingInequality.completeSpace` | 1.2 | `[Lattice X] [MetricSpace X]`, 0 < p | atoms lattice: hypothesis `h` fails (2 > abs(1/n − 1/m)^p), conclusion fails; ℚ ∩ [0, 1]: `hmono` fails |
| `IsIsotoneValuation` | 2.1 | `[Lattice L]` | pentagon values 0, 1, 1, 1, 2 pass; decreasing val on 0 < 1 fails |
| `IsIsotoneValuation.exists_pseudoMetricSpace` | 2.2(b) | `[Lattice L]` | pentagon: rd(a, c) = 0, rd(a, b) = 2, triangle 2 ≤ 0 + 2 |
| `IsIsotoneValuation.satisfiesSortingInequality` | 2.2(e) | `[Lattice L] [PseudoMetricSpace L]`, `hd` | the two quadruples of 1.1: 0 + 2 ≤ 1 + 1 and 1 + 1 ≤ 2 + 0 |
| `IsPositiveValuation` | 3.1 | `[Lattice L]` | pentagon admits none (val(a) = val(c)) |
| `strictMono_iff_exists_metricSpace` | 3.1 | `[Lattice L]`, (V1) only | chain 0 < 1 with val 1, 0: rd(0, 1) = −1, neither side holds; empty type: both hold |
| `IsPositiveValuation.isModularLattice` | 3.2 | `[Lattice L]` | pentagon excluded by hypothesis; subgroups of ℤ modular |
| `IsIsotoneValuation.exists_isPositiveValuation_separationQuotient` | 3.3(a)–(c) | `[Lattice L] [PseudoMetricSpace L] [TopologicalLattice L]`, `hd` | pentagon: quotient values 0, 1, 1, 2, distance of the two middle classes 2 − 0; v is fixed by v ∘ mk = val |
| `IsPositiveValuation.isRealValuedLattice_iff_completeSpace` | 4.1 | `[Lattice L] [MetricSpace L]`, `hd` | ℚ ∩ [0, 1]: both sides fail; subgroups of ℤ: both fail ((iv) at 2ⁿℤ); ℕ with val(n) = n: both hold |
| `IsPositiveValuation.exists_isLUB_tendsto_of_monotone` | 4.2(a) | `[MetricSpace L] [CompleteSpace L]`, ι a nonempty directed preorder | ℕ with val(n) = n: `hb` fails; constant net: limit is its value |
| `IsContinuousRankLattice.isContinuousRankLattice_of_isClosed` | 5.3(a), (b) | `[CompleteLattice L] [MetricSpace L]`, `hd` | S = {ℓ₁}: 0 at the least element; S = (1/3, 2/3]: `hS` fails and sInf = 1/3 ∉ S; S = ∅: `hne` fails and sInf ∅ = ⊤ ∉ S |
| `IsValPreserving` | 6.1 | bounded lattices L, L′ | lines of 𝔽₂² all to ℓ₁: passes; [0, 1] into [0, 2]: `map_top` fails |
| `existsUnique_isValPreserving_extension` | 6.2 | L with `[MetricSpace L]` and `hd`; L′ bounded lattice | [0, 1) into [0, 2]: `htop` fails (2 > 1), and no such map exists; S = {0, K²}: not dense, two extensions; one-point L: val′(⊤) ≤ 0 forces L′ a point |
| `intervalOuterPart` | 7.1 | `[CompleteLattice L]` | U = ∅: sInf of everything = ⊥; Lebesgue example at {x}: ⊥ |
| `IsContinuousRankLattice.intervalOuterPart_union` | 7.1(d) | `[CompleteLattice L]`, continuous rank lattice | U = V: idempotent; V = ∅: P ⊔ ⊥; finite L: ⨆ over U ∪ V of the germs |
| `IsContinuousRankLattice.val_intervalOuterPart_le` | 7.2 | same, 0 ≤ c, ℓ_k > 0, ℓ_k → 0 | c = 0, λ(U) = ∞: 0 ≤ 0·∞ = 0 since P = ⊥; U = [2, 3] in the Lebesgue example: 0 ≤ 1; e ≡ ⊤ with ℓ_k = 1: `hℓ0` fails and 1 > 0 |

## The adversarial pass: computed values

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 on ℝ | (0, 2, 1, 1) | sorted: 1^p + 1^p = 2; unsorted: 2^p + 0 | holds for p ≥ 1, fails for p < 1 | none |
| 1.1 Checks | subsets of {1, 2}; Boolean lattice with d(b, ⊤) = ε; pentagon | 0 + 2^p against 2; 2 against 2^p; at p = 0 both sides 2 and d(⊥, a) = 1 > ε; rd(a, c) = 0 with c ≰ a | as claimed | none |
| 1.1(a)–(c) routes | x′ = x | d(x ⊓ y, x ⊓ y′)^p ≤ 0 + d(y, y′)^p; Lipschitz constants 1 + 1 | sound | none |
| 1.2 route | geometric bounds | d(j(n, k), j(n, k+1)) < 2^(−n−k−1); Σ_k = 2^(−n); d(J_n, J_(n+1)) ≤ 2^(−n) + 2^(−n−1) + 2^(−n−1) = 2^(1−n) | sound | none |
| 1.2 Check | atoms a_n | metric: 1 ≤ abs(1/n − 1/m) + 1; left side 1 + 1, right side abs(1/n − 1/m)^p < 1; d(a_n, a_m) → 1/m ≠ 0 | as claimed | none |
| 2.1(a), (d), (h) | rewritten in val | (d): val(a ⊓ b) + val(b ⊓ c) ≤ val(b) + val(a ⊓ c); (h): val(a ⊓ b) + val(a′ ⊓ b′) ≤ val(a ⊓ a′ ⊓ b ⊓ b′) + val((a ⊔ a′) ⊓ (b ⊔ b′)); lines: 0 + 0 ≤ 1 + 0 | sound | none |
| 2.1(g) | a ≤ b ⊔ c; a ⊓ b ≤ c | rel(a, c) ≤ rel(b ⊔ c, c) = rel(b, c); rel(a, c) ≤ rel(a, a ⊓ b) = rel(a, b) | sound | none |
| 2.2(c) | a = ℓ₁, b = ℓ₂, c = 0 and c = ℓ₃ | 1 + 1 = 2; 2 + 2 ≠ 2 with (ℓ₁ ⊔ ℓ₃) ⊓ ℓ₂ = ℓ₂ ≰ ℓ₃; general: val(c) + val(a ⊓ b) = val(a ⊓ c) + val(c ⊓ b) from three uses of (V1) | sound, (V1) only | none |
| 2.2(d) | (K², ℓ₂, K², 0); (K², ℓ₂, ℓ₁, ℓ₁) | excess 0 → 2; 2 → 0 where a ⊓ b = ℓ₂ ≰ ℓ₁; difference 2·(rel(a ⊓ c, a′) − rel(a ⊓ b, a′)) | sound | none |
| 2.2(g), (i) | constant ℓ₂ against ℓ₁; [0, 1] with k = 1 | val equal, rd = 2; dual relative rank at (0.3, 0.7) is 0.4 = rel(0.7, 0.3) | sound | none |
| 2.3 | lines; chain with val(0) = −1 | 2 < 3; 1 ≤ 0 + 1; −1 > −2 | sound | none |
| 3.1 | chain values 0, 1/2, 2, 3; decreasing val | rd(1, 3) = 5/2; rd(0, 1) = −1 | sound in both directions | none |
| 3.2 | u = x ⊔ (y ⊓ z), v = (x ⊔ y) ⊓ z | u ⊔ y = v ⊔ y = x ⊔ y, u ⊓ y = v ⊓ y = y ⊓ z, so val(u) = val(v) | sound | none |
| 3.3 | pentagon; K²; sets of finite measure | classes {0}, {a, c}, {b}, {1}; L̄ = L; [s] ≤ [t] iff μ(s ∖ t) = 0 | sound; the quotient by equal val is excluded by the K² Check | none |
| 4.1 | 2ⁿℤ; ℚ ∩ [0, 1]; order dual | rd(2ⁿℤ, 2ᵐℤ) = (2^(−n) − 2^(−m))/4; val → Σ_(p odd) 2^(−p) > 0 = val(0); dual with −val has least value −val(⊤) | sound; the valuation is the one of the supplier's §1.1 Checks | none |
| 4.2 | ℕ; rationals with x² < 1/2; a set that is not directed | no limit; no bound; two members without a common upper bound make the filter of tails trivial | sound | none |
| 4.3 | empty family; singletons; three lines | 0 ≤ C; join ⊥; 2 < 3 | sound | none |
| 5.1, 5.2 | (1/3, 2/3]; {ℓ₁, ℓ₂}; classes of val ≥ 1/2 | meet 1/3 outside; meet 0 outside; minimal elements have val exactly 1/2 | sound | none |
| 5.3 | ℚ ∩ [0, 1]; classes of [0, q]; {ℓ₁} | not complete; closure the classes of [0, t]; val − val(ℓ₁) = 0 | sound | none |
| 6.1 | lines of 𝔽₂² to ℓ₁; chains of total ranks (3, 3), (3, 2), (2, 3) | f(ℓ₂ ⊔ ℓ₃) = 𝔽₂² ≠ ℓ₁; f(ℓ₂ ⊓ ℓ₃) = 0 ≠ ℓ₁; no map when the ranks differ | sound | none |
| 6.2 route | closed set {(x, y) : f(x ⊓ y) ≤ f(x)} used at (y, x) | x ≤ y gives f(x) = f(y ⊓ x) ≤ f(y); val(⊤) = val′(f(⊤)) ≤ val′(⊤) ≤ val(⊤) | sound | none |
| 7.1 | Lebesgue example, with points outside [0, 1] | admissible classes: those above O ∩ [0, 1] for an open O ⊇ U; val(P_e(U)) = inf λ(O ∩ [0, 1]) = λ(U ∩ [0, 1]), since O′ ∪ (ℝ ∖ [0, 1]) is open; P_e(ℚ) = ⊥ not admissible | sound | none |
| 7.1(c), (d) | A the admissible set | A contains ⊤ and is closed under ⊓; (c) is the codirected distributive law applied to A | sound; see C01 | none |
| 7.2 route | radii; Besicovitch | c·ℓ_k/M < 2r < 2r′ < ℓ_k gives val(e(x − r′, x + r′)) ≤ c·ℓ_k < 2Mr and r < δ; the library theorem returns r_x in the prescribed sets and Σ λ(balls) ≤ λ(U) + ε, with no measurability of U; (M) used at x − r′ ≤ y − δ < y + δ ≤ x + r′ | sound | none |
| 7.2 Checks | fractional-part family; e ≡ ⊤; lattices with a gap | on each (1/(n+1), 1/n) the centre s(t) + t/2 sweeps (1/(2n), 1), so the interiors cover (0, 1) and the join is ⊤; 1 > 0; c·ℓ_k < m₀ forces e = ⊥ on short intervals | as claimed | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes, at its open head | yes | conditions (i)–(iv), continuous rank lattices |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | part (c): a real-valued lattice is complete for rd; its route does not use this roadmap |
| 4.3 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | definitions |
| 4.3 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | part (b): the value of a directed join is the supremum; part (d): the complete lattice |
| 5.3 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | definitions |
| 5.3 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | part (d); part (e) is the interval case of the remark |
| 6.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | definitions |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | definitions |
| 7.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | definitions |
| 7.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | part (d), which also gives 7.1(c) directly (C01) |

The citations in remarks were opened too and say what the README reports: ContinuousRankLatticesAndFiltrations §1.1 (modularity, the facts on rel, the bounds on val, the valuation on the subgroups of ℤ), §1.2 parts (a)–(c), §1.4(b) (the separation quotient of the sets of finite measure) and §3.4 (f(⊥) = ⊥ noted for one case); ContinuousRankLatticesAndFiltrationsPartII §8.2 and §10.2; VonNeumannAlgebras V5.LatticeFinite on main. ContinuousRankLatticesAndFiltrationsPartII is later in the merge order and stands on no needs line.

Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`. Sections check: `sections: 0 finding(s) against 1de0fb7468a3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Ownership

Searched again by object, on main and at the open heads: sorting inequality, isotone and positive valuation, metric lattice, val-preserving map, closed sublattice, outer part, the monotone convergence classes. No other roadmap states them. The nearest are ContinuousRankLatticesAndFiltrationsPartII §10.2 (a greatest element of a closed sublattice, inside a route, which the README names) and the rank-preserving morphisms of finite-mass systems in ArithmeticGaussianGeometriesPartII, a different class. The pinned Mathlib and Tau Ceti have none of the 20 declarations: no modularity from a strictly monotone modular function, no sorting inequality, no closed-set lemma for codirected meets beyond `IsClosed.sInf_mem` for complete linear orders, which 5.1 names. The three restated definitions carry the bodies of the supplier's Lean file in this roadmap's own namespace, so no fully qualified name is declared twice.

## Headline theorems and padding

Headlines of the Summary: the pseudometric and its sorting inequality (2.2(b), (e)), the descent to the separation quotient (3.3), a metric exactly for strict increase (3.1), modularity (3.2), limits exactly for completeness (4.1), monotone nets (4.2(a)), closed sublattices (5.3), extension from a dense sublattice (6.2), the union law (7.1(d)), the bound by outer measure (7.2), and the completeness criterion (1.2). Each is stated in `Suggested.lean`, none through a stand-in, and the module docstring says so. One-tactic probe: none of the twelve theorems follows from one library lemma or by unfolding; the eight definitions are each used by a stated theorem. No `set_option`, no `lemma`, no sorry'd data, no placeholder; every declaration has a docstring.

## Verified sound

- Declarations read: 20 of 20, each against its README statement and its elaborated type.
- Targets read: 18 sections with 53 main or lettered statements and their routes.
- Checks tested: 56 of 56 recomputed; none false, none vacuous, none a restatement.
- Locators verified: 53 declarations and 2 further files named in the LSABC26 locator paragraphs, each found in the file given, with the qualifications the README adds (natural nonzero exponents; g monotone on all of L; a set containing ⊥ and ⊤; c = val(⊤), ℓ_k = 2^(−k) and U ∩ [0, 1]); 6 of 6 into Loc10 (Definition 3, Lemma 4, its part 2, the attribution to Birkhoff, the term after the lemma).
- Library names: the 37 Mathlib names given with a file and the 7 Tau Ceti names, each found at the pin in that file (`zorn_ge_nonempty₀` and `Maximal` are the duals generated beside `zorn_le_nonempty₀` and `Minimal`); `Besicovitch.exists_closedBall_covering_tsum_measure_le` read in full against the route of 7.2.
- Sibling citations checked: 10 on needs lines, 9 in remarks.
- Policy: the change is the package folder alone, with no supplier addition and no gap; no machine path, pull-request number or process narrative in the README or the Lean file; every target has a locator or says that the formulation is the roadmap's own.

## Not verifiable

- Birkhoff, Lattice Theory, ch. X: named by Loc10 and by the docstrings of LSABC26 as the classical source of Layers 1–3 and of the criterion of 1.2; not cited by the roadmap, no legal copy, not read.
- Elaboration of `Suggested.lean`: not run in this pass, which is read-only; the elaborated types were read.

## Source issues

- none

## For the human reviewers

- Scope: Layers 1 and 5–7 have LSABC26 (GitHub lsernau/abc-lean at 6b1a33c, machine-written, unrefereed) as their only source; decision 1 names the release it rewrites, whose 812 files held here lack these notions.
- Scope: 3.3, 4.1, real exponents in 1.1–1.2, uniqueness in 6.2 and the general rate in 7.2 are marked in the README as the roadmap's own. No cited author or repository owner matches the pull request's author.
- Scope: LSABC26's docstrings credit Birkhoff (ch. X, and the completeness criterion of 1.2, Basic.lean line 108) and Halmos (OuterMeasure.lean line 22); the README cites neither, and neither was read.
- Scope: the README's "Downstream consumers" names no roadmap of the repository; the uses it names are in LSABC26's RealFiltration files, which were opened and say what the README reports.
- Licence: LSABC26's README (line 134) states Apache 2.0, copyright Anthropic PBC. The bodies of `SatisfiesSortingInequality` and `intervalOuterPart` and the fields of `IsValPreserving` agree with Basic.lean lines 76–77 and 497–499 and OuterMeasure.lean line 44, up to the exponent's type and [0, 1].
- Scope: Loc10 is an arXiv preprint (1005.5155v1) whose text names no journal; it carries only the terminology and the classical comparison of Layers 2 and 3.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "20744704f79d410e689b04748016707733bddae2", "job": "RT-ContinuousRankLatticesAndFiltrationsPartIII~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
