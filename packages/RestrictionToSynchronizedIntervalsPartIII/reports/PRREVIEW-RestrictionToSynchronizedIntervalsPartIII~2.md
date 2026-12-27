# Review of RestrictionToSynchronizedIntervalsPartIII (pull request #9483 at 538a9fc)
**Verdict:** accepted

**Summary.** No finding. The head is the one the previous review read, so I checked everything again independently: the hypotheses and constants of every sampled statement against the formal library's declarations, the arithmetic of every route and Check by hand, and every supplier section a line of needs cites. All hold. The two small corrections and the format note of the previous review are not repaired, since neither the folder nor the description changed, and I repeat them here; none blocks. One question is left for the human reviewers: four suppliers exist only as accepted designs on the board.

## C01 — The description says every prerequisite that is not on main is in its merge-order paragraph, but five of the README's suppliers are missing from it

A maintainer who merges by that paragraph could merge this roadmap before roadmaps it needs. The description says "The open pull requests that must merge first are in the merge order below. Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite."

The head contradicts this twice. HyperfiniteLengthCategories, its Parts II and III and VerticalFluxReduction are cited on 16 of the 19 lines of needs (77 of the 120 supplier citations); they are not on main and no open pull request adds them. RestrictionToSynchronizedIntervals is a prerequisite through §4.12(a) on the line of needs of 1.7 (line 310); it is the open pull request #9486, which the paragraph does not list.

A sentence that would be right: "It also needs HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and VerticalFluxReduction, which have no pull request yet and must reach main first, and RestrictionToSynchronizedIntervals (#9486)."

## C02 — The consumer entry for RestrictionToSynchronizedIntervalsPartV says it uses the pencils of 1.2, but Part V cites only 1.7

In Downstream consumers (line 669) Part V "uses the pencils of 1.2 and the telescoping on an interval with its quadratic and chunk forms (1.7(b))", and the description's summary says "Parts V to VII, the pencils".

