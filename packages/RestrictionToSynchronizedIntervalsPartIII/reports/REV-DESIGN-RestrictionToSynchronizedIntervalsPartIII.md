<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47348#issuecomment-8108945906 -->
Review (claude) of 7132523

Verdict: accepted

**Source independence:** 13 passages compared with 3 sources (the five items of "What the manuscripts state" against OAI26TSF Lemma 17.11, Theorem 17.15 and its proof, Definition 17.16, Theorem 17.17 and OAI26BSD Definition 3.62; eight proof plans and remarks against the docstrings of ER/Dense Catalyst, Race, Layout, Polar, Seam, Shrink, Marquee, Dial), none copied, longest shared run ten words (C03); largest share OAI26lib, 19 of 27 locators (OAI26TSF 6, OAI26BSD 2); contents compared with OAI26lib, which is a folder of files with no table of contents, and with OAI26TSF §17 (subsections 17.1–17.4): independent. The order 1.1 → 1.2 → 1.4 → 1.5 → 2.8 → 2.9 → 2.10 → 2.11 → 4.15 → 5.16 → 5.17 → 5.18 is forced by the *Needs:* lines; 1.6, 1.7, Layer 3 and 4.14 are placed by subject, and the manuscript's 17.1 and 17.2 have no layer here.

**Research link:** Layers 1–5 restate the proof, in the formal library OAI26lib, of the matrix-invariance and synchronization step that OAI26TSF §17 (OpenAI 2026, Theorems 17.15 and 17.17(i)) uses toward finiteness of Tate–Shafarevich groups, and that the collection’s formal proofs on elliptic L-functions use; rests on the README’s Summary and OAI26TSF §17 as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for OAI26lib (openai/math, unrefereed; the four headlines are its rank_affine, vanish, Loaded.store_all, length and full, opened). Field: mathematics (linear algebra over nonstandard length categories, for arithmetic). 0.20, 1.5(c), 4.14(e), 4.15(f) are the design's generalisations.

**Summary.** The design is accepted: no finding. Every statement of the fifteen sampled sections agrees with the declaration its locator names in the formal library, the routes and Checks I recomputed hold, the one planned statement (0.20) is true and correctly placed, and the filed text is carried without departure. There are four small corrections (a Check labelled with the wrong calculus, an ambiguous remark on a junk value, one clause worded close to a manuscript, a sentence on who owns pocket scales) and two format notes, none blocking.

## C01 — The Check "Equality" of 0.20 names the field calculus of K^N, but its numbers are those of the field calculus of K in arity N

A reader who takes the label literally gets other values than the Check prints. In DimensionModulesAndDefinableSubspaces (Conventions, "Test calculi") the field calculus of K^n has the subspaces of (K^n)^ι as objects of arity ι and matrices over K indexed by the arities. The matrices B = 1 and A = −diag(c_1, …, c_N) are N × N, so the Check lives in arity N. In the field calculus of K^N that gives val₀(B⊤) = N² and val₀(P_i⊤) = N(N − 1); the Check prints (N − 1)·val₀(B⊤) = (N − 1)N and Σ_i (N − 1), which are the values in the field calculus of K (n = 1) at arity N, where val₀(E⊤) = rank E, as the route of 0.20(b) says. The inequality is an equality in both, so nothing stated is false.

Smallest change, in the first Check of 0.20 (line 104): "In the field calculus of K, at arity N, take B = 1 and …". The Examples line of Layer 0 (line 114) reads better as "The field calculus of K, with pencils A + c_iB of N × N matrices".

## C02 — The junk-value remark on den(b, n, d) is true only if n − 2 and n − 3 are truncated subtractions, which the text does not say

In the Conventions, under "Junk values" (line 73), den(b, n, d) is said to be "positive only for n ≥ 4 and b + 20d > 0". Section 2.11 defines den(b, n, d) = (n − 2)(n − 3)(b + 20d) and divides an element of R_G by it. The library computes den in an ordered field (ER/Dense/Race.lean, den, applied to residues), where den(100, 0, 0) = (−2)(−3)·100 = 600 > 0 and den(100, 1, 0) = 200 > 0, so with that reading the remark fails at n = 0 and n = 1. With subtraction truncated in ℕˢ it holds. The two readings agree for n ≥ 3, and merit is only ever taken on good states, where n ≥ b_k ≥ 100, so no statement depends on the choice.

