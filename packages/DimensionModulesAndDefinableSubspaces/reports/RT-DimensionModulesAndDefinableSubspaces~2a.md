<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40760#issuecomment-7903115750 -->
Red team round 2 pass a (claude) of 524a24a

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: algebra (lattices of submodules, rank functions). All four headlines and the notions of submodule calculus, module of points, dimension module and labelled formula are carried only by LSABC26, a GitHub Lean repository (lsernau/abc-lean, 2026, unrefereed; eleven files read at its commit). Its README says it rewrites the Alpöge et al. release; decision 1 names that release's repository, not this one, so it is not applied. Li21 (J. Lond. Math. Soc. (2) 103, 2021, venue as the manifest gives it; arXiv v2 read) is a comparison only. No source author is the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 12 passages compared with 2 sources (the Summary's sentence on the two models, the definitions of 1.1, 2.1, 2.2, 6.1, 7.1–7.3 and 8.1, the statements of 4.3 and 8.5 with the Check "the order matters", the remark closing 2.4, and the docstrings of `CalculusData` and of the theorem of 8.5, against the module and declaration docstrings of Premodule.lean, Points.lean, Defs.lean, Continuity.lean, Hom.lean and Definable.lean of LSABC26; the Sylvester Check of 6.1 against Li21, Definition 2.2), none shared: the longest common run is six words, symbols included, in the statement of 8.5 (LSABC26, RM/Definable.lean, line 206 of its text), which the mathematics forces; the closest passage is the Summary's sentence on the two models beside LSABC26, RM/Premodule.lean, lines 51–53 of its text (the same three facts in the same order, longest shared run four words); largest share LSABC26, 30 of 31 locator paragraphs; contents compared with the reading order LSABC26 gives for its folder (RM/Premodule.lean, line 42 of its text: Premodule, Points, Defs, Operations, Products, Hom, Definable, Continuity, Dimension): independent (Layer 3 merges three files; Layer 4 merges Continuity and Dimension and stands before the maps and formulas, which the source reads first; Layer 5 and 6.2 have no counterpart file; the order of Layers 1, 2, 3 is forced by the needs of 2.1 on 1.1 and 1.3 and of 3.1 on 2.4).

**Research link:** dimension modules are the "rank modules" in which the Lean development LSABC26 (Sernau, with Claude, after Alpöge et al., 2026) computes (its RM/Defs.lean module docstring, read); each gives a Sylvester matrix rank function (Li 2021, Definition 2.2, read) and is a finite-mass system of mass one of ContinuousRankLatticesAndFiltrations (README 6.1, 6.2). No published result using the headlines is named.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline rests on an unrefereed Lean repository that is not one of the two developments the maintainers' decision names. This is round 2. All nine remarks of round 1 (two passes, no finding; five small corrections and three format notes after merging duplicates) are repaired at this head, and no repair introduced an error. I then read every line of `packages/DimensionModulesAndDefinableSubspaces/README.md` and `Suggested.lean` again, recomputed every statement, route and Check, opened every cited supplier section at the supplier's open head, every cited Mathlib declaration at the pin, and all eleven cited files of the source at its commit. Nothing false, vacuous or unowned was found; no statable headline is missing; nothing in `Suggested.lean` is padding. Accepted; one small correction and two format notes, none blocking.

