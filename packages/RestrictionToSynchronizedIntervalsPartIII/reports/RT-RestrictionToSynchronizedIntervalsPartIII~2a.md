<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47420#issuecomment-8112771176 -->
Red team round 2 pass a (claude) of 0a86d15

Verdict: accepted

**Source independence:** 17 passages compared with 3 sources, none shared beyond two short phrases that the mathematics fixes; largest share OAI26lib, 19 of 27 locators (OAI26TSF 6, OAI26BSD 2); contents compared with OAI26lib (a folder of files, no table of contents) and with OAI26TSF §17: independent

**Research link:** Layers 1–5 restate, from the formal library OAI26lib, the matrix-invariance and synchronization step that OAI26TSF §17 (OpenAI 2026, Theorems 17.15 and 17.17(i)) uses toward finiteness of Tate–Shafarevich groups and that the collection's formal proofs on elliptic L-functions use; rests on the README's Summary and on OAI26TSF §17 as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for OAI26lib (openai/math, unrefereed; the four headlines are its rank_affine, vanish, Loaded.store_all, length and full, opened). Field: mathematics (linear algebra over nonstandard length categories, for arithmetic). 0.20, 1.5(c), 4.14(e), 4.15(f) are the design's generalisations.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding. Two small corrections, none blocking. Every finding and correction of round 1 is repaired at this head and no repair introduced an error. The full pass was run again: each statement was instantiated and recomputed, each supplier section on a line of needs was reopened where it stands today, all 335 declaration names of the 26 library files were searched in the files, the formal statements behind the headlines were set beside the README's, and the filed text was compared section by section.

## Repairs of round 1, finding by finding

| earlier remark | repaired passage at this head | state |
| --- | --- | --- |
| pass a F01 and pass b C01 (the module of points is not K, nor ℤ/4) | route of 0.20(b), line 99: "its module of points (DimensionModulesAndDefinableSubspaces §2.3) is a K-vector space, on which each c_i − c_j, a nonzero element of K, acts invertibly and so injectively"; Check "Injectivity is needed", line 107: "is not injective on the module of points W: the matrix 4·1 maps ⊤₁ = ℤ/4 into ⊥₁ = 0, so 4W = 0 … W ≠ 0, since the three subspaces 0, 2·ℤ/4 and ℤ/4 of arity one have distinct points … and were 2 injective on W, 2·(2w) = 0 would give 2w = 0 and then w = 0" | repaired. Recomputed: §2.4(b) with §3.4(a) of that roadmap give 4·points(⊤₁) ⊆ points(⊥₁) = 0 and points(⊤₁) = W; §2.4(c) gives three distinct submodules of W, so W ≠ 0; the values 1 against 0 + 1/2 stand. The docstring of the Lean file now reads "on the module of points" |
| pass a C01 (the module of points is defined in §2.3) | statement of 0.20, line 87: "its module of points (DimensionModulesAndDefinableSubspaces §2.3), which represents M through the points of its subspaces (DimensionModulesAndDefinableSubspaces §2.4)"; §2.3 is on the line of needs, in the Dependencies of Layer 0, in Scope and ownership and in the supplier contract | repaired |
| pass a C02 (the split of 3.13 at k = 0) | Check of 3.13, line 468: "For k = 1, m = samples(1) = 8, j = 0 < k and e = tower(0) = 2: B = 2m·e = 32, and x = 100 < 4m·tower(1) = 128 splits as 100 mod 32 = 4 and ⌊100/32⌋ = 3; the children 4 + 3i (i < 8) are 4, 7, 10, …, 25, all below 4me = 64" | repaired. Recomputed: 4·8·4 = 128, 100 = 3·32 + 4, 4 + 3·7 = 25 < 64 |
| pass a C03 and pass b C03 (uses missing from lines of needs) | 5.18 now lists 2.11, ExtractionOfGaussianFlags §1.1 and HyperfiniteLengthCategoriesPartIII 4.15, 4.16 and 4.17 (line 628); 5.16 lists ExtractionOfGaussianFlags §1.1 (line 574); 4.14 lists 2.8 (line 505); 5.17 lists InterpolationAtRetainedPlacesPartII §1.9 (line 601); 2.8 lists 1.3 (line 340); the Dependencies paragraphs agree | repaired. Two further omissions of the same kind remain (C01 below) |
| pass a N01 (two statable non-headlines named in one place only) | Conventions, "Formal statements", line 77: "The layout identities 4.14(e) over a semiring are statable with Mathlib's `PEquiv.toMatrix`, and the urn inequality 1.6(b) over an ordered field, but both are elementary steps" | repaired |
| pass b C02 (a station with five coordinates) | Check of 4.15, line 538: "For \|coords\| = 6 (three lanes over a station field of degree 2; \|coords\| = \|L\|·#arch(k) is always even, the station field being totally complex, RestrictionSpacesOfStations §1.7(b))"; Examples of Layer 4: "six coordinates" | repaired. Recomputed: ⌊log₂ 6⌋ = 2, 8·3 = 24 entries; the 8 entries at e = depth are M_end(false) (its own transpose), M_end(true) and its transpose, so 3 matrices |
| pass b C04 (the section of Part IV lost) | item 4 of "What the manuscripts state", line 659: "are compared in section 17 of RestrictionToSynchronizedIntervalsPartIV, in the family's numbering" | repaired; it is the filed wording of section 19(4) of board issue 42329 |
| pass b C05 (the canopy clause that 1.7(a) needs) | route of 5.16, line 569: "1 ≺_v(d) W, and W is moderate at G, so that 1.7(a) applies at n = W and [W] is G-small" | repaired; InterpolationAtRetainedPlacesPartII §1.9 has "W is moderate at G" as a clause of the canopy |
| pass b N01 (lag(0) = 3·lag(1/3)) | fifth Check of 5.18, line 637: "the walk 0, 1/3, 2/3, 1 by steps of 1/3 reaches the width 1 at i = 3, so lag(1) = lag(0) + 3·lag(1/3), and lag(0) = lag(1) = 0 by (a) forces lag(1/3) = 0 exactly" | repaired |
| pass b N02 (Mathlib names of 1.6 in the Dependencies) | Dependencies of Layer 1, line 324: "and Mathlib `Finset.sum_range_succ` and `Finset.sum_range_succ'`" | repaired |
| pass b, question on the marquee clause for every A ∈ mat | unchanged, as filed | settled by the source: the library's structure has the clause for every matrix (OAI26lib, ER/Dense/Marquee.lean line 30, the field `table (A)`), so 5.16 states the structure as it is |

