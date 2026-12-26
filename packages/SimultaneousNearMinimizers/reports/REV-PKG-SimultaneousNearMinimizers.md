<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45983#issuecomment-8084006560 -->
Review (claude) of 5d10d79

Verdict: accepted

**Source independence:** 17 passages compared with 4 sources (11 Relation paragraphs against the two manuscripts, 4 docstrings and definitions against the library's files, 2 mentions against BK22), none reproduced; the longest shared run is 8 words, the clause on the countably saturated expansion in the Relation of 4.21 (OAI26BSD line 2221). Largest share OAI26lib, 24 of 53 source-key occurrences. Contents compared with OAI26lib: its files are Lean modules, and the 21 sections follow their import order, which the `*Needs:*` lines force along 1.1 → 1.8 → 2.12 → 3.13 → 3.14 → 4.19 → 4.21 (only 2.10 against 2.11, 3.14 against 3.15 and 4.16 against 4.17 are free); the sections are the filed ones, five of them merge two or three files, and the general forms of Layers 2–3 and the admissible clocks are the roadmap's own: independent. The manuscripts' sections do not map to the layers.

**Research link:** The headline 4.21 is the readiness input of the formal proofs accompanying OpenAI (2026), OAI26BSD and OAI26TSF; 2.12 is a quantitative form of OAI26BSD Lemma 3.27 behind its Theorem 3.26 (§3.3.2) and OAI26TSF Theorem 7.6 (§7.3.2). The convex inputs are Helly's and Carathéodory's theorems (Bárány–Kalai 2021, §1). Rests on the README's Relation paragraphs and those sources.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying selection and readiness. The field is convex geometry and mathematical nonstandard analysis. The lowest inputs meet pinned Carathéodory, Helly and separation APIs; the supplied manuscripts give the arithmetic applications. The additional affine forms use the same finite-dimensional images.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis, no unowned prerequisite and no departure from the filed text, and `Suggested.lean` elaborates with `sorry` as its only warning. Every route of the fifteen sampled sections was recomputed, every one of the 206 formal-library locators was found in the cached files, and the manuscript comparisons were read at their pages. There are three small corrections (the open pull request that defines ConvexAnalysisAndDuality §1.5 is to be named as a dependency; the unsigned supplier citations are to get their sign once the suppliers can be read by the section check; one Check sentence of 3.13 is to say "need not") and one format note, none blocking.

No findings.

## C01 — ConvexAnalysisAndDuality §1.5 exists only at the heads of open pull requests, and nothing in the package says which one must merge first

A reader who opens ConvexAnalysisAndDuality on main finds Layer 1 ending at 1.4 (Linear alternatives): the section "1.5 Alternatives for convex sets" that the Conventions, the route of 2.11 (README line 323), Scope and ownership (line 626) and the supplier contracts cite is added by the pull requests of SimultaneousFeasibilityOfPrices (pull request 8975) and SimultaneousFeasibilityOfPricesPartII (pull request 8496). I read §1.5 at both heads: its second statement is the strict separation of a compact convex `K ⊆ ι → ℝ`, `ι` finite and nonempty, with no point all of whose coordinates are ≤ 0, by a probability vector, which is exactly what 2.11 uses. Both roadmaps are earlier in the merge order, so the supply is sound; what is missing is the sentence. When the package is ported, its description (the merge-order paragraph) should name SimultaneousFeasibilityOfPrices as the pull request that must merge first.

One more fact for the port: the pull request of ActivationOfProjectedProductsPartII (pull request 8982) gives the same id 1.5 of ConvexAnalysisAndDuality to another section (Fourier–Motzkin elimination). The second of these to merge renumbers its addition and its citations; the citation here then follows the section titled "Alternatives for convex sets" to whatever id it takes. The `*Needs:*` line of 2.11 already cites it by layer and title, so only the four places that write "§1.5" would change.

## C02 — The `*Needs:*` lines and Dependencies paragraphs cite the four family suppliers without a section sign

On the `*Needs:*` lines of 1.1, 1.6, 2.11 and 4.16–4.21 and in the four Dependencies paragraphs, sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartV and GlobalAndLocalRegisters are written "HyperfiniteLengthCategories 1.1", "HyperfiniteLengthCategoriesPartV 1.2" and so on (31 citations), while the routes, the Conventions and the contracts write the same sections with "§". The section check does not read an unsigned id, and this roadmap has sections 1.1, 1.2 and 1.3 of its own, so nothing mechanical ties these ids to the suppliers. Today this costs nothing: the four suppliers are accepted designs on the board with no content pull request, so the signed form cannot be resolved by the check either; I resolved each of the 31 citations by hand in the suppliers' accepted designs (table under Verified sound), and I confirmed that the merge order does read the four edges (with the roadmap placed first in a test copy of the order, the dependency check moves it to "right after its last supplier GlobalAndLocalRegisters" and names the other three). When each supplier has a content pull request, its citations here should take the sign: `HyperfiniteLengthCategories §§1.1, 1.3, 2.4, 2.5, 3.6, 3.7 and 3.8`, and likewise for the others.

## C03 — The Check "Tiers go down, not up" of 3.13 says a response at tier n is "not" one at higher tiers, where "need not be" is meant

The last clause of that Check (README line 402) reads "a response at tier n is a response at all lower tiers and not at higher ones". Read literally this fails: the query bundle with no query and no menu is responded to at every tier by every ledger (it pins the empty set and has no menu), and so is any bundle all of whose menus are answered, since the tier enters only through the break witness. What the section proves, and what the Check's first half computes, is that responses persist downward because reach(k) ≤ reach(n) for k ≤ n, and that nothing gives persistence upward. Writing "and need not be one at higher tiers" makes the sentence say that.

## N01 — Two Mathlib names in the supplier contracts carry no file

`Equiv.sum_comp` (for §1.1(a)) and `Nat.ceil` (for §3.15) are listed under "From Mathlib" without the file that the other entries give. Both exist at the pin (the first is generated from `Equiv.prod_comp`).

## Verified sound

**Elaboration.** `lake env lean` on `packages/SimultaneousNearMinimizers/Suggested.lean`, run from the content checkout: three warnings, all "declaration uses `sorry`" (lines 108, 148, 227), nothing else. No `set_option`, no sorry'd data, no `example`, every declaration has a docstring, `theorem` throughout, four `Mathlib.*` imports that exist at the pin.

**One-tactic probe (all three sorried theorems).** On a copy, each `sorry` was replaced by `first | rfl | infer_instance | simp | tauto | aesop | exact?`: none of `ChallengeGame.exists_sparse_obstruction`, `exists_selection`, `exists_responseTree` closes. None restates a definition, mirrors a Check or treats a boundary case. The 19 definitions are each used by one of the three statements. No padding.

**Headline theorems.** From the Summary: the selection lemma (2.12(a), `exists_selection`, stated); the sparse obstruction (1.8(c), `ChallengeGame.exists_sparse_obstruction`, stated); local responses (3.14(a), `exists_responseTree`, stated); readiness (4.21, not stated, named in the module docstring with the reason). The reason holds at the pins: neither the pinned Mathlib nor the pinned Tau Ceti has a stage system, `horizonN`, the observers or the specification (searched by object: no file names them), and the four supplier roadmaps are board designs without Lean files.

**Signatures against the README.** The elaborated types of all 22 declarations were compared with their README statements. `Deduces` and `FeasibleThrough` keep only `{E}` because their bodies use no structure of `E`; nothing a statement needs is lost. `exists_selection` carries `IsCompact Ω`, `Convex ℝ Ω`, `IsLedger L`, `[Fintype I]`, `[Nonempty C]`, the budget, `2 * M < (1 + e) ^ T`, feasibility through `R ^ (7 + 20 * T)` and the deductions with `2 * R` cells, as 2.12(a) does; `exists_responseTree` carries the good clock, `IsLedger L`, `Base ⊆ L` and feasibility through `reach (r₀ + k)`, as 3.14(a). Every backticked name the README gives as its own (22) is declared.

**Downstream use.**

- Downstream use: readiness (4.21(b); the statement the filed text and the consumers InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervalsPartVIII and ExistenceOfInitialSquares name), 7 clauses: observer with fullness True → HyperfiniteLengthCategoriesPartV §1.2(a); fitting internal finite sets → PartV §1.1(b), (d); nearness on a fitting set s′ → PartV §1.2(b); window 1 < precision − x < ceiling → PartV §1.1(c); internal map p from menus to readers → HyperfiniteLengthCategories §3.6(a); Wins with factor 1 + precision^(−2) → PartV §1.1(c); the specification and ready → PartV §1.2(c), (d). Proof: 4.19(c), 4.20(c), 4.21(a) with the clock dial of 4.18(a).
- Downstream use: the selection lemma in the filed coordinate form (2.12(b)), 6 clauses: desk and ledger → 2.9(a), `IsLedger`; feasibility through n → `FeasibleThrough`; budget → `IsBudget`; coordinate queries → Mathlib `ContinuousLinearMap.proj` as a `ContinuousAffineMap`; deduction of the range with 2R cells → `Deduces`; comparison cells → `comparisonCell`. In a test file I derived 2.12(b) for `X → ℝ`, with the cells `{x | x (key i (a i)) ≤ (1 + e) * x (key i c)}`, from `exists_selection` in three lines (`obtain … := exists_selection hΩ hΩc hL (fun i c => coord (key i c)) hB hT hfeas (by simpa [coord] using hbox)`, then `simpa [comparisonCell, coord]`); it elaborates, and needs no hypothesis beyond those of the README.
- Downstream use: the two-stage transfer and the queue (4.17, cited by VerticalFluxReductionPartII), 4 clauses: representation at a stage → HyperfiniteLengthCategories §2.4(d); common upper bound of two stages → §1.3(e); transfer → §2.5; capture and the bound by budget → §1.1(c).

**Adversarial table** (sampled targets, headlines, and the remarks above).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) thinning | K = ∅; P = ½δ_0 + ½δ_2, f = id | K = ∅: one atom, mass 1. Second: a Dirac law in {0, 2} has mean 0 or 2 ≠ 1, so two atoms = #K + 1 | bound attained, Checks true | none |
| 1.1(c) product law | x_1 = ½δ_0 + ½δ_1, x_2 = ⅓δ_0 + ⅔δ_1; diagonal coupling; I = ∅ | weight of (1,1) = ⅓; diagonal: E[f] = 1 against ½ on the right side, product ½ = ½; I = ∅: Dirac law at the empty row. Iterating resampling over all i with y = x gives E_(joint x)[f] = E_(⊗x)[f], so the identity determines joint | Checks true; "joint = ⊗x" is forced | none |
| 1.2 game, claims | M = 2, e = ½, R = 64, row c₁ challenged by δ_(c₂); M = 1; (1,1,3,48), (1,1,3,47) | w = (2,1): 1.5·1 ≤ 2 claims; exchanged: 3 > 1; M = 1: inc = riv = 1 < 1 + e; 48 ≤ 48, 48 > 47 | direction and budget as stated | none |
| 1.2(c) | x, y agreeing off i | Q(x, i, c) integrates a function not depending on a_i; resampling gives E_(⊗x) = E_(⊗y) | identities hold | none |
| 1.3(a), (d) | mass of ξ_(t+1,i); D_0 = δ_a; constant table | 1 − E[q_t] + E[hit] = 1; mass of fl_(1,i) = 1 − E_(dense_0)[hit] + hit(i, a); bill(y, z) = z·Σ_(t<R) 1 = R·z; W_0 ≤ n·M, W_R ≥ 0 | as stated | none |
| 1.4(b), (c) | R = 2, K = ∅; B = 1 | supports ≤ #K + 2 = 2 ≤ (#K + 1)·R = 2; bill ≤ R·M ≤ R·(M + ½); at B = 1 chain R ≤ bill ≤ R, no contradiction | B < 1 needed, stated | none |
| 1.5(a) incidence (touched by 1.6, 1.7) | R = 48, b = 1152, b′ = 0, slots 0 and 2 | (b − b′)·2 = 2304 = 48²; ≡ 0 mod R², ≢ 0 mod R³ = 110592; in general the product is < R²·R in absolute value | modulus R³ needed, Check true | none |
| 1.6(a), (b) | diagonal panel; y ≡ ξ | E[off²] = R^(−4)·Σ_b cross(b, b) ≤ R²/R⁴ = 1/R²; E[off·w] ≤ (1/R)·M; sum over t < R and i of M/R = n·M; constant panel: off = 0, pool = dense_t | bounds hold | none |
| 1.7(b), (c) | k = H = 1, R = 2, n = 1 | d = 2, vw = (4·(2 + 4) + 1) = 25 ≤ 2⁷; rw = 2 + 64·25 + 1 = 1603 ≤ 2¹⁷; dw = 64·25 + 2·1603 = 4806 ≤ 2²⁰; 1 + 4·1603 = 6413 ≤ 2²⁰ | widths hold | none |
| 1.8(a)–(c), headline | algebra of the round; e = M = 1; n = 3, R = 48, T = 2 | (2 + e)nM ≤ eR/2 from 16nM ≤ eR; R(z + ½) + eR/2 = (1 + e)R(z/(1 + e) + ½); T = 1: 2 < 2 fails, T = 2: 2 < 4; 2·R^(1+20T) ≤ R^(2+20T); 48^42 ≈ 4·10^70 | holds | none |
| 1.8(d) | n = 3, R = 48, T = 1; n = 100, R = 1600 | Φ drops by log(1 + e) per move, Φ ∈ [0, n log M], after nT moves Φ < 0; 145³ = 3,048,625; 160001^100 ≈ 10^520 against 1600^42 ≈ 4·10^134 | holds | none |
| `exists_sparse_obstruction` | I = ∅; C = ∅; T = 0 | I = ∅: Σ over ∅ = 0 ≠ 1, no game; C = ∅: no rows, conclusion would fail, excluded by `[Nonempty C]`; T = 0: 2M < 1 false | hypotheses as needed | none |
| 2.9 | n = 0; Ω = [0,3] with [0,1], [1,2], [2,3] | feasible through 0 ⟺ Ω ≠ ∅ (proved by `simp` on `FeasibleThrough`, `Deduces` in a test file); [0,1] ∩ [2,3] = ∅: through 1, not 2 | Checks true | none |
| 2.10 | s = ∅; n = 0; Ω = [0,2], L = {[0,1], [1,2]} | s = ∅: L′ = L; n = 0: the only locus is Ω, u ∈ π(Ω); forced value v = 1 | holds; Mathlib `Convex.helly_theorem_compact'` asks T2 only of ℝ^s | none |
| 2.11 | segment (2,−1)–(−1,2); I = ∅ | π = (a, 1 − a): 3a − 1 > 0 and 2 − 3a > 0 ⟺ ⅓ < a < ⅔; I = ∅ with L ⊢_n false shows feasibility is needed | holds | none |
| 2.12(a), headline | cell count; I = ∅; all cells through one point; arbitrary topology on E | R + 2R·2R ≤ 5R² ≤ R⁵ for R ≥ 2 (20 ≤ 32); #d·R⁵ ≤ R^(7+20T); I = ∅: L itself, feasible through R; the route uses only images under continuous affine maps to ℝ^s, so no compatibility of topology and addition | holds in the stated generality | none |
| 2.12(c) | #I = 1, R = 16, T = 2 and 1; #I = 100, R = 1600 | 16⁵·17² = 303,038,464; 16⁵·17 = 17,825,792; 16^47 ≈ 3.9·10^56; 1600⁵·160001^200 ≈ 7·10^1056 against 1600^47 ≈ 3.9·10^150 | Check true | none |
| 3.13 | clock (1,1,2,1,16); bundle (∅, ∅); menu {−1, 5} | good: 16 ≤ 16, 16 ≥ 3, 2 < 4 (proved by `norm_num` in a test file); reach 16, 16^49, 16^2401; k + 1 ≤ S² for S ≥ 2; (∅, ∅) responded at every tier; {−1, 5}: not answered (−1 ≤ −2 false, 5 ≤ −2 false), broken by f = −1 | statements hold; last Check clause too strong as worded | C03 |
| 3.14(a), headline | k = 0; Ω = ∅ | F ≡ L, feasible through reach(r₀) ≥ r ≥ 3; Ω = ∅ makes the hypothesis false (the empty set of cells deduces False) | holds | none |
| 3.15 | sched(2, 16); bound in (b) | (¼, e², 64, 256, 16⁶): 16·256·7.389 ≈ 30265 ≤ 4,194,304; 2e² ≈ 14.78 < 1.25^64 ≈ 1.6·10⁶; 9 + 20⌈8p³⌉ < 29 + 160p³ ≤ 256p³ ≤ p¹¹ for p ≥ e (e⁸ ≈ 2981 ≥ 256); 16·(22kt + 7k) ≤ 464kt ≤ l | holds | none |
| 4.16 | values on run_p(A); W < N; A = {w} | −p, p − c·p, p − c; σ(f + g) = σ(f) + σ(g), σ(c) = c, σ(f) ≥ 0 for bounded f ≥ 0 on A, the support notion of PartV §1.1(a); union of n worlds of ≤ N tickets has ≤ nN ≤ W; W < N: empty cell | holds | none |
| 4.18 | levels; schedule at k = capacity, H = horizonN | tickets 32, worlds 32, readers 33, finite sets of readers 33, menus 34, pairs 34 by GlobalAndLocalRegisters §1.1(b); n = H^k = size, N = size², M = exp(precision) = ceiling, e = precision^(−2), bound exp(exp((17/16)·l)) = width | holds | none |
| 4.21 | break witness B; ρ = 10 with values 9 and 5 | B ⊇ origin feasible through reach(0 + capacity) starts a trail of reserve 0 (4.19(a)); its observer agrees with ω on s′ and leaves the window; 1 ≤ 1.01·5, 5 > 1.01·1 | holds; direction as in PartV | none |