Source independence: 12 passages compared with 2 sources (the Summary's sentence on the two models, the definitions of 1.1, 2.1, 2.2, 6.1, 7.1–7.3 and 8.1, the statements of 4.3 and 8.5 with the Check "the order matters", the remark closing 2.4, and the docstrings of `CalculusData` and of the theorem of 8.5, against the module and declaration docstrings of Premodule.lean, Points.lean, Defs.lean, Continuity.lean, Hom.lean and Definable.lean of LSABC26; the Sylvester Check of 6.1 against Li21, Definition 2.2), none shared: the longest common run is six words, symbols included, in the statement of 8.5 (LSABC26, RM/Definable.lean, line 206 of its text), which the mathematics forces; the closest passage is the Summary's sentence on the two models beside LSABC26, RM/Premodule.lean, lines 51–53 of its text (the same three facts in the same order, longest shared run four words); largest share LSABC26, 30 of 31 locator paragraphs; contents compared with the reading order LSABC26 gives for its folder (RM/Premodule.lean, line 42 of its text: Premodule, Points, Defs, Operations, Products, Hom, Definable, Continuity, Dimension): independent (Layer 3 merges three files; Layer 4 merges Continuity and Dimension and stands before the maps and formulas, which the source reads first; Layer 5 and 6.2 have no counterpart file; the order of Layers 1, 2, 3 is forced by the needs of 2.1 on 1.1 and 1.3 and of 3.1 on 2.4).

Research link: dimension modules are the "rank modules" in which the Lean development LSABC26 (Sernau, with Claude, after Alpöge et al., 2026) computes (its RM/Defs.lean module docstring, read); each gives a Sylvester matrix rank function (Li 2021, Definition 2.2, read) and is a finite-mass system of mass one of ContinuousRankLatticesAndFiltrations (README 6.1, 6.2). No published result using the headlines is named.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: algebra (lattices of submodules, rank functions). All four headlines and the notions of submodule calculus, module of points, dimension module and labelled formula are carried only by LSABC26, a GitHub Lean repository (lsernau/abc-lean, 2026, unrefereed; eleven files read at its commit). Its README says it rewrites the Alpöge et al. release; decision 1 names that release's repository, not this one, so it is not applied. Li21 (J. Lond. Math. Soc. (2) 103, 2021, venue as the manifest gives it; arXiv v2 read) is a comparison only. No source author is the pull request's author.

## Round 1 remarks at this head

Neither pass of round 1 raised a finding. Their small corrections and format notes, each checked against the text at this head:

| round 1 remark | repaired passage at this head | state | witness |
|---|---|---|---|
| pass a C01 and pass b C01: the universe of the module of points omits the universe of R | Conventions, "Rings and arities" (line 27): "Chains (2.2) range over all arities, objects and matrices over R, so the module of points lies in the largest of the universe of R, that universe and the universe above the arities." | repaired | agrees with `W : Type (max u w 1)` in the two existence theorems (R : Type 0, objects in Type 0: Type 1; R : Type 2: Type 2; objects in Type 3: Type 3). See N01 for the wording. |
| pass a C02 and pass b C03: the products of 3.2 are wider than those of the supplier | 5.1, third bullet (line 545): "the direct sums and powers of 3.2, and its products whose blocks all have one arity, are those of ContinuousRankLatticesAndFiltrations §9.2; a product of 3.2 with blocks of different arities is the intersection of the preimages of its factors under the block projections p_j"; contracts (line 989): "direct sums, products of factors of one arity, and powers" | repaired | supplier §9.2 has ∏_j A_j only for A_j ∈ Sub(ι), in Sub(ι × J); 𝔽₂³ split 1 + 2 with A₁ = 0, A₂ the diagonal: both descriptions give {(0, a, a)} |
| pass a C03: the Check on lattice words needs positive mass | 8.2, second Check (line 846): "In the dimension module of a finite-mass system of positive mass (6.2(b))" | repaired | mass 0 forces W = 0, and 1 = dim ⊤ ≤ dim ⊥ = 0 excludes a dimension module |
| pass a N01: "there" after another roadmap's section sign | 2.1, third Check (line 176): "by axiom (L3) of LatticeSystemsWithRealScalingAndPlaces §3.1" and "in LatticeSystemsWithRealScalingAndPlaces §3.2(b)" | repaired | (L3) is in §3.1 and the strict increase of ind in §3.2(b) at the supplier's head |
| pass a N02: forward references in Checks; axioms of 1.1 used without listing it | `*Needs:*` of 2.2, 2.3, 2.4, 3.2 and 6.2 now list §1.1, with the Dependencies sentences; 1.3 Check (line 142) "this Check looks ahead, and 1.3 itself uses neither section"; 4.2 (line 429) and 4.4 (line 477) likewise | repaired | the part about the Check of 5.1 was rightly not applied: "2.1, Checks" is an earlier section. The stated graph has no cycle (section check below). |
| pass b C02: the sentence on the pinned Tau Ceti omits its rank on lattices | "From Tau Ceti" (line 982) now names `TauCeti.RankDegree` (`TauCeti/Order/HarderNarasimhan/Basic.lean`) | repaired | at the pin: `rank : L → ℕ`, `rank_strictMono`, `rank_sup_add_rank_inf`; no matrices |
| pass b N01: two field names occur in the source | Conventions, "Sources" (line 45): "two field names of `LabelledFormula`, those of its type of variables and of the finiteness of that type, are also field names of the formula structure of LSABC26" | repaired | the source's formula structure has Var, Eqn, fintypeVar, fintypeEqn, label, eqn, out, onto; `Var` and `fintypeVar` coincide, the other eight field names of `LabelledFormula` do not |

No repair introduced a false sentence. `Suggested.lean` is unchanged since round 1.

## C01 — The Check "reduction modulo π is not exact" compares a map between calculi over two rings with a notion defined over one

In 7.3, an exact map is defined between strict calculi "over the same ring R" (line 741), while the reduction modulo π of the Checks of 7.1 and 7.2 goes from the field calculus of K, over the O-algebra K, to the field calculus of k. So the fourth Check of 7.3 (line 762) asserts that a map is not exact although, as the definitions stand, it is not a candidate for exactness, and a reader cannot tell which clause fails. The Check is true once both calculi are read over O (hom the matrices over O that map A into B, which again satisfies (P0)–(P6) and strictness): r keeps differences of values, and for A = K, t = (π), B = 0 one has r(A ∩ t⁻¹B) = 0 against rA ∩ t⁻¹rB = k, so r does not commute with relative preimages. Say so: "Read over O, reduction modulo π (7.2, Checks) keeps differences of values but is not exact: for A = K, t = (π) and B = 0 it sends A ∩ t⁻¹B to 0, while rA ∩ t⁻¹rB = k."

## N01 — "that universe" in the Conventions has no near antecedent

In "Rings and arities" (line 27), "the largest of the universe of R, that universe and the universe above the arities" means the universe of the objects, named a sentence earlier. Write "the universe of the objects".

## N02 — Three definitions of the Lean file stand under the heading of another layer

`CalculusData.IsLeastObject` and `IsGreatestObject` (README 3.4) and `systemCalculus` (5.3) stand under `## Layer 6`, and `CalculusData.IsBox` (3.2) under `## Layer 8`; their docstrings give the right sections. A word in the two headings ("with the definitions of Layers 3 and 5 they use") would do, or nothing.

## The pass: declarations of Suggested.lean

24 declarations read against their README statements and against their elaborated types (I ran no Lean myself). The file has no `variable` block; every binder is in the declaration's own signature and none is lost.

| declaration | section and context | instances tried and values on each side | result |
|---|---|---|---|
| `matrixAct` | Conventions; `[Fintype ι]` | body identical to the supplier's, token by token | sound |
| `CalculusData` | 1.1; `R : Type u`, objects in `Type w`, arities `Type` | field of K, A = K·(1, 1), B = 0: t = (1 −1) gives tA + B = 0, A ∩ t⁻¹B = A; t = (1 0) gives K and 0 | sound |
| `CalculusData.IsSubmoduleCalculus` | 1.1; finite arities | (P6) on the witness: 0 + 1 = 1 + 0 and 1 + 0 = 1 + 0; lattice calculus A = π⁻¹O, t = (π), B = πO: 0 + 0 = 1 + (−1); val = dim² at A = K², t = (1 0): 1 + 1 ≠ 4 + 0; zero ring: trivial calculus satisfies all | sound; zero, sum and scalar closure make hom the README's submodule |
| `CalculusData.objDist` | 1.2 | two lines of K²: 2·2 − 1 − 1 = 2; π^a O, π^b O: −2 min(a, b) + a + b = abs(a − b) | sound |
| `CalculusData.IsComplete` | 1.2; sequences | lattice calculus: integer distances, complete; dyadic: values 1/3 − 1/(3·4^n), Cauchy, no object of value 1/3 | sound; sequential completeness is completeness for a pseudometric |
| `CalculusData.IsStrict` | 2.1 | two-object calculus fails (a ≤ b, equal values, a ≠ b); field, ℤ/4, lattice calculi hold | sound |
| `CalculusData.IsRepresentation` | 2.4(b)–(e) | field calculus on W = K: four fields hold; two-object calculus on W = 0: only `injective` fails; W ⊕ W₀ with pts(A) ⊕ W₀^ι: four fields hold with pts(⊥) ≠ 0, so 6.2(a) is rightly existential | sound |
| `CalculusData.IsStrict.exists_isRepresentation` | 2.4 | chains carry arities (`Type`), objects (`Type w`), matrices (`Type u`): `max u w 1` as typed | sound |
| `CalculusData.relValue` | Conventions, 4.1 | rel(ℓ₁, ℓ₂) = 1 − 0; rel(ℓ₁, K²) = 0; rel(O, πO) = 0 − (−1) = 1; rel(πO, O) = 0 | sound |
| `CalculusData.IsStrict.relValue_le_sum_of_wellFounded` | 4.3; any representation, `WellFounded r` | s = ∅: 0 ≤ 0; K², X = {x₁ − x₂ ∈ ℓ}, 2 ≺ 1: 3 ≤ 2 + 1, empty relation: 3 ≤ 4; cycle 1 ≺ 2 ≺ 1 with X = K, B = D = Y = 0: hypotheses hold, 1 > 0, excluded by well-foundedness | sound; the route uses only `mem_homSet_iff` and `relPreimage_eq` of the representation |
| `CalculusData.IsLeastObject`, `IsGreatestObject` | 3.4 | field calculus: 0 and (K^n)^ι; lattice calculus, arity one: none; empty arity: the one object is both | sound |
| `CalculusData.IsDimensionModule` | 6.1 | normalised K^n and ℤ/4 (values 0, 1/2, 1) hold; K^n with dim, n ≥ 2: val ⊤ = n·#ι; trivial: val ⊤₁ = 0 ≠ 1; dyadic: not complete; zero ring: 1 = 0 ∈ hom(⊤, ⊥) gives 1 ≤ 0 | sound |
| `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsFiniteMassSystem` | supplier §§9.1, 10.1 | compared field by field with the supplier's Lean file at its head: identical | sound |
| `systemCalculus` | 5.3; real body | field system of K gives the field calculus of K; ⊤ = preimage of 0 under the zero matrix is an object | sound |
| `CalculusData.IsDimensionModule.exists_isFiniteMassSystem` | 6.2(a) | mass: ofReal(1 − 0) = 1; rank: ofReal(val A), val A ≥ 0; ℤ/4: rel(ℤ/4, 2ℤ/4) = 1/2; rel well defined on the range since pts is injective; preimages lie in the range because ⊤ exists | sound |
| `IsFiniteMassSystem.isDimensionModule_systemCalculus` | 6.2(b); `hm`, `mass_lt_top` | val ⊥ = 0/m = 0; val ⊤_ι = #ι·m/m = #ι (ι = ∅: 0); W = 0: mass 0, excluded by `hm` | sound |
| `LabelledFormula` | 8.1 | k = (1 1), p = (1 0): determinant of the stack −1; k = 0 with one equation over R ≠ 0: not surjective | sound |
| `CalculusData.IsBox` | 3.2(b) | 𝔽₂²: four boxes, the diagonal fails ((1, 1) in, (1, 0) out) | sound |
| `CalculusData.IsFormulaValue` | 8.2 | the formula above at U_a = 𝔽₂·(1, 0), U_b = 𝔽₂·(1, 1): value 0 = U_a ∩ U_b; ι = ∅: the one object | sound |
| `CalculusData.IsDefinableSubspace` | 8.3 | field calculus of K: all subspaces from ∅; 𝔽₂²: exactly the A × A; ℤ/4, arity one: 0, 2ℤ/4, ℤ/4 | sound |
| `CalculusData.IsStrict.exists_isFormulaValue_of_isDefinableSubspace` | 8.5; `IsLocalization M R` | ℚ over ℤ: ℚ·(1, 1/2) = p(ℚ × 0 × 0), p = [2 1 0; 1 0 1]; ℚ(√2) over ℤ: the line through (1, √2) is no value of a formula over ℤ, and ℚ(√2) is no localisation; submonoid containing 0: zero ring, one object per arity | sound |

Headline theorems of the README: representation (2.4), codimension count (4.3), dimension modules and finite-mass systems of mass one (6.2(a), (b), (c)), clearing denominators (8.5). All are stated except 6.2(c), which the module docstring names with the carrier that is missing (the module of points). Padding: none; the five theorems are the headlines and each of the nineteen definitions occurs in the statement of one of them.

## The pass: README targets

32 sections read with their routes and Checks. Each row gives what was recomputed.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 (a)–(d) | (P3) with tA + B replaced by B at A = K, t = (1), B = Y = 0, s = 1 | left true, right false; 1.1(d): t − t′ ∈ hom(A, B) ⊆ hom(A, t′A + B), so t ∈ hom(A, t′A + B) | sound | none |
| 1.2 (a)–(c) | triangle from (P6) at (A + B, 1, B + D); contraction at A = K, A′ = B = B′ = 0 and at two lines | val(A + D) + val B ≤ val(A + B) + val(B + D); 1 + 0 = 1 + 0; 0 + 0 ≤ 2 + 2 | sound | none |
| 1.3 | two-object calculus; J = ∅ | a and b both serve; any object of the empty arity serves | sound | none |
| 2.1 (a), (b) | the three uses of (P6) in (b) | val(jA + Y) ≥ val A + val Y − val(A ∩ t⁻¹B) = val Y − val B + val(tA + B) ≥ val S | sound | none |
| 2.1 Check, lattice systems | (P6) from the supplier's axioms | ind(tA + B) − ind B = rel(tA + B, B) = rel(A, t⁻¹B) = ind A − ind(A ∩ t⁻¹B); no ⊥: ind(shift_s A) = ind A + s·#ι is unbounded | sound | none |
| 2.2 (a), (b) | nonempty directed preorder; two incomparable points | the filter is `atTop`; `atTop` = ⊥, the filter here = {whole set} | sound | none |
| 2.3 (a)–(d) | t ∉ hom(A, B) on the cover S of Y_σ and A | t·a ∈ hom(S, B) would give t = t·a·j ∈ hom(A, B); trivial calculus: W = 0 | sound | none |
| 2.4 (a)–(e) | two-object calculus; zero ring | (b), (d), (e) hold, (c) fails; one object per arity | sound | none |
| 3.1–3.3 | 𝔽₂²; lattice pairs ≡ mod π; ℤ/4 | five subspaces, four boxes; (1, 1) in, (1, 0) out; 1A + 0 = ℤ/4, 2A + 0 = 2ℤ/4 | sound | none |
| 3.4 (a)–(d) | ⊥₁ and ⊤₁ only in arity one | a point of ⊥₁ lies in every U, so is null; w(σ)Y_σ + ⊤₁ ≤ ⊤₁ gives points(⊤₁) = W | sound | none |
| 3.5 (a)–(c) | ℤ/4, p = (2), t = q = (1) | (a): ℤ/4 = 2ℤ/4 + ℤ/4; (b): {2x : 2x + y = 0} = 2ℤ/4 = 2ℤ/4 ∩ ℤ/4 | sound | none |
| 4.1 (a)–(e) | dyadic calculus; lattice calculus, arity one | values ⌊4^n/3⌋/4^n = 1/3 − 1/(3·4^n), no object of value 1/3: supplier's (iii) fails; chain with values ℤ | sound | none |
| 4.2 (a), (b) | X = K², t = (1 0), C = K, B = 0; without hypothesis | 1 = 1; (a): 1 > 0; (b): 1 + 0 > 0 + 0 | sound | none |
| 4.3 | as for the Lean theorem; restriction to s ∖ {j} | (i) for k ∈ s ∖ {j} follows since t_j x ∈ B_j on X′ | sound | none |
| 4.4, 4.5 | K × K against 0 × 0; J = ∅ | 2 = 1 + 1; meet ⊤, 0 ≤ 0 | sound | none |
| 4.6 (a)–(e) | additivity from (P6) at (⊤_(ι⊔κ), π, ⊥_ι) and (⊤_κ, j, ⊥_(ι⊔κ)); A = K·(1, 1), t = (1 1); k = (1 −1), p = (1 0); t = (0); ℤ/4, t = (2) | (val ⊤ − val ⊥) additive; 1 = 1 + 0 or 0 + 1 by characteristic; 1 = 2 − 1; (e) fails: 1 ≠ 0 and 1/2 ≠ 0 | sound | none |
| 5.1–5.3 | axiom (iv); (P6) in 5.3; rel ≡ 0; K[x] | val(tA + D) − val D = val A − val(A ∩ t⁻¹D); rank(tA + B) − rank B = rel(A, A ∩ t⁻¹B) = rank A − rank(A ∩ t⁻¹B); not strict unless W = 0; mass ∞ | sound | none |
| 6.1 (a)–(c) and Checks | c_ι = 0 for #ι ≤ 1, else 1; Sylvester conditions | arity two: val ⊥ = 1, val ⊤ = 3; rk((2)) = 1/2 in ℤ/4; block-triangular: dim t⊤ ≥ dim B⊤ + dim A⊤ by rank–nullity for the projection | sound | none |
| 6.2 (a)–(c) | ℤ/4 as length/2; mass 0; rank of points(A) in (c) | dimension length/2; no dimension module; val₀(A) = rank A − rank 0 = rank A | sound | none |
| 7.1, 7.2 | reduction modulo π; orthogonal complement; A = K, t = (π), B = 0 | lax; 1 ∈ hom(0, K) but not hom(K, 0); both distances of 7.2(b) equal 1 | sound | none |
| 7.3 | doubling; A ↦ πA; A ↦ A × K^ι; fourth Check | exact, not onto for 𝔽₂; values fall by #ι; ⊥ ↦ 0 × K; reduction modulo π read over O: 0 against k | sound | C01 |
| 7.4 (a)–(c) | mass 1 → 2; reduction modulo π; supplier's five lax conditions | φ(0A) = 0 × K against 0, φ(A ∩ ker t) = 0 × K against 0; 0 against k; rank, ⊤, image and preimage inclusions and ⊕ each follow from (a) and 7.1(b), and conversely t(φA) ⊆ φ(tA) ⊆ φB | sound | none |
| 8.1, 8.2 | targets (e, e′, z, y); the formula ((1 1), (1 0)) | x from [k; p]x = (e, y), then x′ from [k′; p′]x′ = (e′, z − tpx); value {x₁ ∈ U_a : −x₁ ∈ U_b} = U_a ∩ U_b | sound | none |
| 8.3 (a), (b) | 𝔽₂²; ℤ/4 | t(A × A) + B × B = (tA + B) × (tA + B), A × A = t⊤; 0, 2ℤ/4, ℤ/4 | sound | none |
| 8.4 (a), (b) | u = σ(s)(−σ(k)x, z); φ : A ↦ A × 𝔽₂^ι, U_a = U_b = 0 | σ(k)u = −σ(k)x, σ(p)u = z, u ∈ Z^V ⊆ φX; both sides 0 × 𝔽₂; (b) fails for this φ: 0 × 𝔽₂ is no A × A | sound | none |
| 8.5 | as for the Lean theorem | (t′w + w′)(U) = (ct)A + B = tA + B with c a unit of R | sound | none |

## Supplier citations

None of the four suppliers is on main; each was read at the head of its open pull request, and all four are earlier in the merge order. With the four supplier READMEs placed beside this one, the content repository's reader resolves every supplier citation of the `*Needs:*` lines to the section named (for 4.1: ContinuousRankLatticesAndFiltrationsPartIII 2.1, 2.2, 3.1, 4.1 and ContinuousRankLatticesAndFiltrations 1.1, 1.3) and reads none of them as a section of this roadmap.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 (third Check) | LatticeSystemsWithRealScalingAndPlaces §3.1 | yes | yes | (L1)–(L7); (L3) closure under both operations |
| 2.1 (third Check) | LatticeSystemsWithRealScalingAndPlaces §3.2 | yes | yes | (a) the formula for ind; (b) strict increase and the shift formula |
| 2.1 (third Check) | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms (ii) and (iv) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII Conventions | yes | yes | isotone and positive valuations, metric lattices |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | (b), (d), (e) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (a), and (h) with the hypothesis 4.1(d) states |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes | yes | metric exactly when strictly increasing; (b) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §4.1 | yes | yes | real-valued exactly when the metric is complete; no ⊥ or ⊤ asked |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | conditions (i)–(iv) |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) |
| 4.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | (b) |
| 4.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | (d) |
| 5.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | |
| 5.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | direct sums, powers, products of factors of one arity, as 5.1 now says |
| 5.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms, completeness, strictness, completeness of δ |
| 5.3 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | |
| 5.3 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | monotonicity and triangle inequality of rel |
| 5.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity in every measured system, values in [0, ∞] |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (d) |
| 6.2 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms; no map of modules is part of one |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | finite-mass systems; contraction of rel under images and preimages |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | total rank card(ι)·mass; joins and meets |
| 6.2 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving morphisms; the Check on GL(V) |
| 7.4 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | |
| 7.4 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | |
| 7.4 | ContinuousRankLatticesAndFiltrations §12.4 | yes | yes | (a): the five conditions |
| 8.2 (second Check) | RealisationOfMatrixRankFunctionals §2.1 | yes | yes | lattice words |
| 8.2 (second Check) | RealisationOfMatrixRankFunctionals §2.3 | yes | yes | data (g; k; p), every g_j ∈ Λ, [k; p] right-invertible |
| 8.3 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | generated family; normal form with U_j ∈ 𝒰 ∪ {W} |

