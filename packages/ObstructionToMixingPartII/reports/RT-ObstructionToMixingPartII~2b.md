<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46477#issuecomment-8098926074 -->
Red team round 2 pass b (claude) of 5d953b2

Verdict: accepted

**Source independence:** 13 passages compared with 2 sources (the seven lines of 4.22, 1.1 and 1.3(b) against OAI26TSF Definitions 8.5–8.9, Theorem 12.9 and §12.4.2; 1.7(b), 1.7(c), the Load step of 1.7 and the panel-activation paragraph of the module docstring against the docstrings and statements of OAI26lib Housing/Activate.lean), none shared beyond formulas and single terms; largest share OAI26lib, 21 of 28 locator lines; contents compared with OAI26TSF (its Sections 8.1 and 12.4, which 4.22 alone speaks of): independent. OAI26lib is a file tree with no table of contents; the order of the sections is the order the needs lines force (1.7 needs 1.3–1.6; 2.10 needs 2.8 and 2.9; 3.12 needs 1.7 and 2.8–2.10; 3.14 needs 3.11–3.13; 4.21 needs 4.16 and 4.20).

**Research link:** the headlines are declarations of the formal library of the OpenAI Math Release (OpenAI, 2026) and give, in that library's form, the activation tests and layered box construction of Definitions 8.5–8.9, Theorem 12.9 and §12.4.2 of its Tate–Shafarevich manuscript (OpenAI, 2026); rests on README 4.22 and on both sources as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the headlines are declarations of openai/math (panel activation opened in Housing/Activate.lean; the others by the file and declaration names of the Locators lines), unrefereed. The field is mathematics: finite combinatorics and real inequalities. No source author is the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and two format notes, none blocking. All eight remarks of round 1 are repaired at this head and no repair introduced an error. The full pass was run again: every statement of 1.1–4.21 was recomputed against the supplier sections as they stand, all 51 Checks were evaluated, the filed text is carried without departure, and `Suggested.lean` correctly declares nothing. The supplier cited most, SimultaneousArithmeticRealization, could be read here only in its filed text; that is a matter for the maintainers (last section), as in round 1.

Source independence: 13 passages compared with 2 sources (the seven lines of 4.22, 1.1 and 1.3(b) against OAI26TSF Definitions 8.5–8.9, Theorem 12.9 and §12.4.2; 1.7(b), 1.7(c), the Load step of 1.7 and the panel-activation paragraph of the module docstring against the docstrings and statements of OAI26lib Housing/Activate.lean), none shared beyond formulas and single terms; largest share OAI26lib, 21 of 28 locator lines; contents compared with OAI26TSF (its Sections 8.1 and 12.4, which 4.22 alone speaks of): independent. OAI26lib is a file tree with no table of contents; the order of the sections is the order the needs lines force (1.7 needs 1.3–1.6; 2.10 needs 2.8 and 2.9; 3.12 needs 1.7 and 2.8–2.10; 3.14 needs 3.11–3.13; 4.21 needs 4.16 and 4.20).

Research link: the headlines are declarations of the formal library of the OpenAI Math Release (OpenAI, 2026) and give, in that library's form, the activation tests and layered box construction of Definitions 8.5–8.9, Theorem 12.9 and §12.4.2 of its Tate–Shafarevich manuscript (OpenAI, 2026); rests on README 4.22 and on both sources as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the headlines are declarations of openai/math (panel activation opened in Housing/Activate.lean; the others by the file and declaration names of the Locators lines), unrefereed. The field is mathematics: finite combinatorics and real inequalities. No source author is the pull request's author.

## Round 1, finding by finding

Round 1 raised no finding; its three small corrections and five format notes were all applied. Each is repaired:

| round 1 remark | repaired passage at this head | state |
| --- | --- | --- |
| pass a, C01: e(p) never identified with an environment of SimultaneousArithmeticRealization §1.1(a) | Conventions, "Logarithmic comparison" (line 36): "ObstructionToMixing §0.28 states environments with the same six clauses of validity … so that e(p) is an environment of SimultaneousArithmeticRealization §1.1(a), the one to which Fits is applied in 2.10(c)" | repaired. The six clauses of ObstructionToMixing §0.28(a) (1000 ≤ d, s > 0, d²·s ≤ 1, s^(−1000) ≤ zmin ≤ M, ε > 0, ε·M^10 ≤ 1) are those of section 1(a) of the filed text of SimultaneousArithmeticRealization |
| pass a, C02: 4.21(a) only at the source board | 4.21(a) (line 601): "ν(s) is an atlas size; more generally, ν(u) is an atlas size for every board u, ν(t) among them"; route (c) names "the grid size ν(s) for keepX and ν(t) for keepZ" | repaired. ν(u) ∈ [(3/5)·s^(−500), (5/3)·s^(−500) + 1] for every shape, P and B lying in [3/2, 5/2] |
| pass b, C01: stage bounds used with no needs item | needs lines of 3.11 (line 387), 3.13 (428), 4.19 (561), 4.20 (584) and 4.21 (612) each carry `ObstructionToMixing §1.1`; so do their Dependencies sentences (lines 482 and 646) and the contract line for §1.1 (line 731) | repaired, and the same omission in 4.20 and 4.21 with it |
| pass a, N01: Check "Level zero" outside the hypothesis | 1.5 (line 189): "The last two clauses of (a) do not use R: for a valid e they hold for every real z ≥ 0 (z > 0 for the last), with no frame given" | repaired. At z ≥ 0 the ratio of the two densities is (1 + s^500)^(d+8) or 0 against 0 |
| pass a, N02 and pass b, N02: read, On, pool, bypass used without their owner | Conventions (line 38): "… Good, bypass, media with their maps read, On, Lanes, cylinders, pool(s, i), passes and freq are ObstructionToMixing's" | repaired. bypass is §3.14 there, read, On and pool(s, i) are §5.26 |
| pass b, N01: docstring says the file states theorems | module docstring (lines 8–11): "This file is where the roadmap's headline theorems are stated … none of them is statable at the pins, for the reasons below, so the file declares nothing" | repaired |
| pass b, N03: radius(0) called a junk value | Conventions, "Junk values" (line 42): "dens(0) = κ/0 = 0 in 1.5 (radius(0) = 0 is an ordinary product)" | repaired |

