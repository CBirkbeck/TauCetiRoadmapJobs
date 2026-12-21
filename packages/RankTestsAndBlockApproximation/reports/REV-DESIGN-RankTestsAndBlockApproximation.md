<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40659#issuecomment-7898090273 -->
Review (claude) of 25fd8e4

Verdict: needs_changes

**Source independence:** 12 passages compared with 2 sources (module and declaration docstrings of Approx, Gate, Border, Strip, Cut, Observe, Theorem and Test of OAI26lib; Definitions 2.3, 2.5 and Theorem 2.7 of OAI26TCD), none shared; largest share OAI26lib, 34 of 36 sections' locators; contents compared with OAI26lib's module list: independent (36 sections against 27 modules in 4 folders, Layers 2 and 6 each join modules of two folders, 1.5, 1.6 and 8.3 have no module, and the order is forced by the needs of 2.2, 6.1, 7.3 and 8.7).

**Research link:** the rank-test obstruction is Part I of the OpenAI preprint on the Tate conjecture for divisors (2026), whose Theorem 2.7 is the manuscript form of 7.3; the library's class `Coding.Theorem`, the conclusion of 8.7(b), is an input of its surface file Assembly/TateSurface.lean. Rests on the README's comparison paragraph and on OAI26lib and OAI26TCD as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for openai/math, folder RankTests, which carries all four headlines in prime characteristic. Field: mathematics (linear algebra, tensor prices). The characteristic-0 and general-abelian-group forms are the README's extensions, with full routes.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Section 3.1 defines and proves, as this roadmap's own, the arrow extension and its presentation theorem, which the pinned Tau Ceti already has for every quiver

   An implementer who follows 3.1 would build a second copy of an existing library object, and the Scope paragraph tells the reader that nobody states it yet. The definition of `E_c` (spaces `U_i × V_i`, arrow maps `(u, v) ↦ (U_α(u) + c_α(v), V_α(v))`) is `TauCeti.QuiverRep.arrowExtension` in `TauCeti/RepresentationTheory/Quiver/Representation/ArrowExtension/Basic.lean`, stated for an arbitrary quiver over a field with no finiteness; its inclusion, projection and short exactness are `arrowExtensionInl`, `arrowExtensionSnd` and `arrowExtensionComplex_shortExact` in the same file. Clause (c), that every short exact sequence is isomorphic to some `E_c` by an isomorphism fixing both ends, is `TauCeti.QuiverRep.exists_arrowExtension_iso_fixing_ends` in `ArrowExtension/Classification.lean`. QuiverRepresentations §4.1 on main already cites this object ("the pinned arrow extension with corner c", "the pinned classification of extensions with fixed end terms"), so the sentence in 3.1 and in Scope that the statement "belongs with QuiverRepresentations Layer 4, beside §4.1 … it is stated here in that generality" describes something that is already there. What the library does not have, as far as a search of those two files shows, is clause (a), the isomorphism `E_(x·c) ≅ E_c` for `x ≠ 0` (it does not fix the ends, so it is not an instance of the classification), and the reading for tuples.

   The smallest change: in 3.1 take `E_c` and clause (c) from the two declarations above (they go on the `*Needs:*` line and under "From Tau Ceti", in place of `LinearMap.exists_rightInverse_of_surjective`, which only the removed route used), keep (a), (b) and the statement for tuples as this roadmap's targets, and in Scope replace the ownership bullet for 3.1 by "the scaling isomorphism `E_(x·c) ≅ E_c` and the resulting punctured line through an extension". The Check with `J_2` then tests exactly what remains: `E_x ≅ J_2` for `x ≠ 0` and `E_0` of rank 0.

2. **F02** (P2) The Check "a non-invariant subspace" of 1.2 is false for m = 2

   The Check is the only witness that the subspace S of a nearness need not be invariant, and it is stated for every m ≥ 2. For m = 2 the span of all basis vectors except `e_(m−1) = e_1` is the line through `e_2`, and `J_2 e_2 = 0` lies in it: the span is invariant, and the vector `e_(m−2) = e_0` that the Check says is sent out of it does not exist. For m = 3 the claim holds: the span of `e_1, e_3` contains `e_1` and `J_3 e_1 = e_2` is outside it. The nearness itself is right for every m ≥ 2 (the two operators differ only at `e_(m−1)`, and `m ≤ (m − 1) + m·(1/m)`).

   The smallest change: state the Check for m ≥ 3 (line 76). `J_2`, which 1.3, 3.1 and 3.2 use, is defined by the same sentence, so keep "m ≥ 2" in the definition of `J_m` and put "for m ≥ 3" on the non-invariance clause.