Dependency check, as run:

    depcheck: 55 roadmaps, 190 edges, 0 problem(s)

Section check, as run:

    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The package makes no supplier addition (its list of additions is empty), declares no gap, and the pull request changes nothing outside the package folder.

Ownership: searched the roadmaps on main and the open roadmap pull requests, by object, for submodule calculi, premodules, valued modules, rank or dimension modules, modules of points, relative preimages, positive primitive and labelled formulas, and for the names of `Suggested.lean`. The hits on main are other uses of the words (a "submodule calculation", "finite-projective-dimension modules", "labelled formulas" of an explicit reciprocity law); no roadmap states these objects, and no declaration shares a fully qualified name with one I could read. The restated supplier definitions carry this roadmap's namespace. DimensionModulesAndDefinableSubspacesPartII, named as the owner of completions and log volumes, is a package on the board at the design stage.

## Verified sound

- Declarations read: 24 of 24. Targets read: 32 sections of 8 layers, with the Conventions, the Scope and the supplier contracts.
- Locators verified: 31 of 31 locator paragraphs. For LSABC26 the eleven cited files were read at the commit, and each of the 177 declaration names the README attributes to a file occurs in that file. The attributions of generality hold: the source's codimension count takes a map into a linear order (RM/Continuity.lean, line 52 of its text), its clearing of denominators a fraction field and a rank module (RM/Definable.lean, line 208), its premodules live in fixed universes (RM/Premodule.lean, line 92), its exact maps are reductions that commute with relative preimages (RM/Hom.lean, line 22). Li21, Definition 2.2, is on the page printed 4 and has the four conditions the Check of 6.1 verifies.
- Checks tested: 84 of 84 recomputed; none false, none vacuous; one unclear about what it refers to (C01).
- Sibling citations checked: 30 rows above, and the roadmaps named in the Scope (VonNeumannAlgebras Layer 7, Equipments §§3.4 and 4.1, LogicAndDefinabilityInNumberTheory, AlgebraicCodingTheory among the completed roadmaps, LatticeSystemsWithRealScalingAndPlaces Layer 12, ContinuousRankLatticesAndFiltrations §§11.6 and 12.3, ContinuousRankLatticesAndFiltrationsPartIII §6.1) exist where cited and say what the Scope says of them.
- Mathlib: every declaration that "From Mathlib" cites with a file exists at the pin in that file; `Matrix.mulVec_surjective_iff_exists_right_inverse` has the hypotheses the Conventions give, `LipschitzWith.uncurry` gives the constant K + L used in 1.2(c), and `IsLocalization.exist_integer_multiples_of_finite` clears a finite family as 8.5 needs.
- The `*Needs:*` line of every section lists each section its statement and route use; forward references stand in Checks or remarks only and are marked.
- Policy: no `lemma`, `set_option`, `#eval`, placeholder, sorry'd data, pull-request number, process narrative, gap or machine path in either file; every backticked name of this roadmap in the README is declared in `Suggested.lean`, and every declaration is named in the README.

