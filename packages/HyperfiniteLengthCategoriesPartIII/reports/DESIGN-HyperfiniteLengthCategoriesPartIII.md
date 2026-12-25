# Design report: DESIGN-HyperfiniteLengthCategoriesPartIII

Deliverables: `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, `packages/HyperfiniteLengthCategoriesPartIII/design/plan.json` (23 targets, no gaps), `packages/HyperfiniteLengthCategoriesPartIII/sources.toml` (`sources check`: 0 problems).

## What the design covers

The design carries all twenty filed sections, at the filed generality and with the filed statuses, in the five filed layers. Section ids follow the family convention: filed §k is §L.k, with L its layer, and the clause letters are kept (§7(c) is §2.7(c), §17(d) is §4.17(d)). The README's Conventions give the table. This keeps every citation by the roughly forty consumer targets readable (triage C1).

| Layer | Sections | Subject |
| --- | --- | --- |
| 0 | 0.21 | the filed Γ-reading of ContinuousRankLatticesAndFiltrationsPartIII (relative ranks in a linearly ordered abelian group) |
| 1 | 1.1–1.3 | precisions and precision orders; signatures and coherence; the ordinary signature (T2) |
| 2 | 2.4–2.8, 2.22 | the axioms; pins; the zone lattice; detection, rank–nullity, modularity; leakage; algebraic length categories (G1) |
| 3 | 3.9–3.14, 3.23 | objects; descending wire maps and binary products; relations and graphs; maps, images, kernels; isomorphisms, Aut and End; subobjects and quotients; the calculus in every algebraic length category (G1) |
| 4 | 4.15–4.17 | hyperfinite products and meets; codiagonal, sums and joins; weights and the dimension of a hyperfinite product (headline) |
| 5 | 5.18–5.20 | telescoping of maps; peeling and triangular rank; iterated composites and their costs |

Decisions, each also in the README:

- **The filed addition to ContinuousRankLatticesAndFiltrationsPartIII is §0.21, a section of this roadmap.** The filed §8 cites CRLF-III §§2.1 and 2.3 "with the addition, to its Conventions" (triage C4). CRLF-III is not on main: it is in open PR #7443, earlier in ORDER, line 7. The brief's rule for gaps sends a statement whose owner is "a roadmap still in a pull request" into this roadmap, "in a section of its own that says where it belongs". So 0.21 states the filed addition with its content unchanged (the same clause list, the same readings, the same exclusions, the same route with its one change), and it says that it belongs with CRLF-III's Conventions. §2.8 then cites CRLF-III §§2.1 and 2.3 with 0.21, as filed. The plan has no gap, and the package adds nothing to CRLF-III. I read CRLF-III §§2.1–2.3, 3.1 and 3.2 at both the board copy and the PR head (`roadmaps show`). They agree on these sections, and every one of them is real-valued.
- **HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII are board targets only.** Both are triaged and not designed. Neither is in ORDER, on main or in an open PR. They are cited in the family form: their filed §k(x) is their section L.k(x), with L the layer their triage fixes (Part I: 1 = §§1–3, 2 = §§4–5, 3 = §§6–8, 4 = §§9–13; Part II: 1 = §§1–4, 2 = §§5–7, 3 = §§8–9, 4 = §§10–13, 5 = §14). The Conventions state this mapping. On Needs lines and in Dependencies paragraphs they use the bare form, with the full name before every id (`HyperfiniteLengthCategoriesPartII 4.13`), as the board does for board-only suppliers. Prose keeps `§`.
- **G1 (triage) is carried as 2.22 and 3.23.** 2.22 defines algebraic length categories over (Γ, P, N) with N_⊤ = {0}. It proves that every length category at G is one, and gives two instances: finite-dimensional vector spaces, and graded pairs (two precisions, Γ = ℤ ×ₗ ℤ). 3.23 states that the listed statements of Layers 2–3, and the weight laws, hold in every algebraic length category. The filed sections stay targets with their own routes. 3.23 says they follow from it through 2.22(b). Of triage's two options I took the second (state the filed sections, record G1 with routes that read verbatim). The first would have changed every filed section's Needs.
- **New ids** 0.21, 2.22 and 3.23 are above the filed range 1–20, as NonstandardExtensionsAndTransfer did for its own additions (0.13, 1.14, 5.15).
- **Statability (C6).** The Conventions state the plan for `Suggested.lean`. The signature is an explicit parameter; no definition rests on a proof left open (subobject constructions go through the hull of 3.9(d)); 3.13(b) and 5.20(a) stay existential. The stated sections are listed. 3.23 can be stated against Mathlib alone, which gives the package a headline that does not depend on the companion files of Parts I–II.

## Adversarial pass

The computations were done by hand. Rows 14 and 15 were brute-forced in pure Python in my scratch directory: subspaces of 𝔽₂³, and the 16 linear maps on 𝔽₂².

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.21 Γ-reading of CRLF-III §§2.1–3.2 | Γ = ℤ ×ₗ ℤ, chain 0 < a < b, val (0,0), (0,1), (1,0) | rel(b, a) = (1, −1) > 0, rel(a, b) = 0; rd(0,a) + rd(a,b) = (0,1) + (1,−1) = (1,0) = rd(0,b); n·(0,1) < (1,0) for all n | holds; Γ non-archimedean, so no real-metric route applies | Check added |
| 0.21, 2.2(f) lattice bounds via 2.2(e) | subspaces of 𝔽₂², u = a = ℓ₁, b = ℓ₂ | rd(ℓ₁,0) + rd(ℓ₁,𝔽₂²) = 1 + 1 ≤ rd(ℓ₁,ℓ₁) + rd(ℓ₁,ℓ₂) = 0 + 2 (equality); each bound 1 ≤ 2 | holds, attained | Check added |
| 0.21, 3.1(a) in Γ | a ≤ b, val b ≤ val a, val strictly increasing | a < b would give val a < val b | holds without a metric | route sentence added |
| 1.1(a) vanishing | x = 0 at every s; x = 1 at ⊤; the reversed relation | val 0 = 0 ≺ val s.u (s.u > 0); 1 > v(G)^(−1) since v(G) ≥ 2, so 1 is not G-tiny | holds; the reversed relation makes nothing vanish, so (D) fails at U = V | 2 Checks |
| 1.1(c) precision orders | ⊆[s] = ≤ for all s; ⊆[⊤] = ≤ and ⊆[s] = all pairs for s ≠ ⊤ (s = (G, 2)) | both satisfy the three laws; ≡[(G,2)] identifies all elements | ≡[s] ≠ equality away from ⊤ | Check |
| 1.2(b) coherence | zero knobs; ordinary knobs, I = [2], A = ℤ | all identities 0 = 0; subtotal_{0}(x) = x_0, codiag x = x_0 + x_1, x_0 + x_1 = x_1 + x_0 | holds; the wrong rule subtotal_(p+i) = subtotal_p gives codiag = 0 ≠ id∘… | 2 Checks |
| 1.3 arity = testable | I = ℕˢ (not internally finite) | subtotal = 0, so subtotal_{0} = 0 ≠ eval_0 | coherence needs internally finite arities; testable ⇒ internally finite (HyperfiniteLengthCategories filed §8(b); library Testable.finite) | sentence added in 1.3(a); Check |
| 2.4 (D) independent | subspaces of K², len ≡ 0; len = dim | 0 − 0 = 0 vanishes while K² ⊄ 0; with dim, 2 − 0 ≠ 0 | (D) does not follow from (E), (M), (Z), (RN) | Check |
| 2.4 strict length at ⊤ (filed Check) | U ⊆ V at ⊤, len U = len V | (D) at ⊤ and 1.1(a): V ⊆ U; (E) | holds | kept |
| 2.5(c)–(d) | I empty; I = {i} | Π_∅ A = {0} by (T), Σ_∅ = 0; pi(x) = single_i x_i, Σ x = x_i | consistent with codiag∘single_i = id | 2 Checks |
| 2.6(b), (d) | where(U, id, V) | same elements as U ⊓ V at every s, so equal by (E) | consistent | Check |
| 2.6(a), 2.7(a) at a coarse precision | graded pairs, wire (0,K), U = (0,K), ⊥ | D(U, ⊥) = (0,1) ∈ N_c; D ≠ 0 | U ⊆[c] ⊥ while U ≰ ⊥: order tested at ⊤ | Checks in 2.6, 2.7, 2.22 |
| 2.7(c)–(d) | two lines in K²; projection K² → K | 0 + 2 = 1 + 1; D = 1 = 2 − 1; dim f(K²) = 1 < 2, kernel a line, 1 + 1 = 2 | holds; equality in (c) needs injectivity | Checks |
| 2.7 asymmetry | line U ≤ K² | D(U, K²) = 0, D(K², U) = 1 | argument order matters | Check |
| 2.7(d), 2.8(a)–(b) exhaustively | all 16⁴ quadruples of subspaces of 𝔽₂³ with dim | modular law, dim(U⊓V) + dim(U⊔V) = dim U + dim V, D = dim(U⊔V) − dim V, the 2 identities and 4 inequalities of 2.8(a)–(b) | 0 failures | none |
| 2.7(c), 2.7(e), 2.8(e), 3.12(b), 3.12(d), 3.14(b) | all 16 linear maps 𝔽₂² → 𝔽₂², all 25 pairs (U, V) | rank–nullity on U, dim where = dim U − D(fU, V), D(fU, V) = D(U, f⁻¹V), contraction of images and preimages, f(U ⊓ f⁻¹V) = fU ⊓ V, f⁻¹(V ⊔ fU) = f⁻¹V ⊔ U; equality for injective / surjective f | 400 cases, 0 failures; equality cases 0 failures | none |
| 2.8(e) strictness | f(x,y) = (x,0), U = 𝔽₂(0,1), V = 0 | D(U,V) = 1, D(fU, fV) = 0 | strict | Check |
| 2.8(b) triangle | lines ℓ₁, ℓ₂, ℓ₃ of 𝔽₂² | D(ℓ₁,ℓ₂) = 1 < 1 + 1 via ℓ₃; = 0 + 1 via 𝔽₂² | strict and attained | Check |
| 2.8(d) route | where(R, g, Q) ≤ where(R, f, V) | the hypothesis says exactly this at ⊤ | holds | none |
| 2.22(c)–(d) axioms | vector spaces; graded pairs | (D): U ≤ V, V ≤ U iff equal dims (`Submodule.eq_of_le_of_finrank_eq`); at c, V_E ⊆ U_E iff dim V_E = dim U_E iff len V − len U ∈ {0} × ℤ; (M) for lex order; (RN) componentwise | hold | new section |
| 2.22(b) | length category at G | N_⊤ = {0} by 1.1(a); the binary identities are in coherence | holds | new |
| 3.9 subquotients | (K³, P, ℓ), (K³, P, 0) | dim 2 − 1 = 1, subobjects ℓ and P only; dim 2 | the denominator counts | 2 Checks |
| 3.10(a) descent | Z = (K,K,K), X = (K,K,0), id | num → num, but den_Z = K ⊄ 0 | descends X → Z only | Check |
| 3.10(a) kernel term | projection (K²,K²,0) → (K,K,0), U = ⊤ | 1 + 1 = 2 | holds | Check |
| 3.11(b), (d) | full relation and diagonal on (K,K,0); graded pairs X = Y on (0,K), R = X × Y | 1 + 1 = 2, not a graph; 0 + 1 = 1, graph of id; at c X_c = Y_c = {0} so a graph; vert R = Y ≠ ⊥ | "graph at ⊤ ⇒ graph at every s" holds, its converse fails | 2 Checks |
| 3.12(b) f(f⁻¹V) = range f ⊓ V | f = 0, V = ⊤, Y ≠ 0 | f(f⁻¹⊤) = ⊥ = ⊥ ⊓ ⊤ ≠ ⊤ | the wrong identity f(f⁻¹V) = V fails | Check |
| 3.12(d) | f(x,y) = (x,0) on K²: U = K², V = 0; U = ker f | 1 = 1; 0 = 0 | holds | Check |
| 3.13(a) | K → K², x ↦ (x,0) | injective, rank 1 = dim X, dim Y = 2 | not bijective: the hypothesis dim Y ≤ dim X is needed | Check |
| 3.13(c) non-abelian | X = 𝔽₂² | 16 endomorphisms, 6 units = bijective ones; Aut ≅ GL₂(𝔽₂) ≅ S₃ permutes the 3 lines, fixes ⊥, ⊤ | holds; non-abelian group | Check |
| 3.14(a)–(b) | (K³,K³,0)/plane; f : K → K², U = K(0,1), V = 0 | dim 1 = 3 − 2; D(f⁻¹U, f⁻¹V) = 0 < 1 | strict without surjectivity | 2 Checks |
| 3.23(b), 4.17(a) weights | w = dim², w = c·dim, w = 0 | grading k² + r² ≤ (k + r)²; w(K × K) = 4 > 1 + 1; c·dim satisfies all three | the product bound is independent of grading | Check |
| 4.17(a) split case | f : K² → K first projection, g : K → K² inclusion, U = K², V = K | 2 = 1 + 1; every x = (x − gfx) + gfx with x − gfx ∈ ker | holds | none |
| 4.15 degenerate | I empty; U not legal | Π_∅ X = {0}, ⋀_∅ U = diag⁻¹(⊤) = ⊤; ΠU = ⊥, so eval_i(ΠU) = ⊥ | ≤ always holds, = needs legality | 2 Checks |
| 4.16 degenerate | I empty; I = {i}; U not legal | ⋁ = ⊥; ⋁ = U_i; ⋁ = ⊤ | U_i ≤ ⋁U holds for every family; the least-upper-bound clause needs legality | 2 Checks |
| 4.16(a) route | Z(p) = U ⊔ subtotal_p(Π_I U) | subtotal_(p+i) = eval_i + subtotal_p and eval_i(Π_I U) ≤ U give Z(p + i) ≤ Z(p); Z(∅) = U | holds with HyperfiniteLengthCategoriesPartII §4.13(c) | none |
| 4.17(d) (filed Check) | I empty; A not legal | ΠU = ⊥, dim 0 = empty residue sum; num = den, dim 0 | legality needed | kept; I removed my own added clause "Σ dim A_i need not vanish" (the residue sum of a non-legal family is not specified) |
| 4.17(e) | I empty | ⋀_∅ = ⊤: D(W, ⊤) = 0 ≤ 0; ⋁_∅ = ⊥: D(⊥, W) = 0 ≤ 0 | holds (W ≤ ⋀_i W, ⋁_i W ≤ W) | route note |
| 5.18(e) | id + id = 0 on Y = X ≠ 0 (order-2 wire), f = id, b = 1; b = 0 | f + f = 0, kernel X ≠ ⊥; b = 0 gives f | the hypothesis is needed | 2 Checks |
| 5.19(a) | I = {1, 2}, w_1 < w_2 | p(1) = {2}, p(2) = ∅; Σ_i (Y(p(i) + i) − Y(p(i))) = Y(I) − Y({2}) + Y({2}) − Y(∅) | holds | none |
| 5.19(d) | 1 × 1 blocks over 𝔽₂, w_0 < w_1 | the condition kills only D₀₁; [[1,0],[1,1]] has det 1; [[1,1],[1,1]] has det 0 with injective diagonal | the vanishing condition is needed | Check |
| 5.20(a) composition order | f_0 = [[0,1],[0,0]], f_1 = [[0,0],[1,0]] | f_1∘f_0 = [[0,0],[0,1]], f_0∘f_1 = [[1,0],[0,0]] | convention pinned (advance(k + 1) = f_k∘advance(k)) | Check |
| 5.20(c) | n = 0; n = 1; p < 0 | res(0) = 0: 0 ≤ 0, ker id = ⊥; res(1) = 1: the hypothesis at i = 0; n ≥ 1 forces p ≥ 0 | holds | 2 Checks |
| Context (rule 2) | every section of Layers 4–5 | each opens with "Let I be G-small"; s.q-small is stated where memberships at s are used; legality per clause, as in the library's variable blocks (e.g. Obj.dim_pi under [G.Small I] with Legal A) | in scope | none |
| Duplication (rule 9) | Mathlib `Order/ModularLattice.lean`; lattice valuations; Tau Ceti | no relative-rank calculus with values in an ordered group; Tau Ceti has only `TauCeti.IsSubmodular` (one inequality) | nothing to cite | none |

No filed statement was found false.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None. When ContinuousRankLatticesAndFiltrationsPartIII is next revised, its Conventions can take the Γ-reading. 0.21 would then become a citation.

## Gaps

None. `plan.json` has `"gaps": []`. The filed addition to CRLF-III is 0.21, a section of this roadmap (see Decisions).

## Ownership against open pull requests

Checked by object with `roadmaps grep` over main and the 495 open roadmap PRs ("leakage", "hyperfinite (product|sum)", "length categor(y|ies) at a scale", subquotients with rank–nullity, ordered-group-valued isotone/positive valuations), with `roadmaps overlaps` (no entry for this name), with the board packages, and with the triage's searches. The results:

- NonstandardExtensionsAndTransfer (#8484) treats hyperfinite sums in ultrapowers. It is a comparison only, at its §§2.3 and 3.6 (the filed §§3, 6 in its numbering).
- DimensionModulesAndDefinableSubspaces (#7645) is a comparison only, at §§1.1, 3.4, 4.1 and 4.6. I read these at its head, and they match the filed comparison.
- The "leakage" hits are other senses.
- No other match.

This roadmap owns its objects. No declaration name of the design is a name of a roadmap I can read; the plan's proposed names avoid the library's names (HX, Obs, Obj, Sub, leak).

## Sources

- OAI26TSF and OAI26lib, as recorded by triage. I updated `cited_for` to the design's ids and the OAI26lib version note.
- The locators of the manuscript were rechecked against the extraction:
  - Definition 5.1, line 3622, p. 73;
  - Definition 7.10, line 6527, p. 132;
  - §7.3.4, line 6611, p. 134;
  - the triangular paragraph, line 6649, pp. 134–135;
  - the partial products, line 6668, p. 135;
  - Definition 7.12, line 6704, p. 136;
  - §7.3.5, line 6758, p. 136;
  - Definition 7.13, line 6763, and Definition 7.15 and Lemma 7.16, lines 6777 and 6780, p. 137.
- All 34 other library files named by the filing were fetched into a scratch manifest kept outside the package. I read their declarations, and the README names declarations, not line numbers.

**Sources I could not read.** `RC/HX/Hom.lean`: the sources service returns "unrecognised file, not a document", as it did at triage. §3.12 cites it by file only. Its statements are checked through Image.lean, Factor.lean, Iso.lean and Quotient.lean, which use its maps, graphs, composition and group structure. No `needs-references.toml` is written: the work (OAI26lib) is certified, and every statement of 3.12 has its route written here.

**References and new statements.** The two OpenAI texts are the only entries of `## References`. I take as new with them:
- the axiomatic notion of a length category at a scale (precisions, pins, zones, (D), (LI), (T)), together with its precisions, signatures and the ordinary signature;
- the derivation, in this form, of the calculus of Layers 2–5 from those axioms.

