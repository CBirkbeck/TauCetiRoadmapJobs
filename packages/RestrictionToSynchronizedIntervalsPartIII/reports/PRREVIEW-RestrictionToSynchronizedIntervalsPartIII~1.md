# Review of RestrictionToSynchronizedIntervalsPartIII (pull request #9483 at 538a9fc)
**Verdict:** accepted

**Summary.** No finding. I recomputed every statement and Check in the sample, together with the headline theorems, and they hold. Each sampled statement agrees with the formal library's declaration at commit 25d68c0 in its hypotheses and constants, and every supplier section a line of needs cites exists and states what it is used for. There are two small corrections: the description's account of which roadmaps must merge first, and the consumer entry for Part V. There is also one format note; none of the three blocks. One question is left for the human reviewers: four suppliers exist so far only as accepted designs on the board.

## C01 — The description says every prerequisite that is not on main is in its merge-order paragraph, but five of the README's suppliers are missing from it

A maintainer who follows the merge-order paragraph could merge this roadmap before roadmaps it depends on. The description says "The open pull requests that must merge first are in the merge order below. Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite."

Two groups of suppliers contradict this:
- HyperfiniteLengthCategories, its Parts II and III, and VerticalFluxReduction are cited 77 times, on 16 of the 19 lines of needs (for example 1.1, 1.2, 2.8, 3.13 and 5.16). They are not on main and have no roadmap pull request.
- RestrictionToSynchronizedIntervals is a prerequisite through §4.12(a) on the line of needs of 1.7. It is the open pull request #9486, and the merge-order paragraph does not list it.

A sentence that would be right: "It also needs HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and VerticalFluxReduction, which have no pull request yet and must reach main first, and RestrictionToSynchronizedIntervals (#9486)."

## C02 — The consumer entry for RestrictionToSynchronizedIntervalsPartV says it uses the pencils of 1.2, but Part V uses only 1.7(b)

Downstream consumers, line 669, says Part V "uses the pencils of 1.2 and the telescoping on an interval with its quadratic and chunk forms (1.7(b))". The description says the same: "Parts V to VII, the pencils".

