<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39868#issuecomment-7876604506 -->
Red team round 1 pass b (claude) of 8fa9c92

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: lattice theory. Isotone and positive valuations and their metric are classical (Birkhoff, Lattice Theory, AMS 1967, named by Loc10 and LSABC26, not read; Loc10 is an arXiv preprint, no journal found in its text). The sorting inequality, closed sets, dense extension and outer parts are carried only by LSABC26, an unrefereed GitHub Lean repository. Maintainers' decision 1 names another repository, which LSABC26 says it rewrites; the texts of that release held here contain none of these declarations.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 2 sources (the sorting sentence of 1.1, the remark of 2.2(d), 3.1, 4.2(a), 4.3(a), 5.1, 5.2, the definition of 6.1, the statement of 6.2, the definition of 7.1, the statement of 7.2, the valuation terms of the Conventions, and the docstrings of `SatisfiesSortingInequality` and `intervalOuterPart`), and a run comparison of the whole README and Lean file against the three LSABC26 library files, its repository README and Loc10: none copied; the longest shared run of prose is 9 words (N03); largest share LSABC26, 20 of 25 locators; contents compared with the sections of LSABC26's Basic.lean, Closure.lean and OuterMeasure.lean: independent (Layer 2 collects, under weaker hypotheses, lemmas the source spreads over three sections; 2.3 and 4.3 are moved; 3.3 and 4.1 are not in the source; Layer 6 joins material of two files; the order 1 → 2 → 3 → 4 → 5 → 7 is forced by the needs of 2.2 on 1.1, 3.1 on 2.2, 4.1 on 3.1, 5.3 on 4.1 and 4.2, 7.1 on 5.1).

**Research link:** Layers 1–3 are the classical theory of valuations and metric lattices that Loc10 (Lochmann 2010, Definition 3, Lemma 4) attributes to Birkhoff's Lattice Theory; Layers 5–7 are lattice lemmas that LSABC26 (Sernau, after Alpöge et al., 2026) uses for subbundles and interval families. Rests on Loc10 and the module docstrings of LSABC26, both read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the sorting inequality, closed sets, dense extension and outer parts are carried only by an unrefereed Lean repository that no maintainers' decision names. No finding (P1, P2). Three small corrections and three format notes, none blocking. Every statement, route and Check of `packages/ContinuousRankLatticesAndFiltrationsPartIII/README.md` was recomputed (table below); every declaration of `Suggested.lean` was read against its README statement and its elaborated type; every library name, sibling citation and source locator was opened.

Source independence: 14 passages compared with 2 sources (the sorting sentence of 1.1, the remark of 2.2(d), 3.1, 4.2(a), 4.3(a), 5.1, 5.2, the definition of 6.1, the statement of 6.2, the definition of 7.1, the statement of 7.2, the valuation terms of the Conventions, and the docstrings of `SatisfiesSortingInequality` and `intervalOuterPart`), and a run comparison of the whole README and Lean file against the three LSABC26 library files, its repository README and Loc10: none copied; the longest shared run of prose is 9 words (N03); largest share LSABC26, 20 of 25 locators; contents compared with the sections of LSABC26's Basic.lean, Closure.lean and OuterMeasure.lean: independent (Layer 2 collects, under weaker hypotheses, lemmas the source spreads over three sections; 2.3 and 4.3 are moved; 3.3 and 4.1 are not in the source; Layer 6 joins material of two files; the order 1 → 2 → 3 → 4 → 5 → 7 is forced by the needs of 2.2 on 1.1, 3.1 on 2.2, 4.1 on 3.1, 5.3 on 4.1 and 4.2, 7.1 on 5.1).

Research link: Layers 1–3 are the classical theory of valuations and metric lattices that Loc10 (Lochmann 2010, Definition 3, Lemma 4) attributes to Birkhoff's Lattice Theory; Layers 5–7 are lattice lemmas that LSABC26 (Sernau, after Alpöge et al., 2026) uses for subbundles and interval families. Rests on Loc10 and the module docstrings of LSABC26, both read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: lattice theory. Isotone and positive valuations and their metric are classical (Birkhoff, Lattice Theory, AMS 1967, named by Loc10 and LSABC26, not read; Loc10 is an arXiv preprint, no journal found in its text). The sorting inequality, closed sets, dense extension and outer parts are carried only by LSABC26, an unrefereed GitHub Lean repository. Maintainers' decision 1 names another repository, which LSABC26 says it rewrites; the texts of that release held here contain none of these declarations.

