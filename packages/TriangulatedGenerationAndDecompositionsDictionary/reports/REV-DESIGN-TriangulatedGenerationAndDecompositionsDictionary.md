<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36198#issuecomment-7773603902 -->
Review (claude) of ea254e3

Verdict: needs_changes

**Source independence:** 12 passages compared with 9 sources (Neeman2026, KuznetsovLunts2015, Kuznetsov2008, Kuznetsov2014, DimitrovHaidenKatzarkovKontsevich2014, Krah2024, AiharaIyama2012, GorchinskiyOrlov2013, FarguesScholze2021), none shared beyond what the mathematics forces; largest share Kuznetsov2014, 11 of 80 source citations; contents compared with Kuznetsov2014: independent (its §1.1 reminder and §3 on resolutions fall in Layers 2, 3 and 5 among nine layers ordered by their Needs lines).

**Research link:** The notions are those of Kuznetsov–Shinder 2025 (Kuznetsov components, crepant categorical resolutions), Krah 2024 and Gorchinskiy–Orlov 2013 (phantoms), Neeman 2026 (approximability), Fargues–Scholze 2021 (infinite decompositions), Dimitrov–Haiden–Katzarkov–Kontsevich 2014 (entropy) and Ganatra–Pardon–Shende 2024 (generation); rests on the README's sources, each read.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The triangle inequality of 8.1(ii) is false, or undefined, when `E₂ = 0` and `E₃ ≠ 0`

   An implementer who states 8.1(ii) with values in `[0, ∞]` as written gets a false theorem, because the right side is `0 · ∞`. The README's own Checks give the instance. In `D^b(k)` take `E₁ = E₃ = k` and `E₂ = 0`. The definition (line 886) gives `δ_t(k, 0) = 0` by the empty tower, the last Check gives `δ_t(0, k) = ∞`, and the second Check gives `δ_t(k, k) = 1`. So (ii) reads `1 ≤ 0 · ∞`, which is false with Mathlib's `0 * ⊤ = 0` on `ENNReal` and has no meaning otherwise. The concatenation proof only produces a tower when `δ_t(E₂, E₃)` is finite.

   The source has the same gap (DimitrovHaidenKatzarkovKontsevich2014 Prop 2.2(a), line 178, states it for all objects). The smallest change: in 8.1(ii), state the first inequality "when `δ_t(E₂, E₃) < ∞`" (or fix the convention `0 · ∞ = ∞` in the definition), and add the instance above as a negative-control Check. On the instance the repaired statement makes no claim, as it should. The use in (iii) is unaffected: all factors there are finite.

2. **F02** (P2) The Layer 3 Example uses a Mukai bundle in genus 7 and 9, where the cited sections define none

   A reader who follows the citation for `D^b(coh X) = ⟨A_X, O_X, U^∨⟩` with `g ∈ {4, 6, 7, 8, 9, 10, 12}` (Layer 3 Examples, line 539, and the 3.2 Needs line) finds no object `U` for `g = 7, 9`. MinimalModelProgramDictionary §7.4 at its head defines a Mukai bundle only "of even genus", of rank 2; so does KuznetsovShinder2025 Def 1.2 (line 103, "even genus", rank 2 in eq. (5)). The list of genera is that of KuznetsovShinder2025 p. 2 (line 48), which recalls an earlier result and points to Def 1.2 loosely; in genus 7 and 9 the bundles have other ranks and are defined in neither text.

   The smallest change: restrict the Example to even genus `g ∈ {4, 6, 8, 10, 12}` (general when `g = 4`), which is what both citations cover and what the paper's own theorems use (`g = 2d + 2`, line 12). Tested on `g = 7`: no longer asserted.

3. **F03** (P2) Tilting objects of a triangulated category have two owners: 6.1 here and §T0.0a of the open revision of TiltingTheory

   "Owned here" lists "presilting, silting, pretilting and tilting classes, subcategories and objects" (line 1022), and 6.1 defines a tilting object by `Hom(M, Σⁿ M) = 0` for `n ≠ 0` and `thick⟨M⟩ = T`. The open revision of RepresentationTheory/TiltingTheory (pull request 6445, README §T0.0a "Tilting objects in a triangulated category") defines `IsTiltingObject T` by the same two conditions, with the same reference to Aihara–Iyama Def 2.1(b, c), and builds its API there. Whichever merges second restates the other; an object with two owners is a design defect whatever the order. Silting and presilting are not affected: TiltingTheory's scope excludes silting on main and at that head.

   The smallest change that leaves one owner: remove "pretilting and tilting … objects" from "Owned here"; in 6.1 keep silting and presilting as the owned notions and state tilting only through fact (ii), "a silting `M` with `Hom(M, Σⁿ M′) = 0` for `n < 0`", as the comparison with TiltingTheory; and in "Narrower or neighbouring forms elsewhere" say that tilting objects of a triangulated category are TiltingTheory's subject. The Checks that use tilting (the ring `A`, `P₂ ⊕ ΣP₁`, the classical tilting module) stay as they are. If the author prefers to keep the definition here, the alternative is to say so to the maintainers and have the TiltingTheory revision cite 6.1; the two texts cannot both own it.

