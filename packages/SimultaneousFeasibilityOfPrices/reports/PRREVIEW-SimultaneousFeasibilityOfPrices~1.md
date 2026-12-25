# Review of SimultaneousFeasibilityOfPrices (pull request #8975 at 4f70ccd)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, and it concerns ownership, not the mathematics. The README declares the stitching of tests (1.21) owned here. The filed text, and the accepted design of ActivationOfProjectedProducts (which comes just before this roadmap in the merge order), put it in that roadmap's 2.3(d), so the family now has two owners of one notion. I found no mathematical error in the sampled sections, the four headline theorems, the two Lean statements or the ConvexAnalysisAndDuality §1.5 addition. There are two small corrections and one format note, none blocking. One licence question is left for a human.

## R01 (P2) — The README declares the stitching of tests owned here, but the filed text and ActivationOfProjectedProducts (earlier in the merge order) put it in that roadmap's 2.3(d)

**Why it matters.** Two roadmaps of the family now plan the same notion, at different generality: 2.3(d) there takes an exact second test, and 1.21 here a test at any ports. Their consumers have already split between them:
- SimultaneousFeasibilityOfPricesPartIII cites "SimultaneousFeasibilityOfPrices §1.21" for the local core of a stage (its README, line 581).
- SimultaneousFeasibilityOfPricesPartIV cites "ActivationOfProjectedProducts §§2.3(d)" for its stitching step (its README, line 213).

ActivationOfProjectedProducts stands immediately before this roadmap in the merge order. Its stitch inequality for kits (its 2.3) needs the notion, and it cannot take it from a later roadmap. So "owned here" cannot hold in the present order.

**How I know.**
- The filed text (board issue 41540) lists stitching under "Owned elsewhere" as ActivationOfProjectedProducts Part I §3(d), and cites it in the needs of its §§3 and 10.
- The accepted design of that roadmap on the board states stitching in its 2.3(d). Its Scope and ownership owns "stitched tests and the stitch inequality (2.3)", and its Downstream consumers says this roadmap is to use stitching (2.3(d)).
- Here, Scope and ownership says "The stitching of tests (1.21) is owned here" (line 664) and lists it among what this roadmap owns (line 655).
- The filed citation cannot be written yet. ActivationOfProjectedProducts has no text on main or in an open pull request, and a needs line citing "ActivationOfProjectedProducts §2.3" does not resolve.

**The smallest change.** Keep 1.21 as stated. Replace the ownership sentences at the start of the last paragraph of Scope and ownership (line 664), and the entry "the stitching of tests (1.21)" at line 655, with one sentence. Put the same sentence at the head of 1.21. It would say that the section belongs in ActivationOfProjectedProducts Layer 2 (its 2.3(d)) and is stated here until that roadmap's text is in the repository. 2.3(d) is stated there for an exact second test, which covers every use here: each second test in 1.3(c), 2.10(c)–(e) and 5.18 has exact reads only. The clauses of 1.21 that 2.3(d) does not state, (d) and (f) for instance, would stay here as consequences. If the maintainers instead place this roadmap before ActivationOfProjectedProducts, the sentence would say that that roadmap cites 1.21.

## C01 — ConvexAnalysisAndDuality §1.5 is also added by the pull request of SimultaneousFeasibilityOfPricesPartII

