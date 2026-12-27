<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47420#issuecomment-8110729160 -->
Review (claude) of 5233d7e

Verdict: accepted

**Source independence:** 19 passages compared with 3 sources (five manuscript passages: OAI26TSF Lemma 17.11, Theorem 17.15, its proof on pp. 468–469, Definition 17.16 with Theorem 17.17, OAI26BSD Definition 3.62; fourteen docstrings of the formal library), none copied, longest shared run three words; largest share OAI26lib, 19 of 27 locators; contents compared with OAI26lib, a folder of files with no table of contents, and with OAI26TSF §17: independent. The sections correspond closely to the library's files; the order 1.1 → 1.2 → 1.4 → 1.5 → 2.8 → 2.9 → 2.10 → 2.11 → 4.15 → 5.16 → 5.17 → 5.18 is forced by the *Needs:* lines, and the layers and their numbering are those of the filed text.

**Research link:** Layers 1–5 restate the formal library's proof of the matrix-invariance and synchronization step that OAI26TSF §17 (OpenAI 2026, Theorems 17.15 and 17.17(i)) uses toward finiteness of Tate–Shafarevich groups and that the collection's proofs on elliptic L-functions use; rests on the README's Summary and on OAI26TSF §17 as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for OAI26lib (openai/math, unrefereed; its rank_affine, vanish, Loaded.store_all, length and full, opened). Field: mathematics (linear algebra over nonstandard length categories, for arithmetic). 0.20, 1.5(c), 4.14(e), 4.15(f) are the roadmap's generalisations.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: I found no false, vacuous or unowned statement, the Lean file elaborates with `sorry` as its only warning, and every sampled locator, supplier citation and Check I computed holds. The one section whose proof is the roadmap's own (0.20, the pencil inequality in a strict calculus) was rederived step by step from the cited sections of DimensionModulesAndDefinableSubspaces and is correct. There are three small corrections and two format notes, none blocking.

There are no findings.

## C01 — In 0.20 the route of (b) and the third Check call K, and ℤ/4, "the module of points" of the field calculus and of the ℤ/4 calculus, which the supplier does not say

A reader who opens DimensionModulesAndDefinableSubspaces §2.3 finds that the module of points is the quotient F/N of the compatible families by the null ones, and its §2.4 Check "The module is not unique" says only that the field calculus of K is *also* represented by W = K. So the sentence "its module of points is K" in the route of 0.20(b), and "not injective on the points ℤ/4" in the Check "Injectivity is needed", name a representation where the hypothesis of 0.20(a) speaks of the module of points. Neither conclusion depends on it: over a field c_i − c_j is a unit of R = K, so multiplication by it is injective on every K-module, the module of points included; and in the ℤ/4 calculus the route itself shows that injectivity of 2 on the points would force 2·⊤ = ⊤, while val₀(2·⊤) = 1/2 ≠ 1 = val₀(⊤).

The smallest change: in the route of (b), "c_i − c_j is a unit of K, hence injective on the module of points, a K-module; the calculus is also represented by W = K (DimensionModulesAndDefinableSubspaces §2.4, Checks), and val₀(E⊤) = rank E"; in the Check, "multiplication by 2 is not injective on the module of points, since it would give 2·⊤ = ⊤ and val₀(2·⊤) = 1/2".

## C02 — The Summary states the pencil inequality in a length category without the legality of the family p_i that 1.4(c) asks

The Summary's first headline reads "t : I → Z_G is injective and p_i = A + t_i·B for maps A, B : X → Y", while 1.4(c) says "the legal family p satisfies p_i = A + t_i·B" and the docstring of the Lean file says "a legal family of maps". The convention that families are legal unless said otherwise is declared only later, in the Conventions, so a reader of the opening cannot tell that the residue sum Σ_i rank p_i is taken over a legal family (the library's `rank_affine` carries the hypothesis). Add "the family (p_i) is legal" to the headline, as 1.4(c) has it; t stays "not asked to be legal".

## C03 — The table "Words with two meanings" lacks four homonyms with the suppliers this roadmap cites most

notch(j) = 2^(2^j mod logUnit(n)) of 5.18(c) is a hypernatural; RestrictionSpacesOfStationsPartII §1.6 ("Lattice modes and notches", with the Check "ord(notch(s, 0)) = 1") uses notch for a slot. link(x, y, w) of 5.17(b), the dial of 5.18(d) and reach(U, x) of 5.18 meet the links of InterpolationAtRetainedPlacesPartIII §2.4, its dial inequalities (§4.13) and its Reach (§4.15). The table already separates reach from the reach of VerticalFluxReduction §4.10(b) and the cue from Cue of InterpolationAtRetainedPlacesPartIII §5.20(b); a reader coming from those two suppliers would look for these four rows as well. Add them.