Smallest change: say where den is computed, for instance "den(b, n, d) of 2.11 is computed in R_G; it vanishes at n = 2 and n = 3, and the routes use it only for b, n ≥ 100, where it is positive".

## C03 — The first clause of item 1 of "What the manuscripts state" shares ten consecutive words with the statement of OAI26TSF Theorem 17.15

Item 1 (line 654) begins "assumes a smaller additive cut for the logarithms of lane counts, containing log G, log b and log H, whose squares lie in the original cut". The theorem's first two sentences (OAI26TSF line 23332, p. 467) have the same ten-word run and the same order of clauses. It is the statement of one hypothesis with a citation beside it, and the rest of the item is the design's own, so I do not hold it; but the filed text had a more distant wording and the README moved closer to the source.

Smallest change, written out: "assumes a second additive cut, inside the original one, that bounds the logarithms of the lane counts, contains log G, log b and log H, and is such that the square of each of its elements lies in the original cut."

## C04 — The paragraph on pocket scales in "Scope and ownership" states an order and a citation that nothing yet records

The paragraph (line 675) says that RestrictionToSynchronizedIntervals "comes later than this roadmap" and "cites" 1.7(d). That roadmap is a board package with a filed text and no design; it is not in the merge order, and its filed text defines pocket scales itself, in its §12(a), with the same condition 1 ≺_v(G) log H. So today the family's texts hold the definition twice, and the sentence reads as a fact about a text that does not exist. Moving the notion down to 1.7(d) is right, since this roadmap may not cite a roadmap outside the merge order, and the definition here agrees with the library's (RC/NSA/Pocket.lean, the class Pocket).

Smallest change: "Pocket scales (1.7(d)) are defined here, once for the family: RestrictionToSynchronizedIntervals, whose text also uses them, is not in the merge order, and takes the definition from 1.7(d) by citation."

## N01 — Three *Needs:* lines reach a notion of their statement only through another section

2.9, 2.10 and 2.11 assume Y torsion-free (1.3) and list 1.4 or 2.10, through which 1.3 is reached; 5.17 defines link with vx of RestrictionSpacesOfStationsPartII §2.7 and reaches it through 5.16. Listing 1.3 (and RestrictionSpacesOfStationsPartII §2.7 in 5.17) directly would let each section be scheduled from its own line.

## N02 — "8 end matrices" in the first Check of 4.15 counts menu entries, not matrices

At e = depth the paddle (e, s, a, r) is M_end(s) or its transpose whatever a is, so the eight entries are four matrices, each listed twice. "8 entries with e = depth (the four matrices M_end(s) and their transposes, each twice)" says it.

## Adversarial table

