<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47420#issuecomment-8112691221 -->
Red team round 2 pass b (claude) of 0a86d15

Verdict: accepted

**Source independence:** 13 passages compared with 3 sources (OAI26lib: the docstrings and statements of the files of 1.1–1.2, 1.4, 1.7(d), 2.11, 3.12, 3.13, 4.15, 5.16 and 5.18; OAI26TSF: Theorem 17.15, its proof, Theorem 17.17(i); OAI26BSD: Definition 3.62), none shared beyond one five-word mathematical phrase (N01); largest share OAI26lib, 19 of 27 locators (OAI26TSF 6, OAI26BSD 2); contents compared with OAI26lib (a folder of files, no table of contents: each section draws on one to five files, in the order the lines of needs force) and with OAI26TSF §17 (one section, whose route by a factorisation lemma the roadmap does not follow): independent

**Research link:** Layers 1–5 are the matrix-invariance and synchronization steps, counterparts of Theorems 17.15 and 17.17(i) of OpenAI, Finiteness of Tate–Shafarevich groups (2026), that the collection's formal proofs on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш use; rests on the README's Summary and on OAI26TSF §17 and the library files as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the four headlines are the OpenAI collection's rank_affine, vanish, Loaded.store_all, length and full (opened at commit 25d68c0), which meets the tests of published mathematics, personal mathematics and importance. Field: mathematics (linear algebra in length categories, for number theory). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding. Two small corrections and two format notes, none blocking. Every finding and correction of the two round-1 passes is repaired at this head, and no repair introduced an error. The second pass recomputed every statement, opened every supplier section cited on a line of needs, read the formal library's statements of the four headline theorems, and checked the manuscript locators.

Source independence: 13 passages compared with 3 sources (OAI26lib: the docstrings and statements of the files of 1.1–1.2, 1.4, 1.7(d), 2.11, 3.12, 3.13, 4.15, 5.16 and 5.18; OAI26TSF: Theorem 17.15, its proof, Theorem 17.17(i); OAI26BSD: Definition 3.62), none shared beyond one five-word mathematical phrase (N01); largest share OAI26lib, 19 of 27 locators (OAI26TSF 6, OAI26BSD 2); contents compared with OAI26lib (a folder of files, no table of contents: each section draws on one to five files, in the order the lines of needs force) and with OAI26TSF §17 (one section, whose route by a factorisation lemma the roadmap does not follow): independent

Research link: Layers 1–5 are the matrix-invariance and synchronization steps, counterparts of Theorems 17.15 and 17.17(i) of OpenAI, Finiteness of Tate–Shafarevich groups (2026), that the collection's formal proofs on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш use; rests on the README's Summary and on OAI26TSF §17 and the library files as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the four headlines are the OpenAI collection's rank_affine, vanish, Loaded.store_all, length and full (opened at commit 25d68c0), which meets the tests of published mathematics, personal mathematics and importance. Field: mathematics (linear algebra in length categories, for number theory). No cited author matches the pull request's author.

## Earlier findings, verified at this head