No repair changed a statement. The repaired sentences were each recomputed (table of the pass, below) and none is false.

## C01 — Two lines of needs still omit a section that the statement or its Checks use.

A reader who builds a section from its line of needs misses these. The theorem of 2.11 is stated with runners, the rules of reading and hyperletters ("the runner obeys the rules at k … read(k, A) = 0 for every hyperletter A", line 397), all defined in 2.8, and its line of needs (line 404) lists 1.3, 1.6 and 2.10 but not 2.8, which arrives only through 2.10. The Checks "Two lines" of 1.1 (line 145) and "Three members in the plane" of 1.2 (line 176) are computed in "the model of HyperfiniteLengthCategoriesPartIII §2.22(c)", and neither line of needs (lines 140 and 172) lists that section; that roadmap marks the same use on its own lines as "2.22 (for the Checks only)". Add 2.8 to the needs of 2.11 and to the Dependencies of Layer 2, and "HyperfiniteLengthCategoriesPartIII 2.22 (for the Checks only)" to the needs of 1.1 and 1.2. No cycle arises: 2.8 precedes 2.11, and the supplier is already one.

## C02 — The Checks computed "in K² with the dimension" are computed in a model in which the statements they test cannot be stated.

HyperfiniteLengthCategoriesPartIII §2.22(a) says that an algebraic length category "has no laws and no legality … and no index types", and §2.22(c), the finite-dimensional vector spaces, is such a category and not a length category at a scale. The statements 1.1(b), 1.2(b) and 1.4(c) quantify over a G-small internal type I, its internal predicates and a residue sum, so "I = {1, 2, 3}" in that model (Checks of 1.1, 1.2 and 1.4, lines 145, 176 and 232) is the same computation for a finite index set, not an instance of the statement. The numbers are right (recomputed below). A phrase such as "the finite analogue, in the vector spaces of HyperfiniteLengthCategoriesPartIII §2.22(c)" would say what is computed; the Checks on maps alone (the pair formula of 1.4, the strain of 4.15) need no change, since §3.23 there gives the calculus of maps in every algebraic length category.

## Verified sound

Counts: 2 Lean declarations read against their elaborated types; 19 sections read in full, every clause, route and Check, with the Conventions, the comparison with the manuscripts, the consumers, the scope and the supplier contracts; 110 supplier citations on 19 lines of needs opened (table below); 335 declaration names of 26 library files searched in the files at commit 25d68c0, all present, RC/NSA/Range.lean included (round 1 could not read it: its three theorems are 1.7(c) word for word in content); 7 manuscript locators reopened (OAI26TSF §17 p. 455, Lemma 17.11 p. 463, Theorem 17.15 p. 467, its proof pp. 468–469, Definition 17.16 and Theorem 17.17 p. 472; OAI26BSD Definition 3.62 p. 85), all correct; 51 Checks and 5 witnesses of the Conventions recomputed; 11 Mathlib and 2 Tau Ceti names opened at the pins.