Values computed by me; "lib" is the declaration opened in OAI26lib at commit 25d68c0.

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 0.20(a) pencil inequality, strict calculus | route recomputed: cY_j = Y_j from rank–nullity and strictness; telescoping k = 1..N−1; N = 1; zero ring | N = 1: 0 ≤ rel(P_1S, X); zero ring: W = 0, both sides 0; telescoped sum (N−1)·rel(ES,X) + rel(W_N,X) ≤ Σ rel(Y_i,X) | holds | none |
| 0.20(b) vector spaces | 320 000 random pairs A, B of sizes ≤ 4 × 4 over 𝔽₂, 𝔽₃, 𝔽₅, 𝔽₇, N ≤ p distinct c_i; A = 0, B = 1, c_1 = 0 | 0 violations, 19 443 equalities with N > 1; A = 0: (N−1)n = (N−1)n | holds, sharp | none |
| 0.20 Check, ℤ/4 | A = 0, B = 1, c = (0, 2), arity one | left 1·val₀(ℤ/4) = 1; right 0 + val₀(2ℤ/4) = 1/2 | fails as the Check says; injectivity needed | none |
| 0.20 Check "Equality" | field calculus of K at arity N; of K^N at arity N | K: (N−1)N = N(N−1); K^N: (N−1)N² = N·N(N−1) | equality in both; printed values are those of K | C01 |
| 1.1(b) insertion bound | I a point; two distinct lines in K², X = 0, r = 2 | point: D(Y,X) ≤ D(Y,X); lines: hypothesis 2 + 0 ≤ 1 + 1, conclusion 2 + 0 ≤ 2 | holds; lib insert agrees | none |
| 1.2(a) prefix bound | route: D(Y_i,X) = D(Y_i,W_s) + D(Y_i⊓W_s,X) for X ≤ W_s; comparison with R = S, f = T, g = P_i | r = D(T(S),X) − n satisfies the hypothesis of 1.1(b) | holds; lib prefixBound agrees | none |
| 1.2(b)–(c) | K², P = diag(0,1), diag(−1,0), diag(5,6), B = id; t_2 the swap | 2·2 = 1 + 1 + 2; swap: z⁻¹(K·(1,0)) = K·(0,1) ≰ K·(1,0) | equality; stability of every subobject needed | none |
| 1.2(d)–(e) | route recomputed: Ax = P_ix − t_i(Bx) ∈ W_s; z(W′_i) = P_i(w(S)) ⊔ z(X) | noise ≤ #I·(D(w(S),S) + D(z(X),X)) | holds; lib eval, roughNoise agree | none |
| 1.4(a)–(b) | fst, snd on K²; p = q = 0, v = id on a line | 2 = 1 + 1; rows 1 + cols 1 = 2 > 0 + 0 + 1 | pair formula holds; compatibility needed | none |
| 1.4(c) pencil inequality (headline) | K³, A = −diag(0,1,2), B = id, t = (0,1,2); Y with id + id = 0, t = (0,2), A = 0, B = id | 2·3 = 6 ≤ 2+2+2 and 2·2 = 4 ≤ 6; torsion: dim Y > 0 = 0 + 0 | holds, sharp; torsion-freeness needed; lib rank_affine agrees | none |
| 1.4(d)–(e) | route: (c_j − r_i)·vx = (u + c_j·v)x; two pencils in k with u′ = u + t_k·p, v′ = v + t_k·q | sum over k of (#I + #J + 1)·z | holds; lib split_affine, compress agree (t legal there, as the convention on legality says) | none |
| 1.5(a)–(c) | A = id_K, B = id_(K²); B = A = id with pre = post = id; K empty, K a point; I = J a point in (b) | 2·1 ≤ 2; 2 > 1; 0 ≤ rank B; rank A ≤ rank B; (b): rank⟨A, A⟩ = rank A | holds; off-diagonal vanishing needed; (c): Q∘B∘P = A^K | none |
| 1.6(b) urn | f ≡ 1, g ≡ n − 1; n = 0, 1, 2 | (n−2)(n+1) = n² − n − 2 ≤ n(n−1), slack 2; n = 0: −2u·f(0) ≤ 0; n = 1: −u(f₀+f₁) ≤ 0 ≤ v·g₀; n = 2: 0 ≤ v(g₀+g₁) | holds; lib urn agrees | none |
| 1.6(c) walks | n = 0 | no step can lower a grade 0, so merit ≤ 0 | holds; lib descend agrees | none |
| 1.7(a) | F(i) = i², n = 2 | i = 0: 2 ≤ 4; i = 1: 6 > 4 | some step, not every step; lib nat_step, slope_sandwich agree | none |
| 1.7(d) pocket scales | (2,3), J empty, I empty; log H moderate with m = ⌈(log H)²⌉ | log 9 = 2·log 3; log 0 = 0 = \|I\|·0; log 1 = 0; 2^m ≥ H^(log 2·log H) | holds; pocket condition needed; lib log_card_fun, pocket_fun, Pocket agree | none |
| 2.8 conventions | A supported at u = (true, false); unfold(F)(3, 4); pack at z = 0, 1 | bit(A,true,s)((false),v) = 1, bit(A,false,s)((true),v) = 0; bit(F(1,2), true, false); V and U | agree with lib bit, unfoldBit, packBit | none |
| 2.9 compression step | l = 1; hypotheses of 1.4(e) at x = i + 1 ≤ m, m + j + 1 ≤ m + n, 0 | 0 ≤ (m+n+1)·z; block pack(x+1) = A_r + t·B_c + x(A + t·B) | holds; lib score_step agrees | none |
| 2.10 | n = 3; shapes of 2n | total = score(0×2) + score(1×1) + score(2×0); 2j × (2n−1−2j) ≥ 2j × 2(n−1−j) | holds; lib total_twice, total_down, total_init agree | none |
| 2.11 vanishing (headline) | peeling at b = 100, d = 0; identity in b, d; shrinking at n = 100, l = 40 000 and l = 1; k = 0 | 4·98·97·120 = 4 562 880, 198·197·100 = 3 900 600, difference 662 280 = 70b² − 382b + 480; (n−1)(n−2)(l−1) − n(n−3)l = 2l − n² + 3n − 2 = 70 298; l = 1: −n(n−3); steps(0) = 100 | margins positive; lib vanish, Ready agree | none |
| den junk value | n = 0, 1 with b = 100, d = 0, field subtraction | 600, 200 | positive there; remark ambiguous | C02 |
| 3.12 | k = 2, m = 12, l = 0; m = k + 1; m = 1 | 24 < 33; k(k+1) = (k+1)k; 0 ≤ loss | margin (k+1−l)(m−1) − (k−l)m = 4k + 3 − (k−l) > 0; lib pick, stable agree | none |
| 3.13(b) | x = 50, k = 0, e = 2; act(5) = 0, x = −7 | B = 16, 50 = 2 + 16·3, children 2, 5, 8, 11 < 32; −7 = 3 + 5·(−2) | child bound x mod 2me + i·⌊x/2me⌋ < 4me; lib nat_stable, stable agree | none |
| 4.14(c)–(e) | entry (i, j) through flip: high(d, point i) = a·high(d+1, i), low kept; two points, μ the swap, ν picking 1 | nonzero only if a = b and high(d+1) agree, value A(s·low(d,i), t·low(d,j)); correct matrix has (1,1) = A(2,1), exchanged reading has (1,1) = A(1,2) | holds over a semiring (one nonzero term per entry); Mathlib lemmas ask `NonAssocSemiring` | none |
| 4.15(e)–(f) (headline) | \|coords\| = 5; M = 1; U a line of K² moved by M | depth 2, 24 entries; strain(1) = 0; strain ≠ 0 | lib Loaded.store_all agrees; route uses only readiness of depth | N02 |
| 5.16 | (a) with F(i) = −dim move(i)(U); U = ⊥ | W·dim V(1) ≤ W·(F(i+1) − F(i)) ≤ dim U; spread ⊥ = ⊥ | holds; lib lower, digits_fill, Canopy agree | none |
| 5.17 Check | n = 10 | logUnit = ⌊14.43⌋ = 14, base = 16384, logSize = 14·0.6931/10 = 0.9704 | within 1/n below 1 | none |
| 5.18(b) exact length (headline) | lag on tips; x = 1/3; U = ⊥ | lag ∈ [−dim U, dim U]; lag(0) = 2·lag(0) = 0; 3·lag(1/3) = lag(1) = 0; 0 = res(x)·0 | holds; lib lag_add, no_lag_tip, length, splice agree | none |
| 5.18(c)–(d) dial (headline) | n = 10, j = 4; loft = 3, 2.5; logUnit = 14, W = 3 | notch = 2^(16 mod 14) = 4, 65536 = 16384·4; ports 11 ∈ [11, 12], 9 ∈ [8.25, 9.25]; 42 ≤ 64, 42 > 32 | holds; lib ports_bounds, notch_decomp, Dial, full agree | none |

## Supplier citations and gates

Dependency check, on the design as it stands:

```
candidate: RestrictionToSynchronizedIntervalsPartIII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartIII (the intake inserts it when its design is accepted)
depcheck: 165 roadmaps, 941 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check: 64 lines, all of the form `UNRESOLVED: … <supplier> §x.y: no roadmap has that name`, for HyperfiniteLengthCategories (10), HyperfiniteLengthCategoriesPartII (19), HyperfiniteLengthCategoriesPartIII (32) and VerticalFluxReduction (3); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The citations of the seven suppliers that are open pull requests (DimensionModulesAndDefinableSubspaces, ExtractionOfGaussianFlags, RestrictionSpacesOfStations and its Parts II and III, InterpolationAtRetainedPlacesPartII and PartIII) were read by the check at their heads and resolve.

The four suppliers of the 64 lines are accepted designs on the board, earlier in the merge order, whose text is in neither the content repository nor a pull request. I resolved their citations by hand in `packages/<Name>/design/README.md`: every cited id is a heading there (HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8, 4.9, 4.11; PartII §§1.1, 1.2, 2.6, 2.7, 3.8, 4.12, 4.13; PartIII §§2.4, 2.7, 2.8, 3.9, 3.12–3.14, 4.15–4.17, 5.18, 2.22; VerticalFluxReduction §§0.15, 1.1, 2.3, 4.10), and each states what is used. In particular: PartII §4.13(d) has the exact form of telescoping used in 1.1(b); PartII §1.2(e) the testability criterion of 1.7(c)–(d); PartIII §3.14(b) the comparison of leakage used in 1.2(a), with the hypotheses U ≤ f(R), g(R) ≤ P that the route supplies; PartIII §4.17(e) the bound D(W, ⋀U) ≤ Σ D(W, U_i) of 1.2(e); VerticalFluxReduction §1.1(b) the ring homomorphism scalar and constancy; §0.15 says it belongs in DimensionModulesAndDefinableSubspaces §4.6 as clause (f), so (g) is free.

At the open heads: DimensionModulesAndDefinableSubspaces §§1.1 (P1, P6, hom a submodule), 2.1 (strictness), 2.4(c)–(e), 3.1, 3.4(a)–(c), 4.1(a)–(b), 4.6(b) with its sentence that (b) needs only the least subspace; ExtractionOfGaussianFlags §1.1(a)–(b), with entry(f)(j, i) = eval_j∘f∘single_i, target index first, as the convention here; RestrictionSpacesOfStations §§1.3, 1.7(c) (lanes "of any size", which bears out the third Check of 4.15), 3.13(b), 5.19(a); PartII §§1.1, 1.2(a)–(c), 1.3(a), 1.4, 2.7, 3.8 with clauses (2), (6), (9); PartIII §§1.3(c), 2.7(a)–(c), 2.10; InterpolationAtRetainedPlacesPartII §1.9 (the five clauses of Canopy, as in the library's structure); PartIII §1.1(b)–(c).

The planned statement `pencils-in-strict-calculi` has this roadmap as supplier, because DimensionModulesAndDefinableSubspaces is still a pull request; the README states it in a section of its own (0.20) that says where it belongs, and lists it so under that supplier in the contracts. It is general (a commutative ring, any strict calculus with a least subspace), true (table above), and stated nowhere else: no roadmap on main or at an open head has a pencil inequality, and the pinned Mathlib has no rank bound for A + c·B.

Mathlib names opened at the pin: `PEquiv` (Mathlib/Basic/PEquiv.lean), `PEquiv.toMatrix`, `PEquiv.toMatrix_mul_apply`, `PEquiv.mul_toMatrix_apply` (both under `NonAssocSemiring`), `PEquiv.toMatrix_symm` (Mathlib/Data/Matrix/PEquiv.lean); `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self` (Mathlib/Data/Nat/Log.lean); `LinearMap.finrank_range_add_finrank_ker` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean); `Module.IsTorsionFree` (Mathlib/Algebra/Module/Torsion/Free.lean); `Finset.sum_range_succ`, `Finset.sum_range_succ'` (additive forms in Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean). Neither pinned library has length categories at a scale or strict calculi, as the Conventions say.

Overlap check: read RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII, InterpolationAtRetainedPlacesPartIII (sections cited and scope) and searched InterpolationAtRetainedPlacesPartIV with every open head and main for pencils, marquees, paddles, runners, the urn inequality, turnstiles and pocket scales; nothing shared. Pocket scales: owner this roadmap (1.7(d)); the board package RestrictionToSynchronizedIntervals, not yet designed, also defines them in its filed text (C04).

Source independence: 13 passages compared with 3 sources (the five items of "What the manuscripts state" against OAI26TSF Lemma 17.11, Theorem 17.15 and its proof, Definition 17.16, Theorem 17.17 and OAI26BSD Definition 3.62; eight proof plans and remarks against the docstrings of ER/Dense Catalyst, Race, Layout, Polar, Seam, Shrink, Marquee, Dial), none copied, longest shared run ten words (C03); largest share OAI26lib, 19 of 27 locators (OAI26TSF 6, OAI26BSD 2); contents compared with OAI26lib, which is a folder of files with no table of contents, and with OAI26TSF §17 (subsections 17.1–17.4): independent. The order 1.1 → 1.2 → 1.4 → 1.5 → 2.8 → 2.9 → 2.10 → 2.11 → 4.15 → 5.16 → 5.17 → 5.18 is forced by the *Needs:* lines; 1.6, 1.7, Layer 3 and 4.14 are placed by subject, and the manuscript's 17.1 and 17.2 have no layer here.

Research link: Layers 1–5 restate the proof, in the formal library OAI26lib, of the matrix-invariance and synchronization step that OAI26TSF §17 (OpenAI 2026, Theorems 17.15 and 17.17(i)) uses toward finiteness of Tate–Shafarevich groups, and that the collection’s formal proofs on elliptic L-functions use; rests on the README’s Summary and OAI26TSF §17 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for OAI26lib (openai/math, unrefereed; the four headlines are its rank_affine, vanish, Loaded.store_all, length and full, opened). Field: mathematics (linear algebra over nonstandard length categories, for arithmetic). 0.20, 1.5(c), 4.14(e), 4.15(f) are the design's generalisations.

## Verified sound

- **Sample (15 sections).** 0.20 is written in the design and was checked as mathematics. For 1.1, 1.2, 1.4, 1.5, 1.6, 1.7, 2.8, 2.9, 2.10, 2.11, 4.14, 4.15, 5.16 and 5.18 I opened every file the Locator names and compared hypotheses and conclusions with the declarations: Down/Pencil (insert, prefixBound, leading, diff_affine, eval, roughNoise), Dense/Catalyst, Split, Fringe, Interval, Path, Shrink, Fold, Sweep, Race, Layout, Paddle, Marquee, Canopy, Uri, Seam, Dial, and RankCircuits LocalNat, Local, Range, Pouch, Pocket. All agree, including which families must be legal, which index types must be nonempty, and the constants (samples 4k + 4, base 100(k + 1), ports ⌈loft²⌉ + 2). Beyond the sample I read Torsion, Polar, Turnstile and Cursor for 1.3, 3.12, 3.13 and 5.17; they agree.
- **Names.** All 335 declaration names in the 19 Locator lines exist in the files named (checked mechanically, then by reading for the sample). No file contains `sorry` or an axiom.
- **Manuscript locators.** OAI26TSF §17 on p. 455 (line 22745), Lemma 17.11 on p. 463 (line 23137), Theorem 17.15 on p. 467 (line 23332), the substitution estimate on pp. 468–469 (lines 23379–23440), Definition 17.16 and Theorem 17.17 on p. 472 (lines 23569, 23584), parts (ii) and (iii) with the titles the README gives; OAI26BSD Definition 3.62 on p. 85 (line 4166), |AU| − |U ∩ AU|. Printed page numbers read from the running heads.
- **Routes.** Recomputed in full: 0.20(a), 1.1(b), 1.2(a)–(e), 1.4(c)–(e), 1.5(b) rows and (c), 1.6(b), 2.9, 2.10(a)–(b), the two margins of 2.11, 3.12(a)–(b), the split bound of 3.13(b), 4.14(c), 5.16(a)–(b) and the lag argument of 5.18(b).
- **Principles.** No algorithm, no copied passage, no upward supply, no re-planned roadmap; the general clauses 1.5(c), 4.14(e) and 4.15(f) stand beside the filed ones, and 4.15(f) rightly asks internal finiteness and not smallness. A design has no Lean file: nothing was elaborated, and this lane does not elaborate. The Conventions plan a file stating 4.14(e) and 0.20(b) and naming the rest as not statable; both are statable against Mathlib alone, and the carriers of the rest are in neither pinned library.
- Downstream use: the dial theorem 5.18(d), 9 clauses: plain plates → RestrictionSpacesOfStationsPartII §2.7; marquee → 5.16 (roomy: RestrictionSpacesOfStations §1.7(c); grid action: RestrictionSpacesOfStationsPartIII §2.7(c); canopy: InterpolationAtRetainedPlacesPartII §1.9; table clause: InterpolationAtRetainedPlacesPartIII §1.1); section page → RestrictionSpacesOfStationsPartII §3.8; U ∈ Sub V(1) → RestrictionSpacesOfStationsPartII §1.4(b); the dial at k → 5.18(d) with logUnit (InterpolationAtRetainedPlacesPartII §1.9), fork-ready 3.12(b), depth 4.15(a), ready 2.11; notch maps → 5.18(c) with natMat and vx (RestrictionSpacesOfStationsPartII §§1.2, 2.7); ports and cue → 5.18(c) with loft (RestrictionSpacesOfStationsPartII §1.1); ad(e) → 5.18(c), 4.15(a), strut (RestrictionSpacesOfStationsPartIII §2.7(b)); full → 5.18(b), 4.15(c), 5.16(c).
- Downstream use: exact length and splice 5.18(b), 6 clauses: full U → 5.18(b); reach → 5.18 with restrict (RestrictionSpacesOfStationsPartIII §2.10); width → RestrictionSpacesOfStationsPartII §1.1; res and dim → HyperfiniteLengthCategoriesPartII §2.6, HyperfiniteLengthCategoriesPartIII §3.9(c); link → 5.17(b); x + y =ₐ w at v(sharp) → HyperfiniteLengthCategoriesPartII §1.1, RestrictionSpacesOfStations §1.7(c).
- Downstream use: the pencil inequality 1.4(c), 6 clauses: length category at G → HyperfiniteLengthCategoriesPartIII §2.4; torsion-free Y → 1.3(b); nonempty G-small I → HyperfiniteLengthCategoriesPartII §2.7(d); injective t : I → Z_G → VerticalFluxReduction §1.1; legal family p_i = A + t_i·B → HyperfiniteLengthCategories §4.9, 1.3(a); rank and Σ → HyperfiniteLengthCategoriesPartIII §3.12(b), HyperfiniteLengthCategoriesPartII §4.12(b).
- Filed text: 19 sections compared, with the paragraphs Scope, Statuses, Owned elsewhere and Conventions of board issue 42329; departures: none. The addition filed in §2 is 0.20, a section of this roadmap that names its place, as the rule for a supplier still in a pull request asks; the citation "Part I §12(a)" of §7(d) is carried as the definition in 1.7(d), that roadmap being outside the merge order, and the design's report records the move; the constants base and width of §11 are b_k and w_k; statuses (T1, proved in the collection's Lean development) are carried as filed and the files bear them out; the end goal opens the Summary.

## Not verifiable

- The remark that res sends non-moderate elements to 0 (Conventions, junk values) rests on HyperfiniteLengthCategoriesPartII §2.6, which I did not open at that clause.
- The short-number tables of the Conventions for the family's suppliers were checked for the existence of every id they name, not row by row against the family's other filed texts.
- Automatic checks set aside as false positives: the 64 unresolved citations of the section check, all of the four suppliers whose accepted designs are on the board and in no pull request; resolved by hand as recorded above. The four citations a resolver could not find are the same suppliers.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7132523604d12c6b226efecbf30d459988f9d0f4", "job": "REV-DESIGN-RestrictionToSynchronizedIntervalsPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
