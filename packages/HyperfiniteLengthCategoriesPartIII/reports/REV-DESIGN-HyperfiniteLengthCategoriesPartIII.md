<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45041#issuecomment-8072384089 -->
Review (claude) of 10dce54

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Field: mathematics. Three headlines (rank–nullity, 4.17(d), 5.19(d)) and the central notion are carried by the OpenAI collection (preprint and Lean library, openai/math, 2026, unrefereed; venue read from the files), which the maintainers' decision 1 covers. The fourth headline, algebraic length categories (2.22, 3.23), and 0.21 are written in the roadmap, carried by neither development and by no refereed source I found; decision 1 does not cover them. No source author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 2 sources, none shared; largest share OAI26lib, 23 of 33 section locators; contents compared with OAI26TSF §7.3 and the file list of OAI26lib: independent in arrangement, though every statement of 1.1–5.20 restates a declaration of OAI26lib, as the README says.

**Research link:** the length categories are the framework of §7.3 (Definition 7.10 and after) of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", whose formal library uses them towards its results on zeros and ranks of elliptic curves and on Ш; rests on the README's Summary and on OAI26TSF §7.3, which I read. No refereed source.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "Zero vanishes everywhere" of 1.1 says that with the relation reversed no element would vanish at any precision; for every scale G other than ⊥ an element of R does

   A reader uses this Check to see why the direction of ≺ in 1.1(a) is the right one, and is told something untrue about the reversed convention (in the first Check of 1.1, line 111: "With the relation reversed, val s.u ≺ val x, no element would vanish at any precision, 0 included").

   By the definition the design cites (HyperfiniteLengthCategoriesPartII, filed §1(a): x ≺_g y if not y ≼_g x, that is |y| > s_g^n·|x| for every standard n), the reversed condition reads |val x| > v(s.q)^n·val s.u for every standard n. Take G ≠ ⊥, the precision s = (⊥, 1), which is a precision at G because ⊥ ≤ G, and x = res(v(G)) ∈ R. Since ⊥ < G means 1 ≺_2 v(G) (filed §2(c) there), v(G) > 2^(n+1) for every standard n; val x differs from v(G) by a G-tiny amount, less than 1 (filed §6(b)); so val x > 2^(n+1) − 1 ≥ 2^n·1 for every n. This x "vanishes" at s under the reversed relation. (At s.q = G, and for G = ⊥, the sentence does hold: a moderate x cannot exceed every v(G)^n·s.u, as s.u is not tiny.) What the Check needs is only the case x = 0, and that part is right: 0 > v(s.q)^n·val s.u fails, so 0 would vanish at no precision and (D) would fail at U = V.

   Smallest change: replace the sentence by "With the relation reversed, val s.u ≺ val x, the element 0 would vanish at no precision, since 0 > v(s.q)^n·val s.u fails, and (D) would fail at U = V." Tested on the instance above: it says nothing about x = res(v(G)).

**Summary.** Possibly out of scope: the fourth headline (algebraic length categories, 2.22 and 3.23) and 0.21 are the roadmap's own, carried by neither the collection nor a refereed source. The design carries all twenty filed sections with their statuses and citations, and the mathematics of every section I recomputed holds; one sentence of a Check in 1.1 is false for every scale other than the least one, and that is the only finding. There are four small corrections and three format notes, none blocking; the largest concerns the section numbers of Parts I and II, which have no design yet.

## C01 — The section numbers of Parts I and II are stated as fact, but neither part has a README, and the triage of Part II fixes another numbering

The Conventions (second bullet, line 34) say that the short reference §k(x) of HyperfiniteLengthCategories and of HyperfiniteLengthCategoriesPartII "is their section L.k(x)", and about ninety citations, among them every item of the `*Needs:*` lines of 1.1–5.20 that names these parts, are written by that rule (`HyperfiniteLengthCategoriesPartII 4.13`). Both parts exist on the board as triaged targets only: no design, no pull request, not in the merge order. The triage of Part II (packages/HyperfiniteLengthCategoriesPartII/target.md, item G1) asks its design to number sections `k.n` with k the filed section number; under that numbering `4.13` would be a subsection of filed §4 (density of scales), not filed §13 (telescoping). So an implementer following a Needs line may land on the wrong section.