## N01 — On the lines of needs, five suppliers are cited without the section sign

The Conventions say that HyperfiniteLengthCategories, its Parts II and III, VerticalFluxReduction and RestrictionToSynchronizedIntervals are written "full name followed by the id, with the name repeated before every id and no section sign". I ran the content repository's citation reader on two such lines (those of 1.2 and 3.13): every id is read as a section of the roadmap named before it, including 3.12, 3.13 and 4.15, which are also ids of this roadmap, and none is dropped. So no supplier edge is lost; it is a matter of form, and the house form `Name §x.y` can return once those five roadmaps are in the content repository.

## N02 — Item 4 of "What the manuscripts state" names RestrictionToSynchronizedIntervalsPartIV without the section the filed text gives

The filed text, §19(4) of board issue 42329, says that Definition 17.16 and the rest of Theorem 17.17(i) are compared "in Part IV (§17 there)"; the README says "are compared by RestrictionToSynchronizedIntervalsPartIV". Naming the section, in the family's numbering, lets a reader find the comparison.

## Verified sound

**Elaboration.** `lake env lean` on `packages/RestrictionToSynchronizedIntervalsPartIII/Suggested.lean` from the content checkout: two warnings, `declaration uses sorry` at the two theorems, nothing else. No `set_option`, no sorry'd data, one import (`Mathlib.LinearAlgebra.FiniteDimensional.Defs`), which exists at the pin. `#check @name` on both declarations: the elaborated types carry `[Field K]`, `[FiniteDimensional K V]`, no finiteness on V′, `c : Fin N → K` with `Function.Injective c`, and the conclusion `(N - 1) * finrank K (range E) ≤ ∑ i, finrank K (range (A + c i • B))` for E = B and E = A; they equal README 0.20(b), truncated subtraction included, and no binder is lost.

**One-tactic probe** (both theorems, each of `simp`, `rfl`, `infer_instance`, `positivity`, `simp_all` on a copy): every attempt fails ("simp made no progress", "rfl failed", "type class instance expected", "not a positivity goal"). No padding: the file has two declarations, the two halves of one headline.

**Headline theorems.** From the Summary: (1) the pencil inequality, in a length category (1.4(c)), in a strict calculus (0.20(a)) and for linear maps (0.20(b)); (2) vanishing of readings (2.11); (3) stability under every grid matrix (4.15(e)–(f)); (4) exact length and the dial theorem (5.18(b), (d)). Stated in Lean: 0.20(b). Named in the module docstring as not statable, each with the carriers it lacks: 1.4(c), 0.20(a), 2.11, 4.15(e)–(f), 5.18(b) and (d). I checked the reason at the pins: the pinned Tau Ceti has no file mentioning a length category, a hyperfinite object or a calculus datum; HyperfiniteLengthCategories and its Parts, VerticalFluxReduction and the stations are not on main; strict calculi are declared only in the `Suggested.lean` of DimensionModulesAndDefinableSubspaces, which is still a pull request and may not be imported.