**Summary.** The design is careful and almost everything checked holds: all 23 sources were read at their locators, every cited library declaration exists at the pins, and every supplier section resolves. Changes are needed for three findings: the submultiplicativity of complexity in 8.1(ii) fails at `E₂ = 0`; the Layer 3 Example uses a Mukai bundle in genus 7 and 9 that the cited supplier section defines only in even genus; and tilting objects of a triangulated category have a second owner in the open revision of TiltingTheory. There are four small corrections and one format note, none blocking.

## C01 — KuznetsovLunts2015 Defs 1.1 and 1.3 are the cocomplete form, not the definition of 5.1

5.1 says "These are … KuznetsovLunts2015 Defs 1.1 and 1.3". Def 1.3 there (line 121) is for a cocomplete compactly generated `T` with `π*: D(Y) → T`, `π_*π* = id`, both functors commuting with sums, and `π_*(T^c) ⊆ D^b(coh Y)`; Def 1.1 is smoothness of a DG category. The pair `(D, D₀)` form of 5.1 is what that definition gives on compact objects. Say so in one clause, so that a reader does not look for `D₀` there.

## C02 — Fargues–Scholze use "infinite semiorthogonal decomposition" without defining it, and Cor V.2.3 does not concern `j_♮`

2.3 says "FarguesScholze2021 call this an infinite semiorthogonal decomposition (Thm I.5.1(i), Thm V.0.1(i))". Both statements (lines 825, 6450) use the phrase "via excision triangles" with no definition: the data and the two conditions of 2.3 are this roadmap's formalisation, and the text should say that. In the next sentence, Cor V.2.3 (line 6641) is invariance of `D_ét(U, Λ)` under base change to `Spa C`; it says nothing about the left adjoint of restriction. Prop VII.7.3 and its proof (lines 10585–10604) do support the sentence; drop V.2.3 from it or say what it is cited for.

## C03 — 2.2 announces the octahedral axiom "for (iv)", but (iii) uses it

The proof route of 2.2(iii) ends "compose by the octahedral axiom" (line 354), while the lead-in (line 341) reserves the axiom for (iv). Write "for (iii) and (iv)".

## C04 — The Summary's exceptional-collection headline uses K₀(T) without "essentially small"

The Summary states that `[E₁], …, [E_n]` is a basis of `K₀(T)` under Hom-finiteness alone; 3.1(iv) assumes `T` essentially small, as `TauCeti.TriangulatedK0` requires. Add the two words, as the semiorthogonal headline already does.

## N01 — In References, "Defs 3.1–3.4, Remark 3.3" for Kuznetsov2008 counts a Remark inside a range of definitions; "Defs 3.1, 3.2, 3.4, Remark 3.3" is what the text holds.

## Questions for the author

