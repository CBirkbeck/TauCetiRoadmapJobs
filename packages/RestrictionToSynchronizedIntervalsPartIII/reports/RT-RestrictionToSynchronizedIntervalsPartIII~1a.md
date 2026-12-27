<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47420#issuecomment-8111364153 -->
Red team round 1 pass a (claude) of 5233d7e

Verdict: needs_changes

**Source independence:** 14 passages compared with 3 sources, none shared; largest share OAI26lib, 19 of 27 locators (OAI26TSF 6, OAI26BSD 2); contents compared with OAI26lib (a folder of files, no table of contents) and with OAI26TSF §17: independent

**Research link:** Layers 1–5 restate, from the formal library OAI26lib, the matrix-invariance and synchronization step that OAI26TSF §17 (OpenAI 2026, Theorems 17.15 and 17.17(i)) uses toward finiteness of Tate–Shafarevich groups and that the collection's formal proofs on elliptic L-functions use; rests on the README's Summary and on OAI26TSF §17 as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for OAI26lib (openai/math, unrefereed; the four headlines are its rank_affine, vanish, Loaded.store_all, length and full, opened). Field: mathematics (linear algebra over nonstandard length categories, for arithmetic). 0.20, 1.5(c), 4.14(e), 4.15(f) are the design's generalisations.

1. **F01** (P2) The route of 0.20(b) says that the module of points of the field calculus of K is K, and the Check "Injectivity is needed" calls ℤ/4 the points of the ℤ/4 calculus; neither is the module of points, which is strictly larger.

   An implementer who derives (b) from (a) as the route says (line 99) has to prove that the module of points of the field calculus is K, which is false, and the hypothesis of (a) is a condition on the module of points and on nothing else. DimensionModulesAndDefinableSubspaces §2.3 defines the module of points as W = F/N, compatible families over all chains modulo the null ones, and its §2.4 Checks say only that the field calculus of K "is also represented by" K: K is a second representation. The two differ: let w₁ be the compatible family that is the row (1) on the chain of length 0 at the arity-one object K, propagated by w(σ)·p along covers and 0 on chains that start elsewhere, and w₂ the same from the arity-two object K² with the row (1, 0). On every extension τ of the starting chain, w_i(τ)·Y_τ = K ≠ 0 (a cover has pY = X, §2.1 Checks), so neither is null, and a·w₁ + b·w₂ null forces a = 0 on the chains from K and b = 0 on those from K². So dim_K W ≥ 2 and W is not K. The same slip is in the Check at line 107 ("not injective on the points ℤ/4"), where the same two families show that W is not ℤ/4.

   Both conclusions survive, so the repair is two sentences. In (b): "c_i − c_j is a unit of K, so multiplication by it is injective on every K-module, the module of points included; and val₀(E⊤) = rank E". In the Check: "4·1 ∈ hom(⊤₁, ⊥₁), so 4W = 0 (§2.4(b), §3.4(a)), and W ≠ 0 because the mass is 1 (§4.6(a)); if 2 were injective on W, 2·(2w) = 0 would give w = 0 for every w. So 2 is not injective on the module of points". I tested both: the first gives the hypothesis of (a) for pairwise distinct c_i in a field; the second gives the failure of the hypothesis at c = (0, 2), and the computed values of the Check (1 on the left, 0 + 1/2 on the right) stand. Statement (a) is not to be restated for an arbitrary representation: its route uses points(⊥) = 0, which §3.4(a) proves for the module of points only.

One finding (P2), three small corrections and one format note. The finding is a false sentence in the route of 0.20(b), repeated in a Check of 0.20; no stated result is false.

## C01 — The statement of 0.20 cites the module of points at DimensionModulesAndDefinableSubspaces §2.4, where it is used, not defined.

That roadmap defines the module of points in §2.3 ("Compatible families and the module of points"); §2.4 is the representation theorem, which opens "with module of points W". A reader sent to §2.4 for the definition (line 87) does not find it, and the *Needs:* line and the Dependencies paragraph of Layer 0 list §2.4 without §2.3. Cite §2.3 for the module and §2.4 for its points, and add §2.3 to the two lists (and to the row of that roadmap in the supplier contracts).

