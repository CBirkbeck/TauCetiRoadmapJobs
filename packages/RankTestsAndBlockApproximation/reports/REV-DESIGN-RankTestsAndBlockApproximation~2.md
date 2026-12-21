<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40659#issuecomment-7898806780 -->
Review (claude) of 304dea8

Verdict: accepted

**Source independence:** 15 passages compared with 2 sources (docstrings and module headers of Approx, Theorem, Border, Pack, Cut, Strip, Shear, Market and Test of OAI26lib; Definitions 2.2, 2.3, 2.5, 2.6 and Theorem 2.7 of OAI26TCD), none shared; largest share OAI26lib, 34 of 36 sections' locators; contents compared with OAI26lib's module list: independent (36 sections against 27 modules in 4 folders, Layers 2 and 6 each join modules of two folders, 1.5, 1.6 and 8.3 have no module, and the order is forced by the needs of 2.2, 6.1, 7.3 and 8.7).

**Research link:** the rank-test obstruction is Part I of the OpenAI preprint on the Tate conjecture for divisors (2026), whose Theorem 2.7 is the manuscript form of 7.3; the library's class `Coding.Theorem`, the conclusion of 8.7(b), is an input of its surface file Assembly/TateSurface.lean. Rests on the README's comparison paragraph and on OAI26lib and OAI26TCD as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for openai/math, folder RankTests, which carries all four headlines in prime characteristic. Field: mathematics (linear algebra, tensor prices). The characteristic-0 and general-abelian-group forms are the README's extensions, with full routes.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted. Both findings of the first round are repaired, all seven of its small corrections and format notes are applied, and the repaired passages, the fifteen sampled targets, the four headline theorems and every section the first round had not recomputed hold on the instances I tried; every sampled locator is where the README says, and the six Tau Ceti declarations that 3.1 now rests on exist at the pin with the stated content. There is one small correction (the empty memory in Layer 8 and in the Summary's detector sentence) and one format note, neither blocking.

## Round 1, finding by finding

- **F01 (P2), arrow extension restated — repaired.** 3.1 now reads "the *arrow extension* E_c is the representation with spaces U_i × V_i and arrow maps (u, v) ↦ (U_α(u) + c_α(v), V_α(v)) (Tau Ceti `TauCeti.QuiverRep.arrowExtension`, whose first argument is the quotient V and second the subrepresentation U)", takes short exactness and the classification from `arrowExtensionComplex_shortExact` and `exists_arrowExtension_iso_fixing_ends`, and keeps as its own targets the scaling isomorphism (a), the split case (b) and the reading for tuples (c). I opened the declarations: `arrowExtension M N c` has vertex spaces `N_i × M_i` and arrow maps `(n, m) ↦ (N(a)n + c(a)m, M(a)m)`, so the order of arguments is as the README says; the classification is stated for any short exact sequence with both ends fixed. Neither file of `ArrowExtension/` has an isomorphism between `E_(x·c)` and `E_c` (the only scalar statement there is linearity of the Ext class), so (a) is not a duplicate. The `*Needs:*` line, the layer's Dependencies, the Scope bullet and the Tau Ceti contracts agree with it.
- **F02 (P2), Check of 1.2 false at m = 2 — repaired.** The Check now reads "For m ≥ 3, J_m does not preserve the span: it sends e_(m−2) to e_(m−1). For m = 2 the span is the line through e_2, which J_2 sends to 0, so there it is invariant." Recomputed for m = 2, 3, 4 (table).
- **C01–C05, N01, N02 — all applied.** 1.5 says why it is stated here; the R1–R11 map is gone and the Part II is described as outside this roadmap; the locator of 4.2 names `lean/OAI/NumberTheory/Transcendence/Tensor/Layout.lean` (I read the file at the commit: `structure Layout (S X : Type)` in the namespace `OAI.NumberTheory.Transcendence.Tensor`); the Summary's detector sentence has the quantifiers of 8.7(b); the `*Needs:*` lines of 5.2, 6.1, 6.2, 6.3 and 8.7 list the added sections and each layer's Dependencies paragraph agrees; 8.1, 8.2 and 8.5(v) carry the finite dimension; 6.2(c) no longer suggests Euc(k(X)).