The classical counterparts are cited to Mathlib, not to the source: rank–nullity and the modular law of subspaces, the Galois connection of image and preimage, and block-triangular determinants. The relative-rank laws are CRLF-III's.

## Dependency check

```
candidate: HyperfiniteLengthCategoriesPartIII is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartIII (the intake inserts it when its design is accepted)
depcheck: 124 roadmaps, 562 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The placement after CRLF-III comes from the depcheck's view: it cannot see HyperfiniteLengthCategories or HyperfiniteLengthCategoriesPartII, which are board targets not yet in ORDER. The intake should insert this roadmap after both, and after NonstandardExtensionsAndTransfer, their supplier.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c)
sections: 0 finding(s) against 2a3f46720644 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Both checks were run again on the final README, with the same output (depcheck 0 problems, 562 edges; sections 0 findings; both exit 0).

Other scans of the final README (the worker's gates module, read-only):
- `scan_process_residue`, `scan_private_paths`, `scan_latex`, `scan_tex_residue`, `scan_pr_numbers`, `scan_layer_ids`, `scan_target_ids`, `scan_long_fences` and `scan_dropped_names`: all empty.
- `roadmaps resolve`: Lean names, none unresolved. The cross-roadmap leads are HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII ("no roadmap on main or in an open pull request"), which are the expected board-only suppliers.
- Every backticked Mathlib name was confirmed in the pinned source (several through `to_additive`).

## Risks for the reviewer and the intake

- **Supplier ids of Parts I and II are predicted.** Neither design exists. The README uses the family's L.k convention. Part II's triage (its G1) instead prescribes headings "k.n with k the filed section number". If Part II's design takes that form, every Part II citation here maps one-to-one through the Conventions paragraph and needs a mechanical update.
- **0.21 versus the filing's "addition to CRLF-III's Conventions"**: see Decisions. Consumers that cite "the addition written in HLC-III §8" find it at 0.21, named so in the Conventions.
- **C9.** The planned ObstructionToMixing should cite 0.21 rather than write a second Γ-reading.

## Filed text

| Filed section | Here | Status of the carry |
| --- | --- | --- |
| Scope paragraph | Summary, Layers, Scope and ownership | reworded; the five filed layers are kept, and Layer 0 is added (below) |
| "What the statuses mean" | Conventions, Sources and statuses | reworded; T1/T2 as filed, and the filing's own lines are marked as written here |
| "Legality" | Conventions, Legality | reworded |
| "Owned elsewhere and not restated" | Scope and ownership; Exact supplier contracts | reworded; Part I/II ids in the L.k form of the Conventions |
| "Comparison, not input" | 2.7 Comparison; Scope and ownership | reworded; NonstandardExtensionsAndTransfer §§3, 6 follow that roadmap's own numbering to §§2.3, 3.6 |
| "Notation and conventions" | Conventions, Notation | reworded; the library file abbreviations become RC/HX and ER/HX, cited by declaration, never by line (triage C2) |
| §1 | 1.1 | reworded; (b) cited: HyperfiniteLengthCategoriesPartII §§1.2(c)–(d), 4.12(a), as filed |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded (T2) |
| §4 | 2.4 | reworded; the Check is kept |
| §5 | 2.5 | reworded |
| §6 | 2.6 | reworded |
| §7 | 2.7 | reworded; the closing remark is kept and reads through 0.21 |
| §8 | 2.8; addition at 0.21 | reworded; the addition in its Needs moved to 0.21, a section of its own, because CRLF-III is in a pull request (brief's gap rule); content unchanged |
| §9 | 3.9 | reworded |
| §10 | 3.10 | reworded |
| §11 | 3.11 | reworded |
| §12 | 3.12 | reworded |
| §13 | 3.13 | reworded |
| §14 | 3.14 | reworded |
| §15 | 4.15 | reworded |
| §16 | 4.16 | reworded |
| §17 | 4.17 | reworded; the Check is kept |
| §18 | 5.18 | reworded |
| §19 | 5.19 | reworded; the filed sentence on elementary linear algebra is kept as a Comparison, with Mathlib `Matrix.BlockTriangular.det` |
| §20 | 5.20 | reworded |
| Why it matters | Summary (end goal: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness through Parts IV–VI) | reworded |
| Known sources | References; sources.toml | manuscript cited by printed number and page; library by file and declaration |

## Beyond the filed text

- Layer 0 and §0.21 hold the filed addition as a section of this roadmap.
- §2.22 defines algebraic length categories, with the instances (b) length categories at G, (c) finite-dimensional vector spaces and (d) graded pairs. §3.23 proves the calculus of Layers 2–3 and the weight laws in every such category (triage G1).
- Checks beyond the two filed Checks: 0.21 (2), 1.1 (3), 1.2 (2), 1.3 (2), 2.4 (1 added), 2.5 (2), 2.6 (2), 2.7 (4), 2.8 (3), 2.22 (2), 3.9 (2), 3.10 (2), 3.11 (2), 3.12 (2), 3.13 (2), 3.14 (2), 3.23 (2), 4.15 (2), 4.16 (2), 4.17 (1 added), 5.18 (2), 5.19 (2), 5.20 (3).
- Conventions added: the numbering table; the L.k mapping for Parts I and II; junk values; terminology (not the abelian finite-length category of VectorBundlesAndIsocrystals Layer 4, triage C7); the plan for `Suggested.lean` (C6).
- 1.2: the remark that coherence asks no associativity or bilinearity of composition.
- 1.3(a): the reason that testable types are internally finite (HyperfiniteLengthCategories filed §8(b)).
- 2.4: no statement uses (O) (C8).
- 5.19: a comparison with Mathlib `Matrix.BlockTriangular.det`.
- Downstream consumers: from the triage's consumer list.

## Doubts about the filed text

- None on the mathematics: every route was checked (table above), and every filed status stays.
- I could not open `RC/HX/Hom.lean` (above). The filed status of §12, "proved in the collection's Lean development", stays.

## Suspicious text

None. The filed text, the triage, the library files, the manuscript extraction and the other roadmaps were read as data. None of them gives an instruction to the agent.