## C02 — The Check "A split, computed" of 3.13 takes k = 0, for which 3.13(b) has no fork to split.

The descent of 3.13(b) forks act(x) at the levels j < k only, so at k = 0 no hypernatural is split, and the Check (line 468) illustrates the formulas at a depth where the route does not use them. Its arithmetic is right. The same computation inside the statement's range: k = 1, m = samples(1) = 8, j = 0, e = tower(0) = 2, B = 2m·e = 32; x = 100 < 4m·tower(1) = 128 splits as 100 mod 32 = 4 and ⌊100/32⌋ = 3, and the children 4 + 3i (i < 8) are 4, 7, …, 25, all below 4me = 64.

## C03 — Two *Needs:* lines of Layer 5 omit sections that their statements use.

5.18(d) defines "the dial holds" with "depth is ready at G (2.11)", and 2.11 is not on the *Needs:* line of 5.18 (line 628; it reaches 5.18 only through 4.15). parcel(k) is a copi of maps out of V(1)^[k], row(h, i) an eval_i, and the route of (b) uses the dimension of a product: HyperfiniteLengthCategoriesPartIII 4.15, 4.16 and 4.17 and ExtractionOfGaussianFlags §1.1 are used and not listed. 5.16 likewise uses the powers V(1)^[W] and U^[W] of ExtractionOfGaussianFlags §1.1 without listing it (line 574). Each is the supplier section that states the object; add them to the two lines and to the Dependencies paragraph of Layer 5. No cycle arises: every one of them is earlier.

## N01 — The module docstring of the Lean file names two statable non-headlines (the layout identities 4.14(e) and the urn inequality 1.6(b)); the README's paragraph "Formal statements" names only the first. Name both in both places, or neither.

## Verified sound

Counts: 2 Lean declarations read and compared with 0.20(b) (elaborated types as given by the worker; no binder lost); 19 README sections read in full (0.20, 1.1–5.18) with the Conventions, the comparison with the manuscripts and the supplier contracts; 99 supplier citations on *Needs:* lines checked, each opened (table below); 330 declaration names of 25 of the 26 library files named in the Status lines searched in the files at commit 25d68c0, all present (RC/NSA/Range.lean was not read: see Not verifiable); 7 manuscript locators opened (OAI26TSF §17 p. 455, Lemma 17.11 p. 463, Theorem 17.15 p. 467, its proof pp. 468–469, Definition 17.16 and Theorem 17.17 p. 472; OAI26BSD Definition 3.62 p. 85), all correct; 51 Checks and 5 witnesses of the Conventions recomputed; 15 Mathlib and 2 Tau Ceti names opened at the pins (`Finset.sum_range_succ` and `Finset.sum_range_succ'` as the additive forms of `Finset.prod_range_succ` and `Finset.prod_range_succ'`).

Headline theorems (step 8): the pencil inequality (1.4(c), with 0.20(a) and 0.20(b)), the vanishing of readings (2.11), stability under every grid matrix (4.15(e)–(f)), the exact length and the dial theorem (5.18(b), (d)). Only 0.20(b) is statable at the pins, and it is stated in its two halves; the other four are named in the module docstring with the carriers they lack, and the pinned libraries have no length category, strict calculus or internal type (searched by object). Neither half is padding: the offset half follows from the direction half only after a case distinction on a vanishing parameter and a reparametrisation, and for V infinite-dimensional the statement fails (B of rank 1, A of infinite rank, N = 2: 1 ≤ 0 + 0 in `finrank`), so `FiniteDimensional K V` is needed and present. No `set_option`, no `lemma`, no sorry'd data.

