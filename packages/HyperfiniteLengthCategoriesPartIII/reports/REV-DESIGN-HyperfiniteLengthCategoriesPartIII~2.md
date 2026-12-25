<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45041#issuecomment-8075044940 -->
Review (claude) of 67ae22b

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: mathematics. Three headlines (rank–nullity, 4.17(d), 5.19(d)) and the central notion are carried by the OpenAI collection (preprint and Lean library, openai/math, 2026, unrefereed; read from the files), which the maintainers' decision 1 covers. The fourth headline (2.22, 3.23) and 0.21 are written in the roadmap, carried by neither development and by no refereed source I found; decision 1 does not cover them. No source author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 15 passages compared with 2 sources, none shared; largest share OAI26lib, 23 of 33 source citations on the Locators lines; contents compared with OAI26TSF §7.3 and the file list of OAI26lib: independent in arrangement, though every statement of 1.1–5.20 restates a declaration of OAI26lib, as the README says.

**Research link:** length categories are the framework of §7.3 (Definition 7.10 and after) of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", whose formal library uses them towards its results on zeros and ranks of elliptic curves and on Ш; rests on the README's Summary and on OAI26TSF §7.3, which I read. No refereed source.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the fourth headline (algebraic length categories, 2.22 and 3.23) and 0.21 are the roadmap's own, carried by neither formal development nor a refereed source. The design is accepted: the one finding of round 1 and its four small corrections and three format notes are repaired, the repaired passages and every section I recomputed are true, all 480 cited library declarations exist in the files named, and the design carries the filed text without departure. There are one small correction and two format notes, none blocking, and one question for the package stage.

## C01 — The Summary's triangular-rank headline omits that the subobjects U_i form a legal family

A reader who takes the headline from the Summary gets a statement with one hypothesis fewer than the layer proves. In the third headline (line 11) the bound `dim(U_0 ⊓ ker(f_(n−1)∘⋯∘f_0)) ≤ res(n)·p` is stated for "subobjects U_i"; 5.20(c) asks "a legal family of subobjects U_i of X", and the library's statement carries the same hypothesis (OAI26lib, EllipticRank/HX/Journey.lean, `advance_null`, the argument `hU : Legal U`). The route needs it: the descent is applied to the function `i ↦ D(A_i, U_i)`, which must be legal.

Smallest change: "and if a legal family of subobjects U_i has f_i(U_i) ≤ U_(i+1) …".

## N01 — The citations of Parts I and II carry no section sign

On the `*Needs:*` lines and in the Dependencies paragraphs, `HyperfiniteLengthCategoriesPartII 4.13` and the like are written without `§`. The tools therefore read no edge to HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII, and the dependency check places this roadmap after ContinuousRankLatticesAndFiltrationsPartIII only. Neither part has a README yet, so signing them now names no roadmap; the package stage signs them (`HyperfiniteLengthCategoriesPartII §4.13`) once the two designs fix their ids, as the Conventions already say the citations follow those ids.

## N02 — The second Check of 1.2 calls plain abelian groups "knobs"

The Check (line 147) computes with "knobs whose wires are abelian groups", while 1.2(a) asks wires coded into tagged internal values and an internal index. The computation is right for the internal wire of ℤ and I = [2]; "internal abelian groups" would say so.

## Questions for the author

- The Formal-statements bullet of the Conventions plans the algebraic forms of 3.12(c)–(d) in the Lean file. Those need objects, subobjects and maps-as-graphs defined with real bodies there, where 2.7(c)–(d) need only the structure of 2.22(a). Which of the two does the package state, and is the other named in the docstring? I could not test this: nothing is elaborated at the design stage.

## Verified sound

### The repairs of round 1, finding by finding

