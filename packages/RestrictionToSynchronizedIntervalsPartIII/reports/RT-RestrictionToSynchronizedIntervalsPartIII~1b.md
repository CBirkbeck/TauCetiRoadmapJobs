<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47420#issuecomment-8111292609 -->
Red team round 1 pass b (claude) of 5233d7e

Verdict: accepted

**Source independence:** 10 passages compared with 3 sources (five of 5.18(c)–(d) with the library's file of the dial theorem, four items of the comparison with OAI26TSF, one with OAI26BSD), none shared beyond a five-word mathematical phrase; largest share OAI26lib, 19 of 26 locators; contents compared with OAI26lib: not possible, only one file of it could be read. The order of the sections is the one their lines of needs force (1.1 → 1.2 → 1.4 → 1.5 → 2.8 → 2.9 → 2.10 → 2.11 → 4.15 → 5.16 → 5.17 → 5.18, and 3.12 → 3.13 → 5.18).

**Research link:** The sections are the matrix-invariance and synchronization steps (counterparts of Theorem 17.15 and Theorem 17.17(i) of OpenAI, Finiteness of Tate–Shafarevich groups, 2026) on which the collection's formal proofs for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш rest; README Summary and OAI26TSF §17.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): every headline is carried by the OpenAI mathematics collection's Lean library (the dial theorem read there; the others by the README's locators), which meets the tests of published mathematics, personal mathematics and importance and fit. Field: mathematics (linear algebra in length categories, for number theory). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Five small corrections and two format notes, none blocking. Every statement of the README was instantiated and recomputed (table below), every supplier section cited on a line of needs was opened where it stands today, both Lean statements were read against 0.20(b), and the manuscript locators were checked against the texts. The formal library was readable in one file only (the one behind 5.18(c)–(d)), which agrees with the README.

## C01 — The route of 0.20(b) says the module of points of the field calculus of K is K, and the Check "Injectivity is needed" calls ℤ/4 the points of the ℤ/4 calculus; the supplier defines the module of points otherwise

A reader who opens DimensionModulesAndDefinableSubspaces to check the hypothesis of 0.20 ("multiplication by c_i − c_j is injective on W") finds that W is not K there. Its §2.3 defines the module of points as the quotient of the compatible families by the null families, and the Checks of its §2.4 say that the module is not unique and that the field calculus of K is "also" represented by W = K: K is a representation, not the module of points. The conclusions are unaffected. In the route of (b), line 99, W is a module over the field K, so every nonzero c_i − c_j is invertible on it whatever W is. In the Check, line 107, 4 kills W (4·1 maps the greatest subspace of arity one into the least) and W ≠ 0 (the mass is 1, §4.6 Checks there), so 2 is not injective on W. Smallest change: in line 99 write "its module of points is a K-vector space, on which c_i − c_j is invertible", and in line 107 "is not injective on the module of points, which 4 kills and which is not 0".

## C02 — The Check "Counting paddles" of 4.15 and the Examples line of Layer 4 take a station with five coordinates, which no station has

coords = L × arch(k) (RestrictionSpacesOfStationsPartII §1.3(a)), the kit's basis is indexed by Arch K with #Arch K = [K : ℚ] (RestrictionSpacesOfStations, Standing notation and §1.4), and the station field is totally complex (RestrictionSpacesOfStations §1.7(b)), so |coords| is even. The count itself is right and does not depend on the parity: with |coords| = 6 (three lanes over ℚ(i)), depth = ⌊log₂ 6⌋ = 2 and the menu has the same 24 entries, 8 at e = depth (three matrices) and 16 flips. Replace 5 by 6 in the Check (line 538) and in "the 24 paddles of a station with five coordinates" (line 548); or keep 5 and say "an index type of five elements, as in (f)". The Check of 4.14 on a layout of five points is about an arbitrary finite set and is fine.

## C03 — Three statements use a section their line of needs does not list

4.14(c)–(e) are stated with bit(A, s, t) and with letters, both defined in 2.8(a), and the line of needs of 4.14 (line 505) and the Dependencies paragraph of Layer 4 list no section of this roadmap; an implementer who builds 4.14 from its needs has no bit. 5.17(a) is stated with base = base(n) ("cursor(1) = base", "a·cursor(x) = base"), which is InterpolationAtRetainedPlacesPartII §1.9, absent from line 601. 2.8(b) uses the action of Z_G on maps (a·read(d, A)), which is 1.3(a), absent from line 340. None of the three edges creates a cycle (2.8 needs only 1.4, 1.5 and suppliers). Add 2.8 to the needs of 4.14, InterpolationAtRetainedPlacesPartII §1.9 to those of 5.17 and 1.3 to those of 2.8, and the same to the three Dependencies paragraphs.

## C04 — Item 4 of "What the manuscripts state" lost the section the filed text names

The filed text, section 19(4) (board issue 42329), says that Definition 17.16 and the rest of Theorem 17.17(i) are compared in Part IV, "§17 there"; the README (line 659) says only "are compared by RestrictionToSynchronizedIntervalsPartIV". A reader of Part IV cannot find the comparison without the number. Write "in section 17 of RestrictionToSynchronizedIntervalsPartIV, in the family's numbering", which holds whatever layer that section falls in.

## C05 — The route of 5.16 lists what the canopy gives without the clause that 1.7(a) needs

5.16(a) applies 1.7(a) at n = W, and 1.7(a) asks a G-moderate n; 5.16(b) uses dim V(1)^[W] = W·dim V(1), which asks [W] small. The first bullet of the route (line 569) lists three consequences of Canopy(g, W) and not the one used: InterpolationAtRetainedPlacesPartII §1.9 makes "W is moderate at G" a clause of the canopy. Add "W is moderate at G, so [W] is G-small" to that bullet.

## N01 — The fifth Check of 5.18 writes lag(0) = 3·lag(1/3)

Line 637: the walk returns to 0 modulo 1 at i = 3, where the width is 1; "lag(1) = 3·lag(1/3), and lag(1) = 0 by (a)" says what is used.

## N02 — The Dependencies paragraph of Layer 1 omits the Mathlib names of 1.6

Line 324 lists the roadmap sections of 1.6 and not `Finset.sum_range_succ`, `Finset.sum_range_succ'`, which its line of needs has.

## Tables of the pass

### Declarations and targets

| item | context | values computed | result |
| --- | --- | --- | --- |
| `pencil_rank_sum_direction` | no section variables; binders K field, V finite-dimensional, V′ arbitrary, A B : V →ₗ[K] V′, c : Fin N → K injective; ℕ-valued | N = 0: 0·rank B = 0 ≤ empty sum 0. N = 1: 0 ≤ rank(A + c₀B). K = 𝔽₂, c = (0, 1): rank B ≤ rank A + rank(A + B), subadditivity. V = K², V′ = K, A, B functionals, N = 3: 2·1 ≤ at least 2 (at most one member vanishes). B = 1, A = −diag(c): N(N − 1) on both sides. Without finite dimension: A of infinite rank and B of rank 1 give 0 on the right and N − 1 on the left, so the hypothesis is needed and is present | true as typed; equals 0.20(b) |
| `pencil_rank_sum_offset` | same | A = 1, B = −1 on K, c = (1, 2, 3): 2·1 ≤ 0 + 1 + 1, equality. A = −diag(0, 1, 2), B = 1, c = (0, 1, 2): 2·2 = 4 ≤ 6 | true as typed; equals 0.20(b) |
| 0.20(a) | strict calculus with least subspace in arity one; N ≥ 1 | telescoping recomputed: (N − 1)·rel(ES, X) + rel(W_N, X) ≤ Σ_i rel(Y_i, X). N = 1: 0 ≤ rel. Zero ring: W = 0, one subspace per arity, 0 ≤ 0. ℤ/4, c = (0, 2): 1 > 0 + 1/2, hypothesis fails | sound |
| 1.1 | I small, nonempty in (b) | one index: equality; two lines of K²: r ≤ 2 on both sides; route gives D(⋀Y, X) ≤ r − #I·r + ΣD | sound |
| 1.2 | as stated per clause | plane example: ranks 1, 1, 2 and 2·2 = 4; swap example: z⁻¹(K·(1,0)) = K·(0,1); (e) summed over i gives the factor #I | sound |
| 1.3 | Z_G action | id + id = 0: scalar(2) = 0, every odd scalar is id | sound |
| 1.4 | torsion-free where stated | pair formula 2 = 1 + 1; (b) with J empty: cols has rank 0 and the bound holds; counterexample 1 + 1 > 1; (c) on K³: 6 ≤ 6 and 4 ≤ 6; (e) recomposed from (c) twice and (d) at each k | sound |
| 1.5 | (c) legal families | A = id_K: 2 ≤ 2; no off-diagonal vanishing: 2 > 1; kernel argument of (b) redone: f(i, a) = 0, f(i, τk) = 0 for k ≠ i, then f(k, τk) = 0 | sound |
| 1.6 | [n], [n + 1] small | (n − 2)Σf = Σ_(i<n)(i·f(i+1) + (n−1−i)f(i)) − f(0) − f(n); constant urns: (n − 2)(n + 1) ≤ n(n − 1), slack 2; n = 0: −2u·f(0) ≤ 0 | sound |
| 1.7 | scales g ≤ G | F = i², n = 2: 2 ≤ 4 and 6 > 4; 9 maps, log 9 = 2 log 3; J empty: 0 = |I|·log 0 with log 0 = 0; non-pocket scale: 2^m ≥ H^(log 2·log H); interval argument redone: 2εδ ≤ₐ εδ | sound |
| 2.8 | runner, rules at k | bit and unfold witnesses recomputed; pack at z = 0 and z = 1 | sound |
| 2.9 | Y torsion-free | samples x = i + 1 ≤ m, x = m + j + 1 ≤ m + n, x = 0; rows and columns matched to 1.5(b) with a = m and a = n | sound |
| 2.10 | rules at k | shapes (2i, 2n − 1 − 2i) and (2i + 1, 2n − 2 − 2i) both dominate twice (i, n − 1 − i); in (b) m + n + 1 = n at shape (i, n − 1 − i); n = 3: one 1 × 1 block | sound |
| 2.11 | k ready at G | peeling margin 70b² − 382b + 480 − 200bd + 360d re-expanded; at b = 100, d = 0: 4 562 880 − 3 900 600 = 662 280; shrinking margin 2l − n² + 3n − 2 = 70 298 at n = 100, l = 40 000; l = 1: −n(n − 3); steps(0) = 100 | sound |
| 3.12 | X torsion-free | (k + 1 − l)(m − 1) − (k − l)m = m − 1 − (k − l); k = 2: 24 < 33; m = k + 1: equal | sound |
| 3.13 | k fork-ready | x = 50: 2 and 3, children 2, 5, 8, 11 < 32; child bound 2me + 2me; −7 = 3 + 5·(−2) | sound |
| 4.14 | I finite nonempty | entry (i, j) of (c): A(s·low(d, i), t·low(d, j)) under a = b and equal high(d + 1); (d): in(s, reversed code) returns i; five points: k = 2, 8 > 4 | sound |
| 4.15 | (f) I internally finite | 8·3 = 24, three matrices at e = depth; I a point: depth 0, conclusion is the hypothesis on scalars | sound (C02) |
| 5.16 | marquee | F(W) − F(0) = dim U; bar(W − 1) = move(i)∘bar(W − 1 − i) | sound (C05) |
| 5.17 | plain plates | logSize(2^14) = 14·0.6931/10 = 0.9704; cursor(x) = 1 for x < log 2/n; (9) at (0, x, x, a²) | sound |
| 5.18 | marquee under the section page | 2^16 = 2^14·4; ports 11 and 9; 42 ≤ 64, 42 > 32; lag(x) = lag(x − k) from the two superadditivities and lag(t) + lag(1 − t) = 0 | sound (N01) |

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.20 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | (P0)–(P6), hom a submodule containing 1 |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | strict calculi |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.4 | yes | yes | (c) points injective, (d)–(e) points of preimages and of images |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.1 | yes | yes | (a) A ⊔ A′ = A + A′, modular lattice |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.4 | yes | yes | (a)–(c) least subspaces, images, kernels, tA ≤ B iff t ∈ hom(A, B) |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (a) modular and strictly increasing; (b) the rules of relative rank |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.6 | yes | yes | (b) rank–nullity, needing only the least subspace |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | (b) residue sums over small types |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.13 | yes | yes | (d) the exact forms, for I small at G |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.8 | yes | yes | (b) splitting and triangle inequality of D |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | (a) subobjects, quotients, induced maps; (b) the comparison of leakage, with the hypotheses 1.2(a) supplies |
| 1.1 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | (b) products, (c) blocks and single, (e) meets with membership |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | (b) residue sums over small types |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.8 | yes | yes | (b) splitting and triangle inequality of D |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | (c) dim, D, equality from U ≤ V and dim V ≤ dim U, modular identity |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | (c) rank–nullity on every subobject |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | (a) injective maps keep dim, injective endomorphisms bijective; (c) the endomorphism ring |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | (a) subobjects, quotients, induced maps; (b) the comparison of leakage, with the hypotheses 1.2(a) supplies |
| 1.2 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | (b) products, (c) blocks and single, (e) meets with membership |
| 1.2 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes | (a) weights, (c)–(d) dimension of products, (e) D(W, ⋀U) ≤ Σ D(W, U_i) |
| 1.3 | VerticalFluxReduction 1.1 | yes | yes | (b) Z_G, scalar, constancy, the natural ring homomorphism |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | (a) injective maps keep dim, injective endomorphisms bijective; (c) the endomorphism ring |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | (a) subobjects, quotients, induced maps; (b) the comparison of leakage, with the hypotheses 1.2(a) supplies |
| 1.3 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | (b) products, (c) blocks and single, (e) meets with membership |
| 1.4 | ExtractionOfGaussianFlags §1.1 | yes | yes | (a) powers, (b) entries eval_j∘f∘single_i, target index first, and entries of composites; index types small at G |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | (b) residue sums over small types |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | (c) dim, D, equality from U ≤ V and dim V ≤ dim U, modular identity |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | (c) rank–nullity on every subobject |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | (b) products, (c) blocks and single, (e) meets with membership |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.16 | yes | yes | (d) joins; images of products under copi |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes | (a) weights, (c)–(d) dimension of products, (e) D(W, ⋀U) ≤ Σ D(W, U_i) |
| 1.5 | ExtractionOfGaussianFlags §1.1 | yes | yes | (a) powers, (b) entries eval_j∘f∘single_i, target index first, and entries of composites; index types small at G |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | (c) rank–nullity on every subobject |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | (a) subobjects, quotients, induced maps; (b) the comparison of leakage, with the hypotheses 1.2(a) supplies |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | (b) products, (c) blocks and single, (e) meets with membership |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.16 | yes | yes | (d) joins; images of products under copi |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes | (a) weights, (c)–(d) dimension of products, (e) D(W, ⋀U) ≤ Σ D(W, U_i) |
| 1.6 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer and the quotation ★ |
| 1.6 | HyperfiniteLengthCategories 3.8 | yes | yes | (b) testable: internally finite with cardinality at most a standard power of the bound; probes of one level |
| 1.6 | HyperfiniteLengthCategoriesPartII 2.7 | yes | yes | (b) lifts, (d) small types |
| 1.6 | HyperfiniteLengthCategoriesPartII 3.8 | yes | yes | (e) extrema on nonempty testable types, (f) selection |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | (b) residue sums over small types |
| 1.7 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer and the quotation ★ |
| 1.7 | HyperfiniteLengthCategories 3.6 | yes | yes | internal maps, finiteness, internal cardinality |
| 1.7 | HyperfiniteLengthCategories 3.7 | yes | yes | hyper arithmetic by ★, powers |
| 1.7 | HyperfiniteLengthCategories 3.8 | yes | yes | (b) testable: internally finite with cardinality at most a standard power of the bound; probes of one level |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | (a) the four relations; ≺ is the failure of ≼ |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (e) testable iff internal cardinality ≼_H 1 |
| 1.7 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | (b) res, 0 off the moderate elements |
| 1.7 | HyperfiniteLengthCategoriesPartII 2.7 | yes | yes | (b) lifts, (d) small types |
| 1.7 | HyperfiniteLengthCategoriesPartII 3.8 | yes | yes | (e) extrema on nonempty testable types, (f) selection |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | (b) residue sums over small types |
| 1.7 | RestrictionToSynchronizedIntervals 4.12 | yes | yes | (a) pocket scales, 1 ≺_v(G) log H |
| 2.8 | ExtractionOfGaussianFlags §1.1 | yes | yes | (a) powers, (b) entries eval_j∘f∘single_i, target index first, and entries of composites; index types small at G |
| 2.8 | HyperfiniteLengthCategories 2.4 | yes | yes | internal versions of standard types |
| 2.8 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer and the quotation ★ |
| 2.8 | HyperfiniteLengthCategoriesPartIII 5.18 | yes | yes | (a) rank 0 iff the map is 0 |
| 2.10 | HyperfiniteLengthCategoriesPartII 3.8 | yes | yes | (e) extrema on nonempty testable types, (f) selection |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | (b) residue sums over small types |
| 2.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (e) testable iff internal cardinality ≼_H 1 |
| 2.11 | HyperfiniteLengthCategoriesPartII 2.7 | yes | yes | (b) lifts, (d) small types |
| 2.11 | HyperfiniteLengthCategoriesPartIII 5.18 | yes | yes | (a) rank 0 iff the map is 0 |
| 3.12 | HyperfiniteLengthCategoriesPartII 3.8 | yes | yes | (e) extrema on nonempty testable types, (f) selection |
| 3.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | (b) residue sums over small types |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | (c) dim, D, equality from U ≤ V and dim V ≤ dim U, modular identity |
| 3.13 | VerticalFluxReduction 1.1 | yes | yes | (b) Z_G, scalar, constancy, the natural ring homomorphism |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer and the quotation ★ |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | (a) injective maps keep dim, injective endomorphisms bijective; (c) the endomorphism ring |
| 4.14 | RestrictionSpacesOfStations §1.3 | yes | yes | u-guarded: row sums of weights at most e^u, so a 0/1 matrix with one nonzero entry per row is 0-guarded |
| 4.15 | RestrictionSpacesOfStations §1.3 | yes | yes | u-guarded: row sums of weights at most e^u, so a 0/1 matrix with one nonzero entry per row is 0-guarded |
| 4.15 | RestrictionSpacesOfStations §1.7 | yes | yes | (c) settings with G ≤ sharp, n, lanes of any size, the flag roomy; (d) station parameters |
| 4.15 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes | (a) coords = L × arch(k) |
| 4.15 | RestrictionSpacesOfStationsPartIII §2.7 | yes | yes | (a) integer grid, gloss, scoped; (b) strut; (c) grid actions |
| 4.15 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer and the quotation ★ |
| 4.15 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | (a) subobjects, quotients, induced maps; (b) the comparison of leakage, with the hypotheses 1.2(a) supplies |
| 5.16 | InterpolationAtRetainedPlacesPartII §1.9 | yes | yes | logUnit, base, slide, Canopy, which includes that W is moderate at G and dim X ≤ res(W)·unit |
| 5.16 | InterpolationAtRetainedPlacesPartIII §1.1 | yes | yes | (b) table(natMat d) = d·1; (c) strut(table A) = track(A) for OK A |
| 5.16 | RestrictionSpacesOfStations §3.13 | yes | yes | (a) whole objects, (b) byMap, functorial |
| 5.16 | RestrictionSpacesOfStations §5.19 | yes | yes | (a) ht(f(U)) ≤ ht(U), ht(ΠU) = Σ ht(U_i) |
| 5.16 | RestrictionSpacesOfStationsPartII §1.4 | yes | yes | track, sheets, V(x), height, unit |
| 5.16 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | printings and plates, with vx |
| 5.16 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | clauses (2), (6) and (9) as used |
| 5.16 | RestrictionSpacesOfStationsPartIII §2.7 | yes | yes | (a) integer grid, gloss, scoped; (b) strut; (c) grid actions |
| 5.16 | VerticalFluxReduction 2.3 | yes | yes | spellings of copi and of matrices of spelled maps |
| 5.16 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | (c) rank–nullity on every subobject |
| 5.16 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | (a) injective maps keep dim, injective endomorphisms bijective; (c) the endomorphism ring |
| 5.16 | HyperfiniteLengthCategoriesPartIII 4.16 | yes | yes | (d) joins; images of products under copi |
| 5.16 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes | (a) weights, (c)–(d) dimension of products, (e) D(W, ⋀U) ≤ Σ D(W, U_i) |
| 5.17 | InterpolationAtRetainedPlacesPartIII §1.1 | yes | yes | (b) table(natMat d) = d·1; (c) strut(table A) = track(A) for OK A |
| 5.17 | RestrictionSpacesOfStations §1.7 | yes | yes | (c) settings with G ≤ sharp, n, lanes of any size, the flag roomy; (d) station parameters |
| 5.17 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths (x ≥ 0 moderate at d), loft, d depending on roomy |
| 5.17 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | natMat, logSize(m) = log m/n, Pass; (c) ht(natMat m) ≤ logSize(m) |
| 5.17 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | printings and plates, with vx |
| 5.17 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | clauses (2), (6) and (9) as used |
| 5.18 | InterpolationAtRetainedPlacesPartII §1.9 | yes | yes | logUnit, base, slide, Canopy, which includes that W is moderate at G and dim X ≤ res(W)·unit |
| 5.18 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths (x ≥ 0 moderate at d), loft, d depending on roomy |
| 5.18 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | clauses (2), (6) and (9) as used |
| 5.18 | RestrictionSpacesOfStationsPartIII §1.3 | yes | yes | (c) Pass(x, y, 1) gives vx(x, y, 1) injective |
| 5.18 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict(U, x) |

The five roadmaps written without a section sign (HyperfiniteLengthCategories and its Parts II and III, VerticalFluxReduction, RestrictionToSynchronizedIntervals) were read as accepted designs on the board, where each stands earlier in the merge order; the others at the heads of their open pull requests. DimensionModulesAndDefinableSubspaces §4.1(b) passes the rules of relative rank on from ContinuousRankLatticesAndFiltrationsPartIII §2.1, which was opened too: its (b), (d) and (e) are the three rules the route of 0.20(a) uses.

## Verified sound

- Declarations read: 2 of 2, against their elaborated types. Both carry every binder in their own signature; the finite dimension of V is needed (table) and present; V′ is arbitrary, as 0.20(b) says; the ℕ-subtraction at N = 0 gives 0 ≤ 0, as the docstring and 0.20(b) say. Neither follows from the pinned libraries in one step: Mathlib has no rank inequality for pencils, and the two Tau Ceti theorems of `TauCeti/LinearAlgebra/Matrix/Rank/Pencil.lean` (`Matrix.rank_add_smul_le_of_infinite`, `LinearMap.finrank_range_add_smul_le_of_infinite`) bound single members from infinitely many parameters, as the README says. No padding, no sorry'd data, no option, `theorem` throughout.
- Headline theorems: the README lists four (pencil inequality, vanishing of readings, stability under every grid matrix, exact length with the dial theorem). The vector-space form of the first is stated; the module docstring names the other forms and the other three as not statable, each with the carriers it lacks, and those carriers are indeed in neither pinned library. The two statable items left out (4.14(e), 1.6(b)) are steps, and the docstring says so.
- Targets read: 19 of 19 sections, every clause, route and Check (51 Checks recomputed; all hold; C02 and N01 concern the wording of two).
- Supplier citations: 99 citations on 19 lines of needs, each opened (table). Every cited section exists and states what is used. The conventions agree across roadmaps: entries index the target first here and in ExtractionOfGaussianFlags §1.1(b); logSize(m) = log m/n, logUnit(10) = 14 and base(10) = 16384 agree with RestrictionSpacesOfStationsPartII §1.2(a) and InterpolationAtRetainedPlacesPartII §1.9; a pocket scale is defined once, in RestrictionToSynchronizedIntervals §4.12(a), and only cited here.
- The unsigned form of the five board-only suppliers: with the roadmap's name before every id, the content repository's reader takes each id as a citation of that roadmap and keeps it even where this roadmap has a section of the same number (tried on a line holding 1.1, 2.8, 3.12 and 4.15). It is not the list-after-one-opener form that loses edges.
- Pinned declarations: `PEquiv`, `PEquiv.toMatrix`, `PEquiv.toMatrix_mul_apply`, `PEquiv.mul_toMatrix_apply` (both over a `NonAssocSemiring`), `PEquiv.toMatrix_symm`, `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self`, `LinearMap.finrank_range_add_finrank_ker`, `Module.IsTorsionFree` all exist in the files named.
- Ownership: 0.20 is stated nowhere else (DimensionModulesAndDefinableSubspaces §4.6 has clauses (a)–(e), VerticalFluxReduction §0.15 the planned clause (f)); it stands as a section of this roadmap that says where it belongs, which is the right place while that roadmap is an open pull request. The record of the addition names the layer heading and the id as the README has them. The pull request changes only the package folder.
- Locators verified: 7 of 7 manuscript locators (OAI26TSF §17 p. 455, Lemma 17.11 p. 463, Theorem 17.15 p. 467 with its proof from p. 468, Definition 17.16 and Theorem 17.17 p. 472; OAI26BSD Definition 3.62 p. 85, whose formula is the one quoted), and the 20 declaration names of the one library file held (the file of the dial theorem), whose statements are 5.18(c)–(d): ports = ⌈loft²⌉ + 2 with the two bounds, the notch and its decomposition, the cue, and the three fields of the dial.
- Policy: no pull-request numbers, process words, machine paths, source line numbers or gaps in the README or the Lean file.
- Filed text: 19 sections and the opening paragraphs compared; departures: none. Statuses, the addition (as 0.20(a), with N ≥ 1 and the remark on the least subspace) and the five items on the manuscripts are carried; "Part I §12(a)" follows that text to RestrictionToSynchronizedIntervals §4.12(a). C04 is a lost section number, not a re-pointed citation.

Dependency check:

```
depcheck: 169 roadmaps, 962 edges, 0 problem(s)
```

Section check (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces; ExtractionOfGaussianFlags; RestrictionSpacesOfStations; RestrictionSpacesOfStationsPartII; RestrictionSpacesOfStationsPartIII; InterpolationAtRetainedPlacesPartII; InterpolationAtRetainedPlacesPartIII
sections: 0 finding(s)
```

(The first line is shortened: the pull requests' numbers and heads are left out.) The section check does not see the five suppliers that exist only on the board, so their edges were checked by hand in the table above.

## Not verifiable

- The filed status "proved in the collection's Lean development" for 1.1–5.17 and 5.18(a)–(b): of the formal library only the file of 5.18(c)–(d) was available to read. The file and declaration names of the other eighteen locator lines were not opened; nothing was built.
- HyperfiniteLengthCategories §§2.4, 2.5, 3.6 and 3.7 were read at their headings and opening clauses only (internal types, transfer, internal maps and cardinality, hyper arithmetic); the uses here are of their general content, not of one clause.
- Whether the module of points of the field calculus is isomorphic to K (C01): the supplier's construction was not computed; only its own statement that K is another representation was read.

## Questions for the author

- The marquee of 5.16 asks strut(table A) = track(A) for every A ∈ mat, while InterpolationAtRetainedPlacesPartIII §1.1(c) proves it for OK A and the routes use it for OK A only. Is the clause for every A what the library's structure has? The file was not available.

## Source issues

- none

Source independence: 10 passages compared with 3 sources (five of 5.18(c)–(d) with the library's file of the dial theorem, four items of the comparison with OAI26TSF, one with OAI26BSD), none shared beyond a five-word mathematical phrase; largest share OAI26lib, 19 of 26 locators; contents compared with OAI26lib: not possible, only one file of it could be read. The order of the sections is the one their lines of needs force (1.1 → 1.2 → 1.4 → 1.5 → 2.8 → 2.9 → 2.10 → 2.11 → 4.15 → 5.16 → 5.17 → 5.18, and 3.12 → 3.13 → 5.18).

Research link: The sections are the matrix-invariance and synchronization steps (counterparts of Theorem 17.15 and Theorem 17.17(i) of OpenAI, Finiteness of Tate–Shafarevich groups, 2026) on which the collection's formal proofs for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш rest; README Summary and OAI26TSF §17.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): every headline is carried by the OpenAI mathematics collection's Lean library (the dial theorem read there; the others by the README's locators), which meets the tests of published mathematics, personal mathematics and importance and fit. Field: mathematics (linear algebra in length categories, for number theory). No cited author matches the pull request's author.

## For the human reviewers

- **Not tested.** OAI26lib carries 19 of 26 locators and only one of its files could be read: wording was compared for 5.18(c)–(d) alone, and the README's sections were not set beside the library's file list (each section names one to five files).
- **Licence.** The filed text reports the repository under Apache 2.0 with an unfilled copyright line, and Lean files with no copyright line; the README restates definitions and statements of that library in its own words.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5233d7eb3c7a05d449653b95ae2956cb1dbf06e1", "job": "RT-RestrictionToSynchronizedIntervalsPartIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
