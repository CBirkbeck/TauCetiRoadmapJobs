<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46134#issuecomment-8090449871 -->
Red team round 1 pass b (claude) of 3d808ba

Verdict: needs_changes

**Source independence:** 18 passages compared with 2 sources (9 of OAI26TSF at its locators, 9 docstrings and definitions of OAI26lib), none shared beyond a run of 5 words; largest share OAI26lib, on all 30 Locators lines (OAI26TSF on 9); contents compared with OAI26lib's file list and OAI26TSF §§11.3 and 12.3–12.4: sections restate one to three files each, layers are not the library's folders (Geo spreads over Layers 1, 3, 4 and 5), order forced by the *Needs:* lines except Layer 5 after Layer 4: independent.

**Research link:** the cube obstruction and the one-bit step are the finite design behind the veto of ObstructionToMixingPartIII, which the formal assemblies of OpenAI (2026) take as input toward zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; README Summary and OAI26TSF Theorem 12.9.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the headlines are declarations of openai/math, lean/OAI/NumberTheory/EllipticRank (Cube.absurd, Move.reciprocity, lead_fog, tail_inj, card_lane; read at commit 25d68c0), their general forms derived in the README; no refereed source. Field: mathematics.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The filed bounds on the capacities, w ≤ full_i ≤ spec for every hue and full_i ≤ marker for a non-fog hue, are not carried, although four routes use them

   The filed text, section 2 of board issue 41706, closes the list of capacities with "so w ≤ full ≤ spec and full ≤ marker off fog". The README gives the four capacities (Conventions, Hues, line 38) and, in 1.2 (line 149), only "a full non-fog hue has count at least w"; the two-sided bound and the bound by marker appear nowhere. They are used without a statement in the route of 1.3(c) (line 187, Σ_i n_i ≤ 4·spec behind "8·log 2·N^(−60)"), of 1.5(c) (line 243, "k ≤ marker" for a non-fog move), of 2.10(a) (line 395, "★full_i ≤ ★N^140 by transfer") and of 3.13(c) (line 525, "cat + bit ≤ cat + spec"). The library states them as three declarations of Geo/Shape.lean, full_lo, full_hi and full_mark, which the Locators line of 1.2 (line 162) omits. The smallest repair: add to 1.2, after the definition of bits, "For every hue i, w ≤ full_i ≤ spec, and full_i ≤ marker when i is not fog", and add full_lo, full_hi and full_mark to its Locators line. Tested: 47·n^100 ≤ n^120 ≤ n^140 because n^20 ≥ 47, and w = n^100 is the least capacity.

**Summary.** One finding, a departure from the filed text (R01, P2); seven small corrections and three format notes, none blocking. No stated result was found false: every identity, constant and Check recomputed below agrees with the README, the seven Lean statements are true as typed, and all 560 library declaration names of the Locators lines were found in their files at commit 25d68c0.

## C01 — Three sentences say that SimultaneousArithmeticRealization "states" the environments and the comparison at §§1.1(a) and 1.3, a roadmap that has no accepted text

In 0.28 (line 74, "which state them for that family"), in the Conventions (line 49) and in Scope and ownership (line 938) the ids 1.1(a) and 1.3 are given as existing sections. On the board that roadmap has a filed target and a design still under review, no accepted design, no package and no open pull request; its filed text numbers the two places §1(a) and §3. A reader who follows the citation finds nothing. Say that the section belongs with the environments and the logarithmic comparison that SimultaneousArithmeticRealization plans (its filed §1(a) and §3), without the present tense and without ids that no accepted text carries.

## C02 — The convention that s, e and d are never used for another width, tolerance or index is contradicted by 2.12(a) and 3.16

The Conventions (line 37) reserve the letters "from 1.1 on". In 2.12(a) (line 448) e is the off-diagonal tolerance of the packing, an element of R_G; in 3.16 (lines 584–586) e is the value of the extra register and (m, e) a live pair; and in the routes of 1.3(d), 1.4(c) and 1.6(c) e is the shape erase_i s. None of this is ambiguous in context, but the sentence promises otherwise. Either rename (the packing tolerance to η, as the sentence itself suggests) or restrict the sentence to what it holds for: the stage constants s and d, and e(p) for the environment.

## C03 — `RegisterTurn.extraSize` and `OneBitRise.extraDepth` are used by no statement of `Suggested.lean`