- 9.1 Remark: "A cohomologically unital A∞ category is quasi-equivalent to a strictly unital one" carries no locator and no hypothesis on the coefficients. Over a field this is standard; GanatraPardonShende2024 work over more general coefficients under cofibrancy assumptions. Which statement is meant, and where is it proved? I could not check it in the cited texts.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 levels, (i) | `{k}` in `D^b(mod k[ε])`; `𝒢 = ∅`; Mathlib definition | `triangEnvelopeIter P n = ((shift closure).binaryProductsClosure.retractClosure.extensionProductIter n).retractClosure`, `extensionProductIter n = (P ⋆ ·)^[n] P`: `n + 1` factors, right-nested like `coprod_(n+1) = coprod₁ ⋆ coprod_n`; `k[ε] ∈ ⟨k⟩₂ ∖ ⟨k⟩₁`; for ∅ the Mathlib class is empty, `⟨∅⟩₁ = {0}` | holds; nonemptiness needed | none |
| 1.1 (iii), (v) | `m = 0`; `A` finite | `{0} ⋆ X` = iso closure of `X`; `Coprod({k})` in `D(k)` with `[A, B] = [0, 0]` is degree-0 complexes, `Σk ∉` | holds | none |
| 1.2 Rouquier dimension | `D^b(mod k)`; `D^b(mod k[ε])`; `{0}`; `T = 0` | 0; upper bound from `0 → εX → X → X/εX → 0`, both ends sums of shifts of `k`; `X_n` has cohomology `k` in two degrees `n − 1` apart, a proper summand would be a shift of the non-perfect `k`, so infinitely many indecomposables up to shift: dimension 1; `∞`; 0 (Rouquier2008 Def 3.1 also takes `d ≥ 0`) | holds | none |
| 2.1 definition, (i), (iii) | quiver `1 → 2`; `n = 2`; `A₁ = A₂` | `Hom(P₁, P₂) = (P₂)₁ = 0`, `Hom(P₂, P₁) = (P₁)₂ = k`: only `⟨⟨P₂⟩, ⟨P₁⟩⟩`; for `n = 2` the tower is a triangle `a₂ → X → a₁`, `X ∈ A₂ ⋆ A₁`, `A₁ = A₂^⊥`; two towers of `k` without (a) | holds | none |
| 2.1 (v) K₀ | quiver | `[P₂] = (0, 1)`, `[P₁] = (1, 1)`, determinant −1 | holds | none |
| 2.2 (i)–(iv) | `⟨P₂⟩`; `Perf(ℤ) ⊂ D(ℤ)`; `m = 2` in (iii) | `X → b` zero forces `Σ⁻¹b` a summand of `a` with projection in `Hom(A, A^⊥) = 0`; `Perf(ℤ)^⊥ = 0`, `⊕_ℕ ℤ` not perfect; in (iii) `c ∈ A₁^⊥ ∩ A₂^⊥` since `Hom(A₂, a₁) = 0`, fibre in `A₂ ⋆ A₁` by the octahedron | holds | C03 |
| 2.3 | `∏_ℕ D(k)`; two strata; largest element | finitely supported subcategory has the same restrictions and misses `(k, k, …)`; `Hom(l C_U, ker r_U) = Hom(C_U, r_U ker r_U) = 0` and `l(C_U)^⊥ = ker r_U`; `Iᵒᵖ` has an initial object | holds | C02 |
| 3.1 | quiver; `k[ε]`; ℍ; ℙⁿ; (v), (vi) | `End(k[ε]) = k[ε]`; `Ext¹(k, k) = k`; `H^m(O(d)) = 0` for `−n ≤ d ≤ −1`; an extension `F` lies in `^⊥T = 0`; rank `n + 1 > n` | holds | C04 |
| 3.2 | `()`; `(P₂)`; `(P₁)` | `T`; `{M : M₂ acyclic} = tri⟨S₁⟩`; `{M : M₁ acyclic} = tri⟨P₂⟩` | holds | R02 (Example) |
| 4.1 | `tri⟨E⟩`; 0; `Y = Spec k`; Krah's surface | `K₀ = ℤ`; excluded by "nonzero object"; `thick⟨a ⊗ O⟩ = A`; Hodge numbers 1 + 11 + 1 = 13 = rank `K₀` | holds | none |
| 5.1 | `(D, id, id)`; `D̃ = 0`; proper `p` with `Rp_*O = O` | crepant; forces `F ≅ π_*π*F = 0`; unit iso on perfect `F` by the projection formula; at `F = O` crepancy gives `p^!O ≅ O` | holds | C01 |
| 6.1 | `A`, `A ⊕ ΣA`; `P₂ ⊕ ΣP₁`; `k[ε]`; `k × k` | `Hom(ΣA, ΣA) = A ≠ 0` at `n = 1`; `Hom(ΣP₁, ΣⁿP₂) = Ext^(n−1)(P₁, P₂) = 0` for `n ≥ 1`, `Hom(P₂, P₁) = k` at `n = −1`; `thick⟨k[ε]⟩ ∌ k`; `thick⟨k × 0⟩ ∌ 0 × k` | holds | R03 (ownership) |
| 7.1 | `D(R)`; `{0}`; (i) swindle; Mathlib `TStructure` | aisle `D^(≤0)`, orthogonal `{H^(−n) = 0, n ≥ 0} = D^(≥1)`; `(0, T)`; `X ⊕ W ≅ W`, `X` = cone of `W → X ⊕ W`; `le_shift` lowers the index, `zero'` pairs `le 0` with `ge 1`; the Tau Ceti swindle assumes `IsTriangulatedClosed₁` | holds | none |
| 7.2 | `D(R)`, `A = 1`; `A′ ≥ A` | `ΣR ∈ D^(≤0)`, `Hom(Σ⁻¹R, F) = H¹(F) = 0`, cone of `P → F` has `H^(≥0) = 0`; `Hom(Σ^(−A′)G, F) = Hom(Σ^(−A)G, Σ^(A′−A)F) = 0` | holds; agrees with Neeman2026 Def 0.25 | none |
| 7.3 | `H⁰` on `Perf(R)`; `⊕_(i ≤ 0) Hⁱ` on `Perf(k)` | `H(Σʲk) = k` iff `j ≥ 0`: locally finite, not finite; on the opposite category the shift is `Σ⁻¹` and vanishing for `i ≪ 0` fails | holds; agrees with Def 0.1, Remark 0.3 | none |
| 8.1 definition, (ii), (iii) | `D^b(k)`; `E₂ = 0`; zero functor; `T ≠ 0`, `F = id` | `δ_t(k, E) = Σ dim Hⁿ(E) e^(−nt)`; `δ_t(k, 0) = 0`, `δ_t(0, k) = ∞`, `δ_t(k, k) = 1`: `1 ≤ 0 · ∞`; `−∞`; `δ₀(G, G) = 1` | (ii) fails at `E₂ = 0` | R01 |
| 9.1 | `{k}`; `{k ⊕ Σk}` | generates; Euler characteristic 0 on everything built, `χ(k) = 1`, `k` a summand | holds | none |
| Conventions: ⋆ order, decomposition order | `P₁ ∈ {P₂} ⋆ {S₁}`; Hamann–Hansen–Scholze | `Hom(S₁, P₁) = 0` would split `P₂ ≅ P₁ ⊕ ΣS₁`; `CT_(P∗)` is the right adjoint of `Eis_(P!)` (line 91), so `Hom(D_Eis, D_cusp) = 0` and the order here is `⟨D_cusp, D_Eis⟩` | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1, 2.3 | MotivicHomotopyAndCobordismDictionary §6.5(ii) | yes (open head) | yes | `hC` pretriangulated with the octahedral axiom |
| 2.2, 7.1 | TensorTriangularGeometryDictionary §5.2 | yes (open head) | yes | Bousfield = thick with right adjoint, on any triangulated `T`; (ii) has the triangle form; D(ℤ) control is there |
| 7.1 | TensorTriangularGeometryDictionary §5.3(ii) | yes | yes | `R` a `Σ^(±1)`-closed set of compacts |
| 7.2 | TensorTriangularGeometryDictionary §5.1 | yes | yes | compactness read in abelian groups |
| 7.1 | MotivicHomotopyAndCobordismDictionary §6.5(iv)–(v) | yes | yes | Check only |
| 2.3 | EnhancedDerivedSheaves §§E0.4, E0.5, E0.7, E1.3, E5:presentability.2 | yes (main) | yes | headings and items read |
| 2.3 Remark | VStackSheavesAndLisseCategories §VS4.3 | yes (main) | yes | item VS4.4 inside it |
| 3.1 | StratifiedAlgebras §S7.4 | yes (main, under RepresentationTheory) | yes | division rings, `Ext^p(E_i, E_j) = 0` for `i > j`, fullness by triangulated generation |
| 3.1, 3.2, 4.1, 5.1 | SchemeAndStackFoundations §§2.6, 2.18, 2.19, 2.20 | yes (main) | yes | — |
| 3.2 | MinimalModelProgramDictionary §§7.2, 7.4 | yes (open head) | not for `g = 7, 9` | R02 |
| 5.1 Remark | MinimalModelProgramDictionary §1.1 | yes | yes | crepant: `K_Y = f^*K_X` |
| 4.1, 5.1, 9.1 | DGAInfinity §§5.2, 5.4, 5.5, 8.1, 9.1 | yes (main) | yes | §8.1 includes Hochschild homology of DG and A∞ categories |
| 6.1 | TiltingTheory §T2.1 | yes (main, same at the open revision) | yes | finite projective dimension, finite `add T`-coresolution |