Ownership: no roadmap on main, no open roadmap pull request and no package on the board states a rank-sum inequality for pencils or cites any of nine of these library files that I searched for by name (Pencil, Torsion, Race, Dial, Layout, LocalNat, Pouch, Polar, Marquee) (searched by object and by file name); Tau Ceti's `Matrix.rank_add_smul_le_of_infinite` and `LinearMap.finrank_range_add_smul_le_of_infinite` bound single members from infinitely many parameters and do not give 0.20(b), as the README says. 0.20 is stated here because its owner is still a pull request; its record in the package's list of additions names this roadmap and carries no unit, as the rule asks. No supplier gap, no "must provide".

Filed text (step 10), board issue 42329, section by section: Scope, Statuses, Owned elsewhere and Conventions (reworded into the Summary and the Conventions); §§1–18 carried as 1.1–5.18 with every hypothesis, quantifier and constant (b_k = 100(k + 1), w_k = 2b_k, shots = w_k², samples = 4k + 4, tower(j) = 2^(2^j), ports = ⌈loft²⌉ + 2, den = (n − 2)(n − 3)(b + 20d)); the addition of §2 carried as 0.20(a) with its route; §19 carried as "What the manuscripts state", items 1–5; statuses T1 and "proved in the collection's Lean development" as filed; the citation of Part I §12(a) follows that text to RestrictionToSynchronizedIntervals §4.12(a), and "VFR-I §10" for clause (f) to VerticalFluxReduction §0.15, where that text now stands. Added beside filed statements, each true: 0.20(b), 1.5(c), 4.14(e), 4.15(f).

Filed text: 19 sections compared (§§1–19, with the four opening paragraphs); departures: none