**Summary.** The design is mathematically sound where I recomputed it: all fifteen sampled targets, the four headline theorems and their routes hold on the instances tried, every sampled locator is where the README says it is, and both supplier roadmaps state what is used. Changes are needed on two points: section 3.1 plans, as this roadmap's own, a construction and a theorem that the pinned Tau Ceti already has, and one Check of 1.2 asserts something false at the smallest value of its parameter. There are five small corrections and two format notes, none blocking.

## C01 — Section 1.5 is a general statement on the subject of AsymptoticSpectra, which is on main, yet it is planned here with the sentence "belongs with AsymptoticSpectra Layer 3"

The rank of a Kronecker product and of a block sum of a finite family is not special to this roadmap, and AsymptoticSpectra is an active roadmap on main whose §3.2 proves the two-matrix cases inside a route. Neither pinned library states the family form (I found no declaration of the rank of `Matrix.kronecker`, `Matrix.kroneckerPi` or `Matrix.blockDiagonal` in Mathlib or Tau Ceti; Tau Ceti has only `Matrix.rank_fromBlocks_zero₁₂_zero₂₁`), so nothing is duplicated. At the package stage this unit would be written as an addition at the end of AsymptoticSpectra Layer 3 (after §3.3, with the next free id there) and cited from 1.5's consumers as `AsymptoticSpectra §<id>`; the statement and route as written carry over unchanged. If it stays here, the sentence "belongs with" and the matching Scope bullet should say why.

## C02 — The Downstream consumers paragraph describes two roadmaps' texts that cannot be read anywhere

RankTestsAndBlockApproximationPartII is neither on main, nor an open pull request, nor a package on the board, so the sentence that it "refers to the parts of this roadmap as R1–R11", with the map that follows, describes filing labels that no published text carries; a reader a year from now cannot resolve them. DivisorClassesOnSurfacesOverFiniteFields exists on the board without a README, so its "provenance paragraph" cannot be checked either. Would you say that the extraction from codes is outside this roadmap and planned as a Part II that would use 1.1–1.3, drop the R1–R11 map, and for the second consumer say only what it could cite (7.3 and 8.7, conditionally on the recipe exclusion in prime characteristic)? The Scope line "It is a Part II of this roadmap" changes with it.

## C03 — The locator of 4.2 attributes the library's `Layout` to the RankTests folder

"RankTests' Layout" sends a reader to a folder that does not define it. Rectangles/Market.lean imports only SpectralPrices/Spec.lean and NumberTheory/Transcendence/Tensor/Dual/Symmetric.lean and opens the namespace `OAI.NumberTheory.Transcendence.Tensor` (OAI26lib, Market.lean lines 7–8 and 23); `Layout` is the library's NumberTheory/Transcendence/Tensor/Layout.lean. Cite that module.

## C04 — The fourth headline of the Summary can be read as a stronger statement than 8.7(b)

"No detector works at arbitrarily large n" reads either as "there are arbitrarily large n at which no detector works", which is 8.7(b), or as "detectors fail from some n on", which 8.7 does not prove (its (a) covers large primes n only). The layer is precise; the Summary sentence should say "for every n₀ there is n ≥ n₀ (every sufficiently large prime) at which no working detector exists".

## C05 — Four `*Needs:*` lines omit a section that the statement or the route uses directly

5.2(i) uses the tree bound of 4.1; the statement of 6.1(d) quantifies over the strips of 5.1; the definition in 6.2 uses the shear of 5.3, and 6.2(a) and (c) use Euc(k) of 4.1. Each is reached through a listed section (4.3, 5.2, 5.4), so no order changes, but an implementer who proves 5.4 or 5.2 another way would not see the edge. Add 4.1 to 5.2, 5.1 to 6.1, and 4.1 and 5.3 to 6.2.