**Library declarations opened at the pin** (file, found): `eq_pos_convex_span_of_mem_convexHull` (`Mathlib/Analysis/Convex/Caratheodory.lean`), `AffineIndependent.card_le_finrank_succ` (`Mathlib/LinearAlgebra/AffineSpace/FiniteDimensional.lean`), `Finset.prod_univ_sum` (`Mathlib/Algebra/BigOperators/Ring/Finset.lean`), `Fintype.piFinset` (`Mathlib/Data/Fintype/Pi.lean`), `ZMod` (`Mathlib/Data/ZMod/Defs.lean`), `IsCompact.inter_right`, `IsCompact.image` (`Mathlib/Topology/Compactness/Compact.lean`), `isCompact_Icc` (`Mathlib/Topology/Order/Compact.lean`), `ContinuousAffineMap` (`Mathlib/Topology/Algebra/ContinuousAffineMap.lean`), `Finsupp` (`Mathlib/Data/Finsupp/Defs.lean`), `Convex.helly_theorem_compact'` (`Mathlib/Analysis/Convex/Radon.lean`: a family of compact convex sets in a T2 space of finite dimension d, any at most d + 1 of which meet), `closedConvexHull`, `isClosed_closedConvexHull` (`Mathlib/Analysis/Convex/Topology.lean`), `LinearMap.exists_leftInverse_of_injective` (`Mathlib/LinearAlgebra/Basis/VectorSpace.lean`), `Real.add_one_le_exp` (`Mathlib/Analysis/Complex/Exponential.lean`), `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos` (`Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`), and Tau Ceti's `exists_forall_dual_pos_iff` (`TauCeti/Geometry/Convex/Cone/Alternative.lean`).

