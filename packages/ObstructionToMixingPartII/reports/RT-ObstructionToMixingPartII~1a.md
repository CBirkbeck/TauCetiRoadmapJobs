<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46477#issuecomment-8097331452 -->
Red team round 1 pass a (claude) of 2be6069

Verdict: accepted

**Source independence:** 12 passages compared with 2 sources (the seven lines of 4.22 and the statements of 1.1, 1.3(b), 1.7(b)–(c), 3.11 and 3.14 against the manuscript and the library's declarations), none shared beyond single terms and formulas; largest share OAI26lib, 21 of 28 locator lines; contents compared with OAI26lib (a file tree, no table of contents: 33 files in two folders against 21 sections in four layers, in the order the needs lines 1.3 → 1.4, 1.5 → 1.6 → 1.7, 2.8 → 2.9 → 2.10, 3.11 → 3.13 → 3.14 → 3.15 and 4.16 → 4.20 → 4.21 force) and with the contents of OAI26TSF (its Sections 8.1 and 12.4, of which 4.22 alone speaks): independent.

**Research link:** Through ObstructionToMixingPartIII the roadmap supplies the formalised "Obstruction to mixing" theorem (OpenAI 2026, Theorem 12.9 of the Tate–Shafarevich preprint), an input of the collection's assemblies on elliptic L-functions and Tate–Shafarevich groups; rests on the README's Summary and OAI26TSF Theorem 12.9.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): the four headlines and every central notion are carried by the OpenAI mathematics collection (openai/math: Lean library at commit 25d68c0 and 2026 preprint, unrefereed, read in the repository), meeting the tests of published mathematics, personal mathematics and importance. Field: mathematics. No source author is the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Two small corrections and two format notes, none blocking. Every statement of 1.1–4.21 was recomputed (table below), every supplier citation of the 22 needs lines was opened, the cited Mathlib declarations were opened at the pin, and the manuscript and 19 files of the formal library were read at their locators. One supplier, SimultaneousArithmeticRealization, is a design under review and is not in the merge order: an earlier repair marked that point not actionable in this package, its reason holds, and it is reported to the human reviewers, not raised again.

## C01 — The envelope e(p) is an environment of ObstructionToMixing §0.28(a), and the README never says that this is the environment of SimultaneousArithmeticRealization §1.1(a) to which Fits is applied

A reader of 2.10(c) meets Fits(e(p), stock(p)), where Fits takes an environment of SimultaneousArithmeticRealization §1.1(a) (Conventions, "Environments and stocks", line 35), while e(p) is defined in ObstructionToMixing §1.1 as "the environment (0.28(a))" of that roadmap. The two definitions agree (a natural number d and reals s, zmin, M, ε, with the same six clauses of validity; the second adds only the abbreviation δ = ε·s^20), and ObstructionToMixing §0.28 says that its section belongs with what SimultaneousArithmeticRealization plans. But the Conventions bullet "Logarithmic comparison" (line 36) records this agreement for Up and Close only. Add "environments and their validity" to its last sentence: "ObstructionToMixing §0.28 states environments, validity and the same two notions with the same calculus, and e(p) and the results of ObstructionToMixing cited below are read with them."

## C02 — 4.21(a) states the atlas bound for the source board only, while the route of 4.21(c) needs it at the target board as well

In 4.21 (line 599), with f a step from s to t, clause (a) reads "ν(s) is an atlas size". The route of (c) (line 607) applies ObstructionToMixing §4.19(a) to keepZ on the grid of t, whose size is ν(t), and that clause is stated for fine n only; so the implementer needs s^(−450) ≤ ν(t), which (a) as written does not give. The route of (a) already proves it for every board: the interval [(3/5)·s^(−500), (5/3)·s^(−500) + 1] comes from P, B ∈ [3/2, 5/2], which holds for every shape, and the library's declaration (OAI26lib Geo/Balance.lean, atlas) is stated for an arbitrary board. State (a) as "ν(u) is an atlas size for every board u"; the filed clause, at the source board, is then its instance u = s.

## N01 — The Check "Level zero" of 1.5 explains a case the section's hypothesis excludes

1.5 proves (a)–(e) "for a good frame R at z" (line 181), which gives z ≥ s^10·zmin > 0; the Check (line 206) says the last clause of (a) asks z > 0 because radius(0) = 0. The two density clauses of (a) do not depend on R: saying so ("the last two clauses of (a) hold for every real z ≥ 0, without a frame") would make the Check's case reachable.

## N02 — Four of ObstructionToMixing's words are used without their section

On(u, x) in the Check of 4.20 (line 590), pool(s, i) and read(·, ·) in 4.20 (lines 572 and 576) and bypass in the Check of 4.21 (line 620) are ObstructionToMixing §§5.26 and 3.14's; the Conventions list of that roadmap's notions (line 38) does not name them. One clause there would do.

## Verified sound

**Declarations of `Suggested.lean` (0).** The file has one module docstring, the namespace and no declaration; no `set_option`, no `sorry`, no `lemma`. Its one import, `Mathlib.Data.Matrix.PEquiv`, exists at the pin. There is therefore no signature to elaborate and no `#check` comparison to make.