That pull request (#8496, at 2c424ca) appends `### 1.5 Alternatives for convex sets` at the same place in ConvexAnalysisAndDuality Layer 1, with the same two statements in other words; this pull request adds the section with its two Lean declarations. The second to merge renumbers its addition and its citations (here 4.16, 4.17(d)(i), the supplier contract and the docstring of `Suggested.lean`).

## C02 — The description says that every roadmap it does not list as a dependency is a consumer, which the README contradicts

The sentence "everything else named in the README is a consumer, not a prerequisite" is wrong. The README names roadmaps that are neither:
- ActivationOfProjectedProducts: the filed text cites it for stitching (R01), and Scope and ownership leaves the stitch inequality for kits to it.
- PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartXI: the Conventions name them only because they use the same words for other objects.
- PressureLawsAndTaggedPacketsPartV: Scope and ownership names it for a comparison.

A correct wording would be "every other roadmap the README names is a consumer, or is named for ownership or comparison only".

## N01 — ConvexAnalysisAndDuality's Downstream consumers gains no entry for the new §1.5

The supplier's list of downstream consumers does not name this roadmap. An entry would say that SimultaneousFeasibilityOfPrices uses the first headline of §1.5 in 4.16 and 4.17(d)(i).

## Verified sound

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b), `Shape.card_cell_le_of_injective` | m = 2, α with two slots of colour c, β with one; m = 1 | #Sig α = 4 > #Sig β = 2, no injection; m = 1: zero map injective, 2 > 0 | true under `1 < m`, which the Lean carries | none |
| 1.1(f), `card_colour_le_of_injective` | A_c = {0}; identity of ℤ/2 across colours c ≠ c′; A = ℤ/3 with 2 and 3 slots | 1 point each side, yet 2 > 1; F∘e_c = id, e_c∘F = 0; 9 ≤ 27 | both `Nontrivial` and commuting needed, both in Lean | none |
| 1.21 stitching and its Check | Ω = {0, 1}, X = ex(a, id), Y = ex(b, id), dry ports | non-constant generators have depth ≤ a + b; ex(a + b, id) stitched, ex(a + b + 1, id) not | (a)–(f) are OAI Stitch.up, pull, shift, tap, sum, of_mem, left | ownership: R01 |
| 1.3 laws and Checks | p = 0; p = 1; cold scaling at k = 0 | 0 meets all laws (err ≥ 0); p = 1 gives p(c, v, 0, 0) = 1 ≠ 0; retimed test and reveals(0) each ≤ the other, both sides 0 | true; Laws.lean fields match | none |
| 1.5 scale witness | J = l = 2^30, M = 2^1966080; J = 10^6 | 1966080 ≤ 2^30 = 1073741824; 65536·log₂(10^6) ≈ 1 306 241 > 10^6 | scale exists; none at J = 10^6 | none |
| 1.6 fair bit | Ω = {0, 1}, β = id; Ω = {0, 1, 2}, f the indicator of 1 | 2·(1/2) = 0 + 1; 2·(1/3) = 2/3 ≠ 1 | Check true | none |
| 1.7 contract, Checks | s = ∅; idle trade reset(nil, nil) | zero table blanket iff each rate(a) within 1/M; honest iff −2L·diff(nil, nil) ≤ slack(0) = 1/M | Contract.lean matches field by field | none |
| 2.9 Same, Check | one slot, alphabet {0, 1}: ex(1, sym), ex(2, sym) | only reindexing has b = id; ex(1, sym) determines only constants at depth 2 | not Same, Check true | none |
| 2.10 unmixing, Check | f = u₁, h = id, a > 0 | separating generators have depth ≤ 0 + (−a) < 0; target reads u₂ at depth 0 | not stitched; unmix, dpi match DPI.lean | none |
| 3.12 wallet laws, Checks | additive cold prices, n = 2, 3; kernel production | loss = max(0, (n−2)c + 2c − nc) = 0; s.rate + proj(x) = wr(x) | true; Bank.lean fields match (a)–(e) | none |
| 3.13 against Theorem 9.9 | OAI26TSF p. 237 constants, p. 238 theorem, pp. 238–240 | "at most M instances of Q1–Q7 and H1–H5"; M = exp(d^0.001), L = e_16, δ = 1/e_15 | locators and comparison true | none |
| 4.14 reduction to books (headline) | M = 2, X = 1, n = 2; s with M tickets | M·X + 2 = 4 ≤ M²X = 4; T·(M²)^J = T³; M·M⁵ = M⁶ ≤ T; M + 1 ≤ M² | route true; `of_books` matches | none |
| 4.15 atoms, Check | M = 2; book with one cash trade; one joint at v | #atoms ≤ M² + M·M = 8 ≤ M³ = 8; atoms(v) = {nil}; {nil, A} | atoms a Finset; Check true | none |
| 4.16 and ConvexAnalysisAndDuality §1.5 | {(−1, 0)}; {(−2, 1), (1, −2)}; ι empty; segment (2, −1)–(−1, 2) | p = (0, 1), value 0; p₂ ≥ 2p₁ ≥ 4p₂ forces p = 0; empty sum 0 ≠ 1; end values 3a − 1, 2 − 3a | route from both Hahn–Banach forms checked; Lean agrees with OAI `frequencies` | none |
| 4.17 threat (headline) | weights (1/3, 2/3), (1/2, 1/2), T = 3; J ≥ 34 | (1, 2), total 3; (2, 2), total 4 ≤ 5; T/(2M) = M^(J−1)/2 ≥ M^32; count M^32 gives < M^31 | excess ≥ −M^24 − M³ − 1/M − M²/G ≥ −M^30; true | none |
| 5.18 starts, Check | one slot, a = −1, 0, 1 | −r − ε ≤ fare ≤ −r + ε; 0 ≤ fare ≤ 0; r − ε ≤ fare ≤ r + ε | true | none |
| 5.19 substitution, Check | f constant, a = 1; x = y = one(t) | 0 ≤ 0 + diff − r + ε, so diff ≥ r − ε; diag gives ≤ r + G(ε + fee) | true; Exchange.lean matches | none |
| 5.20(d) discrepancy through an execution (headline) | G = 12, 11, 5 | coefficients G² − 2G, G² − 2G + 10, G² − 2G − 10, G² − 12G: 120, 130, 110, 0; fee −11 at 11; 5 at G = 5 | true for G ≥ 12; every scale has G ≥ 10^6 | none |
| 5.20(b) buffers and rebates | x = y = one(s, α) | delta ≥ 18ε against −2ε unbuffered; rebate gap ≤ Σ wt·B·delta ≤ l²·delta | true | none |
| 5.20 Shannon comparison | X = Y a fair bit; φ = id and φ = 0 | H(X − Y) = 0 < log 2 ≈ 0.6931; route gives H(X − Y) ≥ H(X), ≥ H(Y) | true; also EntropyAndSourceCoding §1.4 (PressureLawsAndTaggedPacketsPartV) with W trivial | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, #7656 at 4300cfd | yes: reads, tests, exact reads | |
| 1.21 | PressureLawsAndTaggedPackets §1.6 | yes | yes: Can, the order, pull-backs | |
| 1.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, #8422 at 9924448 | yes: (o) transitivity, shifts, ex(d, f) ≤ ex(e, f) for d ≤ e | |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes: (o) | |
| 2.10 | PressureLawsAndTaggedPackets §1.6 | yes | yes: lower depths, reveals | |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes: ex(d, f) ≤ T iff T determines f at d | |
| 4.16 | ConvexAnalysisAndDuality §1.5 | yes, added by this pull request | yes: first headline, same hypotheses | also added by #8496 (C01) |