The repaired pattern (a Check stated for all values of a parameter that fails at the smallest one) was looked for in the other Checks; the one place where a boundary value still matters is C01 below.

## C01 — With an empty memory M the score is 0/0, and neither the Summary's detector sentence nor 8.6(e) says that M is nonempty

A reader who takes "no detector works" in the Summary with the definition of 8.2, where M is any finite set, gets a sentence that 8.7 does not prove: 8.7(a) and (b) exclude working detectors on a finite *nonempty* M only. The restriction is needed. For M empty and n ≥ 1, B′ = M^([n²]) is empty, so ι is empty, every word is the empty matrix, correction and the two membership conditions of a gap are vacuous, and score_D(S) = rank_D(S)/(#ι)^(q+1) is 0/0. The README gives no value for it; with the value 0 that a real-valued definition in Lean takes (the README adopts the same convention for bits and for ρ), the gap condition reads δ ≤ score_D(vac, …, vac). Take C = R = k, I a point, e = 1, N = N⁺ = 0, vac = (0, C^I, 0) and D the full test: the vault is good at every n, the full test has score 1 at the vacuum, and there is a working detector at (δ, 0, n, sign) for every δ ≤ 1 and every n ≥ 1. This is why the library's class asks for a nonempty memory (OAI26lib, Theorem.lean, class `Theorem`).

Three places would say so. In 8.1, give the score its value for ι empty (0, as for ρ) or take ι nonempty; the "full test" Check, "the score is (dim C)^(q+1)", needs ι nonempty either way. In the Summary, write "no detector with nonempty memory works". In 8.6(e), the route ends "with #Reg > 0", which holds only for M nonempty, while the statement does not assume it; the statement is true as it stands by a shorter route that does not use Reg: a gap gives δ ≤ score_D(vac, …, vac) = rank_D(vac, …, vac)/#I^(q+1) ≤ h/#I^(q+1) by 8.6(a), scores being nonnegative. No stated result of Layer 8 changes: 8.7 already has the hypothesis.

## N01 — The title's "block approximation" is not a term of the text: the body speaks of approximability over a repertoire, and the phrase occurs only in the title. One clause in the Summary ("…approximable with error e, the block approximation of the title, if…") would connect them.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 Check (repaired) | m = 2, 3, 4 | m = 2: span ⟨e_2⟩, J_2 e_2 = 0, invariant, 2 ≤ 1 + 2·½; m = 3: J_3 e_1 = e_2 ∉ ⟨e_1, e_3⟩; m = 4: J_4 e_2 = e_3 ∉ ⟨e_1, e_2, e_4⟩ | holds | none |
| 1.2 composition, symmetry | (f, S), (f′, S′) generic; δ ≥ 1 | dim(S ∩ f⁻¹S′) ≥ (1 − δ − ε)·d; f⁻¹(op_u f v) = op_t v on f(S); S = 0 gives d ≤ δ·d | holds | none |
| 1.3 rules; e ≥ 0 in positive dimension; Check without rule 5 (sampled) | each rule; zero tuple; {J_2} | near rule at error 0 on positive dimension forces δ = 0, an isomorphism; error-0 tuples have t^I ≅ (J_2)^m, operator rank m > 0, against rank 0 for copies of the zero operator; library `App` has the same five constructors | holds | none |
| 1.4 contexts (sampled) | I a point with c = δ_(βξ); c = E at ∗; I empty; each rule of 1.3 | c[t] = t; operators E ⊗ 1_m; dim S^I = #I·dim S so the inequality scales by #I; template b + 0, product and copies through c[Π t_i] ≅ Π c[t_i], near b + e + δ, extension c[t] × c[v] ≅ c[t × v]; entry of T at ((i, x), (j, y)) = Σ_β c·L(β)(x, y); library `Lift.app` concludes `App D (b+e)` | holds | none |
| 1.5 ranks | empty family; all-ones ⊗ 1_2; diag(1, 0), diag(−1, 0) | (1) of rank 1 = empty product; no rows, rank 0; rank 2 = 1·2; sum 0 of rank 0 against block-diagonal rank 2 | holds; no such lemma at either pin | none |
| 1.6 base change | K = k; near pair | dim_K(K ⊗ S) = dim S, same inequality; size of C_K = size of C | holds | none |
| 1.7 lightness (sampled) | constant letters; 1_r ⊗ G with r = 0; n = 0 | one template of dimension #M ≤ n^(K₀), error 0 ≤ n^(−30); r = 0 is the empty product; library: `c.size ≤ n^K`, error `1/(n:ℝ)^30`, one `σ : k ≃+* k` for all z | holds, matches source | none |
| 2.2 runs | C empty; one cell; induction step | scalar matrix is the template, error 0 = 0·e; error 1·e; step from #s·e to (#s + 1)·e by 1.4 with b = #s·e | holds | none |
| 2.3(a), (b) (sampled) | A empty; W empty with A nonempty; W and A empty; M empty; twist | 1 = 1; 0 = 0; 1 = 1; 0 against empty product 1 (M nonempty stated); sizes: #W^(#A)·#M^(#C) = Π_a(#W·#M^(#P))·#M^(#rest); G(c·v) = σ(σ⁻¹(c)·g(σ⁻¹ ∘ v)) = c·G(v); library `gang`, `twist` have `[Nonempty M]` and `σ : k ≃+* k` | holds | none |
| 3.1 (a)–(c) (sampled, repaired) | one loop, U = V = k, c = 1; x = 0; k = 𝔽₂; tuples k → J_2 → k | E_c(u, v) = (v, 0): (0, 1) ↦ (1, 0) ↦ 0, J_2 in that basis; φE_c = E_(xc)φ = (x·U_α u + x·c_α v, V_α v); x = 0: ranks 1 and 0; d(w, z) = (c(z), 0), op + x·d = E_(xc) | holds | none |
| 3.2 depth | nearness step; zero tuple; {J_2} | d′ = f d f⁻¹ keeps (f, S): f(op_t v + x·d v) = op_u f v + x·d′ f v on S; 0 ≤ 0 + e·0; x·d ≅ J_2 for x ≠ 0 | holds | none |
| 3.4 packing | d ≤ 3s; s = 1, d = 10; general d > 3s | r = 1, b = d; r = 10, dim t = 2, 20 ≤ 20; r·dim t ≤ d + r·s ≤ 2d and dim t < s(2 + 1/r) ≤ 3s | holds | none |
| 3.5 propagation (sampled) | Π = "rank L(a) ≤ 1"; 𝔽₂ | minors of L + x·D vanish at infinitely many x, so at 0; over 𝔽₂: L = 1_2, D = diag(1, 0), L + D = diag(0, 1) of rank 1 while rank L = 2; library `Border.propagate` has `0 < s`, `C.size ≤ s`, the two hypotheses and `Border C δ n` | holds | none |
| 4.1 | unit square; two points at distance 3 | √2 ≤ δ ≤ 3; 3·log₂ 4 = 6 | holds | none |
| 4.2 cost (sampled) | A = 0; s ≠ t; all-ones 2 × 2 | 0; d(s, t)·log₂ rank A; log₂ 1 = 0 against 2 for the wrong model | holds | none |
| 4.3 (a)–(h) (sampled) | a zero term in (b); A·B = 0 in (c); Z empty; A = 0 in (d); X empty in (g) | max(0, c) + δ ≥ c; 0 ≤ sum; both factors zero; 0 ≤ cost B; 0 = d·0, and pair formula 0 against d(t, v)·bits Y > 0 | holds; library has the eleven lemmas named | none |
| 4.4 closure (sampled) | 𝒜 empty; b < 0; zero matrix in the closure; 𝔽₂ | closure empty; 𝒜 empty since costs ≥ 0; 0 ≤ b; (0, 1) ∉ closure of {(1, 1)}; library `price_closed`, `cost_closed` with `[Infinite k]` | holds | none |
| 5.2 (i)–(vii) (sampled) | constants; rank 0; M = 0; A′ empty | 1 + 3 + √10 = 7.16 < 10; 2√(1 + y²) ≤ 2 + y²; (iii) (a − b)²·bits B/1000 = 1; (iv) −2000 + 1000 = −1000; (v) max(0, b₀) + 10; (vi) both ≤ 0; (vii) both sides −3(bits A + bits B) | holds, matches Strip.lean | none |
| 5.3 shear | general G; ℤ/3 | sh ∘ bk⁻ ∘ sh (x, y) = (−y, x); ν bk ν (x, y) = (x − y, y); N sh⁻¹ N = sh; (0, 1) ↦ (2, 0) in ℤ/3 | holds | none |
| 5.4 no cheap shear (sampled) | bits G = 1000; the three strips | 75 + 18000 = 18075 against 2·√82·1000 = 18110.8; d((9, d₀), (0, 0)) = d((9, 0), (0, d₀)) = √(81 + d₀²) ≥ 9 + d₀²/20; library `shear_hard`: 25, `1000 ≤ bits G`, exponent 2, prime characteristic, `Prices.Existence` | holds | none |
| 6.1(b), (d) | ℓ = 0; step 1 | 1 − F·R ⊗ 1 = 0; 1 + 3 + 10 = 14 ≤ 15; ℓ·p·#B ≤ τ·#A·#B | holds | none |
| 6.2 recipe exclusion (sampled, headline) | one-stage recipe; bits G < 1585; route of (a) | Σ_j P_j ⊗ T_j sends e_x ⊗ e_y to e_x ⊗ e_(x+y); no w ≥ 1; 15, then 25 by repair with rank ≤ τ·#(S × G)·#G, then 5.4; library `impossible` has the same hypotheses with `LowRank (toll * card ((S × G) × G))` | holds | none |
| 6.3 messages | perfect reader; defect algebra; budget | (0, 0); 1 ⊗ BB′ − AA′(R′R ⊗ 1) = E(1 ⊗ B′) + A·E′(R ⊗ 1); #G·τ·#S·#G = τ·#S·#G² | holds | none |
| 7.1–7.3 testers (headline) | n = 2; α = 0, 1; R empty | 48 = 3·2⁴ cells; slope sum val x(p) − val j; n^(−4) ≤ 2^(−2000); n⁴·2^n > τ; with R empty (zero) and (gap) contradict since α ≤ 2^(−2000/n²) < 1 − n^(−10); the five conditions of largeness are those of 6.3 | holds | none |
| 8.1 detector tests (sampled) | full test; empty test; ι empty; C = 0 | (dim C·#ι)^(q+1) and score (dim C)^(q+1) for ι nonempty; 0; rank 0 over (#ι)^(q+1) = 0; 0 | holds for ι nonempty; 0/0 at ι empty | C01 |
| 8.2 vaults, detectors (sampled) | e = 1, e = 0; constant word; M empty | all N; N = N⁺ = 0; n²·z = 0 iff z = 0; working detector at every n ≥ 1 for δ ≤ 1 (C01); fields agree with `Vault`, `Good`, `Correct`, `Gap`, `Reads`, `Works` | holds; M nonempty is in 8.7 | C01 |
| 8.4 observation | A = k; ℂ over ℝ; H = 0 | sees iff injective on I; kernel vector z ≠ 0 with (z, 0) linked to (1, 0); p = 0 | holds | none |
| 8.5 cuts (sampled) | h = 0; dim X = dim Y; dim X < dim Y − h | zero space; kernel of p ∘ σ on X ≥ h; dim ker + max(0, dim Y − dim X) ≥ h in each case; library `cut`, `cuts.high` (natural subtraction = max(0, ·)), `cuts.low` (`[FiniteDimensional k U]`) | holds, matches source | none |
| 8.6 (a)–(e) | full test; two factors; n = 0 word; M empty in (e) | rank_D(vac) = h exactly; (½ + ε)² − ¼ = ε + ε² ≤ 4ε; e·Π(eG + (1 − e)) = Π(eG) = e·ΠG for n² ≥ 1 factors; #Reg = 0, but δ ≤ score(vac) ≤ h/#I^(q+1) by (a) | holds; route of (e) needs M nonempty | C01 |
| 8.7 and the Summary's detector sentence (headline, repaired) | n₀ = 0; M empty; kernel arithmetic | ∃ n ≥ n₀ as in 8.7(b); empty memory instance of C01; n^(−20)·b·#I^(q+1) ≤ n^(−10)·h; charged ≤ 1 − δ/b; h ≤ n^(1 + K₀(q+1)) | 8.7 holds; Summary lacks "nonempty memory" | C01 |
| Summary, normal form and recipe exclusion (headlines) | against 3.3–3.5 and 6.2 | b ≤ 3s; 3w ≤ #G^(1/1000) = 2^(bits G/1000); ℓδ ≤ 2^(−2000); rank > 2^(−2000)·#S·#G² | agree | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | AsymptoticSpectra §3.2 (prose) | yes, main | yes: its route proves the block-diagonal and Kronecker rank of two matrices as its own lemmas | not a supply |
| 3.1 | QuiverRepresentations §1.1 (prose) | yes, main, under RepresentationTheory | yes: representations of a finite quiver | not a supply |
| 4.1 | SpectralPointsOfPlacedTensors §§4.3, 5.1 | yes, open new-folder pull request | yes: label law, diameter and tree bounds, one-party price 0; (ii) wire = distance, trees anywhere in X | |
| 4.2 | SpectralPointsOfPlacedTensors §§1.3, 4.1, 5.1 | yes | yes: placed tensors and products; nonnegative, constant on ≈-classes; price of a placed tensor, 0 at zero tensors | |
| 4.3 | SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.4, 5.1 | yes | yes: wire Check; (a) contraction at one party; monotone, additive; sum bound with m = 2 | |
| 4.4 | SpectralPointsOfPlacedTensors §§3.1, 4.5, 5.1 | yes | yes: (d) curve lemma over an infinite field with the 𝔽₂ non-example; closure at a fixed placement for nonzero members | zero matrix handled in the route |
| 6.2 | ArithmeticTensorPricesPartII §9.3(b) | yes, open new-folder pull request | yes: for every field of characteristic 0 a price system on ℝ² with Euclidean wire pseudometric; "not claimed" in positive characteristic | |
| Scope | QuiverRepresentations §4.1 | yes, main | yes: cites the pinned arrow extension; the README has no degeneration of representations (searched) | |

Both suppliers are earlier in the merge order. The other prose mentions (CocliquesColouringsAndTheta §6.2, ElementarySubgroupsOfChevalleyGroups §0.3, SchurWeyl Layer 10, StronglyRegularGraphsAndDesigns Layer 5, StructuredBlockOperators, ArithmeticTensorPricesPartII §8.4) resolve. PlanarPricesInPositiveCharacteristic and DivisorClassesOnSurfacesOverFiniteFields are packages on the board at the target stage; the README names them as the owner of a subject it does not use and as a possible consumer, never as suppliers.

Dependency check output:

    candidate: RankTestsAndBlockApproximation is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
    depcheck: 55 roadmaps, 188 edges, 0 problem(s)

No UPWARD or CYCLE line.

Section check output: `sections: 14 finding(s)`, all of the form `UNRESOLVED: … SpectralPointsOfPlacedTensors §4.3: no roadmap has that name` (thirteen for SpectralPointsOfPlacedTensors §§1.3, 1.4, 3.1, 4.1, 4.3, 4.4, 4.5, 5.1 at lines 362, 377, 401, 417, one for `ArithmeticTensorPricesPartII §9.3` at line 581). No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, ArithmeticTensorPrices, BilinearComplexityAndBorderRank, InformationTheoreticCryptography, NetworkCodingAndMulticast; nothing shared (none mentions approximability over a repertoire, shears, recipes, rank tests, testers or detectors; prices and price systems stay with the first two and are cited). QuiverRepresentations and QuiverRepresentationsPartII state no scaling isomorphism of arrow extensions and no degeneration of representations.

Source independence: 15 passages compared with 2 sources (docstrings and module headers of Approx, Theorem, Border, Pack, Cut, Strip, Shear, Market and Test of OAI26lib; Definitions 2.2, 2.3, 2.5, 2.6 and Theorem 2.7 of OAI26TCD), none shared; largest share OAI26lib, 34 of 36 sections' locators; contents compared with OAI26lib's module list: independent (36 sections against 27 modules in 4 folders, Layers 2 and 6 each join modules of two folders, 1.5, 1.6 and 8.3 have no module, and the order is forced by the needs of 2.2, 6.1, 7.3 and 8.7).

Research link: the rank-test obstruction is Part I of the OpenAI preprint on the Tate conjecture for divisors (2026), whose Theorem 2.7 is the manuscript form of 7.3; the library's class `Coding.Theorem`, the conclusion of 8.7(b), is an input of its surface file Assembly/TateSurface.lean. Rests on the README's comparison paragraph and on OAI26lib and OAI26TCD as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for openai/math, folder RankTests, which carries all four headlines in prime characteristic. Field: mathematics (linear algebra, tensor prices). The characteristic-0 and general-abelian-group forms are the README's extensions, with full routes.

## Verified sound

- Round 1: both findings repaired, five small corrections and two format notes applied (above). `plan.json` agrees with the README on 3.1, 8.1, the consumers and the suppliers, and records no gap.
- Sampled targets, all fifteen (1.3, 1.4, 1.7, 2.3, 3.1, 3.5, 4.2, 4.3, 4.4, 5.2, 5.4, 6.2, 8.1, 8.2, 8.5), recomputed and compared with the source at its locator. Every declaration named on their Locator lines exists in the module named: Approx.lean (`App` with five constructors, `App.iso`, `App.mono`, `App.copies`), MatrixTuples/Lift.lean (the eight names of 1.4), Theorem.lean (`Light`, `Vault`, `Vault.Good`, `Vault.Correct`, `Vault.Gap`, `Len`, `word`, `Reads`, `Works`, class `Theorem`), Decoding/Gang.lean (`parallel`, `frac`, `frac_parallel`, `gang`, `twist`), MatrixTuples/Border.lean (`Border.split`, which builds the directions and the scaling by `smulOfNeZero`), MatrixTuples/Pack.lean (`Packed`, `Border.propagate`), Rectangles/Market.lean (the eighteen names of 4.2–4.4), Rectangles/Strip.lean (the twelve names of 5.2), Rectangles/Shear.lean (`shear_hard`), Rectangles/Recipe.lean (`recipe_app`, `impossible`), FrobeniusGraphDetection/Test.lean (the nine names of 8.1), Compression/Cut.lean and Link.lean (the nine names of 8.5), Compression/Observe.lean (`linked`, `sees`, `drop`, `observe`), SpectralPrices/Spec.lean (class `Existence`). What the README says the library assumes (prime characteristic, exponent 2, `Prices.Existence`, a nonempty memory) is what these signatures have.
- Sections the first round had not recomputed (1.1, 1.4, 1.5, 1.6, 2.2, 3.2, 3.5, 4.1, 4.4, 8.1) and 8.6, which it had read without the library: recomputed here (table); 8.6(a)–(e) and the route of 8.7(a) followed step by step.
- Library declarations opened at the pins: Tau Ceti `TauCeti.QuiverRep` (Quiver/Representation/Basic.lean), `arrowExtension`, `arrowExtensionInl`, `arrowExtensionSnd`, `arrowExtensionComplex_shortExact`, `arrowExtensionSection` (ArrowExtension/Basic.lean), `exists_arrowExtension_iso_fixing_ends` (ArrowExtension/Classification.lean), `Matrix.rank_map`, `Matrix.rank_add_le`, `Matrix.rank_fromBlocks_zero₁₂_zero₂₁`, `Matrix.exists_eq_mul_fin_rank`, `Matrix.rank_le_iff_exists_mul_mul_eq` (LinearAlgebra/Matrix/Rank.lean), `Matrix.kroneckerPi`, `Matrix.kroneckerPi_mul`, `Matrix.kroneckerPi_one` (LinearAlgebra/Matrix/Kronecker/Pi.lean); Mathlib `Matrix.rank_one`, `Matrix.rank_submatrix`, `Matrix.rank_add_rank_le_card_of_mul_eq_zero`, `LinearMap.exists_extend`, `Module.finrank_baseChange`, `LinearMap.baseChange`, `Submodule.baseChange`, `Module.Flat.lTensor_preserves_injective_linearMap`, `one_add_mul_le_pow`, `IsAlgClosure.equivOfEquiv`, `IsAlgClosure.equivOfEquiv_algebraMap`, `tendsto_pow_atTop_nhds_zero_of_lt_one`, `Nat.exists_infinite_primes`, `Basis.piTensorProduct`, `MultilinearMap.mkPiAlgebra`, `finFunctionFinEquiv`, `GaloisField`, `GaloisField.card`, `IsSimpleModule.finrank_eq_one_of_isMulCommutative`. `LinearMap.exists_rightInverse_of_surjective` is no longer cited anywhere in the README.
- Duplication by object: neither pin has a rank lemma for `Matrix.kronecker`, `Matrix.kroneckerPi` or `Matrix.blockDiagonal` (1.5 stays a target), a scaling isomorphism of arrow extensions, a grouping of coordinate tensors (Tau Ceti's `LinearAlgebra/CoordTensor` has two files and no regrouping, which answers the first round's question) or a price system.
- Principles: no route-specific shortcut (prime characteristic is a named hypothesis), no algorithm, no copied passage, no upward or cyclic supply, no gap token or "must provide" line, no machine path, no pull-request number. The package plans no supplier addition.
- Elaboration: not available in this lane, and a design has no Lean file; the plan of the "Formal statements" convention was read against the pins only.
- Downstream use: 8.7(b) (the library's `Coding.Theorem`, named by the README's consumers), 9 clauses: field k → Mathlib; recipe exclusion over k̄ → 6.2 with Mathlib `AlgebraicClosure`; finite-dimensional commutative algebra C → Mathlib; detector test D → 8.1; δ, K₀, n₀ and n ≥ n₀ → 7.2 and Mathlib `Nat.exists_infinite_primes`; sign on Pos → 8.1; vault on a nonempty I, corrected, gap → 8.2; nonempty M, reads affinely, word → 8.2 with Tau Ceti `Matrix.kroneckerPi`; light → 1.7 over 1.1–1.3.
- Downstream use: 7.3, 7 clauses: recipe exclusion over k → 6.2; R, s, Λ, W, M finite, W and M nonempty → Mathlib; program on R × [n²] and run → 2.1; tester with gap α → 7.2; n large → 7.2; field with n² elements → Mathlib `GaloisField.card`; light letters → 1.7.
- Downstream use: 6.2(c), 5 clauses: characteristic 0 → Mathlib `CharZero`; finite abelian G with bits G ≥ 1000 and shear → 5.3; stages and recipes → 6.1; approximable over a repertoire of size ≤ w with error δ → 1.1–1.3; price system on the Euclidean plane → SpectralPointsOfPlacedTensors §5.1 with ArithmeticTensorPricesPartII §9.3(b).

## Not verifiable

- The printed page numbers of OAI26TCD were not read again: the statements cited (Definitions 2.1–2.3, 2.5, 2.6, 2.11, Example 2.4, Theorem 2.7, Lemmas 2.12 and 2.21, Corollaries 2.14 and 2.22, Theorem 2.20) were found by number in the text, and the pages rest on the first round's check, which no repair touched.
- Routes (c), (d) and (f) of 8.6 were followed against 8.5 and 8.2 and recomputed, but not compared line by line with the seven library modules cited there; 8.6 was not in the sample.
- The README of DivisorClassesOnSurfacesOverFiniteFields: the board holds only its target, so what it will cite cannot be read.
- Automatic checks set aside as false positives: the fourteen `UNRESOLVED: … no roadmap has that name` lines of the section check. Both names are roadmaps added by open pull requests that are earlier in the merge order, which this roadmap may consume; each cited section was opened at that head and is in the table above.

## Source issues

- none

## For the human reviewers

- **Licence.** The definitions planned for the Lean file (tuples, nearness, approximability, lightness, vaults, working detectors) have the content of declarations of openai/math, lean/OAI (Apache-2.0, per `sources.toml`); the README renames them. No Lean file exists yet to compare.
- **Licence.** Both sources are recorded with `licence_class = "author-page"` on raw.githubusercontent.com of the publisher's repository; neither is refereed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "304dea84ee5a03f4e308a0f2ec22ed3537923ffe", "job": "REV-DESIGN-RankTestsAndBlockApproximation~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
