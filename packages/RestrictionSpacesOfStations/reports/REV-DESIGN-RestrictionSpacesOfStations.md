<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45063#issuecomment-8073386368 -->
Review (claude) of 1cfda7c

Verdict: needs_changes

**Source independence:** 12 passages compared with 4 sources, one close paraphrase (C03), none copied; largest share OAI26lib, named on the Locators line of all 19 sections (the two manuscripts on 12); contents compared with the library's folders (Square, Glaze, HX, Lens, Flow; EllipticRank HX, QBar): independent, since Layer 1 draws on Square, Glaze and Lens, Layer 3 on Lens and EllipticRank/HX, and the manuscript's order (§7.5.5, §10.2.1, §16.1) is not the layers'.

**Research link:** the vocabulary of the restriction spaces of OpenAI (2026), *Finiteness of Tate–Shafarevich groups* §16.1, recalled in OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture* §3.4.1, whose formal assemblies use the family's headline; from the README's Summary and OAI26TSF §§7.5.5, 10.2.1, 16.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics test fails (two unrefereed OpenAI preprints and their library) and is met for what the OpenAI library carries, verified file by file; field: number theory and lattice theory; no cited author matches the pull request's; the three classical additions rest on Mathlib and Conrad's notes.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) HyperfiniteLengthCategories and its Parts II and III, which supply every section of Layers 1 (from 1.5), 2, 3 and 5, have no roadmap text and are not in the merge order

   Sixty-two items on the `*Needs:*` lines cite these three roadmaps, and the routes cite about forty of their clauses by letter. On the board each of the three is a filed target with its triage and nothing else: no design, no package, no open roadmap pull request, no line in the merge order. A roadmap may consume Mathlib, Tau Ceti, roadmaps on main, roadmaps earlier in the merge order and new roadmaps in open pull requests; these are none of those, so nothing orders this roadmap after them and no reader can open the sections it cites.

   How I know: the section check is clean only because the citations are written bare (`HyperfiniteLengthCategoriesPartIII 3.12`). On a test copy with the sign restored in those citations the same check gives 62 lines of the form `UNRESOLVED: … HyperfiniteLengthCategories §2.4: no roadmap has that name` (10 for Part I, 13 for Part II, 39 for Part III, on the lines of 1.5–1.7, 2.8–2.10, 3.11–3.13 and 5.17–5.19), and the dependency check places the roadmap after SimultaneousArithmeticRealizationPartII, with no edge to the three.

   The mathematics of the citations is not in doubt: I read the clauses used against the filed texts of the three roadmaps (Part III §§1, 7, 8, 9, 12, 13, 14, 15, 17; Part II §§2, 9, 12) and each states what the route takes from it, for example the weight axioms `w ≥ 0`, `w(ker(U, f)) + w(f(U)) ≤ w(U)`, `w(U × V) ≤ w(U) + w(V)` behind 5.19(d), and "U ≤ V with dim V ≤ dim U gives U = V" behind 2.9(a).

   The smallest change is one of order, not of text: the designs of the three roadmaps are accepted and placed in the merge order before this one; the README then cites them with the sign (`HyperfiniteLengthCategoriesPartIII §§3.12 and 3.14`), and the sentence of the Conventions that says these roadmaps "are written without the section sign" goes. If this design is to be accepted first, a human has to decide that (see the last section).

2. **F02** (P2) The citations of SimultaneousArithmeticRealizationPartII on the Needs lines of 4.14, 4.15 and 4.16 carry no section sign, and this roadmap has sections 1.1 and 1.2 of its own

   The lines read `SimultaneousArithmeticRealizationPartII 1.1; SimultaneousArithmeticRealizationPartII 1.2` (Needs of 4.14, lines 483, 508 and 528, and the Dependencies paragraph of Layer 4, line 543). The repository's tools read an id with no sign as possibly this roadmap's own and drop it when a section of that number exists; here 1.1 (sizes) and 1.2 (clearing prices) exist, so the edge to the supplier is lost and the merge order built from these lines does not place Layer 4 after it.

   The reason the design gives for the bare form (Conventions, "The family's suppliers") no longer holds for this supplier: SimultaneousArithmeticRealizationPartII is in the merge order and has an open pull request that adds its folder. I tested the repair: with the sign restored on a test copy, the section check lists that pull request among the heads it read and reports no unresolved line for it. I read §1.1 and §1.2 at that head: §1.1(a) budgets, (b) the preorder with `0 ≤ x` and Dom giving `≤`, (c) packets, (d) good flows with the clauses fresh, pack and grade, (e) packing with `p̄ ≤ x`, `ent p̄ = ent x` and height at most a budget; §1.2(d) blocks and rows with ent, δ, rank and budgets multiplied by #I. They state what 4.14(b), (e), 4.15(a)–(c) and 4.16(b) use.

   The change: write `SimultaneousArithmeticRealizationPartII §§1.1 and 1.2` (or `§1.1` on the line of 4.16) on those four lines, and take this roadmap out of the "four roadmaps" of the Conventions sentence.

