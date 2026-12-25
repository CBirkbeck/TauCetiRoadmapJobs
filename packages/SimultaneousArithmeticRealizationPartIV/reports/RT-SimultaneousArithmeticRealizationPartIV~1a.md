<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44999#issuecomment-8053143385 -->
Red team round 1 pass a (claude) of f42bae4

Verdict: needs_changes

**Source independence:** 13 passages compared with 2 sources (OAI26TSF at Definitions 9.1–9.4, Example 9.5, Theorem 9.6 and the two passages of p. 230; OAI26lib at the docstrings and definitions of Cash/Receipt, Cash/Part, Cash/Tensor, Cash/Batch, Cash/Play, Tag/Competition and Bridge/Link), none shared beyond formulas and declaration names; largest share OAI26lib, all 13 Locators lines against 5 sections and the closing comparison with a manuscript locator; contents compared with the folders of OAI26lib and with Section 9.1 of OAI26TSF: independent (Layer 1 draws on Lesson and Ord, Layer 2 on Cash and Ord, Layer 3 on Cash and Tag, Layer 4 on Bridge, Stock and Tag; the orders 1.2 → 2.3 → 2.6 → 2.7 → 3.8 → 3.10 → 3.11 and 4.12 → 4.13 are forced by the Needs lines).

**Research link:** 3.8(e) is the formal library's form of Theorem 9.6 (tensorization of optimal scores) of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, and feeds its Theorem 9.27 (simultaneous arithmetic realization), a step of that collection's assemblies for zeros of elliptic L-functions, rank and Ш. Rests on the README Summary and OAI26TSF pp. 228 and 260, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib and OAI26TSF (openai/math, 2026, unrefereed; declarations and pp. 227–233, 260 read). Field: mathematics (an entropy calculus inside a number-theory programme). No source author matches the pull request's author. Fit: only 3.8(f) stands on Mathlib alone.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Five suppliers of this part are in no merge order and their citations are written so that no check reads them, so nothing places this roadmap after them

   A roadmap may consume only the pinned libraries, roadmaps on main, and roadmaps earlier in the merge order. `merge-order/ORDER.txt` has this roadmap on its last line (602), after SimultaneousArithmeticRealizationPartII (601), but it has no line for SimultaneousArithmeticRealization, SimultaneousArithmeticRealizationPartIII, ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII or SimultaneousFeasibilityOfPrices. None of the five is on main or an open roadmap pull request; in the board checkout their folders hold a filed text and reports only, and each exists as an open design submission that is not accepted (SimultaneousArithmeticRealization has two open submissions, so its text is still being repaired). This part cites them 94 times on its Needs lines and Dependencies paragraphs (28, 10, 30, 6 and 20 citations), in the bare form `ActivationOfProjectedProducts 1.1`, without a section sign. The dependency check returns `125 roadmaps, 570 edges, 0 problem(s)` for the README as it stands and the same line for a copy in which I restored the sign on all 167 bare citations: in neither form does it place this roadmap against those five. So a reader of the merge order, and the tools that build it, see a roadmap whose suppliers are all earlier, while the dials, theaters, items and scripts of 1.2, 3.9 and 3.11, the feet and rosters of 1.1 and 4.12, the costumes and starters of 3.9 and the rolls and coupons of 2.3 and 2.7 rest on texts that can still change and that nothing orders before it.

   The mathematics is not in question: I opened each of the five at its current head and every cited section and clause exists there with the content used (the table under "Verified sound"). The repair is one of order, not of statements, and nothing is to be restated here: the submission waits until the five designs are accepted and stand in the merge order before this roadmap, and from then on the citations of the eight family suppliers carry the section sign (`ActivationOfProjectedProducts §1.1`), so that the edges are read. If the package cannot be held by its author, the paragraph "For the intake" of the package's own report says the same and the decision is the maintainers' (see the last section).