### The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.20(a) | route recomputed; N = 1; zero ring; field calculus at arity N with B = 1, A = −diag(c_i); ℤ/4 with c = (0, 2) | telescoping gives (N − 1)·rel(ES, X) + rel(W_N, X) ≤ Σ rel(Y_i, X) with W_1 = Y_1; N = 1: 0 ≤ rel; zero ring: W = 0, both sides 0; equality (N − 1)N = N(N − 1); ℤ/4: 1 against 0 + 1/2 | true; the Check's reason misnames W | R01 |
| 0.20(b), both Lean halves | N = 0, 1, 2; c not injective; V infinite-dimensional | N = 0: 0 ≤ 0 (truncated); N = 1: 0 ≤ rank; N = 2: rank((c_1 − c_2)B) ≤ rank P_1 + rank P_2; c = (0, 0), A = 0, B = id: 1 > 0; infinite V: 1 > 0 + 0 | true as typed; both hypotheses needed | R01 (route) |
| 1.1(b) | I a point; two lines of K², X = 0, r = 2 | 0·r + D = D; hypothesis r ≤ 2, conclusion r ≤ 2 | true | none |
| 1.2(a)–(e) | route against the laws of D; K², P_i = diag(0, 1) + c_i, c = (0, −1, 5); t_2 the swap | D(Y_i, X) = D(Y_i, W_s) + D(Y_i ⊓ W_s, X) for X ≤ W_s; ranks 1, 1, 2 and 2·2 = 4; z⁻¹(K·e_1) = K·e_2 | true | none |
| 1.3 | id + id = 0; odd scalars 2b + 1; quotient | scalar(2) = 0; scalar(2b + 1) = id; a· onto X/U by lifting | true | none |
| 1.4(a)–(e) | I or J empty in (b), (d); p = q = 0, v = id; char 2 object; K³ with t = (0, 1, 2) | J empty: cols = 0 and rows ≤ Σ rank p_i + rank v; 1 + 1 > 1; dim Y > 0 = 0 + 0; 6 ≤ 6 and 4 ≤ 6; (e) from (c) twice and (d) at each k | true | none |
| 1.5(a)–(c) | A = id_K, B = id on K²; pre = post = id; K empty or a point | 2 ≤ 2; 2 > 1; 0 ≤ rank B; rows: f(i, a) + (r_i − r_k)·f(i, τk) = 0 and Σ_i f(i, τk) = 0 give f = 0 | true | none |
| 1.6(b)–(c) | f ≡ 1, g ≡ n − 1; n = 0, 1, 2 | (n − 2)(n + 1) = n(n − 1) − 2; n = 0: −2u·f(0) ≤ 0; identity (n − 2)Σf = Σ_(i<n)(i·f(i + 1) + (n − 1 − i)·f(i)) − f(0) − f(n) | true | none |
| 1.7(a)–(d) | F(i) = i², n = 2; cardinalities 2 and 3, J empty, I empty; log H moderate | 2 ≤ 4 and 6 > 4; 9 maps, 0 maps with log 0 = 0, 1 map; 2^m ≥ H^(log 2·log H) | true; pocket scale needed | none |
| 2.8–2.10 | pack at z = 0, 1; shapes of 2n; l = 1; n = 3 | A + tB and U; 2i ≥ 2i, 2n − 1 − 2i ≥ 2(n − 1 − i), 2i + 1 ≥ 2i; 0 ≤ (m + n + 1)z; total(d, 3, F) = the 1 × 1 score; pack at x = i + 1 ≤ m, m + j + 1 ≤ m + n, 0 | true | none |
| 2.11 | peeling and shrinking margins expanded; b = 100, d = 0; n = 100, l = 40 000; l = 1; k = 0 | 4·den(b, b, d + 1) − den(b, 2b, d) = 70b² − 382b + 480 − 200bd + 360d; 4 562 880 − 3 900 600 = 662 280; 70 298; −n(n − 3); steps(0) = 100 | true | none |
| 3.12 | k = 2, l = 0; m = k + 1; m = 1 | (k + 1 − l)(m − 1) − (k − l)m = 4k + 3 − (k − l); 24 < 33; k(k + 1) on both sides; 0 ≤ loss | true | none |
| 3.13 | split of 50 in base 16; act(5) = 0; children bound | 2 and 3, children 2, 5, 8, 11 < 32; −7 = 3 + 5·(−2); child < 2me + m·2e = 4me | true; the Check's k = 0 has no fork | C02 |
| 4.14 | five points; run at depth 0; (d) entrywise; swap sandwich; Boolean semiring | k = 2, 8 > 4 side-false indices needed for 3 bits; run(0, A) = A(∅, ∅)·M_end(false); M(in(s, rev code i), in(t, rev code j)) = M(i, j); `PEquiv.toMatrix_mul_apply` asks `NonAssocSemiring` | true | none |
| 4.15 | 5 coordinates; M = 1; a matrix moving a line | 24 entries, 3 + 16 matrices; strain(1) = 0; strain ≠ 0 | true | none |
| 5.16 | F(i) = −dim move(i)(U) with W moderate at G (canopy); extremes | W·(F(i + 1) − F(i)) ≤ dim U and F(i + 1) − F(i) ≥ dim V(1); spread ⊥ = ⊥, spread V(1) of dimension W·unit | true | none |
| 5.17 | x = 0, 1, x < 0; n = 10; clause (9) at (0, x, x, a²) | cursor 1, base, 1; 2^14 = 16384, 14·log 2/10 = 0.9704; logSize(a²) ≈ 0 | true | none |
| 5.18 | notches at n = 10, j = 4; loft = 3, 2.5; logUnit·W = 42; x = 1/3; U = ⊥ | 65536 = 2^14·4; 11 and 9; 42 ≤ 64, 42 > 32; 3·lag(1/3) = 0; 0 = res(x)·0 | true | none |
| Conventions | entries, bit, unfold, towers, junk values | entry_(1,2) = id; A((true, false), ·) = 1 and A((false, true), ·) = 0; unfold(F)(3, 4) = bit(F(1, 2), true, false); 2, 4, 16, 256; cursor(x) = 1 for x < log 2/n | true | none |

### Supplier citations