- Locators: all 61 OAI26lib file locators found at 25d68c0 with every declaration named. Statements were read clause by clause in Shape, Stitch, Laws, Contract, Bank, Theorem, Book, Filing, BookReduction, Atom, Sep, Draft, Play, Same, DPI, Exchange, Discrepancy and Risk. 17 OAI26TSF locators checked (pp. 168, 237–243, 246–248; printed page = position). 4 Tao10 locators checked (pp. 4, 5, 8, 9).
- Library at the pins:
  - 16 Mathlib names of the README were checked by `#check`.
  - Tau Ceti `exists_forall_dual_pos_iff` (TauCeti/Geometry/Convex/Cone/Alternative.lean) covers finite families only.
  - The convex-set form exists only as a private step of TauCeti/Statistics/Decision/CompleteClass.lean.
  - Neither library has tests (searched at f98bd9c3).
- Citations: the 8 supplier citations above resolve. Every id of this roadmap that SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV and SimultaneousArithmeticRealizationPartIV cite exists here.
- Automatic checks:
  - Gate: OK, every counter 0.
  - Dependency check: "132 roadmaps, 636 edges, 0 problem(s)".
  - Section check: "0 finding(s)".
  - A probe needs line citing ActivationOfProjectedProducts §2.3 is UNRESOLVED (no roadmap of that name).
- Elaboration:
  - `Suggested.lean` elaborates with the two `sorry` warnings only. The `#check` types of its four declarations match the README, with no binder lost.
  - The one-tactic probe (`simp`; `exact Nat.card_le_card_of_injective _ hf`) closes neither theorem.
  - ConvexAnalysisAndDuality's `Suggested.lean`, with the two added theorems, elaborates with `sorry` warnings only.
- Fingerprints: none; the roadmap is new.
- Beyond the filed text, all true as checked above:
  - 1.1(f) with `colourProj` and `card_colour_le_of_injective`, and the four Lean declarations.
  - The Checks.
  - The comparisons with PressureLawsAndTaggedPackets §1.7 (1.1, 1.4) and with Tao10 (5.20).
  - The Checks of the §1.5 addition.

Downstream use: the contract of (P, E) (1.7(h)), the conclusion of the inventory theorem of SimultaneousFeasibilityOfPricesPartII. 8 clauses:
- palette → 1.6(c);
- extra → 1.7(a);
- at most M tickets → 1.7(h) with 1.7(a), (e), (g);
- table on C^tok → 1.1(d), 1.2(c), PressureLawsAndTaggedPackets §1.6;
- Blanket → 1.7(b), 1.3(b), 1.4(a);
- Cap → 1.7(f);
- Prices, Cut → 1.7(c)–(d), 1.3(d), 1.4(c), 1.5, Mathlib `convexHull`;
- Honest, Adds → 1.7(e), (g), 1.6(b).