3. **F03** (P2) Clauses (c) and (d) of 4.14 are stated for every flow, and their first identity fails for a flow that does not satisfy the flow laws

   Clause (b) opens "Under the flow laws"; (c) and (d) do not, and the Layer's opening makes the flow laws a named hypothesis, not a standing one. An implementer who states `gap_m(x, 0) = ent x` or `gap_m ≥ 0` for an arbitrary flow states something false.

   The instance: a flow all of whose costs are the constant 1 (it violates `Q(v, s, 0) = 0`). Rank does not depend on the representative, `ent(x) = 1` for every deck, including `0 = point(0)`, so `gap_m(x, 0) = 2·1 − 1 − 1 = 0`, while `ent x = 1`. The supplier confirms the hypothesis from both sides: PressureLawsAndTaggedPacketsPartV §1.2 defines rank and ent only for a flow that satisfies the laws, and in the collection's library every lemma of this clause and of (d) (OAI26lib RC/Flow/Rebate.lean, gap_zero, gap_mono, gap_nonneg, gap_prod, gap_block, gap_map_inj, gap_change, charge_change, gap_grade) stands under the instance of the laws declared just before them.

   The change: open (c) and (d) with "Under the flow laws:", keeping the parenthesis of (c) for the one comparison that uses only the preorder; and say in (a) that rank and ent are those of PressureLawsAndTaggedPacketsPartV §1.2, defined there under the flow laws. With the hypothesis the instance above is excluded, and I recomputed the clauses (table below).

4. **F04** (P2) The two statements this roadmap plans for another owner, 1.1(c) and 1.4(b), are clauses of sections 1.1 and 1.4, not sections of their own

   The plan records the row-sum size of a matrix over a number field and the comparison of coordinates with conjugates as statements whose home is another roadmap and which this roadmap states itself. Such a statement stands in a section of its own that says where it belongs, so that it can be cited, scheduled and recorded as one unit; as clauses, they share the Needs line, the status and the Checks of 1.1 and 1.4, and 1.1(a)–(b) depend on 1.1(c) inside one section, which no dependency line shows (the plan has the edges `1.1 → 1.1c` and `1.4 → 1.4b`, the README has none).

   The change: give each a section at the end of Layer 1 with the next free minor ids (1.20 and 1.21), holding the statement, its route, its Needs line and the sentence on where the filed text places it; keep 1.1(c) and 1.4(b) as one line each that cites the new section, so that citations "through §1 and §4" stay valid; add the new sections to the Needs lines of 1.1 and 1.4 and to the two `gaps` entries of the plan.

**Summary.** The design carries the filed text section by section and its mathematics held up under recomputation, but four points block it. Three of its family suppliers (HyperfiniteLengthCategories and its Parts II and III) have no text and no place in the merge order; the citations of SimultaneousArithmeticRealizationPartII are written without the section sign although this roadmap has sections 1.1 and 1.2 of its own; clauses (c) and (d) of 4.14 omit the flow laws they need; and the two statements planned in this roadmap for another owner are clauses, not sections. There are four small corrections and one format note, none blocking.

## C01 — The Check of 1.4 titled "The factor 2 in the last bound is needed" shows only that a factor above 1 is needed in the Hartley step

The instance `x = 1 + i` gives `har = 2 > √2 = |σ(x)|`, which rules out the constant 1; but the route's own identity `har_σ(y)² + har_σ̄(y)² = 2|σ(y)|²` gives `|har_σ(y)| ≤ √2·|σ(y)|`, so √2 would do, and at this instance the final bound holds with the factor 1 as well (`|c_τ| = 1 ≤ 2·e⁰·√2`). A title such as "A constant 1 fails in the Hartley step" says what was computed.

## C02 — The last bullet of 1.4(b) presents the regular representation as something to construct, and Mathlib has it