- **F01 (P2), repaired.** 1.1, first Check, now reads "With the relation reversed, val s.u ≺ val x, the element 0 would vanish at no precision, since 0 > v(s.q)^n·val s.u fails for every standard n, and (D) would fail at U = V." True at every precision (right side positive as v(s.q) ≥ 2, s.u > 0), and it says nothing of x = res v(G), the instance that refuted the old sentence. The plan's test of 1.1 says the same. No other sentence speaks of the reversed relation.
- **C01, repaired.** Conventions: "a citation L.k(x) of either means its short reference §k(x) … Those two roadmaps fix their own ids: where they number section k otherwise, a citation L.k(x) here means their section k, read from the second number of the id, and follows the id that section takes there."
- **C02, repaired.** Conventions: "The companion Lean file imports only modules of the pinned Mathlib and Tau Ceti. It states the general form 3.23 against Mathlib alone … Its module docstring names as not statable at the pins the forms at a scale …". The pinned Tau Ceti has no hyperreal or internal-type framework (a search for hyperreal, hyperfinite and relative-rank objects finds only `TauCeti.IsSubmodular` and its users).
- **C03, repaired.** 2.4, second Check: "For a field K, take the finite-dimensional K-vector spaces as wires, the linear maps as arrows, the product as A × B, one precision ⊤ … but with len ≡ 0."
- **C04, repaired.** 3.12 names twenty-two declarations of RC/HX/Hom.lean; all are in the file.
- **N01, repaired.** No "filed" remains in the README; 0.21's Locators line reads "written here, as the reading in Γ …".
- **N02, repaired.** 1.2 and 2.4 carry their own examples; 2.6, 2.7, 3.9, 3.11, 3.13 list "2.22 (for the Checks only)"; 2.4 lists "1.3 (for the default signature only)". The section check finds no cycle.
- **N03, repaired.** The plan has one `gaps` entry, `relative-ranks-in-ordered-groups`, supplier this roadmap, section 0.21. Its owner ContinuousRankLatticesAndFiltrationsPartIII is not on main (an open pull request), so a section of this roadmap is the right place; 0.21 says "This section belongs with the Conventions of ContinuousRankLatticesAndFiltrationsPartIII", and the supplier contracts list it. No library or roadmap states the laws with values in an ordered group (search of the open roadmaps and main by object).

The repaired pattern (a Check using a later section) was looked for in the rest: the Checks of 2.8, 3.10, 3.12, 3.14 use only linear algebra; 1.1 and 4.16 point "below" at statements their values do not depend on.

### Adversarial table