**Adversarial table** (values computed by me).

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 0.20(a) route | every step, from DMDS §§1.1, 2.4, 3.1, 3.4, 4.1, 4.6 | rel(tS, Q) = val(tS ⊔ Q) − val Q = val S − val(S ∩ t⁻¹Q) by (P6); telescoping Σ_(k=1..N−1) [rel(W_(k+1), X) − rel(W_k, X)] = rel(W_N, X) − rel(Y_1, X); N = 1 gives 0 ≤ rel(P_1S, X) | holds | none |
| 0.20(a), equality Check | B = 1, A = −diag(c_1..c_N) | each P_i has rank N − 1; (N − 1)·N = N·(N − 1) | equality | none |
| 0.20(a), ℤ/4 Check | A = 0, B = 1, c = (0, 2), arity one | left (2 − 1)·val₀(ℤ/4) = 1; right val₀(0) + val₀(2ℤ/4) = 0 + 1/2 | fails, as the Check says | C01 (wording) |
| 0.20(b) / Lean, direction | N = 0; N = 1; A = 0, B = id on Kⁿ, c = (0, 1); c = (0, 0) | 0 ≤ 0; 0 ≤ rank(A + c_0B); n ≤ 0 + n; with c not injective 1 ≤ 0 fails | holds with distinct c, fails without | none |
| 0.20(b) / Lean, offset | A = B = id, c = (−1, 0, 1, …, N − 2) | (N − 1)·n ≤ 0 + (N − 1)·n | equality | none |
| 1.1(b) | I a point; two lines in K², X = 0, r = 2 | 0·r + D = D; hypothesis 2 + 0 ≤ 1 + 1, conclusion 2 + 0 ≤ 2 | holds | none |
| 1.2(a) from 1.1(b) | r = D(T(S), X) − n | r + D(Y_i ⊓ W_s, X) ≤ D(Y_i, W_s) + D(W_s, X) + D(Y_i ⊓ W_s, X) = D(Y_i, X) + D(W_s, X) | hypothesis of 1.1(b) | none |
| 1.2(b) Check | S = K², A = diag(0, 1), c = (0, −1, 5), char 0 | ranks 1, 1, 2; 2·2 ≤ 4 | equality | none |
| 1.2(c) Check | t_2 = swap on K², Y = K·(1, 0) | z⁻¹(Y) = K·(0, 1) ≰ Y | hypothesis of (b) fails | none |
| 1.3 | id + id = 0 on X, a = 2b + 1 | scalar(a) = scalar(2)∘scalar(b) + id = id; scalar(2) = 0 | not torsion-free, odd scalars injective | none |
| 1.4(b) Check | p = q = 0, v = id on K | rank⟨0, id⟩ + rank copair(0, id) = 2 > 0 + 0 + 1 | bound fails without compatibility | none |
| 1.4(c) Check | K³, A = −diag(0, 1, 2), B = id, t = (0, 1, 2) | each rank 2; 2·3 = 6 ≤ 6; 2·2 = 4 ≤ 6 | holds | none |
| 1.5(a), (c) | A = id_K, B = id_(K²); B = A = id, pre = post = id; K empty | 2·1 ≤ 2; 2 > 1; 0 ≤ rank B; entry_(a,b)(Q∘B∘P) = post_a∘B∘pre_b | holds; off-diagonal needed | none |
| 1.6(b) | f ≡ 1, g ≡ n − 1, u = v = 1; n = 0 | (n − 2)(n + 1) = n² − n − 2 ≤ n(n − 1), slack 2; −2u·f(0) ≤ 0 | holds | none |
| 1.7(a), (d) | F(i) = i², n = 2; \|I\| = 2, \|J\| = 3; J empty; log H moderate, m = ⌈(log H)²⌉ | steps 2 ≤ 4 and 6 > 4; log 9 = 2 log 3; log 0 = 0; 2^m ≥ H^(log 2·log H) | holds; pocket hypothesis needed | none |
| 2.8 pack, bit, unfold | z = 0, z = 1; unfold(F)(3, 4) | A + tB; U + 0·V = U; bit(F(1, 2), true, false) | as stated | none |
| 2.9 from 1.4(e), 1.5(b) | r_i = i (i < m), c_j = m + j, t_k = k; samples x = i + 1, m + j + 1, 0 | all x ≤ m + n; #I = m, #J = n; l = 1 gives 0 ≤ (m + n + 1)z | matches | none |
| 2.10(a), (c) | shapes at 2i and 2i + 1; n = 3 | 2i × (2n − 1 − 2i) and (2i + 1) × (2n − 2 − 2i), both ≥ twice i × (n − 1 − i); only the 1 × 1 block counts | holds | none |
| 2.11 peeling | general b, d; b = 100, d = 0 | 4·den(b, b, d + 1) − den(b, 2b, d) = 70b² − 382b + 480 − 200bd + 360d; 4 562 880 − 3 900 600 = 662 280 | positive for 100d ≤ b | none |
| 2.11 shrinking | general n, l; n = 100, l = 40 000; l = 1 | (n − 1)(n − 2)(l − 1) − n(n − 3)l = 2l − n² + 3n − 2; 70 298; −n(n − 3) | positive as l ≥ (n + 1)² | none |
| 2.11 constants | k = 0 | b_0 = 100, w_0 = 200, steps(0) = 0·200 + 100 = 100 | as stated | none |
| 3.12(b) | m = 4k + 4; k = 2, l = 0; m = k + 1 | (k + 1 − l)(m − 1) − (k − l)m = 3k + 3 + l; 24 < 33; k(k + 1) = (k + 1)k | merit increases; stalls at m = k + 1 | none |
| 3.13(b) | k = 0, m = 4, e = 2, x = 50; act(5) = 0, x = −7 | B = 16, 50 = 2 + 16·3, children 2, 5, 8, 11 < 32; −7 = 3 + 5·(−2) | holds | none |
| 4.14 sandwich | I = {1, 2}, μ the swap, ν picks 1 | correct [[A(2,1), 0], [A(1,1), 0]]; exchanged [[A(1,2), A(1,1)], [0, 0]] | differ when A(2,1) ≠ A(1,2) | none |
| 4.14(c), (e) | entry (i, j), a ≠ b and a = b; a semiring | one (s, t) contributes; high(d, point i) = a·high(d + 1, i) forces 0 for a ≠ b; low(d + 1) = tone(d)·low(d); no subtraction used | holds over every semiring | none |
| 4.14 layout | \|I\| = 5 | k = 2, four codes on side false; 3 bits would need 8 | as stated | none |
| 4.15 count | \|coords\| = 5 | 8·3 = 24 entries; 8 end entries are 3 matrices; 16 flip entries | as stated | none |
| 5.16(a) | F(i) = −dim move(i)(U) | F(W) − F(0) = 0 + dim U; F(i + 1) − F(i) = dim(move(i)(U) ⊓ ker move(1)) ≥ dim V(1) | W·dim V(1) ≤ dim U | none |
| 5.17(a), (d) | x < log 2/n; n = 10; c = a² | cursor = 1; logUnit = 14, 2^14 = 16384, logSize = 14·0.6931/10 ≈ 0.970 ∈ [0.9, 1]; SectionPage (9) at (0, x, x, c) | as stated | none |
| 5.18 Checks | n = 10, j = 4; loft = 3 and 2.5; logUnit = 14, W = 3 | 2^16 = 2^14·2², notch = 4; ports 11 and 9; 42 ≤ 64, 42 > 32 | as stated | none |
| Conventions | towers; entries; junk values | 2, 4, 16, 256; entry_(1,2)[[0, id], [0, 0]] = id; den = 0 at n = 2, 3 | as stated | none |