**Headline theorems (step 8).** The README names four: panel activation 1.7(c); the fit 2.10(c); the ready gates 3.12, 3.14, 3.15; the stakes 4.16(c), 4.21(b), (d). The docstring names each with the carrier it lacks. I checked the pins by object: neither Mathlib nor Tau Ceti has an environment, cell, brick or stock in this sense, an angular measure on slopes, an activation problem or matrix certificate, a length category at a scale, or a stage (grep for the structures and for `CellCone`, `angularConst`, `LengthCategory`, `ActivationProblem`, `MixingStage`: no hit). The nearest to statable is 4.16(c). ObstructionToMixing's own Lean file shows that stages, shapes, dials, prices, boards and media can be written with real bodies, but it takes about forty definitions over some 250 lines to reach a medium, and 4.16(c) would need those again plus nodes, shares and stakes, in a file that may not import that roadmap's module. That is not "a few simple definitions", so I accept the docstring's account. Nothing in the file is padding.

**Adversarial pass (51 Checks recomputed; 21 sections; values on each side).**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Up/Close witness | (0, 2, 1), (log 2, 2, 1), Close(0, x, y) | 2 ≤ 1 false; 2 ≤ 2 true; x ≤ y ≤ x, x ≥ 0 | holds | none |
| Conventions, order of a product | a = E₁₀, b = diag{0} on two slots of one colour | mul(a, b) = a, mul(b, a) = 0; transpose model: E₀₀E₀₁ = E₀₁, E₀₁E₀₀ = 0 | stated law and reversed law separated | none |
| 1.1 API | a = b = 0; u + (−u) | scalar(0) = 2·scalar(0) ⇒ 0; scalar(u) + scalar(−u) = scalar(0) = 0 | holds (maps form a group, HyperfiniteLengthCategoriesPartIII §3.12(a)) | none |
| 1.1 Checks | V = 0; gate ≡ 0 on length 1; scalar ≡ id | 0 = id; ker 0 = 0⁻¹(⊥) = ⊤ ≠ ⊥ as dim ⊤ = 1; id = 2·id fails | holds | none |
| 1.1 against the library | fields of OAI26lib Housing/Action.lean, Action | 12 fields, the same hypotheses on each law (three for each additivity) | same | none |
| 1.2(a)–(d) | identity + identity; v with one entry across colours; stock with no slot | entry 2 > 1; mul(identity, v) = v joins two colours; only matrix 0 | holds | none |
| 1.3(d) | empty family; two pieces sharing an input; I = ∅ | union empty, table 0; edge (x, y′, z′) not in P₁; (cols) gives #J ≤ 0, (full) gives P_x = ∅, (rows) 0 ≤ #R | holds | none |
| 1.3(b) against the library | OAI26lib Housing/Panel.lean, Valid | 31 fields; margin = s^100; (cols), (rows), (room), (select) as stated | same | none |
| 1.4 | X = Y₁ = Y₂ = {x}; stock with no slot | c < 2c; weight(all) = 0 | holds | none |
| 1.5(a) | d = 1000, s = 10⁻⁶ | (d + 8)s^500 = 1008·10⁻³⁰⁰⁰ ≤ s^498 = 10⁻²⁹⁸⁸; (d + 8)s² ≤ 2s^(3/2) | holds | N01 |
| 1.5(b) | extreme p in the envelope | \|p_i − z\| ≤ 3/(2s), \|p_k\| ≤ s⁻³ + ε, \|p_∗\| ≤ 1/s, all ≤ s⁻¹⁰; z ≥ s^10·zmin ≥ s^50·zmin | holds | none |
| 1.5(c) | k = 1 ± εs⁹, c at distance 2M/s¹⁰ | εs⁹·2M/s¹⁰ ≤ s⁴·(s¹⁰/M)/4 ⇔ 8εM² ≤ s¹⁵; (1 − s⁴/4)(1 − s¹⁰⁰) ≥ 1 − s⁴/2 | holds | none |
| 1.5(d), (e) | t_a = 2 = p_a; T = 1 ± εs⁵⁰ | \|p_a t_a − 1\| = 3; εs⁵⁰(1 + δ) ≤ εs³⁰/2; εs⁵⁰(1 + 2d) ≤ εs¹⁰/2 | holds; \|t_a\| = 1 needed | none |
| 1.6(a)–(d) | t = s and t = 10 | levels s·zmin ≥ s¹⁰zmin, 11M ≤ M/s¹⁰; widths in [s/M, 11] ⊆ [s¹⁰/M, 1/s] | holds | none |
| 1.7 specification | s = 10⁻⁶ against ActivationOfProjectedProductsPartII §4.14(c) | q = 10⁻¹² ≤ 10⁻⁶; h = ε·10⁻⁶⁰ ≤ q; δ = ε·10⁻¹²⁰ ≤ qh = ε·10⁻⁷²; P = 10⁶⁰⁰ ≥ 10¹²; 7 ≤ 12 axes | valid | none |
| 1.7 block validity | t = 1/2; by widths 6w/P | (3/2)⁷(1 + t^(k+1)/t^k) = (3/2)⁸ ≈ 25.63; \|q_∗ − δ\| ≤ 3εs¹¹⁰ ≤ s²δ; \|χ − 1\| ≤ εs⁵⁰ ≤ εs¹⁰/8; P²⁰⁰·#J·N ≤ s⁹⁹⁰·#I | every clause of §4.14(c) met | none |
| 1.7(b) chain | tol = s; tol > 4/3 | s⁴⁹⁸ + s² ≤ s/4; 10⁴s² ≤ s/100; (1 − 10⁴s²)(1 − 3tol/4) − (1 − tol) = tol/4 − 10⁴s²(1 − 3tol/4) ≥ 0 for every tol ≥ s | holds | none |
| 1.7(b), (c) against the library | OAI26lib Housing/Activate.lean | Valid.load at width s²; mass at s⁴⁹⁸; claim with 3·tol/4; Piece.Packed.ready with the README's two hypotheses | same | none |
| 1.7 Checks | D = ∅; the empty piece | claim 0 = mass; a valid block with columns and lanes has rows, members and hence an edge, so claim 0 < (1 − tol)·log 2·mass(h) | holds | none |
| 2.8 | L = 1/32; j = H − 1 | H = 1 > 17/32; 4^(17L) = e^(23.6L) ≤ e^(40L); (3/10)s⁻²⁰ ≥ 1; counts zmin⁴, zmin⁷, zmin³²¹, zmin³²³, zmin³³¹ within zmin¹⁰, zmin²⁰, zmin⁴⁰⁰, zmin⁴⁵⁰, zmin⁵⁰⁰ | holds | none |
| 2.9 | base shape; layer 3; step along blue | (0, 1, w, 0, 0, 0); (0, 0, 1, 0, 0, 0); paint(t) = paint(base) + stripe(blue); total/2 ≤ 2zmin⁻⁶⁰ ≤ s¹⁰⁰⁰ | holds | none |
| 2.10 | x = z; dummy with active tag 0 | plug widths 0 < 1/M, \|σ_a\| = 0; shift at H equal to 1 breaks Fits; span ≥ 1/(404dK); target ≤ 40400K; labels ≤ 7zmin¹⁰⁰⁰ ≤ M | holds | none |
| 3.11 | sl(X) = ∅; jump = 1/4 and 10 | Close(a, 0, y) ⇒ y = 0; widths in [κz_X/8, 20κz_X]; core(rz) ⊆ box(Z) as (1 − s¹⁰⁰)e^(2s⁴⁸⁰) ≤ 1; every clause of validity of the drum panel | holds | none |
| 3.12 | payloads at layer j | echo_j·4^(jd)·4^(−j(d+8)) = 1; H/(H − 1) ≤ 1 + 1/(2L) ⇔ H − 1 ≥ 2L; s ≤ e^(−n) ≤ 1/L | holds | none |
| 3.13 | P = 3/2, 5/2 | jumps P − 1 ∈ [1/2, 3/2], 4/P − 1 ∈ [3/5, 5/3], 3; tag 1: +1, −1, 0; counts balance with 4⁸ | holds | none |
| 3.14, 3.15 | each kind of slot and label; X = Z = ∅ | one constituent per hub input, stage input, hub output, stage output, cable, flash; open-layer slots all inputs; over(j) empty in the march | split; holds | none |
| 4.16 | all nodes; sh/#shares | 1/2; the unhalved normalisation gives 1; (d + 1)s⁴⁸⁰ ≤ s⁴⁵⁰; coin ≥ 1/(4A²) ≥ 1/A³ | holds | none |
| 4.17 against Mathlib | op(π), op(rev π), diag(P) as matrices of f_π.symm, f_π, ofSet P | toMatrix f i j = 1 iff f i = j; (toMatrix f·M) i j = M (f i) j; (M·toMatrix f) i j = M i (f.symm j); swap squared = diag{1, 2} | identities as stated | none |
| 4.18 | four shares, b = {1,2}, c = {3}; b = {1,2,3}, c = {2,3} | a = {1,2,3}, #a = 3; a = {3}, #a = 1 = 3 + 2 − 4 | holds | none |
| 4.19 | N = 2⁴⁰ | 2·10⁷ ≤ 1.1·10¹²; (log 2)³ = 0.3330 ≥ 2/N; signal = (log 2)³/(2N⁴⁰) makes each bound close; the identity of the full fog expands term by term | holds | none |
| 4.20 | k = n; k = 0; n = 0 | scene; ∅; both sides 0 (no lane); C/I ≤ 2/rows; 2s⁴⁵⁰ + A⁻³⁸ ≤ A⁻³⁵ | holds | none |
| 4.21 | bounds of ν; main terms of (c) | 3/5 ≥ s⁵⁰; (C/I)·retained·α on both sides after price(t) = price(s)·2α/(1 + t)⁸ and the target size 2I; (1/2)·A⁻¹²⁰ ≤ A⁻¹⁰⁰ | holds | C02 |
| 4.22 | seven lines against the manuscript | see the locators below | each describes its passage | none |