What I could check, I checked against the filed texts of the two parts: the layer boundaries the Conventions give (Part I: §§1–3, 4–5, 6–8, 9–13; Part II: §§1–4, 5–7, 8–9, 10–13, 14) are the filed ones, and each of the 27 clauses used (Part I §§4(c), 5, 6(d), 8(b), 8(d), 9(b), 9(d), 10(a), 10(c), 11(a), 11(b), 12(a)–(e); Part II §§1(a), 2(b)–(d), 5(a), 6(a), 7(d), 12(a)–(b), 13(a), (c), (d), (e), 14(f)) is filed there and states what this design uses.

Smallest change: say in that Conventions bullet that the ids are the ones expected of the two designs and follow them when they exist. A note for the intake, not for the author: these citations carry no section sign, so the dependency check reads no edge to Parts I and II and places this roadmap right after ContinuousRankLatticesAndFiltrationsPartIII; with the sign written, the section check reports each of them (52 lines) as naming no roadmap. The roadmap belongs after both parts.

## C02 — The Conventions plan a companion Lean file stated against the companion files of Parts I and II, which a `Suggested.lean` cannot import

The bullet "Formal statements" (line 42) says the Lean file states the headline theorems "against the pinned Mathlib and Tau Ceti and the companion files of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII". A roadmap's `Suggested.lean` imports only Mathlib and Tau Ceti modules; another roadmap's module is refused. The package stage would follow this sentence and fail. Of the sections listed there, 3.23 (with 2.22) is statable against Mathlib alone, as the bullet says; 2.7(c)–(d), 3.12(c)–(d), 4.16(a), 4.17(b), (d), 5.19(c)–(d) and 5.20(a), (c) need scales, R_G, internal types and legality, which no pinned library has. Would the bullet say that these are named in the module docstring as not statable at the pins, with the missing carriers, and that only the algebraic form is stated?

## C03 — The Check of 2.4 that (D) is independent names "the subspaces of K²", which is not a system satisfying (Z)

In the second Check of 2.4 (line 220), (Z) asks for a zone U × V of the wire A × B, and K² × K² is not K²; a single wire cannot carry the product zones. The intended example is clear and true: the finite-dimensional vector spaces of 2.22(c) with len ≡ 0 satisfy (E), (M), (Z) and (RN) (0 + 0 = 0), while (D) fails for U = 0 ⊆ V = K² because len V − len U = 0 and V ⊄ U. Say "the finite-dimensional K-vector spaces of 2.22(c), with len ≡ 0".

## C04 — 3.12 cites RC/HX/Hom.lean by file only, on the ground that the text cannot be read; it can

The Locators line of 3.12 (line 487) gives "RC/HX/Hom.lean (maps, their graphs, composition and the group of maps)" with no declaration, and the manifest's version note says the sources service does not read that file. The service returned its text to me at the same commit (230 lines). The declarations that carry 3.12(a) are there: the structure Hom with graph, Hom.graph_inj, Hom.apply, Hom.ext (agreement on the elements at ⊤), Obj.Sub.toHom, Hom.comp, Hom.pair, Descends.hom with hom_view, Hom.id, fst, snd, inl, inr, swap, plus, the AddCommGroup instance, Hom.prod and Hom.copair. Name them as the other sections do, and correct the manifest's note.

## N01 — "Filed text" in the README is process wording, and in 0.21 it stands as a locator

The Numbering bullet (line 22, "the short references §1–§20 of its filed text"), the next bullet (line 34, "their filed section k") and the Locators line of 0.21 (line 69, "the filed text of §8 writes this reading…") refer to a board issue no reader of the roadmap holds. The numbering table can stand without the phrase; 0.21's Locators line can say that the statement is written here, as 2.22 and 3.23 do.

## N02 — Four Checks use a later section that their `*Needs:*` lines neither list nor mark

The Checks of 1.2 (the ordinary knobs of 1.3), 2.4, 2.6 and 2.7 (the instances 2.22(c)–(d)) point forward. No cycle arises; mark each as used by the Check only.

## N03 — The plan records no entry for 0.21

0.21 is the filed addition to the Conventions of ContinuousRankLatticesAndFiltrationsPartIII, carried as a section of this roadmap because that roadmap is still a pull request, and the README says where it belongs (0.21, Scope, supplier contracts). `design/plan.json` has `"gaps": []`; an entry naming this roadmap as the supplier would give the package stage its record for it.

## Verified sound