## Findings

None.

## C01 — The subtraction of val(s₀) in the Lean statement of 5.3(b) changes nothing, so the statement does not test the normalisation the README's Check singles out

`IsContinuousRankLattice.isRealValuedLattice_of_isClosed` (`Suggested.lean`, line 186) concludes `IsRealValuedLattice (fun x : S => val x - val (sInf S))`. The four conditions of `IsRealValuedLattice` (the modular law, strict monotonicity, the two limit conditions) are unchanged when a constant is added to the function, so this conjunct is the same proposition as `IsRealValuedLattice (fun x : S => val x)`. A reader of the Lean file therefore cannot see why the constant is there, and a formalisation that forgot it would pass. The README's one-point Check of 5.3 (S = {ℓ₁}, where val itself gives the least element the value 1) is exactly the case the constant is for.

The mathematics is right: with the first two conjuncts, the continuous rank lattice follows at once. If the normalisation is to be tested, the smallest change would be to say so in the docstring ("the constant matters only for val(⊥) = 0 of the resulting continuous rank lattice"), or to state the conclusion as the existence of a `BoundedOrder` on `S` with least element `sInf S` for which `IsContinuousRankLattice` holds.

## C02 — Loc10, Lemma 4, assumes an isotone valuation, which the citation in 3.1 does not say

The locator paragraph of 3.1 (README line 249) says that Loc10, Lemma 4, part 2, states the equivalence "for distributive lattices". The lemma takes an isotone valuation on a distributive lattice and then says that its pseudometric is a metric exactly when the valuation is positive (Loc10 line 141–146). The roadmap's 3.1 starts from (V1) alone, without monotonicity, and its own route covers that case (a metric gives val(b) − val(a) = rd(a, b) > 0 for a < b). A reader who looks up the lemma finds a narrower statement than the sentence suggests. Write "states it for isotone valuations on distributive lattices".

## C03 — The README says that Layers 5–7 take a continuous rank lattice with its complete-lattice structure, but the Lean statement of 6.2 does not

The Conventions (README line 38) say that Layers 5–7 take the complete-lattice structure. In `Suggested.lean`, `existsUnique_isValPreserving_extension` (line 207) and `IsValPreserving` (line 198) take `[Lattice L] [BoundedOrder L]`, and the module docstring of the Lean file says, correctly, "Layers 5 and 7". Write "Layers 5 and 7" in the README as well, or say that 6.2 needs only the bounded lattice.

## N01 — The title of Layer 1, "Sorting lattices", is a term the text never defines

The Conventions define the sorting inequality; "sorting lattice" occurs only in the layer title (README line 43, and the section comment of the Lean file) and is the source's class name. "The sorting inequality" as title, or one defining clause, would do.

## N02 — Three statements are marked as the roadmap's own without saying which classical text they would be compared with

The locator paragraphs of 3.3 and 4.1 say "the statement is this roadmap's". Both are close to what Loc10 attributes to Birkhoff's Chapter X (the metric lattice of a pseudometric one; completeness). The sentence is accurate as it stands; a clause "classical in spirit; no legal copy of the classical source was read" would tell a reader that the novelty claimed is of formulation only.

## N03 — The remark after 2.2(d) is nearly the source's sentence

"So the defect of the triangle inequality does not fall when a falls" (README line 150) shares a run of 9 words with LSABC26 Basic.lean line 323. It is one clause, and short; "So lowering a can only increase the triangle defect" says it in the roadmap's words.