## C01 — The last line of the Downstream consumers presents three roadmaps as taking the goal as a hypothesis, and none of the three names it

A reader who opens ZerosOfEllipticLFunctions, RankAndOrderOfVanishing or TateShafarevichFiniteness to see how the goal of ObstructionToMixingPartIII enters finds nothing: the last bullet of the Downstream consumers (line 656) says of these three that their "assemblies take the goal as a hypothesis", but TateShafarevichFiniteness on main takes one predicate, the period bound, and the other two, at their open heads, assume statements on zeros and tent sums; none of the three READMEs contains the words mixing, veto, expanding net or hyperreal. What the filed text says (its "Why it matters", board issue 41707) is that the collection's formal assemblies of those results use the obstruction. Would read correctly as "… and, in the source collection's formal assemblies of their end results, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness", which is also what the Summary says.

## C02 — The statuses bullet says every statement of 1.1–4.21 is proved in the collection's development, while Layers 2–4 are stated for every medium and the library works with one

The second sub-bullet of "Sources and statuses" (line 34) lists what is written here beyond the library (the API of 1.1, the general clause 4.17(a), the Checks and the worked values) and leaves out the largest such item: the Conventions on the stage (line 38) state every object and statement of Layers 2–4 for each medium of p, and say that the formal library works with the chosen medium; ObstructionToMixing §5.26 says the same of the library ("the library chooses its medium from hasMedium"). The statements are true at that generality, since the routes use only §§5.26(b)–(d) and 5.27(c) there, which §§5.26(e) and 5.27(d) give for every medium; only the status sentence is short. Add "the passage from the chosen medium to every medium (Layers 2–4)" to that list.

## N01 — The Conventions item "Citing the roadmaps read from their designs" describes the state of four other roadmaps, not this one