## Not verifiable

- The venue of Li21: the journal reference is the manifest's; I read the arXiv version only.
- Whether the release of Alpöge et al. itself contains submodule calculi or rank modules: only LSABC26 was read. The folder of LSABC26 that carries them is named New/Foundations, and its README says the theorems, the idea and the chain of steps are the release's.
- Elaboration: I ran no Lean; the statements were read as typed and against their elaborated types.

## Source issues

- none

## For the human reviewers

- **Scope.** The four headlines and the central notions (submodule calculus, module of points, dimension module, labelled formula) are stated only in LSABC26, the repository lsernau/abc-lean at commit 6b1a33c: unrefereed, and by its own README written by an AI.
- **Scope.** The README of LSABC26 says it rewrites the Lean proofs of the release of Alpöge et al., the development decision 1 names; whether that release carries these notions was not checked, so the decision was not applied.
- **Licence.** `CalculusData` with `IsSubmoduleCalculus`, `IsStrict`, `LabelledFormula` and `IsDefinableSubspace` of `Suggested.lean` follow the structures Premodule, ValuedModule, PPFormula and IsDefinableFrom of LSABC26 (RM/Premodule.lean, RM/Definable.lean) field for field under other names; the manifest gives Apache-2.0.
- **Not tested.** The venue of Li21 was not verified at the publisher.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "524a24ac6ec14c7843cf62fd208a33818c47ab9c", "job": "RT-DimensionModulesAndDefinableSubspaces~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