**Supplier citations (96, one row for each item of the 22 needs lines that cites another roadmap).** The length-category designs and SimultaneousArithmeticRealization are board texts: the first three in the board tree, the last in its design submission, read at three heads whose Layer 1 differs only in one sentence of §1.6(g) and one locator line.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SimultaneousArithmeticRealization 1.1 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | environments and Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits; API payload(x^h) = payload(x) |
| 1.1 | SimultaneousArithmeticRealization 1.2 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | tables with G(z, x, y), signed cell tables, scalars, identity, mul, post, pre, Missing, Vote and Square, cellSector, brickSector, activation(G, h), mass(h), Ready with its quantifier over D, h, N; API closure laws |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes, design on the board | yes | germs at bounded support; internal types |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes, design on the board | yes | transfer and the quotation ★ |
| 1.1 | HyperfiniteLengthCategories 4.9 | yes, design on the board | yes | spaces, laws, plots, legal elements |
| 1.1 | HyperfiniteLengthCategories 4.10 | yes, design on the board | yes | legality on internal types |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, design on the board | yes | the horizon and the scales |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, design on the board | yes | signatures |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, design on the board | yes | length categories at a scale with signature kx |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, design on the board | yes | objects, subobjects, ⊥, ⊤, dim; (c) dim U = 0 iff U = ⊥ |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, design on the board | yes | (a) maps, id, composite, sum, zero, abelian group; (b) f⁻¹(V), ker f = f⁻¹(⊥) |
| 1.2 | SimultaneousArithmeticRealization 1.2 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | tables with G(z, x, y), signed cell tables, scalars, identity, mul, post, pre, Missing, Vote and Square, cellSector, brickSector, activation(G, h), mass(h), Ready with its quantifier over D, h, N; API closure laws |
| 1.3 | SimultaneousArithmeticRealization 1.1 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | environments and Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits; API payload(x^h) = payload(x) |
| 1.3 | SimultaneousArithmeticRealization 1.2 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | tables with G(z, x, y), signed cell tables, scalars, identity, mul, post, pre, Missing, Vote and Square, cellSector, brickSector, activation(G, h), mass(h), Ready with its quantifier over D, h, N; API closure laws |
| 1.3 | SimultaneousArithmeticRealization 1.3 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | Up, Close; (i)–(v): widening, transitivity, products, powers, inverses, finite sums at one width, absolute bounds |
| 1.4 | SimultaneousArithmeticRealization 1.1 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | environments and Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits; API payload(x^h) = payload(x) |
| 1.4 | SimultaneousArithmeticRealization 1.3 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | Up, Close; (i)–(v): widening, transitivity, products, powers, inverses, finite sums at one width, absolute bounds |
| 1.4 | SimultaneousArithmeticRealization 1.4 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | (a), (b), (d): cones of the sectors are {CellCone}, {BrickCone}; good cells solid with payload > 0; x^h good for |h| ≤ 1 |
| 1.5 | SimultaneousArithmeticRealization 1.1 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | environments and Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits; API payload(x^h) = payload(x) |
| 1.5 | SimultaneousArithmeticRealization 1.2 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | tables with G(z, x, y), signed cell tables, scalars, identity, mul, post, pre, Missing, Vote and Square, cellSector, brickSector, activation(G, h), mass(h), Ready with its quantifier over D, h, N; API closure laws |
| 1.5 | SimultaneousArithmeticRealization 1.3 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | Up, Close; (i)–(v): widening, transitivity, products, powers, inverses, finite sums at one width, absolute bounds |
| 1.5 | SimultaneousArithmeticRealization 1.4 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | (a), (b), (d): cones of the sectors are {CellCone}, {BrickCone}; good cells solid with payload > 0; x^h good for |h| ≤ 1 |
| 1.5 | SimultaneousArithmeticRealization 1.5 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | (a) norm bound at z ≥ s^50·zmin with coordinates ≤ s^(−10); (b) factor identity; (c) Close(s^498, mass(cellSector x), factor·payload(x)) |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, open head 9924448 | yes | Mom, sectors, cones, angular measure with density c·‖dir x‖^(−(d+2)), 0 < mass(K) ≤ 1 |
| 1.6 | SimultaneousArithmeticRealization 1.1 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | environments and Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits; API payload(x^h) = payload(x) |
| 1.6 | SimultaneousArithmeticRealization 1.4 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | (a), (b), (d): cones of the sectors are {CellCone}, {BrickCone}; good cells solid with payload > 0; x^h good for |h| ≤ 1 |
| 1.7 | SimultaneousArithmeticRealization 1.2 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | tables with G(z, x, y), signed cell tables, scalars, identity, mul, post, pre, Missing, Vote and Square, cellSector, brickSector, activation(G, h), mass(h), Ready with its quantifier over D, h, N; API closure laws |
| 1.7 | SimultaneousArithmeticRealization 1.3 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | Up, Close; (i)–(v): widening, transitivity, products, powers, inverses, finite sums at one width, absolute bounds |
| 1.7 | SimultaneousArithmeticRealization 1.4 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | (a), (b), (d): cones of the sectors are {CellCone}, {BrickCone}; good cells solid with payload > 0; x^h good for |h| ≤ 1 |
| 1.7 | SimultaneousArithmeticRealization 1.5 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | (a) norm bound at z ≥ s^50·zmin with coordinates ≤ s^(−10); (b) factor identity; (c) Close(s^498, mass(cellSector x), factor·payload(x)) |
| 1.7 | SimultaneousArithmeticRealization 1.6 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | (g) q_∗ ∈ [(1 − s^8)δ, (1 + s^8)δ] at a nonzero entry of a signed cell table of a stock with Fits |
| 1.7 | ActivationOfProjectedProductsPartII §4.14 | yes, open head 63c359e | yes | (a) activation problems, range; (c) groupings, specifications, blocks with bx, by, bz, validity at M, row clause, claim, activates; (e) knots with bound, cover, spacing |
| 1.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, open head 9924448 | yes | Mom, sectors, cones, angular measure with density c·‖dir x‖^(−(d+2)), 0 < mass(K) ≤ 1 |
| 2.8 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | stages, constants, envelope e(p); (a) s^(−100000) ≤ zmin, zmin^100000 ≤ M; (b) e(p) valid; (c) (s^(−10000))^d ≤ zmin |
| 2.8 | ObstructionToMixing §1.2 | yes, open head b5de37a | yes | hues, capacities w ≤ full_i ≤ spec, shapes, counts |
| 2.8 | ObstructionToMixing §1.3 | yes, open head b5de37a | yes | dials P, B; (c) P, B ∈ [3/2, 5/2] |
| 2.8 | ObstructionToMixing §1.7 | yes, open head b5de37a | yes | (a) frequencies and the product formula; (b) factor 2, Close for floors and ceilings when 1 ≤ (a/2)·x |
| 2.8 | ObstructionToMixing §2.8 | yes, open head b5de37a | yes | boards, pending hues, push; (a) a push within capacity is a move by k |
| 2.8 | ObstructionToMixing §3.13 | yes, open head b5de37a | yes | rises, t, u, h = 1 − u, I, α; (a) 1/(100d) ≤ t, u ≤ 100/d, P(dst) = (1 + t)P(src), B(dst) = h·B(src), price ratio 2α/(1 + t)^8; (c) I ≤ zmin, lanes ≤ zmin |
| 2.8 | ObstructionToMixing §5.24 | yes, open head b5de37a | yes | blocks, steps, block(s, i); 1 ≤ #boards ≤ A², #steps ≤ A³ |
| 2.8 | ObstructionToMixing §5.26 | yes, open head b5de37a | yes | media, On, Lanes, cylinders, pool(s, i); (c) source (s, I) and target (t, 2I) cylinders with one pool; (d) #Lanes(s) = lanes(s); (e) for every medium |
| 2.8 | SimultaneousArithmeticRealization 1.3 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | Up, Close; (i)–(v): widening, transitivity, products, powers, inverses, finite sums at one width, absolute bounds |
| 2.9 | SimultaneousArithmeticRealization 1.1 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | environments and Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits; API payload(x^h) = payload(x) |
| 2.9 | ActivationOfProjectedProductsPartII §4.14 | yes, open head 63c359e | yes | (a) activation problems, range; (c) groupings, specifications, blocks with bx, by, bz, validity at M, row clause, claim, activates; (e) knots with bound, cover, spacing |
| 2.9 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | stages, constants, envelope e(p); (a) s^(−100000) ≤ zmin, zmin^100000 ≤ M; (b) e(p) valid; (c) (s^(−10000))^d ≤ zmin |
| 2.9 | ObstructionToMixing §1.2 | yes, open head b5de37a | yes | hues, capacities w ≤ full_i ≤ spec, shapes, counts |
| 2.9 | ObstructionToMixing §1.3 | yes, open head b5de37a | yes | dials P, B; (c) P, B ∈ [3/2, 5/2] |
| 2.9 | ObstructionToMixing §2.8 | yes, open head b5de37a | yes | boards, pending hues, push; (a) a push within capacity is a move by k |
| 2.9 | ObstructionToMixing §5.24 | yes, open head b5de37a | yes | blocks, steps, block(s, i); 1 ≤ #boards ≤ A², #steps ≤ A³ |
| 2.10 | SimultaneousArithmeticRealization 1.1 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | environments and Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits; API payload(x^h) = payload(x) |
| 2.10 | ActivationOfProjectedProductsPartII §4.14 | yes, open head 63c359e | yes | (a) activation problems, range; (c) groupings, specifications, blocks with bx, by, bz, validity at M, row clause, claim, activates; (e) knots with bound, cover, spacing |
| 2.10 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | stages, constants, envelope e(p); (a) s^(−100000) ≤ zmin, zmin^100000 ≤ M; (b) e(p) valid; (c) (s^(−10000))^d ≤ zmin |
| 2.10 | ObstructionToMixing §3.13 | yes, open head b5de37a | yes | rises, t, u, h = 1 − u, I, α; (a) 1/(100d) ≤ t, u ≤ 100/d, P(dst) = (1 + t)P(src), B(dst) = h·B(src), price ratio 2α/(1 + t)^8; (c) I ≤ zmin, lanes ≤ zmin |
| 2.10 | ObstructionToMixing §3.14 | yes, open head b5de37a | yes | cut, band, side, span, target, T; (b) side·K = band·h/(1 + t), T ≤ target |
| 2.10 | ObstructionToMixing §3.15 | yes, open head b5de37a | yes | rows, R, C, good; Close(s^500, C, R/(1 + t)^8), rows·R ≤ 2I, Close(A^(−38), (good/I)·price(src), price(dst)), good ≤ I |
| 2.10 | ObstructionToMixing §3.17 | yes, open head b5de37a | yes | Pass = [0, bypass), YID = [0, T)^d |
| 2.10 | ObstructionToMixing §3.18 | yes, open head b5de37a | yes | cy, keepX, keepZ; (a) |ymid| + span/2 ≤ (1 − cut)·u/2 |
| 2.10 | ObstructionToMixing §5.24 | yes, open head b5de37a | yes | blocks, steps, block(s, i); 1 ≤ #boards ≤ A², #steps ≤ A³ |
| 2.10 | ObstructionToMixing §5.26 | yes, open head b5de37a | yes | media, On, Lanes, cylinders, pool(s, i); (c) source (s, I) and target (t, 2I) cylinders with one pool; (d) #Lanes(s) = lanes(s); (e) for every medium |
| 3.11 | SimultaneousArithmeticRealization 1.1 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | environments and Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits; API payload(x^h) = payload(x) |
| 3.11 | SimultaneousArithmeticRealization 1.3 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | Up, Close; (i)–(v): widening, transitivity, products, powers, inverses, finite sums at one width, absolute bounds |
| 3.12 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | stages, constants, envelope e(p); (a) s^(−100000) ≤ zmin, zmin^100000 ≤ M; (b) e(p) valid; (c) (s^(−10000))^d ≤ zmin |
| 3.12 | SimultaneousArithmeticRealization 1.3 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | Up, Close; (i)–(v): widening, transitivity, products, powers, inverses, finite sums at one width, absolute bounds |
| 3.13 | ObstructionToMixing §1.3 | yes, open head b5de37a | yes | dials P, B; (c) P, B ∈ [3/2, 5/2] |
| 3.13 | SimultaneousArithmeticRealization 1.3 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | Up, Close; (i)–(v): widening, transitivity, products, powers, inverses, finite sums at one width, absolute bounds |
| 4.16 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | stages, constants, envelope e(p); (a) s^(−100000) ≤ zmin, zmin^100000 ≤ M; (b) e(p) valid; (c) (s^(−10000))^d ≤ zmin |
| 4.16 | ObstructionToMixing §1.5 | yes, open head b5de37a | yes | lanes = 2^(bits + 4cat), price = lanes·B^d/P^(d+8) |
| 4.16 | ObstructionToMixing §1.6 | yes, open head b5de37a | yes | unit, signal = (log 2)³/(2N^40), count; (a) Close(N^(−58), price, unit) fog-free, Close(10^6·N^(−40), price, unit); (c) the full-fog bound N^(−43) |
| 4.16 | ObstructionToMixing §1.7 | yes, open head b5de37a | yes | (a) frequencies and the product formula; (b) factor 2, Close for floors and ceilings when 1 ≤ (a/2)·x |
| 4.16 | ObstructionToMixing §5.24 | yes, open head b5de37a | yes | blocks, steps, block(s, i); 1 ≤ #boards ≤ A², #steps ≤ A³ |
| 4.16 | ObstructionToMixing §5.26 | yes, open head b5de37a | yes | media, On, Lanes, cylinders, pool(s, i); (c) source (s, I) and target (t, 2I) cylinders with one pool; (d) #Lanes(s) = lanes(s); (e) for every medium |
| 4.16 | SimultaneousArithmeticRealization 1.3 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | Up, Close; (i)–(v): widening, transitivity, products, powers, inverses, finite sums at one width, absolute bounds |
| 4.17 | SimultaneousArithmeticRealization 1.1 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | environments and Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits; API payload(x^h) = payload(x) |
| 4.17 | SimultaneousArithmeticRealization 1.2 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | tables with G(z, x, y), signed cell tables, scalars, identity, mul, post, pre, Missing, Vote and Square, cellSector, brickSector, activation(G, h), mass(h), Ready with its quantifier over D, h, N; API closure laws |
| 4.19 | ObstructionToMixing §1.6 | yes, open head b5de37a | yes | unit, signal = (log 2)³/(2N^40), count; (a) Close(N^(−58), price, unit) fog-free, Close(10^6·N^(−40), price, unit); (c) the full-fog bound N^(−43) |
| 4.19 | SimultaneousArithmeticRealization 1.3 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | Up, Close; (i)–(v): widening, transitivity, products, powers, inverses, finite sums at one width, absolute bounds |
| 4.20 | ObstructionToMixing §1.7 | yes, open head b5de37a | yes | (a) frequencies and the product formula; (b) factor 2, Close for floors and ceilings when 1 ≤ (a/2)·x |
| 4.20 | ObstructionToMixing §3.13 | yes, open head b5de37a | yes | rises, t, u, h = 1 − u, I, α; (a) 1/(100d) ≤ t, u ≤ 100/d, P(dst) = (1 + t)P(src), B(dst) = h·B(src), price ratio 2α/(1 + t)^8; (c) I ≤ zmin, lanes ≤ zmin |
| 4.20 | ObstructionToMixing §3.15 | yes, open head b5de37a | yes | rows, R, C, good; Close(s^500, C, R/(1 + t)^8), rows·R ≤ 2I, Close(A^(−38), (good/I)·price(src), price(dst)), good ≤ I |
| 4.20 | ObstructionToMixing §3.18 | yes, open head b5de37a | yes | cy, keepX, keepZ; (a) |ymid| + span/2 ≤ (1 − cut)·u/2 |
| 4.20 | ObstructionToMixing §4.19 | yes, open head b5de37a | yes | (a) for fine n: Close(s^300) of the keepZ frequency to retained and of the keepX frequency to retained·α |
| 4.20 | ObstructionToMixing §4.20 | yes, open head b5de37a | yes | suites, Regular(n, S); (a) existence for fine n ≤ s^(−10000) |
| 4.20 | ObstructionToMixing §4.21 | yes, open head b5de37a | yes | Good(S, a, x); (a) frequency of ¬Good at most A^(−120) for fine n and regular S |
| 4.20 | ObstructionToMixing §5.24 | yes, open head b5de37a | yes | blocks, steps, block(s, i); 1 ≤ #boards ≤ A², #steps ≤ A³ |
| 4.20 | ObstructionToMixing §5.26 | yes, open head b5de37a | yes | media, On, Lanes, cylinders, pool(s, i); (c) source (s, I) and target (t, 2I) cylinders with one pool; (d) #Lanes(s) = lanes(s); (e) for every medium |
| 4.20 | ObstructionToMixing §5.27 | yes, open head b5de37a | yes | (c) #pool = bypass, bijection of lanes with Pass × [0, m); (d) for every medium |
| 4.20 | ActivationOfProjectedProductsPartII §4.14 | yes, open head 63c359e | yes | (a) activation problems, range; (c) groupings, specifications, blocks with bx, by, bz, validity at M, row clause, claim, activates; (e) knots with bound, cover, spacing |
| 4.20 | SimultaneousArithmeticRealization 1.3 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | Up, Close; (i)–(v): widening, transitivity, products, powers, inverses, finite sums at one width, absolute bounds |
| 4.21 | ObstructionToMixing §1.3 | yes, open head b5de37a | yes | dials P, B; (c) P, B ∈ [3/2, 5/2] |
| 4.21 | ObstructionToMixing §3.13 | yes, open head b5de37a | yes | rises, t, u, h = 1 − u, I, α; (a) 1/(100d) ≤ t, u ≤ 100/d, P(dst) = (1 + t)P(src), B(dst) = h·B(src), price ratio 2α/(1 + t)^8; (c) I ≤ zmin, lanes ≤ zmin |
| 4.21 | ObstructionToMixing §3.15 | yes, open head b5de37a | yes | rows, R, C, good; Close(s^500, C, R/(1 + t)^8), rows·R ≤ 2I, Close(A^(−38), (good/I)·price(src), price(dst)), good ≤ I |
| 4.21 | ObstructionToMixing §4.19 | yes, open head b5de37a | yes | (a) for fine n: Close(s^300) of the keepZ frequency to retained and of the keepX frequency to retained·α |
| 4.21 | ObstructionToMixing §4.20 | yes, open head b5de37a | yes | suites, Regular(n, S); (a) existence for fine n ≤ s^(−10000) |
| 4.21 | ObstructionToMixing §4.21 | yes, open head b5de37a | yes | Good(S, a, x); (a) frequency of ¬Good at most A^(−120) for fine n and regular S |
| 4.21 | ObstructionToMixing §5.26 | yes, open head b5de37a | yes | media, On, Lanes, cylinders, pool(s, i); (c) source (s, I) and target (t, 2I) cylinders with one pool; (d) #Lanes(s) = lanes(s); (e) for every medium |
| 4.21 | SimultaneousArithmeticRealization 1.3 | yes, design submission on the board (heads 82ffd1f, d96a925, 0a2018a; Layer 1 identical) | yes | Up, Close; (i)–(v): widening, transitivity, products, powers, inverses, finite sums at one width, absolute bounds |