Part V at the head of its pull request (#9491 at 0973ba4) cites this roadmap only as §1.7. Its table of short references has the single row "7 → 1.7", and its lines of needs for 2.6 and 2.10 name §1.7. Both of its citations are of the interval rule, in its chunk and quadratic forms. It cites no part of 1.2.

The fix is to drop "the pencils of 1.2 and" from the entry. In the description, "Parts VI and VII, the pencils; Part V, the telescoping on an interval" would be right.

## N01 — The section sign can come back now for RestrictionToSynchronizedIntervals

The Conventions (line 49) cite five suppliers as the roadmap's name followed by the id, with no section sign. I ran the content repository's citation reader on a tree holding every supplier text. It reads each such id as a section of the roadmap named before it, including ids this roadmap also uses, such as HyperfiniteLengthCategoriesPartIII 3.12, 3.13, 4.15 and 5.18. No edge is lost.

RestrictionToSynchronizedIntervals is now an open pull request, though. With the sign, the automatic section check resolves RestrictionToSynchronizedIntervals §4.12 against that head. Without it, the check skips the citation. The sign could return for that roadmap now, and for the other four once they are in the repository.

## Verified sound

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 0.20(a), strict calculus | ℤ/4 calculus over ℤ, arity one, A = 0, B = 1, c = (0, 2); field calculus, B = 1, A = −diag(c) | ℤ/4: 4W = 0, W ≠ 0, so 2 is not injective; 1 > 0 + ½ (fails). Field: (N−1)·N = N·(N−1) | holds; injectivity hypothesis needed |
| 0.20(a), route | the derived step rel(ES, X) + rel(Y_i ⊓ W_k, X) ≤ rel(Y_i, X) + rel(W_k, X), telescoped | summing k = 1..N−1 gives (N−1)·rel(ES, X) + rel(W_N, X) ≤ Σ rel(Y_i, X); each cited rule found in DimensionModulesAndDefinableSubspaces §§2.4, 3.4, 4.1, 4.6 | holds |
| 0.20(b) and both Lean theorems | N = 0, 1, 2; V = V′ = K, A = 0, B = id; c = (0, 0) and (0, 1); infinite-dimensional V, A = id, B of rank 1 | N = 0: 0 ≤ 0; c = (0, 0): 1 > 0; c = (0, 1): 1 ≤ 1; infinite case: 1 > 0 + 0 in finrank | true as stated; distinctness and finite rank are both needed |
| 0.20(b), vector-space proof | K³, A = −diag(0, 1, 2), B = id, c = (0, 1, 2); proof through B⁻¹W_k ⊇ P_i⁻¹W_k | ranks 2, 2, 2; 2·3 = 6 ≤ 6; 2·2 = 4 ≤ 6 | holds |
| 1.1(b), insertion bound | I = {i}; K² with two distinct lines, X = 0 | 0·r + D = D; hypothesis r ≤ 2 and conclusion r ≤ 2, equal at r = 2 | holds |
| 1.2(b)–(c) | K², A = diag(0, 1), c = (0, −1, 5); t₂ the swap | ranks 1, 1, 2: 4 ≤ 4; −swap⁻¹(K(1, 0)) = K(0, 1) ⊄ K(1, 0) | holds; the stability hypothesis of (c) is needed |
| 1.3, torsion-free objects | id + id = 0 with dim > 0; the zero object | scalar(2) = 0 is not injective; odd scalars act as id; the zero object is torsion-free | holds; matches library class Flat and its four instances |
| 1.4(c), headline | Y with id + id = 0, t = (0, 2); K³, t = (0, 1, 2) | dim Y > 0 = 0 + 0; 6 ≤ 6 and 4 ≤ 6 | holds; torsion-freeness needed; matches rank_affine (t not asked legal) |
| 1.5(a), (c) | A = id_K, B = id_K²; pre = post = id; K empty and a point | 2 ≤ 2; 2 > 1 without off-diagonal vanishing; 0 ≤ rank B; rank A ≤ rank B | holds; (c) proved through Q∘B∘P = A^K |
| 1.6(b), urn | f ≡ 1, g ≡ n − 1, u = v = 1; n = 0 | (n−2)(n+1) ≤ n(n−1), slack 2 = f(0) + f(n); n = 0: −2u·f(0) ≤ 0 | holds; identity Σ(n−2)f = Σ_i(...) − f(0) − f(n) recomputed |
| 1.6(c), walks | n = 0, grade 0 | no step can lower grade 0, so merit ≤ 0 is forced | holds; matches descend |
| 2.8(c), doubling | m = n = 1, m′ = n′ = 2; unfold(F)(3, 4) | four entries read(d, bit(F(0, 0), s, t)); = bit(F(1, 2), 1, 0) | holds; matches score_double |
| 2.9, one compression step | l = 1 | 0 ≤ (m + n + 1)·z | holds; matches score_step |
| 2.10, totals | n = 3 | shapes 0×2, 1×1, 2×0; outer two have rank 0 | holds |
| 2.11, vanishing (headline) | b = 100, d = 0; n = 100, l = 40 000; l = 1; k = 0 | 4 562 880 − 3 900 600 = 662 280 = 70b² − 382b + 480; 70 298 > 0; −n(n−3) < 0; steps(0) = 100 | holds; the general difference 70b² − 382b + 480 − 200bd + 360d recomputed |
| 3.12, forks | k = 2, m = 12, l = 0; m = k + 1; m = 1 | 24 < 33; k(k+1) = (k+1)k stalls; 0 ≤ loss | holds; margin 4k + 3 − (k − l) recomputed |
| 3.13(b), towers | k = 1, m = 8, e = 2, x = 100; act(5) = 0 | B = 32, 100 = 3·32 + 4, children 4..25 < 64; act(−7) = act(3) | holds |
| 4.14, layouts | \|I\| = 5; 3 bits; I = {1, 2} sandwich | k = 2, four primary codes; 3 bits needs 8 > 5; true [[A21, 0], [A11, 0]] vs exchanged reading [[A12, A11], [0, 0]] | holds; matches PEquiv lemmas (NonAssocSemiring) |
| 4.15(e)–(f), headline | \|coords\| = 6; route of (f) with depth(I) | depth 2, 24 entries, 3 distinct end matrices, 16 flips; zero rule needs M_end(false) and act(x·1) to store U | holds; (e) matches Loaded.store_all |
| 5.16, marquee | F(i) = −dim move(i)(U) | F(W) − F(0) = dim U; each step ≥ dim V(1) via injective bar(W − 1) | holds |
| 5.17, cursors | n = 10; x = 0, 1, x < 0; 5.17(d) | cursor(1) = 2^14 = 16384, logSize = 0.9704; cursor(x < 0) = 1; c = a², SectionPage (9) at (0, x, x) | holds |
| 5.18(b)–(d), headline | n = 10, j = 4; loft = 3, 2.5; logUnit = 14, W = 3; x = 1/3; U = ⊥ | 65536 = 2^14·4; ports 11, 9; k = 6 suffices (42 ≤ 64), k = 5 fails (42 > 32); lag(1/3) = 0; dim reach(⊥) = 0 | holds; matches length, splice, full |

- Source locators checked: OAI26TSF §17 (p. 455), Lemma 17.11 (p. 463), Theorem 17.15 (p. 467) and its proof (pp. 468–469), Definition 17.16 and Theorem 17.17 (p. 472); OAI26BSD Definition 3.62 (p. 85). All are correct, with the printed page read from the running head. 24 files of OAI26lib at 25d68c0 were opened and the statements of the 15 sampled sections compared; no sorry or axiom in them.
- Library declarations opened at the pins: `PEquiv.toMatrix`, `PEquiv.toMatrix_mul_apply`, `PEquiv.mul_toMatrix_apply`, `PEquiv.toMatrix_symm` (Mathlib/Data/Matrix/PEquiv.lean); `Module.IsTorsionFree` (Mathlib/Algebra/Module/Torsion/Free.lean); `LinearMap.finrank_range_add_finrank_ker`; `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self`; `Finset.prod_range_succ` and its primed form; Tau Ceti `Matrix.rank_add_smul_le_of_infinite` and `LinearMap.finrank_range_add_smul_le_of_infinite` (another statement, as the README says). The pins have no length category at a scale and no strict calculus.
- Cross-roadmap citations: 120 citations on 18 lines of needs, 50 distinct supplier sections, all opened (table below). The open suppliers were read at the heads the section check names; RestrictionToSynchronizedIntervals at #9486 (25ea784); the four board-only suppliers in their accepted designs.
- Automatic checks: the gate passes at this head. The dependency check reports 0 problems. The section check reports 0 findings. With the sign added to the sign-less citations, it gives 77 UNRESOLVED lines, all of them "no roadmap has that name" for the four board-only roadmaps. The content repository's own check on a tree with the designs gives 0 findings, and every edge is read as the named roadmap's.
- Elaboration: `lake env lean` on Suggested.lean gives only the two `sorry` warnings. `#check` types agree with 0.20(b) (field K, any V, V′, finite-dimensional ranges, injective c : Fin N → K, truncated N − 1). A one-tactic probe (simp, omega, positivity, rfl, decide, le_rfl) closes neither theorem.
- Filed text: 19 sections and the addition compared (board issue 42329); departures: none. 1.5(c), 4.14(e) and 4.15(f) are added more general targets, with the filed statements kept beside them; 0.20 is the filed addition, stated here because DimensionModulesAndDefinableSubspaces is still a pull request.
- Headline theorems: 1.4(c) (with 0.20), 2.11, 4.15(e)–(f), 5.18(b) and (d). 0.20(b) is stated in Lean. The module docstring names the others as not statable, with the missing carriers, and the pins confirm this. No padding.

Downstream use: 1.4(c), 9 clauses: length category at G → HyperfiniteLengthCategoriesPartIII §2.4; objects, maps, rank → HyperfiniteLengthCategoriesPartIII §§3.9, 3.12(b); Y torsion-free → 1.3(b); I nonempty G-small → HyperfiniteLengthCategoriesPartII §2.7(d); t : I → Z_G injective → VerticalFluxReduction §1.1; legal p → HyperfiniteLengthCategories §§4.9, 4.11; A + t_i·B → 1.3(a); #I → HyperfiniteLengthCategoriesPartII §2.7; Σ → HyperfiniteLengthCategoriesPartII §4.12(b).
Downstream use: 4.15(e)–(f), 7 clauses: X torsion-free → 1.3(b); legal action of the integer grid → 4.15(b), RestrictionSpacesOfStationsPartIII §2.7(a); paddles → 4.15(a), 4.14; ℤˢ-scalars → 3.13; stores and strain → 4.15(c); depth → 4.15(a), HyperfiniteLengthCategories §2.5; readiness → 2.11.
Downstream use: 5.18(b), (d), 10 clauses: marquee → 5.16; SectionPage → RestrictionSpacesOfStationsPartII §3.8; widths → RestrictionSpacesOfStationsPartII §1.1; reach → RestrictionSpacesOfStationsPartIII §2.10; full → 5.18(b) with 4.15(c); res → HyperfiniteLengthCategoriesPartII §2.6; link → 5.17(b); x + y ≈ w → HyperfiniteLengthCategoriesPartII §1.1, RestrictionSpacesOfStations §1.7(c); dial → 5.18(d), 3.12(b), 2.11, InterpolationAtRetainedPlacesPartII §1.9; cue, notches, ad → 5.18(c), RestrictionSpacesOfStationsPartIII §§1.3, 2.7(b).

Overlap check: read RestrictionToSynchronizedIntervalsPartV, InterpolationAtRetainedPlacesPartIV, RestrictionSpacesOfStationsPartIII, VerticalFluxReductionPartII and RestrictionToSynchronizedIntervals (scope and what they cite from here); I also searched every open head and main for pencil inequalities, torsion-free objects, the urn inequality, improvement walks, fork-readiness, paddles, marquees, cursors, reach, the dial theorem and turnstiles. Nothing is shared: Part V consumes 1.7 and Part I supplies §4.12(a) to 1.7(d). The only other hits ("hyperletter" in DiagonalNicholsAlgebrasAndPointedGeneration, "torsion-free object" in CompletedCohomologyAndLocalGlobalCompatibility) are other objects.

Dependency check: `depcheck: 172 roadmaps, 1000 edges, 0 problem(s)`.
Section check: `sections: 0 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, with the note that DimensionModulesAndDefinableSubspaces, ExtractionOfGaussianFlags, RestrictionSpacesOfStations with its Parts II and III, and InterpolationAtRetainedPlaces Parts II and III were read at their pull-request heads.

Source independence: 18 passages compared with 3 sources (OAI26lib: the statements and docstrings of 13 files behind 1.1–5.18; OAI26TSF: Theorem 17.15, its proof at the substitution estimate, Lemma 17.11 and Theorem 17.17; OAI26BSD: Definition 3.62). Nothing is shared beyond forced terms (partial flip, address bit, from width one to width two). Largest share: OAI26lib, 20 of 28 locators (OAI26TSF 6, OAI26BSD 2). Contents compared with OAI26lib, a folder of files with no table of contents, whose sections are ordered by their lines of needs, and with OAI26TSF §17, whose route through Lemma 17.11 the roadmap does not follow: independent.

Research link: Layers 1–5 are counterparts of the matrix-invariance and synchronization steps, Theorems 17.15 and 17.17(i) of OpenAI, Finiteness of Tate–Shafarevich groups (2026, unrefereed), which the collection's proofs of zeros of elliptic L-functions, rank equal to analytic rank and finiteness of Ш use; rests on the README's Summary and OAI26TSF §17 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and fit: 1.4(c), 2.11, 4.15(e), 5.18(b) and (d) are openai/math's rank_affine, vanish, Loaded.store_all, length, splice and full (read at 25d68c0). Field: mathematics. No cited author is the pull request's author. 0.20, written here, generalises independence of eigenspaces.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.20 | DimensionModulesAndDefinableSubspaces §1.1 | yes (head of #7645) | yes | calculi, (P1), (P6); hom a submodule |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.1 | yes (head of #7645) | yes | strict calculi |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.3 | yes (head of #7645) | yes | module of points W = F/N |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.4 | yes (head of #7645) | yes | points injective (c), (b), (d), (e) |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.1 | yes (head of #7645) | yes | lattice of subspaces, ⊔ and ⊓ by points |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.4 | yes (head of #7645) | yes | ⊥ from ⊥₁, images, kernels, tA ≤ B iff t ∈ hom |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.1 | yes (head of #7645) | yes | val modular, strictly increasing; rules of relative rank (b) |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.6 | yes (head of #7645) | yes | rank–nullity (b), needs only ⊥ |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes | residue sums, Σ of a constant (b) |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.13 | yes (board design) | yes | exact telescoping over predicates (d) |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (board design) | yes | splitting and triangle laws of D (b) |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.22 | yes (board design) | yes | f.d. vector spaces (c); Checks only |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (board design) | yes | quotients, induced maps (a); comparison of leakage (b) |
| 1.1 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (board design) | yes | products, block, single, meets (b), (c), (e) |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes | residue sums, Σ of a constant (b) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (board design) | yes | splitting and triangle laws of D (b) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.22 | yes (board design) | yes | f.d. vector spaces (c); Checks only |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | subobjects; U ≤ V, dim V ≤ dim U ⇒ U = V (c) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | copair (a), rank–nullity on subobjects (c) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | injective ⇒ bijective endomorphism (a); End ring (c) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (board design) | yes | quotients, induced maps (a); comparison of leakage (b) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (board design) | yes | products, block, single, meets (b), (c), (e) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (board design) | yes | weights (a), dim of products (c)–(d), D of meets (e) |
| 1.3 | ExtractionOfGaussianFlags §1.1 | yes (head of #9330) | yes | X^I, f^I, matrices of maps, entries of composites |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | binary products and their dimension (b) |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | injective ⇒ bijective endomorphism (a); End ring (c) |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (board design) | yes | quotients, induced maps (a); comparison of leakage (b) |
| 1.3 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (board design) | yes | products, block, single, meets (b), (c), (e) |
| 1.3 | VerticalFluxReduction 1.1 | yes (board design) | yes | Z_G, scalar, ring hom natural in X, constancy (b) |
| 1.4 | ExtractionOfGaussianFlags §1.1 | yes (head of #9330) | yes | X^I, f^I, matrices of maps, entries of composites |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes | residue sums, Σ of a constant (b) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 2.22 | yes (board design) | yes | f.d. vector spaces (c); Checks only |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | subobjects; U ≤ V, dim V ≤ dim U ⇒ U = V (c) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | binary products and their dimension (b) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | copair (a), rank–nullity on subobjects (c) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (board design) | yes | products, block, single, meets (b), (c), (e) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (board design) | yes | codiagonal, copi, joins (d) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (board design) | yes | weights (a), dim of products (c)–(d), D of meets (e) |
| 1.5 | ExtractionOfGaussianFlags §1.1 | yes (head of #9330) | yes | X^I, f^I, matrices of maps, entries of composites |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | binary products and their dimension (b) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | copair (a), rank–nullity on subobjects (c) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (board design) | yes | quotients, induced maps (a); comparison of leakage (b) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (board design) | yes | products, block, single, meets (b), (c), (e) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (board design) | yes | codiagonal, copi, joins (d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (board design) | yes | weights (a), dim of products (c)–(d), D of meets (e) |
| 1.6 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer and quotation |
| 1.6 | HyperfiniteLengthCategories 3.8 | yes (board design) | yes | testable types; probes of one level (b) |
| 1.6 | HyperfiniteLengthCategoriesPartII 2.7 | yes (board design) | yes | legal residue families, lifts (b), small types (d) |
| 1.6 | HyperfiniteLengthCategoriesPartII 3.8 | yes (board design) | yes | maxima (e), legal selection (f) |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes | residue sums, Σ of a constant (b) |
| 1.7 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer and quotation |
| 1.7 | HyperfiniteLengthCategories 3.6 | yes (board design) | yes | internal maps, predicates, finiteness, cardinality |
| 1.7 | HyperfiniteLengthCategories 3.7 | yes (board design) | yes | hyper arithmetic of ℕˢ, ℤˢ, ℝˢ |
| 1.7 | HyperfiniteLengthCategories 3.8 | yes (board design) | yes | testable types; probes of one level (b) |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | yes | ≼, ≺, ≤ₐ, =ₐ |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.2 | yes (board design) | yes | scales, moderate, tiny; (e) testable iff |I| ≼_H 1 |
| 1.7 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | R_G, val, res |
| 1.7 | HyperfiniteLengthCategoriesPartII 2.7 | yes (board design) | yes | legal residue families, lifts (b), small types (d) |
| 1.7 | HyperfiniteLengthCategoriesPartII 3.8 | yes (board design) | yes | maxima (e), legal selection (f) |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes | residue sums, Σ of a constant (b) |
| 1.7 | RestrictionToSynchronizedIntervals 4.12 | yes (head of #9486) | yes | pocket scale (a) |
| 2.8 | ExtractionOfGaussianFlags §1.1 | yes (head of #9330) | yes | X^I, f^I, matrices of maps, entries of composites |
| 2.8 | HyperfiniteLengthCategories 2.4 | yes (board design) | yes | internal types, internal versions (hyperletters) |
| 2.8 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer and quotation |
| 2.8 | HyperfiniteLengthCategoriesPartIII 5.18 | yes (board design) | yes | rank f = 0 iff f = 0 (a) |
| 2.10 | HyperfiniteLengthCategoriesPartII 3.8 | yes (board design) | yes | maxima (e), legal selection (f) |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes | residue sums, Σ of a constant (b) |
| 2.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes (board design) | yes | scales, moderate, tiny; (e) testable iff |I| ≼_H 1 |
| 2.11 | HyperfiniteLengthCategoriesPartII 2.7 | yes (board design) | yes | legal residue families, lifts (b), small types (d) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 5.18 | yes (board design) | yes | rank f = 0 iff f = 0 (a) |
| 3.12 | HyperfiniteLengthCategoriesPartII 3.8 | yes (board design) | yes | maxima (e), legal selection (f) |
| 3.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes | residue sums, Σ of a constant (b) |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | subobjects; U ≤ V, dim V ≤ dim U ⇒ U = V (c) |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer and quotation |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | injective ⇒ bijective endomorphism (a); End ring (c) |
| 3.13 | VerticalFluxReduction 1.1 | yes (board design) | yes | Z_G, scalar, ring hom natural in X, constancy (b) |
| 4.14 | RestrictionSpacesOfStations §1.3 | yes (head of #9131) | yes | u-guarded; rows off an injection (b) |
| 4.15 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer and quotation |
| 4.15 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (board design) | yes | quotients, induced maps (a); comparison of leakage (b) |
| 4.15 | RestrictionSpacesOfStations §1.3 | yes (head of #9131) | yes | u-guarded; rows off an injection (b) |
| 4.15 | RestrictionSpacesOfStations §1.7 | yes (head of #9131) | yes | station parameters; totally complex (b); 1/n ≺ 1 from (c) |
| 4.15 | RestrictionSpacesOfStationsPartII §1.3 | yes (head of #9230) | yes | coords = L × arch(k) |
| 4.15 | RestrictionSpacesOfStationsPartIII §2.7 | yes (head of #9112) | yes | integer grid, gloss (a), strut (b), grid actions (c) |
| 5.16 | ExtractionOfGaussianFlags §1.1 | yes (head of #9330) | yes | X^I, f^I, matrices of maps, entries of composites |
| 5.16 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | copair (a), rank–nullity on subobjects (c) |
| 5.16 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | injective ⇒ bijective endomorphism (a); End ring (c) |
| 5.16 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (board design) | yes | codiagonal, copi, joins (d) |
| 5.16 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (board design) | yes | weights (a), dim of products (c)–(d), D of meets (e) |
| 5.16 | InterpolationAtRetainedPlacesPartII §1.9 | yes (head of #9347) | yes | logUnit, base, slide, Canopy(g, W) with W moderate |
| 5.16 | InterpolationAtRetainedPlacesPartIII §1.1 | yes (head of #9349) | yes | tables; strut(table A) = track A for OK A, slide (c) |
| 5.16 | RestrictionSpacesOfStations §3.13 | yes (head of #9131) | yes | whole objects, byMap |
| 5.16 | RestrictionSpacesOfStations §5.19 | yes (head of #9131) | yes | heights as weights (a) |
| 5.16 | RestrictionSpacesOfStationsPartII §1.4 | yes (head of #9230) | yes | sheets, V(x), height, unit |
| 5.16 | RestrictionSpacesOfStationsPartII §2.7 | yes (head of #9230) | yes | plates with vx |
| 5.16 | RestrictionSpacesOfStationsPartII §3.8 | yes (head of #9230) | yes | SectionPage (2), (6), (9) |
| 5.16 | RestrictionSpacesOfStationsPartIII §2.7 | yes (head of #9112) | yes | integer grid, gloss (a), strut (b), grid actions (c) |
| 5.16 | VerticalFluxReduction 2.3 | yes (board design) | yes | spellings by descending arrows |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | binary products and their dimension (b) |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | copair (a), rank–nullity on subobjects (c) |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | injective ⇒ bijective endomorphism (a); End ring (c) |
| 5.17 | InterpolationAtRetainedPlacesPartII §1.9 | yes (head of #9347) | yes | logUnit, base, slide, Canopy(g, W) with W moderate |
| 5.17 | InterpolationAtRetainedPlacesPartIII §1.1 | yes (head of #9349) | yes | tables; strut(table A) = track A for OK A, slide (c) |
| 5.17 | RestrictionSpacesOfStations §1.7 | yes (head of #9131) | yes | station parameters; totally complex (b); 1/n ≺ 1 from (c) |
| 5.17 | RestrictionSpacesOfStationsPartII §1.1 | yes (head of #9230) | yes | widths, roomy, loft |
| 5.17 | RestrictionSpacesOfStationsPartII §1.2 | yes (head of #9230) | yes | mat, natMat, logSize, Pass, bounds (c) |
| 5.17 | RestrictionSpacesOfStationsPartII §2.7 | yes (head of #9230) | yes | plates with vx |
| 5.17 | RestrictionSpacesOfStationsPartII §3.8 | yes (head of #9230) | yes | SectionPage (2), (6), (9) |
| 5.18 | ExtractionOfGaussianFlags §1.1 | yes (head of #9330) | yes | X^I, f^I, matrices of maps, entries of composites |
| 5.18 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | binary products and their dimension (b) |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (board design) | yes | products, block, single, meets (b), (c), (e) |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (board design) | yes | codiagonal, copi, joins (d) |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (board design) | yes | weights (a), dim of products (c)–(d), D of meets (e) |
| 5.18 | InterpolationAtRetainedPlacesPartII §1.9 | yes (head of #9347) | yes | logUnit, base, slide, Canopy(g, W) with W moderate |
| 5.18 | RestrictionSpacesOfStationsPartII §1.1 | yes (head of #9230) | yes | widths, roomy, loft |
| 5.18 | RestrictionSpacesOfStationsPartII §1.2 | yes (head of #9230) | yes | mat, natMat, logSize, Pass, bounds (c) |
| 5.18 | RestrictionSpacesOfStationsPartII §2.7 | yes (head of #9230) | yes | plates with vx |
| 5.18 | RestrictionSpacesOfStationsPartII §3.8 | yes (head of #9230) | yes | SectionPage (2), (6), (9) |
| 5.18 | RestrictionSpacesOfStationsPartIII §1.3 | yes (head of #9112) | yes | Pass(x, y, 1) ⇒ vx injective (c) |
| 5.18 | RestrictionSpacesOfStationsPartIII §2.7 | yes (head of #9112) | yes | integer grid, gloss (a), strut (b), grid actions (c) |
| 5.18 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head of #9112) | yes | restrict(U, x) |

## Not verifiable

- The sections of HyperfiniteLengthCategories, its Parts II and III and VerticalFluxReduction were checked against their accepted designs on the board. Those roadmaps are in no pull request, and their numbering is fixed only when they are packaged.

## Source issues

- none

## For the human reviewers

- HyperfiniteLengthCategories, its Parts II and III, and VerticalFluxReduction are neither on main nor in an open pull request, only accepted board designs; the README cites them 77 times, so this pull request cannot merge before they do.