The injectivity `OneBitRise.assign_tail_injective` bounds the passes by `bypassCount` and the count `OneBitRise.ncard_tails_le` is stated against `sEnv` and `palette`; neither mentions the depths of the schedule, and no other declaration does. The two definitions therefore make nothing statable. Delete them from `Suggested.lean`; the README keeps depth and extra in 3.16.

## C04 — In 1.7(a) the family (P_b) under the existential quantifier has no index set

"freq(∃b, P_b) ≤ Σ_b freq(P_b)" (line 289) is meaningful only for b in a finite set, which is what `Finset.dens_biUnion_le` and `Finset.dens_biUnion` assume (a `Finset` of indices). Add "for b in a finite set".

## C05 — Four *Needs:* lines omit a section whose objects the statement uses directly

1.6 uses finish and erase of 1.2 (line 269) and lists 0.28, 1.3, 1.4, 1.5, 1.7; 3.13 defines a rise as a move "(1.2)" (line 512) and lists 1.1, 1.3, 1.5, 1.6; 3.17 uses bypass, K and T of 3.14 (line 616) and lists 3.13, 3.16; 4.21 uses tests, K and side of 3.14 (line 732) and lists 1.7, 3.16–3.18, 4.19, 4.20. Each missing section is reached through a listed one, so the order is unaffected and no cycle arises; add 1.2, 1.2, 3.14 and 3.14 to the four lines and to the Dependencies paragraphs.

## C06 — The Scope sentence pairs Theorem 12.9 of the manuscript with 2.12, where the filed text pairs it with the goal of the third part

Scope and ownership (line 951) says that Theorem 12.9 and Lemma 12.12 "are compared, not stated" and that "2.12 is the collection's statement on the same subject". The filed text (Known sources, board issue 41706) says that the collection's counterpart of Theorem 12.9 is the goal of ObstructionToMixingPartIII, compared there, and (its section 12) that the cube theorem takes the place of Lemma 12.12. The Locators line of 2.12 has it right for the lemma. Split the sentence: Lemma 12.12 is what 2.12 replaces; Theorem 12.9 is compared in the third part.

## C07 — The first Check of 2.30 is the Check of the supplier section and tests nothing that 2.30 adds

The matrices F₀ = [[0, 1], [0, 0]] and F₁ = [[0, 0], [1, 0]] with advance(2, f, 2) = F₁F₀ (line 495) are the first Check of HyperfiniteLengthCategoriesPartIII §5.20, for the recursion that §5.20(a) already states. What 2.30 adds is (b), legality in n and f together. A Check on (b) would name the instance that needs it: in the ride of 2.10(b) the length ★full_i and the sequence k ↦ edge(push(s, i, k), i) both vary with (s, i), which §5.20(a), stated for one n and one f, does not cover.

## N01 — §11.3.1 of the manuscript begins on p. 316; the sentence cited from it is on p. 317

In the Locators of 3.16 and in the References, "§11.3.1, p. 317" is right for the sentence on reversing one axis at a time (OAI26TSF line 15776) and off by one for the section heading (OAI26TSF line 15770, under the running head of p. 316). Write "§11.3.1 (pp. 316–317)".

## N02 — The docstring of `MixingStage.half` calls it "the number of phase positions", a term the README does not use

README 1.1 gives half no role beyond 1 ≤ half ≤ L. Either say in 1.1 what half counts for the later parts, or reduce the docstring to "a natural number between 1 and L".

## N03 — The integer count of 1.7(c) is also Mathlib's `Int.card_Icc`