Dependency check output: `candidate: TriangulatedGenerationAndDecompositionsDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)`; `depcheck: 38 roadmaps, 147 edges, 0 problem(s)`. No UPWARD or CYCLE line.

Overlap check: read RealizationAndSimpleMindedCollections, TensorTriangularGeometryDictionary, TiltingTheory (main and its open revision), LocalizationOfDGCategories, DGAInfinity, BridgelandStability; shared: right admissible = Bousfield subcategories, owner TensorTriangularGeometryDictionary §5.2 (cited); tilting objects of a triangulated category, owner disputed with TiltingTheory §T0.0a of the open revision (R03); nothing else shared.

Source independence: 12 passages compared with 9 sources (Neeman2026, KuznetsovLunts2015, Kuznetsov2008, Kuznetsov2014, DimitrovHaidenKatzarkovKontsevich2014, Krah2024, AiharaIyama2012, GorchinskiyOrlov2013, FarguesScholze2021), none shared beyond what the mathematics forces; largest share Kuznetsov2014, 11 of 80 source citations; contents compared with Kuznetsov2014: independent (its §1.1 reminder and §3 on resolutions fall in Layers 2, 3 and 5 among nine layers ordered by their Needs lines).

Research link: The notions are those of Kuznetsov–Shinder 2025 (Kuznetsov components, crepant categorical resolutions), Krah 2024 and Gorchinskiy–Orlov 2013 (phantoms), Neeman 2026 (approximability), Fargues–Scholze 2021 (infinite decompositions), Dimitrov–Haiden–Katzarkov–Kontsevich 2014 (entropy) and Ganatra–Pardon–Shende 2024 (generation); rests on the README's sources, each read.