| Earlier remark | State | Witness at this head |
| --- | --- | --- |
| Round 1 pass a, F01 (P2), and pass b, C01: the module of points of the field calculus is not K, nor that of the ℤ/4 calculus ℤ/4 | repaired | Route of 0.20(b), line 99: "its module of points (DimensionModulesAndDefinableSubspaces §2.3) is a K-vector space, on which each c_i − c_j, a nonzero element of K, acts invertibly and so injectively". Check, line 107: "is not injective on the module of points W: the matrix 4·1 maps ⊤₁ = ℤ/4 into ⊥₁ = 0, so 4W = 0 … W ≠ 0, since the three subspaces 0, 2·ℤ/4 and ℤ/4 of arity one have distinct points". Recomputed: §2.4(b) and §3.4(a) of the supplier give 4W = 0, §2.4(c) gives W ≠ 0, and 2 injective would force W = 0. The docstring of the Lean file says "act injectively on the module of points". |
| Pass a, C01: the module of points was cited at §2.4 | repaired | Line 87: "its module of points (DimensionModulesAndDefinableSubspaces §2.3), which represents M through the points of its subspaces (DimensionModulesAndDefinableSubspaces §2.4)"; §2.3 is on the line of needs (101), in the Dependencies (120) and in the supplier contract (778). §2.3 of the supplier is "Compatible families and the module of points", W = F/N. |
| Pass a, C02: the split of 3.13 was computed at k = 0 | repaired | Line 468: "For k = 1, m = samples(1) = 8, j = 0 < k and e = tower(0) = 2: B = 2m·e = 32, and x = 100 < 4m·tower(1) = 128 splits as 100 mod 32 = 4 and ⌊100/32⌋ = 3; the children 4 + 3i (i < 8) are 4, 7, 10, …, 25, all below 4me = 64". Recomputed: 100 = 3·32 + 4, 4 + 21 = 25 < 64. |
| Pass a, C03, and pass b, C03: lines of needs of 5.18, 5.16, 4.14, 5.17 and 2.8 omitted sections used | repaired, with two further instances of the same kind found in this pass (C01 below) | Line 628 has 2.11, ExtractionOfGaussianFlags §1.1 and HyperfiniteLengthCategoriesPartIII 4.15, 4.16 and 4.17; line 574 has ExtractionOfGaussianFlags §1.1; line 505 has 2.8; line 601 has InterpolationAtRetainedPlacesPartII §1.9; line 340 has 1.3. The Dependencies paragraphs agree. No cycle: the section check reports none. |
| Pass a, N01: the README named one of the two statable non-headlines | repaired | Line 77: "The layout identities 4.14(e) over a semiring are statable with Mathlib's `PEquiv.toMatrix`, and the urn inequality 1.6(b) over an ordered field, but both are elementary steps on the way to 4.15 and 2.10". |
| Pass b, C02: a station with five coordinates | repaired | Line 538: "For \|coords\| = 6 (three lanes over a station field of degree 2; \|coords\| = \|L\|·#arch(k) is always even, the station field being totally complex, RestrictionSpacesOfStations §1.7(b))"; line 548: "six coordinates". §1.7(b) of that roadmap asks an internally totally complex station field. ⌊log₂ 6⌋ = 2, 8·3 = 24, 8 entries at e = depth giving 3 matrices, 16 flips. |
| Pass b, C04: item 4 of the comparison lost the section of Part IV | repaired | Line 659: "are compared in section 17 of RestrictionToSynchronizedIntervalsPartIV, in the family's numbering". |
| Pass b, C05: the canopy clause that 1.7(a) needs | repaired | Line 569: "1 ≺_v(d) W, and W is moderate at G, so that 1.7(a) applies at n = W and [W] is G-small". InterpolationAtRetainedPlacesPartII §1.9 lists "W is moderate at G" among the clauses of Canopy(g, W). |
| Pass b, N01: lag(0) = 3·lag(1/3) | repaired | Line 637: "reaches the width 1 at i = 3, so lag(1) = lag(0) + 3·lag(1/3), and lag(0) = lag(1) = 0 by (a) forces lag(1/3) = 0 exactly". |
| Pass b, N02: Mathlib names of 1.6 in the Dependencies | repaired | Line 324: "and Mathlib `Finset.sum_range_succ` and `Finset.sum_range_succ'`". |
| Pass b, question: is the marquee's table clause for every A ∈ mat? | answered, no change needed | The library's structure Marquee has the field `table (A) : grid.strut (z.table A) = z.track A`, for every A (ER/Dense/Marquee.lean), as the README and the filed text have it. |

## C01 — Two more statements use sections that their lines of needs do not list

An implementer who builds a section from its line of needs lacks an object the statement names. This is the kind of slip that round 1 corrected in five places; two instances remain. The theorem of 2.11 is stated with a runner, the rules at k and read(k, A), all defined in 2.8(b), and its line of needs (line 404) lists 1.3, 1.6 and 2.10 but not 2.8, which it reaches only through 2.10. 5.17(b) defines link(x, y, w) as a copair of two maps on the binary product V(x) × V(y) and calls it bijective, and 5.17(d) is proved from injectivity of a map; copair, the binary product and bijective maps are HyperfiniteLengthCategoriesPartIII 3.10, 3.12 and 3.13 (opened: 3.12 has "copair(f, g) = f∘fst + g∘snd", 3.13(a) defines bijective), and the line of needs of 5.17 (line 601) names no section of that roadmap. Add 2.8 to the needs of 2.11, and HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.13 to those of 5.17, with the same in the Dependencies paragraphs of Layers 2 and 5. Neither edge creates a cycle: 2.8 needs only Layer 1, and the supplier is earlier in the merge order.

## C02 — The Summary says that all three proofs reach their results through the arrangement theorem, while the filed text says this of two

A reader of the Summary (line 3) takes the finiteness of Tate–Shafarevich groups to be reached, like the two results on elliptic curves, through the parts "which build the synchronized cut of a station, prove the arrangement theorem of the family and compose its stages". The filed text (board issue 42329, "Why it matters for the library") distinguishes: the formal proofs of the zeros and of the rank apply the arrangement theorem and the statement composing the stages, and the finiteness proof assembles a variant from the family's lemmas. The end goal itself is named correctly. It would be enough to add, after "compose its stages", that the finiteness proof uses a variant assembled from the family's lemmas.