## Adversarial pass: computed values

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 sorting inequality on ℝ, p < 1 | (x, x′, y, y′) = (0, 2, 1, 1) | left 1^p + 1^p = 2; right 2^p + 0 < 2 | fails, as claimed | none |
| 1.1 Check, p > 1, subsets of {1, 2} | x = y = ∅, x′ = {1}, y′ = {2} | left 0 + 2^p; right 2 | fails for p > 1; equality at p = 1 | none |
| 1.1 Check, p = 0, Boolean lattice with d(b, ⊤) = ε | (a, a, b, ⊤) | both sides of the inequality 2 (0⁰ = 1); d(⊥, a) = 1 > ε; triangle inequality of the skewed metric checked on all triples (1 ≤ 1 + ε) | (a) fails at p = 0 | none |
| 1.1(a) route | x′ = x, general p > 0 | d(x ⊓ y, x ⊓ y′)^p ≤ 0 + d(y, y′)^p | sound | none |
| 1.1(c) Check, pentagon | (c, a) against (a, a) | rd(a, c) = 1 − 1 = 0; c ≰ a | relation not closed | none |
| 1.2 route | bounds of the geometric lemmas | d(j(n,k), j(n,k+1)) < 2^(−n−k−1) = C/2/2^k with C = 2^(−n); d(J_n, J_(n+1)) ≤ 2^(−n) + 2^(−n−1) + 2^(−n−1) = 2^(1−n) | sound | none |
| 1.2 Check, atoms a_n | x = x′ = y = a_n, y′ = a_m | left 1 + 1 = 2; right abs(1/n − 1/m)^p < 1; d is a metric (1 ≤ abs(1/n − 1/m) + 1); (a_n) Cauchy, distances to a_m tend to 1/m ≠ 0 | as claimed | none |
| 1.2 Lean | empty X; p = 1/2 | `CompleteSpace Empty` holds; the route uses only p > 0 | true as typed | none |
| 2.1(a) | lines of K², u = ℓ₃, a = ℓ₁, b = ℓ₂ | 0 + 0 ≤ 1 + 0 | strict | none |
| 2.1(b)–(h) | each rewritten in val | (d): val(a ⊓ b) + val(b ⊓ c) ≤ val(b) + val(a ⊓ c); (h): reduces to val((a ⊓ b) ⊔ (a′ ⊓ b′)) ≤ val((a ⊔ a′) ⊓ (b ⊔ b′)) | sound | none |
| 2.1 Check, pentagon values 0, 1, 1, 1, 2 | (a, b), (c, b) | 2 + 0 = 1 + 1; rel(c, a) = 0 | isotone, not positive | none |
| 2.1(f) Check | ℓ₃ against ℓ₁ ⊓ ℓ₂; K² | 1 ≤ 2; 2 = 2 | as claimed | none |
| 2.2(c) | a = ℓ₁, b = ℓ₂, c = 0 and c = ℓ₃; general identity | 1 + 1 = 2; 2 + 2 = 4 ≠ 2 with hypothesis failing; in general val(c) + val(a ⊓ b) = val(a ⊓ c) + val(c ⊓ b) from (V1) for (a ⊔ c, b), (a, c), (a, b) | sound, uses (V1) only | none |
| 2.2(d) | (K², ℓ₂, K², 0); (K², ℓ₂, ℓ₁, ℓ₁) | defect 0 → 2; 2 → 0 with a ⊓ b = ℓ₂ ≰ ℓ₁; difference of defects = 2(rel(a ⊓ c, a′) − rel(a ⊓ b, a′)) | sound | none |
| 2.2(e), (f), (g), (h) | quadruples of 1.1; constant family ℓ₂ against ℓ₁ | counting measure on {1, 2}: equalities at p = 1; val equal, rd = 2 | sound | none |
| 2.2(i) | [0, 1], k = 1 | dual value 0.7 at 0.3; relative rank at (0.3, 0.7) = 0.4 = rel(0.7, 0.3); rd = 0.4 | sound | none |
| 2.3(b), (c) | lines; chain with val(0) = −1 | 2 < 3; 1 ≤ 0 + 1; −1 > −2 | as claimed | none |
| 3.1 equivalence | chain 0 < 1 with decreasing val; chain values 0, 1/2, 2, 3; empty lattice | rd(0, 1) = −1; rd(1, 3) = 5/2; both sides hold on the empty type | sound in both directions | none |
| 3.2 modularity | pentagon; subgroups of ℤ with Σ_p 2^(−p)·2^(−v_p(n)) | pentagon: val(a) = val(c) forced; ℤ: 2^(−min) + 2^(−max) = sum, strict when m properly divides n | sound | none |
| 3.3 | pentagon; K²; constant valuation | classes {0}, {a, c}, {b}, {1} with values 0, 1, 1, 2; L̄ = L; one point | sound; the wrong model (identify equal val) excluded by the K² Check | none |
| 3.3 Lean | binder `[TopologicalLattice L]` | a `Prop` class that 1.1(b) proves; v is fixed by v ∘ mk = val | true as typed | none |
| 4.1 | ℚ ∩ [0, 1]; 2ⁿℤ; duals; finite lattices | rd(2ⁿℤ, 2ᵐℤ) = (2^(−n) − 2^(−m))/4; limit of val is Σ_(p odd) 2^(−p) > 0 = val(0); dual with −val has least value −val(⊤) | sound | none |
| 4.2 | ℕ with val(n) = n; rationals with x² < 1/2; non-directed s | no limit; no bound; `atTop` on a non-directed set is ⊥ (`atTop_neBot_iff`) | sound | none |
| 4.3 | empty family; singletons in the measure algebra; three lines | 0 ≤ C; join ⊥; 2 < 3 | sound | none |
| 5.1, 5.2 | (1/3, 2/3]; {ℓ₁, ℓ₂}; classes of val ≥ 1/2 | meet 1/3 not in the set; meet 0 not in the set; minimal elements have val exactly 1/2 (no atoms) | sound | none |
| 5.3 | ℚ ∩ [0, 1]; classes of [0, q]; S = {ℓ₁} | not complete; closure the classes of [0, t]; val − val(ℓ₁) = 0 | sound; see C01 for the Lean form | none |
| 6.1 | 𝔽₂², all lines to ℓ₁; chains of total ranks (3, 3), (3, 2), (2, 3); [0, 1] in [0, 2] | f(ℓ₂ ⊔ ℓ₃) = 𝔽₂² ≠ ℓ₁; f(ℓ₂ ⊓ ℓ₃) = 0 ≠ ℓ₁; no map when ranks differ; f(⊤) = 1 ≠ 2 | sound | none |
| 6.2 | [0, 1) in [0, 1] into [0, 2]; S = {0, K²}; uniqueness in Lean without a topology on L′ | extension sends 1 to 1 ≠ 2 (hypothesis val′(⊤) ≤ val(⊤) fails: 2 > 1); two extensions; two val-preserving maps are 1-Lipschitz for rd′, a metric | sound, true as typed | none |
| 7.1 | U = ∅; one point; finite L; Lebesgue example with a point x = 2 outside [0, 1] and with ℚ | P_e(∅) = ⊥; ⨅_ε ⨆_δ; ⨆ g(x); e(2 − δ, 2 + δ) = ⊥; P_e(ℚ) = ⊥ not admissible | sound | none |
| 7.1(d) | a complete lattice that is not a continuous rank lattice | the union law needs b ↦ b ⊔ w to commute with codirected meets, which `IsContinuousRankLattice` supplies | hypothesis used | none |
| 7.2 | c = 0 with λ(U) = ∞; λ(U) = 0; U = [2, 3]; constant e ≡ ⊤ with ℓ_k = 1; the fractional-part family | 0 ≤ 0·∞ = 0 as P_e(U) = ⊥; val ≤ M·m for all m > 0; 0 ≤ 1; 1 > 0; P_e({x}) = ⊤ against λ({x}) = 0 | sound, Lean true as typed | none |
| 7.2 route | radii | c·ℓ_k/M < 2r < 2r′ < ℓ_k gives val(e(x − r′, x + r′)) ≤ c·ℓ_k < 2Mr and 0 < r < δ; (M) applied with x − r′ ≤ y − δ < y + δ ≤ x + r′ | sound | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | conditions (i)–(iv) and the definition of a continuous rank lattice |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | part (c): a real-valued lattice is complete for rd, with no ⊥ or ⊤ assumed |
| 4.3 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | definitions |
| 4.3 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | part (b): val of a directed join is the supremum; part (d): the complete-lattice structure |
| 5.3 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | definitions |
| 5.3 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | part (d); part (e) is the interval case named in the remark |
| 6.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | definitions |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | definitions |
| 7.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | definitions |
| 7.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | part (d) |