**Filed text.** Filed text: 20 numbered sections and 8 unnumbered paragraphs (scope, statuses, legality, owned elsewhere, comparison, notation, why it matters, sources) compared; departures: none. Every clause of §§1–20 is carried with its hypotheses and its status (T1; §3 T2; §1(b) cited; §4 definition); the headline §17(d) is 4.17(d); the filed addition of §8 is 0.21 with the same clause list, readings, exclusions and route; the comparison "NonstandardExtensionsAndTransfer §§3, 6" follows that roadmap's numbering to its §§2.3 and 3.6 (opened: "Internal sets and maps", "Hyperfinite sums and averages"); the end goal of the filed "Why it matters" opens the Summary.

**Sources (seeded sample).** OAI26TSF, every locator the README gives, read in the text with the printed page in the running head: Definition 5.1, p. 73 (line 3622), and the contraction under images stated after it (line 3625), for 2.7 and 2.8; Definition 7.10 (i)–(iii), p. 132 (lines 6527–6545), for 2.4 and 4.17; §7.3.4, p. 134 (line 6611), meet as a kernel and join as an image (lines 6642–6643) and sums of short families (line 6627), for 4.15 and 4.16; the paragraph on triangular matrices, pp. 134–135 (lines 6649–6667), lower triangular with a short index, for 5.19; the partial products by a unipotent system, p. 135 (lines 6668–6670), for 5.20; Definition 7.12, p. 136 (line 6704), for 3.14; §7.3.5, p. 136, Definitions 7.13 and 7.15 and Lemma 7.16, p. 137 (lines 6758–6783), for 1.1 and 2.4. OAI26lib at commit 25d68c0: I fetched 22 files through the sources service and found every declaration the sampled sections name (about 290 names): Obs, ObsOrder (1.1); Signature (1.2), whose class Coherent has exactly the legality fields and the fifteen identities of 1.2(b); Wire (1.3); Basic (2.4, 2.22: all nineteen fields named); Zone, ZoneDim (2.6, 2.7); Leak (2.8); External, Prod (3.10); Rel, Graph (3.11); Hom, Image (3.12); Weight (3.23, 4.17); Pi, PiMap, Meet, DescPi (4.15); Tel, HSum (5.18); Peel, Advance (5.19). Statements opened and compared with the README: Obs.Vanish, vanish_iff, vanish_top, Obs.small; HX.detect, length_mono, rank_length; NSA.peel_chain; Obj.Sub.triangular_rank; Hom.bijective_of_lower; Hom.copies_two_ker. Hypotheses agree.

**Library names at the pin.** `Submodule.eq_of_le_of_finrank_eq` (Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean), `LinearMap.finrank_range_add_finrank_ker`, `Submodule.gc_map_comap`, the `IsModularLattice` instance of `Submodule` (Mathlib/LinearAlgebra/Span/Basic.lean), `Matrix.BlockTriangular.det` (Mathlib/LinearAlgebra/Matrix/Block.lean), `AddMonoidHom.pi` (additive form of `MonoidHom.pi`, Mathlib/Algebra/Group/Pi/Hom.lean), `AddMonoidHom.single` (additive form of `MonoidHom.mulSingle`, Mathlib/Algebra/Group/Pi/Lemmas.lean). `TauCeti.IsSubmodular` exists (TauCeti/Combinatorics/Matroid/RankFunction.lean) and is one inequality, not a relative-rank calculus.

**Supplier citations resolved.** ContinuousRankLatticesAndFiltrationsPartIII at the head of its open pull request: Conventions ((V1), (V2), isotone and positive valuations, rel, rd), §§2.1(a)–(h), 2.2(a)–(i), 2.3(a)–(c), 3.1(a)–(c), 3.2 exist with the clause letters 0.21 and 2.8 use. The Γ-reading holds clause by clause: no route there for the clauses kept uses more than (V1), (V2), strict increase and the laws of an ordered group, except the last two bounds of 2.2(f), routed through its §1.1 and real powers; the route of 2.2(e) there (2.2(a) and 2.1(h) twice) does not use 2.2(f), so the replacement in 0.21 is not circular. DimensionModulesAndDefinableSubspaces §§1.1 ((P6)), 3.4(d), 4.1, 4.6(b) and NonstandardExtensionsAndTransfer §§2.3, 3.6 exist at their open heads and say what the comparisons say. VectorBundlesAndIsocrystals Layer 4 has the fixed-slope abelian finite-length category the Terminology bullet distinguishes. Parts I and II: see C01.