## N01 — Item 5 of "What the manuscripts state" stays closer to the manuscript's sentence than the filed text did

Line 660 describes the substitution estimate as "comparing interpolation at q + 1 points with a Taylor expansion and losing a factor (q + 1)/q per replaced variable". The manuscript's sentence at that place (OAI26TSF line 23382, p. 468) has the same three clauses, with five consecutive words shared ("interpolation at q + 1 points"). The mathematics forces the terms, and the sentence is one clause, so this is no finding; the filed text's wording of the same item (evaluation at q + 1 points against a triangular lower bound) is the roadmap's own and would serve.

## N02 — 0.20(b) would also hold with the target finite-dimensional

0.20(b) and both Lean statements ask that the source V be finite-dimensional. The inequality holds as soon as A and B have finite rank, for instance when V′ is finite-dimensional and V is arbitrary: both maps factor through V/(ker A ∩ ker B), which embeds in V′ × V′. Tau Ceti's lemma on pencils that the README compares, `LinearMap.finrank_range_add_smul_le_of_infinite`, is stated in that form (target finite-dimensional, source arbitrary). The statement as it stands is true and needs some such hypothesis (A of infinite rank and B of rank 1 with N = 2 give 1 ≤ 0 + 0 in `finrank`); a second form, or the hypothesis that A and B have finite rank, would be an offer to the implementer, not a correction.

## Verified sound