Sampled targets, headlines and every passage the repair changed. Each row was recomputed in this round.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.21, reading in Γ | Γ = ℤ × ℤ lex, chain 0 < a < b, val (0,0), (0,1), (1,0) | rel(b,a) = (1,−1) > 0, rel(a,b) = 0; rd(0,a) + rd(a,b) = (0,1) + (1,−1) = (1,0) = rd(0,b); hypothesis of 2.2(c) at (0,a,b): (0 ⊔ a) ⊓ b = a ≤ a ≤ b | holds | none |
| 0.21, 2.2(f) from 2.2(e) | 𝔽₂², (u,u,a,b) = (ℓ₁,ℓ₁,ℓ₁,ℓ₂) | rd(ℓ₁,0) + rd(ℓ₁,𝔽₂²) = 1 + 1 ≤ 0 + 2; the supplier's route of 2.2(e) is 2.2(a) and 2.1(h) twice, not 2.2(f) | holds, not circular | none |
| 0.21, clause list | each clause of §§2.1, 2.2(a)–(f),(h),(i), 2.3, 3.1(a)–(b), 3.2 at the supplier's head | routes use (V1), (V2), strict increase, finite induction; 2.1(f) empty meet rel(a,⊤) = 0; 2.3(b) empty join 0 ≤ 0; 3.1(b): rel(a,b) ≤ 0 gives val a ≤ val(a ⊓ b), so a ⊓ b = a | reads in Γ | none |
| 1.1(a), Check 1 (repaired) | x = 0; reversed relation | 0 < v^(−n)·val s.u; reversed: 0 > v^n·val s.u false for all n; at U = V, V ⊆ U holds while 0 would not vanish | true | none |
| 1.1(c) | ⊆[s] = ≤; ⊆[⊤] = ≤, all pairs at s ≠ ⊤ | three laws hold in both; (G,2) ≠ ⊤; ≡[(G,2)] identifies all | holds | none |
| 1.2(b), Check 2 (repaired) | A = ℤ, I = [2], p = {0} | subtotal_p = x₀, codiag = x₀ + x₁; wrong rule: subtotal_I = subtotal_∅ = 0, so codiag∘single₀ = 0 ≠ id | wrong rule excluded | N02 |
| 1.3 | I = ℕˢ; W = (ℤ, ℤ/2) | subtotal ≡ 0 gives 0 = eval₀, false; eval₀∘single₀ = id, eval₁∘single₀ = 0 | arities must be internally finite | none |
| 2.4, Check 2 (repaired) | f.d. K-spaces, len ≡ 0, 0 ⊆ K² | (RN): 0 + 0 = 0; len K² − len 0 = 0 vanishes at ⊤, K² ⊄ 0; with dim: dim V = dim U iff U = V | (D) independent | none |
| 2.5(b), (d) | z in A × B; f(Σx) | fst(inl x + inr y) = x + 0; (inl∘fst + inr∘snd)z = z; block(f)(pi x) and pi(f x_i) have evaluations f x_i, equal by (T) | holds | none |
| 2.5 Checks | I empty; I = {i} | Π_∅ A has one pin, Σ = 0; pi(x) = single_i(x_i), Σx = codiag(single_i x_i) = x_i | holds | none |
| 2.6(b), (d), (e) | pair (x,x); where(U, id, V) | ker(U × V, sub) = {(x,x)}, fst gives U ∩ V; where has x ∈ U with x ∈ V; fst(U × V) = U since 0 ∈ V | holds | none |
| 2.6 Check 2, 2.7 Check 4 | graded pairs, wire (0,K) | (0,K) and ⊥ have elements 0 at c, differ at ⊤; D = (0,1) ∈ N_c, ≠ 0 | order tested at ⊤ | none |
| 2.7(b)–(e) | (⊥, id); U × V with snd; where(U,f,V) with f | 2 len ⊥ = len ⊥; kernel U × ⊥, image V; image f(U) ⊓ V, kernel ker(U,f), so dim where = dim U − (dim fU − dim(fU ⊓ V)) | holds | none |
| 2.7 Checks | lines in K², projection K² → K | 0 + 2 = 1 + 1; D(U,V) = 1 = 2 − 1; D(U,K²) = 0, D(K²,U) = 1; 1 + 1 = 2 | holds | none |
| 2.8(a)–(e) | 𝔽₂²; (e) from (d) with R = U, g = id, P = U, Q = V, f(V) for V | 2 = 1 + 1 (splitting); 1 < 2 and 0 + 1 = 1 (triangle); where(R,g,Q) ≤ where(R,f,V); D(fU, fV) = 0 < 1 | holds | none |
| 2.22(c), (d) and Check 1 (repaired) | (D) at c; (M) lex; U = (0,K), ⊥ | V_E ⊆ U_E iff dim V_E = dim U_E iff len V − len U ∈ {0} × ℤ; len U − len ⊥ = (0,1) ∈ N_c, U ≠ ⊥; (1,0) > (0,n) | axioms hold | none |
| 2.22(a), degenerate | Γ = 0; N_c = ∅ | Γ = 0: (D) at ⊤ forces every zone to be ⊥, statements trivial; N_c = ∅: (D) at U = V fails, so no wire exists, statements vacuous | consistent | none |
| 3.9, 3.10 | X = (K³, P, ℓ); Z = (K,K,K) → X = (K,K,0) | dim X = 1, two subobjects; hull: view(y + d) = view(y); den_Z = K ⊄ 0; 1 + 1 = 2 | holds | none |
| 3.12(b)–(d), headline | f(x,y) = (x,0); f = 0 | x ∈ f⁻¹(V ⊔ fU): fx = v + fu, x = (x − u) + u; D(fU,V) = [dim U − dim(U ⊓ ker f)] − [dim(U ⊓ f⁻¹V) − dim(U ⊓ ker f)] = D(U, f⁻¹V); 1 = 2 − 1; f(f⁻¹⊤) = ⊥ | holds | none |
| 3.13, 3.14 | K → K², x ↦ (x,0); End 𝔽₂² | rank 1 = dim X < dim Y = 2; 16 endomorphisms, 6 units, 5 subobjects; injective: D(fU,fV) = D(U, f⁻¹fV) = D(U,V); D(f⁻¹U, f⁻¹V) = 0 < 1 | holds | none |
| 3.23(a) | each route of Layers 2–3 for uses beyond N_⊤ = {0}, (E), (M), (D), (Z), (RN) | none found; N_s is used only through (D); 3.11(c), 3.12(f), 2.5(c)–(d) are left out as stated | holds | none |
| 3.23(b), 4.17(a) | w = dim²; split K² → K | k² + r² ≤ (k + r)², w(K × K) = 4 > 2; x = (x − gfx) + gfx with f(x − gfx) = 0; kernel of snd is U × ⊥ | holds; product bound independent | none |
| 4.16(a)–(d) | Z(p) = U ⊔ subtotal_p(Π_I U); I empty; U not legal | Z(p + i) ≤ Z(p), Z(∅) = U, so U = Z(I) ≥ codiag(Π_I U); ⋁_∅ = ⊥; junk ⋁U = ⊤ ≥ U_i; ⋁⊥ = codiag(⊥) = ⊥ | holds | none |
| 4.17(b)–(e), headline | step p → p + i; I empty; A not legal | ker(P(p + i), eval_i) = P(p), split by single_i: w(P(p + i)) = w(P(p)) + w(U_i); empty sum 0; num = den gives dim 0; D(W, ⋀U) ≤ D(⋀_i W, ⋀U) ≤ Σ D(W,U_i) | holds; legality needed | none |
| 5.18(a)–(e) | id + id = 0, f = id, b = 1; b = 0 | f + f = 0 with kernel X ≠ ⊥; c(i + 1) = (id + id)∘c(i); rank(u(p) − u(∅)) constant along steps, so 0 | hypothesis needed | none |
| 5.19(a)–(d), headline | I = {0,1}, w₀ < w₁ and w₀ = w₁; 1 × 1 blocks over 𝔽₂ | only eval₀∘D∘single₁ must vanish: [[1,0],[1,1]] invertible; [[1,1],[1,1]] has det 0; r_i ≤ dim f(J_q) = dim J_q − dim(J_q ⊓ ker f) ≤ Y(q) − Y(p); Σ dim A_i ≤ rank D ≤ dim ΠA | holds | none |
| 5.20(a)–(d), headline | T on Π_[n+1] V; n = 0, 1; f₀, f₁ on K² | blocks at (i, i − 1) only, outside w_i ≤ w_j; T y = single₀ x gives y₀ = x, y_(k+1) = f_k y_k; f₁∘f₀ = [[0,0],[0,1]]; third bound: dim A_(i+1) ≥ dim A_i − p | holds | C01 (Summary only) |