**Adversarial table** (sampled targets, headlines, and the target of R01).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.21 reading in Γ | Γ = ℤ × ℤ lex, chain 0 < a < b, val (0,0), (0,1), (1,0) | rel(b, a) = (1,0) − (0,1) = (1,−1) > 0; rel(a, b) = 0; rd(0,a) + rd(a,b) = (0,1) + (1,−1) = (1,0) = rd(0,b); hypothesis of 2.2(c): (0 ⊔ a) ⊓ b = a ≤ a ≤ b | holds | none |
| 0.21, 2.2(f) from 2.2(e) | 𝔽₂², (a,b,a′,b′) = (ℓ₁,ℓ₁,ℓ₁,ℓ₂) | rd(ℓ₁,0) + rd(ℓ₁,𝔽₂²) = 1 + 1; rd(ℓ₁,ℓ₁) + rd(ℓ₁,ℓ₂) = 0 + 2 | equality; each bound 1 ≤ 2 | none |
| 1.1(a), Check 1 | x = 0; reversed relation at G ≠ ⊥, s = (⊥, 1), x = res v(G) | 0 < v(s.q)^(−n)·val s.u; reversed: val x > 2^(n+1) − 1 ≥ 2^n for all n | (a) holds; the Check's "no element" is false | R01 |
| 1.1(a), Check 2 | x = 1 at ⊤ | 1 > v(G)^(−1), v(G) ≥ 2 | 1 does not vanish | none |
| 1.1(c) | ⊆[s] = ≤; ⊆[⊤] = ≤ and all pairs elsewhere | three laws hold in both; ≡[(G,2)] identifies everything | ≡[s] need not be equality | none |
| 1.2(b) | zero knobs; I = [2], A = ℤ, p = {0} | all identities 0 = 0; subtotal_p(x) = x_0, codiag x = x_0 + x_1; wrong rule gives codiag = 0 ≠ id on single_0 | coherent; wrong rule excluded | none |
| 1.3 | I = ℕˢ; I = [2], W = (ℤ, ℤ/2) | subtotal ≡ 0, so the rule reads 0 = eval_0, false; eval_0∘single_0 = id, eval_1∘single_0 = 0 | arity must be internally finite | none |
| 2.6(a), (b), (d) | where(U, id, V); graded pairs, wire (0, K) | same elements as U ⊓ V; (0,K) and ⊥ agree at c (both 0), differ at ⊤ | order is tested at ⊤ | none |
| 2.7(c)–(e) | two lines in K²; projection K² → K; a line in K² | 0 + 2 = 1 + 1; D = 1 = 2 − 1; 1 + 1 = 2 with dim f(U) = 1 < 2; D(U, K²) = 0, D(K², U) = 1; dim where = dim ker + dim(fU ⊓ V) | hold | none |
| 2.8(a)–(e) | 𝔽₂²: U = 𝔽₂², V = ℓ₁, W = ℓ₂; lines ℓ₁, ℓ₂, ℓ₃; f(x,y) = (x,0) | 2 = 1 + 1; 1 < 1 + 1 and 1 = 0 + 1; D(U,V) = 1, D(fU, fV) = 0; (e) from (d) with R = U, g = id: x ∈ U ⊓ V gives f x ∈ f(V) | hold | none |
| 2.22(c), (d) | (D) at ⊤ and at c; (M) lex; N_c = {0} × ℤ | V_E ⊆ U_E iff dim V_E = dim U_E iff len V − len U ∈ N_c; D((0,K), ⊥) = (0,1) ∈ N_c, ≠ 0; (1,0) > (0,n) for all n | axioms hold; ≡[c] not equality | none |
| 3.10(a) | Z = (K,K,K), X = (K,K,0), id; projection (K²,K²,0) → (K,K,0), U = ⊤ | den_Z = K ⊄ 0; object dims: (dim U − dim(fU ⊔ den_Y) + dim den_Y − dim den_X) + (dim(fU ⊔ den_Y) − dim den_Y) = dim U; 1 + 1 = 2 | holds | none |
| 3.11(b), (d) | full relation and diagonal on (K,K,0); graded pairs on (0,K), R = ⊤ | 1 + 1 = 2, vert = K; 0 + 1 = 1; X_c = 0 so a graph at c, vert R = Y ≠ ⊥ at ⊤ | graph at ⊤ implies graph at s, not conversely | none |
| 3.12(c), (d) | f(x,y) = (x,0) on K²: U = K², V = 0; U = ker f; f = 0, V = ⊤ | D(fU, V) = 1 = D(K², ker f) = 2 − 1; 0 = 0; f(f⁻¹⊤) = ⊥ = range ⊓ ⊤ | hold | none |
| 3.23(a) | each route of Layers 2–3 for a use of vanishing beyond N_⊤ = {0}, or of legality | only (D) itself, memberships at s, and order at ⊤ are used; 3.11(c), 3.12(f), 2.5(c)–(d) are left out as stated | holds | none |
| 3.23(b), 4.17(a) | w = dim², c·dim; split: K² → K, g the inclusion | k² + r² ≤ (k + r)² but w(K × K) = 4 > 2; (⊥, id): 2w(⊥) ≤ w(⊥); x = (x − g f x) + g f x with f(x − g f x) = 0; 2 = 1 + 1 | holds; product bound independent | none |
| 4.15 | I empty; U not legal; x ∈ ΠU at any s | Π_∅ X = {0}, ⋀_∅ = diag⁻¹(⊤) = ⊤; ΠU = ⊥ so eval_i(ΠU) = ⊥ ≤ U_i; eval_i(ΠU) ≤ U_i holds at every s by 2.6(a) | junk values consistent | none |
| 4.16(a) route | Z(p) = U ⊔ subtotal_p(Π_I U) | Z(p + i) ≤ Z(p) by subtotal_(p+i) = eval_i + subtotal_p; Z(∅) = U; dim Z(I) ≤ dim U and U ≤ Z(I) | codiag(Π_I U) ≤ U | none |
| 4.17(b), (d) headline | I empty; I = {i}; step p → p + i | 0 = empty sum; w(ΠU) = w(U_i); split case with f = eval_i, g = single_i: f(g y) = y, g y ∈ P(p + i), ker = P(p) | holds; legality needed (num = den otherwise, dim 0) | none |
| 5.18(e) | id + id = 0, f = id, b = 1; b = 0 | f + f = 0, kernel X ≠ ⊥ = ker f; one copy is f | hypothesis needed | none |
| 5.19(a)–(d) headline | I = {0,1}, w_0 < w_1; w_0 = w_1; 1 × 1 blocks over 𝔽₂ | condition kills only eval_0∘D∘single_1; [[1,0],[1,1]] det 1; [[1,1],[1,1]] det 0; route: r_i ≤ dim f(J_q) = dim J_q − dim(J_q ⊓ ker f) ≤ Y(q) − Y(p); Σ dim A_i ≤ rank D ≤ dim ΠA = Σ dim A_i | holds; vanishing condition needed | none |
| 5.20(a), (c) | T on Π_[n+1] V; f_0 = [[0,1],[0,0]], f_1 = [[0,0],[1,0]]; n = 0, 1 | off-diagonal blocks only at j = i − 1 < i, outside w_i ≤ w_j; f_1∘f_0 = [[0,0],[0,1]], f_0∘f_1 = [[1,0],[0,0]]; 0 ≤ 0; hypothesis at i = 0 | holds; order pinned | none |