Counts: 2 Lean declarations read and compared with 0.20(b) in their elaborated types (no binder lost; ℕ-valued, truncated subtraction as the README says); 19 README sections read in full with the Conventions, the comparison with the manuscripts, the consumers, the scope and the supplier contracts; 110 supplier citations on the 19 lines of needs checked against 48 distinct supplier sections, each opened (table below); 335 declaration names of the 26 library files named in the Status lines searched in the files at commit 25d68c0, all present, RC/NSA/Range.lean included (Legal.maxNat, Legal.liftNat, Legal.approxNat) and RC/NSA/Pocket.lean (the class Pocket, 1 ≺ₐ[G.v] hlog horizonH); the library's statements opened and compared for 2.11 (den, base, width, shots, Coins, Good, budget, steps, Ready, merit, next), 3.12 (Fork, loss, pick, samples, Ready, stable), 3.13 (Turnstile, tower, nat_stable, stable), 4.15 (depth, paddles, paddle, Loaded, Loaded.store_all), 5.16 (Marquee), 5.18 (Full, length, splice, ports, ports_bounds, Dial, full): each agrees with the README in hypotheses and constants; 7 manuscript locators opened (OAI26TSF §17 p. 455, Lemma 17.11 p. 463, Theorem 17.15 p. 467, its proof pp. 468–469, Definition 17.16 and Theorem 17.17 p. 472; OAI26BSD Definition 3.62 p. 85), all correct, the printed page read from the running head; 51 Checks and the 5 witnesses of the Conventions recomputed; 11 Mathlib names and 2 Tau Ceti names opened at the pins (`PEquiv` in Mathlib/Basic/PEquiv.lean; `PEquiv.toMatrix`, `PEquiv.toMatrix_mul_apply`, `PEquiv.mul_toMatrix_apply` with `NonAssocSemiring`, `PEquiv.toMatrix_symm` in Mathlib/Data/Matrix/PEquiv.lean; `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self`; `Finset.sum_range_succ` and `Finset.sum_range_succ'` as the additive forms; `LinearMap.finrank_range_add_finrank_ker`; `Module.IsTorsionFree`; `Matrix.rank_add_smul_le_of_infinite`, `LinearMap.finrank_range_add_smul_le_of_infinite`).

Headline theorems (step 8): the pencil inequality (1.4(c), with 0.20(a) and 0.20(b)), the vanishing of readings (2.11), stability under every grid matrix (4.15(e)–(f)), the exact length and the dial theorem (5.18(b) and (d)). Only 0.20(b) is statable at the pins and it is stated, in two halves; the module docstring names the other four with the carriers they lack. The pinned libraries have no length category, strict calculus, internal type or residue field at a scale (searched by object). Neither half is padding: the half for A follows from the half for B only after separating a vanishing parameter and inverting the others, and neither is a library lemma (Tau Ceti's two pencil lemmas bound single members from infinitely many parameters). No `set_option`, no `lemma`, no sorry'd data, no definition.

Ownership: no roadmap on main, no open roadmap pull request and no package on the board states a rank-sum inequality for pencils, marquees, paddles, the urn inequality, improvement walks, fork-readiness or cursors (searched by object in all three). The word hyperletter occurs in DiagonalNicholsAlgebrasAndPointedGeneration for the Lyndon hyperletters of Nichols algebras, another object. 0.20 is stated here because its owner, DimensionModulesAndDefinableSubspaces, is still a pull request; its §4.6 has clauses (a)–(e) and no statement on pencils; the record in the package's list of additions names this roadmap as the place and carries no unit, as the rule asks. No supplier gap and no "must provide". The pull request changes only the package's folder.

Dependency check, as run:

    depcheck: 169 roadmaps, 962 edges, 0 problem(s)

Section check, as run:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at 0d7b62c); ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); InterpolationAtRetainedPlacesPartIII (#9349 at b7018da)
    sections: 0 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Filed text (step 10), board issue 42329, section by section: the paragraphs Scope, Statuses, Owned elsewhere and Conventions are carried in the Summary, the Conventions and the scope section; §§1–18 are carried as 1.1–5.18 with every hypothesis, quantifier and constant (b_k = 100(k + 1), w_k = 2b_k, shots = w_k², den = (n − 2)(n − 3)(b + 20d), samples = 4k + 4, tower(j) = 2^(2^j), ports = ⌈loft²⌉ + 2, the dial's logUnit(n)·W ≤ 2^k); the addition of §2 is 0.20(a) with N ≥ 1, the injectivity on the module of points and the remark on the least subspace; §19 is "What the manuscripts state", items 1–5, item 4 with its section of Part IV; the statuses T1 and "proved in the collection's Lean development" are as filed; Part I §12(a) follows that text to RestrictionToSynchronizedIntervals §4.12(a), where the pocket scale is defined in those words, and the clause (f) of VFR-I §10 to VerticalFluxReduction §0.15, whose first sentence places it in DimensionModulesAndDefinableSubspaces §4.6 as clause (f). Stated beside filed statements, each recomputed and true: 0.20(b), 1.5(c), 4.14(e), 4.15(f).

Filed text: 19 sections compared (§§1–19, with the four opening paragraphs and the end goal); departures: none

### Declarations and targets

| item | context | values computed | result |
| --- | --- | --- | --- |
| `pencil_rank_sum_direction` | no section variables; K a field, V finite-dimensional, V′ arbitrary, A B : V →ₗ[K] V′, c : Fin N → K injective | N = 0: 0 ≤ 0. N = 1: 0 ≤ rank. B = id on K^n, A arbitrary: Σ_i rank(A + c_i) = Nn − Σ_i dim ker(A + c_i) ≥ Nn − n, since eigenspaces at distinct values are independent; equality for A diagonal with the values −c_i. A = diag(0, 1), B = diag(1, 0), c = (0, 1, 2): ranks 1, 2, 2 and 2·1 ≤ 5 | true as typed; equals 0.20(b) |
| `pencil_rank_sum_offset` | same | all c_i ≠ 0: A + c_iB = c_i(B + c_i⁻¹A), the first half with the roles exchanged; one c_i = 0: that member is A, and (N − 2)·rank A ≤ the other N − 1 ranks. Same example: 2·1 ≤ 5. c = (0, 0), A = id, B = 0 is allowed only for N ≤ 1 | true as typed; equals 0.20(b) |
| 0.20(a) | strict calculus, least subspace in arity one, N ≥ 1 | per step: rel(ES, X) + rel(Y_i ⊓ W_k, X) ≤ rel(Y_i, X) + rel(W_k, X); summed over k = 1, …, N − 1 with W_1 = Y_1: (N − 1)·rel(ES, X) + rel(W_N, X) ≤ Σ_(i=1..N) rel(Y_i, X). ℤ/4, c = (0, 2): 1 against 0 + 1/2, the hypothesis failing | sound |
| 1.1–1.7 | I, J, K small; nonempty where stated | see the next table | sound |
| 2.8–2.11 | runner, rules at k, Y torsion-free where stated | see the next table | sound |
| 3.12–3.13 | X torsion-free, k fork-ready | see the next table | sound |
| 4.14–4.15 | I finite nonempty; internally finite in 4.15(f) | see the next table | sound |
| 5.16–5.18 | marquee of plain plates; section page from 5.16(b) on | see the next table | sound |

### The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.20(a), route | the step c·Y_j = Y_j; the telescoping; zero module of points | c·1 ∈ hom(Y_j, Y_j), kernel ⊥ by injectivity on points, val₀(cY_j) = val₀(Y_j), equality by strictness; then c·Bx = c·y gives Bx = y; W = 0 gives 0 ≤ 0 | true | none |
| 0.20 Checks | equality at arity N; N = 2; ℤ/4; c = (0, 0) | (N − 1)·N = N·(N − 1); rank((c_1 − c_2)B) ≤ rank P_1 + rank P_2; 1 > 1/2; 1 > 0 | true | none |
| 1.1(b) | route; one index; two lines of K² | pot(full) ≤ r − #I·r + Σ D; 0·r + D = D; r ≤ 2 on both sides | true | none |
| 1.2(a)–(e) | each route step against the laws of D | D(A ⊔ X, W) = D(A, W) for X ≤ W; D(T(S), Z) ≤ D(P_i(S), W_s) from S ⊓ P_i⁻¹W_s ≤ S ⊓ T⁻¹Z; r + D(Y_i ⊓ W_s, X) ≤ D(Y_i, X) + D(W_s, X) with r = D(T(S), X) − n; (c): z(W) = W so z⁻¹(W) = W ⊔ ker z = W; (e): D(z(W′_i), W′_i) ≤ D(w(S), S) + D(z(X), X); plane example 2·2 = 1 + 1 + 2 | true | none |
| 1.3 | id + id = 0; quotient | scalar(2) = 0; a· onto X/U by lifting | true | none |
| 1.4(b) | J empty; I empty; p = q = 0, v = id | rank rows = Σ rank p_i + dim W, rank cols ≤ Σ rank q_j + rank v − dim W for J nonempty; J empty: cols = 0; 1 + 1 > 1 | true | none |
| 1.4(c)–(e) | 1.2(d) at z = 0, n = 0; K³; (e) recomposed | D(⊥, W_s) = 0; 6 ≤ 6 and 4 ≤ 6; R_k and C_k are rows and cols at u + t_k·p, v + t_k·q, so (d) applies at each k | true | none |
| 1.5(a)–(c) | A = id_K; no off-diagonal vanishing; kernel argument; K empty | 2 ≤ 2; 2 > 1; f(i, a) + (r_i − r_k)·f(i, τk) = 0 and Σ_i f(i, τk) = 0 give f = 0 on {a} ∪ τ(I) = J; 0 ≤ rank B | true | none |
| 1.6(b) | identity; f ≡ 1; n = 0 | (n − 2)Σf = Σ_(i<n)(i·f(i + 1) + (n − 1 − i)·f(i)) − f(0) − f(n); n² − n − 2 ≤ n² − n; −2u·f(0) ≤ 0 | true | none |
| 1.7(a), (d) | F = i², n = 2; sizes 2 and 3; J empty; I and J empty; non-pocket scale | 2 ≤ 4, 6 > 4; log 9 = 2 log 3; 0 = \|I\|·log 0; one map, 0 = 0·0; 2^((log H)²) = H^(log 2·log H) | true | none |
| 2.8, 2.9 | pack at x + 1 and 0; the samples; rows and columns against 1.5(b) | U + x·V = A_r + t·B_c + x·(A + t·B); x = i + 1 ≤ m, m + j + 1 ≤ m + n, 0; rows: J = [m + 1], a = m, r_i = i; columns: a = n, r_j = m + j, disjoint from the r_i | true | none |
| 2.10(a)–(c) | shapes; urn with u = l − 1, v = l·n; n = 3 | (2i, 2n − 1 − 2i) and (2i + 1, 2n − 2 − 2i) both at least twice (i, n − 1 − i); m + n + 1 = n at shape (i, n − 1 − i); the 1 × (n − 2) shape | true | none |
| 2.11 | margins expanded; numbers; budgets; k = 0 | 4(b − 2)(b − 3)(e + 20) − (2b − 2)(2b − 3)e = 70b² − 382b + 480 − 200bd + 360d for e = b + 20d; 4 562 880 − 3 900 600 = 662 280; (n − 1)(n − 2)(l − 1) − n(n − 3)l = 2l − n² + 3n − 2, 70 298 at n = 100, l = 40 000; steps(0) = 100 | true | none |
| 3.12 | 1.2(d) with S = X = U; margin; m = k + 1; m = 1 | noise ≤ m·2·D(z(U), U) = 0; (k + 1 − l)(m − 1) − (k − l)m = m − 1 − (k − l) = 4k + 3 − (k − l); 24 < 33; equal sides; 0 ≤ loss | true | none |
| 3.13 | fork identity; child bound; split at k = 1; modulo N | act(x) = act(x mod B) + act(B)∘act(⌊x/B⌋); child < 2me + m·2e; 100 = 3·32 + 4, 25 < 64; −7 = 3 + 5·(−2) | true | none |
| 4.14(b)–(e) | entry (i, j) of (c) and (d); run at depth 0; five points; swap sandwich | only s = tone(d, i), t = tone(d, j) contribute, high(d, i′) = a·high(d + 1, i), value A(low(d + 1, i), low(d + 1, j)) for a = b; in(s, reversed code of i) = i; A(∅, ∅) on the diagonal of side false; 8 > 4; column 2 zero against row 2 zero | true | none |
| 4.15 | rules for read = strain∘run; six coordinates | zero rule from x·M_end(false) = (x·1)·M_end(false); recovery = strain(Σ M_flip·run·M_flipᵀ); 24 entries, 3 + 16 matrices | true | none |
| 5.16(a)–(b) | F(i) = −dim move(i)(U) | W·(F(i + 1) − F(i)) ≤ dim U and F(i + 1) − F(i) ≥ dim V(1); rank digits ≥ W·dim V(1) = dim V(1)^[W] | true | none |
| 5.17 | cursor at 0, 1, below 0; n = 10 | 1, base, 1; 2^14 = 16384, 14·0.6931/10 = 0.9704 | true | none |
| 5.18 | parcel's passes; notch; ports; dial; walk at 1/3 | 1 + logSize(base^i) ≤ 1 + i ≤ k; 2^16 = 2^14·2²; 11 and 9; 42 ≤ 64, 42 > 32; base^W = 2^(logUnit·W) ≤ tower(k); 3·lag(1/3) = 0 | true | none |
| Conventions | entries, bit, unfold, towers, junk values | entry(1, 2) = id; unfold(F)(3, 4) = bit(F(1, 2), true, false); 2, 4, 16, 256; cursor(x) = 1 for x < log 2/n; den = 0 at n = 2, 3 | true | none |

### Supplier citations

DimensionModulesAndDefinableSubspaces, ExtractionOfGaussianFlags, RestrictionSpacesOfStations with its Parts II and III and InterpolationAtRetainedPlacesPartII and InterpolationAtRetainedPlacesPartIII were read at the heads of their open pull requests ("open head"); HyperfiniteLengthCategories with its Parts II and III, VerticalFluxReduction and RestrictionToSynchronizedIntervals have no pull request in the roadmap repository and were read in their accepted designs on the board ("board design"). All twelve stand above this roadmap in the merge order.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.20 | DimensionModulesAndDefinableSubspaces §1.1 | yes, open head | yes | (P0)–(P6); hom a submodule containing 1 |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.1 | yes, open head | yes | strict calculi and covers |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.3 | yes, open head | yes | compatible families and the module of points |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.4 | yes, open head | yes | representation by points; points injective on subspaces |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.1 | yes, open head | yes | the lattice of subspaces |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.4 | yes, open head | yes | least and greatest subspaces, images, kernels |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.1 | yes, open head | yes | (a) val modular and strictly increasing; (b) rules of relative rank |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.6 | yes, open head | yes | (b) rank–nullity, "needs only the least subspace"; no clause on pencils there |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | residue sums at a scale; [n] small for moderate n |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.13 | yes, board design | yes | telescoping over internal predicates, I small at G |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, board design | yes | (b) splitting and triangle inequality of D |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) quotients and induced maps; (b) the comparison D(U, V) ≤ D(P, Q), with the hypotheses 1.2(a) supplies |
| 1.1 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes | hyperfinite products and meets over G-small I |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | residue sums at a scale; [n] small for moderate n |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, board design | yes | (b) splitting and triangle inequality of D |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | objects, subobjects, dim |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | maps, images, kernels, copair, rank–nullity |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective maps keep dim; an injective f with dim Y ≤ dim X is bijective |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) quotients and induced maps; (b) the comparison D(U, V) ≤ D(P, Q), with the hypotheses 1.2(a) supplies |
| 1.2 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes | hyperfinite products and meets over G-small I |
| 1.2 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, board design | yes | (a) weights; (c)–(d) dim of products; (e) D(W, ⋀U) ≤ Σ D(W, U_i) |
| 1.3 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers; (b) entry(f)(j, i) = eval_j∘f∘single_i, target index first; entries of composites |
| 1.3 | VerticalFluxReduction 1.1 | yes, board design | yes | (a) Z_G; (b) scalar(X, a), legal in (X, a) |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective maps keep dim; an injective f with dim Y ≤ dim X is bijective |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) quotients and induced maps; (b) the comparison D(U, V) ≤ D(P, Q), with the hypotheses 1.2(a) supplies |
| 1.3 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes | hyperfinite products and meets over G-small I |
| 1.4 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers; (b) entry(f)(j, i) = eval_j∘f∘single_i, target index first; entries of composites |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | residue sums at a scale; [n] small for moderate n |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | objects, subobjects, dim |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | maps, images, kernels, copair, rank–nullity |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes | hyperfinite products and meets over G-small I |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, board design | yes | codiagonal, sums, (d) joins |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, board design | yes | (a) weights; (c)–(d) dim of products; (e) D(W, ⋀U) ≤ Σ D(W, U_i) |
| 1.5 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers; (b) entry(f)(j, i) = eval_j∘f∘single_i, target index first; entries of composites |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | maps, images, kernels, copair, rank–nullity |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) quotients and induced maps; (b) the comparison D(U, V) ≤ D(P, Q), with the hypotheses 1.2(a) supplies |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes | hyperfinite products and meets over G-small I |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, board design | yes | codiagonal, sums, (d) joins |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, board design | yes | (a) weights; (c)–(d) dim of products; (e) D(W, ⋀U) ≤ Σ D(W, U_i) |
| 1.6 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation |
| 1.6 | HyperfiniteLengthCategories 3.8 | yes, board design | yes | (b) testable types and probes |
| 1.6 | HyperfiniteLengthCategoriesPartII 2.7 | yes, board design | yes | (b) lifts of legal residue families; small types |
| 1.6 | HyperfiniteLengthCategoriesPartII 3.8 | yes, board design | yes | (e) extrema on nonempty testable types; (f) selection |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | residue sums at a scale; [n] small for moderate n |
| 1.7 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation |
| 1.7 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | internal maps, predicates, finiteness |
| 1.7 | HyperfiniteLengthCategories 3.7 | yes, board design | yes | hyper arithmetic by ★ |
| 1.7 | HyperfiniteLengthCategories 3.8 | yes, board design | yes | (b) testable types and probes |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a) the four relations |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | horizon, scales, moderate and tiny; testability by cardinality |
| 1.7 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | R_G, val, res |
| 1.7 | HyperfiniteLengthCategoriesPartII 2.7 | yes, board design | yes | (b) lifts of legal residue families; small types |
| 1.7 | HyperfiniteLengthCategoriesPartII 3.8 | yes, board design | yes | (e) extrema on nonempty testable types; (f) selection |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | residue sums at a scale; [n] small for moderate n |
| 1.7 | RestrictionToSynchronizedIntervals 4.12 | yes, board design | yes | (a) pocket scale: 1 ≺_v(G) log H |
| 2.8 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers; (b) entry(f)(j, i) = eval_j∘f∘single_i, target index first; entries of composites |
| 2.8 | HyperfiniteLengthCategories 2.4 | yes, board design | yes | internal types |
| 2.8 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation |
| 2.8 | HyperfiniteLengthCategoriesPartIII 5.18 | yes, board design | yes | (a) rank f = 0 iff f = 0 |
| 2.10 | HyperfiniteLengthCategoriesPartII 3.8 | yes, board design | yes | (e) extrema on nonempty testable types; (f) selection |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | residue sums at a scale; [n] small for moderate n |
| 2.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | horizon, scales, moderate and tiny; testability by cardinality |
| 2.11 | HyperfiniteLengthCategoriesPartII 2.7 | yes, board design | yes | (b) lifts of legal residue families; small types |
| 2.11 | HyperfiniteLengthCategoriesPartIII 5.18 | yes, board design | yes | (a) rank f = 0 iff f = 0 |
| 3.12 | HyperfiniteLengthCategoriesPartII 3.8 | yes, board design | yes | (e) extrema on nonempty testable types; (f) selection |
| 3.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | residue sums at a scale; [n] small for moderate n |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | objects, subobjects, dim |
| 3.13 | VerticalFluxReduction 1.1 | yes, board design | yes | (a) Z_G; (b) scalar(X, a), legal in (X, a) |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective maps keep dim; an injective f with dim Y ≤ dim X is bijective |
| 4.14 | RestrictionSpacesOfStations §1.3 | yes, open head | yes | u-guarded: row sums of weights ≤ e^u |
| 4.15 | RestrictionSpacesOfStations §1.3 | yes, open head | yes | u-guarded: row sums of weights ≤ e^u |
| 4.15 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (b) station field internally totally complex; (c) settings, n, lanes of any size; (d) station parameters |
| 4.15 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | coordinates, coords = L × arch(k) |
| 4.15 | RestrictionSpacesOfStationsPartIII §2.7 | yes, open head | yes | (a) integer grid, gloss, scoped; grid motors and actions |
| 4.15 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation |
| 4.15 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (a) quotients and induced maps; (b) the comparison D(U, V) ≤ D(P, Q), with the hypotheses 1.2(a) supplies |
| 5.16 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers; (b) entry(f)(j, i) = eval_j∘f∘single_i, target index first; entries of composites |
| 5.16 | InterpolationAtRetainedPlacesPartII §1.9 | yes, open head | yes | logUnit, base, slide; Canopy with "W is moderate at G" |
| 5.16 | InterpolationAtRetainedPlacesPartIII §1.1 | yes, open head | yes | integer tables; table(m·1) = m·1 |
| 5.16 | RestrictionSpacesOfStations §3.13 | yes, open head | yes | whole objects, zone images |
| 5.16 | RestrictionSpacesOfStations §5.19 | yes, open head | yes | (a) ht(f(U)) ≤ ht(U), ht(ΠU) = Σ ht(U_i) |
| 5.16 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head | yes | motors, chassis, sheets, V(x), unit |
| 5.16 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | printings and plates, vx(x, y, A) |
| 5.16 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage with clauses (2), (6), (9) |
| 5.16 | RestrictionSpacesOfStationsPartIII §2.7 | yes, open head | yes | (a) integer grid, gloss, scoped; grid motors and actions |
| 5.16 | VerticalFluxReduction 2.3 | yes, board design | yes | spellings of maps by descending arrows |
| 5.16 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | maps, images, kernels, copair, rank–nullity |
| 5.16 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective maps keep dim; an injective f with dim Y ≤ dim X is bijective |
| 5.16 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, board design | yes | codiagonal, sums, (d) joins |
| 5.16 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, board design | yes | (a) weights; (c)–(d) dim of products; (e) D(W, ⋀U) ≤ Σ D(W, U_i) |
| 5.17 | InterpolationAtRetainedPlacesPartII §1.9 | yes, open head | yes | logUnit, base, slide; Canopy with "W is moderate at G" |
| 5.17 | InterpolationAtRetainedPlacesPartIII §1.1 | yes, open head | yes | integer tables; table(m·1) = m·1 |
| 5.17 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (b) station field internally totally complex; (c) settings, n, lanes of any size; (d) station parameters |
| 5.17 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, loft, d |
| 5.17 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | mat, natMat, logSize(m) = log m/n, Pass |
| 5.17 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | printings and plates, vx(x, y, A) |
| 5.17 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage with clauses (2), (6), (9) |
| 5.18 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers; (b) entry(f)(j, i) = eval_j∘f∘single_i, target index first; entries of composites |
| 5.18 | InterpolationAtRetainedPlacesPartII §1.9 | yes, open head | yes | logUnit, base, slide; Canopy with "W is moderate at G" |
| 5.18 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, loft, d |
| 5.18 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | mat, natMat, logSize(m) = log m/n, Pass |
| 5.18 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | printings and plates, vx(x, y, A) |
| 5.18 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage with clauses (2), (6), (9) |
| 5.18 | RestrictionSpacesOfStationsPartIII §1.3 | yes, open head | yes | section maps under the section page |
| 5.18 | RestrictionSpacesOfStationsPartIII §2.7 | yes, open head | yes | (a) integer grid, gloss, scoped; grid motors and actions |
| 5.18 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict(U, x), the hull of U in V(x) |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes | hyperfinite products and meets over G-small I |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, board design | yes | codiagonal, sums, (d) joins |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, board design | yes | (a) weights; (c)–(d) dim of products; (e) D(W, ⋀U) ≤ Σ D(W, U_i) |

## Not verifiable

- That the collection's Lean development builds: its files were read as text and nothing was built. The filed status is carried as filed.
- The section-level resolution of the citations of the five suppliers that exist only as designs on the board (HyperfiniteLengthCategories and its Parts II and III, VerticalFluxReduction, RestrictionToSynchronizedIntervals). The README writes them as the roadmap's name before every id with no section sign, as the sibling RestrictionSpacesOfStations does in its open pull request. The direction check does read these edges: on a trial copy of the merge order with this roadmap placed above them, it reports each of the five as an upward edge at the lines of needs. The section check does not resolve them: on a trial copy of the README with the sign added it reports 68 lines "no roadmap has that name", since those roadmaps have no text in the roadmap repository yet. So the ids of those five were checked by hand, in the table above, against designs whose numbering may still change when they are packaged.
- The uses that Parts IV to VIII make of this part ("Downstream consumers"): those parts are filed texts on the board with no README yet.

## Source issues

- none

## For the human reviewers

- **Licence.** The filed text reports the repository openai/math under Apache 2.0 with the copyright line of the licence's appendix unfilled, and Lean files with no copyright line; the README restates that library's definitions and statements in its own words.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0a86d15158c700b4ed529b0a5a618d7db9400597", "job": "RT-RestrictionToSynchronizedIntervalsPartIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