At the head of its pull request (#9491 at 0973ba4), Part V cites this roadmap nine times, always as §1.7 or §1.7(b), and its table of short references has the one row 7 → 1.7. It cites no part of 1.2. The entries for Parts VI and VII are right: their designs cite §1.2 and §1.2(d).

Dropping "the pencils of 1.2 and" from the entry makes it true. In the description, "Parts VI and VII, the pencils; Part V, the telescoping on an interval" would be right.

## N01 — The section sign can return for RestrictionToSynchronizedIntervals

The Conventions (line 49) write five suppliers on the lines of needs as the roadmap's name followed by the id, with no section sign. I ran the content repository's section check on a tree holding the supplier texts: each such id is read as a section of the roadmap named before it, also where this roadmap has a section of the same number (3.12, 3.13, 4.15, 5.18), so no edge is lost. But when no roadmap of that name is in the tree, a citation without the sign is passed over in silence, where one with the sign is reported. RestrictionToSynchronizedIntervals is now an open pull request, so `RestrictionToSynchronizedIntervals §4.12` would be resolved against it; the sign could return there now, and for the other four once they are in the repository.

## Verified sound

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 0.20(a), statement | ℤ/4 calculus, arity one, A = 0, B = 1, c = (0, 2); field calculus, B = 1, A = −diag(c); N = 1 | ℤ/4: 4W = 0, W ≠ 0, left side 1, right side 0 + ½. Field: (N − 1)·N on both sides. N = 1: 0 ≤ rel | holds; injectivity needed |
| 0.20(a), route | the step rel(ES, X) + rel(Y_i ⊓ W_k, X) ≤ rel(Y_i, X) + rel(W_k, X), summed over k | sum telescopes to (N − 1)·rel(ES, X) + rel(W_N, X) ≤ Σ rel(Y_i, X), W_1 = Y_1; the A side needs c_i·W_k ≤ W_k | holds |
| 0.20(b) and both Lean theorems | N = 0, 1, 2; V = V′ = K, A = 0, B = id, c = (0, 0) and (0, 1); N = 2 by rank subadditivity; infinite V, A = id, rank B = 1 | N = 0: 0 ≤ 0. c = (0, 0): 1 > 0. c = (0, 1): 1 ≤ 1. Infinite case: finrank gives 1 > 0 + 0 | true as stated; both hypotheses needed |
| 0.20(b), direct proof | W_k = ⋂_(j≤k) range P_j; P_i⁻¹W_k ≤ B⁻¹W_k | rank B ≤ rank P_(k+1) + dim W_k − dim W_(k+1); sum: (N − 1)·rank B ≤ Σ rank P_i − dim W_N | holds |
| 1.1(b), insertion bound | I a point; two distinct lines in K², X = 0 | point: 0·r + D = D. Lines: hypothesis r ≤ 2, conclusion r ≤ 2 | holds |
| 1.2(a)–(e) | K², A = diag(0, 1), c = (0, −1, 5); t₂ the swap; noise bound through z(W′_i) = P_i(w(S)) ⊔ z(X) | ranks 1, 1, 2: 2·2 = 4 ≤ 4; swap: z⁻¹(K(1, 0)) = K(0, 1) | holds; matches prefixBound, leading, diff_affine, eval, roughNoise |
| 1.3, torsion-free | id + id = 0, dim > 0; odd scalars; ℤ | scalar(2) = 0; odd a acts as id; 2· on ℤ injective, not onto | holds; matches Flat and its four instances |
| 1.4(a)–(e) | fst, snd on K²; p = q = 0, v = id; Y with id + id = 0, t = (0, 2); K³, t = (0, 1, 2); (e) re-derived from (c), (d) | 2 = 1 + 1; 1 + 1 > 1; dim Y > 0; 6 ≤ 6 and 4 ≤ 6; Σ_k (#I + #J + 1)z = #K(…)z | holds; matches rank_affine (t not asked legal), compress |
| 1.5(a)–(c) | id_K through K²; pre = post = id; rows with I a point, τ(i) = a; K empty, a point | 2 ≤ 2; 2 > 1; rank⟨A_a, A_a⟩ = rank A; 0 ≤ rank B, rank A ≤ rank B | holds; route of (b) re-derived |
| 1.6(a)–(c) | f ≡ 1, g ≡ n − 1; n = 0; grade 0 | (n − 2)(n + 1) = n(n − 1) − 2; −2u·f(0) ≤ 0; no step possible | holds; matches urn, descend |
| 1.7(a)–(d) | F(i) = i², n = 2; \|I\| = 2, \|J\| = 3; J empty; log H moderate, m = ⌈(log H)²⌉ | steps 2 ≤ 4 and 6 > 4; log 9 = 2 log 3; log 0 = 0; 2^m ≥ H^(log 2·log H) | holds; matches nat_step, slope_sandwich, telescope_interval, pocket_fun |
| 2.8(c), doubling | unfold(F)(3, 4); m = n = 1, m′ = n′ = 2 | bit(F(1, 2), true, false); four entries read(d, bit(F(0, 0), s, t)) | holds; matches Rules, score_double |
| 2.9, compression step | l = 1; the hypotheses of 1.4(e) as packs | 0 ≤ (m + n + 1)z; samples x = i + 1, m + j + 1 ≤ m + n, and 0 | holds |
| 2.10(a)–(d) | n = 3; shapes of 2n at 2j and 2j + 1; the urn hypothesis | 0×2, 1×1, 2×0; 2j × (2n − 1 − 2j) and (2j + 1) × (2n − 2 − 2j) both ≥ 2j × 2(n − 1 − j); u = l − 1, v = l·n | holds; matches total_twice, total_down |
| 2.11, vanishing (headline) | the peeling identity expanded; b = 100, d = 0; n = 100, l = 40 000; l = 1; k = 0 | 4·den(b, b, d + 1) − den(b, 2b, d) = 70b² − 382b + 480 − 200bd + 360d; 662 280; 70 298; −n(n − 3); steps(0) = 100 | holds; matches vanish |
| 3.12, forks | k = 2, m = 12, l = 0; m = k + 1; m = 1 | 24 < 33; margin (m − 1) − (k − l) = 4k + 3 − (k − l); k(k + 1) on both sides; 0 ≤ loss | holds; matches pick, stable |
| 3.13(b), towers | k = 1, m = 8, x = 100; child bound; act(5) = 0 | B = 32, 100 = 3·32 + 4, children 4, …, 25 < 64; (2me − 1) + (m − 1)(2e − 1) < 4me; act(−7) = act(3) | holds; matches nat_stable, stable |
| 4.14, layouts | \|I\| = 5; entry (i, j) of (c) and (d); I = {1, 2} | k = 2; one pair (s, t) contributes, high(d, i′) = a·high(d + 1, i); [[A21, 0], [A11, 0]] against [[A12, A11], [0, 0]] | holds; the three Mathlib lemmas ask a NonAssocSemiring |
| 4.15(e)–(f), headline | \|coords\| = 6; the four rules for read(d, A) = strain(run(d, A)) | depth 2, 24 entries, 3 end matrices, 16 flips; zero rule from M_end(false) and act(x·1) | holds; (e) matches Loaded.store_all |
| 5.16, marquee | F(i) = −dim move(i)(U); digits | F(W) − F(0) = dim U; each step ≥ dim V(1) since bar(W − 1) is injective into ker move(1) | holds; matches lower, digits_inj, digits_fill |
| 5.17, cursors | n = 10; x = 0; x < 0 | ⌊10/log 2⌋ = 14, 2^14 = 16384, logSize 0.9704 ∈ (0.9, 1]; cursor(0) = 1; cursor(x) = 1 | holds; matches cursor_error, heel, bij_linkUp, flat |
| 5.18(a)–(d), headline | n = 10, j = 4; loft = 3 and 2.5; logUnit = 14, W = 3; x = 1/3; U = ⊥ | 2^16 = 2^14·4; ports 11 and 9; 42 ≤ 64, 42 > 32; lag(1) = 3·lag(1/3); dim reach(⊥) = 0 | holds; matches length, splice, Cue.play, echo, full |

- Source locators checked: 6 in the manuscripts, all correct with the printed page read from the running head: OAI26TSF §17 (p. 455, line 22745), Lemma 17.11 (p. 463, line 23137), Theorem 17.15 (p. 467, line 23332), its proof (pp. 468–469, lines 23343–23440), Definition 17.16 and Theorem 17.17 (p. 472, lines 23569 and 23584); OAI26BSD Definition 3.62 (p. 85, line 4166). The statements of the 15 sampled sections compared with 24 files of OAI26lib at 25d68c0 (Pencil, Torsion, Catalyst, Split, Fringe, Interval, Path, LocalNat, Local, Range, Pouch, Pocket, Shrink, Sweep, Race, Polar, Turnstile, Paddle, Marquee, Canopy, Cursor, Uri, Seam, Dial read; no `sorry` and no `axiom` in them).
- Library declarations opened at the pins: `PEquiv.toMatrix_mul_apply`, `PEquiv.mul_toMatrix_apply`, `PEquiv.toMatrix_symm` (Mathlib/Data/Matrix/PEquiv.lean); `Module.IsTorsionFree` (Mathlib/Algebra/Module/Torsion/Free.lean); `LinearMap.finrank_range_add_finrank_ker` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean); `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self` (Mathlib/Data/Nat/Log.lean); Tau Ceti `Matrix.rank_add_smul_le_of_infinite`, `LinearMap.finrank_range_add_smul_le_of_infinite` and the two other theorems of TauCeti/LinearAlgebra/Matrix/Rank/Pencil.lean, none of which bounds a sum of ranks. Neither pin has a length category at a scale or a strict calculus.
- Cross-roadmap citations: 120 citations on 19 lines of needs, 50 distinct supplier sections, each opened (table below): the open suppliers at the heads of their pull requests, RestrictionToSynchronizedIntervals at #9486, the four board-only suppliers in their accepted designs.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 173 roadmaps, 1009 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, with DimensionModulesAndDefinableSubspaces, ExtractionOfGaussianFlags, RestrictionSpacesOfStations and its Parts II and III, and InterpolationAtRetainedPlaces Parts II and III read at their pull-request heads. No change outside the folder.
- Elaboration: `lake env lean` on Suggested.lean gives the two `sorry` warnings and nothing else. The `#check` types agree with 0.20(b): a field K, any V and V′, finite-dimensional ranges of A and B, an injective c : Fin N → K, truncated N − 1. One import, no `set_option`, no sorry'd data. A one-tactic probe (simp, rfl, omega, positivity, decide, le_rfl, simp_all, aesop) closes neither theorem.
- Earlier remarks: the previous review had no finding; its C01, C02 and N01 are unrepaired (the head and the description are unchanged) and are repeated above after a fresh check.
- Filed text: 19 sections and the addition compared (board issue 42329); departures: none. 1.5(c), 4.14(e) and 4.15(f) are added more general targets with the filed statements kept beside them; the filed addition to DimensionModulesAndDefinableSubspaces §4.6 is 0.20, stated here because that roadmap is still a pull request; the filed "VFR-I §10" for clause (f) follows that text to VerticalFluxReduction §0.15.
- Headline theorems: 1.4(c) with 0.20, 2.11, 4.15(e)–(f), 5.18(b) and (d). 0.20(b) is stated in Lean; the module docstring names the others as not statable with the carriers each lacks, which the pins confirm. No padding. `metadata.toml` has `core = true`, right for what the roadmap builds.

Downstream use: 1.4(c), 9 clauses: length category at G → HyperfiniteLengthCategoriesPartIII §2.4; objects, maps, rank → HyperfiniteLengthCategoriesPartIII §§3.9, 3.12; Y torsion-free → 1.3(b); I nonempty G-small → HyperfiniteLengthCategoriesPartII §2.7(d); t : I → Z_G injective → VerticalFluxReduction §1.1; legal p → HyperfiniteLengthCategories §§4.9, 4.11; A + t_i·B → 1.3(a); #I → HyperfiniteLengthCategoriesPartII §2.6; Σ → HyperfiniteLengthCategoriesPartII §4.12(b).
Downstream use: 4.15(e)–(f), 7 clauses: X torsion-free → 1.3(b); legal action of the integer grid → 4.15(b), RestrictionSpacesOfStationsPartIII §2.7(a); paddles → 4.15(a), 4.14; hyperinteger scalars → 3.13; stores, strain → 4.15(c); depth → 4.15(a); ready at G → 2.11.
Downstream use: 5.18(b) and (d), 10 clauses: marquee → 5.16; SectionPage → RestrictionSpacesOfStationsPartII §3.8; widths → RestrictionSpacesOfStationsPartII §1.1; reach → RestrictionSpacesOfStationsPartIII §2.10; full → 5.18(b), 4.15(c); res → HyperfiniteLengthCategoriesPartII §2.6; link → 5.17(b); x + y ≈ w → HyperfiniteLengthCategoriesPartII §1.1; cue, notches, ad → 5.18(c), RestrictionSpacesOfStationsPartIII §2.7(b); dial → 5.18(d), 3.12(b), 2.11, InterpolationAtRetainedPlacesPartII §1.9.

Overlap check: read RestrictionToSynchronizedIntervalsPartV, InterpolationAtRetainedPlacesPartIV, RestrictionSpacesOfStationsPartIII, VerticalFluxReductionPartII, RestrictionSpacesOfStationsPartII and RestrictionToSynchronizedIntervals; nothing shared. Part V consumes 1.7, and Part I supplies §4.12(a) to 1.7(d). A search of every open head and of main for the pencil inequality, the urn inequality, improvement walks, fork-readiness, marquees, paddles, turnstiles and the dial theorem finds them in this roadmap alone; the two other hits ("dial theorem", "torsion-free object") are other objects.

Source independence: 20 passages compared with 3 sources (the declarations and docstrings behind the 15 sampled sections in OAI26lib; Lemma 17.11, Theorem 17.15, its proof, and Definition 17.16 with Theorem 17.17 in OAI26TSF; Definition 3.62 in OAI26BSD), none shared beyond forced terms; largest share OAI26lib, 19 of 30 locators; contents compared with OAI26lib, a tree of files with no table of contents, where the order of the sections is the one their lines of needs force (1.2 on 1.1, 1.4 on 1.2 and 1.3, 2.8 to 2.11 in a chain, 4.15 on 2.11, 3.13 and 4.14, 5.16 to 5.18 in a chain), and with OAI26TSF §17, whose route through Lemma 17.11 the roadmap does not take: independent.

Research link: Layers 1–5 are counterparts of the matrix-invariance and synchronization steps, Theorems 17.15 and 17.17(i) of OpenAI, Finiteness of Tate–Shafarevich groups (2026, unrefereed), which the collection's proofs of zeros of elliptic L-functions, rank equal to analytic rank and finiteness of Ш use; rests on the README's Summary and OAI26TSF §17 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and fit: 1.4(c), 2.11, 4.15(e), 5.18(b) and (d) are openai/math's rank_affine, vanish, Loaded.store_all, length, splice and full (read at 25d68c0). Field: mathematics. No cited author is the pull request's author. 0.20, written here, generalises independence of eigenspaces.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.20 | DimensionModulesAndDefinableSubspaces §1.1 | yes (head of its open pull request) | yes | (P0)–(P6); hom contains 1 (P1); (P6) |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.1 | yes (head of its open pull request) | yes | strict calculi |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.3 | yes (head of its open pull request) | yes | module of points W = F/N |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.4 | yes (head of its open pull request) | yes | points: (b), injective (c), (d), (e) |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.1 | yes (head of its open pull request) | yes | lattice of subspaces; ⊔, ⊓ by points |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.4 | yes (head of its open pull request) | yes | ⊥ in every arity, images, kernels; tA + B = tA ⊔ B (c) |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.1 | yes (head of its open pull request) | yes | val modular and strictly increasing (a); rules of rel (b) |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.6 | yes (head of its open pull request) | yes | rank–nullity (b), needing only ⊥ |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | residue sums (b) |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.13 | yes (accepted design on the board) | yes | exact telescoping over predicates (d), F = G |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (accepted design on the board) | yes | splitting and triangle laws of D (b) |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted design on the board) | yes | quotients, induced maps (a); comparison of leakage (b) |
| 1.1 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted design on the board) | yes | products (b), block (c), meets (e) |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.22 | yes (accepted design on the board) | yes | finite-dimensional vector spaces (c); Checks only |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | residue sums (b) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (accepted design on the board) | yes | splitting and triangle laws of D (b) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted design on the board) | yes | U ≤ V, dim V ≤ dim U gives U = V; modular law (c) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes | pairing (a); rank–nullity on subobjects (c) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted design on the board) | yes | injective iff dim X ≤ rank (a); endomorphism ring (c) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted design on the board) | yes | quotients, induced maps (a); comparison of leakage (b) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted design on the board) | yes | products (b), block (c), meets (e) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted design on the board) | yes | weights (a); dim of products (c)–(d); D of meets (e) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.22 | yes (accepted design on the board) | yes | finite-dimensional vector spaces (c); Checks only |
| 1.3 | ExtractionOfGaussianFlags §1.1 | yes (head of its open pull request) | yes | X^I, f^I (a); matrices of maps and entries (b) |
| 1.3 | VerticalFluxReduction 1.1 | yes (accepted design on the board) | yes | Z_G, scalar, ring homomorphism natural in X, constancy (b) |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted design on the board) | yes | binary products and their dimension (b) |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted design on the board) | yes | injective iff dim X ≤ rank (a); endomorphism ring (c) |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted design on the board) | yes | quotients, induced maps (a); comparison of leakage (b) |
| 1.3 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted design on the board) | yes | products (b), block (c), meets (e) |
| 1.4 | ExtractionOfGaussianFlags §1.1 | yes (head of its open pull request) | yes | X^I, f^I (a); matrices of maps and entries (b) |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | residue sums (b) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted design on the board) | yes | U ≤ V, dim V ≤ dim U gives U = V; modular law (c) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted design on the board) | yes | binary products and their dimension (b) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes | pairing (a); rank–nullity on subobjects (c) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted design on the board) | yes | products (b), block (c), meets (e) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (accepted design on the board) | yes | joins as images under the codiagonal (d) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted design on the board) | yes | weights (a); dim of products (c)–(d); D of meets (e) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 2.22 | yes (accepted design on the board) | yes | finite-dimensional vector spaces (c); Checks only |
| 1.5 | ExtractionOfGaussianFlags §1.1 | yes (head of its open pull request) | yes | X^I, f^I (a); matrices of maps and entries (b) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted design on the board) | yes | binary products and their dimension (b) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes | pairing (a); rank–nullity on subobjects (c) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted design on the board) | yes | quotients, induced maps (a); comparison of leakage (b) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted design on the board) | yes | products (b), block (c), meets (e) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (accepted design on the board) | yes | joins as images under the codiagonal (d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted design on the board) | yes | weights (a); dim of products (c)–(d); D of meets (e) |
| 1.6 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes | transfer and the quotation |
| 1.6 | HyperfiniteLengthCategories 3.8 | yes (accepted design on the board) | yes | testable types and probes (b) |
| 1.6 | HyperfiniteLengthCategoriesPartII 2.7 | yes (accepted design on the board) | yes | lifts (b); small types (d) |
| 1.6 | HyperfiniteLengthCategoriesPartII 3.8 | yes (accepted design on the board) | yes | maxima on testable types (e); selection (f) |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | residue sums (b) |
| 1.7 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes | transfer and the quotation |
| 1.7 | HyperfiniteLengthCategories 3.6 | yes (accepted design on the board) | yes | internal maps, predicates, finiteness, cardinality |
| 1.7 | HyperfiniteLengthCategories 3.7 | yes (accepted design on the board) | yes | hyper arithmetic, floor, log |
| 1.7 | HyperfiniteLengthCategories 3.8 | yes (accepted design on the board) | yes | testable types and probes (b) |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted design on the board) | yes | ≼, ≺, ≤ₐ, =ₐ (a) |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.2 | yes (accepted design on the board) | yes | scales, horizon; testable iff |I|ₕ ≼_H 1 (e) |
| 1.7 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted design on the board) | yes | R_G, val, res |
| 1.7 | HyperfiniteLengthCategoriesPartII 2.7 | yes (accepted design on the board) | yes | lifts (b); small types (d) |
| 1.7 | HyperfiniteLengthCategoriesPartII 3.8 | yes (accepted design on the board) | yes | maxima on testable types (e); selection (f) |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | residue sums (b) |
| 1.7 | RestrictionToSynchronizedIntervals 4.12 | yes (head of its open pull request) | yes | pocket scales (a) |
| 2.8 | ExtractionOfGaussianFlags §1.1 | yes (head of its open pull request) | yes | X^I, f^I (a); matrices of maps and entries (b) |
| 2.8 | HyperfiniteLengthCategories 2.4 | yes (accepted design on the board) | yes | germs and internal types |
| 2.8 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes | transfer and the quotation |
| 2.8 | HyperfiniteLengthCategoriesPartIII 5.18 | yes (accepted design on the board) | yes | rank f = 0 iff f = 0 (a) |
| 2.10 | HyperfiniteLengthCategoriesPartII 3.8 | yes (accepted design on the board) | yes | maxima on testable types (e); selection (f) |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | residue sums (b) |
| 2.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes (accepted design on the board) | yes | scales, horizon; testable iff |I|ₕ ≼_H 1 (e) |
| 2.11 | HyperfiniteLengthCategoriesPartII 2.7 | yes (accepted design on the board) | yes | lifts (b); small types (d) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 5.18 | yes (accepted design on the board) | yes | rank f = 0 iff f = 0 (a) |
| 3.12 | HyperfiniteLengthCategoriesPartII 3.8 | yes (accepted design on the board) | yes | maxima on testable types (e); selection (f) |
| 3.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | residue sums (b) |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted design on the board) | yes | U ≤ V, dim V ≤ dim U gives U = V; modular law (c) |
| 3.13 | VerticalFluxReduction 1.1 | yes (accepted design on the board) | yes | Z_G, scalar, ring homomorphism natural in X, constancy (b) |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes | transfer and the quotation |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted design on the board) | yes | injective iff dim X ≤ rank (a); endomorphism ring (c) |
| 4.14 | RestrictionSpacesOfStations §1.3 | yes (head of its open pull request) | yes | u-guarded matrices; rows vanishing off one entry |
| 4.15 | RestrictionSpacesOfStations §1.3 | yes (head of its open pull request) | yes | u-guarded matrices; rows vanishing off one entry |
| 4.15 | RestrictionSpacesOfStations §1.7 | yes (head of its open pull request) | yes | station field totally complex (b); G ≤ sharp, T⁴ ≺ n (c) |
| 4.15 | RestrictionSpacesOfStationsPartII §1.3 | yes (head of its open pull request) | yes | coords |
| 4.15 | RestrictionSpacesOfStationsPartIII §2.7 | yes (head of its open pull request) | yes | integer grid, gloss (a); grid motors, strut (b); grid actions (c) |
| 4.15 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes | transfer and the quotation |
| 4.15 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted design on the board) | yes | quotients, induced maps (a); comparison of leakage (b) |
| 5.16 | ExtractionOfGaussianFlags §1.1 | yes (head of its open pull request) | yes | X^I, f^I (a); matrices of maps and entries (b) |
| 5.16 | InterpolationAtRetainedPlacesPartII §1.9 | yes (head of its open pull request) | yes | logUnit, base, slide; Canopy with its five clauses |
| 5.16 | InterpolationAtRetainedPlacesPartIII §1.1 | yes (head of its open pull request) | yes | table(natMat d) = d·1 (b); strut(table A) = track A, slide (c) |
| 5.16 | RestrictionSpacesOfStations §3.13 | yes (head of its open pull request) | yes | whole objects (a); byMap |
| 5.16 | RestrictionSpacesOfStations §5.19 | yes (head of its open pull request) | yes | heights as weights (a) |
| 5.16 | RestrictionSpacesOfStationsPartII §1.4 | yes (head of its open pull request) | yes | motors, sheets, sections V(x), unit |
| 5.16 | RestrictionSpacesOfStationsPartII §2.7 | yes (head of its open pull request) | yes | plates with vx |
| 5.16 | RestrictionSpacesOfStationsPartII §3.8 | yes (head of its open pull request) | yes | SectionPage (2), (6), (9) |
| 5.16 | RestrictionSpacesOfStationsPartIII §2.7 | yes (head of its open pull request) | yes | integer grid, gloss (a); grid motors, strut (b); grid actions (c) |
| 5.16 | VerticalFluxReduction 2.3 | yes (accepted design on the board) | yes | spellings by descending arrows |
| 5.16 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes | pairing (a); rank–nullity on subobjects (c) |
| 5.16 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted design on the board) | yes | injective iff dim X ≤ rank (a); endomorphism ring (c) |
| 5.16 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (accepted design on the board) | yes | joins as images under the codiagonal (d) |
| 5.16 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted design on the board) | yes | weights (a); dim of products (c)–(d); D of meets (e) |
| 5.17 | InterpolationAtRetainedPlacesPartII §1.9 | yes (head of its open pull request) | yes | logUnit, base, slide; Canopy with its five clauses |
| 5.17 | InterpolationAtRetainedPlacesPartIII §1.1 | yes (head of its open pull request) | yes | table(natMat d) = d·1 (b); strut(table A) = track A, slide (c) |
| 5.17 | RestrictionSpacesOfStations §1.7 | yes (head of its open pull request) | yes | station field totally complex (b); G ≤ sharp, T⁴ ≺ n (c) |
| 5.17 | RestrictionSpacesOfStationsPartII §1.1 | yes (head of its open pull request) | yes | widths, roomy, d, loft |
| 5.17 | RestrictionSpacesOfStationsPartII §1.2 | yes (head of its open pull request) | yes | mat, natMat, logSize, Pass; ht(natMat m) ≤ logSize(m) (c) |
| 5.17 | RestrictionSpacesOfStationsPartII §2.7 | yes (head of its open pull request) | yes | plates with vx |
| 5.17 | RestrictionSpacesOfStationsPartII §3.8 | yes (head of its open pull request) | yes | SectionPage (2), (6), (9) |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted design on the board) | yes | binary products and their dimension (b) |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes | pairing (a); rank–nullity on subobjects (c) |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted design on the board) | yes | injective iff dim X ≤ rank (a); endomorphism ring (c) |
| 5.18 | ExtractionOfGaussianFlags §1.1 | yes (head of its open pull request) | yes | X^I, f^I (a); matrices of maps and entries (b) |
| 5.18 | InterpolationAtRetainedPlacesPartII §1.9 | yes (head of its open pull request) | yes | logUnit, base, slide; Canopy with its five clauses |
| 5.18 | RestrictionSpacesOfStationsPartII §1.1 | yes (head of its open pull request) | yes | widths, roomy, d, loft |
| 5.18 | RestrictionSpacesOfStationsPartII §1.2 | yes (head of its open pull request) | yes | mat, natMat, logSize, Pass; ht(natMat m) ≤ logSize(m) (c) |
| 5.18 | RestrictionSpacesOfStationsPartII §2.7 | yes (head of its open pull request) | yes | plates with vx |
| 5.18 | RestrictionSpacesOfStationsPartII §3.8 | yes (head of its open pull request) | yes | SectionPage (2), (6), (9) |
| 5.18 | RestrictionSpacesOfStationsPartIII §1.3 | yes (head of its open pull request) | yes | Pass(x, y, 1) gives vx injective (c) |
| 5.18 | RestrictionSpacesOfStationsPartIII §2.7 | yes (head of its open pull request) | yes | integer grid, gloss (a); grid motors, strut (b); grid actions (c) |
| 5.18 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head of its open pull request) | yes | restrict(U, x) |
| 5.18 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted design on the board) | yes | binary products and their dimension (b) |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted design on the board) | yes | products (b), block (c), meets (e) |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (accepted design on the board) | yes | joins as images under the codiagonal (d) |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted design on the board) | yes | weights (a); dim of products (c)–(d); D of meets (e) |

## Not verifiable

- The sections of HyperfiniteLengthCategories, its Parts II and III and VerticalFluxReduction were read in their accepted designs on the board; those roadmaps are in no pull request, and their numbering is fixed only when they are packaged.
- The proofs of the formal library were read as text, statement by statement; nothing of it was built.

## Source issues

- none

## For the human reviewers

- HyperfiniteLengthCategories, its Parts II and III, and VerticalFluxReduction are neither on main nor in an open pull request, only accepted board designs; the README cites them 77 times, so this pull request cannot merge before they do.
- Licence: sections 1.1–5.18 restate, file by file and in prose, an Apache-2.0 formal library (openai/math, lean/OAI) whose files carry no copyright line; the README names each file and declaration.