**Duplication audit.** Searched by object, on main and at the open heads: "feasible through", "challenge game", "resampling identity", "sparse obstruction": no match outside this roadmap; "near minimizer" only in unrelated variational texts. At the pins: no product of a family of finitely supported laws, no thinning statement, no feasibility through n. The Richter–Tchakaloff theorem of MultivariateMomentProblemsAndPositivstellensatze §5.1 is stated for integrable functions against a measure and gives at most dim V atoms; 1.1(b) is its finite-support form on the carrier of HyperfiniteLengthCategoriesPartII §4.10, with the comparison said in its Relation paragraph. The sampling theorem of ApproximateNashEquilibria §3.1 and countable saturation (NonstandardExtensionsAndTransfer §4.7(a), read in its board package) exist where cited and are comparisons only. The overlap facts: no other open pull request changes this roadmap, no cited id is dropped, no second copy; ConvexAnalysisAndDuality §1.5 is C01.

Overlap check: read SamplingFromExpandingNetsPartII, PressureLawsAndTaggedPacketsPartII, SimultaneousFeasibilityOfPricesPartII, RestrictionSpacesOfStations, SimultaneousFeasibilityOfPrices and FiniteLinearConstraintCertificates; the one shared object is the strict separation of a compact convex set from the closed negative orthant, owned by ConvexAnalysisAndDuality §1.5 (SimultaneousFeasibilityOfPrices says so in its scope and names this roadmap as its user); their clocks, queries, menus and trails are other objects under the same words, and nothing else is shared.