**Sources: the seeded sample.** For 1.1–1.7, 2.8–2.11, 3.12, 3.13, 4.14 and 5.17 I fetched the files the locators name at commit 25d68c0 through the sources service and read the statements. Every declaration named on a Status line exists in its file (all 30 file lists, the two descriptive entries "the Flat instances" and "the Flat instance on the hub" included: four instances in Torsion.lean, one in Cursor.lean); none of the 26 files contains `sorry`, `axiom` or `native_decide`. Statement by statement the README agrees with: Pencil.lean (meetOn, insert, prefixBound, leading, diff_affine, eval, roughNoise: hypotheses, the "has an element" clause, which families are legal); Torsion.lean (Flat, smul_inj, unsmul, unsmul_mem, the four instances); Catalyst.lean (rank_pair, rows, cols, split_capacity, rank_affine with p legal and t not, split_affine, compress); Split.lean and Fringe.lean (recover_two, twin, double_bit, row_recovery, col_recovery, row_cost, col_cost); Interval.lean and Path.lean (sum_first, sum_last, sum_two, urn, descend); LocalNat.lean, Local.lean, Range.lean, Pouch.lean, Pocket.lean (nat_step, telescope_nat, the three slope theorems, the three telescoping theorems, maxNat, liftNat, approxNat, log_card_fun, log_card_IPred, pocket_fun, Pocket); Shrink.lean, Fold.lean, Sweep.lean, Race.lean (packBit, Rules, score_double, score_step, total_twice, total_down, total_init, den, Ready, next, vanish); Polar.lean and Turnstile.lean (Fork, pick, samples, Ready, stable, Turnstile, scalar_rigid, tower, nat_stable, stable); Layout.lean (Mic, sandwich, Layout, exists_layout, low, high, run, flipMic, recovery, input, span); Cursor.lean (cursor with the natural floor, cursor_error, heel, pass_nat, pass_cursor, linkUp, bij_linkUp, enter_vx, flat). The manuscripts: OAI26TSF §17 starts on printed p. 455, Lemma 17.11 on p. 463, Theorem 17.15 on p. 467 with the substitution estimate on pp. 468–469, Definition 17.16 and Theorem 17.17 on p. 472; OAI26BSD Definition 3.62 on p. 85 (running heads read); each of the five items of "What the manuscripts state" says what the passage says.