Downstream use: a wallet bank for (P, E) (3.12(e)), the object SimultaneousFeasibilityOfPricesPartIV builds. 5 clauses:
- start → 3.11(b);
- Sound → 3.12(d), with 1.3(c), 3.11(a)–(c), 1.4(c), 1.5, 1.6(b);
- peel → 3.11(b)–(c);
- produce → 3.12(a)–(b), 1.4(a);
- execute → 3.12(c), 1.5.

Downstream use: the reduction to books and the threat (4.14(d), 4.17(d)(iii)), the route of SimultaneousFeasibilityOfPricesPartII. 5 clauses:
- book → 4.14(a);
- Quoted, Solved → 4.14(b);
- separation → ConvexAnalysisAndDuality §1.5;
- plays, debts, earnings, bulk → 4.17(c);
- excess bounds → 4.17(a).

None of these is statable in Lean at the pins, since tests are on neither library; the module docstring says so.

Overlap check: read SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV, SimultaneousArithmeticRealizationPartIV and PressureLawsAndTaggedPacketsPartII (the list on main is empty). Shared objects and their owners:
- Part II's Layer 0: owner this roadmap; Part II says that each of those sections belongs here.
- ConvexAnalysisAndDuality §1.5: added by this pull request and by #8496 (C01).
- Stitching: this roadmap's 1.21 against ActivationOfProjectedProducts 2.3(d) (R01).
- Grids, shapes, scales, rolls and coupons: owner this roadmap; SimultaneousArithmeticRealizationPartIV cites them.
- PressureLawsAndTaggedPacketsPartII: nothing shared.

Filed text: 20 sections compared, with the opening paragraphs, the statuses and the end goal (board issue 41540); departures: R01. Three citations are carried by following their text to its present id:
- PressureLawsAndTaggedPackets §2(a) as §1.6;
- PressureLawsAndTaggedPacketsPartIV §1 as §1.1(o);
- the addition to ConvexAnalysisAndDuality §1.4 as its new §1.5.

Source independence: 24 passages compared with 3 sources, none shared beyond the wording a statement forces:
- OAI26lib statements and docstrings of 15 files;
- OAI26TSF Definition 9.8, Theorem 9.9, Q6 and H3–H5, Definitions 9.17–9.18, 9.21–9.23 and (9.2);
- Tao10 (12), Theorem 1.10 and Lemma 2.1.

The largest share of locators is OAI26lib's, 65 of about 100. Contents were compared with OAI26lib's module tree and with OAI26TSF §§9.2–9.3: independent. The layer order is forced by the needs lines (3.11 needs 2.8; 4.15 needs 2.9–2.10; 5.18 needs 3.11–3.12), and Layers 2–3 have no counterpart in the manuscript.

Research link: the headlines are steps of the inventory theorem, the formal counterpart of OAI26TSF Theorem 9.9 (simultaneous feasibility, p. 238), which the manuscript uses on its route to the finiteness of Tate–Shafarevich groups. The discrepancy of 5.20 is modelled on the Ruzsa distance and its triangle inequality (Tao 2010, (12), (16)). This rests on the README and on OAI26TSF §§9.2–9.3.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for OAI26lib (openai/math at 25d68c0, unrefereed), which carries the four headlines (Palette.of_books, Book.threat, Execution.delta, Shape.card_le); 1.1(f) generalises the last by elementary counting. Field: mathematics. No cited author or owner is the pull request's author.

## Not verifiable

- The pagination of the published Tao10 (Combin. Probab. Comput. 19, 2010) was not read. The README cites arXiv v5, whose numbering and pages I checked.

## Source issues

- **Misprint** in Tao10 at (12), p. 4 (arXiv v5): the source spells the distance's name "Rusza"; it should be "Ruzsa"; affects nothing.

## For the human reviewers

- Licence: in `Suggested.lean`, `Shape` follows OAI26lib EllipticRank/Gems/Shape.lean `Shape` (openai/math at 25d68c0, Apache-2.0, no copyright line in the file). The name and the fields `cell`, `Sig`, `coord`, `coord_smul` are the same. `Shape.card_cell_le_of_injective` has the statement and binders (f, hf, c) of its `Shape.card_le`.