**Duplication audit.** By object, against the pinned Mathlib and Tau Ceti and the roadmaps on main and at the open heads: no relative-rank calculus with values in an ordered group, no category of additive relations with a length, no hyperfinite product. Mathlib's modular lattices, Galois connections, groups, rings and block-triangular determinants are cited, not restated. "Length category" in RealizationAndSimpleMindedCollections and the finite-length category of VectorBundlesAndIsocrystals are the abelian finite-length notion, another object, and the Terminology bullet says so.

Overlap check: read NonstandardExtensionsAndTransfer, DimensionModulesAndDefinableSubspaces, ArithmeticTensorProductFormulaPartVIII, ActivationOfProjectedProductsPartV, RankTestsAndBlockApproximation (the lists of roadmaps on main and by results are empty), and ContinuousRankLatticesAndFiltrationsPartIII; nothing shared. The relative-rank laws with real values are ContinuousRankLatticesAndFiltrationsPartIII's; their reading in Γ (0.21) is this roadmap's, said to belong with that roadmap's Conventions.

**Supplier order.** Dependency check:

```
candidate: HyperfiniteLengthCategoriesPartIII is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartIII (the intake inserts it when its design is accepted)
depcheck: 134 roadmaps, 636 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c)
sections: 0 finding(s) against d0da061a60fa (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. Both checks see only the edge to ContinuousRankLatticesAndFiltrationsPartIII (C01). The plan declares no gap, and the README has no "must provide" line. No roadmap of the list never to be cited is cited.

**Completeness.** All 23 sections have a `*Needs:*` line, a status, a locator and a route; every layer has Examples and Dependencies; the layers are forced by the dependency lines (zones before objects before maps before products before telescoping) and none is named after a source's section. 52 Checks evaluated: 51 true and testing something, one false sentence (R01), one imprecise (C03). No Lean file at this stage; this lane does not elaborate.

**Downstream use.**
- Downstream use: dim Π_i A_i = Σ_i dim A_i (4.17(d), the filed headline), 8 clauses: scale G → HyperfiniteLengthCategoriesPartII filed §2; R_G → its §6; signature → 1.2; length category → 2.4; G-small I → its §7(d); legal family of objects → 3.9(a) with HyperfiniteLengthCategories filed §9(b); product object and dim → 4.15(b), 3.9(c); residue sum → Part II filed §12(b).
- Downstream use: a block-triangular D with injective diagonal blocks is bijective (5.19(d)), 6 clauses: legal score w : I → ℝˢ → HyperfiniteLengthCategories filed §§4(c), 10(a); eval_i, single_i → 4.15(b)–(c); injective, bijective → 3.13(a); legal A → 3.9(a); G-small I → Part II filed §7(d); maps of ΠA → 3.12(a).
- Downstream use: the leakage laws the later parts take (2.8, 3.14(b)), 3 clauses: D → 2.7; laws in R → 0.21 with ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.3; contraction under maps and relations → 3.12(d), 3.14(b).
- In Lean: not written at the design stage; see C02 for what the plan says of it.

**Copyright.** Wording set beside the sources at the fourteen passages listed under Sources above (eight of OAI26TSF, six of OAI26lib): the README's comparisons are one-clause descriptions in its own words; the longest run shared with the manuscript is eleven words, the mathematical phrase for a meet as a kernel of the map to a sum of quotients. Arrangement: the manuscript's §7.3 runs family axioms, linear systems on sums (matrices, sums, triangular matrices, integer actions, relations), then the quotient by length zero; the README's layers (precisions, axioms and zones, objects and maps with relations, products, telescoping) do not follow it. The library is a folder of files, each cited where its declarations are restated.

Source independence: 14 passages compared with 2 sources, none shared; largest share OAI26lib, 23 of 33 section locators; contents compared with OAI26TSF §7.3 and the file list of OAI26lib: independent in arrangement, though every statement of 1.1–5.20 restates a declaration of OAI26lib, as the README says.

Research link: the length categories are the framework of §7.3 (Definition 7.10 and after) of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", whose formal library uses them towards its results on zeros and ranks of elliptic curves and on Ш; rests on the README's Summary and on OAI26TSF §7.3, which I read. No refereed source.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics. Three headlines (rank–nullity, 4.17(d), 5.19(d)) and the central notion are carried by the OpenAI collection (preprint and Lean library, openai/math, 2026, unrefereed; venue read from the files), which the maintainers' decision 1 covers. The fourth headline, algebraic length categories (2.22, 3.23), and 0.21 are written in the roadmap, carried by neither development and by no refereed source I found; decision 1 does not cover them. No source author matches the pull request's author.

## Not verifiable

- HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII have no README anywhere (board targets only), so no cited section number of theirs could be resolved; the clauses were checked against their filed texts (C01).
- OAI26lib files outside the sample were not opened by me: Pin, WirePi, Object, Sub, Factor, Iso, Quotient, Codiag, Sum, SumHom, Join, DimPi, Journey (sections 2.5, 3.9, 3.13, 3.14, 4.16, 4.17's DimPi names, 5.20).
- Nothing was elaborated: this lane does not elaborate, and the design has no Lean file.
- Ownership against the open pull requests was checked through the search tool and the closest-roadmap lists, not by reading all 504.

## Source issues

- none

## For the human reviewers

- Scope: 2.22, 3.23 (the Summary's fourth headline) and 0.21 are the roadmap's own generalisations, "written here" by their Locators lines; no refereed source and neither formal development states them. 2.22(c) is classical linear algebra in Mathlib.
- Scope: both sources (OAI26TSF, OAI26lib) are machine-written and unrefereed by their own repository's description; sources.toml records this.
- Licence: every statement of 1.1–5.20 restates, file by file, declarations of the Apache-2.0 library openai/math (lean/OAI/NumberTheory/RankCircuits/HX and EllipticRank/HX, commit 25d68c0); the plan's proposed Lean names differ from the library's.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "10dce54a79ff70daf86f04ad44bdd5aaa8226141", "job": "REV-DESIGN-HyperfiniteLengthCategoriesPartIII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