Beside the needs lines I opened the citations made in prose: ObstructionToMixing §0.28 (Up, Close and environments, C01), HyperfiniteLengthCategoriesPartII §5.14 (the scales EjS of the consumer note), HyperfiniteLengthCategoriesPartIII §3.9(c) and §3.12(b) (the Check of 1.1), SamplingFromExpandingNetsPartII §4.19 (the sampling theorem), ObstructionToMixingPartIII (its sections 4.11 and 6.21 exist; a consumer, not a supplier), and ten of the disambiguations under "Words with other meanings" (ActivationOfProjectedProductsPartII §§3.12 and 4.15(b), ActivationOfProjectedProductsPartIV §2.4, ActivationOfProjectedProductsPartV §3.13, PressureLawsAndTaggedPacketsPartV §2.3, PressureLawsAndTaggedPacketsPartIV §2.2, PressureLawsAndTaggedPackets §1.1, ObstructionToMixing §§2.9 and 4.21, SimultaneousArithmeticRealization §§2.8, 3.13 and 3.14): each names the object said.

**Pinned declarations (21 opened).** `PEquiv.toMatrix_apply`, `PEquiv.toMatrix_mul_apply`, `PEquiv.mul_toMatrix_apply`, `PEquiv.toMatrix_trans`, `PEquiv.toMatrix_refl` (Mathlib/Data/Matrix/PEquiv.lean), `PEquiv.symm_symm`, `PEquiv.self_trans_symm`, `PEquiv.symm_trans_self`, `PEquiv.ofSet`, `PEquiv.ofSet_univ` (Mathlib/Data/PEquiv.lean), `PartialEquiv.symm`, `PartialEquiv.ofSet`, `Finset.exists_subset_card_eq`, `Finset.card_compl`, `Fintype.equivOfCardEq`, `Fintype.card_fun`, `finsum_eq_sum_of_fintype`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Nat.floor_le`, `Nat.lt_floor_add_one`: all present, and the five matrix laws say what 4.17 reads from them (the direction of `toMatrix` and of `symm` checked on op(π) and op(rev π)).

**Locators.** OAI26TSF, 9 of 9: Definitions 8.5 and 8.6 on printed p. 169 (OAI26TSF lines 8346, 8371), Definitions 8.7–8.9 on p. 170 (lines 8397, 8401, 8421), Theorem 12.9 on p. 338 (line 16847) with its requirements and "Repeating the matrices" on p. 339 (line 16880; the running head of that page reads 339), §12.4.2 on p. 341 (line 16979) with the layers and the link tag on the same page (line 17002 and the two lines after), "Lengths of repeated copies" on p. 345 (line 17191). OAI26lib: 19 of the 33 files named were read at commit 25d68c0 (Housing/Action, Closure, Panel, Frame, Activate; Geo/Tower, Population, Inventory, Bobbin, Limits, Yards, Pad, Walk, Stake, Switch, Basket, Faces, Expose, Balance), and the declarations named for them at 1.1, 1.3, 1.7, 2.8, 3.11, 3.12, 3.14, 3.15, 4.16–4.21 are there with the README's statements.

**Policy and build order.** The package changes only its own folder (`additions.json` is empty, and the diff against main lists no other roadmap's folder); no pull-request number, process narrative, `lemma` or `set_option` in the README or the Lean file; every section has a needs line, a Locators line and a status; the forward use of 3.15 in a Check of 1.1 is marked as used by that Check only. No gap token and no "must provide" line.

Dependency check, output:

    depcheck: 157 roadmaps, 817 edges, 0 problem(s)

Sections check, output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e); ObstructionToMixing (#9253 at b5de37a)
    sections: 0 finding(s) against 8adc4cb04764 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**The supplier that is a design under review.** The first review of this package found that SimultaneousArithmeticRealization, cited by the needs lines of eighteen sections, is neither on main, nor an open roadmap pull request, nor in the merge order; the repair marked it not actionable in this package, because that roadmap's design submission states every cited section and its admission to the merge order is the intake's decision. I checked the reason and it holds: the design's sections 1.1–1.6 state each clause used (table above), none of its needs lines cites this roadmap, and the filed text (board issue 41707, "Owned elsewhere and not restated") places those objects there. The point is settled and is not raised again; it is listed for the human reviewers.

**Ownership.** No overlap is reported with an open pull request, and none of the closest roadmaps (ObstructionToMixing, ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartII and PartIII, ActivationOfProjectedProductsPartII) states actions of a stock, packs, the stock of a stage, bobbins, parades or stakes; the words they share with this roadmap are separated in the Conventions. Clauses 1.2(c)–(d) repeat closure laws of SimultaneousArithmeticRealization §1.2 and say so, with the citation, in the clauses and under Scope and ownership.

Filed text: 22 sections compared; departures: none

## Not verifiable

- Fourteen files of OAI26lib named in Locators lines were not opened (Housing/Pack, Weight, Sums, PanelFrame, Canon, DeclareACT, Block, Cert; Geo/Paint, Booth, Lights, Drum, Routes, Sample): their declaration names are unchecked. The statements they are cited for were recomputed above.
- No Lean was run: the file has no declaration.
- The status "proved in the collection's Lean development" was read from the library's text (closed proof terms in the 19 files opened); nothing was built.
- SimultaneousArithmeticRealization and the three HyperfiniteLengthCategories texts are designs; their section ids may change when they are packaged, and the citations then follow them.
- InterpolationAtRetainedPlacesPartIII and VerticalFluxReductionPartII and PartIII exist on the board as filed targets only, so what the Downstream consumers section says they use could not be compared with a text of theirs.

Source independence: 12 passages compared with 2 sources (the seven lines of 4.22 and the statements of 1.1, 1.3(b), 1.7(b)–(c), 3.11 and 3.14 against the manuscript and the library's declarations), none shared beyond single terms and formulas; largest share OAI26lib, 21 of 28 locator lines; contents compared with OAI26lib (a file tree, no table of contents: 33 files in two folders against 21 sections in four layers, in the order the needs lines 1.3 → 1.4, 1.5 → 1.6 → 1.7, 2.8 → 2.9 → 2.10, 3.11 → 3.13 → 3.14 → 3.15 and 4.16 → 4.20 → 4.21 force) and with the contents of OAI26TSF (its Sections 8.1 and 12.4, of which 4.22 alone speaks): independent.

Research link: Through ObstructionToMixingPartIII the roadmap supplies the formalised "Obstruction to mixing" theorem (OpenAI 2026, Theorem 12.9 of the Tate–Shafarevich preprint), an input of the collection's assemblies on elliptic L-functions and Tate–Shafarevich groups; rests on the README's Summary and OAI26TSF Theorem 12.9.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): the four headlines and every central notion are carried by the OpenAI mathematics collection (openai/math: Lean library at commit 25d68c0 and 2026 preprint, unrefereed, read in the repository), meeting the tests of published mathematics, personal mathematics and importance. Field: mathematics. No source author is the pull request's author.

## Source issues

- none

## For the human reviewers

- **Supplier not yet admitted.** SimultaneousArithmeticRealization, cited by eighteen sections (1.1–1.7, 2.8–2.10, 3.11–3.13, 4.16, 4.17, 4.19–4.21), is a design under review on the board and is absent from the merge order; this roadmap cannot merge before it.
- **Licence.** Every statement restates declarations of openai/math (Apache-2.0, machine-written, files without a copyright line), by file and declaration name; `Suggested.lean` declares nothing, so no Lean text is taken over.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2be60691d67efb994374c8398f9d3c0f209bb36a", "job": "RT-ObstructionToMixingPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x75"} -->