The remarks that cite ContinuousRankLatticesAndFiltrations §1.2 (a)–(c), §1.4(b) and §3.4, ContinuousRankLatticesAndFiltrationsPartII §8.2 and §10.2, and VonNeumannAlgebras V5.LatticeFinite were opened as well; each says what the README reports of it. ContinuousRankLatticesAndFiltrationsPartII is later in the merge order and is named only under related statements, never on a needs line.

Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`. Sections check: `sections: 0 finding(s) against 9cc001b0749e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Ownership

Searched by object, on main and at the open heads: isotone valuation, positive valuation, metric lattice, sorting inequality, val-preserving map, outer part, monotone convergence classes, lattice closure. No other roadmap states them. ContinuousRankLatticesAndFiltrations §§1.1–1.2 state, for real-valued lattices, the special cases of 2.1, 2.2, 3.1 and 3.2; this roadmap is the owner of the general forms because it is the first to define isotone and positive valuations, and it cites those sections at each place. The Lean file restates `IsRealValuedLattice`, `IsContinuousRankLattice` and `rankDist` with the bodies of that roadmap's file (compared line by line: identical) in its own namespace, so no fully qualified name is declared twice. The pinned Tau Ceti and Mathlib have none of the 20 declarations (no modularity from a strictly monotone modular function, no closed-set lemma for codirected meets, no sorting inequality).