Lean file. `pencil_rank_sum_direction` and `pencil_rank_sum_offset` have no section context; each carries `[Field K]`, `[FiniteDimensional K V]`, an arbitrary `V'`, `A B : V →ₗ[K] V'`, `c : Fin N → K` and `Function.Injective c` in its own signature, with the conclusion in ℕ. That is 0.20(b). Finite dimension of V is needed (B of rank 1, A of infinite rank, N = 2: `finrank` gives 1 ≤ 0 + 0) and present. Neither is padding: the offset half follows from the direction half only by a case distinction on a vanishing c_i and a reparametrisation by the inverses. Tau Ceti's `Matrix.rank_add_smul_le_of_infinite` and `LinearMap.finrank_range_add_smul_le_of_infinite` (TauCeti/LinearAlgebra/Matrix/Rank/Pencil.lean), opened, bound one member from infinitely many parameters and do not give a sum over N members. No `set_option`, no `lemma`, no sorry'd data; the import is one Mathlib module.

Headline theorems (step 8): the pencil inequality (1.4(c); 0.20(a) for strict calculi; 0.20(b) for vector spaces), the vanishing of readings (2.11), stability under every grid matrix (4.15(e)–(f)), the exact length and the dial theorem (5.18(b) and (d)). 0.20(b) is the one statable at the pins and is stated; the module docstring names the other four with the carriers they lack, and the pinned libraries have no length category at a scale, strict calculus or internal type.

Formal development against the README. Opened and set beside the statements: `insert`, `prefixBound`, `direction`, `leading`, `diff_affine`, `eval`, `roughNoise` (1.1–1.2); `split_capacity`, `rank_affine` (1.4); `recover_two` (1.5); `Legal.nat_step`, `telescope_nat`, the three slope theorems, the three interval theorems, `Legal.maxNat`, `Legal.liftNat`, `Legal.approxNat`, `log_card_fun`, `log_card_IPred`, `Scale.pocket_fun`, `Pocket` (1.7); `bit`, `unfoldBit`, `packBit`, `Runner`, `Rules`, `score_double` (2.8); `den`, `base`, `width`, `shots`, `Coins`, `Good`, `budget`, `steps`, `Ready`, `merit`, `next`, `vanish` (2.11); `pick`, `samples`, `Ready` (3.12); `Turnstile`, `scalar_rigid`, `tower`, `split_bound` (3.13); `depth`, `paddles`, `paddle`, `card_paddles`, `Paddle`, `strain`, `Stores`, `stores_iff`, `Loaded`, `Loaded.store_all` (4.15); `Marquee` (5.16); `cursor`, `cursor_error`, `heel`, `pass_cursor`, `logSize_small`, `linkUp`, `bij_linkUp` (5.17); `Full`, `Tip`, `lag`, `tinyNotch`, `notch_pass`, `notch_decomp`, `ports`, `ports_bounds`, `Cue`, `Dial`, `full` (5.18). Hypotheses, quantifiers and constants agree with the README in each: 100(k + 1), twice it, its square; (n − 2)(n − 3)(b + 20d); 4k + 4; 2^(2^j); ⌈loft²⌉ + 2 with loft² + 2 ≤ ports ≤ loft² + 3; logUnit·W ≤ 2^k.

Ownership. No roadmap on main, open pull request or package on the board that I searched states a rank-sum inequality for pencils; 0.20 stands in this roadmap because its owner is an open pull request, says where it belongs, and its record names this roadmap with no unit file. Pocket scales are cited from RestrictionToSynchronizedIntervals §4.12(a) and not restated. No supplier gap and no "must provide". The pull request changes only the package folder and its reports. Marquees, improvement walks, the urn inequality and fork-readiness occur in no roadmap on main, no open roadmap pull request and no other package on the board (searched by those words).

Policy. No pull-request number, process word, machine path or line number of a source in the README or the Lean file; every section has a locator and a line of needs.

Filed text (step 10), board issue 42329, section by section: the opening paragraphs (Scope, Statuses, Owned elsewhere, Conventions) reworded into the Summary and the Conventions; §§1–18 carried as 1.1–5.18 with every hypothesis and constant; the addition of §2 carried as 0.20(a), with N ≥ 1 and the remark on the least subspace; §19 carried as "What the manuscripts state", items 1–5; statuses T1 and "proved in the collection's Lean development" as filed; "Part I §12(a)" follows that text to RestrictionToSynchronizedIntervals §4.12(a), "VFR-I §10" to VerticalFluxReduction §0.15 and "HLC-III, preamble" to the comparison in HyperfiniteLengthCategoriesPartIII §2.7, where those texts stand; the end goal of "Why it matters" is the Summary's. Beyond the filed text, each true: 0.20(b), 1.5(c), 4.14(e), 4.15(f), the Checks.