"Defines an injective homomorphism of ℚ-algebras R : K → M_d(ℚ)" is Mathlib `Algebra.leftMulMatrix` with `Algebra.leftMulMatrix_injective` (same convention: the (j, k) entry is the j-th coordinate of `a·ω_k`), and the Scope section says it is "cited, not restated". The bullet would say that R is Mathlib's map and state only what is new: the bound on its entries and the integrality criterion.

## C03 — One comparison sentence of 2.9 follows the manuscript's two sentences clause by clause

The sentence after "Comparison: M1 Definition 3.29" ("reduction on a bar of width u multiplies length by u, and a subdivided bar gives an exact sequence, with the suffix as a subobject … and the prefix as a quotient") tracks OAI26BSD lines 2460–2461 in order, with seven consecutive words shared. It is short and attributed, so I do not hold the design for it; written in the roadmap's own terms it would read, for example: "there a bar of width u scales lengths by u, and cutting a bar in two gives a short exact sequence whose sub is the later piece; here the later piece is ρ_t(U)."

## C04 — The Needs line of 2.9 lists ClassicalArithmeticCompletion §§3.4 and 3.41 and the planned section, which only the comparison and the Checks use

No clause of 2.9(a)–(d) and no step of its route uses them: the routes rest on 2.8 and on the family's suppliers. As written, an implementer of 2.9 waits for a section that does not exist yet. Mark the three items on the line as used by the classical comparison and the Checks only.

## N01 — The README speaks of "the filed text" in four places (Conventions, 1.1, 1.4, Scope and ownership)

A reader of the roadmap has no filed text; "the family's numbering" or "the other parts of the family" says the same without the process word.

## Verified sound

**Checks run.** Dependency check: "RestrictionSpacesOfStations is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartII"; "depcheck: 136 roadmaps, 666 edges, 0 problem(s)"; no UPWARD or CYCLE line. Section check on the README as written: heads read for PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartV; "sections: 0 finding(s) … (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)". On the test copy with signs: 62 UNRESOLVED lines, all for the three roadmaps of R01, none for SimultaneousArithmeticRealizationPartII. This lane does not elaborate Lean, and a design has no `Suggested.lean`.