## Verified sound

- Sources: all 23 works of the manifest are cited in the README and all 23 texts were opened; every locator of the 15 sampled sections was read at its place (about 70 locators). Printed pages checked: Neeman2026 Def 0.25 on pp. 10–11; HanlonHicksLazarev2024 Appendix C on pp. 59–60 with footnote 10; Kuznetsov2014 p. 12; Krah2024 pp. 1–3.
- Library: the 44 Mathlib and Tau Ceti declarations of the supplier contracts were opened at the pins in the files the contracts give; all exist. `IsStrongTriangulatedGenerator` is `∃ n, triangEnvelopeIter n = ⊤`; `rightOrthogonal Y` is `∀ X, P X → every X ⟶ Y is 0`; `TauCeti.additiveClosure M` is the retract closure of the finite powers of `M`; `localizingClosure` is the infimum of the iso-closed triangulated classes closed under coproducts.
- No `Suggested.lean` at the design stage; this lane does not elaborate, and nothing was elaborated.
- No gap, no supplier addition, no machine path, no LaTeX delimiters, no process words in the README; the manifest holds no local path.
- Organisation: nine layers named by their mathematics, order forced only where the Needs lines say (2 → 3 → 4, 3 → 6, 1 → 7, 8, 9); no layer follows a source.
- Downstream use: residual component of a Fano threefold (KuznetsovShinder2025 eq. (1)), 5 clauses: `D^b(coh X)` → SchemeAndStackFoundations §2.18; exceptional pair → 3.1; right admissible hull → 3.2 Remark with 3.1(ii), 2.2(iii); `T = ⟨Ku, …⟩` → 3.2(i); Mukai bundle → MinimalModelProgramDictionary §7.4, even genus only (R02).
- Downstream use: `K₀` of a phantom's complement (Krah2024 §2), 4 clauses: admissible → 2.2; `⟨A, ^⊥A⟩` → 2.2(ii); `K₀` additivity → 2.1(v) with `TauCeti.TriangulatedK0`; phantom → 4.1(i).
- Downstream use: split generation of a wrapped Fukaya category (plan consumer WrappedFukayaCategoriesDictionary), 3 clauses: twisted complexes → DGAInfinity §5.2, `TauCeti.DGTwistedObject`; generation → 9.1(i), `isLeast_isoClosure_oneSided`; summands → 9.1(ii), Mathlib `triangEnvelope`. That roadmap's head names generation by cocores as a cited fact and does not yet cite 9.1.

## Not verifiable

- The 9.1 Remark on strict unitality (see the question): no locator to open.
- GanatraPardonShende2024 footnote 7 and Lemma A.4 were located by number only, not read in full.
- Ownership against open pull requests was checked through the search of their heads, by object (semiorthogonal, exceptional, Rouquier, admissible, phantom, categorical resolution, silting, tilting object, approximable, entropy, split generation, generation time).

## Source issues

- **Gap** in DimitrovHaidenKatzarkovKontsevich2014 at Proposition 2.2(a), printed page 5: the source says complexity is submultiplicative for all three objects; it should exclude a zero middle object or read `0 · ∞` as `∞`; affects nothing.
- **Gap** in KuznetsovShinder2025 at equation (1), printed page 2: the source says the Mukai bundle of Definition 1.2 gives the decomposition for genus 7 and 9 too; it should refer there to the bundles of the earlier work, Definition 1.2 covering even genus only; affects nothing.

## For the human reviewers

- Scope: tilting objects of a triangulated category are defined both in 6.1 of this design and in §T0.0a of the open revision of RepresentationTheory/TiltingTheory; which roadmap owns them is a maintainer's decision (R03).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ea254e33a2f8063e4bf2b45976ec844868ccc2a5", "job": "REV-DESIGN-TriangulatedGenerationAndDecompositionsDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
