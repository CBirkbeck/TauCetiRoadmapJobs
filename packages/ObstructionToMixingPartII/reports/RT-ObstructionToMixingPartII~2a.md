<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46477#issuecomment-8098854951 -->
Red team round 2 pass a (claude) of 5d953b2

Verdict: accepted

**Source independence:** 13 passages compared with 2 sources (the seven lines of 4.22 with OAI26TSF Definitions 8.5–8.9, Theorem 12.9 and its page of requirements, §12.4.2 and "Lengths of repeated copies"; the Summary's panel activation, 1.7(b), 1.7(c), the Load, Mass and Chain steps and the docstring of the Lean file with Housing/Activate.lean), none shared beyond formulas and terms of at most six consecutive words; largest share OAI26lib, 21 of 28 locator lines; contents compared with OAI26lib, which has a file tree and no table of contents (33 files in two folders against 21 sections in four layers whose order the needs lines 1.3 → 1.4, 1.5 → 1.6 → 1.7 → 3.12, 2.8 → 2.9 → 2.10 → 3.11 → 3.13 → 3.14 → 3.15 and 4.16 → 4.20 → 4.21 force), and with the contents of OAI26TSF (Sections 8 and 12.4, of which 4.22 alone speaks): independent. The other 32 library files were not read in this pass.

**Research link:** Through ObstructionToMixingPartIII the roadmap supplies the Lean form of the "Obstruction to mixing" theorem (OpenAI 2026, Theorem 12.9 of the Tate–Shafarevich preprint), which the collection's formal assemblies on elliptic L-functions and Tate–Shafarevich groups use; rests on the README's Summary and on OAI26TSF Theorem 12.9, read at its printed page 338.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): the four headlines and every central notion are carried by the OpenAI mathematics collection (openai/math: Lean library at commit 25d68c0 and 2026 preprint, unrefereed, read in the worker's texts), meeting the tests of published mathematics, personal mathematics and importance. Field: mathematics. No source author is the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and one format note, neither blocking. The eight remarks of the first round (three small corrections, five format notes, no finding) are all repaired at this head and no repair introduced an error. The full pass was run again on all 22 sections against the suppliers as they stand now.

## The first round, remark by remark

Neither earlier pass raised a finding. Each remark was checked at this head.

| earlier remark | state | the repaired passage (witness) |
| --- | --- | --- |
| pass a, C01: e(p) is never said to be an environment of SimultaneousArithmeticRealization §1.1(a) | repaired | Conventions, "Logarithmic comparison", line 36: "ObstructionToMixing §0.28 states environments with the same six clauses of validity … so that e(p) is an environment of SimultaneousArithmeticRealization §1.1(a), the one to which Fits is applied in 2.10(c)". Recomputed: both texts ask 1000 ≤ d, s > 0, d²·s ≤ 1, s^(−1000) ≤ zmin ≤ M, ε > 0, ε·M^10 ≤ 1; the second adds only the abbreviation δ = ε·s^20. |
| pass a, C02: 4.21(a) gives the atlas bound at the source board only | repaired | 4.21(a), line 601: "ν(s) is an atlas size; more generally, ν(u) is an atlas size for every board u, ν(t) among them"; route (c), line 609, names "the grid size ν(s) for keepX and ν(t) for keepZ". Recomputed at the ends of [3/2, 5/2]: ν(u) ∈ [(3/5)·s^(−500), (5/3)·s^(−500) + 1] ⊆ [s^(−450), s^(−10000)]. |
| pass b, C01: 3.11, 3.13 and 4.19 use the bounds of a stage without the needs item | repaired | `ObstructionToMixing §1.1` stands on the needs lines of 3.11 (line 387), 3.13 (428), 4.19 (561), 4.20 (584) and 4.21 (612), and in the Dependencies paragraphs of Layers 3 and 4; each route names the bound where it uses it (M ≥ zmin^100000 in 3.11(a); zmin ≥ s^(−100000) in 3.13(a); N ≥ 2^40 in 4.19). |
| pass a, N01: the Check "Level zero" of 1.5 treats a level no good frame has | repaired | 1.5, line 189: "The last two clauses of (a) do not use R: for a valid e they hold for every real z ≥ 0 (z > 0 for the last), with no frame given"; the Check (line 208) now says its case is that of the frame-free form. |
| pass a, N02 and pass b, N02: bypass, read, On and pool(s, i) used without their section | repaired | Conventions, line 38: "… Good, bypass, media with their maps read, On, Lanes, cylinders, pool(s, i), passes and freq are ObstructionToMixing's (§§1.2–1.7, 2.8, 3.13–3.18, 4.19–4.21, 5.24, 5.26 and 5.27 there)". Opened: bypass is defined in §3.14 there, read, On and pool in §5.26. |
| pass b, N01: the docstring said the file states the headlines and then that none is statable | repaired | `Suggested.lean` lines 8–11: "This file is where the roadmap's headline theorems are stated … none of them is statable at the pins, for the reasons below, so the file declares nothing." |
| pass b, N03: radius(0) = 0 derived from division by zero | repaired | Conventions, "Junk values", line 42: "division by zero gives 0, so dens(0) = κ/0 = 0 in 1.5 (radius(0) = 0 is an ordinary product)". |

No repair changed a statement other than 4.21(a), which is now the stronger clause with the filed clause kept first; the sentence added to 1.5 was tested at z = −1 with d odd, where dens(radius(−1)) = κ/(negative number) < 0 and Close fails, so "z ≥ 0" is the right range.

## C01 — The last entry of Downstream consumers says that the roadmaps ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness take the goal as a hypothesis, and none of the three texts states it

A reader who follows the entry (line 656) to those roadmaps looks for a hypothesis that is not there, and cannot tell whether the dependence is a fact about the roadmaps or about the source collection's Lean files. I opened the three: TauCetiRoadmap/TateShafarevichFiniteness/README.md on main takes a bound on periods as its predicate, and the open heads of ZerosOfEllipticLFunctions and RankAndOrderOfVanishing state their results from their own named inputs; none of the three mentions ObstructionToMixing, an expanding net, a length category, a hyperreal or InterpolationAtRetainedPlaces. The Summary (line 3) already says it correctly: the results are "reached by the source collection's formal assemblies from named inputs". The smallest change is to say the same here: "… and, in the source collection's formal library, the assemblies behind ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, which take the goal as a hypothesis; those roadmaps do not state it". No stated result is touched.

## N01 — "The blank board" is used in the Examples of Layers 2 and 4 (lines 365 and 642) and is introduced nowhere

It is ObstructionToMixing's word for the board with every hue full (§§5.24 and 5.26 there, in the route of §5.26(d) and its Check). Adding "blank" to the list of that roadmap's notions in the Conventions (line 38) would do.

## Verified sound

**Counts.** Declarations read: 0 (the Lean file declares nothing; its 52 lines were read whole). Bold targets and lettered clauses read: 22 sections, every line of the README. Locators verified: all 7 lines of 4.22 against OAI26TSF at their printed pages; of the 21 Locators lines of OAI26lib, the one for Housing/Activate.lean (8 names) against the text. Checks tested: 51 of 51 recomputed. Sibling citations checked: 101 needs items (table below), 13 disambiguation pointers of the Conventions, 3 consumer pointers.

**Headline theorems.** Panel activation 1.7(c); the fit 2.10(c); the ready gates 3.12, 3.14, 3.15; the stakes 4.16(c), 4.21(b), (d). None is statable at the pins: grep of the pinned Mathlib and Tau Ceti finds no stock, signed cell table, activation problem, angular measure, length category, stage or medium. The module docstring names each headline with the carrier it lacks and states nothing in its place. No padding: the file has no declaration. `Mathlib.Data.Matrix.PEquiv` exists at the pin.

**Running table: statements, instances, values.**

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, order of a product | two slots, a = E₁₀, b = diag{0} | mul(a, b)(1, 0) = a(1, 0)·b(0, 0) = 1, so mul(a, b) = a; mul(b, a)(z, x) = b(z, 0)·a(0, x) = 0; transposed model: E₀₀·E₀₁ = E₀₁, E₀₁·E₀₀ = 0 | the witness separates the two laws | none |
| 1.1 API | a = b = 0; u + (−u) | scalar(0) = 2·scalar(0) gives 0; scalar(u) + scalar(−u) = scalar(0) = 0 | holds | none |
| 1.1 Checks | V = 0; gate ≡ 0 on length 1; scalar ≡ id | id = 0 on V = 0; ker 0 = 0⁻¹(⊥) = ⊤ ≠ ⊥ when dim ⊤ = 1; id = 2·id forces id = 0 | hold | none |
| 1.2(a)–(d) and Checks | identity + identity; u = identity, v between two colours | entry 2 > 1; mul(identity, v) = v joins two colours | hold | none |
| 1.3(d) and Checks | empty family; two pieces sharing an input; I = ∅ | (cols) gives #{j : tile j = u} ≤ 0, so J = ∅; (full) gives P_x = ∅; (rows) reads 0 ≤ #R; covers vacuous | hold | none |
| 1.4 | X = Y₁ = Y₂ = {x}; stock with no slot | c < 2c; weight(all) = 0 without Fits | hold | none |
| 1.5(a) | d = 1000, s = 10^(−6); z = 0 | (d + 8)·s^500 = 1008·10^(−3000) ≤ 10^(−2988); Close(s^498, 0, 0) | holds | none |
| 1.5(c) | extreme k = 1 − ε·s^9, c_i = 2M/s^10, w_i = s^10/M | \|(k − 1)c_i\| ≤ 2εM/s ≤ s^14/(4M) iff 8εM² ≤ s^15; εM² ≤ M^(−8) ≤ s^8000; (1 − s^4/4)(1 − s^100) ≥ 1 − s^4/2 | holds | none |
| 1.5(d), (e) | tags t with \|t_k\| ≤ d; t_a = 2, p_a = 2 | \|p_k − p_∗t_k\| ≤ (1 − s^4/2)ε/2 ≤ p_∗ε/2, the tag clause of CellCone; \|4 − 1\| = 3; \|p_∗ − Tδ\| ≤ εs^50(1 + δ) ≤ εs^30/2 ≤ Tδs^10 | hold | none |
| 1.6(a)–(d) | t = 10; t = s | level 11z ≤ 11M ≤ M/s^10; widths t·w ≥ s/M ≥ s^10/M; tags of place(z)^H are τ^H + σ because σ₀ = 0 | hold | none |
| 1.7(b) boxes | by: widths 6w/θ on the seven axes; bz: w on the axes | \|q_∗ − δ\| ≤ 3εs^110; \|q_k − σ_k\| ≤ 3εs^100 ≤ εs^50; \|p_∗ − 1\| ≤ δ + εs^10/2 ≤ εs^9 | agree with ActivationOfProjectedProductsPartII §4.14(c) | none |
| 1.7(b) block validity | lanes bound; row clause at t = 1/2 | θ^200·#lanes·N ≤ s^(−20000)·s^21000·#I·s^(−10) = s^990·#I; (3/2)^7·(1 + (1/2)^(k+1)/(1/2)^k) = (3/2)^8 = 25.63 | holds | none |
| 1.7(b) load, mass, chain | s = 10^(−6); tol = s; tol = 2 | s^100 + s^498 + 2(d + 6)s^4 ≤ 4s^3.5 + 2s^100 ≤ s²; s^498 + s² ≤ s/4; 10^4·s² = 10^(−8) ≤ s/100; (1 − a)(1 − b) ≥ 1 − a − b also for b > 1 | holds, as in Housing/Activate.lean (claim) | none |
| 1.7 Check, the weight hypothesis | table 0, D a point, N = 1 | a valid block with I, J ≠ ∅ has R ≠ ∅ (row clause, left side > 0) and members forming an edge; none exists, so every claim is 0 < (1 − tol)·log 2·mass(h) | holds; (c) does not apply since weight(∅) = 0 < weight(all) | none |
| 2.8 | L = 1/32; j = H − 1; x = copies/P^8 | H = 1 > 17/32; 4^(17L) ≤ e^(34L) = zmin^34; (s^480/2)·zmin/1526 ≥ 1; forks ≤ zmin^320·zmin, slots ≤ zmin^420 + zmin^460 | holds | none |
| 2.9 | base shape; layer 3; adjacent grid cells | paint = (0, 1, w, 0, 0, 0); paint₃ = (0, 0, 1, 0, 0, 0); centres width(s, j) apart = (w + w′)/2, so Apart holds with equality | holds | none |
| 2.10(a) | knot bound | \|aim_i − hop\| + grain/2 = total·(\|η_i\| + span/(2·grits)) ≤ total·(\|cy\| + span/2) ≤ (1 − cut)·bite/2 | holds | none |
| 2.10(a) goodness, (b) | 1 + t ≤ 1.01; target | side·K = band·h/(1 + t) ≥ 1/4.04; target ≤ u/span ≤ (100/d)·404dK = 40400K; pitches ≤ 4·zmin^4; flashes ≤ zmin^461 | holds | none |
| 2.10(c) and Checks | cable (x, x, a); dummy with active tag 0 | widths (1 − 1)·w = 0 < 1/M and σ_a = 0; shift at H would be 1 | hold | none |
| 3.11(a)–(c) | jump = 1/4 and 10; sl(X) = ∅ | widths in [κz_X/8, 20κz_X]; (1 − s^100)·e^(2s^480) ≤ 1 gives core(rz) ⊆ box(Z); Close(s^10, 0, y) forces y = 0 | holds | none |
| 3.12 | layer j | echo_j·payload(hub) = 4^(8j)·4^(jd)·4^(−j(d+8))·(dust·mesh)^d/zmin^(d+8), free of j; H/(H − 1) ≤ 1 + 1/(2L) iff H − 1 ≥ 2L; s ≤ e^(−n) ≤ 1/L | holds | none |
| 3.13(b)–(d) | P = 3/2 and 5/2 | jumps P − 1 ∈ [1/2, 3/2], 4/P − 1 ∈ [3/5, 5/3], 3; counts echo_j·shares·P^8 against echo_j·copies; echo_(j+1) = 4^8·echo_j | holds | none |
| 3.14 | each kind of slot and label | inputs: hub (u ∈ Z: over; else down), stage (u ∈ X: star; else up); outputs: hub at j + 1 (u ∈ X: over; else up), stage (u ∈ Z: star; else down); cables by input slot and tag; flashes in star | split; every slot of an open layer is an input | none |
| 3.15 | X = Z = ∅ | over(j) joins two empty attics; down and up join a hub and a stage slot of one node | holds | none |
| 4.16 | sum over boards | Σ 2·coin ≥ 1/2 over ≤ A² boards gives coin ≥ 1/(4A²) ≥ A^(−3); price = lanes·B^d/P^(d+8) gives the stated scale·price | holds | none |
| 4.17 | swap; empty switch; op(π) against Mathlib | op(π) = toMatrix(f_π.symm); op(rev π)·op(π) = toMatrix(f_π.trans f_π.symm) = toMatrix(ofSet src) | holds; the ten Mathlib names exist at the pin | none |
| 4.18 | four shares | b = {1, 2, 3}, c = {2, 3}: v = {1, 2}, a = {3}, #a = 3 + 2 − 4 | holds | none |
| 4.19 | N = 2^40 | signal = (log 2)³/(2N^40); coin/N^39 ≤ streak·N² iff 2/N ≤ 0.333; identity of the full fog expands to stake − coin + streak·count | holds | none |
| 4.20 | k = n, k = 0; (b) | 1·1; 0; (1/2)·(2/rows) = 1/rows ≤ A/rows | holds | none |
| 4.21(b), (c) | main terms | (1/2)·1·A^(−120) ≤ A^(−100); scale·price(s)·(C/I)·retained·α against scale·price(s)·(2α/(1 + t)^8)·(R/(2I))·retained, equal up to Close(s^500, C, R/(1 + t)^8) | holds | none |
| 4.21 Check, the mean | no passes | bypass = 2^(bits + 3cat − bit) ≥ 1, a full non-fog hue other than the pending one giving bits ≥ bit | passes are nonempty | none |

**The suppliers.** Every needs item that cites another roadmap was opened where the roadmap is read today: ObstructionToMixing, ActivationOfProjectedProductsPartII and PressureLawsAndTaggedPacketsPartIV at their open heads; the three HyperfiniteLengthCategories texts in their designs on the board; SimultaneousArithmeticRealization in its three design submissions, whose Layer 1 (1.1–1.6) carries the same headings and clauses in all three.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SimultaneousArithmeticRealization 1.1 | yes, in each of its three design submissions on the board | yes | environments, Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits |
| 1.1 | SimultaneousArithmeticRealization 1.2 | yes, same | yes | tables, signed cell tables, scalars, identity, mul, post, pre, Missing, Square, sectors, activation(G, h), mass(h), Ready; API: closure laws |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes, in its design on the board | yes | internal types |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes, same | yes | transfer and the quotation |
| 1.1 | HyperfiniteLengthCategories 4.9 | yes, same | yes | legal elements |
| 1.1 | HyperfiniteLengthCategories 4.10 | yes, same | yes | legality on internal types |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, in its design on the board | yes | scales |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, in its design on the board | yes | signatures |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, same | yes | length categories at a scale |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, same | yes | objects, ⊥, ⊤, dim U = 0 iff U = ⊥ |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, same | yes | (a) maps form an abelian group, composites; (b) ker f = f⁻¹(⊥) |
| 1.2 | SimultaneousArithmeticRealization 1.2 | yes, same | yes | tables, signed cell tables, scalars, identity, mul, post, pre, Missing, Square, sectors, activation(G, h), mass(h), Ready; API: closure laws |
| 1.3 | SimultaneousArithmeticRealization 1.1 | yes, in each of its three design submissions on the board | yes | environments, Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits |
| 1.3 | SimultaneousArithmeticRealization 1.2 | yes, same | yes | tables, signed cell tables, scalars, identity, mul, post, pre, Missing, Square, sectors, activation(G, h), mass(h), Ready; API: closure laws |
| 1.3 | SimultaneousArithmeticRealization 1.3 | yes, same | yes | Up, Close, (iii)–(v): sums over a finite set, powers, inverses, |x − y| ≤ b·y |
| 1.4 | SimultaneousArithmeticRealization 1.1 | yes, in each of its three design submissions on the board | yes | environments, Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits |
| 1.4 | SimultaneousArithmeticRealization 1.3 | yes, same | yes | Up, Close, (iii)–(v): sums over a finite set, powers, inverses, |x − y| ≤ b·y |
| 1.4 | SimultaneousArithmeticRealization 1.4 | yes, same | yes | (a), (b), (d): cones of sectors, good cells solid with payload > 0, x^h good |
| 1.5 | SimultaneousArithmeticRealization 1.1 | yes, in each of its three design submissions on the board | yes | environments, Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits |
| 1.5 | SimultaneousArithmeticRealization 1.2 | yes, same | yes | tables, signed cell tables, scalars, identity, mul, post, pre, Missing, Square, sectors, activation(G, h), mass(h), Ready; API: closure laws |
| 1.5 | SimultaneousArithmeticRealization 1.3 | yes, same | yes | Up, Close, (iii)–(v): sums over a finite set, powers, inverses, |x − y| ≤ b·y |
| 1.5 | SimultaneousArithmeticRealization 1.4 | yes, same | yes | (a), (b), (d): cones of sectors, good cells solid with payload > 0, x^h good |
| 1.5 | SimultaneousArithmeticRealization 1.5 | yes, same | yes | (a) norm, (b) factor identity, (c) Close(s^498, mass, factor·payload) |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, open head 9924448 | yes | density c/‖dir x‖^(#ι+2), cone of a rectangle (a), 0 < mass(K) (b) |
| 1.6 | SimultaneousArithmeticRealization 1.1 | yes, in each of its three design submissions on the board | yes | environments, Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits |
| 1.6 | SimultaneousArithmeticRealization 1.4 | yes, same | yes | (a), (b), (d): cones of sectors, good cells solid with payload > 0, x^h good |
| 1.7 | SimultaneousArithmeticRealization 1.2 | yes, same | yes | tables, signed cell tables, scalars, identity, mul, post, pre, Missing, Square, sectors, activation(G, h), mass(h), Ready; API: closure laws |
| 1.7 | SimultaneousArithmeticRealization 1.3 | yes, same | yes | Up, Close, (iii)–(v): sums over a finite set, powers, inverses, |x − y| ≤ b·y |
| 1.7 | SimultaneousArithmeticRealization 1.4 | yes, same | yes | (a), (b), (d): cones of sectors, good cells solid with payload > 0, x^h good |
| 1.7 | SimultaneousArithmeticRealization 1.5 | yes, same | yes | (a) norm, (b) factor identity, (c) Close(s^498, mass, factor·payload) |
| 1.7 | SimultaneousArithmeticRealization 1.6 | yes, same | yes | (g): q_∗ within (1 ± s^8)·δ at a nonzero entry, stock with Fits |
| 1.7 | ActivationOfProjectedProductsPartII §4.14 | yes, open head 63c359e | yes | (a) range, (c) blocks, validity, claim, (e) knots |
| 1.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, open head 9924448 | yes | density c/‖dir x‖^(#ι+2), cone of a rectangle (a), 0 < mass(K) (b) |
| 2.8 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | stage, e(p), (a)–(c) |
| 2.8 | ObstructionToMixing §1.2 | yes, same | yes | shapes, full_i ≤ spec, base shape |
| 2.8 | ObstructionToMixing §1.3 | yes, same | yes | (c) P, B ∈ [3/2, 5/2] |
| 2.8 | ObstructionToMixing §1.7 | yes, same | yes | (a) product formula, (b) floors, ceilings, factor 2 |
| 2.8 | ObstructionToMixing §2.8 | yes, same | yes | boards, push, (a) |
| 2.8 | ObstructionToMixing §3.13 | yes, same | yes | (a) t, u, h, price ratio 2α/(1+t)^8; (c) I, lanes ≤ zmin |
| 2.8 | ObstructionToMixing §5.24 | yes, same | yes | blocks, steps, #boards ≤ A², #steps ≤ A³ |
| 2.8 | ObstructionToMixing §5.26 | yes, same | yes | media, On, cylinders, pool; (c), (d), (e) |
| 2.8 | SimultaneousArithmeticRealization 1.3 | yes, same | yes | Up, Close, (iii)–(v): sums over a finite set, powers, inverses, |x − y| ≤ b·y |
| 2.9 | SimultaneousArithmeticRealization 1.1 | yes, in each of its three design submissions on the board | yes | environments, Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits |
| 2.9 | ActivationOfProjectedProductsPartII §4.14 | yes, open head 63c359e | yes | (a) range, (c) blocks, validity, claim, (e) knots |
| 2.9 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | stage, e(p), (a)–(c) |
| 2.9 | ObstructionToMixing §1.2 | yes, same | yes | shapes, full_i ≤ spec, base shape |
| 2.9 | ObstructionToMixing §1.3 | yes, same | yes | (c) P, B ∈ [3/2, 5/2] |
| 2.9 | ObstructionToMixing §2.8 | yes, same | yes | boards, push, (a) |
| 2.9 | ObstructionToMixing §5.24 | yes, same | yes | blocks, steps, #boards ≤ A², #steps ≤ A³ |
| 2.10 | SimultaneousArithmeticRealization 1.1 | yes, in each of its three design submissions on the board | yes | environments, Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits |
| 2.10 | ActivationOfProjectedProductsPartII §4.14 | yes, open head 63c359e | yes | (a) range, (c) blocks, validity, claim, (e) knots |
| 2.10 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | stage, e(p), (a)–(c) |
| 2.10 | ObstructionToMixing §3.13 | yes, same | yes | (a) t, u, h, price ratio 2α/(1+t)^8; (c) I, lanes ≤ zmin |
| 2.10 | ObstructionToMixing §3.14 | yes, same | yes | cut, span, side·K = band·h/(1+t), target, T, bypass |
| 2.10 | ObstructionToMixing §3.15 | yes, same | yes | rows, R, C, good and the three Close comparisons |
| 2.10 | ObstructionToMixing §3.17 | yes, same | yes | Pass = [0, bypass), YID = [0, T)^d |
| 2.10 | ObstructionToMixing §3.18 | yes, same | yes | cy, keepX, keepZ, (a) |ymid| + span/2 ≤ (1 − cut)·u/2 |
| 2.10 | ObstructionToMixing §5.24 | yes, same | yes | blocks, steps, #boards ≤ A², #steps ≤ A³ |
| 2.10 | ObstructionToMixing §5.26 | yes, same | yes | media, On, cylinders, pool; (c), (d), (e) |
| 3.11 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | stage, e(p), (a)–(c) |
| 3.11 | SimultaneousArithmeticRealization 1.1 | yes, in each of its three design submissions on the board | yes | environments, Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits |
| 3.11 | SimultaneousArithmeticRealization 1.3 | yes, same | yes | Up, Close, (iii)–(v): sums over a finite set, powers, inverses, |x − y| ≤ b·y |
| 3.12 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | stage, e(p), (a)–(c) |
| 3.12 | SimultaneousArithmeticRealization 1.3 | yes, same | yes | Up, Close, (iii)–(v): sums over a finite set, powers, inverses, |x − y| ≤ b·y |
| 3.13 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | stage, e(p), (a)–(c) |
| 3.13 | ObstructionToMixing §1.3 | yes, same | yes | (c) P, B ∈ [3/2, 5/2] |
| 3.13 | SimultaneousArithmeticRealization 1.3 | yes, same | yes | Up, Close, (iii)–(v): sums over a finite set, powers, inverses, |x − y| ≤ b·y |
| 4.16 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | stage, e(p), (a)–(c) |
| 4.16 | ObstructionToMixing §1.5 | yes, same | yes | lanes = 2^(bits+4cat), price = lanes·B^d/P^(d+8) |
| 4.16 | ObstructionToMixing §1.6 | yes, same | yes | (a) both Close bounds, (c) full fog; signal = (log 2)³/(2N^40) |
| 4.16 | ObstructionToMixing §1.7 | yes, same | yes | (a) product formula, (b) floors, ceilings, factor 2 |
| 4.16 | ObstructionToMixing §5.24 | yes, same | yes | blocks, steps, #boards ≤ A², #steps ≤ A³ |
| 4.16 | ObstructionToMixing §5.26 | yes, same | yes | media, On, cylinders, pool; (c), (d), (e) |
| 4.16 | SimultaneousArithmeticRealization 1.3 | yes, same | yes | Up, Close, (iii)–(v): sums over a finite set, powers, inverses, |x − y| ≤ b·y |
| 4.17 | SimultaneousArithmeticRealization 1.1 | yes, in each of its three design submissions on the board | yes | environments, Valid, rectangles, core, Apart, cells, x^h, Good, CellCone, payload, bricks, travel, BrickCone, stocks, place, Fits |
| 4.17 | SimultaneousArithmeticRealization 1.2 | yes, same | yes | tables, signed cell tables, scalars, identity, mul, post, pre, Missing, Square, sectors, activation(G, h), mass(h), Ready; API: closure laws |
| 4.19 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | stage, e(p), (a)–(c) |
| 4.19 | ObstructionToMixing §1.6 | yes, same | yes | (a) both Close bounds, (c) full fog; signal = (log 2)³/(2N^40) |
| 4.19 | SimultaneousArithmeticRealization 1.3 | yes, same | yes | Up, Close, (iii)–(v): sums over a finite set, powers, inverses, |x − y| ≤ b·y |
| 4.20 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | stage, e(p), (a)–(c) |
| 4.20 | ObstructionToMixing §1.7 | yes, same | yes | (a) product formula, (b) floors, ceilings, factor 2 |
| 4.20 | ObstructionToMixing §3.13 | yes, same | yes | (a) t, u, h, price ratio 2α/(1+t)^8; (c) I, lanes ≤ zmin |
| 4.20 | ObstructionToMixing §3.15 | yes, same | yes | rows, R, C, good and the three Close comparisons |
| 4.20 | ObstructionToMixing §3.18 | yes, same | yes | cy, keepX, keepZ, (a) |ymid| + span/2 ≤ (1 − cut)·u/2 |
| 4.20 | ObstructionToMixing §4.19 | yes, same | yes | (a) for fine n: keepZ against retained, keepX against retained·α |
| 4.20 | ObstructionToMixing §4.20 | yes, same | yes | Regular(n, S); (a) existence for fine n ≤ s^(−10000) |
| 4.20 | ObstructionToMixing §4.21 | yes, same | yes | Good; (a) frequency of ¬Good at most A^(−120) for fine n and regular S |
| 4.20 | ObstructionToMixing §5.24 | yes, same | yes | blocks, steps, #boards ≤ A², #steps ≤ A³ |
| 4.20 | ObstructionToMixing §5.26 | yes, same | yes | media, On, cylinders, pool; (c), (d), (e) |
| 4.20 | ObstructionToMixing §5.27 | yes, same | yes | (c) passes and chart, #pool = bypass; (d) every medium |
| 4.20 | ActivationOfProjectedProductsPartII §4.14 | yes, open head 63c359e | yes | (a) range, (c) blocks, validity, claim, (e) knots |
| 4.20 | SimultaneousArithmeticRealization 1.3 | yes, same | yes | Up, Close, (iii)–(v): sums over a finite set, powers, inverses, |x − y| ≤ b·y |
| 4.21 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | stage, e(p), (a)–(c) |
| 4.21 | ObstructionToMixing §1.3 | yes, same | yes | (c) P, B ∈ [3/2, 5/2] |
| 4.21 | ObstructionToMixing §3.13 | yes, same | yes | (a) t, u, h, price ratio 2α/(1+t)^8; (c) I, lanes ≤ zmin |
| 4.21 | ObstructionToMixing §3.15 | yes, same | yes | rows, R, C, good and the three Close comparisons |
| 4.21 | ObstructionToMixing §4.19 | yes, same | yes | (a) for fine n: keepZ against retained, keepX against retained·α |
| 4.21 | ObstructionToMixing §4.20 | yes, same | yes | Regular(n, S); (a) existence for fine n ≤ s^(−10000) |
| 4.21 | ObstructionToMixing §4.21 | yes, same | yes | Good; (a) frequency of ¬Good at most A^(−120) for fine n and regular S |
| 4.21 | ObstructionToMixing §5.26 | yes, same | yes | media, On, cylinders, pool; (c), (d), (e) |
| 4.21 | SimultaneousArithmeticRealization 1.3 | yes, same | yes | Up, Close, (iii)–(v): sums over a finite set, powers, inverses, |x − y| ≤ b·y |

The needs items that name Mathlib (4.17, 4.18) were opened at the pin: `PEquiv.toMatrix_apply`, `PEquiv.toMatrix_mul_apply`, `PEquiv.mul_toMatrix_apply`, `PEquiv.toMatrix_trans` and `PEquiv.toMatrix_refl` in Mathlib/Data/Matrix/PEquiv.lean; `PEquiv.symm_symm`, `PEquiv.ofSet`, `PEquiv.ofSet_univ`, `PEquiv.self_trans_symm` and `PEquiv.symm_trans_self` in Mathlib/Basic/PEquiv.lean; `PartialEquiv.ofSet`, `Finset.exists_subset_card_eq`, `Finset.card_compl`, `Fintype.equivOfCardEq`, `Fintype.card_fun`, `finsum_eq_sum_of_fintype` and the six floor and ceiling lemmas. The statements read there are the ones 4.17 uses: `self_trans_symm` gives the partial identity of the domain, `symm_trans_self` that of the range.

**Words kept apart.** The 13 pointers of "Words with other meanings" resolve where they point: the stage of ActivationOfProjectedProductsPartIV §2.4 and of PressureLawsAndTaggedPacketsPartV §2.3(d), the stock of PressureLawsAndTaggedPacketsPartIV §2.2, the scene and frame of PressureLawsAndTaggedPackets §1.1, the packs, colours and scenes of ObstructionToMixing §2.9, the slots of §2.12 there, the piece of ActivationOfProjectedProductsPartII §3.12, its Ready of §4.15, the pack of ActivationOfProjectedProductsPartV §3.13, the panel certificate of NoPatchRuleByDiagonalizationPartIII, and the stage, pitch and lane actions of SimultaneousArithmeticRealization §§2.8, 3.13 and 3.14.

**Consumers.** ObstructionToMixingPartIII, later in the merge order, cites 1.3, 1.4, 2.8–2.10, 3.13, 3.14, 4.17 and 4.20 of this roadmap by these ids at its open head; SamplingFromExpandingNetsPartII §4.19(b) is the sampling theorem; HyperfiniteLengthCategoriesPartII §5.14(e) defines the scales EjS_j. The last entry is C01.

**Ownership.** No overlap with an open pull request is reported, and no pull request other than this one changes the folder. The closest roadmaps (ObstructionToMixingPartIII, ObstructionToMixing, ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartII, ActivationOfProjectedProductsPartII) state none of this roadmap's objects. Clauses 1.2(c)–(d) and the sums of 1.4 repeat laws of SimultaneousArithmeticRealization §§1.2 and 1.3 and cite them there, as the filed text has them. The package adds nothing to a supplier (its list of additions is empty) and the pull request changes only the package folder.

**Policy.** No pull-request number, process narrative, `lemma`, `set_option`, algorithm or machine path in the README or the Lean file; every section has a locator, a status and a needs line; no library locator carries a line number.

**Dependency check.**

    depcheck: 158 roadmaps, 825 edges, 0 problem(s)

**Sections check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e); ObstructionToMixing (#9253 at b5de37a)
    sections: 0 finding(s) against 2959c83e5c5b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Fidelity to the filed text** (board issue 41707). Sections 1–22 of the filed text were set beside 1.1–4.22: every definition, clause, constant and status is carried (statuses: definition for §1; T1 for §§2–7, 9, 11–19; "T1; the counts T2" for §8; the three statuses of §10; "T1 given Part I" for §§20–21; comparison for §22; "proved in the collection's Lean development" carried once in the Conventions for all of 1.1–4.21). The filed citations follow the texts to their present ids (SimultaneousArithmeticRealization §§1–6 to §§1.1–1.6; ActivationOfProjectedProductsPartII §14 to §4.14; PressureLawsAndTaggedPacketsPartIV §10 to §5.10; HyperfiniteLengthCategories §§5, 9–10 to §§2.5, 4.9, 4.10; its Part II §§2, 14(e) to §§1.2, 5.14(e); its Part III §§2, 4, 9, 12 to §§1.2, 2.4, 3.9, 3.12; Part I by its own ids; SamplingFromExpandingNetsPartII §19(b) to §4.19(b)). §17 is carried as 4.17(b) with the general 4.17(a) beside it and its matrix identities as citations of Mathlib; §21(a) is first in 4.21(a) with the clause for every board beside it. Route details differ in two places without touching a statement (2.8 bounds the replicas by zmin^320 where the filed route says zmin^350; 1.7 shortens the filed chain of the load).

Filed text: 22 sections compared; departures: none

## Beyond the filed text

The API of 1.1; 0 and negatives of scalars in 1.2(c); 4.17(a) for every stock and the identification with `PEquiv.toMatrix`; the clause of 4.21(a) for every board; the frame-free sentence of 1.5; the medium as a parameter (Conventions); 51 Checks, of which the filed text has four; the Examples; the needs items HyperfiniteLengthCategories 2.4 and ObstructionToMixing §1.1 where routes use them. Each was recomputed above or opened in its supplier.

## Not verifiable

- Twenty of the 21 library locator lines: the worker holds the text of Housing/Activate.lean only, so the declaration names of the other 32 files were not compared with the files in this pass. The statements they are cited for were recomputed.
- The status "proved in the collection's Lean development": read in Housing/Activate.lean (closed terms for load, mass, claim and Piece.Packed.ready); nothing was built.
- SimultaneousArithmeticRealization and the three HyperfiniteLengthCategories roadmaps have no accepted text; their ids are those of design submissions and may move.
- InterpolationAtRetainedPlacesPartIII and VerticalFluxReductionPartII and PartIII exist only as filed targets, so what the consumers' list says they use was not compared with a text.
- No Lean was run: the file has no declaration, and the first round's repair report records that it elaborates.

## Questions for the author

- none

Source independence: 13 passages compared with 2 sources (the seven lines of 4.22 with OAI26TSF Definitions 8.5–8.9, Theorem 12.9 and its page of requirements, §12.4.2 and "Lengths of repeated copies"; the Summary's panel activation, 1.7(b), 1.7(c), the Load, Mass and Chain steps and the docstring of the Lean file with Housing/Activate.lean), none shared beyond formulas and terms of at most six consecutive words; largest share OAI26lib, 21 of 28 locator lines; contents compared with OAI26lib, which has a file tree and no table of contents (33 files in two folders against 21 sections in four layers whose order the needs lines 1.3 → 1.4, 1.5 → 1.6 → 1.7 → 3.12, 2.8 → 2.9 → 2.10 → 3.11 → 3.13 → 3.14 → 3.15 and 4.16 → 4.20 → 4.21 force), and with the contents of OAI26TSF (Sections 8 and 12.4, of which 4.22 alone speaks): independent. The other 32 library files were not read in this pass.

Research link: Through ObstructionToMixingPartIII the roadmap supplies the Lean form of the "Obstruction to mixing" theorem (OpenAI 2026, Theorem 12.9 of the Tate–Shafarevich preprint), which the collection's formal assemblies on elliptic L-functions and Tate–Shafarevich groups use; rests on the README's Summary and on OAI26TSF Theorem 12.9, read at its printed page 338.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): the four headlines and every central notion are carried by the OpenAI mathematics collection (openai/math: Lean library at commit 25d68c0 and 2026 preprint, unrefereed, read in the worker's texts), meeting the tests of published mathematics, personal mathematics and importance. Field: mathematics. No source author is the pull request's author.

## Source issues

- none

## For the human reviewers

- **Supplier not yet admitted.** SimultaneousArithmeticRealization, cited by 18 sections, exists only as three design submissions on the board and is absent from the merge order; an earlier repair recorded its admission as the intake's decision. This roadmap cannot merge before it.
- **Licence.** Both sources are files of openai/math (Apache-2.0 by its LICENSE file, copyright line unfilled), machine-written and unrefereed; the README restates the library's statements in prose, and `Suggested.lean` declares nothing.
- **Not tested.** OAI26lib has the largest share of the locators and no table of contents; the arrangement was compared with its file list, and only one of its 33 files was read in this pass.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5d953b2985998c9a9c364012d3a4473eab31a8fb", "job": "RT-ObstructionToMixingPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x72"} -->