### Sources

OAI26TSF, read at each locator the README gives, pages from the running heads: Definition 5.1 and the contraction under images after it, p. 73 (OAI26TSF lines 3622–3625); Definition 7.10(i)–(iii), p. 132 (lines 6527–6546); §7.3.4, p. 134 (line 6611), meet and join of a short list (lines 6642–6643); triangular matrices, pp. 134–135 (lines 6649–6667); partial products by a unipotent system, p. 135 (lines 6668–6669); Definition 7.12, p. 136 (line 6704); §7.3.5, p. 136 (line 6758); Definitions 7.13, 7.15 and Lemma 7.16, p. 137 (lines 6763–6783). Each supports the comparison the README makes.

OAI26lib at commit 25d68c0: all 36 files the README names, fetched through the sources service. Every one of the 480 declaration names on the Locators lines is declared in the file named for it (the instances and "laws" named in words aside). Statements opened and compared with the README, hypotheses agreeing: Obs, Obs.Vanish, Obs.vanish_iff, vanish_top, Obs.small (1.1); the class Coherent with its eighteen legality fields and fifteen identities (1.2); ZoneDim's declarations (2.7); Zone.leak_le, Zone.leak_image_le, Obj.Sub.leak_le, leak_relImage_le, leak_preimage_le (2.8, 3.14); Hom.image_leAt, image_inf_preimage, preimage_sup_image, dim_inf_ker_add_image, leak_image, lift_image (3.12); IsWeight and bot, image_le, prod, split, pi, dim_isWeight, Zone.dim_pi (3.23, 4.17); Zone.image_codiag_le, Obj.El.sum_eq_single (no legality), sum_comm (J s.q-small), Hom.sum_comm (J G-small), Hom.sum_eq_single (4.16); all of Join.lean (join_bot with no legality, join_mono with U legal, join_leAt_iff with s.q-small I and U legal, as 4.16(d) says); all of Tel.lean and HSum.lean (5.18); NSA.peel_chain, Obj.Sub.peel, triangular, triangular_rank, Hom.bijective_of_lower (5.19); Hom.advance_square, advance_in, advance_short, advance_null (5.20).