**Adversarial pass** (sampled targets, headline theorems, targets of the findings; values computed by me).

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) product law | A = (1, i), B = (1, 1)ᵀ over ℚ(i) | N(AB) = √2, rowHt 0.347; right side log 2 + 0 = 0.693 | holds | none |
| 1.1(b) sum law | A = B = (1) over ℚ | 0.693 ≤ 0 + 1; without the constant 0.693 ≤ 0 fails | constant needed | none |
| 1.2(b) sum of cleared matrices | identity (ab)(A + B) = b(aA) + a(bB); A = B = (1/2), a = b = 2 | rowHt((4)) = 1.386 ≤ 0.693 + 0.693 + 1 | holds | none |
| 1.2 Check, rowPrice((1/2)) | b ∈ 2ℤ ∖ 0 | least logHouse(b) = log 2, rowHt(bA) = 0 at b = 2: price log 2 > rowHt = 0 | holds | none |
| 1.2(c) empty family | α = ∅ | every real qualifies, sInf = 0 by `Real.sInf_of_not_bddBelow` | hypothesis needed | none |
| 1.3(c) product guard | expanded the identity: d²AB − d⌊dAB⌉ − dA⌊dB⌉ + ⌊dA⌉⌊dB⌉ − d²AB + dA⌊dB⌉; d = 1, A = B = (1/2) | equals ⌊dA⌉⌊dB⌉ − d⌊dAB⌉; value 1·1 − 0 = 1, weight 1 ≤ e³ | holds | none |
| 1.3 rounding | 1/2, −1/2 | 1 and 0; Mathlib `round_eq_zero_iff`: zero exactly on [−1/2, 1/2) | holds | none |
| 1.4(a) | y = 1 + i; kit of ℚ(i) | har² + har̄² = 4 + 0 = 2·2; H² = 2·1 so H′ = H/2; scaleCost = 2 + 2 log 2 = 3.386 | holds; √2 suffices | C01 |
| 1.4(b) | ℚ(i), ω = (1, i) | det Ω = −2i, Ω⁻¹ = [[1/2, 1/2], [−i/2, i/2]], norms 2 and 1; R(i) = [[0, −1], [1, 0]], bound 2 ≥ 1 | holds | C02 |
| 1.4 locators, d = 6 | s = scaleCost ≥ 2 | 11s² ≤ s⁶ iff s⁴ ≥ 11; 16 ≥ 11 | holds | none |
| 1.5 | num p = 2; ℚ(i) | log 2 = 0.693 ∈ [0.5, 2]; d = −4, rd = log 2, Ram only at 2 | holds | none |
| 1.6(b) | (1, 2), t = 1 and t = 3 | t = 1: ν = 0.5, self = 0.5298 ∈ [0.25, 2]; t = 3: μ = 2.079, ν = 1.5, self = 4.769 ∈ [2.25, 18] | holds | none |
| 1.6(c) | cell (1.2, 1.8), t = 1 | μ_s = 0.4055, ν_s = 0.2778; 0.487 ≤ 0.6 ≤ 0.730; 0.333 ≤ 0.4055 ≤ 0.5 | holds | none |
| 1.6(d) | a ≤ l < r ≤ b | r ≤ b ≤ 2a ≤ 2l, so the restriction is a stamp | holds | none |
| 1.7 | dg = 2, one lane | ent = 2N, area = 2N²; (h, r, bar, primes, primes) meets the five roof clauses once u < r | holds | none |
| 2.8(a), (d) | ℤ/p³, ρ₁ = p | pull(⊤, 1, 0) = Ker₁ of length 1 = 3 − leak(pX, 0) = 3 − 2; 1 + 2 = 3 | holds | none |
| 2.9(a) | (ℤ/p³)², t = 1 | X[p] = p²X, length 2 on both sides; depth = min(1, 3)·2 | holds | none |
| 2.9(b) concavity | the minimiser argument; ℤ/p ⊕ ℤ/p³ | φ(y) ≤ φ(2y − a) ≤ 2φ(y) forces φ(y) ≥ 0; depths 0, 2, 3, 4, 4; at (0, 1, 3): 4 ≤ 6 | holds | none |
| 2.9(d) one time | algebra; ℤ/p ⊕ ℤ/p⁵ | (B − t)sm − (s − t)Bm = t(B − s)m; ℓ = 6, ℓ(pM) = 4 ≥ 4 but p³M ≠ 0 | holds; ρ_B(U) = 0 needed | none |
| 2.10(c), (f) | (x, y) ↦ x on (ℤ/p²)²; ℤ/p³ → ℤ/p³/p | kernel free (2, 1), image free (2, 1); U ⊓ ker = pX = ρ₁X, image ℤ/p free (1, 1) | holds | none |
| 3.11(d) | i < j; a = b | product e_(x_i) − e_(x_i) − e_(x_(i−1)) + e_(x_(i−1)) = 0; a = b forces 0 = 1, the empty family in the zero ring | holds | none |
| 3.13(c) | retraction; zero arrow | w(U) = w(g(f(U))) ≤ w(f(U)) ≤ w(U); dim 0 = 0 < dim U | holds | none |
| 4.14(c) first identity | flow with all costs 1 | gap_m(x, 0) = 0, ent x = 1 | fails without the flow laws | R03 |
| 4.14(c) last inequality | rearranged | ent x + ent(z + m·y) ≤ ent(x + m·y) + ent(z + flip x); the second form of PartV §1.2(e) at (flip x, z, m·y) | holds under the laws | none |
| 4.14(d), 4.15(c) | summed the four bounds of the route | ht k′ + ht y/#I + rebate + (S + mass)·gap_2m + 2Sδ; library b_grade: b (m + m) (S + r.mass) x + 2 * S * x.defect | constants agree | none |
| 4.15(b) | S = 0; point decks; I empty | b⁰ = 0; b(point a) = 0; block(x, ∅) = 0 and b(0) = 0 = 0·b(x) | holds | none |
| 4.16 Check | point(5), fresh deck on {0, 1} | point(a) ≤ x by translation invariance (supplier's own Check); 5 ∉ {0, 1} | holds | none |
| 5.17 Checks | labels ∅, ρ = id; D = 0 | dim pull = dim(U ⊓ V) = dim U − leak(U, V); grading is rank–nullity; free bar of length 0 has dim 0 | holds | none |
| 5.18(b), (c) | p ∉ labels; products | both sides 0; dim red(U × V) = D(dim U + dim V) = dim(red U × red V) | holds | none |
| 5.19(b) rebate term | algebra | D(leak(fU, V) + dim V) − leak(f red U, red V) − D dim V | as stated | none |
| 5.19(d) | dim² on two lines of a plane | grading a² + b² ≤ (a + b)² holds, product axiom fails, 0 + 4 > 1 + 1 | product axiom needed | none |
| Planned §3.68 (iii), (iv) | algebra; ℤ/p ⊕ ℤ/p⁵; Baer on S = R/π^B | (B − 1)sm − (s − 1)Bm = (B − s)m so d_M(1) = m; a map π^jS → S lands in ann(π^(B−j)) = π^jS | holds | none |

**Planned additions, reviewed as statements.** The torsion-length section for ClassicalArithmeticCompletion: that roadmap is on main and active; its Layer 3 ("polynomial and matrix arithmetic") ends at §3.67, no heading or sentence there names 3.68, no open pull request and no board plan adds a section to that layer; §3.41 (structure theorem in invariant-factor form) and §3.4 (uniqueness, whose route counts the dimensions of `π^(i−1)T/π^iT`) are there; the statement is for every principal ideal domain and prime element; no roadmap on main or open states torsion lengths or type (B^m) (searched by object); the README lists it under its supplier as a section the package adds. The two statements planned in this roadmap: R04.

**Library declarations opened at the pin.** Mathlib: `NumberField.house_mul_le` (NumberTheory/NumberField/House.lean), `Matrix.linfty_opNorm_def`, `Matrix.linfty_opNNNorm_mul`, `Matrix.linfty_opNorm_mulVec` (Analysis/Matrix/Normed.lean), `IsLocalization.exist_integer_multiples_of_finite` (RingTheory/Localization/Integer.lean), `Real.sInf_of_not_bddBelow` (Algebra/Order/Archimedean/Real/Basic.lean), `round_eq_zero_iff`, `abs_sub_round`, `round_two_inv`, `round_neg_two_inv` (Algebra/Order/Round.lean), `Algebra.discr_not_zero_of_basis`, `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two` (RingTheory/Discriminant.lean), `Algebra.leftMulMatrix_injective` (LinearAlgebra/Matrix/ToLin.lean), `NumberField.house.basis_repr_norm_le_const_mul_house`, `NumberField.inverse_basisMatrix_mulVec_eq_repr`, `NumberField.Embeddings.card`, `Real.log_le_self`, `Real.one_sub_inv_le_log_of_pos`, `Real.log_two_gt_d9`, `IsIdempotentElem.one_sub`, `CompleteOrthogonalIdempotents`, `Submodule.gc_map_comap`, `Module.Baer.injective`, `Module.free_of_flat_of_isLocalRing`. Tau Ceti: `Matrix.mulHeight` (NumberTheory/Height/Matrix.lean), `TauCeti.house_eq_numberField_house` (NumberTheory/Height/House.lean). All exist.

**Cross-roadmap citations resolved.** PressureLawsAndTaggedPackets Conventions (Arch K, R_K, bands, har_σ), §1.7, §1.8 (with `Q(v, 0, exact read of f at depth d) ≤ d·ent(f)`), §1.10 (the Hartley coordinates identify K ⊗ ℝ with ℝ^(Arch K)); PressureLawsAndTaggedPacketsPartV §1.1(a)–(c), §1.2(a)–(f); PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8; SimultaneousArithmeticRealizationPartII §§1.1 and 1.2 (R02); ClassicalArithmeticCompletion §§3.4 and 3.41; GraphConnectivityAndFlows §4.1; SlopesOfHermitianVectorBundles §§1.4 and 1.5; UnboundedOperators §1.5; ArithmeticStatisticsPartIV §3.3. Each exists and states what it is cited for.

**Sources, the seeded sample.** For the fifteen sampled targets and the four others, every declaration named on a Locators line is in the file named (23 library files, every name listed). Statements compared with the library in full for 5.17 (QBar, QGauge: the fields are the clauses of (a) and (b)), 4.14 (Rebate.lean) and 4.15 (Height.lean: Quote, b, b_grade). Manuscript locators read at the page: OAI26TSF §7.5.5 and Definition 7.52 (p. 160), §10.2.1 (p. 277), Definition 10.13 and the height requirements (p. 279), Definitions 10.19 (p. 282), 10.20 (p. 283), 16.1.2 and Definition 16.2 (p. 437), Definition 16.3 (p. 438); OAI26BSD §3.4.1 and Definition 3.29 (pp. 50–51), Definition 3.30 (p. 51); Con25PID Theorem 5.7 (p. 16), Example 5.32 (p. 23). The comparisons the README draws (cost with the factor 1/n over integral matrices; the band cap in [0.54, 0.58]; nt integral; the two height requirements; separation with rebate) say what the manuscripts say.

Downstream use: the kernel inequality 4.15(c) (the Summary's third headline), 9 clauses: good flow → SimultaneousArithmeticRealizationPartII §1.1(d); request and mass → PressureLawsAndTaggedPackets §1.7 and 4.14(a); full deck, δ → PressureLawsAndTaggedPacketsPartV §1.2; kernel, charge, gap → 4.14(a); quotes and b → 4.15(a); budgets and blocks → SimultaneousArithmeticRealizationPartII §§1.1(a), 1.2(d); map → PressureLawsAndTaggedPacketsPartV §1.1(c).

Downstream use: the definition of a gauge 5.17(b) (what GlobalAndLocalRegisters and VerticalFluxReductionPartII are said to use), 8 clauses: scale, R_G → HyperfiniteLengthCategoriesPartII §§1.2, 2.6 (R01); length categories, zones, ker, image, dim, leak → HyperfiniteLengthCategoriesPartIII §§2.4, 2.6–2.8 (R01); rolling action → 2.8(a); free bar → 2.9; a zone as an object → HyperfiniteLengthCategoriesPartIII §3.14(a) (R01); light labels and the residue sum → HyperfiniteLengthCategoriesPartII §4.12 (R01); weight → HyperfiniteLengthCategoriesPartIII §4.17 (R01); reduction data → 5.17(a).

Downstream use: the one-time criterion for free bars 2.9(d) (the Summary's second headline), 4 clauses: ρ_t on subobjects → 2.8(b); dim → HyperfiniteLengthCategoriesPartIII §3.9 (R01); concavity → 2.9(b), through a maximum of a legal map, HyperfiniteLengthCategoriesPartII §3.9(c) (R01); Free → 2.9.

Overlap check: read SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIV, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartV, ActivationOfProjectedProducts; nothing shared (the kit of PressureLawsAndTaggedPacketsPartIV is another object, as the Conventions say; no roadmap on main is close).

Source independence: 12 passages compared with 4 sources, one close paraphrase (C03), none copied; largest share OAI26lib, named on the Locators line of all 19 sections (the two manuscripts on 12); contents compared with the library's folders (Square, Glaze, HX, Lens, Flow; EllipticRank HX, QBar): independent, since Layer 1 draws on Square, Glaze and Lens, Layer 3 on Lens and EllipticRank/HX, and the manuscript's order (§7.5.5, §10.2.1, §16.1) is not the layers'.

Research link: the vocabulary of the restriction spaces of OpenAI (2026), *Finiteness of Tate–Shafarevich groups* §16.1, recalled in OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture* §3.4.1, whose formal assemblies use the family's headline; from the README's Summary and OAI26TSF §§7.5.5, 10.2.1, 16.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics test fails (two unrefereed OpenAI preprints and their library) and is met for what the OpenAI library carries, verified file by file; field: number theory and lattice theory; no cited author matches the pull request's; the three classical additions rest on Mathlib and Conrad's notes.

Filed text: 19 sections and the three additions compared; departures: none (the two additions filed for the roadmap on linear forms in logarithms are stated here because that roadmap may not be cited as a supplier, and the third is placed at the end of its layer; R03 concerns a hypothesis the filed text, board issue 41560, §14(c)–(d), omits as well).

## Not verifiable

- HyperfiniteLengthCategories (Part I) §§2.4, 2.5, 3.6, 3.7 and HyperfiniteLengthCategoriesPartII §§1.1, 2.6, 4.12 clause by clause: no roadmap text exists; I compared the clauses named in R01 with those roadmaps' filed texts and did not open the remaining ones.
- That the library's proof of Calibrates has the cost stated in the Locators of 1.4: I checked the arithmetic of the bound, not the library's file for it.
- Elaboration: not available in this lane.

## Source issues

- none

## For the human reviewers

- **Order of acceptance.** HyperfiniteLengthCategories and its Parts II and III are filed targets with triage only (no design, not in the merge order); this design has 62 citations of their sections. Whether it may be accepted before theirs is a decision on order (R01).
- **A roadmap that may not be cited.** The filed text cites the roadmap on linear forms in logarithms (on main) for the house and asks it for two additions; that roadmap is on the list never to be cited, so the design states both additions itself (1.1(c), 1.4(b)) and names it only by description.
- **Licence.** The sources are the openai/math repository (Apache-2.0 by its LICENSE file; machine-written, unrefereed); the roadmap restates the library's definitions under the library's own names in plain type.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1cfda7ca589bb00c3180f5ce50c387bd6a929e7a", "job": "REV-DESIGN-RestrictionSpacesOfStations", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