**Library declarations opened at the pins.** Mathlib: `PEquiv.toMatrix`, `PEquiv.toMatrix_mul_apply`, `PEquiv.mul_toMatrix_apply`, `PEquiv.toMatrix_symm` (Mathlib/Data/Matrix/PEquiv.lean; the two product lemmas ask `NonAssocSemiring`, as 4.14 says, and give (M_μ·A·M_νᵀ)(i, j) = A(μ i, ν j)); `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self` (Mathlib/Data/Nat/Log.lean); `LinearMap.finrank_range_add_finrank_ker` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean); `Module.IsTorsionFree` (Mathlib/Algebra/Module/Torsion/Free.lean); `Finset.sum_range_succ` and `Finset.sum_range_succ'` (Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean, by `to_additive`). Tau Ceti: `Matrix.rank_add_smul_le_of_infinite` and `LinearMap.finrank_range_add_smul_le_of_infinite` (TauCeti/LinearAlgebra/Matrix/Rank/Pencil.lean): bounds on single members from infinitely many parameters, as the README says; the file's two other theorems are of the same kind, and nothing at either pin states a bound on the sum of the ranks at N parameters.

**Duplication audit.** No roadmap on main or in an open pull request mentions a marquee, a paddle, the pencil inequality, the urn inequality, fork-readiness or the Lean names of this package. RestrictionSpacesOfStationsPartIII §2.10 defines synchronised and radix-synchronised cuts as predicates; 5.18(b) proves the length formula for full cuts and defines neither. Pocket scales are cited from RestrictionToSynchronizedIntervals §4.12(a), which defines them with the same condition 1 ≺_v(G) log H. No cited id is dropped by an open pull request, and no other open pull request changes this roadmap.

Overlap check: read RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII, InterpolationAtRetainedPlacesPartIII (scope and the sections cited) and searched InterpolationAtRetainedPlacesPartIV with every open head and main; nothing shared.

**Supplier-order audit.** The dependency check:

    depcheck: 160 roadmaps, 935 edges, 0 problem(s)