## Headline theorems and padding

Headlines of the README summary: the sorting inequality for rd and the pseudometric (2.2(b), (e)), the descent to the separation quotient (3.3), metric exactly for strict increase (3.1), modularity (3.2), limits exactly for completeness (4.1), monotone nets (4.2(a)), closed sublattices (5.3), extension from a dense sublattice (6.2), the union law (7.1(d)) and the bound by outer measure (7.2); with the completeness criterion 1.2. Each is stated in `Suggested.lean`; none is absent, none is stated through a stand-in beyond the form discussed in C01. One-tactic probe: none of the twelve theorems follows from one library lemma or by unfolding (the shortest, 3.2, needs four lattice identities and (V1) twice). The seven definitions are each used by a stated theorem. No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder; every declaration has a docstring.

## Verified sound

- Declarations read: 20 of 20, each against its README statement and against its elaborated type as recorded by the worker (no binder lost; I ran no Lean).
- Targets read: 18 sections, 55 lettered statements, with their routes.
- Checks tested: 56 of 56 recomputed; none false, none vacuous.
- Locators verified: 20 of 20 into LSABC26 (every file and declaration name of the locator paragraphs of 1.1–7.2, and the two files named under the downstream consumers); 5 of 5 into Loc10 (Definition 3, Lemma 4, its part 2, the attribution to Birkhoff before it, the term "valuation metric lattice" after it).
- Library names: the 37 Mathlib names that the supplier contracts give with a file (24 files) and the 7 Tau Ceti names (3 files), each found at the pin in that file; the 13 basic Mathlib names listed without a file (`PseudoMetricSpace` to `MeasureTheory.volume`) are standard and were not opened one by one (`zorn_ge_nonempty₀` is the dual generated from `zorn_le_nonempty₀` in `Order/Zorn.lean`; `IsClosed.sInf_mem` is in `Topology/Order/Monotone.lean` for complete linear orders, as 5.1 says).
- Sibling citations checked: 10 on needs lines (table above), 9 in remarks.
- Policy: the change is the package folder alone; no supplier addition is made and none is needed; no gap; no machine path, pull-request number or process narrative in the README or the Lean file.

## Not verifiable

- Birkhoff, Lattice Theory, Chapter X: named by Loc10 and by LSABC26 as the classical source of Layers 1–3; no legal copy, not cited by the roadmap, not read.
- Elaboration of `Suggested.lean`: not run in this pass; the elaborated types recorded for the 20 declarations were read instead.

## Source issues

- none

## For the human reviewers

- Scope: Layers 1 and 5–7 cite only LSABC26 (GitHub lsernau/abc-lean at 6b1a33c, machine-written, unrefereed); maintainers' decision 1 names the release it says it rewrites, whose texts held here lack these declarations.
- Scope: 3.3, 4.1, real exponents in 1.1–1.2, uniqueness in 6.2 and the general rate in 7.2 are marked in the README as the roadmap's own; no source states them. No cited author matches the pull request's author.
- Scope: the README's "Downstream consumers" names no roadmap of the repository; the uses it names are in LSABC26's RealFiltration and bundle files.
- Licence: the bodies of `SatisfiesSortingInequality` and `intervalOuterPart` in `Suggested.lean` agree with LSABC26 Basic.lean line 76–77 and OuterMeasure.lean line 44 up to the exponent's type and the restriction to [0, 1]; names differ; `sources.toml` records no licence for that repository.
- Scope: Loc10 is an arXiv preprint (1005.5155v1); its text names no journal. It carries only the terminology and the classical comparison of Layers 2 and 3.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8fa9c9215acb1f8c7bbd788c9752bb3c76e6b2be", "job": "RT-ContinuousRankLatticesAndFiltrationsPartIII~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