DimensionModulesAndDefinableSubspaces, ExtractionOfGaussianFlags, RestrictionSpacesOfStations with its Parts II and III and InterpolationAtRetainedPlaces Parts II and III were read at the heads of their open pull requests; HyperfiniteLengthCategories with its Parts II and III, VerticalFluxReduction and RestrictionToSynchronizedIntervals have no content pull request and were read in their accepted designs on the board. All twelve stand above this roadmap in the merge order.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.20 | DimensionModulesAndDefinableSubspaces §1.1 | yes, open head | yes | (P1), (P6), hom a submodule |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.1 | yes, open head | yes | strict calculi |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.4 | yes, open head | yes | (b)–(e) points; the module of points itself is defined in §2.3 (C01) |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.1 | yes, open head | yes | lattice of subspaces, modular |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.4 | yes, open head | yes | (a)–(c) least subspace, images, kernels |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.1 | yes, open head | yes | (a) modular and strict, (b) rules of relative rank |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.6 | yes, open head | yes | (b) rank–nullity, needing only ⊥ |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | (b) residue sums, sum of a constant |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.13 | yes, board design | yes | s + i, full, empty; (d) exact telescoping |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, board design | yes | (b) splitting and triangle of D |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) quotients, sub and quo; (b) comparison of leakage |
| 1.1 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes | (b), (c), (e) products, blocks, single, meets |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | (b) residue sums, sum of a constant |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, board design | yes | (b) splitting and triangle of D |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (c) dim, D, equality by dimension |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (c) rank–nullity on subobjects |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective and bijective maps; (c) endomorphism ring |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) quotients, sub and quo; (b) comparison of leakage |
| 1.2 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes | (b), (c), (e) products, blocks, single, meets |
| 1.2 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, board design | yes | (a) weights, (c)–(d) dimension of products, (e) D of meets |
| 1.3 | VerticalFluxReduction 1.1 | yes, board design | yes | (b) Z_G, scalar, ring homomorphism, constancy |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective and bijective maps; (c) endomorphism ring |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) quotients, sub and quo; (b) comparison of leakage |
| 1.3 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes | (b), (c), (e) products, blocks, single, meets |
| 1.4 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers, (b) matrices of maps and entries |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | (b) residue sums, sum of a constant |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (c) dim, D, equality by dimension |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (c) rank–nullity on subobjects |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes | (b), (c), (e) products, blocks, single, meets |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, board design | yes | (c) copi, (d) joins and images of products |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, board design | yes | (a) weights, (c)–(d) dimension of products, (e) D of meets |
| 1.5 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers, (b) matrices of maps and entries |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (c) rank–nullity on subobjects |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) quotients, sub and quo; (b) comparison of leakage |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes | (b), (c), (e) products, blocks, single, meets |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, board design | yes | (c) copi, (d) joins and images of products |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, board design | yes | (a) weights, (c)–(d) dimension of products, (e) D of meets |
| 1.6 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation |
| 1.6 | HyperfiniteLengthCategories 3.8 | yes, board design | yes | testable types, probes (b) |
| 1.6 | HyperfiniteLengthCategoriesPartII 2.7 | yes, board design | yes | (b) lifts, (d) small types |
| 1.6 | HyperfiniteLengthCategoriesPartII 3.8 | yes, board design | yes | (e) maxima on testable types, (f) legal maximisers |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | (b) residue sums, sum of a constant |
| 1.7 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation |
| 1.7 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | internal maps, predicates, finiteness |
| 1.7 | HyperfiniteLengthCategories 3.7 | yes, board design | yes | hyper arithmetic, powers, casts |
| 1.7 | HyperfiniteLengthCategories 3.8 | yes, board design | yes | testable types, probes (b) |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | the four relations (a) |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | scales, moderate, tiny; (e) testable iff card ≼_H 1 |
| 1.7 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | R_G, val, res (junk value 0) |
| 1.7 | HyperfiniteLengthCategoriesPartII 2.7 | yes, board design | yes | (b) lifts, (d) small types |
| 1.7 | HyperfiniteLengthCategoriesPartII 3.8 | yes, board design | yes | (e) maxima on testable types, (f) legal maximisers |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | (b) residue sums, sum of a constant |
| 1.7 | RestrictionToSynchronizedIntervals 4.12 | yes, board design | yes | (a) pocket scales, 1 ≺_v(G) log H |
| 2.8 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers, (b) matrices of maps and entries |
| 2.8 | HyperfiniteLengthCategories 2.4 | yes, board design | yes | internal types (hyperletters as internal versions) |
| 2.8 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation |
| 2.8 | HyperfiniteLengthCategoriesPartIII 5.18 | yes, board design | yes | (a) rank 0 iff the map is 0 |
| 2.10 | HyperfiniteLengthCategoriesPartII 3.8 | yes, board design | yes | (e) maxima on testable types, (f) legal maximisers |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | (b) residue sums, sum of a constant |
| 2.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | scales, moderate, tiny; (e) testable iff card ≼_H 1 |
| 2.11 | HyperfiniteLengthCategoriesPartII 2.7 | yes, board design | yes | (b) lifts, (d) small types |
| 2.11 | HyperfiniteLengthCategoriesPartIII 5.18 | yes, board design | yes | (a) rank 0 iff the map is 0 |
| 3.12 | HyperfiniteLengthCategoriesPartII 3.8 | yes, board design | yes | (e) maxima on testable types, (f) legal maximisers |
| 3.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | (b) residue sums, sum of a constant |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (c) dim, D, equality by dimension |
| 3.13 | VerticalFluxReduction 1.1 | yes, board design | yes | (b) Z_G, scalar, ring homomorphism, constancy |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective and bijective maps; (c) endomorphism ring |
| 4.14 | RestrictionSpacesOfStations §1.3 | yes, open head | yes | guarded matrices; a row with one entry 1 has weight sum 1 |
| 4.15 | RestrictionSpacesOfStations §1.3 | yes, open head | yes | guarded matrices; a row with one entry 1 has weight sum 1 |
| 4.15 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) settings: G ≤ sharp, n; (d) station parameters |
| 4.15 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | (a) coords = L × arch(k) |
| 4.15 | RestrictionSpacesOfStationsPartIII §2.7 | yes, open head | yes | (a)–(c) integer grid, gloss, strut, grid actions |
| 4.15 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation |
| 4.15 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) quotients, sub and quo; (b) comparison of leakage |
| 5.16 | InterpolationAtRetainedPlacesPartII §1.9 | yes, open head | yes | logUnit, base, slide, Canopy (W moderate at G) |
| 5.16 | InterpolationAtRetainedPlacesPartIII §1.1 | yes, open head | yes | (b) table(natMat d) = d·1; (c) strut(table A) = track(A) for OK A |
| 5.16 | RestrictionSpacesOfStations §3.13 | yes, open head | yes | (a)–(b) whole objects, byMap |
| 5.16 | RestrictionSpacesOfStations §5.19 | yes, open head | yes | (a) heights under images and products |
| 5.16 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head | yes | track, sheets, V(x), unit |
| 5.16 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | plates with vx |
| 5.16 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage clauses (2), (6), (9) |
| 5.16 | RestrictionSpacesOfStationsPartIII §2.7 | yes, open head | yes | (a)–(c) integer grid, gloss, strut, grid actions |
| 5.16 | VerticalFluxReduction 2.3 | yes, board design | yes | spellings of copi and matrices |
| 5.16 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (c) rank–nullity on subobjects |
| 5.16 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective and bijective maps; (c) endomorphism ring |
| 5.16 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, board design | yes | (c) copi, (d) joins and images of products |
| 5.16 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, board design | yes | (a) weights, (c)–(d) dimension of products, (e) D of meets |
| 5.17 | InterpolationAtRetainedPlacesPartIII §1.1 | yes, open head | yes | (b) table(natMat d) = d·1; (c) strut(table A) = track(A) for OK A |
| 5.17 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) settings: G ≤ sharp, n; (d) station parameters |
| 5.17 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, loft, roomy |
| 5.17 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | natMat, logSize, Pass, (c) bounds |
| 5.17 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | plates with vx |
| 5.17 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage clauses (2), (6), (9) |
| 5.18 | InterpolationAtRetainedPlacesPartII §1.9 | yes, open head | yes | logUnit, base, slide, Canopy (W moderate at G) |
| 5.18 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, loft, roomy |
| 5.18 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage clauses (2), (6), (9) |
| 5.18 | RestrictionSpacesOfStationsPartIII §1.3 | yes, open head | yes | (c) Pass(x, y, 1) gives vx injective |
| 5.18 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict(U, x) |