The section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at 0d7b62c); ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); InterpolationAtRetainedPlacesPartIII (#9349 at b7018da)
    sections: 0 finding(s) against 81bee10436f0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. Every supplier is earlier in the merge order; none is on the list of roadmaps never to cite. The README has no gap token and no "must provide" line. The planned addition is written: `additions.json` records it under this roadmap as 0.20, and 0.20 says where it belongs (DimensionModulesAndDefinableSubspaces §4.6, clause (g), after the clause (f) that VerticalFluxReduction §0.15 states there, which I read); that is the form asked when the owner is still a pull request. It is general (any strict calculus with a least subspace, any commutative ring), and neither DimensionModulesAndDefinableSubspaces at its head nor Mathlib nor Tau Ceti states it.

Citations of the *Needs:* lines, resolved now. "design" means the accepted design of that roadmap on the board (it is on main nowhere and has no open pull request); "head" means the head of the open pull request that adds the roadmap.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.20 | DimensionModulesAndDefinableSubspaces §1.1 | head | yes | (P1), (P5), (P6); hom a submodule |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.1 | head | yes | strict calculi |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.4 | head | yes | points, (b)–(e); (c) injective |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.1 | head | yes | ⊔ and ⊓ by points, modular |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.4 | head | yes | ⊥, images, kernels; tA + B = tA ⊔ B |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.1 | head | yes | val modular and strict; rules of relative rank |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.6 | head | yes | (b) rank–nullity, "needs only the least subspace" |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 | design | yes | residue sums, Σ of a constant |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.13 | design | yes | (d), exact form for F = G |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.8 | design | yes | (b) splitting and triangle |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.14 | design | yes | (b) D on subobjects |
| 1.1 | HyperfiniteLengthCategoriesPartIII 4.15 | design | yes | (e) meets, membership |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | design | yes | (b) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.8 | design | yes | (b) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.9 | design | yes | (c) U ≤ V, dim V ≤ dim U gives U = V |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.12 | design | yes | images, preimages |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.13 | design | yes | (a) dim f(U) = dim U for injective f |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.14 | design | yes | (b) comparison, with R, f, g as used |
| 1.2 | HyperfiniteLengthCategoriesPartIII 4.15 | design | yes | (e) |
| 1.2 | HyperfiniteLengthCategoriesPartIII 4.17 | design | yes | (e) D(W, ⋀U) ≤ Σ D(W, U_i) |
| 1.3 | VerticalFluxReduction 1.1 | design | yes | (b) ring homomorphism, natural; Check scalar(X, 2) = id + id |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.13 | design | yes | (a) injective endomorphism bijective |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.14 | design | yes | (a) proj surjective with kernel U |
| 1.3 | HyperfiniteLengthCategoriesPartIII 4.15 | design | yes | (b) products by evaluations |
| 1.4 | ExtractionOfGaussianFlags §1.1 | head | yes | (a) f^I = block of constants |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.12 | design | yes | (b) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.9 | design | yes | (c) modular law |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.12 | design | yes | (c) rank–nullity on every subobject |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.15 | design | yes | (c) range block g = Π range g_i |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.16 | design | yes | copi, codiagonal |
| 1.4 | HyperfiniteLengthCategoriesPartIII 4.17 | design | yes | (c) dim ΠU = Σ dim U_i |
| 1.5 | ExtractionOfGaussianFlags §1.1 | head | yes | (b) entries of composites; equal entries give equal maps |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | design | yes | |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.14 | design | yes | (a) quotient |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.15 | design | yes | |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.16 | design | yes | |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.17 | design | yes | |
| 1.6 | HyperfiniteLengthCategories 2.5 | design | yes | transfer |
| 1.6 | HyperfiniteLengthCategories 3.8 | design | yes | testable types |
| 1.6 | HyperfiniteLengthCategoriesPartII 2.7 | design | yes | (b) lifts |
| 1.6 | HyperfiniteLengthCategoriesPartII 3.8 | design | yes | (e) maxima on testable types |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.12 | design | yes | |
| 1.7 | HyperfiniteLengthCategories 2.5 | design | yes | |
| 1.7 | HyperfiniteLengthCategories 3.6 | design | yes | (c) internal cardinality, map types |
| 1.7 | HyperfiniteLengthCategories 3.7 | design | yes | (c) log, floors |
| 1.7 | HyperfiniteLengthCategories 3.8 | design | yes | |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.1 | design | yes | ≼, ≺, ≤ₐ, =ₐ |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.2 | design | yes | (e) testable iff \|I\|ₕ ≼_H 1 |
| 1.7 | HyperfiniteLengthCategoriesPartII 2.6 | design | yes | val, res |
| 1.7 | HyperfiniteLengthCategoriesPartII 2.7 | design | yes | (b), (d) |
| 1.7 | HyperfiniteLengthCategoriesPartII 3.8 | design | yes | (e)–(f) |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.12 | design | yes | (a) [n] small for moderate n |
| 1.7 | RestrictionToSynchronizedIntervals 4.12 | design | yes | (a) pocket scale, 1 ≺_v(G) log H |
| 2.8 | ExtractionOfGaussianFlags §1.1 | head | yes | matrices of maps, entry(j, i) = eval_j∘f∘single_i |
| 2.8 | HyperfiniteLengthCategories 2.4 | design | yes | internal types |
| 2.8 | HyperfiniteLengthCategories 2.5 | design | yes | |
| 2.8 | HyperfiniteLengthCategoriesPartIII 5.18 | design | yes | (a) rank 0 iff the map is 0 |
| 2.10 | HyperfiniteLengthCategoriesPartII 3.8 | design | yes | (f) legal selection of maximisers |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | design | yes | |
| 2.11 | HyperfiniteLengthCategoriesPartII 1.2 | design | yes | moderate elements closed under products |
| 2.11 | HyperfiniteLengthCategoriesPartII 2.7 | design | yes | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 5.18 | design | yes | (a) |
| 3.12 | HyperfiniteLengthCategoriesPartII 3.8 | design | yes | (e) |
| 3.12 | HyperfiniteLengthCategoriesPartII 4.12 | design | yes | (b) |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | design | yes | (c) D = 0 iff U ≤ V |
| 3.13 | VerticalFluxReduction 1.1 | design | yes | (b) constancy |
| 3.13 | HyperfiniteLengthCategories 2.5 | design | yes | |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.13 | design | yes | (c) endomorphism ring |
| 4.14 | RestrictionSpacesOfStations §1.3 | head | yes | guards; one unit entry per row gives Σ weight ≤ e⁰ |
| 4.15 | RestrictionSpacesOfStations §1.3 | head | yes | |
| 4.15 | RestrictionSpacesOfStations §1.7 | head | yes | station parameters |
| 4.15 | RestrictionSpacesOfStationsPartII §1.3 | head | yes | coordinates in a kit |
| 4.15 | RestrictionSpacesOfStationsPartIII §2.7 | head | yes | (a) integer grid on coords = L × arch(k), gloss, scoped |
| 4.15 | HyperfiniteLengthCategories 2.5 | design | yes | |
| 4.15 | HyperfiniteLengthCategoriesPartIII 3.14 | design | yes | (a) induced maps on U and X/U |
| 5.16 | InterpolationAtRetainedPlacesPartII §1.9 | head | yes | logUnit, base, slide, Canopy with its five clauses |
| 5.16 | InterpolationAtRetainedPlacesPartIII §1.1 | head | yes | (b)–(c) tables, strut(table A) = track(A) |
| 5.16 | RestrictionSpacesOfStations §3.13 | head | yes | (a)–(b) whole objects, byMap |
| 5.16 | RestrictionSpacesOfStations §5.19 | head | yes | (a) heights |
| 5.16 | RestrictionSpacesOfStationsPartII §1.4 | head | yes | track, sheets, V(x), unit |
| 5.16 | RestrictionSpacesOfStationsPartII §2.7 | head | yes | plates, vx |
| 5.16 | RestrictionSpacesOfStationsPartII §3.8 | head | yes | clause (2) |
| 5.16 | RestrictionSpacesOfStationsPartIII §2.7 | head | yes | (c) grid actions |
| 5.16 | VerticalFluxReduction 2.3 | design | yes | spellings of copi |
| 5.16 | HyperfiniteLengthCategoriesPartIII 3.12 | design | yes | (c) |
| 5.16 | HyperfiniteLengthCategoriesPartIII 3.13 | design | yes | (a) |
| 5.16 | HyperfiniteLengthCategoriesPartIII 4.16 | design | yes | (d) copi f(ΠU) = ⋁ f_i(U_i) |
| 5.16 | HyperfiniteLengthCategoriesPartIII 4.17 | design | yes | (a), (d) |
| 5.17 | InterpolationAtRetainedPlacesPartIII §1.1 | head | yes | (b) table(natMat d) = d·1 |
| 5.17 | RestrictionSpacesOfStations §1.7 | head | yes | (c) T⁴ ≺ n and 1 ≺ T at v(sharp) |
| 5.17 | RestrictionSpacesOfStationsPartII §1.1 | head | yes | widths |
| 5.17 | RestrictionSpacesOfStationsPartII §1.2 | head | yes | natMat, logSize(m) = log m/n, Pass |
| 5.17 | RestrictionSpacesOfStationsPartII §2.7 | head | yes | |
| 5.17 | RestrictionSpacesOfStationsPartII §3.8 | head | yes | clauses (6) and (9), with m > 0 and logSize(m) ≈ x |
| 5.18 | InterpolationAtRetainedPlacesPartII §1.9 | head | yes | |
| 5.18 | RestrictionSpacesOfStationsPartII §1.1 | head | yes | loft |
| 5.18 | RestrictionSpacesOfStationsPartII §3.8 | head | yes | clause (2) |
| 5.18 | RestrictionSpacesOfStationsPartIII §1.3 | head | yes | (c) Pass(x, y, 1) gives vx injective |
| 5.18 | RestrictionSpacesOfStationsPartIII §2.10 | head | yes | restrict(U, x) |

The table of the Conventions that turns the family's short references into ids agrees with the headings of all twelve suppliers.

**Completeness.** Every section has a *Needs:* line and a locator; every layer ends with Examples and Dependencies; the Checks I computed (all of 0.20, 1.1–1.7, 2.8–2.11, 3.12, 3.13, 4.14, 4.15, 5.17, 5.18 and the witnesses of the Conventions) are true and each tells a wrong variant apart. The layers are named by their mathematics; no sentence says the roadmap follows a source. No machine path, pull-request number, date or hand-off note in the README, the Lean file, the manifest or the metadata; `metadata.toml` has `topic = "math.NT"` and `core = true`. The manifest records the three cited works, each with locator and hash.

**Downstream use.**

- Downstream use: the dial theorem 5.18(d), which RestrictionToSynchronizedIntervalsPartIV takes, 7 clauses: marquee → 5.16; SectionPage → RestrictionSpacesOfStationsPartII §3.8; ports, parcel, row, cue → 5.18(c); notch → 5.18(c); ad(e) and paddles → 4.15(a); the dial (logUnit·W ≤ 2^k, fork-ready, ready) → InterpolationAtRetainedPlacesPartII §1.9, 3.12(b), 2.11; full → 5.18(b).
- Downstream use: the exact length 5.18(b), 5 clauses: full cut → 5.18(b) with 4.15(c); reach → 5.18 with RestrictionSpacesOfStationsPartIII §2.10; width and res(x) → RestrictionSpacesOfStationsPartII §1.1, HyperfiniteLengthCategoriesPartII 2.6; link and x + y =ₐ w → 5.17(b); dim → HyperfiniteLengthCategoriesPartIII 3.9.
- Downstream use: stability under every grid matrix 4.15(e)–(f), 6 clauses: torsion-free → 1.3(b); legal ring homomorphism from the integer grid → 4.15(b), RestrictionSpacesOfStationsPartIII §2.7(a); paddles → 4.15(a) with 4.14; every hyperinteger scalar → 3.13; ready at G → 2.11; stores → 4.15(c).
- In Lean these three are not statable at the pins, for the reasons the module docstring gives (checked above); the one statable headline, 0.20(b), is stated, and `#check` on a copy of the file showed no hidden instance or coercion.

Source independence: 19 passages compared with 3 sources (five manuscript passages: OAI26TSF Lemma 17.11, Theorem 17.15, its proof on pp. 468–469, Definition 17.16 with Theorem 17.17, OAI26BSD Definition 3.62; fourteen docstrings of the formal library), none copied, longest shared run three words; largest share OAI26lib, 19 of 27 locators; contents compared with OAI26lib, a folder of files with no table of contents, and with OAI26TSF §17: independent. The sections correspond closely to the library's files; the order 1.1 → 1.2 → 1.4 → 1.5 → 2.8 → 2.9 → 2.10 → 2.11 → 4.15 → 5.16 → 5.17 → 5.18 is forced by the *Needs:* lines, and the layers and their numbering are those of the filed text.

Research link: Layers 1–5 restate the formal library's proof of the matrix-invariance and synchronization step that OAI26TSF §17 (OpenAI 2026, Theorems 17.15 and 17.17(i)) uses toward finiteness of Tate–Shafarevich groups and that the collection's proofs on elliptic L-functions use; rests on the README's Summary and on OAI26TSF §17 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for OAI26lib (openai/math, unrefereed; its rank_affine, vanish, Loaded.store_all, length and full, opened). Field: mathematics (linear algebra over nonstandard length categories, for arithmetic). 0.20, 1.5(c), 4.14(e), 4.15(f) are the roadmap's generalisations.

Filed text: 19 sections and the preamble compared; departures: none. Each of §§1–18 of board issue 42329 is carried with its hypotheses, quantifiers and constants (the "not asked to be legal" clauses, the nonemptiness of I, m′ ≥ 2m, 100(k + 1), 4k + 4, ⌈loft²⌉ + 2 included); the addition of §2 is 0.20(a) with its route; §19 is "What the manuscripts state", with printed pages for the lines of the LaTeX source. The status "proved in the collection's Lean development" is carried on every section, and I could open the development for the sample. Citations follow the filed ones to the names the board gave: Part I §12(a) is RestrictionToSynchronizedIntervals §4.12(a), and the clause (f) the filed text places at VFR-I §10 is VerticalFluxReduction §0.15, where that text stands. Beyond the filed text, and true: 0.20(b), 1.5(c), 4.14(e), 4.15(f), the Checks, the Lean file.

## Not verifiable

- The formal library was read as text; nothing was built, so "proved there" rests on the files containing no `sorry` and no axiom, not on a compilation.
- 4.15, 5.16 and 5.18 are outside the seeded sample: I confirmed that every declaration their locators name exists (Paddle.lean, Marquee.lean, Canopy.lean, Uri.lean, Seam.lean, Dial.lean) and read the definitions of Paddle.lean and Canopy.lean, but did not compare each statement of those three sections with its declaration.
- HyperfiniteLengthCategories, its Parts II and III, VerticalFluxReduction and RestrictionToSynchronizedIntervals exist only as accepted designs on the board; their citations were resolved against those designs, whose ids may still move when their packages are written.
- RestrictionToSynchronizedIntervalsPartIV has no text I could open, so what the README says it takes from here, and N02's section, were not checked against it.
- A search for a single library lemma closing either theorem was decided by reading the pinned Tau Ceti pencil file and searching both pins for the statement, not by a completed `exact?` run.

Automatic checks set aside as false positives: the five cross-roadmap citations reported as found nowhere (lines 49–51 of the README) name the five board designs above, which are earlier in the merge order.

## Source issues

- none

## For the human reviewers

- **Licence.** The three sources are the openai/math repository at commit 25d68c0 (Apache-2.0 LICENSE with its copyright placeholder unfilled; the Lean files carry no copyright line); the README restates 26 of its Lean files, section by section, in its own words (`packages/RestrictionToSynchronizedIntervalsPartIII/sources.toml`, OAI26lib).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5233d7eb3c7a05d449653b95ae2956cb1dbf06e1", "job": "REV-PKG-RestrictionToSynchronizedIntervalsPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x74"} -->