**Supplier-order audit.** Dependency check:

```
depcheck: 143 roadmaps, 713 edges, 0 problem(s)
```

Section check:

```
sections: 0 finding(s) against d16eb7115d11 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every section has a `*Needs:*` line; inside the roadmap each need points to an earlier section. The cross-roadmap citations of the `*Needs:*` lines, resolved in ConvexAnalysisAndDuality at the heads of the two open pull requests of C01 and, for the four family suppliers, in their accepted board designs (C02):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.10 | yes | yes | (a): finite-support measures, bind, images, densities, uniform laws; (e): nonnegative `Finsupp` weights |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.10 | yes | yes | (a): E(fg)² ≤ E(f²)·E(g²) |
| 2.11 | ConvexAnalysisAndDuality Layer 1 (alternatives for convex sets) | at open heads only | yes | second statement, hypotheses as used; C01 |
| 2.11 | HyperfiniteLengthCategoriesPartII 4.10 | yes | yes | (e): a probability vector as a probability on I |
| 4.16 | HyperfiniteLengthCategoriesPartV 1.1 | yes | yes | (a): worlds, readers, forms, support on a property |
| 4.17 | HyperfiniteLengthCategories 1.1 | yes | yes | (a) samples, trims, prefix; (c) plane-most properties, capture; (d) preorder |
| 4.17 | HyperfiniteLengthCategories 1.3 | yes | yes | (a) most worlds; (b) stages, first stage; (d) bound on z_j; (e) upper bounds |
| 4.17 | HyperfiniteLengthCategories 2.4 | yes | yes | (d) representation at a stage |
| 4.17 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer, quotation |
| 4.17 | HyperfiniteLengthCategories 3.6 | yes | yes | (e) idx |
| 4.17 | HyperfiniteLengthCategories 3.7 | yes | yes | arithmetic and order of ℕˢ |
| 4.17 | HyperfiniteLengthCategories 3.8 | yes | yes | (a) horizonN represented by max(idx, horizonCount(idx)) |
| 4.18 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer of 3.15(b) |
| 4.18 | HyperfiniteLengthCategories 3.7 | yes | yes | (c) exp, log, ceilings on ℝˢ |
| 4.18 | HyperfiniteLengthCategories 3.8 | yes | yes | (a) idx ≤ horizonN |
| 4.18 | HyperfiniteLengthCategories 4.13 | yes | yes | (b) std(n) < horizonN |
| 4.18 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | (a) the relation ≼_g |
| 4.18 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (a) H > 0 and 1 ≺ H, whence H > 2 |
| 4.18 | HyperfiniteLengthCategoriesPartV 1.1 | yes | yes | (b) fitting; (c) width, precision, ceiling |
| 4.18 | GlobalAndLocalRegisters 1.1 | yes | yes | (a)–(b): levels, multisets, injections, sets and maps raise the level by one |
| 4.19 | HyperfiniteLengthCategories 1.1 | yes | yes | (d) least plane stage, order |
| 4.19 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer of 3.14(b), 4.16(c) |
| 4.19 | HyperfiniteLengthCategories 3.6 | yes | yes | (a) internal maps; (e) idx |
| 4.19 | HyperfiniteLengthCategoriesPartV 1.1 | yes | yes | (c) parameter triples |
| 4.20 | HyperfiniteLengthCategories 1.1 | yes | yes | (d) common upper bound of plane stages |
| 4.20 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer |
| 4.20 | HyperfiniteLengthCategoriesPartV 1.1 | yes | yes | (a) support is monotone; (d) singletons and ∅ fit |
| 4.20 | HyperfiniteLengthCategoriesPartV 1.2 | yes | yes | (a) observers with a fullness |
| 4.21 | HyperfiniteLengthCategories 2.5 | yes | yes | (c) transfer of ∀∃ for the internal selector |
| 4.21 | HyperfiniteLengthCategories 3.6 | yes | yes | (a) internal maps |
| 4.21 | HyperfiniteLengthCategoriesPartV 1.1 | yes | yes | (c) window and Wins |
| 4.21 | HyperfiniteLengthCategoriesPartV 1.2 | yes | yes | (c) specification, (d) ready; that roadmap's scope leaves the proof to this one |

No upward citation, no cycle, no gap; `additions.json` is empty and the package needs no addition.

**Sources: the seeded sample.** The 27 files of `EllipticRank/Particle` and `RankCircuits/NSA/ShelfQueue.lean` of OAI26lib were read in the cache. A script checked all 206 declaration names the README's sections cite against the files they are cited in: all are declared there. None of the 28 files contains `sorry`, `axiom` or `native_decide`, as the Conventions say. Statements compared for the sampled sections: 1.1 (`thin`, `partial_joint`, `resample`, `supported`), 1.2 (`Budget`, `Game`, `Box`, `incur`, `rival`, `eval_Q`, `eq_Q`, `incur_joint`), 1.3 and 1.4 (`can_zero`, `finish`), 1.6, 1.7, 1.8 (`step`, `many_rounds`, `obstruct`: exponents 20, 1 + 20T, 2 + 20T as stated), 2.9 (`Ded`, `Viable`, `gather`, `fail`, `fail_one`), 2.10 (`pin`: (#s + 1)·n), 2.11 (`separate`, private `orthant`), 3.14 (`tree`), 3.15 (`schedule`, `schedule_ok`, `scheduled`: ⌈8p³⌉, n·n, n⁶, 1000k, 17/16), 4.16 (`clamp`, `run`, `desk`, `filterCell`, `realizes`, `holds`, `base`, `honored`, `feasible`), 4.18 (`size`, `dial`, `size_bound`, `horizon`, `window`, level 34, `bundle_below` with n·n), 4.21 (`witness`, `Trail.spec`, `Oracle.ready` with no hypothesis). In each the library proves the coordinate form with the README's hypotheses; the library's `Game` asks both tasks and candidates nonempty, as 1.2(b) does.

The manuscripts at their pages (printed numbers read from the running heads): OAI26BSD §3.3.2 on p. 45 (line 2197), Definition 3.25, Theorem 3.26, (3.9) and Lemma 3.27 on p. 46 (lines 2203–2248), with T = ⌈10 log(2M)/ε⌉ and log R ≥ C·T·log(rnM/ε); strict separation, Brouwer and AP = BP on p. 47 (lines 2255, 2285–2286), random finite measures with second-moment bounds (line 2294), moves along a dependence on p. 48 (line 2351), the proof of Theorem 3.26 on pp. 49–50 (lines 2363–2419) with the prescription of a cost outside [1, M] (line 2390). OAI26TSF §7.3.2, Definition 7.5 and Theorem 7.6 on p. 130 (lines 6433–6451), R_(j+1) = ⌊√R_j⌋, Helly and the ultrapower on p. 131 (lines 6466–6485). BK22 §1 is the section on the theorems of Helly, Carathéodory and Radon (line 14). Every Relation paragraph says what these pages say. No locator was flagged as unverified by the author.

Source independence: 17 passages compared with 4 sources (11 Relation paragraphs against the two manuscripts, 4 docstrings and definitions against the library's files, 2 mentions against BK22), none reproduced; the longest shared run is 8 words, the clause on the countably saturated expansion in the Relation of 4.21 (OAI26BSD line 2221). Largest share OAI26lib, 24 of 53 source-key occurrences. Contents compared with OAI26lib: its files are Lean modules, and the 21 sections follow their import order, which the `*Needs:*` lines force along 1.1 → 1.8 → 2.12 → 3.13 → 3.14 → 4.19 → 4.21 (only 2.10 against 2.11, 3.14 against 3.15 and 4.16 against 4.17 are free); the sections are the filed ones, five of them merge two or three files, and the general forms of Layers 2–3 and the admissible clocks are the roadmap's own: independent. The manuscripts' sections do not map to the layers.

Research link: The headline 4.21 is the readiness input of the formal proofs accompanying OpenAI (2026), OAI26BSD and OAI26TSF; 2.12 is a quantitative form of OAI26BSD Lemma 3.27 behind its Theorem 3.26 (§3.3.2) and OAI26TSF Theorem 7.6 (§7.3.2). The convex inputs are Helly's and Carathéodory's theorems (Bárány–Kalai 2021, §1). Rests on the README's Relation paragraphs and those sources.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying selection and readiness. The field is convex geometry and mathematical nonstandard analysis. The lowest inputs meet pinned Carathéodory, Helly and separation APIs; the supplied manuscripts give the arithmetic applications. The additional affine forms use the same finite-dimensional images.

**Other checks.** `metadata.toml` has `topic = "math.MG"` and `core = true`, right for convex geometry. The Summary opens with the three end goals and the roadmaps between, as the filed text gives them. No machine path, pull-request number or process word in the README, the Lean file or the manifest; the manifest records all four cited works.

Filed text: 21 sections compared, with the preamble, the end goal and the sources; departures: none. Notes on three rows: the filed citation in §11 of the addition to ConvexAnalysisAndDuality written in SimultaneousFeasibilityOfPrices §16 follows that text to the name it has now, ConvexAnalysisAndDuality §1.5 (board issue 41572, §11; C01); the filed coordinate statements of §§9–14 and the filed statements of §§19–21 at the collection's triple stay as targets (2.9(d), 2.10(b), 2.11(b), 2.12(b), 3.13(d), 3.14(b), 4.19(c), 4.20(c), 4.21(b)) beside the general forms; the filed statuses (T1, proved in the collection's Lean development) are carried on every section.

## Not verifiable

- The formal library was read as text; nothing of it was built, so "proved with a closed term" rests on the absence of `sorry`, `axiom` and `native_decide` in the 28 files and on reading the statements.
- The journal publication of BK22 (Bull. Amer. Math. Soc. 59, 2022), which the manifest and the References give, is not stated in the arXiv text I read; the roadmap cites the arXiv version by section, which I checked.
- The four family suppliers were read in their accepted board designs; a later package of one of them may renumber or reword a cited clause.
- Automatic checks set aside as false positives: the four cross-roadmap citations reported as found nowhere (the suppliers are accepted board designs, where each section exists); the three Lean names reported as occurring nowhere (`ChallengeGame.InRange`, `ChallengeGame.riv`, `ChallengeGame.exists_sparse_obstruction` are declared in `Suggested.lean`); the two declarations reported as having lost binders (`Deduces`, `FeasibleThrough` use no structure of `E`).

## Source issues

- none

## For the human reviewers

- Licence: `Clock` in `packages/SimultaneousNearMinimizers/Suggested.lean` has the name and the field names (e, M, T, N, r) of `Clock` in openai/math, `lean/OAI/NumberTheory/EllipticRank/Particle/Clock.lean` (Apache-2.0), and `Clock.reach` the body of its `Clock.span`.
- Licence: `exists_selection` and `exists_responseTree` have the hypothesis order and conclusion shape of `picks` (`Particle/Picks.lean`) and `tree` (`Particle/Tree.lean`) of the same repository, on another carrier.
- Not tested by the gates: four suppliers (HyperfiniteLengthCategories, its Parts II and V, GlobalAndLocalRegisters) are accepted board designs with no content pull request; their 31 citations were resolved by hand (C02).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5d10d7934d44e8e20501d9fa31f69a88224d1364", "job": "REV-PKG-SimultaneousNearMinimizers", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