### Library names at the pin

`Submodule.eq_of_le_of_finrank_eq` (Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean), `LinearMap.finrank_range_add_finrank_ker` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean), `Submodule.gc_map_comap` (Mathlib/Algebra/Module/Submodule/Map.lean), the `IsModularLattice` instance of `Submodule` (Mathlib/LinearAlgebra/Span/Basic.lean), `Matrix.BlockTriangular.det` (Mathlib/LinearAlgebra/Matrix/Block.lean), `AddMonoidHom.pi` (additive form of `MonoidHom.pi`, Mathlib/Algebra/Group/Pi/Hom.lean), `AddMonoidHom.single` (additive form of `MonoidHom.mulSingle`, Mathlib/Algebra/Group/Pi/Lemmas.lean), `IsOrderedAddMonoid` (Mathlib/Algebra/Order/Monoid/Defs.lean), `IsModularLattice` (Mathlib/Order/ModularLattice.lean), `GaloisConnection` (Mathlib/Order/GaloisConnection/Defs.lean).

### Supplier citations and order

ContinuousRankLatticesAndFiltrationsPartIII at the head of its open pull request: the Conventions ((V1), (V2), isotone and positive valuations, rel, rd) and §§2.1(a)–(h), 2.2(a)–(i), 2.3(a)–(c), 3.1(a)–(c), 3.2 exist; 2.8's route uses §2.1(b), (d), (e), (h) and §2.3(a), each stating what is used. DimensionModulesAndDefinableSubspaces §§1.1 ((P6)), 3.4(d), 4.1, 4.6(b) and NonstandardExtensionsAndTransfer §§2.3 and 3.6 exist at their open heads and say what the comparisons say. VectorBundlesAndIsocrystals Layer 4 (on main) has the fixed-slope abelian finite-length category. HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII are board targets without a README; the sections cited exist in their filed texts (Part I §§8, 11; Part II §§1, 7, 13 opened again this round; the other clauses were checked in round 1 and the repair changed none).

Dependency check:

```
candidate: HyperfiniteLengthCategoriesPartIII is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartIII (the intake inserts it when its design is accepted)
depcheck: 138 roadmaps, 678 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c)
sections: 0 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The plan's one `gap:` prerequisite is declared by its `gaps` entry; the README has no "must provide" line. No roadmap of the never-cite list is cited.

### Duplication and overlap

By object, in the pinned Mathlib and Tau Ceti and the roadmaps on main and at the open heads: no relative-rank calculus with values in an ordered group, no additive-relation category with a length, no hyperfinite product. The "leakage" of ActivationOfProjectedProductsPartV is a quantity of signals, another object. Mathlib's lattices, Galois connections, groups, rings and block-triangular determinant are cited, not restated.

Overlap check: read NonstandardExtensionsAndTransfer, DimensionModulesAndDefinableSubspaces, ArithmeticTensorProductFormulaPartVIII, ActivationOfProjectedProductsPartV, LatticeSystemsAtAPlaceAndIntegralStructures (the other two lists are empty) and ContinuousRankLatticesAndFiltrationsPartIII; nothing shared. Real-valued relative ranks are owned by ContinuousRankLatticesAndFiltrationsPartIII; their reading in Γ (0.21) by this roadmap.

### Completeness, headlines, downstream use

23 sections, each with a `*Needs:*` line, a status, a locator and a route; every layer has Examples and Dependencies. The order of the layers is forced by the dependency lines (2.5 needs 2.4, 2.6 needs 2.5, 3.9 needs 2.6–2.7, 4.15 needs 3.9–3.12, 5.19 needs 4.15–4.17). 52 Checks evaluated, all true and each testing something. No Lean file exists at the design stage and this lane does not elaborate, so nothing was elaborated and no padding probe was run. Headlines: rank–nullity and modularity (3.12(c)–(d), 3.9(b)–(c), 3.14(b)); the dimension of a product (4.17(d)); triangular rank (5.19(d), 5.20(a), (c)); the general form (3.23).

- Downstream use: dim Π_i A_i = Σ_i dim A_i (4.17(d), the filed headline), 8 clauses: scale G → HyperfiniteLengthCategoriesPartII filed §2; R_G → its §§5–6; signature → 1.2; length category → 2.4; G-small I → its §7(d); legal family of objects → 3.9(a) with HyperfiniteLengthCategories filed §9(b); product object and dim → 4.15(b), 3.9(c); residue sum → Part II filed §12(b).
- Downstream use: a block-triangular D with injective diagonal blocks is bijective (5.19(d)), 6 clauses: legal score w → HyperfiniteLengthCategories filed §10; eval_i, single_i → 4.15(b)–(c); injective, bijective → 3.13(a); legal A → 3.9(a); G-small I → Part II filed §7(d); maps of ΠA → 3.12(a).
- Downstream use: the leakage laws the later parts take (2.8, 3.14(b)), 3 clauses: D → 2.7; laws in R → 0.21 (the planned section) with ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.3; contraction under maps and relations → 3.12(d), 3.14(b).

### Copyright

Fifteen passages set beside the sources: the eight of OAI26TSF listed above and the docstrings and statements of Obs, Signature, Join, Weight, Peel, HSum and Tel in OAI26lib. The README's comparisons are in its own words; the longest run shared with the manuscript is the mathematical phrase for a meet as the kernel of the map to the sum of the quotients. Arrangement: the manuscript's §7.3 (family axioms, linear systems on sums, quotient by length zero) is not the README's order; the library is a folder of files, five of which (ZoneDim, Leak, Pi, Codiag, Advance) are split across two sections each, and the order of the sections is the one the `*Needs:*` lines force.

Source independence: 15 passages compared with 2 sources, none shared; largest share OAI26lib, 23 of 33 source citations on the Locators lines; contents compared with OAI26TSF §7.3 and the file list of OAI26lib: independent in arrangement, though every statement of 1.1–5.20 restates a declaration of OAI26lib, as the README says.

Research link: length categories are the framework of §7.3 (Definition 7.10 and after) of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", whose formal library uses them towards its results on zeros and ranks of elliptic curves and on Ш; rests on the README's Summary and on OAI26TSF §7.3, which I read. No refereed source.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics. Three headlines (rank–nullity, 4.17(d), 5.19(d)) and the central notion are carried by the OpenAI collection (preprint and Lean library, openai/math, 2026, unrefereed; read from the files), which the maintainers' decision 1 covers. The fourth headline (2.22, 3.23) and 0.21 are written in the roadmap, carried by neither development and by no refereed source I found; decision 1 does not cover them. No source author matches the pull request's author.

Filed text: 20 sections compared, with the unnumbered paragraphs (scope, statuses, legality, owned elsewhere, comparison, notation, why it matters, sources); departures: none. The repair changed Checks, `*Needs:*` lines and Conventions only; no filed statement, status or citation moved. The comparison "NonstandardExtensionsAndTransfer §§3, 6" of the filed text follows that roadmap's numbering to its §§2.3 and 3.6.

## Not verifiable

- HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII have no README anywhere, so no section id of theirs could be resolved; their clauses were read in their filed texts.
- Nothing was elaborated: this lane does not elaborate, and the design has no Lean file.
- Ownership against the open pull requests was checked through the search tool and the closest-roadmap lists, not by reading every open roadmap.
- TateShafarevichFiniteness, named in the Summary as the roadmap of one end goal, is in no list I have; the name is the filed text's.

## Source issues

- none

## For the human reviewers

- Scope: 2.22 and 3.23 (the Summary's fourth headline) and 0.21 are the roadmap's own generalisations ("written here" on their Locators lines); neither formal development and no refereed source states them. 2.22(c) is linear algebra in Mathlib.
- Scope: both sources (OAI26TSF, OAI26lib) are machine-written and unrefereed by their repository's own description; the manifest records this.
- Licence: every statement of 1.1–5.20 restates, file by file, declarations of the Apache-2.0 library openai/math (lean/OAI/NumberTheory/RankCircuits/HX and EllipticRank/HX, commit 25d68c0).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "67ae22b9c4d99e22049da1be8f603e43c8b2f806", "job": "REV-DESIGN-HyperfiniteLengthCategoriesPartIII~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x27"} -->