The route (line 296) cites Davenport's estimate of SieveMethodsAndPrimePatterns §0.11a, as filed, for the number of integers in [l, u]. Naming `Int.card_Icc` at ⌈l⌉ and ⌊u⌋ beside it would give the implementer the one-line form.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.29 | HyperfiniteLengthCategoriesPartIII 0.21 | yes, accepted design on the board | yes | the clauses of ContinuousRankLatticesAndFiltrationsPartIII §§2.1–2.3 read in a linearly ordered abelian group |
| 0.29 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes, open head 941929c | yes | (b) rel(a, b) = val(a ⊔ b) − val(b), (d) triangle inequality, (e) monotonicity, for an isotone valuation on a lattice |
| 1.7 | SieveMethodsAndPrimePatterns §0.11a | yes, main | yes | Davenport's estimate for n ≥ 1, H ≥ 1; at n = 1, H = 1 a closed bounded interval has count within 1 of its length |
| 1.7 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head 63c359e | yes | knot_i = (i + 1/2)w/n − w/2 with bound, cover, gap and uniqueness, word for word what 1.7, 3.18 and 4.22 use |
| 2.9 | HyperfiniteLengthCategories 2.4 | yes, accepted design on the board | yes | internal types, standard internal types αˢ (2.4(c)) |
| 2.9 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer (a)–(d) and the quotation ★ (e) |
| 2.9 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | internal maps and predicates, [n] = ★(Fin n) with its value map (c) |
| 2.9 | HyperfiniteLengthCategories 3.7 | yes, accepted design on the board | yes | ℕˢ and ℝˢ with ★-arithmetic; ℝˢ a linearly ordered field |
| 2.9 | HyperfiniteLengthCategories 4.9 | yes, accepted design on the board | yes | spaces, plots, legal elements; proofs are legal (c) |
| 2.9 | HyperfiniteLengthCategories 4.10 | yes, accepted design on the board | yes | legality on internal types |
| 2.9 | HyperfiniteLengthCategories 4.11 | yes, accepted design on the board | yes | closure rules; definition by cases on a plot condition (b) |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | laws of ≼ and ≺; Conventions: 1 ≺ x means x infinite |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | scales, moderate and tiny elements (d); Check: at ⊥ moderate means finite |
| 2.9 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | R_G, val, res; res of a non-moderate element is 0 (b); res monotone and multiplicative on moderate elements |
| 2.9 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, accepted design on the board | yes | signatures; Π, eval, single legal as functions of the arity (b) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, accepted design on the board | yes | length categories at a scale |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | objects, Sub X a bounded modular lattice, dim strictly increasing and modular (b)–(c) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | maps coded by graphs, equal when equal at ⊤ (a); image, preimage, kernel, f(U ⊓ f⁻¹V) = f(U) ⊓ V (b); rank–nullity (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | injective maps keep dim (a); inverse of a bijective map (b); the ring End V (c) |
| 2.10 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer (a)–(d) and the quotation ★ (e) |
| 2.10 | HyperfiniteLengthCategories 4.9 | yes, accepted design on the board | yes | spaces, plots, legal elements; proofs are legal (c) |
| 2.10 | HyperfiniteLengthCategories 4.10 | yes, accepted design on the board | yes | legality on internal types |
| 2.10 | HyperfiniteLengthCategories 4.11 | yes, accepted design on the board | yes | closure rules; definition by cases on a plot condition (b) |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | R_G, val, res; res of a non-moderate element is 0 (b); res monotone and multiplicative on moderate elements |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted design on the board | yes | small types (d) |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | [n] small for moderate n (a); Σ_s c = res(card s)·c, also over a small I (b) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | objects, Sub X a bounded modular lattice, dim strictly increasing and modular (b)–(c) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | maps coded by graphs, equal when equal at ⊤ (a); image, preimage, kernel, f(U ⊓ f⁻¹V) = f(U) ⊓ V (b); rank–nullity (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | for legal U, ⋁U ≤ W iff every U_i ≤ W (d) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.19 | yes, accepted design on the board | yes | peeling (b); block-triangular maps with injective diagonal are bijective (d) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.20 | yes, accepted design on the board | yes | advance for fixed n and f, legal in k (a); squares (b); costs, three bounds (c) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, accepted design on the board | yes | dim, D, rank–nullity and modularity for zones |
| 2.11 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | laws of leakage; D increasing in its first argument, D(U, V) ≤ dim U (a) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | objects, Sub X a bounded modular lattice, dim strictly increasing and modular (b)–(c) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | maps coded by graphs, equal when equal at ⊤ (a); image, preimage, kernel, f(U ⊓ f⁻¹V) = f(U) ⊓ V (b); rank–nullity (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | D on subobjects satisfies 2.8(a)–(c) (b) |
| 2.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | [n] small for moderate n (a); Σ_s c = res(card s)·c, also over a small I (b) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | laws of leakage; D increasing in its first argument, D(U, V) ≤ dim U (a) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | objects, Sub X a bounded modular lattice, dim strictly increasing and modular (b)–(c) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | maps coded by graphs, equal when equal at ⊤ (a); image, preimage, kernel, f(U ⊓ f⁻¹V) = f(U) ⊓ V (b); rank–nullity (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | injective maps keep dim (a); inverse of a bijective map (b); the ring End V (c) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | D on subobjects satisfies 2.8(a)–(c) (b) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | hyperfinite products, Πf, eval∘single (b)–(c), ΠU of subobjects (d) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, accepted design on the board | yes | dim ΠU = Σ_i dim U_i for subobjects (c) |
| 2.30 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | internal maps and predicates, [n] = ★(Fin n) with its value map (c) |
| 2.30 | HyperfiniteLengthCategories 4.9 | yes, accepted design on the board | yes | spaces, plots, legal elements; proofs are legal (c) |
| 2.30 | HyperfiniteLengthCategories 4.11 | yes, accepted design on the board | yes | closure rules; definition by cases on a plot condition (b) |
| 2.30 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | [n] small for moderate n (a); Σ_s c = res(card s)·c, also over a small I (b) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, accepted design on the board | yes | signatures; Π, eval, single legal as functions of the arity (b) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, accepted design on the board | yes | length categories at a scale |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.11 | yes, accepted design on the board | yes | relations; inverse and composite legal (a) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | maps coded by graphs, equal when equal at ⊤ (a); image, preimage, kernel, f(U ⊓ f⁻¹V) = f(U) ⊓ V (b); rank–nullity (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | injective maps keep dim (a); inverse of a bijective map (b); the ring End V (c) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | hyperfinite products, Πf, eval∘single (b)–(c), ΠU of subobjects (d) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 5.19 | yes, accepted design on the board | yes | peeling (b); block-triangular maps with injective diagonal are bijective (d) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 5.20 | yes, accepted design on the board | yes | advance for fixed n and f, legal in k (a); squares (b); costs, three bounds (c) |
| 3.18 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head 63c359e | yes | knot_i = (i + 1/2)w/n − w/2 with bound, cover, gap and uniqueness, word for word what 1.7, 3.18 and 4.22 use |
| 4.20 | ApproximateNashEquilibria §3.1 | yes, main | yes | J finite, f with values in [0, 1], ε > 0, log|J| < 2kε²: a k-uniform x′ in the support of x with x·f − ε ≤ x′·f |
| 4.22 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head 63c359e | yes | knot_i = (i + 1/2)w/n − w/2 with bound, cover, gap and uniqueness, word for word what 1.7, 3.18 and 4.22 use |

## The adversarial pass

No `variable`, `include` or `open` line stands in `Suggested.lean` outside one `open Classical in`; every declaration carries its binders in its own signature, and the elaborated types of the seven theorems were compared with the README statements (same hypotheses, same constants).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.28(c)–(e) Up and Close | a = 0; a < 0; x = 0; (a, y, x) = (1, 1, 1/2) and (1, 1, 0); empty sum; n = 0 power | Up(0, 2, 1): 2 ≤ 1 false, Up(log 2, 2, 1): 2 ≤ 2; Close(a, 1, 1), a < 0: 1 ≤ e^a false; e/2 = 1.359 ≥ 1 so Close(1, 1/2, 1); (1 + a)(1 − a/2) = 1 + a/2 − a²/2 ≥ 1 on [0, 1]; e^(1/2) = 1.649 ≤ 2; Close with x = 0 forces y = 0, so 1/0 = 0 on both sides | hold | none |
| 0.28 Check, valid environment | d = 1000, s = 10^(−6), zmin = M = 10^6000, ε = 10^(−60000) | d²s = 1, s^(−1000) = 10^6000, εM^10 = 1 | valid, with equality | none |
| 0.29 and `packing_by_relative_rank` | n = 0, 1; coordinate lines of Kⁿ; three lines of K²; the chain in ℤ × ℤ; a lattice that is not modular | rel(a ⊔ b, c) = rel(a, b ⊔ c) + rel(b, c) from (V1); triangle from v(a ⊔ b) + v(b ⊔ c) ≥ v(a ⊔ c) + v(b), by (V1) and (V2) only; step j gives v(U_(j+1)) − v(U_j) ≥ r − j·e; sum n·r − C(n, 2)·e; K²: 3 − 3 = 0 ≤ 2 and 3·(1 − 3) = −6 ≤ 2; chain: (1, −1) ≤ (1, 0) | hold; no modularity and no v(⊥) = 0 used | none |
| 1.1(a)–(c) | n = 2^40, L = n^(5·10^6); L = N | 10^5·N ≤ N^40; log(10^5·N^40) = 1120.5 against log(N^90·log 2) = 2495.0; log(10^5·log L) = 30.3 against 1109.0; 5·10^6·log N = 1.39·10^8 ≤ N, so the range of L is not empty; at L = N, N^200·log 2 ≤ N fails | hold | none |
| 1.2 | base shape; zero count; erase at the only full hue; k = 0 | bits(base) = 0; 47w ≤ marker ≤ spec so k ≤ spec; erase_red(base) = base | hold | R01 (the capacity bounds are used and unstated) |
| 1.3(a), (d) and `dial_reciprocity` | k = d; (P(e), B(e), q(s_i), q(k)) = (21/10, 19/10, 3/2, 5/4); k = 0 with erase doing nothing | x(d) = 1, y(d) = 1/2, x − y = 1/2 = xy; with a = P(e) − 1, b = B(e) − 1 the left side is (q − 1)(1 − ab) identically; at the point, P(s) = 13/5, B(s) = 47/30, P(t) = 119/40, B(t) = 43/30, both sides 1/400, without q(k) 1121/1200; k = 0: both sides 0 | hold | none |
| 1.3(b), (c) | spec, base shape | path(spec) = log 2·N^(−60); bias = 2(log 2)²N^(−180) + N^(−186) ≤ 10·path(cat); Σx ≤ 8·log 2·N^(−60) ≤ N^(−59); P(base) − 2 = 20·path(cat) + (x(w) − path(w)) | hold | none |
| 1.4(a)–(c) | n_red = n_blue = 0, n_mark = marker; terminal counts | pair = 0; pair = 96(log 2)²N^(−180) = 46.1·N^(−180); defect − pair − N^(−186) expands to the three brackets of the route (b − a + ab with the collision identity) | hold | none |
| 1.5(a)–(c) and `price_ratio_eq` | k = 0; k = 1; fog move | 1 − toll = q(k)P(s)B(t)/(P(t)B(s)), 1 − tax = P(s)/P(t), q(k)^d = 2^k; k = 0: ratio 1; 2·log 2/2.25 = 0.616; 8·1.01·2·log 2/1.5 = 7.47; 2000·2·log 2/2.25 = 1232.3; 1 − 0.999^100 = 0.0952 ∈ [0.09, 0.1] | hold | none |
| 1.6(a)–(c) and `fog_drop` | base; terminal counts; n_mark = 0; n_red = n_blue = 0 with n_mark = marker in ℝ and in ℕ | price(base) ≤ P^(−8) ≤ 1 from 2q(4cat) ≤ 2 + 16·path(cat) ≤ P; 2·(5/2)^8 = 3051.8 ≤ 10^5; both sides of (b) are ((log 2)³/2)(N^(−40) + (n_red + n_blue − w)n_mark·N^(−260)); count 48, 1, 0 (1 with truncated subtraction); N^(−44) + N^(−57) ≤ N^(−43) | hold | none |
| 1.7(a)–(c) | empty type; empty ι; an empty factor; n = 3, l = −5/2, u = 1/2; n = 2, w = 2, ρ = 1, x = 0; l, u in one open unit interval | freq(P) + freq(¬P) = 0 ≠ 1 on the empty type; empty product 1 = 1; an empty α_i gives 0 = 0; one index counted against u − l − 1 = 2; knots ±1/2, frequency 1 in [0, 1]; count 0 ≥ 0.6 − 1; (1 − η/2)(1 + η) ≥ 1 on [0, 1] | hold | C04 |
| 2.8 | a fixed glyph; pair boards | 3375 + 675 + 45 + 1 = 4096, 3420 orthogonal partners; cross((0,0,0), (0,0,1)) = 2, cross((0,0,0), (0,1,1)) = 1, cross(x, x) = 3; `HueCompat` evaluated on all 16 pairs of hues agrees with Compat | hold | none |
| 2.9 (definition) | V = 0; G = ⊥ | 48·signal ≤ 2·signal/pop, so pop ≤ 1/24; at ⊥ moderate means finite, against 1 ≺ ★N; the twelve conditions are the fields of the library's Cube and Pack | the intended object | none |
| 2.10(a)–(e) | i not pending; I one point; exponents | square with i not pending: both sides edge(s, j); pop^141/pop^200 = pop^(−59); 2·signal·pop² + δ ≤ signal·pop³; signal·pop³/pop^130 + signal/pop^200 ≤ signal/pop^120; pop^100/pop^120 = pop^(−20) | hold | none |
| 2.11(a)–(e) | the four boards of (e) | counts 1, 1, 1, 0; (signal − 8δ) − 12δ = signal − 20δ; (signal + 3δ) − (signal − 8δ) = 11δ; loss along fog within signal·count ± 2δ | hold | none |
| 2.12(a)–(d) | #ι = 1; id + id = 0; y = (0,0,1), (1,1,1), (0,1,1) against x = 0; σ < 0; V = 0 | decode(x)∘encode(y) = (cross − 1)·id: id, −id, 0, and 2·id on the diagonal; 4096·45076 + 147 = 184631443; 4096 − 2352 = 1744; 184631443/1744 = 105866.65 < 10^6 | hold | none |
| 2.30(a)–(b) | n = 0; n = 2 with the two matrices | T⁻¹single_0 = (I, F₀, F₁F₀); F₁F₀ = [[0, 0], [0, 1]] ≠ F₀F₁; the block (i, j) of T vanishes unless j ∈ {i, i − 1}; the routes of §5.20(b)–(c) of the supplier use only the recursion and legality in k | hold | C07 |
| 3.13(a)–(c) | bounds of 1.3 | t ∈ [0.277, 0.934]/d, u ∈ [0.137, 0.463]/d; t/u = (B/P)q(1)q(bit)² ∈ [3/5, 1.01³ = 1.0303]; 2α/(1 + t)^8 from q(1)^d = 2; 2·10^5 ≤ 2^(1.1·cat) | hold | none |
| 3.14(a)–(b) | T = 0 excluded | target = K(u/t)(1 + t)/h ≥ (10/11)K ≥ 2; rate − K/target ≤ 2.42/K; t/u − K/target = (t/u)(t + u)/(1 + t) ≥ 0.248/d; (3/5)(11/12) = 11/20 | hold | none |
| 3.15 | floors | β ≥ 1/4 − A^(−40) ≥ 1/8; (A^(−40)/2)·A^63/8 ≥ 1; A^(−38) + N^(−138) ≤ n^(−130) | hold | none |
| 3.16(a)–(d) | 837 schedules: A ∈ {3, 4, 5}, K ∈ {5, …, 9}, every T with K/T ∈ [11/20, 11/10], bypass ∈ {1, 3, 5}, d ≤ 3; floor in place of ceiling at K = 7, T = 9, width 4 | widths in [A, 4A], no emit for rate ≤ 1 and no take for rate ≥ 1, all registers live: 0 failures; floor: 3 buckets, divby = 28/9, tickets 0 and 3 share stamp 0 and digit 0; ceiling: digits 0, 1, 2, 3 | hold | none |
| 3.17(c), `assign_tail_injective`, `ncard_tails_le` | the same 837 schedules, every pass and tile index | (assign, tail) injective: 0 collisions; number of tails ≤ width(d)·depth(d) in every case; reg(a, j, 0) = (0, a) is live because 0 < A and a < bypass | hold | C03 |
| 3.18(a)–(d) | T = K | (h/2 − row/2) + (field/2 − span/2) + side/2 = h/2 + field/2 − span ≤ 1/2; cut/10 ≤ cut·h/2 as h ≥ 1/5; ymid(τ) − knot_K(field, k) = ((rate·τ − k) + (rate − 1)/2)·field/K | hold | none |
| 4.19, 4.20 | the sampling hypothesis; an uncovered point | d·s^350 ≤ s^300; 2kε² = 2·A^306 against log 2 + A^47; A^(−40) − A^(−47) ≥ A^(−44); 2·A^(−185)/A^(−44) = 2·A^(−141) ≤ A^(−130) | hold | none |
| 4.21 | faces; probes 0 and 1 | 2·A^400·N^200·4A·A^500 = 8·A^901·N^200, N^200 = A^(2/5); boosted coordinates in [−1/2, 1/2] and [7/2, 9/2] | hold | none |
| 4.22(a)–(d) | later coordinates | d²K² = N^500400; Σ_(m>i) volume(m) ≤ 2·s^500·volume(i); the tone of l dominates because z_i − zsep ≥ 0 exactly for τ < send(l_i) | hold | none |
| 5.23(a)–(b) | P(a, b) = (a, 0) on 𝔽₂²; X = ℤ, P = id; ι empty with an infinite fixed set | masses 2·2 = 4; write((1,0), (0,1)) = (1,1), then (0,1); 0·1 = 0 = Nat.card ℤ; 0^0 = 1 = one fixed point of X^∅ | hold | none |
| 5.24, 5.25 | N = 2^40; the four hues | 4·(5600 + 1) + 48 = 22452 ≤ 40000; masses 2^(cat + w), 2^(cat + 47w), 2^(cat + marker), 2^(cat + spec); 4cat + 48w + (marker − w) + spec = bits(blank) + 4cat; detect(g)(spread(h)(1)) = 0 for cross 2 and 1 for cross 1 | hold | none |
| 5.26(b)–(e) and `card_lanes` | an abstract medium; the blank board; a step that fills its hue | x ↦ (wipe(a, x), read(a, x)) and (y, k) ↦ write(a, k, y) are inverse by the four axioms on a; On(t, ·) at a hue just filled asks read < rank, which `read_lt` gives; `HueCompat` is symmetric, so reads of the other pending hues survive the wipe; induction down from blank doubles both sides | true for every medium | none |
| 5.27(a)–(c) | compatible a, b | y = write(a, read(a, y), wipe(a, x)) and read(a, y) = read(a, z) from wipe(b, y) = wipe(b, z); bits ≥ s_i, so lanes(s)/I is a power of two | hold | none |

## Declarations of Suggested.lean

82 declarations, all in `namespace TauCetiRoadmap.ObstructionToMixing`, with no section variable and no instance in scope beyond those in each signature.

| layer | declarations | context | README |
| --- | --- | --- | --- |
| 0 | `packing_by_relative_rank` | `[Lattice L] [OrderBot L] [AddCommGroup Γ] [LinearOrder Γ] [IsOrderedAddMonoid Γ] [Fintype ι]`, (V1) and (V2) as hypotheses | 0.29, same generality |
| 1 | `MixingStage` (9 fields), `realN`, `bigA`, `dim`, `wUnit`, `markCap`, `fogCap`, `catWidth`, `sEnv`, `MixingHue`, `capacity`, `CountShape` (3 fields), `bitCount`, `IsMove`, `eraseAt`, `chipLen`, `pathLen`, `qFactor`, `xRise`, `yFall`, `xOffset`, `biasTerm`, `yOffset`, `dialP`, `dialB`, `defectOf`, `dial_reciprocity`, `laneCount`, `priceOf`, `tollOf`, `taxOf`, `price_ratio_eq`, `clearShape`, `unitPrice`, `signalLevel`, `countRatio`, `fog_drop` | `(p : MixingStage)` explicit or implicit in each | 1.1–1.6; constants and formulas equal |
| 2 | `GlyphTriple`, `agreement`, `IsOrthogonal`, `HueCompat`, `GlyphBoard` (4 fields) | none | 2.8; default glyph (0, 0, 0) |
| 3 | `laneWidth`, `OneBitRise` (4 fields), `bitIdx`, `relRise`, `relFall`, `palette`, `zCount`, `bandFactor`, `ySpan`, `yCount`, `rateOf`, `bypassCount`, `RegisterTurn`, `bucketCount`, `turnAt`, `mainSize`, `extraSize`, `mainWidth`, `extraDepth`, `modeAt`, `nextMain`, `nextExtra`, `regPair`, `ticketOf`, `sendOf`, `digitOf`, `regStep`, `regAt`, `assignTile`, `tailOf`, `assign_tail_injective`, `ncard_tails_le` | `(r : OneBitRise p)`; tile indices `Fin p.dim → Fin p.zCount`, so k < K is in the type | 3.13, 3.14, 3.16, 3.17; C03 for the two unused |
| 5 | `HueBlock`, `blockRank`, `blockAt`, `blankBoard`, `TapeMedium` (10 fields), `IsOn`, `card_lanes` | `(M : TapeMedium p)`, `Fintype M.Tape` an instance field | 5.24–5.26; the medium is a parameter |

## Verified sound

- Declarations read: 82 of 82, of which 7 theorems, each true as typed by the computations above; none is implied by one library lemma, and none restates a definition. Headline theorems of the Summary: the cube obstruction and the stencil inequality (not statable at the pins, named in the module docstring with the missing carriers), price reciprocity with the price ratio and the fog drop, the injectivity of the one-bit step with its count, the lane count; all statable ones are stated.
- Targets read: 30 sections, every clause, route and Check.
- Checks tested: 69, none false, one that tests nothing new (C07).
- Locators verified: all 30 Locators lines against the library at commit 25d68c0, 46 files read (the 44 of Geo, FW, Housing and XTR, HX/Advance, RankCircuits/HX/Factor), 560 declaration names found, none missing; no `sorry` and no `axiom` in any of them; `relative` in Geo/Relative.lean and `production` in Production.lean found. The nine manuscript locators (Theorem 11.23, §11.3.1, Theorem 12.9, Definitions 12.10, 12.13, 12.14, Lemma 12.12, the three paragraphs of §12.4.2) verified with their printed pages (N01).
- Library declarations at the pin: 24 Mathlib names of the contracts opened and found with the stated hypotheses, among them `one_add_mul_le_pow` (−2 ≤ a), `Real.abs_exp_sub_one_sub_id_le` (|x| ≤ 1), `Nat.ModEq.eq_of_abs_lt`, `LinearMap.IsIdempotentElem.isCompl`, `Submodule.prodEquivOfIsCompl`, `Finset.dens_biUnion`, `Nat.card_pi` (finite index). The pinned Tau Ceti has no relative rank and no packing statement.
- Sibling citations checked: 59 items on *Needs:* lines (table above), each section opened and found to state what is used; the three length-category roadmaps were read in their accepted designs on the board, which the earlier repair settled as their present owners (its F01), and that reason stands: the ids and clauses cited are there. Ownership of Up, Close and environments, and of the finite packing, was searched by object in the roadmaps on main and in the open pull requests: no other owner.
- Dependency check:

      depcheck: 153 roadmaps, 794 edges, 0 problem(s)

- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
      sections: 0 finding(s) against 94c5e3c05e7b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Policy: no pull-request number, process word, `lemma`, `set_option`, gap or machine path in the README or the Lean file; the package's change is its own folder; both additions are sections of this roadmap (0.28, 0.29) with their records.
- Filed text: 27 sections and the Scope, statuses, sources and end-goal paragraphs compared; departures: R01

Source independence: 18 passages compared with 2 sources (9 of OAI26TSF at its locators, 9 docstrings and definitions of OAI26lib), none shared beyond a run of 5 words; largest share OAI26lib, on all 30 Locators lines (OAI26TSF on 9); contents compared with OAI26lib's file list and OAI26TSF §§11.3 and 12.3–12.4: sections restate one to three files each, layers are not the library's folders (Geo spreads over Layers 1, 3, 4 and 5), order forced by the *Needs:* lines except Layer 5 after Layer 4: independent.

Research link: the cube obstruction and the one-bit step are the finite design behind the veto of ObstructionToMixingPartIII, which the formal assemblies of OpenAI (2026) take as input toward zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; README Summary and OAI26TSF Theorem 12.9.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the headlines are declarations of openai/math, lean/OAI/NumberTheory/EllipticRank (Cube.absurd, Move.reciprocity, lead_fog, tail_inj, card_lane; read at commit 25d68c0), their general forms derived in the README; no refereed source. Field: mathematics.

## Not verifiable

- The three length-category suppliers have no package and no pull request; their sections were read in the accepted designs only, so a renumbering when they are packaged would not show here.
- ObstructionToMixingPartII, ObstructionToMixingPartIII and SimultaneousArithmeticRealization have no accepted text; what the Downstream consumers section says they use, and the section numbers given for them, could not be checked (C01 for the last).
- The estimates of 4.19(b), 4.21(c) and 4.22(b)–(c) were checked for their arithmetic and against the library's statements, not rederived step by step; no Lean was run.

## Source issues

- none

## For the human reviewers

- Licence: the definitions and the seven statements of `Suggested.lean` restate, under other names, declarations of openai/math (Geo/Stage.lean Stage, Geo/Medium.lean Medium, Geo/Tuning.lean lead_fog, Geo/Assign.lean tail_inj, Geo/Lanes.lean card_lane); `sources.toml` records the repository as Apache-2.0.
- Licence: both sources are unpublished and machine-written (the README says so in its Conventions and References); the manuscript is compared only, and the library is the sole source of the statements.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3d808ba62fb79eaeb3fd9a25849caeaa1bf6aed3", "job": "RT-ObstructionToMixing~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