**Summary.** One finding, on the order of supply and not on the mathematics: five suppliers of this part exist only as design submissions that are not accepted and stand in no merge order, and their citations are written in a form the checks do not read, so nothing holds this roadmap behind them. Everything else I could test is sound. All 13 sections were set beside the formal library's declarations (about 245 names in 31 files, all found; receipts, parts, tensorization, competition, scopes, plays and the cap of piles read line by line), every inequality among the scales and 40 of the 41 Checks were recomputed, the one Lean statement is true as typed, and the filed text is carried without departure. Four small corrections and one format note follow, none blocking.

Source independence: 13 passages compared with 2 sources (OAI26TSF at Definitions 9.1–9.4, Example 9.5, Theorem 9.6 and the two passages of p. 230; OAI26lib at the docstrings and definitions of Cash/Receipt, Cash/Part, Cash/Tensor, Cash/Batch, Cash/Play, Tag/Competition and Bridge/Link), none shared beyond formulas and declaration names; largest share OAI26lib, all 13 Locators lines against 5 sections and the closing comparison with a manuscript locator; contents compared with the folders of OAI26lib and with Section 9.1 of OAI26TSF: independent (Layer 1 draws on Lesson and Ord, Layer 2 on Cash and Ord, Layer 3 on Cash and Tag, Layer 4 on Bridge, Stock and Tag; the orders 1.2 → 2.3 → 2.6 → 2.7 → 3.8 → 3.10 → 3.11 and 4.12 → 4.13 are forced by the Needs lines).

Research link: 3.8(e) is the formal library's form of Theorem 9.6 (tensorization of optimal scores) of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, and feeds its Theorem 9.27 (simultaneous arithmetic realization), a step of that collection's assemblies for zeros of elliptic L-functions, rank and Ш. Rests on the README Summary and OAI26TSF pp. 228 and 260, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib and OAI26TSF (openai/math, 2026, unrefereed; declarations and pp. 227–233, 260 read). Field: mathematics (an entropy calculus inside a number-theory programme). No source author matches the pull request's author. Fit: only 3.8(f) stands on Mathlib alone.

## C01 — The Check "The junk value is harmless" of 2.3 describes a case that 4.13(a) excludes

