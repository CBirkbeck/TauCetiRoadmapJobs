# Review of ObstructionToMixing (pull request #9253 at f5caab5)
**Verdict:** accepted

**Summary.** Accepted: no findings. The stated results I recomputed hold: the reciprocity identity, the toll and tax factorisation of the price ratio, the packing inequality, the lane count for every medium, the constant 1744·σ ≤ 184631443·δ of the stencil inequality, the glyph counts, and 837 small schedules of the two-register coder. `Suggested.lean` elaborates with `sorry` as its only warning, and its definitions agree with the formal library they restate. There are three small corrections (a sentence of the description about prerequisites, a Lean statement that covers only part of 1.5(a), and the description of the library's sampling lemma in 4.20) and one format note. One licence question is left for the human reviewers.

## C01 — The description says that every roadmap named in the README that is not on main is a consumer, but the three HyperfiniteLengthCategories roadmaps are prerequisites

The description reads: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are not on main. They appear on the *Needs:* lines of 0.29 (README line 95), 2.9–2.12 and 2.30 (lines 371, 401, 431, 459, 485), and they are not among the pull requests the merge-order paragraph lists. They exist so far only as accepted designs on the board, not on main and not in an open pull request. So a reader of the description cannot tell that Layer 0's packing and all of Layer 2 rest on roadmaps the repository does not yet contain.

Suggested text: "Roadmaps on main are cited by name. 0.29 and Layer 2 also rest on HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII, which precede this roadmap in the merge order but are not yet on main or in a pull request. The other roadmaps named in the README are consumers or are named for comparison."

## C02 — 1.5 calls `CountShape.IsMove.price_ratio_eq` clause (a), but the Lean states only part of (a)

The Conventions (line 50) and 1.5 (line 232) say that (a) is `CountShape.IsMove.price_ratio_eq`. The theorem (`Suggested.lean` lines 209–213) states four things: the factorisation (1 − toll)^d·(1 − tax)^8, the bounds of toll and tax in [0, 1], and price(t) ≤ price(s). It does not state lanes(t) = 2^k·lanes(s) or the middle form 2^k·(B(t)/B(s))^d·(P(s)/P(t))^(d+8). An implementer who reads "(a) is …" would expect all of (a) in the formal statement. Either change line 232 to "the factorisation of (a), the bounds on toll and tax and price(t) ≤ price(s) are `CountShape.IsMove.price_ratio_eq`", or add the two missing clauses as conjuncts.

## C03 — The 4.20 locator describes the library's sampling lemma as being for "the same statement", but its hypotheses and conclusion differ from ApproximateNashEquilibria §3.1

Line 721 says that the library proves (a) with "its own sampling lemma XTR/Empirical.lean empirical, an exponential-potential argument for the same statement". `empirical` assumes 10 ≤ b, |f| ≤ b on the support, log #I ≤ b and b^8 ≤ n, and it gives a two-sided error 1/b. ApproximateNashEquilibria §3.1 assumes log #J < 2kε² and gives a one-sided bound. A reader who goes to compare the two routes is misled. Suggested: "with its own two-sided sampling lemma, XTR/Empirical.lean empirical, proved by an exponential potential under other hypotheses".

## N01 — The *Needs:* lines cite the three HyperfiniteLengthCategories roadmaps without the section sign

For example, line 371 has `HyperfiniteLengthCategoriesPartIII 3.12`, where the house style asks for `HyperfiniteLengthCategoriesPartIII §3.12`. The Conventions bullet at line 39 explains the bare form. Three of these ids, 2.8, 3.13 and 3.14 of HyperfiniteLengthCategoriesPartIII, are also section numbers of this roadmap. Once those roadmaps can be read on main or in a pull request, would you add the signs?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.28 Up/Close, valid environment | a = 1, y = 1, x = 1/2 and x = 0; d = 1000, s = 10⁻⁶, zmin = M = 10^6000, ε = 10^−60000 | 1 ≤ e/2 ≈ 1.359 holds; 1 ≤ e·0 fails; d²s = 1, εM¹⁰ = 1; matches the library's Env.Valid and Ratio laws | holds | none |
| 0.29 packing (Lean `packing_by_relative_rank`) | coordinate lines in Kⁿ; three lines in K²; ℤ×ℤ lexicographic chain; n = 0 | n ≤ n; 3 − 3 = 0 ≤ 2, without e: 3 ≤ 2 false; (1, −1) ≤ (1, 0); 0 ≤ v(D) − v(⊥) | holds | none |
| 1.2 shapes, moves, erase | base shape; erase_red at base | bits = 0; no full non-fog hue after erasing, so s is returned; same guard as the library's Shape.erase | holds | none |
| 1.3(d) reciprocity (headline; Lean `dial_reciprocity`) | symbolic; P(e) = 21/10, B(e) = 19/10, q(s_i) = 3/2, q(k) = 5/4; k = 0 | LHS = (q − 1)(1 − (P_e − 1)(B_e − 1)); 1/400 = 1/400; without q(k) 1121/1200; 0 = 0 | holds | none |
| 1.5(a) price ratio (Lean `price_ratio_eq`) | general move | 1 − tax = P(s)/P(t) from P(t) = P(s) + Q·x(k); 1 − toll = q·P(s)B(t)/(P(t)B(s)); q(k)^d = 2^k | holds; Lean covers part of (a) | C02 |
| 1.6 unit, signal, count (Lean `fog_drop`) | terminal counts; n_mark = 0; n_red = n_blue = 0 with n_mark = marker | count 48, 1, 0; both sides of (b) are (log 2)³/2·(N⁻⁴⁰ + (n_r + n_b − w)n_m·N⁻²⁶⁰); library lead_fog has bound N⁻⁴³ | holds | none |
| 2.8 glyphs and boards | one fixed glyph; pair(red, 000, mark, 001 / 011) | 3375, 675, 45, 1 at cross 0–3, 3420 orthogonal; cross 2 board, cross 1 not; library Compat has the same cases | holds | none |
| 2.10 completions and drops | the exponents of (b) and (e) | pop¹⁴¹·signal/pop²⁰⁰ = signal/pop⁵⁹ ≤ δ; pop¹⁰⁰·signal/pop¹²⁰ = signal/pop²⁰; with cost /pop¹⁰⁰: signal·pop⁴¹ | holds | none |
| 2.11 faces and inks | counts of one(mark, x), the three pairs; leakages | 1, 1, 1, 0; (σ − 8δ) − 12δ = σ − 20δ; (σ + 3δ) − (σ − 8δ) = 11δ; library Ink.diagonal and off agree | holds | none |
| 2.12(c), (d) cube obstruction (headline), stencil inequality | 4096 glyphs, 49 slots; x = 000 against y = 000, 001, 011, 111 | 4096·45076 + 147 = 184631443; ratio 105866.65 < 10⁶; decode∘encode = 2, 1, 0, −1 times id | holds | none |
| 3.14 boxes | bounds on target and rate | target ≥ K·10/11 ≥ 2 so T ≥ 1; rate ≥ (3/5)(11/12) = 11/20; library Laser definitions agree term by term | holds | none |
| 3.16/3.17(c) coder injectivity (headline; Lean `assign_tail_injective`, `ncard_tails_le`) | 837 schedules: A ∈ {3, 4, 5}, K = 5–9, bypass ∈ {1, 3, 5}, d ≤ 3; floor-buckets at K = 7, T = 9, width 4 | 0 failures (widths, modes, liveness, injectivity, probe, tails); with floors, tickets 0 and 3 collide | holds | none |
| 4.19 retention | the library's statements | z_retention and x_retention at s³⁰⁰; x_retention_ge and shift_retention_le at A⁻¹⁸⁵, as in the README | holds | none |
| 4.20 regular suites | hypothesis of the sampling theorem | 2kε² = 2A³⁰⁶ > log 2 + A⁴⁷ ≥ log #J; library Atlas = fine and n ≤ s⁻¹⁰⁰⁰⁰; Regular at A⁻⁴⁷ | holds; the locator's wording is inexact | C03 |
| 4.21 decoding automaton | count of faces; boost | 2·A⁴⁰⁰·N²⁰⁰·4A·A⁵⁰⁰ = 8A⁹⁰¹N²⁰⁰ ≤ A⁹⁵⁰; boosted coordinates in [−1/2, 1/2] and [7/2, 9/2], gap 3 | holds | none |
| 4.22 scores and separators | weights; separator freedom | 400·404²·N⁵⁰⁰⁴⁰⁰·e^(−400N⁴⁰) < 1; interior thresholds force b, the end thresholds leave intervals | holds | none |
| 5.23 idempotent splittings | P(a, b) = (a, 0) on 𝔽₂²; X = ℤ with P = id | masses 2·2 = 4; write((1, 0), (0, 1)) = (1, 1); 0·1 = 0 = Nat.card ℤ | holds | none |
| 5.24 blocks and steps | N = 2⁴⁰ | log₂((N¹⁴⁰ + 1)·4096)⁴ ≤ 22452 < 40000 = log₂ A²; #steps ≤ 4A² ≤ A³ | holds | none |
| 5.26(d), (e) lanes for every medium (headline; Lean `card_lanes`) | cylinder bijection; existence of a medium | x ↦ (wipe, read) with inverse write; compatible lights apart: red/blue and blue/mark share a glyph, red/mark have even cross, fog uses disjoint rows | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.29 | HyperfiniteLengthCategoriesPartIII 0.21 | yes (design) | yes: CRLF-III §§2.1–2.3 read in Γ | |
| 0.29 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes (#7443 head) | yes: (b), (d), (e) | |
| 1.7 | SieveMethodsAndPrimePatterns §0.11a | yes (main) | yes: Davenport, n = 1, H = 1 | |
| 1.7 | ActivationOfProjectedProductsPartII §4.14(e) | yes (#8982 head) | yes: knots, bound, cover, gap | |
| 2.9 | HyperfiniteLengthCategories 2.4 | yes (design) | yes: internal types | |
| 2.9 | HyperfiniteLengthCategories 2.5 | yes (design) | yes: transfer, ★ | |
| 2.9 | HyperfiniteLengthCategories 3.6 | yes (design) | yes: [n], internal cardinality, values | |
| 2.9 | HyperfiniteLengthCategories 3.7 | yes (design) | yes: hyper arithmetic | |
| 2.9 | HyperfiniteLengthCategories 4.9 | yes (design) | yes: legal elements | |
| 2.9 | HyperfiniteLengthCategories 4.10 | yes (design) | yes | |
| 2.9 | HyperfiniteLengthCategories 4.11 | yes (design) | yes: closure rules | |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.1 | yes (design) | yes: ≼, ≺ | |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes (design) | yes: scales, moderate; Check "at ⊥ moderate means finite" | |
| 2.9 | HyperfiniteLengthCategoriesPartII 2.6 | yes (design) | yes: R_G, res | |
| 2.9 | HyperfiniteLengthCategoriesPartIII 1.2 | yes (design) | yes: signatures, product wires, eval, single | |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (design) | yes: length categories | |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (design) | yes: subobjects, dim | |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (design) | yes: maps, images, kernels | |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (design) | yes: End V a ring | |
| 2.10 | HyperfiniteLengthCategories 2.5 | yes (design) | yes | |
| 2.10 | HyperfiniteLengthCategories 4.9 | yes (design) | yes | |
| 2.10 | HyperfiniteLengthCategories 4.10 | yes (design) | yes | |
| 2.10 | HyperfiniteLengthCategories 4.11 | yes (design) | yes | |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | yes (design) | yes: (a), (b) | |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.7 | yes (design) | yes: (d) small types | |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes (design) | yes: (b) residue sums | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (design) | yes | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (design) | yes: (c) rank–nullity | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (design) | yes: (d) joins | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.19 | yes (design) | yes: (b) peeling | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.20 | yes (design) | yes: (a)–(c), third bound of (c) | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (design) | yes: modularity | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (design) | yes: (a) D monotone | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (design) | yes: (c) | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (design) | yes: (b), (c) | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (design) | yes: (b) | |
| 2.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes (design) | yes: (b) | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (design) | yes: (a) | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (design) | yes: (c) strict increase | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (design) | yes: (c), (d) | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (design) | yes: (a) | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (design) | yes: (b) | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (design) | yes: (b), (c) product, single, eval | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (design) | yes: (c) dim ΠU = Σ dim U_i | |
| 2.30 | HyperfiniteLengthCategories 3.6 | yes (design) | yes: (c) values of [n] | |
| 2.30 | HyperfiniteLengthCategories 4.9 | yes (design) | yes | |
| 2.30 | HyperfiniteLengthCategories 4.11 | yes (design) | yes: (b) | |
| 2.30 | HyperfiniteLengthCategoriesPartII 4.12 | yes (design) | yes: (a) | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 1.2 | yes (design) | yes | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (design) | yes | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (design) | yes: (a) inverses, composites | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (design) | yes: (a) | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (design) | yes: (b) inverse | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (design) | yes | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 5.19 | yes (design) | yes: (d) | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 5.20 | yes (design) | yes: route of (a) | |
| 3.18 | ActivationOfProjectedProductsPartII §4.14(e) | yes (#8982 head) | yes | |
| 4.20 | ApproximateNashEquilibria §3.1 | yes (main) | yes: log #J < 2kε², one-sided | |
| 4.22 | ActivationOfProjectedProductsPartII §4.14(e) | yes (#8982 head) | yes: uniqueness | |

- Source locators checked: all locators of the 15 sampled sections, in 31 library files opened at commit 25d68c0. Every named declaration is present, and no file contains `sorry` or an axiom. In OAI26TSF: Theorem 11.23 (p. 315), §11.3.1 (p. 316), Theorem 12.9 (p. 338), Definition 12.10 (p. 339), Lemma 12.12 and Definition 12.13 (p. 340), §12.4.2 (p. 341), Definition 12.14 and its two paragraphs (pp. 342–343), and the single-bit paragraph (p. 343). Pages and content agree.
- Library declarations opened at the pin: `Real.add_one_le_exp`, `Real.abs_exp_sub_one_sub_id_le`, `one_add_mul_le_pow` (with −2 ≤ a), the nine `Finset.dens` laws, `Fintype.card_piFinset`, `Fintype.card_pi`, `Int.card_Icc`, `Nat.ModEq.eq_of_abs_lt`, `LinearMap.IsIdempotentElem.isCompl`, `Submodule.prodEquivOfIsCompl`, `AddMonoidHom.toIntLinearMap`, `Nat.card_prod`, `Nat.card_pi`, `Nat.card_congr` and `Finset.sum_range_id_mul_two`, all present. Mathlib has no density product formula over `piFinset`. No library near-match proves any of the 80 declarations.
- Cross-roadmap citations resolved: 59 in the table above. The HyperfiniteLengthCategories citations were read in the accepted designs. Prose citations also resolve: SamplingFromExpandingNetsPartII §4.19(b), HyperfiniteLengthCategoriesPartII §5.14 (EjS), HyperfiniteLengthCategories §0.14, and ActivationOfProjectedProducts §1.1(a).
- Automatic checks: none failed. Dependency check: `depcheck: 154 roadmaps, 800 edges, 0 problem(s)`. Section check: 0 findings, reading CRLF-III and APP-II at their pull-request heads. Elaboration of `Suggested.lean`: seven `sorry` warnings, nothing else. The file has no `variable` or `include`, and the elaborated types of the seven theorems match their README statements.
- Filed text: 27 sections compared, with the scope paragraph and the end goal; departures: none. The filed citations of SimultaneousArithmeticRealization §§1(a) and 3 are carried by 0.28, because that roadmap is neither in the merge order nor on main; this is recorded as a planned section of this roadmap.
- Overlap check: read SamplingFromExpandingNetsPartII, GlobalAndLocalRegisters, ActivationOfProjectedProductsPartIV, RestrictionSpacesOfStations and SamplingFromExpandingNets (the lists for main and for results are empty); nothing shared. The environments and Up/Close of 0.28 are also planned by SimultaneousArithmeticRealization, a board design outside the merge order, and 0.28 says so. No other roadmap on main or at an open head defines them.
- Downstream use: cube obstruction 2.12(c), 7 clauses: scale → HyperfiniteLengthCategoriesPartII §1.2; signature and length category → HyperfiniteLengthCategoriesPartIII §§1.2, 2.4; object, Sub V, End V → HyperfiniteLengthCategoriesPartIII §§3.9, 3.13; internal stage and scenes → 1.1, 2.8, HyperfiniteLengthCategories §§2.4–2.5; R_G, res, pop → HyperfiniteLengthCategoriesPartII §2.6; legality → HyperfiniteLengthCategories §4.9; "no cube" → 2.9–2.12 with 0.29. Not statable at the pins, as the docstring says.
- Downstream use: reciprocity 1.3(d), 6 clauses: stage → `MixingStage`; shapes → `CountShape`; move → `CountShape.IsMove`; q, x → `qFactor`, `xRise`; P, B, defect → `dialP`, `dialB`, `defectOf`; erase → `eraseAt`. Lane count 5.26(d), 6 clauses: medium → `TapeMedium`; board → `GlyphBoard`; block → `GlyphBoard.blockAt`; width, rank → `laneWidth`, `blockRank`; On → `TapeMedium.IsOn`; lanes → `CountShape.laneCount`.

Source independence: 20 passages compared with 2 sources (10 at the manuscript's locators, 10 against the library's statements and docstrings); none shared beyond formulas, standard names and lists of hypotheses that admit one wording. Largest share: OAI26lib, 33 of 45 source citations. Contents compared with OAI26TSF Chapter 12 and with the OAI26lib EllipticRank file tree: independent. The layer order is the one the *Needs:* lines force, and the layers are named by their mathematics.

Research link: the headlines are steps of the OpenAI collection's machine-written, unrefereed development (OAI26TSF, 2026, §12.4.2 and Lemma 12.12, whose role the cube obstruction takes; OAI26lib EllipticRank). The collection's assemblies toward finiteness of Tate–Shafarevich groups take the veto of ObstructionToMixingPartIII as a hypothesis. This rests on the README's Summary and Scope and on OAI26TSF §12; no refereed source states these results.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection”) meets published mathematics, personal mathematics and importance and fit: the four headlines and the central notions are in OAI26lib (openai/math, lean/OAI/NumberTheory/EllipticRank); 0.29, 2.12(d) and 5.26(e) rework its proofs. Field: mathematics. No cited author or owner (OpenAI) matches CBirkbeck.

## Not verifiable

- The locators of 2.30 (HX/Advance.lean, RankCircuits/HX/Factor.lean) and the library files outside the sample were not opened.
- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII were read in their accepted board designs. They are not on main or in a pull request, so their numbering is not yet fixed in the repository.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` restates OAI26lib definitions field for field under new names: Geo/Shape, Chip, Pitch, Price, Tuning, Laser, Funnels, Engine, Assign, FW/Board and Geo/Medium (for instance Medium's fields bound, recover and rewrite become read_lt, read_write and write_read). openai/math is under Apache-2.0, with the copyright placeholder unfilled.