### Dependency and section checks

    depcheck: 169 roadmaps, 962 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at 0d7b62c); ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); InterpolationAtRetainedPlacesPartIII (#9349 at b7018da)
    sections: 0 finding(s) against 0385967eca9b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. The pull request changes only the package's folder and its report.

### Copyright, licences and scope

Wording: the five items of "What the manuscripts state" beside OAI26TSF lines 22745, 23137, 23332–23346, 23394–23445, 23569–23600 and OAI26BSD line 4166; the statements and routes of 1.7(d), 2.11, 3.12, 4.15 and 5.18 and the two docstrings of the Lean file beside the declarations and comments of RC/NSA/Pouch.lean, ER/Dense/Race.lean, Polar.lean, Paddle.lean, Seam.lean and Dial.lean. Nothing is reproduced: no sentence follows a source's clause by clause, and the one shared run I found, "from width one to width two" in item 1, is fixed by the mathematics. Arrangement: OAI26lib is a folder of Lean files with no table of contents; sections 1.4–1.7 and 5.18 each gather several files and 0.20 has none; the order 1.1 → 1.2 → 1.4 → 1.5 → 2.8 → 2.9 → 2.10 → 2.11 → 4.15 → 5.16 → 5.17 → 5.18 is forced by the *Needs:* lines, and OAI26TSF §17 follows another route (items 2 and 5 of the comparison). Reuse: no table, figure or list is taken over; the two Lean declarations occur in no public formalisation I read.

Source independence: 14 passages compared with 3 sources, none shared; largest share OAI26lib, 19 of 27 locators (OAI26TSF 6, OAI26BSD 2); contents compared with OAI26lib (a folder of files, no table of contents) and with OAI26TSF §17: independent

Research link: Layers 1–5 restate, from the formal library OAI26lib, the matrix-invariance and synchronization step that OAI26TSF §17 (OpenAI 2026, Theorems 17.15 and 17.17(i)) uses toward finiteness of Tate–Shafarevich groups and that the collection's formal proofs on elliptic L-functions use; rests on the README's Summary and on OAI26TSF §17 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for OAI26lib (openai/math, unrefereed; the four headlines are its rank_affine, vanish, Loaded.store_all, length and full, opened). Field: mathematics (linear algebra over nonstandard length categories, for arithmetic). 0.20, 1.5(c), 4.14(e), 4.15(f) are the design's generalisations.

## Not verifiable

- That the collection's Lean development builds, so that the declarations named in the Status lines have closed terms: the files were read as text and nothing was built. The filed status is carried as filed.
- How the content repository's tools read the citations written as a roadmap's name followed by an id with no section sign (the five suppliers that exist only as designs on the board): those roadmaps are absent from the content tree, so the section check cannot show whether each edge is read as the supplier's. Every such id has its roadmap's name directly before it; none stands in a list after one name.
- The three names cited from RC/NSA/Range.lean in 1.7 (Legal.maxNat, Legal.liftNat, Legal.approxNat): I did not find that file's text among the cached texts in the time I had, so its names were not checked.
- The uses that the later parts of the family make of this part ("Downstream consumers"): Parts IV to VIII have no README yet; their filed texts cite §§2, 7, 11, 12, 16, 17 and 18 of this part, which agrees with the list.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5233d7eb3c7a05d449653b95ae2956cb1dbf06e1", "job": "RT-RestrictionToSynchronizedIntervalsPartIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