## N01 — 8.1 defines `rank_D` as a dimension without saying that C is finite-dimensional; the "full test" Check and 8.2's score bound use it. One clause ("C finite-dimensional over k, as in 8.6–8.7") settles it; likewise "J finite-dimensional" in 8.5(v), as the library has it.

## N02 — In 6.2(c), "some infinite extension field K of k satisfies Euc(K), for instance K = k(X)" can be read as asserting Euc(k(X)); "for instance K = k(X) when that field satisfies Euc" removes the doubt (7.3's last sentence already says it this way).

## Questions for the author

- Conventions, "Formal statements": the claim that neither library has the grouping of SpectralPointsOfPlacedTensors §1.1 is taken from that roadmap's own Conventions; I did not search Tau Ceti's coordinate-tensor files for it. Is it still so at the pin?

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 Check, non-invariant subspace | m = 2, m = 3 | m = 2: span = ⟨e_2⟩, J_2 e_2 = 0 ∈ span (invariant); m = 3: J_3 e_1 = e_2 ∉ ⟨e_1, e_3⟩; nearness: 2 ≤ 1 + 2·½, 3 ≤ 2 + 3·⅓ | false at m = 2 | R02 |
| 1.3 rules; e ≥ 0 when dim > 0; Check without rule 5 | empty family; zero operator on k² over {J_2} | zero tuple approximable at e = −1; rank of copies of 0 is 0, rank of (J_2)^m is m = dim/2 > 0 | holds | none |
| 1.7 lightness (sampled) | constant letters; `1_r ⊗ G`; n = 0 | size #M ≤ n^K₀, error 0 ≤ n^(−30); r copies of one template of dim b; library `Light` has `1/(n:ℝ)^30`, one `σ : k ≃+* k`, one catalogue (Theorem.lean lines 42–44) | holds, matches source | none |
| 2.1 gates, runs, size (sampled) | two cells, #W = 3, dims 1, 2; identity program | 3 + 6 + 6 + 12 = 27 = 3·3²; ∗-gate gives δ_xy; library `Circuit.size`: `card W * L.size ^ card C` (Gate.lean lines 105–106) | holds | none |
| 2.3(a), (b) | A = ∅; W = ∅ with A ≠ ∅; M = ∅ | both sides 1; both sides 0; 0 against empty product 1 (hypothesis M ≠ ∅ needed, stated); twist: G(c·v) = σ(σ⁻¹(c)·g(σ⁻¹v)) = c·G(v) | holds | none |
| 3.1 (sampled) | one loop, U = V = k, c = 1; map (u, v) ↦ (xu, v) | intertwines E_c with E_(xc): (x(u_α + c v), v_α) both sides; E_1 = J_2 rank 1, E_0 rank 0 | holds; (c) and E_c already in Tau Ceti | R01 |
| 3.3 (sampled) | each of the five rules; e < 0; zero operator over {J_2} | template: depth 0, error 0; near: directions conjugated by f, same S; split: depth m + 1 by 3.1; zero tuple at depth 0 since 0 ≤ 0 + e·0; library `App.stable` (Border.lean line 137) | holds | none |
| 3.4 packing | d ≤ 3s; s = 1, d = 10; general d > 3s | r = 10, dim t = 2 ≤ 3, r·dim t = 20 ≤ 20; dim t < s(2 + 1/r) ≤ 3s, r·dim t ≤ d + rs ≤ 2d; error factors through dim P − dim S ≤ δd | holds | none |
| 4.2 cost (sampled) | A = 0; X = ∅; s ≠ t at distance 0; all-ones 2 × 2 | 0; zero tensor, 0; 0·log₂ rank = 0 (supplier 5.1 degenerate Check); log₂ 1 = 0 against wrong model 2 | holds | C03 (locator) |
| 4.3 (a)–(h) (sampled) | zero terms in (b); AB = 0 in (c); X = ∅ in (g); s = t | max(0, c) + δ ≥ c; 0 ≤ sum; left 0, right d·bits Y > 0 (non-example as stated); both 0; supplier 4.4 with m = 2 gives δ·log₂ 2 = δ | holds | none |
| 5.1 strips (sampled) | bits B = 4000; bits B < 1000 | (a − b)² = ¼; no strip (needs (a − b)² > 1); identity excess 3 bits A + 3 bits B − 3(…) = 0 | holds | none |
| 5.2 (i)–(vii) (sampled) | constants; rank 0 in (iv); M = 0 in (vi) | 1 + 3 + √10 = 7.162 < 10; (ii) total bits X + (2 + (a−c)²)bits A + (2 + (b−c)²)bits B, minus 3(…) as stated; (iii) (a−b)²·bits B/1000 = 1; (iv) −2000 + 1000 = −1000; (v) max(0, b₀) + 10; (vi) both −3(…) ≤ 0 | holds, matches Strip.lean | C05 (Needs) |
| 5.3 shear identity | G = ℤ/2, ℤ/3; integer matrices | (0,1) → (0,1) → (1,1) → (1,0); (0,1) → (0,1) → (2,1) → (2,0) = (−1, 0); [[1,0],[1,1]]·[[1,−1],[0,1]]·[[1,0],[1,1]] = [[0,−1],[1,0]]; ν∘bk∘ν(x, y) = (x − y, y) | holds for every abelian G | none |
| 5.4 no cheap shear (sampled) | bits G = 1000; strips (0,3,d₀,0), (3,6,0,d₀), (6,9,d₀,0) | upper 75 + 18·1000 = 18075; exact 2·√82·1000 = 18110.8; (9 + y/20)² ≤ 81 + y for y ≤ 40; swap legs: d(a, v) = d(b, u) = √(81 + d₀²) | holds, matches `shear_hard` | none |
| 6.1 recipes (sampled) | empty list; ℓ = 0 in (b); step 1 constants | 1_(A×B), excess 0; F·R = 1 gives difference 0; 1 + 3 + 10 = 14 ≤ 15; ℓ·p·#B ≤ τ·#A·#B without sign assumption on δ; bits([r] × [b]) ≤ 1 + bits A | holds, matches `recipe_app` | C05 (Needs) |
| 6.2 recipe exclusion (headline) | one-stage recipe J = G, R = 1; bits G < 1585 | stage = 1_S ⊗ sh exactly, rank of difference 0, so the projections tuple is not approximable at δ ≤ τ; no w ≥ 1 below 1000·log₂ 3; (a): 15 → 25 by repair, then 5.4 | holds; char 0 by supplier §9.3(b) | N02 |
| 6.3 messages (sampled) | perfect reader; defect algebra | (0, 0); 1⊗BB′ − AA′(R′R ⊗ 1) = E(1 ⊗ B′) + A E′(R ⊗ 1); stage defect b + (#J − 1)e ≤ b + #J·e; total #G·τ·#S·#G = τ·#S·#G² | holds, matches `no_letters` | none |
| 7.1–7.3 testers (headline) | n = 2 counts; α = 0, α = 1; R = ∅ | 16 + 32 = 48 = 3·2⁴; sum over a slope = val x(p) − val j; α = 0: n^(−4) ≤ 2^(−2000) so n ≥ 2^500; α = 1: n⁴·2^n > τ; parameters of 6.3 equal the five largeness inequalities term by term | holds | none |
| 8.2 vaults, words, detectors (sampled) | e = 1, e = 0; constant word; score bound | all N allowed; N = N⁺ = 0; row sum n²z = 0 iff z = 0; δ ≤ #Row·(dim C)^(q+1); fields agree with `Vault`, `Good`, `Correct`, `Gap`, `Works` (Theorem.lean lines 48–127) | holds, matches source | N01 |
| 8.3 base change (sampled) | K = k; full test | identity; (dim_K K ⊗ C)^(q+1) = (dim C)^(q+1); injectivity on N, inclusions, invertibility and finrank pass by flatness and `Module.finrank_baseChange` | holds (no library counterpart, route complete) | none |
| 8.4 observation (sampled) | A = k; A = ℂ over ℝ, I = ℝ(1, 0), n = 1; H = 0 | p sees I iff injective on I; real form on ℂ × 0 has a kernel vector z ≠ 0, (z, 0) linked with (1, 0); p = 0 works | holds, matches `observe` | none |
| 8.5 cuts (sampled) | h = 0; dim X = dim Y; dim X < dim Y − h | Ω on the zero space; kernel of p∘σ on X ≥ h; dim ker + max(0, dim Y − dim X) ≥ h in every case | holds, matches `cut`, `cuts.high`, `cuts.low` | N01 |
| 8.6(b), 8.7 detector exclusion (headline) | q = 0, #Col = 1, C = k; ε = ½ product | b(D) = 5; (½ + ε)² − ¼ = ε + ε² ≤ 4ε; kernel n^(−20)·b·#I^(q+1) ≤ n^(−10)·h; charged ≤ 1 − δ/b; h ≤ n^(1 + K₀(q+1)) | holds | C04 (Summary wording) |
| Summary, normal form (headline) | against 3.3 and 3.5 | 3.4: b ≤ 3s ("three times the repertoire size"), error through p ≤ δ·#A coordinates; 𝔽₂: L = 1_2, D = diag(1, 0), rank(L + D) = 1, rank L = 2, so the line hypothesis can fail | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | SpectralPointsOfPlacedTensors §4.3 | yes, open new-folder pull request | yes: label and wire values, diameter and tree bounds, price 0 at one party | |
| 4.1 | SpectralPointsOfPlacedTensors §5.1 | yes | yes: price systems, (ii) wire = distance, laws with trees anywhere in X | Check also uses the Checks of §5.1 and §5.3 |
| 4.2 | SpectralPointsOfPlacedTensors §1.3 | yes | yes: placed tensors, grouping, products | |
| 4.2 | SpectralPointsOfPlacedTensors §4.1 | yes | yes: nonnegative, constant on ≈-classes | |
| 4.2 | SpectralPointsOfPlacedTensors §5.1 | yes | yes: price of a placed tensor, 0 at zero tensors | |
| 4.3 | SpectralPointsOfPlacedTensors §1.3 | yes | yes: product groups to ⊗; wire of two legs (Checks) | |
| 4.3 | SpectralPointsOfPlacedTensors §1.4 | yes | yes: (a) contraction at one party is a restriction | |
| 4.3 | SpectralPointsOfPlacedTensors §4.1 | yes | yes: monotone, additive on nonzero tensors | |
| 4.3 | SpectralPointsOfPlacedTensors §4.4 | yes | yes: max + δ(S)·log₂ m, with m = 2 | case δ(S) = 0 covered by "zero otherwise" |
| 4.3 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | |
| 4.4 | SpectralPointsOfPlacedTensors §3.1 | yes | yes: (d) curve lemma, K infinite | |
| 4.4 | SpectralPointsOfPlacedTensors §4.5 | yes | yes: closure at a fixed placement | |
| 4.4 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | |
| 6.2 | ArithmeticTensorPricesPartII §9.3(b) | yes, open new-folder pull request | yes: a price system on ℝ² over every field of characteristic 0 with Euclidean wires | "Not claimed" there in positive characteristic, as this README says |

Both suppliers are earlier in the merge order. Mentions in prose that are not supplies were resolved as well: AsymptoticSpectra §3.2 (route proves the two-matrix rank lemmas), QuiverRepresentations §§1.1 and 4.1, ElementarySubgroupsOfChevalleyGroups §0.3 (first Check has `[[0, 1], [−1, 0]]`, the transpose), CocliquesColouringsAndTheta §6.2 (inequality), SchurWeyl Layer 10, StronglyRegularGraphsAndDesigns Layer 5, ArithmeticTensorPricesPartII §8.4 (dual-test prices; its (d) is the library's notion in characteristic 0).

Dependency check output: `candidate: RankTestsAndBlockApproximation is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII` and `depcheck: 55 roadmaps, 188 edges, 0 problem(s)`. No UPWARD or CYCLE line.

Section check output: 14 lines of the form `UNRESOLVED: … SpectralPointsOfPlacedTensors §4.3: no roadmap has that name` (13 for SpectralPointsOfPlacedTensors §§1.3, 1.4, 3.1, 4.1, 4.3, 4.4, 4.5, 5.1 at lines 362, 377, 401, 417, and one for `ArithmeticTensorPricesPartII §9.3` at line 581); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, ArithmeticTensorPrices, BilinearComplexityAndBorderRank; nothing shared (none of them mentions shears, strips, layouts, rank tests, approximability or detectors; prices, price systems and dual-test prices stay with the first two and are cited).

Source independence: 12 passages compared with 2 sources (module and declaration docstrings of Approx, Gate, Border, Strip, Cut, Observe, Theorem and Test of OAI26lib; Definitions 2.3, 2.5 and Theorem 2.7 of OAI26TCD), none shared; largest share OAI26lib, 34 of 36 sections' locators; contents compared with OAI26lib's module list: independent (36 sections against 27 modules in 4 folders, Layers 2 and 6 each join modules of two folders, 1.5, 1.6 and 8.3 have no module, and the order is forced by the needs of 2.2, 6.1, 7.3 and 8.7).

Research link: the rank-test obstruction is Part I of the OpenAI preprint on the Tate conjecture for divisors (2026), whose Theorem 2.7 is the manuscript form of 7.3; the library's class `Coding.Theorem`, the conclusion of 8.7(b), is an input of its surface file Assembly/TateSurface.lean. Rests on the README's comparison paragraph and on OAI26lib and OAI26TCD as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for openai/math, folder RankTests, which carries all four headlines in prime characteristic. Field: mathematics (linear algebra, tensor prices). The characteristic-0 and general-abelian-group forms are the README's extensions, with full routes.

## Verified sound

- Sampled targets, all fifteen, recomputed and compared with the source at its locator: 1.7, 2.1, 3.1, 3.3, 4.2, 4.3, 5.1, 5.2, 5.4, 6.1, 6.3, 8.2, 8.3, 8.4, 8.5. Every library declaration named in their Locator lines exists in the module named (Theorem.lean, Gate.lean, Gang.lean, Border.lean, Market.lean, Strip.lean, Shear.lean, Recipe.lean, Letters.lean, Observe.lean, Cut.lean, Link.lean, Test.lean, Spec.lean), except the attribution in C03. The statements that the library works under `Prices.Existence`, in prime characteristic and with exponent 2 were read in `shear_hard`, `impossible`, `no_letters` and the class `Theorem`. No base change occurs in the 27 RankTests modules.
- OAI26TCD locators, all of them: Definitions 2.1–2.3 and Example 2.4 on printed p. 8; Definitions 2.5–2.6 and Theorem 2.7 on p. 9; Definition 2.11 and Lemma 2.12 on p. 10; Corollary 2.14 on p. 13; Theorem 2.20 and Lemma 2.21 on p. 15; Corollary 2.22 on p. 17; Section 7 on p. 35, Subsections 7.2–7.3 on p. 37. The five comparison bullets of Scope agree with Definitions 2.2, 2.3, 2.5, 2.6 and Theorem 2.7.
- Library declarations opened at the pins, 41: Mathlib `Matrix.rank_submatrix`, `Matrix.rank_one`, `Matrix.rank_add_rank_le_card_of_mul_eq_zero` (LinearAlgebra/Matrix/Rank.lean), `Matrix.blockDiagonal` (Data/Matrix/Block.lean), `Matrix.kronecker` (LinearAlgebra/Matrix/Kronecker.lean), `Matrix.mulVecLin`, `Module.finBasis`, `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.finrank_range_add_finrank_ker`, `LinearMap.exists_rightInverse_of_surjective`, `LinearMap.exists_extend`, `LinearMap.baseChange` and `Submodule.baseChange` (LinearAlgebra/TensorProduct/Tower.lean), `Module.finrank_baseChange`, `Module.Flat.lTensor_preserves_injective_linearMap`, `PiTensorProduct.map`, `Basis.piTensorProduct`, `MultilinearMap.mkPiAlgebra`, `FreeAlgebra.lift`, `IsSimpleModule.finrank_eq_one_of_isMulCommutative`, `IsAlgClosure.equivOfEquiv`, `IsAlgClosure.equivOfEquiv_algebraMap`, `GaloisField`, `GaloisField.card` (with n ≠ 0, as stated), `finFunctionFinEquiv`, `one_add_mul_le_pow` (a ≥ −2), `tendsto_pow_atTop_nhds_zero_of_lt_one`, `Nat.exists_infinite_primes`, `Real.logb`; Tau Ceti `Matrix.rank_map`, `Matrix.rank_add_le`, `Matrix.rank_fromBlocks_zero₁₂_zero₂₁`, `Matrix.exists_eq_mul_fin_rank`, `Matrix.rank_le_iff_exists_mul_mul_eq` (LinearAlgebra/Matrix/Rank.lean), `Matrix.kroneckerPi`, `Matrix.kroneckerPi_mul`, `Matrix.kroneckerPi_one` (LinearAlgebra/Matrix/Kronecker/Pi.lean); and, for R01, `TauCeti.QuiverRep.arrowExtension`, `arrowExtensionComplex_shortExact`, `exists_arrowExtension_hom_fixing_ends_iff`, `exists_arrowExtension_iso_fixing_ends`.
- Duplication by object: no declaration of the rank of a Kronecker product or of `blockDiagonal` in either library (1.5 stays a target); no open roadmap, roadmap on main or board package states approximability over a repertoire, rank fractions of read-once programs, strips, the shear bound or detectors.
- Principles: no route-specific shortcut (prime characteristic is kept as a named hypothesis, not assumed away), no algorithm, no copied passage, no upward or cyclic supply, no gap token or "must provide" line, no machine path, no pull-request number.
- Elaboration: not available in this lane, and a design has no Lean file; the plan of the "Formal statements" convention was read against the pins only.
- Downstream use: 8.7(b) (the library's `Coding.Theorem`, named by the README's consumers), 9 clauses: field k → Mathlib; recipe exclusion over k̄ → 6.2 with Mathlib `AlgebraicClosure`; finite-dimensional commutative algebra C → Mathlib; detector test D → 8.1; δ, K₀, n₀ and n ≥ n₀ → 7.2 and Mathlib `Nat.exists_infinite_primes`; sign on Pos → 8.1; vault, corrected, gap → 8.2; reads affinely, word → 8.2 with Tau Ceti `Matrix.kroneckerPi`; light → 1.7 over 1.1–1.3.
- Downstream use: 7.3, 7 clauses: recipe exclusion over k → 6.2; R, s, Λ, W, M finite → Mathlib; program on R × [n²] and run → 2.1; tester with gap α → 7.2; n large → 7.2; field with n² elements → Mathlib `GaloisField.card`; light letters → 1.7.
- Downstream use: 6.2(c), 5 clauses: characteristic 0 → Mathlib `CharZero`; finite abelian G with bits G ≥ 1000 and shear → 5.3; stages and recipes → 6.1; approximable over a repertoire of size ≤ w with error δ → 1.1–1.3; price system on the Euclidean plane → SpectralPointsOfPlacedTensors §5.1 with ArithmeticTensorPricesPartII §9.3(b).

## Not verifiable

- 8.6 routes (c), (d) and (f) were read for consistency with 8.5 and 8.7 and their arithmetic recomputed, but not compared line by line with the seven library modules cited there; 8.6 was not in the sample.
- The README of DivisorClassesOnSurfacesOverFiniteFields: the board holds no README for it (C02).
- "Neither library has the grouping of SpectralPointsOfPlacedTensors §1.1": taken from the supplier's Conventions (question above).
- Automatic checks set aside as false positives: the fourteen `UNRESOLVED: … no roadmap has that name` lines of the section check. Both names are roadmaps added by open pull requests that are earlier in the merge order, which this roadmap may consume; each cited section was opened at that head and is in the table above.

## Source issues

- none

## For the human reviewers

- **Licence.** The definitions planned for the Lean file (tuples, nearness, approximability, lightness, vaults, working detectors) have the content of declarations of openai/math, lean/OAI (Apache-2.0, per `sources.toml`); the README renames them. No Lean file exists yet to compare.
- **Licence.** Both sources are recorded with `licence_class = "author-page"` on raw.githubusercontent.com of the publisher's repository; neither is refereed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "25fd8e461c8c08e077790918832912050fa05adc", "job": "REV-DESIGN-RankTestsAndBlockApproximation", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