Filed text: 19 sections compared; departures: none

### The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.20(a) | telescoping redone; N = 1; field calculus at arity N, B = 1, A = −diag(c_i); ℤ/4, c = (0, 2) | rel(ES, X) + rel(W_(k+1), X) ≤ rel(Y_(k+1), X) + rel(W_k, X), summed over k = 1, …, N − 1 with W_1 = Y_1: (N − 1)·rel(ES, X) + rel(W_N, X) ≤ Σ_i rel(Y_i, X); N = 1: 0 ≤ rel; (N − 1)·N = N·(N − 1); 1 against 0 + 1/2 | true; injectivity needed | none |
| 0.20(b), both Lean halves | N = 0, 1, 2; c = (0, 0); V infinite-dimensional; offset from direction | 0 ≤ 0; 0 ≤ rank; rank((c_1 − c_2)B) ≤ rank P_1 + rank P_2; A = 0, B = id: 1 > 0; 1 > 0 + 0 in `finrank`; c_k = 0: (N − 2)·rank A ≤ Σ_(i≠k) and rank A = rank P_k | true as typed | none |
| 1.1(b) | route redone; I a point; two lines, r = 2 | pot(full) ≤ r − #I·r + Σ D(Y_i, X); 0·r + D = D; r ≤ 2 on both sides | true | none |
| 1.2(a)–(e) | route redone; I empty in (a) and (b); plane example; swap | r + D(Y_i ⊓ W_s, X) ≤ D(Y_i, X) + D(W_s, X) with r = D(T(S), X) − n; I empty: (a) would read n − D(T(S), X) + D(⊤, X) ≤ 0, false for large n, (b) reads −D ≤ 0; ranks 1, 1, 2 and 2·2 = 4; z⁻¹(K·e_1) = K·e_2 | true; nonemptiness needed in (a) and stated | none |
| 1.3 | id + id = 0; quotient | scalar(2) = 0; a· onto X/U by lifting, then bijective | true | none |
| 1.4(a)–(e) | J empty in (b); p = q = 0, v = id; t = (0, 1, 2) on K³; (e) recomposed | cols = 0 and rows ≤ Σ rank p_i + dim W; 1 + 1 > 1; 6 ≤ 6 and 4 ≤ 6; (#K − 1)(rank R_A + rank C_B) ≤ Σ_k (rank rows_k + rank cols_k) ≤ #K(#I + #J + 1)z | true | none |
| 1.5(a)–(c) | kernel argument of (b); A = id; no off-diagonal vanishing; K empty, a point, Bool | f(i, a) + (r_i − r_k)·f(i, τk) = 0, Σ_i f(i, τk) = 0, so f = 0; 2 ≤ 2; 2 > 1; 0 ≤ rank B; entry_(a,b)(Q∘B∘P) = post_a∘B∘pre_b | true | none |
| 1.6(b)–(c) | identity; f ≡ 1; n = 0, 1, 2 | u(n − 2)Σf = uΣ_(i<n)(i·f(i + 1) + (n − 1 − i)·f(i)) − u(f(0) + f(n)); (n − 2)(n + 1) = n(n − 1) − 2; −2u·f(0) ≤ 0; n = 2: 0 ≤ vΣg from u·f(0) ≤ v·g(0) and u·f(2) ≤ v·g(1) | true | none |
| 1.7(a)–(d) | F = i², n = 2; cardinalities 2 and 3; J or I empty; log H moderate | 2 ≤ 4, 6 > 4; 9 = 3², log 9 = 2 log 3; 0 = \|I\|·log 0; log 1 = 0; 2^m ≥ H^(log 2·log H) | true; pocket scale needed | none |
| 2.8–2.10 | pack at z = 0, 1, x + 1; shapes of 2n; l = 1; n = 3; samples of 2.9 | A + tB; U; U + x·V; (2i, 2n − 1 − 2i) and (2i + 1, 2n − 2 − 2i) both ≥ (2i, 2n − 2 − 2i); 0 ≤ (m + n + 1)z; one 1 × 1 block; i + 1 ≤ m, m + j + 1 ≤ m + n, 0 | true | none |
| 2.11 | margins expanded; b = 100, d = 0; n = 100, l = 40 000; l = 1; k = 0 | (4b² − 20b + 24)(c + 20) − (4b² − 10b + 6)c with c = b + 20d gives 70b² − 382b + 480 − 200bd + 360d; 4 562 880 − 3 900 600 = 662 280; (n² − 3n + 2)(l − 1) − (n² − 3n)l = 2l − n² + 3n − 2 = 70 298; −n(n − 3); steps(0) = 100 | true | none |
| 3.12 | k = 2, l = 0; m = k + 1; m = 1 | (k + 1 − l)(m − 1) − (k − l)m = m − 1 − (k − l); 24 < 33; equal; 0 ≤ loss | true | none |
| 3.13 | k = 1, x = 100 and x = 127; act(5) = 0; k = 0 | 100 = 3·32 + 4, children ≤ 25; 127 = 3·32 + 31, largest child 52 < 64; −7 = 3 + 5·(−2); no level below 0 | true | none |
| 4.14 | five points; entry (i, j) of (c) and (d); swap sandwich | k = 2, 8 > 4; A(s·low(d, i), t·low(d, j)) = A(low(d + 1, i), low(d + 1, j)) when a = b and the higher bits agree; in(side i, reversed code i) = i; rows (A₂₁, 0), (A₁₁, 0) against (A₁₂, A₁₁), (0, 0) | true | none |
| 4.15 | 6, 8 and 2 coordinates; M = 1; rules of the runner | 24, 32 and 16 entries; strain(1) = 0; run(0, A) = x·M_end(false) with x any hyperinteger, which is where the scalars of loading enter | true | none |
| 5.16 | F(i) = −dim move(i)(U); extremes | F(W) − F(0) = dim U; F(i + 1) − F(i) = dim(move(i)(U) ⊓ ker move(1)) ≥ dim V(1); spread ⊥ = ⊥ | true | none |
| 5.17 | x = 0, 1, x < 0; n = 10; (9) at (0, x, x, a²) | 1, base, 1; ⌊14.43⌋ = 14, 2^14 = 16384, 0.9704; logSize(a²) ≈ 0 | true | none |
| 5.18 | ports is a width; notches; loft = 3, 2.5; 42; x = 1/3; k ≤ x ≤ k + 1; U = ⊥ | with roomy set the section scale is the larger one, at which loft is moderate; 2^16 = 2^14·2^2; 11 and 9; 42 ≤ 64, 42 > 32; 3·lag(1/3) = 0; 0 ≤ lag(x) ≤ 0; 0 | true | none |
| Conventions | entries; bit; unfold; towers; junk values | entry_(1,2) = id; A((true, false), ·) = 1, A((false, true), ·) = 0; ⌊3/2⌋ = 1, ⌊4/2⌋ = 2, parities true and false; 2, 4, 16, 256; cursor(x) = 1 below (log 2)/n | true | none |

### Supplier citations

DimensionModulesAndDefinableSubspaces, ExtractionOfGaussianFlags, RestrictionSpacesOfStations with its Parts II and III and InterpolationAtRetainedPlaces Parts II and III were read at the heads of the open pull requests that add them (the heads named in the output of the section check below, the same as in round 1); the five written without a section sign have no content pull request and were read in their accepted designs on the board. All twelve stand earlier in the merge order.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.20 | DimensionModulesAndDefinableSubspaces §1.1 | yes, open head | yes | (P1) and (P6); hom(A, B) a submodule |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.1 | yes, open head | yes | strict calculi |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.3 | yes, open head | yes | module of points W = F/N and points(A) |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.4 | yes, open head | yes | (b) hom by points, (c) points injective, (e) points of tA + B |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.1 | yes, open head | yes | (a) join is the sum; modular lattice |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.4 | yes, open head | yes | (a) points of the least and greatest subspace, (b) images and kernels, (c) tA ≤ B iff t ∈ hom(A, B) |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.1 | yes, open head | yes | (a) val modular and strictly increasing; (b) the rules of relative rank, passed on from ContinuousRankLatticesAndFiltrationsPartIII §2.1 (not reopened this round) |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.6 | yes, open head | yes | (b) rank–nullity, with the least subspace only |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) [n] small for moderate n; (b) residue sums, sum of a constant |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | s + i, full, empty; (d) the exact form for F = G |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (b) splitting, triangle and join laws of D |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (a) subobjects as objects, quotients, induced maps; (b) the comparison of leakage |
| 1.1 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | (b) products, (c) blocks and single, (e) meets with membership by elements |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) [n] small for moderate n; (b) residue sums, sum of a constant |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (b) splitting, triangle and join laws of D |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (c) U ≤ V with dim V ≤ dim U gives U = V; modular identity |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (c) rank–nullity on every subobject |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | (a) injective maps keep dim, injective endomorphisms are bijective; (c) the endomorphism ring |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (a) subobjects as objects, quotients, induced maps; (b) the comparison of leakage |
| 1.2 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | (b) products, (c) blocks and single, (e) meets with membership by elements |
| 1.2 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, accepted design on the board | yes | (a) weights, (c)–(d) dimension of products, (e) D(W, ⋀U) ≤ Σ D(W, U_i) |
| 1.3 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers; (b) matrices of maps, entries with the target index first |
| 1.3 | VerticalFluxReduction 1.1 | yes, accepted design on the board | yes | (b) scalar(X, a), constancy, ring homomorphism natural in X |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | (a) injective maps keep dim, injective endomorphisms are bijective; (c) the endomorphism ring |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (a) subobjects as objects, quotients, induced maps; (b) the comparison of leakage |
| 1.3 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | (b) products, (c) blocks and single, (e) meets with membership by elements |
| 1.4 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers; (b) matrices of maps, entries with the target index first |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) [n] small for moderate n; (b) residue sums, sum of a constant |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (c) U ≤ V with dim V ≤ dim U gives U = V; modular identity |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (c) rank–nullity on every subobject |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | (b) products, (c) blocks and single, (e) meets with membership by elements |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | (c) copi; (d) joins, copi f(ΠU) = ⋁ f_i(U_i) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, accepted design on the board | yes | (a) weights, (c)–(d) dimension of products, (e) D(W, ⋀U) ≤ Σ D(W, U_i) |
| 1.5 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers; (b) matrices of maps, entries with the target index first |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (c) rank–nullity on every subobject |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (a) subobjects as objects, quotients, induced maps; (b) the comparison of leakage |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | (b) products, (c) blocks and single, (e) meets with membership by elements |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | (c) copi; (d) joins, copi f(ΠU) = ⋁ f_i(U_i) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, accepted design on the board | yes | (a) weights, (c)–(d) dimension of products, (e) D(W, ⋀U) ≤ Σ D(W, U_i) |
| 1.6 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer and the quotation |
| 1.6 | HyperfiniteLengthCategories 3.8 | yes, accepted design on the board | yes | (b) testable types and probes of one level |
| 1.6 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted design on the board | yes | (b) lifts; (d) small types |
| 1.6 | HyperfiniteLengthCategoriesPartII 3.8 | yes, accepted design on the board | yes | (e) extrema on nonempty testable types; (f) legal selection of maximisers |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) [n] small for moderate n; (b) residue sums, sum of a constant |
| 1.7 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer and the quotation |
| 1.7 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | internal maps, predicates, finiteness (heading read) |
| 1.7 | HyperfiniteLengthCategories 3.7 | yes, accepted design on the board | yes | hyper arithmetic (heading read) |
| 1.7 | HyperfiniteLengthCategories 3.8 | yes, accepted design on the board | yes | (b) testable types and probes of one level |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | laws of orders of magnitude (heading read) |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | (d) moderate and tiny; (e) testable iff the cardinality is at most a standard power of H |
| 1.7 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | residue field and residue map (heading read) |
| 1.7 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted design on the board | yes | (b) lifts; (d) small types |
| 1.7 | HyperfiniteLengthCategoriesPartII 3.8 | yes, accepted design on the board | yes | (e) extrema on nonempty testable types; (f) legal selection of maximisers |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) [n] small for moderate n; (b) residue sums, sum of a constant |
| 1.7 | RestrictionToSynchronizedIntervals 4.12 | yes, accepted design on the board | yes | (a) pocket scales, 1 ≺_v(G) log H |
| 2.8 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers; (b) matrices of maps, entries with the target index first |
| 2.8 | HyperfiniteLengthCategories 2.4 | yes, accepted design on the board | yes | germs and internal types (opening clauses read) |
| 2.8 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer and the quotation |
| 2.8 | HyperfiniteLengthCategoriesPartIII 5.18 | yes, accepted design on the board | yes | (a) rank 0 iff the map is 0 |
| 2.10 | HyperfiniteLengthCategoriesPartII 3.8 | yes, accepted design on the board | yes | (e) extrema on nonempty testable types; (f) legal selection of maximisers |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) [n] small for moderate n; (b) residue sums, sum of a constant |
| 2.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | (d) moderate and tiny; (e) testable iff the cardinality is at most a standard power of H |
| 2.11 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted design on the board | yes | (b) lifts; (d) small types |
| 2.11 | HyperfiniteLengthCategoriesPartIII 5.18 | yes, accepted design on the board | yes | (a) rank 0 iff the map is 0 |
| 3.12 | HyperfiniteLengthCategoriesPartII 3.8 | yes, accepted design on the board | yes | (e) extrema on nonempty testable types; (f) legal selection of maximisers |
| 3.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) [n] small for moderate n; (b) residue sums, sum of a constant |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (c) U ≤ V with dim V ≤ dim U gives U = V; modular identity |
| 3.13 | VerticalFluxReduction 1.1 | yes, accepted design on the board | yes | (b) scalar(X, a), constancy, ring homomorphism natural in X |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer and the quotation |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | (a) injective maps keep dim, injective endomorphisms are bijective; (c) the endomorphism ring |
| 4.14 | RestrictionSpacesOfStations §1.3 | yes, open head | yes | u-guarded matrices: row sums of weights at most e^u |
| 4.15 | RestrictionSpacesOfStations §1.3 | yes, open head | yes | u-guarded matrices: row sums of weights at most e^u |
| 4.15 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (b) station field internally totally complex; (c) settings, G ≤ sharp, T⁴ ≺ n; (d) station parameters |
| 4.15 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | (a) coords = L × arch(k) |
| 4.15 | RestrictionSpacesOfStationsPartIII §2.7 | yes, open head | yes | (a) integer grid, gloss, scoped; (b) strut; (c) grid actions |
| 4.15 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer and the quotation |
| 4.15 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (a) subobjects as objects, quotients, induced maps; (b) the comparison of leakage |
| 5.16 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers; (b) matrices of maps, entries with the target index first |
| 5.16 | InterpolationAtRetainedPlacesPartII §1.9 | yes, open head | yes | logUnit, base, slide; Canopy, with W moderate at G |
| 5.16 | InterpolationAtRetainedPlacesPartIII §1.1 | yes, open head | yes | (b) table(natMat d) = d·1; (c) strut(table A) = track(A) for OK A |
| 5.16 | RestrictionSpacesOfStations §3.13 | yes, open head | yes | (a) whole objects; (b) byMap |
| 5.16 | RestrictionSpacesOfStations §5.19 | yes, open head | yes | (a) ht(f(U)) ≤ ht(U), ht(ΠU) = Σ ht(U_i) |
| 5.16 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head | yes | track, sheets, V(x), unit |
| 5.16 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | printings and plates, with vx |
| 5.16 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | clauses (2), (6) and (9) |
| 5.16 | RestrictionSpacesOfStationsPartIII §2.7 | yes, open head | yes | (a) integer grid, gloss, scoped; (b) strut; (c) grid actions |
| 5.16 | VerticalFluxReduction 2.3 | yes, accepted design on the board | yes | spellings, of copi among others |
| 5.16 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (c) rank–nullity on every subobject |
| 5.16 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | (a) injective maps keep dim, injective endomorphisms are bijective; (c) the endomorphism ring |
| 5.16 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | (c) copi; (d) joins, copi f(ΠU) = ⋁ f_i(U_i) |
| 5.16 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, accepted design on the board | yes | (a) weights, (c)–(d) dimension of products, (e) D(W, ⋀U) ≤ Σ D(W, U_i) |
| 5.17 | InterpolationAtRetainedPlacesPartII §1.9 | yes, open head | yes | logUnit, base, slide; Canopy, with W moderate at G |
| 5.17 | InterpolationAtRetainedPlacesPartIII §1.1 | yes, open head | yes | (b) table(natMat d) = d·1; (c) strut(table A) = track(A) for OK A |
| 5.17 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (b) station field internally totally complex; (c) settings, G ≤ sharp, T⁴ ≺ n; (d) station parameters |
| 5.17 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths (moderate at d), loft, d = bigger when roomy |
| 5.17 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | natMat, logSize, Pass; (c) ht(natMat m) ≤ logSize(m) |
| 5.17 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | printings and plates, with vx |
| 5.17 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | clauses (2), (6) and (9) |
| 5.18 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) powers; (b) matrices of maps, entries with the target index first |
| 5.18 | InterpolationAtRetainedPlacesPartII §1.9 | yes, open head | yes | logUnit, base, slide; Canopy, with W moderate at G |
| 5.18 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths (moderate at d), loft, d = bigger when roomy |
| 5.18 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | natMat, logSize, Pass; (c) ht(natMat m) ≤ logSize(m) |
| 5.18 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | printings and plates, with vx |
| 5.18 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | clauses (2), (6) and (9) |
| 5.18 | RestrictionSpacesOfStationsPartIII §1.3 | yes, open head | yes | (c) Pass(x, y, 1) gives vx(x, y, 1) injective |
| 5.18 | RestrictionSpacesOfStationsPartIII §2.7 | yes, open head | yes | (a) integer grid, gloss, scoped; (b) strut; (c) grid actions |
| 5.18 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict(U, x) |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | (b) products, (c) blocks and single, (e) meets with membership by elements |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | (c) copi; (d) joins, copi f(ΠU) = ⋁ f_i(U_i) |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, accepted design on the board | yes | (a) weights, (c)–(d) dimension of products, (e) D(W, ⋀U) ≤ Σ D(W, U_i) |