Its title, and the unsigned ids it explains (`SimultaneousArithmeticRealization 1.3` on needs lines, beside this roadmap's own 1.3), go out of date when those roadmaps reach the roadmap repository; the ids then take the section sign like those of ObstructionToMixing, and the item can go.

## N02 — n is the stage's number and also a size in 4.20 and 4.21

In 4.20(a) n is the size of a cylinder and in 4.21 an atlas size, while the routes of the same two sections write A = n^500 and s^k = exp(−k·n^40) with the stage's n; the Letters item lists N, M, H, κ and w but not n. Another letter for the two sizes, or a line in Letters.

## Verified sound

**Counts.** Declarations of `Suggested.lean` read: 0 (one import, one module docstring, an empty namespace; no `sorry`, `lemma` or `set_option`). README targets read: 22 sections (1.1–4.22), with the Summary, Conventions, consumers, scope, contracts and references, every line. Locators verified: 9 of 9 of OAI26TSF (Definitions 8.5 and 8.6 on printed p. 169, OAI26TSF lines 8346 and 8371; Definitions 8.7–8.9 on p. 170, lines 8397, 8401, 8421; Theorem 12.9 on p. 338, line 16847, its requirements and "Repeating the matrices" on p. 339, lines 16863–16885; §12.4.2 on p. 341, line 16979, with its layers, line 16986, and link tag, lines 17002–17004; "Lengths of repeated copies" on p. 345, line 17191); of OAI26lib, Housing/Activate.lean with the nine names the README lists for it (OAI26lib lines 22–128). Checks tested: 51 of 51. Supplier citations checked: 101 needs-line items (table below). Mathlib names opened at the pin: `PEquiv.toMatrix`, `PEquiv.toMatrix_apply`, `PEquiv.toMatrix_mul_apply`, `PEquiv.mul_toMatrix_apply`, `PEquiv.toMatrix_trans`, `PEquiv.toMatrix_refl`, `PEquiv.symm_symm`, `PEquiv.ofSet`, `PEquiv.ofSet_univ`, `PEquiv.self_trans_symm`, `PEquiv.symm_trans_self`, `PartialEquiv`, `PartialEquiv.symm`, `PartialEquiv.ofSet`, `Finset.exists_subset_card_eq`, `Finset.card_compl`, `Fintype.equivOfCardEq`, `Fintype.card_fun`, `finsum_eq_sum_of_fintype`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Nat.floor_le`, `Nat.lt_floor_add_one`: all exist under those names.

**Headline theorems and padding.** Headlines: panel activation 1.7(c); the fit 2.10(c); the ready gates 3.12, 3.14, 3.15; the stakes 4.16(c), 4.21(b), (d). The module docstring names each with the carrier it lacks. Searched by object in the pinned Mathlib and Tau Ceti: no environment, stock, signed cell table, activation problem, angular measure of slopes, length category at a scale or stage in this sense. None is statable with a few simple definitions (the fit, the nearest, needs the stages, rises, tiles and media of ObstructionToMixing as well as the stocks of SimultaneousArithmeticRealization). Nothing stands in for a headline and nothing in the file is padding. No `#check` comparison was to be made, the file having no declaration.

**Filed text.** Filed text: 22 sections compared (with its Scope, Notation, statuses and end goal); departures: none.

Every filed section k is section L.k with its statement, its status and its citations; the filed short references follow the cited texts to their ids (the filed sections 5, 9, 10 of HyperfiniteLengthCategories are its 2.5, 4.9, 4.10; section 2 of its Part II is 1.2 and 14(e) is §5.14(e); sections 2, 4, 9, 12 of its Part III are 1.2, 2.4, 3.9, 3.12; section 14 of ActivationOfProjectedProductsPartII is §4.14; section 10 of PressureLawsAndTaggedPacketsPartIV is §5.10; section 19(b) of SamplingFromExpandingNetsPartII is its 4.19(b)). The matrix clauses of the filed section 17 are carried as citations of Mathlib's `PEquiv.toMatrix` laws, which I matched entry by entry (below). The Summary names the filed end goal.

**Dependency check.** `depcheck: 158 roadmaps, 825 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. **Section check.** `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (at 9924448); ActivationOfProjectedProductsPartII (at 63c359e); ObstructionToMixing (at b5de37a)`; `sections: 0 finding(s)`.

**Policy.** The pull request changes only this package's folder; `additions.json` is empty and no supplier is changed. No pull-request number, machine path, gap, `lemma` or `set_option` in the README or the Lean file; every section has a needs line and a locator.

**Ownership.** Searched by object in the roadmaps on main and the open heads listed for this pass: actions of a stock, pieces, panels and packs in this sense, the stock of a stage, bobbins, parades, stakes, switches and baskets are stated by no other roadmap. The words the Conventions separate from other roadmaps' were each opened where cited: stock (PressureLawsAndTaggedPacketsPartIV §2.2), stage (ActivationOfProjectedProductsPartIV §2.4, PressureLawsAndTaggedPacketsPartV §2.3(d)), scenes and colours (ObstructionToMixing §2.9), the 49 slots (§2.12 there), piece (ActivationOfProjectedProductsPartII §3.12), Ready (§4.15(b) there), pack (ActivationOfProjectedProductsPartV §3.13), panel certificate (NoPatchRuleByDiagonalizationPartIII); all are there. ObstructionToMixingPartIII at its open head cites this roadmap by the ids 1.1–4.21, as the Downstream consumers say.

### The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, order of a product | a = E₁₀, b = diag{0} on two slots of one colour | mul(a, b)(1, 0) = a(1, 0)·b(0, 0) = 1, other entries 0; mul(b, a)(z, x) = b(z, 0)·a(0, x) = 0; transposes: E₀₀·E₀₁ = E₀₁, E₀₁·E₀₀ = 0 | witness true | none |
| 1.1 laws, API and Checks | V = 0; gate ≡ 0; scalar ≡ id; a = b = 0 | id = 0 on V = 0; scalar(0) = 2·scalar(0) gives 0; ker of the zero map is 0⁻¹(⊥) = ⊤, and dim ⊤ = 1 ≠ 0 = dim ⊥ on length 1 (dim U = 0 iff U = ⊥) | true | none |
| 1.2(a)–(d) | identity + identity; u = identity, v = E₁₀ across colours; no slot | entry 2 > 1; mul(identity, v) = v joins two colours; only matrix 0 | true | none |
| 1.3(d) and Checks | empty pack; I = ∅; union of packs indexed by (k, k′) | (cols): #{tile = u} ≤ s^21000·0, so J = ∅, (full) gives P_x = ∅, (rows) reads 0 ≤ #R; (P_(k,k′))_x ⊆ (P_k)_x, so the family split gives k, then M_k split gives k′ | true | none |
| 1.4 | X = Y₁ = Y₂ = {x}; no slot | c < 2c; 0 | true | none |
| 1.5(a)–(e) | d = 1000, s = 10^(−6); z = 0; t_a = p_a = 2 | (d + 8)·s^500 = 1008·10^(−3000) ≤ 10^(−2988); 0 against 0; (c): 2εM/s ≤ s^14/(4M) iff 8εM² ≤ s^15; (e): ε·s^50·(1 + δ) ≤ T·ε·s^30 and ε·s^50·(1 + 2d) ≤ T·ε·s^10 for T ≥ 1/2; \|2·2 − 1\| = 3 | true | none |
| 1.6(a)–(d) | t = 10, t = s | rz at 11·z ≤ 11·M ≤ M/s^10; t·w ≥ s/M ≥ s^10/M; (1 + t)·w ≤ 11 ≤ 1/s | true | none |
| 1.7(a)–(c) against ActivationOfProjectedProductsPartII §4.14(c) | s = 10^(−6); t = 1/2; D = ∅; table 0 | q = 10^(−12); h = ε·10^(−60) ≤ q; δ = ε·10^(−120) ≤ q·h; θ = 10^600 ≥ 1/q; 7 ≤ 12 axes. Boxes: bx half-width ε·s^10/2 at ∗; by half-widths 3·ε·s^110 at ∗ and 3·ε·s^100 at tags (6w/θ), t·(1 − s^4)·w/2 on ballast; bz centre 1 + δ at ∗. θ^200·#lanes·N ≤ s^(−20000)·s^21000·#I·s^(−10) = s^990·#I. Row clause at #axes = 7 and R_y/R_x = t: (1 + t)^8; (3/2)^8 ≈ 25.63. Block claim #I·#lanes·dens(R_x)·(1 − s^4)^(d+6)·Π w_i·ε^6. Load: s^100 + s^498 + 2(d + 6)·s^4 ≤ 4·s^3.5 + 2·s^100 ≤ s². Chain: (1 − tol/4)(1 − 3·tol/4) = 1 − tol + 3·tol²/16. Table 0: a valid block with I, J ≠ ∅ has rows and members forming an edge, so every valid certificate claims 0 | true; (b) and (c) are the library's `claim` and `Piece.Packed.ready` | none |
| 2.8 | L = 1/32; j = 1; the counts | ⌈1/2⌉ = 1 > 17/32; 4^j ≤ 4^(17L) = e^(23.6·L) ≤ zmin^40; echo₁ = 65536; (s^480/2)·(3/5)·s^(−500) ≥ 1; nodes ≤ zmin·zmin³ ≤ zmin^10; shares ≤ zmin^13; forks ≤ zmin^321; batches ≤ 2·zmin^322; slots ≤ zmin^420 + zmin^460 | true | none |
| 2.9 | base shape; layer 3; step along blue; adjacent grid cells | (0, 1, w, 0, 0, 0); (0, 0, 1, 0, 0, 0); (0, 1, w, 1, 0, 0); centres width(s, j) apart and widths width(s, j), so (w + w′)/2 ≤ \|c − c′\|, which is Apart; widths in [zmin^(−100)·s^500/2, zmin^(−60)] | true | none |
| 2.10(a)–(c) | cable from a slot to itself; dummy with active tag 0; the counts | widths 0 and σ_a = 0; \|aim − hop\| + grain/2 ≤ total·(\|cy\| + span/2) ≤ (1 − cut)·bite/2; side·K ≥ (1/2)(1/2)/1.01 = 1/4.04, span ≥ 1/(404·d·K); target ≤ 20200·K from K/target = (t/u)·h/(1 + t); pitches ≤ 2zmin·2zmin·zmin·zmin; labels ≤ 6·zmin^1000 + zmin^500 ≤ M | true | none |
| 3.11(a)–(c) | sl(X) = ∅; no tag step; the drum panel clause by clause | Close(a, 0, y) forces y = 0; widths jump·w ∈ [κz/8, 20κz]; κ·zmin = zmin^(−100)·s^500; (rows) from (1 − s^10) ≤ e^(−s^10); (room) with equality; rz = (c(Z), (1 + jump)·w(X)) and (1 − s^100)·e^(2s^480) ≤ 1; select: the cable (i′, r, a) gives i = i′, r′ = r | true | none |
| 3.12 | weights by layer | echo_j·(W_j·mesh)^d/Q_j^(d+8) = 4^(8j)·4^(jd)·4^(−j(d+8))·(dust·mesh)^d/zmin^(d+8); H/(H − 1) ≤ 1 + 1/(2L) iff H − 1 ≥ 2L; s ≤ e^(−n) ≤ 1/L | true | none |
| 3.13(a)–(d) | the three jumps and counts | 1 + jump = P, 4/P, 4, in [3/2, 5/2], [8/5, 8/3], {4}; echo_j·shares·P^8 against echo_j·copies; echo_j·copies·(4/P)^8 against 4^8·echo_j·shares; 4^8·echo_j·sh(Z) against 4^8·echo_j·sh(X); zmin/(2·(5/2)^8) ≈ zmin/3052 ≥ s^(−21000) | true | none |
| 3.14, 3.15 | X = Z = ∅; top layer; hub slot of Z at an open layer | each kind of input, output and label decoded to one constituent; every slot of an open layer is an input (over(j), down(j, u), star or up(j, u)); the walk has only hub-to-stage and stage-to-hub entries at one node | true | none |
| 4.16(a)–(c) | normalisation sh/#shares; N = 2^40 | 1/2 against 1; scale·price = lanes·half·(B/(mesh·P))^d·(copies/P^8)/(2·#shares); (d + 1)·s^480 ≤ s^450; s^450 + 10^6/N^40 ≤ 10^7/N^40; coin ≥ 1/(4A²) | true | none |
| 4.17 and Mathlib's laws | swap; empty switch; entry by entry | op(π)(z, x) = 1 iff f_π(x) = z, the matrix of f_π.symm; (op rev π·op π)(z, x) = 1 iff x ∈ src and z = x, and `self_trans_symm` gives `ofSet {a ∣ (f a).isSome}` = diag(src); `toMatrix_mul_apply` at f_π.symm reads u(π^(−1)z, x) on dst; `mul_toMatrix_apply` reads u(z, π x) on src | true at the pin | none |
| 4.18 | four shares; b = {1, 2}, c = {3}; b = {1, 2, 3}, c = {2, 3} | a = {1, 2, 3}; a = {3} with 3 + 2 − 4 = 1 | true | none |
| 4.19 | N = 2^40 | 2·10^7 ≤ 1.1·10^12; (log 2)³ ≈ 0.333 ≥ 2/N; coin/N^39 ≤ coin·(log 2)³/(2N^38); full fog: (stake − scale·price) − coin·(1 − price/unit − signal·count) = stake − coin + streak·count; s^400 + coin/N^43 ≤ coin·(log 2)³/(2N^41) from coin ≥ A^(−3) | true | none |
| 4.20(a)–(c) | k = n, k = 0; n = 1 for the closing inequality | 1·1 and 0; C ≤ R ≤ 2I/rows, so (1/2)·(2/rows) ≤ A/rows; R ≤ 2I and good ≤ I, so k ≤ n in each use; 2·s^450 + A^(−38) ≤ A^(−35) needs A ≥ 2 | true | none |
| 4.21(a)–(d) | every board; main terms of (c) | (3/5)·s^(−500) ≥ s^(−450); (5/3)·s^(−500) + 1 ≤ s^(−10000); x side scale·price(s)·(C/I)·retained·α, z side scale·price(s)·(2α/(1 + t)^8)·(R/(2I))·retained, equal up to Close(s^500, C, R/(1 + t)^8); 5·s^300 ≤ s^10; (1/2)·A^(−120) ≤ A^(−100) | true | none |
| 4.22 | seven lines against the manuscript | each read at its locator: m/l = (1 + t)^(g+2) and l/b ≥ exp(d^0.35) in Definition 8.8; T = ⌈e_8⌉ layers with Q doubling; link centre alternating 0 and 1; discrepancy doubling modulo the total count | true, in the roadmap's own words | none |

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SimultaneousArithmeticRealization 1.1 | in its filed text on the board, as section 1 of Layer 1; its design was not readable here | yes | environments and Valid, rectangles, core, Apart, cells and Good, bricks and Good, payload, stocks, Fits |
| 1.1 | SimultaneousArithmeticRealization 1.2 | in its filed text on the board, as section 2 of Layer 1; its design was not readable here | yes | tables, signed cell tables, scalars, mul, post, pre, Missing, Square, sectors, activation(G, h), mass(h), Ready |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes, in its design on the board | yes | internal types |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes, in its design on the board | yes | transfer and the quotation |
| 1.1 | HyperfiniteLengthCategories 4.9 | yes, in its design on the board | yes | spaces, plots, legal elements |
| 1.1 | HyperfiniteLengthCategories 4.10 | yes, in its design on the board | yes | legality on internal types |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, in its design on the board | yes | scales |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, in its design on the board | yes | signatures |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, in its design on the board | yes | length categories at a scale |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, in its design on the board | yes | objects, subobjects, ⊥, ⊤, dim; (c) dim U = 0 iff U = ⊥ |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, in its design on the board | yes | (a) maps, composites, sums, zero; (b) preimages and kernels |
| 1.2 | SimultaneousArithmeticRealization 1.2 | in its filed text on the board, as section 2 of Layer 1; its design was not readable here | yes | tables, signed cell tables, scalars, mul, post, pre, Missing, Square, sectors, activation(G, h), mass(h), Ready |
| 1.3 | SimultaneousArithmeticRealization 1.1 | in its filed text on the board, as section 1 of Layer 1; its design was not readable here | yes | environments and Valid, rectangles, core, Apart, cells and Good, bricks and Good, payload, stocks, Fits |
| 1.3 | SimultaneousArithmeticRealization 1.2 | in its filed text on the board, as section 2 of Layer 1; its design was not readable here | yes | tables, signed cell tables, scalars, mul, post, pre, Missing, Square, sectors, activation(G, h), mass(h), Ready |
| 1.3 | SimultaneousArithmeticRealization 1.3 | in its filed text on the board, as section 3 of Layer 1; its design was not readable here | yes | Up and Close with sums, products, powers, inverses and the passage to absolute errors |
| 1.4 | SimultaneousArithmeticRealization 1.1 | in its filed text on the board, as section 1 of Layer 1; its design was not readable here | yes | environments and Valid, rectangles, core, Apart, cells and Good, bricks and Good, payload, stocks, Fits |
| 1.4 | SimultaneousArithmeticRealization 1.3 | in its filed text on the board, as section 3 of Layer 1; its design was not readable here | yes | Up and Close with sums, products, powers, inverses and the passage to absolute errors |
| 1.4 | SimultaneousArithmeticRealization 1.4 | in its filed text on the board, as section 4 of Layer 1; its design was not readable here | yes | (a), (b), (d): cones of the sectors of good cells and bricks; positive payload; x^h good |
| 1.5 | SimultaneousArithmeticRealization 1.1 | in its filed text on the board, as section 1 of Layer 1; its design was not readable here | yes | environments and Valid, rectangles, core, Apart, cells and Good, bricks and Good, payload, stocks, Fits |
| 1.5 | SimultaneousArithmeticRealization 1.2 | in its filed text on the board, as section 2 of Layer 1; its design was not readable here | yes | tables, signed cell tables, scalars, mul, post, pre, Missing, Square, sectors, activation(G, h), mass(h), Ready |
| 1.5 | SimultaneousArithmeticRealization 1.3 | in its filed text on the board, as section 3 of Layer 1; its design was not readable here | yes | Up and Close with sums, products, powers, inverses and the passage to absolute errors |
| 1.5 | SimultaneousArithmeticRealization 1.4 | in its filed text on the board, as section 4 of Layer 1; its design was not readable here | yes | (a), (b), (d): cones of the sectors of good cells and bricks; positive payload; x^h good |
| 1.5 | SimultaneousArithmeticRealization 1.5 | in its filed text on the board, as section 5 of Layer 1; its design was not readable here | yes | (a) the norm bound at z ≥ s^50·zmin; (b) the factor identity; (c) Close(s^498, mass, factor·payload) |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, at its open head | yes | Mom, sectors, cones, angular density c·‖dir x‖^(−(#ι+2)); (b) 0 < mass(K) |
| 1.6 | SimultaneousArithmeticRealization 1.1 | in its filed text on the board, as section 1 of Layer 1; its design was not readable here | yes | environments and Valid, rectangles, core, Apart, cells and Good, bricks and Good, payload, stocks, Fits |
| 1.6 | SimultaneousArithmeticRealization 1.4 | in its filed text on the board, as section 4 of Layer 1; its design was not readable here | yes | (a), (b), (d): cones of the sectors of good cells and bricks; positive payload; x^h good |
| 1.7 | SimultaneousArithmeticRealization 1.2 | in its filed text on the board, as section 2 of Layer 1; its design was not readable here | yes | tables, signed cell tables, scalars, mul, post, pre, Missing, Square, sectors, activation(G, h), mass(h), Ready |
| 1.7 | SimultaneousArithmeticRealization 1.3 | in its filed text on the board, as section 3 of Layer 1; its design was not readable here | yes | Up and Close with sums, products, powers, inverses and the passage to absolute errors |
| 1.7 | SimultaneousArithmeticRealization 1.4 | in its filed text on the board, as section 4 of Layer 1; its design was not readable here | yes | (a), (b), (d): cones of the sectors of good cells and bricks; positive payload; x^h good |
| 1.7 | SimultaneousArithmeticRealization 1.5 | in its filed text on the board, as section 5 of Layer 1; its design was not readable here | yes | (a) the norm bound at z ≥ s^50·zmin; (b) the factor identity; (c) Close(s^498, mass, factor·payload) |
| 1.7 | SimultaneousArithmeticRealization 1.6 | in its filed text on the board, as section 6 of Layer 1; its design was not readable here | yes | (g) q_∗ ∈ [(1 − s^8)δ, (1 + s^8)δ] at a nonzero entry |
| 1.7 | ActivationOfProjectedProductsPartII §4.14 | yes, at its open head | yes | (a) problems and range; (c) groupings, specifications, blocks, validity at M, claim; (e) knots with bound, cover and spacing |
| 1.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, at its open head | yes | Mom, sectors, cones, angular density c·‖dir x‖^(−(#ι+2)); (b) 0 < mass(K) |
| 2.8 | ObstructionToMixing §1.1 | yes, at its open head | yes | stages, e(p), bounds (a)–(c): s^(−100000) ≤ zmin, zmin^100000 ≤ M, (s^(−10000))^d ≤ zmin; 2^40 ≤ n, L ≤ e^n |
| 2.8 | ObstructionToMixing §1.2 | yes, at its open head | yes | hues, shapes, capacities w ≤ full_i ≤ spec; base shape |
| 2.8 | ObstructionToMixing §1.3 | yes, at its open head | yes | (c): P, B ∈ [3/2, 5/2] for every shape |
| 2.8 | ObstructionToMixing §1.7 | yes, at its open head | yes | (a) product formula for freq; (b) Close(a, ⌈x⌉, x) and Close(a, ⌊x⌋, x) when 1 ≤ (a/2)·x, and the factor 2 |
| 2.8 | ObstructionToMixing §2.8 | yes, at its open head | yes | boards, pending hues, push; (a) a push by 1 is a move |
| 2.8 | ObstructionToMixing §3.13 | yes, at its open head | yes | (a) 1/(100d) ≤ t, u ≤ 100/d, P(dst) = (1 + t)P(src), B(dst) = h·B(src), price ratio 2α/(1 + t)^8; (c) I ≤ zmin, lanes ≤ zmin |
| 2.8 | ObstructionToMixing §5.24 | yes, at its open head | yes | blocks, steps, block(s, i); #boards ≤ A², #steps ≤ A³ |
| 2.8 | ObstructionToMixing §5.26 | yes, at its open head | yes | media, read, On, Lanes, cylinders, pool(s, i); (c) cylinders of sizes I and 2I; (d) #Lanes(s) = lanes(s); (e) for every medium |
| 2.8 | SimultaneousArithmeticRealization 1.3 | in its filed text on the board, as section 3 of Layer 1; its design was not readable here | yes | Up and Close with sums, products, powers, inverses and the passage to absolute errors |
| 2.9 | SimultaneousArithmeticRealization 1.1 | in its filed text on the board, as section 1 of Layer 1; its design was not readable here | yes | environments and Valid, rectangles, core, Apart, cells and Good, bricks and Good, payload, stocks, Fits |
| 2.9 | ActivationOfProjectedProductsPartII §4.14 | yes, at its open head | yes | (a) problems and range; (c) groupings, specifications, blocks, validity at M, claim; (e) knots with bound, cover and spacing |
| 2.9 | ObstructionToMixing §1.1 | yes, at its open head | yes | stages, e(p), bounds (a)–(c): s^(−100000) ≤ zmin, zmin^100000 ≤ M, (s^(−10000))^d ≤ zmin; 2^40 ≤ n, L ≤ e^n |
| 2.9 | ObstructionToMixing §1.2 | yes, at its open head | yes | hues, shapes, capacities w ≤ full_i ≤ spec; base shape |
| 2.9 | ObstructionToMixing §1.3 | yes, at its open head | yes | (c): P, B ∈ [3/2, 5/2] for every shape |
| 2.9 | ObstructionToMixing §2.8 | yes, at its open head | yes | boards, pending hues, push; (a) a push by 1 is a move |
| 2.9 | ObstructionToMixing §5.24 | yes, at its open head | yes | blocks, steps, block(s, i); #boards ≤ A², #steps ≤ A³ |
| 2.10 | SimultaneousArithmeticRealization 1.1 | in its filed text on the board, as section 1 of Layer 1; its design was not readable here | yes | environments and Valid, rectangles, core, Apart, cells and Good, bricks and Good, payload, stocks, Fits |
| 2.10 | ActivationOfProjectedProductsPartII §4.14 | yes, at its open head | yes | (a) problems and range; (c) groupings, specifications, blocks, validity at M, claim; (e) knots with bound, cover and spacing |
| 2.10 | ObstructionToMixing §1.1 | yes, at its open head | yes | stages, e(p), bounds (a)–(c): s^(−100000) ≤ zmin, zmin^100000 ≤ M, (s^(−10000))^d ≤ zmin; 2^40 ≤ n, L ≤ e^n |
| 2.10 | ObstructionToMixing §3.13 | yes, at its open head | yes | (a) 1/(100d) ≤ t, u ≤ 100/d, P(dst) = (1 + t)P(src), B(dst) = h·B(src), price ratio 2α/(1 + t)^8; (c) I ≤ zmin, lanes ≤ zmin |
| 2.10 | ObstructionToMixing §3.14 | yes, at its open head | yes | cut, span, side, target, T, bypass; (b) side·K = band·h/(1 + t), target/2 ≤ T ≤ target |
| 2.10 | ObstructionToMixing §3.15 | yes, at its open head | yes | rows, R = ⌊2I/rows⌋, C = ⌊R/(1 + t)^8⌋, good; Close(s^500, C, R/(1 + t)^8); Close(A^(−38), (good/I)·price(src), price(dst)) |
| 2.10 | ObstructionToMixing §3.17 | yes, at its open head | yes | Pass = [0, bypass), YID = [0, T)^d |
| 2.10 | ObstructionToMixing §3.18 | yes, at its open head | yes | cy, keepX, keepZ; (a) |ymid| + span/2 ≤ (1 − cut)·u/2 |
| 2.10 | ObstructionToMixing §5.24 | yes, at its open head | yes | blocks, steps, block(s, i); #boards ≤ A², #steps ≤ A³ |
| 2.10 | ObstructionToMixing §5.26 | yes, at its open head | yes | media, read, On, Lanes, cylinders, pool(s, i); (c) cylinders of sizes I and 2I; (d) #Lanes(s) = lanes(s); (e) for every medium |
| 3.11 | ObstructionToMixing §1.1 | yes, at its open head | yes | stages, e(p), bounds (a)–(c): s^(−100000) ≤ zmin, zmin^100000 ≤ M, (s^(−10000))^d ≤ zmin; 2^40 ≤ n, L ≤ e^n |
| 3.11 | SimultaneousArithmeticRealization 1.1 | in its filed text on the board, as section 1 of Layer 1; its design was not readable here | yes | environments and Valid, rectangles, core, Apart, cells and Good, bricks and Good, payload, stocks, Fits |
| 3.11 | SimultaneousArithmeticRealization 1.3 | in its filed text on the board, as section 3 of Layer 1; its design was not readable here | yes | Up and Close with sums, products, powers, inverses and the passage to absolute errors |
| 3.12 | ObstructionToMixing §1.1 | yes, at its open head | yes | stages, e(p), bounds (a)–(c): s^(−100000) ≤ zmin, zmin^100000 ≤ M, (s^(−10000))^d ≤ zmin; 2^40 ≤ n, L ≤ e^n |
| 3.12 | SimultaneousArithmeticRealization 1.3 | in its filed text on the board, as section 3 of Layer 1; its design was not readable here | yes | Up and Close with sums, products, powers, inverses and the passage to absolute errors |
| 3.13 | ObstructionToMixing §1.1 | yes, at its open head | yes | stages, e(p), bounds (a)–(c): s^(−100000) ≤ zmin, zmin^100000 ≤ M, (s^(−10000))^d ≤ zmin; 2^40 ≤ n, L ≤ e^n |
| 3.13 | ObstructionToMixing §1.3 | yes, at its open head | yes | (c): P, B ∈ [3/2, 5/2] for every shape |
| 3.13 | SimultaneousArithmeticRealization 1.3 | in its filed text on the board, as section 3 of Layer 1; its design was not readable here | yes | Up and Close with sums, products, powers, inverses and the passage to absolute errors |
| 4.16 | ObstructionToMixing §1.1 | yes, at its open head | yes | stages, e(p), bounds (a)–(c): s^(−100000) ≤ zmin, zmin^100000 ≤ M, (s^(−10000))^d ≤ zmin; 2^40 ≤ n, L ≤ e^n |
| 4.16 | ObstructionToMixing §1.5 | yes, at its open head | yes | lanes and price = lanes·B^d/P^(d+8) |
| 4.16 | ObstructionToMixing §1.6 | yes, at its open head | yes | (a) Close(N^(−58)) fog-free and Close(10^6·N^(−40)) for all; (c) the full-fog bound N^(−43); signal = (log 2)³/(2N^40) |
| 4.16 | ObstructionToMixing §1.7 | yes, at its open head | yes | (a) product formula for freq; (b) Close(a, ⌈x⌉, x) and Close(a, ⌊x⌋, x) when 1 ≤ (a/2)·x, and the factor 2 |
| 4.16 | ObstructionToMixing §5.24 | yes, at its open head | yes | blocks, steps, block(s, i); #boards ≤ A², #steps ≤ A³ |
| 4.16 | ObstructionToMixing §5.26 | yes, at its open head | yes | media, read, On, Lanes, cylinders, pool(s, i); (c) cylinders of sizes I and 2I; (d) #Lanes(s) = lanes(s); (e) for every medium |
| 4.16 | SimultaneousArithmeticRealization 1.3 | in its filed text on the board, as section 3 of Layer 1; its design was not readable here | yes | Up and Close with sums, products, powers, inverses and the passage to absolute errors |
| 4.17 | SimultaneousArithmeticRealization 1.1 | in its filed text on the board, as section 1 of Layer 1; its design was not readable here | yes | environments and Valid, rectangles, core, Apart, cells and Good, bricks and Good, payload, stocks, Fits |
| 4.17 | SimultaneousArithmeticRealization 1.2 | in its filed text on the board, as section 2 of Layer 1; its design was not readable here | yes | tables, signed cell tables, scalars, mul, post, pre, Missing, Square, sectors, activation(G, h), mass(h), Ready |
| 4.19 | ObstructionToMixing §1.1 | yes, at its open head | yes | stages, e(p), bounds (a)–(c): s^(−100000) ≤ zmin, zmin^100000 ≤ M, (s^(−10000))^d ≤ zmin; 2^40 ≤ n, L ≤ e^n |
| 4.19 | ObstructionToMixing §1.6 | yes, at its open head | yes | (a) Close(N^(−58)) fog-free and Close(10^6·N^(−40)) for all; (c) the full-fog bound N^(−43); signal = (log 2)³/(2N^40) |
| 4.19 | SimultaneousArithmeticRealization 1.3 | in its filed text on the board, as section 3 of Layer 1; its design was not readable here | yes | Up and Close with sums, products, powers, inverses and the passage to absolute errors |
| 4.20 | ObstructionToMixing §1.1 | yes, at its open head | yes | stages, e(p), bounds (a)–(c): s^(−100000) ≤ zmin, zmin^100000 ≤ M, (s^(−10000))^d ≤ zmin; 2^40 ≤ n, L ≤ e^n |
| 4.20 | ObstructionToMixing §1.7 | yes, at its open head | yes | (a) product formula for freq; (b) Close(a, ⌈x⌉, x) and Close(a, ⌊x⌋, x) when 1 ≤ (a/2)·x, and the factor 2 |
| 4.20 | ObstructionToMixing §3.13 | yes, at its open head | yes | (a) 1/(100d) ≤ t, u ≤ 100/d, P(dst) = (1 + t)P(src), B(dst) = h·B(src), price ratio 2α/(1 + t)^8; (c) I ≤ zmin, lanes ≤ zmin |
| 4.20 | ObstructionToMixing §3.15 | yes, at its open head | yes | rows, R = ⌊2I/rows⌋, C = ⌊R/(1 + t)^8⌋, good; Close(s^500, C, R/(1 + t)^8); Close(A^(−38), (good/I)·price(src), price(dst)) |
| 4.20 | ObstructionToMixing §3.18 | yes, at its open head | yes | cy, keepX, keepZ; (a) |ymid| + span/2 ≤ (1 − cut)·u/2 |
| 4.20 | ObstructionToMixing §4.19 | yes, at its open head | yes | knots(w, g), fine n ≥ s^(−450); (a) Close(s^300) of the two retentions to retained and retained·α |
| 4.20 | ObstructionToMixing §4.20 | yes, at its open head | yes | suites, Regular(n, S); (a) existence for fine n ≤ s^(−10000) |
| 4.20 | ObstructionToMixing §4.21 | yes, at its open head | yes | Good(S, a, x); (a) frequency of points not Good at most A^(−120) for a regular suite at a fine n |
| 4.20 | ObstructionToMixing §5.24 | yes, at its open head | yes | blocks, steps, block(s, i); #boards ≤ A², #steps ≤ A³ |
| 4.20 | ObstructionToMixing §5.26 | yes, at its open head | yes | media, read, On, Lanes, cylinders, pool(s, i); (c) cylinders of sizes I and 2I; (d) #Lanes(s) = lanes(s); (e) for every medium |
| 4.20 | ObstructionToMixing §5.27 | yes, at its open head | yes | (c) bypass·I = lanes(s), chart Lanes ≅ Pass × [0, m); (d) for every medium |
| 4.20 | ActivationOfProjectedProductsPartII §4.14 | yes, at its open head | yes | (a) problems and range; (c) groupings, specifications, blocks, validity at M, claim; (e) knots with bound, cover and spacing |
| 4.20 | SimultaneousArithmeticRealization 1.3 | in its filed text on the board, as section 3 of Layer 1; its design was not readable here | yes | Up and Close with sums, products, powers, inverses and the passage to absolute errors |
| 4.21 | ObstructionToMixing §1.1 | yes, at its open head | yes | stages, e(p), bounds (a)–(c): s^(−100000) ≤ zmin, zmin^100000 ≤ M, (s^(−10000))^d ≤ zmin; 2^40 ≤ n, L ≤ e^n |
| 4.21 | ObstructionToMixing §1.3 | yes, at its open head | yes | (c): P, B ∈ [3/2, 5/2] for every shape |
| 4.21 | ObstructionToMixing §3.13 | yes, at its open head | yes | (a) 1/(100d) ≤ t, u ≤ 100/d, P(dst) = (1 + t)P(src), B(dst) = h·B(src), price ratio 2α/(1 + t)^8; (c) I ≤ zmin, lanes ≤ zmin |
| 4.21 | ObstructionToMixing §3.15 | yes, at its open head | yes | rows, R = ⌊2I/rows⌋, C = ⌊R/(1 + t)^8⌋, good; Close(s^500, C, R/(1 + t)^8); Close(A^(−38), (good/I)·price(src), price(dst)) |
| 4.21 | ObstructionToMixing §4.19 | yes, at its open head | yes | knots(w, g), fine n ≥ s^(−450); (a) Close(s^300) of the two retentions to retained and retained·α |
| 4.21 | ObstructionToMixing §4.20 | yes, at its open head | yes | suites, Regular(n, S); (a) existence for fine n ≤ s^(−10000) |
| 4.21 | ObstructionToMixing §4.21 | yes, at its open head | yes | Good(S, a, x); (a) frequency of points not Good at most A^(−120) for a regular suite at a fine n |
| 4.21 | ObstructionToMixing §5.26 | yes, at its open head | yes | media, read, On, Lanes, cylinders, pool(s, i); (c) cylinders of sizes I and 2I; (d) #Lanes(s) = lanes(s); (e) for every medium |
| 4.21 | SimultaneousArithmeticRealization 1.3 | in its filed text on the board, as section 3 of Layer 1; its design was not readable here | yes | Up and Close with sums, products, powers, inverses and the passage to absolute errors |

## Not verifiable

- SimultaneousArithmeticRealization has no accepted text and its design was not among the texts readable in this pass. Its cited sections were read in its filed text on the board (sections 1–6 of its Layer 1, which a design numbers 1.1–1.6): every definition and clause this README uses is there as used (Valid, Good for cells and bricks, Apart, Fits, scalars, post and pre, Ready, the calculus of Up and Close, the cones, the mass comparison, the range of its section 6(g)). The closure laws that 1.2(c)–(d) cite as its API, and the Check of its §1.2 that the Check "Colours must be kept" of 4.17 points to, are not in the filed text and could not be opened.
- HyperfiniteLengthCategories and its Parts II and III were read in their designs on the board; 3.9 and 3.12 of Part III were read whole; of 2.4, 2.5, 4.9 and 4.10, 1.2 of Part II and 1.2 and 2.4 of Part III, I read the headings, the opening clauses and the definitions of internal types and of a scale.
- Of OAI26lib only Housing/Activate.lean was open to this pass; the declaration names of the other 32 files in the Locators lines, and the status "proved in the collection's Lean development" for them, rest on the earlier passes, which opened 19 of them.
- InterpolationAtRetainedPlacesPartIII and VerticalFluxReductionPartII and PartIII are on the board as filed targets only; what the Downstream consumers say of the first and the third was compared with their filed texts (the concert as an action of a stock; actions and the closure under post and pre), not with a roadmap text, and the line on VerticalFluxReductionPartII was not compared.
- No Lean was run: the file has no declaration.

## Source issues

- none

## For the human reviewers

- Merge order: SimultaneousArithmeticRealization, cited by 34 needs-line items in 18 sections, is on the board as a filed target with a design under review, and is absent from the merge order; an earlier repair recorded its admission as the intake's decision.
- Licence: both sources are files of the repository openai/math (Apache-2.0 by its LICENSE file, copyright line unfilled), machine-written and unrefereed; `packages/ObstructionToMixingPartII/sources.toml` records them as `author-page`. The README restates the library's statements in prose and copies no line.
- Not tested: OAI26lib, the source with the largest share of locators, has no table of contents; the arrangement was compared with its file list as the README names it and with the manuscript's contents.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5d953b2985998c9a9c364012d3a4473eab31a8fb", "job": "RT-ObstructionToMixingPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x74"} -->