The Check says that without Rolling(t) the merits of the lifts of q may be unbounded above, and that only (d) needs Rolling(t). By 4.13(a) every pile of every theater has e(x) ≤ vol(a) (the library's `Pile.cap` takes no hypothesis), and the route of 2.3(d) uses Rolling(t) through that cap alone (`Receipt.score_le` uses only the cap field), so score ≤ L·vol(src) and the merits are bounded above in every theater: the junk branch of the supremum never occurs, and every clause of (d) holds without Rolling(t). A reader of 2.3 would plan a case split that cannot arise. The Check's point survives in this form: "2.3(a)–(c) use no bound above; by 4.13(a) the merits are bounded by L·vol(src) in every theater, so the supremum is a least upper bound and its value 0 on unbounded sets is never taken; (d) is stated under Rolling(t) as the library states it." The parenthesis "(so under Rolling(t), by (d))" in the definition of the award is true and can stay.

## C02 — The route of 3.8(d) through 3.8(f) identifies products over nested index sets without saying so

The route takes F(S) = award(pi(q|S)) and says the split hypothesis of (f) is (b) for the subfamily q|S and the predicate "in T". What (b) then bounds is the award of the product of q|S restricted to T, a family indexed by the elements of S that lie in T, while F(T) is the award of the product indexed by T itself. The two receipts have sources that are products over different (canonically equivalent) index sets, and no clause of 2.7(a) says that the award of a product is unchanged under a bijection of its index set. The statement (d) is not in doubt: the library's `Receipt.Series.depth` and the filed route argue by induction on d over all finite families, where the question does not arise. Either add to 2.7(a) the clause that a bijection e of index sets carries pi(q) to pi(q∘e) with equal awards, or give (d) the filed induction (π true on min(2^d, #Λ) elements, the hypothesis of induction on both subfamilies) and keep (f) as its abstract form.

## C03 — The only declaration of Suggested.lean is a statement about free variables

`le_sum_of_dyadic_split` speaks of an arbitrary type, a real function on its finite subsets and two real families; it names no object of the roadmap, and its conclusion follows from its hypotheses by a ten-line induction (I checked it: d = 0 is the empty set and the singletons; the step splits off T with min(2^d, #S) elements and uses F(∅) ≤ 0 when T = S). It is true as typed and matches 3.8(f) binder for binder, but as an acceptance test it tests nothing of receipts, awards or piles, and the docstring calls it one of the four headline theorems. The file would be equally honest stating nothing, with the docstring's list of the three headline theorems that are not statable and why; the README keeps 3.8(f) as a target with its Checks. If it is kept, the docstring would say that it is the combinatorial lemma behind 3.8(d) and not a headline.

## C04 — Two Needs lines omit a section their statements use

2.6(a) concludes that a solo price vanishes on the faces that are nonpositive on a site, which is the definition of a type on a station (ActivationOfProjectedProductsPartII §1.2) unfolded from the tone of a pile; the Needs line of 2.6 lists only §1.1 of that roadmap. 4.13(e) states an identity for ask_θ of an entry of receipt(q), defined in 2.3; the Needs line of 4.13 lists 2.7 but not 2.3. Both are reached through other listed sections, so no cycle or order changes; add the two items.

## N01 — "Lanes" is used for D in 2.8 of the supplier and for D ⊔ D in 4.13(f)

The Check "Pages count slots" says "the lanes D ⊔ D", while SimultaneousArithmeticRealization §2.8 calls the elements of D the lanes and §3.13(a) speaks of "each lane of D ⊔ D". One word in 4.13(f) ("lanes, the elements of D ⊔ D") removes the doubt.

## Questions for the author

- The Check "The empty root set" of 1.1 says L₀(∅, x) holds exactly for the constant signals. That constants are live is clear; that no other signal is live at the empty test for the empty start trace depends on how charts treat a signal supported on no root (ActivationOfProjectedProducts §1.2), which I could not derive from the clauses I read. Is "exactly" proved somewhere, or should the Check say "the constants cover ∅"?

## Verified sound

**Suggested.lean.** 1 declaration read, with its module docstring. No section variables, no `set_option`, no sorry'd data, `theorem`, imports of three Mathlib modules that exist at the pin (`Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`, `Mathlib/Basic/Real/Basic.lean`, `Mathlib/Data/Finset/Card.lean`). The elaborated type agrees with 3.8(f): `[DecidableEq ι]` for `S \ T`, the split for nonempty S and every T ⊆ S, the cast `(d : ℝ) + 1`. No Lean was run in this pass. The three headline theorems that are not stated (3.8(e), 3.10(d), 4.13(a) with (g)) are named in the docstring with the carriers they lack; neither pinned library has a flow, kit, deck, shard or receipt (grep of the pinned Tau Ceti for dyadic and `le_sum_of_subadditive`: unrelated uses only). Mathlib has no set-function form of the lemma; `Finset.le_sum_of_subadditive` at the pin asks f 0 ≤ 0 and subadditivity, the case c = 0.

**Adversarial table.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Scales (S1)–(S3), (D1)–(D3) | J = 10^6 and general | G ≥ L^32 ≥ l^1024 ≥ J^1024; 2L ≤ L² ≤ G^(1/16); H ≤ (2^J)^(J^4) = 2^(J^5); 4N² ≤ M³ ≤ 1/ε gives εN ≤ 1/(4N) | hold | none |
| 1.1(d) as a Shannon statement | X uniform on {0, 2} ⊂ ℤ/4, Y uniform on ℤ/4 or on {0, 1}, f reduction mod 2; f = id; f = 0 | H(X+Y) − H(f(X+Y)) = 2 − 1 = 1 ≥ H(X) − H(fX) = 1 − 0; f = id: equality; f = 0: H(X) ≤ H(X+Y) | holds (general proof: condition on Y) | none |
| 1.1(d) from the trace-level clause | A = roots(t, 0), signals x and −y, G = A + tap(x, 0) | G@0 = G = A + x@0; bid of A + x@(−1) + (f∘x)@0 is (c) without tap(y, 0); f∘x − f∘(−y) = f∘(x + y) | hypotheses of the supplier clause met | none |
| 1.1(e) | x = y = 0; Ruzsa form with (A, B, C) = (X, −Z, −Y) | 0 ≤ 2H₀(s, z) − H₀(s, z) = Σe; H(X+Y) ≤ H(X+Z) + H(Z−Y) − H(Z) | holds | none |
| 1.2(a), (c) | i = 0, i = 2N − 1; null pile; G = 2, 10^6 | rise = 10N, 5; ramp ≤ 10N·n·ent/(n·E) = 10N·e; 0 = 0; vol Pair = 2ρ·width ≤ 2G² ≤ G³ | hold | none |
| 1.2(b) | one-point shard | E = 2nN·W, E(dbl) = 4nN·W; e halves | holds | none |
| 2.3(c), (d) | unbounded and bounded sets of merits; vol src ≤ H² | `exists_lt_of_lt_csSup` needs nonemptiness only; dust^8·10N·H² ≤ dust^8·H³ = dust^5 | hold; the unbounded case never occurs (C01) | C01 |
| 2.5(a) | c((p₁, p₂), β) = (p₁, p₂ − β) | c∘((f, g), g) = inl∘f, c∘inl = id | holds | none |
| 2.5(b), (c) | g = 0, κ = x; a = b = 0, f = g = id, κ = 0; (c) as (b) with (f, g, a, b) := (q∘g, p∘f, b, a) | ent(a + map(x, f)) + ent(b) ≤ the same + δ; ent(x) ≤ ent(x) + δ; requirement ent(map(κ, p∘f)) ≤ ent(map(κ, f)) = 0 | hold | none |
| 2.6(c), (d), (e) | H = 10^6 | −ht, L·e and −2L·toll terms add as stated; (3dust^5 + dust^64 + 2L·dust^4)·G·H ≤ 3/H³ + 1/H^62 + 2/H ≈ 2·10^(−6); 2L·v/G^100 ≤ v/G^65; (dust^5 + dust^64)·G·H ≤ 2/H³ | hold, as `Compatible.split` and `Part.leaf` | none |
| 2.7(d) | fair roll {0, 1}; unfair roll {0, 1, 2} with bit 1 at 0 only | 2·toll = e, score = −ht; toll = e/3, score = −ht + L·e/3 > 0 at a fountain | fairness needed | none |
| 3.8(c) | empty family; one member | fee(0)/G = dust/G > 0 = empty sum; (dust + Σv/G^64)/G ≤ Σ fee(v_λ)/G for #Λ ≥ 1 | "nonempty" needed | none |
| 3.8(f) and its Lean form | d = 0; step with T = S; Λ = {1, 2}, a = 0, c = 1, F = (0, 1, 1, 4); S = {λ}, T = ∅ | Σ_T + Σ_(S∖T) + Σ_S c = Σ_S (a + (d + 2)c); 4 ≤ 1 + 1 + 2, 4 ≤ 4 + 0 + 2, 1 ≤ 0 + 1 + 1; conclusion 4 ≤ 4, factor 1 would give 2; c_λ ≥ −F(∅) ≥ 0 | true and sharp | C03 (form only) |
| 3.8(d) from (f) | F(S) = award(pi(q|S)) | (b) gives the product over {j ∈ S : j ∈ T}, not over T | needs reindexing | C02 |
| 3.8(e) | Λ = ∅; J = 10^6, J = 2^30 | score ≤ −ht ≤ 0; (J^5 + 1)/G ≤ 2/J^1019 ≤ 1/2; dust^5 ≤ dust/2; log₂ 2^(J^5) = 2^150 | as `Series.tensor` | none |
| 3.9(c), (e) | starter; e_q > e_p + ε^8 | loss ≤ 3/(4N) + ε^16 ≤ 1/N; loss(q) − loss(p) < ε^16 − ε^9 and ≥ −ε^16 give 1 < 2ε^7, false | hold, as `Entry.bound`, `Entry.protect` | none |
| 3.10(e) | I = ∅; general | toll(nil) ≤ #I·M_I ≤ M_I²; 2L·M_I² + dust^5 ≤ M_I³; ht ≤ L·M_I + dust^64 + M_I³ ≤ M_I⁴ | hold | none |
| 3.10(d) | Λ a point | score ≤ award + dust^5 ≤ S(d) + fee(v) | agrees with 2.3(d) | none |
| 4.13(a), (g) | library `Pile.cap`, `Track.cap`, `Theater.Rolling` | neither cap takes a hypothesis; Rolling is the pair (traffic, cap) | (g) holds, no circle with 2.3(d) | none |
| 4.13(b), (f) | twin; slot count | e(twin) = vol S(r) = vol Pair(r)/2; 2·#slots·#D on both sides | hold | N01 |

**Locators.** OAI26lib: the declaration names of the 13 Locators lines (about 245) searched in the 31 cached files at commit 25d68c0, all found in the file named (among them `Over.triangle` in Lesson/Triangle, `Player.over` in Hinge/Triad, `Theater.Rolling` in Ord/Pile, `Env.Roster.feed_vec` in LEX/Roster, `Reel.Stock.residual_price` in DeskTheory/Flight). Statements compared line by line in Cash/Receipt (OAI26lib file Cash/Receipt.lean lines 23–212), Cash/Part (24–197), Cash/Tensor (26–164), Cash/Batch (28–166), Cash/Play (18–95), Tag/Competition (21–132) and Bridge/Link (77–119): every hypothesis, constant (dust^8, dust^64, dust^5, dust^4 + vol/G^100, ε^16, ε^8, M_I, H²) and direction agrees with the README. OAI26TSF: 12 locators verified with their printed pages (Section 9.1 and Definitions 9.1–9.3 on p. 227, OAI26TSF lines 11304–11330; Definition 9.4, Example 9.5, Theorem 9.6 on p. 228, lines 11341–11361; the two passages on p. 230, lines 11431 and 11466; Lemma 9.7 on p. 231, line 11498; the proof of Theorem 9.6 from p. 233, line 11621; Theorem 9.27 on p. 260, line 12961), and the six lines of the comparison (E_26·v, E_27·v + δ_8, charge/E_65 + δ_8, the padding test of value zero, the converse) agree with the text.

**Mathlib names at the pin.** `le_csSup`, `csSup_le`, `exists_lt_of_lt_csSup` and their duals `csInf_le`, `exists_lt_of_csInf_lt` (made by the dual attribute in `Mathlib/Order/ConditionallyCompleteLattice/Basic.lean`), `Real.sSup_of_not_bddAbove` (`Mathlib/Algebra/Order/Archimedean/Real/Basic.lean`), `Finset.expect`, `Fintype.sum_sigma`, `Finset.exists_subset_card_eq`, `Finset.le_sum_of_subadditive`: all present in the files the README names.

**Checks.** 41 Checks read, 40 recomputed and true (the values are in the table above or follow from the clause named in the Check); one could not be decided (Questions for the author); C01 concerns the wording of one.

**Supplier citations** (13 sections; every Needs line). The five family suppliers of R01 were read at the heads of their open design submissions (SimultaneousArithmeticRealization at d96a925, SimultaneousArithmeticRealizationPartIII at f7dc051, ActivationOfProjectedProducts at 103f10e, ActivationOfProjectedProductsPartII at d5ed447, SimultaneousFeasibilityOfPrices at ccc271d); SimultaneousArithmeticRealizationPartII and SimultaneousFeasibilityOfPrices Parts III and IV at their accepted designs in the checkout; the PressureLawsAndTaggedPackets parts at their open pull-request heads.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ActivationOfProjectedProducts 1.1, 3.7, 3.8, 4.9, 4.11 | yes | yes: bids, known and live (3.8); roots(s, d) a foot of value d·Σe (4.9(b)), liveness (c), addition of feet (d); H at a foot, the third clause of (b), constants and pairs (c) (4.11) | R01 |
| 1.1 | SimultaneousArithmeticRealizationPartII 3.6 | yes | yes: pairs of reads (a), H₀ and Hw (c) | |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes | yes: reads, tests and their order | |
| 1.1 | SimultaneousFeasibilityOfPricesPartIII 4.13 | yes | yes: (c), for A@0 = A, τ good for A + z, x, x′ live at A; it names this instance | |
| 1.1 | SimultaneousFeasibilityOfPricesPartIV 2.4 | yes | yes: (c), with G@0 ≤ A + x ≤ G@0, y live at A and a bid of A + x@(−1) + (φ∘x)@0 | |
| 1.2 | SimultaneousArithmeticRealization 2.7, 2.8, 2.9 | yes | yes: dial inequalities; rows Fin 2N, S(r) with vol = ρ·width, ρ, width ≤ G, Pair(r); E(r) = n·#(r × rows)·W, Z = n·E | R01 |
| 1.2 | SimultaneousArithmeticRealizationPartII 1.1, 1.2, 2.3, 2.5, 3.9 | yes | yes: FullAt(p̄, 0); products and blocks; glue, copies, sizes; piles and copies; vol S(r) ≤ G² (3.9(d)) | |
| 1.2 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes | yes: prod = map(·, inl) + map(·, inr) (1.1(c)); the rank bound for StartsGE decks and injective maps (1.2(b)) | |
| 1.2 | SimultaneousFeasibilityOfPrices 1.1 | yes | yes: shapes, volumes of products (a) | R01 |
| 2.3 | SimultaneousArithmeticRealizationPartII 1.1, 2.3, 2.5 | yes | yes: preorder with monotone ent and w + x ≤ w + y (1.1(b)); copies additive, monotone, ent(copy) = size·ent (2.3(c)); copies of piles (2.5(c)) | |
| 2.3 | SimultaneousFeasibilityOfPrices 1.5, 1.6 | yes | yes: the scale with H, dust, fee (naturals J, l, G, M, reals B, L); rolls with a fair bit | R01 |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3 | yes | yes: kits; 2.3(a): every kit with traffic has Grading | |
| 2.4 | PressureLawsAndTaggedPacketsPartV §1.2 | yes | yes: subadditivity on pairs, equality for injective maps (b) | |
| 2.4 | ActivationOfProjectedProductsPartII 1.1 | yes | yes: solo prices, solo ≥ 0 (b) | R01 |
| 2.4 | SimultaneousArithmeticRealizationPartII 1.1, 1.2, 2.4 | yes | yes: cold prices of products and flights (2.4(c)) | |
| 2.5 | PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes | yes: map(x, 0) = 0; the triangular law in entropy form (1.2(d)); data processing for Full decks, last clause of (c); the defect (f) | |
| 2.5 | SimultaneousArithmeticRealizationPartII 1.1 | yes | yes: 0 ≤ x under the flow laws, monotonicity | |
| 2.6 | SimultaneousArithmeticRealization 3.13 | yes | yes: tone (b) | R01; the unfolding of "type" is ActivationOfProjectedProductsPartII §1.2 (C04) |
| 2.6 | SimultaneousArithmeticRealizationPartII 1.1, 2.3, 2.4, 2.5; PressureLawsAndTaggedPacketsPartV §1.2; ActivationOfProjectedProductsPartII 1.1 | yes | yes | |
| 2.7 | SimultaneousArithmeticRealizationPartII 1.2, 2.3, 2.4, 2.5 | yes | yes: Π of decks as Σ of plants and mk of the product context (1.2(c)); merged desks (2.4(a)) | |
| 2.7 | SimultaneousFeasibilityOfPrices 1.1, 1.4, 1.6 | yes | yes: Hom and catalogs (1.1(a), (e)); bundles with coords (1.4(b)); coupons, products with S summed, pad(α) with S = 0 (1.6(b)) | R01 |
| 2.7 | PressureLawsAndTaggedPacketsPartV §1.2 | yes | yes | |
| 3.8 | SimultaneousFeasibilityOfPrices 1.5 | yes | yes: fee, H = M^(J^4), M ≤ 2^J | R01 |
| 3.9 | SimultaneousArithmeticRealization 2.7, 2.8, 2.9, 3.12, 3.13 | yes | yes: items with h and e on the lanes D ⊔ D (3.12(b)); lines, lift, tone, tuned with Fit(N^10, s^5) (3.13(a)–(b)) | R01 |
| 3.9 | SimultaneousArithmeticRealizationPartII 2.4, 2.5 | yes | yes: Carries under traffic (2.4(b)) | |
| 3.9 | SimultaneousArithmeticRealizationPartIII 2.7, 3.13 | yes | yes: costumes monotone and passing along Carries under WAPI for a Galois field (2.7(c)); starters with the two 1/(4N) and (N^10/4, s^5/4) (3.13(a)); room and trim (b) | R01 |
| 3.9, 3.10, 3.11 | PressureLawsAndTaggedPackets §2.1 | yes | yes: the world rules | |
| 3.10 | SimultaneousArithmeticRealizationPartII 2.5; SimultaneousFeasibilityOfPrices 1.1, 1.5, 1.6 | yes | yes | R01 for the second |
| 3.11 | SimultaneousArithmeticRealization 3.12 | yes | yes: demands with volumes and noise length at most M_I, keys in U ⊔ {none} (c); scripts (d) | R01 |
| 3.11 | SimultaneousArithmeticRealizationPartII 2.3, 2.5 | yes | yes: common lifts (2.3(a)) | |
| 4.12 | ActivationOfProjectedProducts 1.1, 3.6, 3.7, 3.8, 4.9, 4.11, 5.12, 5.13 | yes | yes: traces with earnings (3.6(b)); codes, seats, fresh batches (5.12(c)–(d)); roster feet and H(f∘vec) = ent_c(f)·D/Z (5.13(b)); seats (c) | R01 |
| 4.12 | SimultaneousArithmeticRealizationPartII 1.1, 3.6 | yes | yes: roots(roots x, d) ≤ vec_x@d (3.6(e)) | |
| 4.12 | SimultaneousArithmeticRealizationPartIII 1.4 | yes | yes: realizing stations (a), onto the range (b), the bounds of (d) | R01 |
| 4.12 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes | yes: ent(mk(c, s, f)) = ent_c(f) (1.2(a)) | |
| 4.13 | SimultaneousArithmeticRealization 2.8, 2.9, 3.12, 3.13 | yes | yes: lab(r) with D/Z = 1/E(r); rate and height of a packet; line(l, ·) on D ⊔ D | R01 |
| 4.13 | SimultaneousArithmeticRealizationPartII 2.5, 3.6, 4.10, 4.12, 6.18 | yes | yes: rolling (2.5(d)); tuned signals (4.10(b)); spring(a) open at vol a (4.12(a)); H(x) ≤ vol a for tracks, no hypothesis (6.18(a)) | |
| 4.13 | SimultaneousArithmeticRealizationPartIII 1.4, 2.12 | yes | yes: types along cold descent (2.12(a)) | R01 |
| 4.13 | ActivationOfProjectedProducts 5.12, 5.13; ActivationOfProjectedProductsPartII 2.6 | yes | yes: a function of type K on a station gives a typed signal at a seat (2.6(b)) | R01 |
| 4.13 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | |

Prose citations also opened: PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.9(d) ("WAPI holds"); PressureLawsAndTaggedPackets §§2.3 and 2.12; PressureLawsAndTaggedPacketsPartXI §§2.6 and 3.10; ChannelCoding §1.4 on main; the section of EntropyAndSourceCoding that PressureLawsAndTaggedPacketsPartV adds (present at that roadmap's head under the title cited); SimultaneousArithmeticRealizationPartV, whose design cites this part by the ids it has here (1.1 to 4.13, clauses (a)–(g)) and restates none of its objects: its section on screens takes the screens of 4.13(e) and its "A play exists" uses 3.11(c), (d). ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness of the Summary exist (an open pull request, the merge order, main).

**Ownership and duplication.** No roadmap on main or open, and no board package I could read, states receipts, awards, near-winners, halving, the pair register or mask supplies; the homonyms (receipts, stains and the ledger of PressureLawsAndTaggedPacketsPartXI) are other objects and are named as such in Conventions. `additions.json` is empty and the change touches only this folder and its report.

**Dependency check** (output): `depcheck: 125 roadmaps, 570 edges, 0 problem(s)`. No UPWARD or CYCLE line; see R01 for what it does not read.

**Section check** (output): `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)` and `sections: 0 finding(s)`. No CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

**Policy.** No pull-request number, process narrative, machine path, `lemma`, `set_option` or source line number in the README or the Lean file; every section has a Needs line and a Locators line; no computational algorithm.

Filed text: 14 sections and the opening paragraphs compared; departures: none. Statements §§1–13 are carried with every hypothesis and constant (seeds written θ, the slack of a halving η); statuses as filed, 1.1(d) and (e) keeping the filed routes beside the added ones; WAPI's status "it holds" and the two open hypotheses are carried; filed citations follow their texts to the ids these have now. Beyond the filed text: 3.8(f) with its Lean statement, 4.13(g), the routes of 1.1(d), (e) through the trace-level clauses, the route of 3.8(d) through (f) (C02), the Checks.

## Not verifiable

- The five suppliers of R01 are designs under review; I read them at the heads named above, and their ids and clauses can still move.
- T2 statements (1.1(b), (c), 2.4(a)–(c), 4.12(c), 4.13(c), (d)): the README gives the library's steps, and I compared statements and named steps with the declarations but did not rebuild the library's proofs; the library was read as text, not built.
- Elaboration of `Suggested.lean`: not run in this pass; the statement was read against the elaborated type recorded for the package.
- Ownership against open pull requests was checked for the roadmaps whose heads I could read, and against the board packages of this family; other board packages were searched by name only.

## Source issues

- none

## For the human reviewers

- Order: five suppliers (SimultaneousArithmeticRealization and its PartIII, ActivationOfProjectedProducts and its PartII, SimultaneousFeasibilityOfPrices) are open design submissions, not accepted and in no merge order; the README cannot repair this (R01).
- Scope: 3.8(f) and 4.13(g) are declarations of neither development and of no refereed source; (f) abstracts the induction of the library's `Receipt.Series.depth`, (g) combines `Theater.Rolling` with `Pile.cap`. Both are elementary and proved in the README.
- Licence: both sources are in openai/math under Apache-2.0 (the manifest); the filed text notes that the licence's copyright placeholder is not filled in and that the Lean files carry no copyright line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f42bae480d83b26b09fe74712da203b01bd49f12", "job": "RT-SimultaneousArithmeticRealizationPartIV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