### Dependency and section checks

    depcheck: 169 roadmaps, 962 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at 0d7b62c); ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); InterpolationAtRetainedPlacesPartIII (#9349 at b7018da)
    sections: 0 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or `moved:` line. The section check does not see the five suppliers that exist only on the board; their edges are in the table above, checked by hand.

### Copyright, licences and scope

Wording. Seventeen passages were set beside the sources: the five items of "What the manuscripts state" beside OAI26TSF lines 23137–23140, 23332–23340, 23379–23385 and 23569–23600 and OAI26BSD line 4166; the statements of 1.1–1.2, 1.4, 1.7, 2.8, 2.11, 3.12, 3.13, 4.15, 5.16, 5.17 and 5.18 beside the declarations and doc comments of the library files named above; and the two docstrings of the Lean file. The library files are Lean code with a one-line comment here and there, and no README sentence follows one. The closest passage is item 5 (line 660), which names the same two things compared and the same factor as OAI26TSF line 23382–23383 in about fifteen words; the longest shared run is four words and a formula ("interpolation at q + 1 points"), which the mathematics fixes. Item 1 shares "from width one to width two" with line 23339–23340, likewise fixed.

Arrangement. OAI26lib has the largest share of the locators, 19 of 27 (OAI26TSF 6, OAI26BSD 2). It is a folder of Lean files with no table of contents; the README's sections gather one to five files each (1.4–1.5 three, 1.7 five, 5.18 three) and 0.20 has none; the order 1.1 → 1.2 → 1.4 → 1.5 → 2.8 → 2.9 → 2.10 → 2.11 → 4.15 → 5.16 → 5.17 → 5.18, with 3.12 → 3.13 → 5.18, is forced by the lines of needs. OAI26TSF §17 takes another route (items 2 and 5 of the comparison).

Reuse. No table, figure or list is taken over. The two Lean declarations have no counterpart in the library's files: its pencil inequality (`rank_affine`) is stated for length categories.

Source independence: 17 passages compared with 3 sources, none shared beyond two short phrases that the mathematics fixes; largest share OAI26lib, 19 of 27 locators (OAI26TSF 6, OAI26BSD 2); contents compared with OAI26lib (a folder of files, no table of contents) and with OAI26TSF §17: independent

Research link: Layers 1–5 restate, from the formal library OAI26lib, the matrix-invariance and synchronization step that OAI26TSF §17 (OpenAI 2026, Theorems 17.15 and 17.17(i)) uses toward finiteness of Tate–Shafarevich groups and that the collection's formal proofs on elliptic L-functions use; rests on the README's Summary and on OAI26TSF §17 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for OAI26lib (openai/math, unrefereed; the four headlines are its rank_affine, vanish, Loaded.store_all, length and full, opened). Field: mathematics (linear algebra over nonstandard length categories, for arithmetic). 0.20, 1.5(c), 4.14(e), 4.15(f) are the design's generalisations.

## Not verifiable

- That the collection's Lean development builds, so that the declarations named in the Status lines have closed terms: the files were read as text and nothing was built. The filed status is carried as filed.
- How the content repository's tools read a supplier's name followed by an id with no section sign (the five suppliers that exist only as designs on the board): those roadmaps are absent from the content tree, so the section check shows nothing about these edges. Every such id has its roadmap's full name directly before it, and none stands in a list after one name.
- ContinuousRankLatticesAndFiltrationsPartIII §2.1, from which DimensionModulesAndDefinableSubspaces §4.1(b) takes the rules of relative rank used in the route of 0.20(a), was not reopened this round; the three rules used (the splitting at a meet, the triangle inequality, monotonicity in the first argument) were recomputed from the definition rel(A, B) = val A − val(A ⊓ B) and modularity.
- HyperfiniteLengthCategories §§3.6 and 3.7 and HyperfiniteLengthCategoriesPartII §§1.1 and 2.6 were read at their headings and first clauses; the uses here are of their general content.
- The uses that the later parts of the family make of this part ("Downstream consumers"): Parts IV to VIII are on the board as filed texts without a README.

## Source issues

- none

## For the human reviewers

- **Licence.** The filed text (board issue 42329, "Licence class of the sources") reports the source repository under Apache 2.0 with the copyright line of the appendix not filled in, and Lean files with no copyright line; the README restates that library's definitions and statements in its own words.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0a86d15158c700b4ed529b0a5a618d7db9400597", "job": "RT-RestrictionToSynchronizedIntervalsPartIII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x72"} -->
