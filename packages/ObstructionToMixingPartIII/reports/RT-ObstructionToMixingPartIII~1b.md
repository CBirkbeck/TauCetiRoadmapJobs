<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46471#issuecomment-8094220850 -->
Red team round 1 pass b (claude) of 707882f

Verdict: needs_changes

**Source independence:** 10 passages compared with 2 sources (OAI26TSF at Theorem 12.9, §12.1.1, §8.1, Lemma 12.12, the opening of §12.4.2 and its three named paragraphs; OAI26lib at the two docstrings of Geo/Relative.lean), none copied; the longest shared run is 11 words, in the list of bounds of Theorem 12.9 restated in 6.22 (a list of data with its constants); largest share OAI26lib, 23 of 29 locator places; contents compared with OAI26TSF §12.4.2: independent (its order is design rule, layers, choice of a layer, lengths of copies, one matrix, completion maps; the README's is recipes, activation test, bands, consoles, tracks, cube, with the dependencies it states forcing Layer 1 before 2 and 3, 0 before 4, 1–4 before 5, 5 before 6); the file listing of OAI26lib could not be read beyond one file, so the arrangement against it was not tested.

**Research link:** The goal of 6.21 is a hypothesis of the formal assemblies of the OpenAI mathematics collection (OpenAI, 2026) for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; its manuscript counterpart is Theorem 12.9 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*. Rests on the README Summary and 6.22, and on OAI26TSF pp. 338–339.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of fit: both sources are unrefereed texts of the OpenAI mathematics collection (openai/math, title page and repository read). Field: mathematics (nonstandard methods serving number theory). No author matches the pull request's. Lowest rungs 1.1 and 3.8(b) stand on Mathlib alone.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The bound α ≤ 1 and the rise's t and h are taken from ObstructionToMixing §3.13, which no Needs line lists, and two sentences attribute the bound to §3.15, which states only 1/8 ≤ β ≤ α

   An implementer of 5.14(a) and 5.16(d) who opens the section cited finds no upper bound for β, and the schedule built from the Needs lines has no edge from this roadmap to the section of ObstructionToMixing on rises.

   How I know. ObstructionToMixing §3.15 (head and tail of the palette), as the package of that roadmap on the board states it, proves "1/8 ≤ β ≤ α", the Close comparisons for cols, R and C, C·(1 + t)^8 ≤ R, rows·R ≤ 2I, good ≤ I and pack·(I − good) ≤ I; it has no clause α ≤ 1. That clause is §3.13(a) there ("… and 1/4 ≤ α ≤ 1"), where t, u, h, I and α of a rise are also defined. In this README:

   - the Check "β is a fraction" of 2.7 (line 340) writes "1/8 ≤ β ≤ α ≤ 1 (ObstructionToMixing §3.15)";
   - the route of 5.16(d) (line 614) writes "1/8 ≤ rate(f) ≤ 1 (ObstructionToMixing §3.15)", and the laser's clause 0 ≤ p ≤ 1 of SamplingFromExpandingNets §1.4(b) needs the upper bound;
   - the route of 5.14(a) (line 556) derives cols ≤ β·rows ≤ rows from "the constants of ObstructionToMixing §§1.1, 3.14, 3.15, 4.21 and 5.24"; the second inequality is β ≤ 1;
   - 1.5 defines posZ_f with knots_(h_f) and 2.6 builds the lamp with ratio t_f, the farm at h_f and the clause (1 − s²)·C·(1 + t_f)^8 ≤ R; t_f and h_f are the rise's (Conventions, line 36, which cites §3.13).

   `ObstructionToMixing 3.13` occurs on no Needs line and in no Dependencies paragraph (the only occurrences of 3.13 for that roadmap are the Conventions bullet, the scope list and the contract line "§§3.13–3.15", which does give "1/8 ≤ β ≤ 1" for the three sections together).

   The smallest change: write "ObstructionToMixing §§3.13(a) and 3.15" in the Check of 2.7 and in the route of 5.16(d); add §3.13 to the list of sections in the route of 5.14(a); and add the item `ObstructionToMixing 3.13` to the Needs lines of 1.5, 2.6, 5.14 and 5.16 and to the Dependencies paragraphs of Layers 1, 2 and 5. Tested on the instance: with §3.13(a), β ≤ α ≤ 1 gives cols = ⌊β·rows⌋ ≤ rows and 1/8 ≤ rate(f) ≤ 1, as the two routes use. This roadmap has no section 3.13 of its own, so the item reads as the supplier's.

**Summary.** One finding, of the supplier-drift kind: the bound α ≤ 1 and the rise's t, h are used in five sections but the section of ObstructionToMixing that states them (3.13) is on no Needs line, and two sentences attribute the bound to §3.15, which does not state it. Everything else I recomputed holds: all 24 sections and every Check were evaluated, the two general sections 0.23 and 0.24 were re-derived from the cited clauses, every cited supplier section that has a readable text exists and states what is used, and the filed text is carried without departure. One small correction and two format notes, none blocking. `Suggested.lean` declares nothing and its docstring names the four headlines as not statable; I agree with that reading of the pins.

## C01 — The first clause of 5.16(c) is 4.13(c) again

5.16(c) states dim view(★Seat m) = res(★stake m) for every internal node mask m; since seats(m) = view(★Seat m) by the definition in 4.13, this is 4.13(c) word for word, and its route says so. As a target it asks an implementer for nothing. The clause is in the filed text and stays; a parenthesis "(this is 4.13(c), repeated for use in (d))" would say what it is.

## N01 — The bare form of the board-only suppliers' ids collides with this roadmap's own ids

The Needs lines write `HyperfiniteLengthCategoriesPartII 4.12`, `ObstructionToMixingPartII 1.3`, `SimultaneousArithmeticRealization 1.2` and the like without a section sign, and this roadmap has sections 1.1–1.5, 3.9, 3.10, 4.11–4.13, 5.14 and 5.18 of the same numbers (0.24 would then seem to need its own consumer 4.13). The Conventions explain the form, and it is read correctly while those roadmaps have no text in the content repository; when one of them gains a pull request there, its items take the section sign, as the three open suppliers already do.

## N02 — "active" is used in the Check of 4.11 before 6.21(a) defines it

The Check "The zero object" of 4.11 (line 472) says that every action on V = 0 is active; Active is defined in 6.21(a). A pointer "(6.21(a))" would do.

## The pass: `Suggested.lean`

The file has no declaration, no `variable`, no instance context and no `set_option`: a module docstring, one import and an empty namespace. Table of declarations: none. Headlines listed from the README and their treatment:

| headline | README | statable at the pins? | what I checked |
| --- | --- | --- | --- |
| the veto and the goal | 6.21(b), (d), theorem | no | the pinned Tau Ceti has no file mentioning length categories, hyperfinite or internal types; Mathlib `Hyperreal` is one ultrapower of ℝ with no internal types or scales; docstring names it and its carriers |
| the block | 6.19(f) | no | needs consoles, tracks, cubes; named in the docstring |
| the lengths of seats | 4.13(c)–(d) | no | needs the stock of a stage and R_G; named in the docstring |
| proportionality to internal size | 0.24 | no | needs internal cardinality, legality, R_G; named in the docstring |

No stand-in, no padding. The docstring's remark that 1.1 and 3.8(b) are statable but are not headlines is right: they are Euclidean-division facts.

## The pass: README targets, with the values computed

| statement | instances tried | values on each side | result |
| --- | --- | --- | --- |
| 0.23(a)–(c) | e = id, 0; ℚ²: e(a,b) = (a,0), f(a,b) = (a,a); e, f(a,b) = (0,a+b) | f² = f; e∘f = e, f∘e = f, range(e∘f) = ℚ(1,0) ≠ 0 = range e ⊓ range f; second pair: e∘f = 0, f∘e(a,b) = (0,a), (e+f)²(1,0) = (1,2) ≠ (1,1) | statement and all three Checks hold; route re-derived from HyperfiniteLengthCategoriesPartIII §§3.9(b),(c), 3.12(b),(c), 3.13(c) |
| 0.24 | A = ∅; A = [2], μ = indicator of 0; μ = res(density)·x; \|A\|ₕ not moderate; the advance in both cases; the progression | ∅: 0 = 0; [2]: μ({1}) = 0 ≠ 1/2; \|δ\| ≤ 2b; case \|s\| > \|A∖t\|: δ(u) = δ(s) − δ(v) = δ(s) + δ(t); res(n)·\|c\| ≥ 4b + \|c\| > 4b ≥ \|F(n) − F(0)\| | holds; every step found in HyperfiniteLengthCategoriesPartII §§2.6(b), 2.7(b),(c), 4.12(a),(b), 4.13(e), 5.14(f) |
| 1.1(a)–(c) | half = 1, 2, 3; a = −1; w = none | half 2: spin_1(1) = 0, twist_1(1) = −1; carry_(−1)(0) = −1; cocycle at (−1, 1, 1): 1 = (−1)(−1); half 3: turn(1,2,0) = −1, turn(2,2,1) = −1, twist_1(0) = 1; none: both sides 0 | holds; four Checks recomputed |
| 1.2(a)–(c) | r = none; r = 0; a cable label | 0 table; entries 0/1; zero recipe at (z′, x, y) gives 1 where bare gives 0 (read z′ ≠ row y) | holds |
| 1.3(a)–(d) | half = 1; half = 2, a = 1 | rotor_1 = −identity; pre side: 1·twist_1(0) = 1 = turn(1,0,1); post side by the first shift law; mul(rotor_a, rotor_b) entry twist_a(spin_b)·twist_b | holds |
| 1.4 | table(r, f) = 0; the diamond's orientation | both composites 0, Vote with c = 0; g′∘f = f′∘g matches f.t = g′.s, g.t = f′.s of ObstructionToMixing §5.27 | consistent (T2: side conditions not recomputed) |
| 1.5(a)–(d) | the strip estimate at a = 1 + ε/s, c = M², w = 1/M; a = 1 + s | (ε/s)·M² ≤ M^(−7.999); \|x − c\| ≤ w/2 + 2M^(−7) ≤ w/2 + 1/M²; with s: ≥ s·M² | holds; validity clauses read in the filed text of SimultaneousArithmeticRealization §1(a) |
| 2.6(a)–(c) | P false, P true; payload; sign of normY | 0 and ν^d members; (total/ν)^d/level^(d+8)·ν^d·freq = freq·total^d/level^(d+8); normY + normZ = (a − level_s)/total with level_t = level_s + hop | consistent with the valid panel of ObstructionToMixingPartII §1.3(b) (cols, rows, room at s^100 = margin) |
| 2.7(a)–(b) | κ = half; κ = 2·half·a; half = 2 | turn(2,0,0) = −1; turn(4,0,0) = 1 | holds; (b) is ObstructionToMixing §4.21(c) read at boosted points |
| 3.8(a)–(b) | w = 0; w = 3, k = 7; i = 5, j = 0, read = 6 | band never holds, third clause 0 ≤ 0; ⌊7/3⌋ = 2, band(6,3,7); key = 1 against truncated 6 | holds |
| 3.9(a)–(e) | C = 2, R = 3, (j,c,i,r) = (1,1,2,0); cols = 1 | amp(y,3,6) = solo(λ(2,1))(y,1,0); stake ratio good/C = cols; (d) entrywise: table(amp)(plugZ_i z, plugX_j x, y) | holds |
| 3.10(a)–(e) | empty switches; the four cases x ∈/∉ src π, z ∈/∉ dst π′ | each case gives equal entries or 0 = 0; (I − good)/I ≤ 1/pack = n^(−130) | holds |
| 4.11(a)–(c) | V = 0; u = 0 | dim 0 ≠ 1; chip(0) = 2·chip(0) | holds; legality of chip, play is a law of an action (ObstructionToMixingPartII §1.1) |
| 4.12(a)–(e) | P = Q = all; stage/hub | 1 ≠ 2; 1/2 + 1/2 = 1; ⊔ for overlapping P, Q by P ∨ (Q ∧ ¬P) | holds |
| 4.13(a)–(d) | m = all, ∅; dim V = 2; direction of the walk | dim V/2; 0; 2·res(stake); walk has hub→stage and stage→hub edges of one node (ObstructionToMixingPartII §3.15), so both inequalities are available; μ(all) = dim V/2, res(\|b\|/\|shares\|)·dim V/2 = dim V·res(density) | holds, (d) included |
| 5.14(a)–(c) | exponents; half = 1 | 128·500·64 = 4096000; 128·1500 = 192000; 128·500·4000 = 256000000; 128·500·400 = 25600000; 128·200 = 25600; wave(half) + wave(0) = chip(0) = 0 | holds (the bound cols ≤ Rows: R01) |
| 5.15(a)–(d) | the tolerance clause | {within s²} ⊆ {within 1/M_c}, so the rig's hypothesis implies that of 1.5(d) | holds; matches the rig of SamplingFromExpandingNets §1.4(a) clause by clause |
| 5.16(a)–(d) | gaps; loss | 64000·62 = 3968000; 64000·99 = 6336000; A^(−63) ≤ A^(−62); lost ≤ gap(100) ≤ gap(99), second loss term 0 | holds (rate ≤ 1: R01); reader matches §1.3(c) there with P = reso |
| 5.17(a)–(c) | cols = 1; i ≠ j | backS_i∘liftS_j = 0, backS_i∘liftS_i∘inc = inc; rank = res(cols)·dim X = dim head | holds |
| 5.18(a)–(e) | arithmetic; J a point; quantifier of ≤ₐ | gap(35) + gap(29) + gap(50) ≤ 3·gap(29) ≤ gap(25); b² = A^66 ≥ A^64; error < d^(−n) for all n, so ≤ gap(25) and avg ≤ 2·gap(25) ≤ gap(24); A³·gap(24) = gap(21) | holds; solving bound res(m)·h + b·dim X + ε as in SamplingFromExpandingNets §1.5(c) |
| 6.19(a)–(f) | toll; signal; pack clauses | −2500 − 200 = −2700; −9500, −15000; (log 2)³/2 = 0.1665; 0.1665 ≥ N^(−960); read_i∘toss_j = 0, read_i∘toss_i = proj(tail); store ⊓ view(¬tail) ≤ head | holds; cube clauses match ObstructionToMixing §2.9 (the pack there also assumes n_fog = spec, which (d) does not need) |
| 6.20(a)–(e) | exponents; horizon; stage axioms | 128·2^(x−20) = 2^(x−13); 611·2^20 = 640679936 ≥ 640000000 > 639631360; 11/2^20 = 1.05·10^(−5) < 5.7·10^(−4); (bit·idx)² ≤ Qbits³; s² = exp(−2N0^40) ≤ 1/(2·exp N0) | holds against ObstructionToMixing §1.1 and the clock of SamplingFromExpandingNets §1.1 |
| 6.21(a)–(e), theorem | dim V = 2; the port's sizes; bare ≺ | (rough) fails: prize > 0.17·prize·N^(−38); Port as in §1.6(c) there with q = n; bare ≺ is ≺_2 (HyperfiniteLengthCategoriesPartII Conventions), so log L < n | holds; the theorem's route closes with 6.19(f) |
| 6.22 | every locator | pages 167, 315, 316, 328, 329, 338–339, 340, 341, 345, 346, 347 read on the running heads | comparison accurate |

## Supplier citations of the Needs lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.23 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (accepted design on the board) | yes | heading and key terms opened, clauses not read line by line |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted design on the board) | yes |  |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes |  |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted design on the board) | yes |  |
| 0.24 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes |  |
| 0.24 | HyperfiniteLengthCategories 3.6 | yes (accepted design on the board) | yes |  |
| 0.24 | HyperfiniteLengthCategories 3.7 | yes (accepted design on the board) | yes | heading and key terms opened, clauses not read line by line |
| 0.24 | HyperfiniteLengthCategories 4.9 | yes (accepted design on the board) | yes | heading and key terms opened, clauses not read line by line |
| 0.24 | HyperfiniteLengthCategories 4.10 | yes (accepted design on the board) | yes |  |
| 0.24 | HyperfiniteLengthCategories 4.11 | yes (accepted design on the board) | yes | heading and key terms opened, clauses not read line by line |
| 0.24 | HyperfiniteLengthCategoriesPartII 1.2 | yes (accepted design on the board) | yes |  |
| 0.24 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted design on the board) | yes |  |
| 0.24 | HyperfiniteLengthCategoriesPartII 2.7 | yes (accepted design on the board) | yes |  |
| 0.24 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes |  |
| 0.24 | HyperfiniteLengthCategoriesPartII 4.13 | yes (accepted design on the board) | yes |  |
| 0.24 | HyperfiniteLengthCategoriesPartII 5.14 | yes (accepted design on the board) | yes |  |
| 1.2 | ObstructionToMixing 5.24 | yes (package README on the board main) | yes |  |
| 1.2 | ObstructionToMixing 5.26 | yes (package README on the board main) | yes |  |
| 1.2 | ObstructionToMixing 5.27 | yes (package README on the board main) | yes |  |
| 1.2 | ObstructionToMixingPartII 2.8 | yes (accepted design on the board) | yes |  |
| 1.2 | ObstructionToMixingPartII 2.9 | yes (accepted design on the board) | yes |  |
| 1.2 | ObstructionToMixingPartII 2.10 | yes (accepted design on the board) | yes |  |
| 1.2 | SimultaneousArithmeticRealization 1.2 | no text readable | not checkable | filed text of that roadmap, §2, states it |
| 1.3 | ObstructionToMixingPartII 2.8 | yes (accepted design on the board) | yes |  |
| 1.3 | ObstructionToMixingPartII 2.9 | yes (accepted design on the board) | yes |  |
| 1.3 | ObstructionToMixingPartII 2.10 | yes (accepted design on the board) | yes |  |
| 1.3 | ObstructionToMixingPartII 3.13 | yes (accepted design on the board) | yes |  |
| 1.3 | ObstructionToMixingPartII 3.14 | yes (accepted design on the board) | yes |  |
| 1.3 | ObstructionToMixingPartII 4.20 | yes (accepted design on the board) | yes |  |
| 1.3 | SimultaneousArithmeticRealization 1.2 | no text readable | not checkable | filed text of that roadmap, §2, states it |
| 1.4 | ObstructionToMixing 5.26 | yes (package README on the board main) | yes |  |
| 1.4 | ObstructionToMixing 5.27 | yes (package README on the board main) | yes |  |
| 1.4 | ObstructionToMixingPartII 2.8 | yes (accepted design on the board) | yes |  |
| 1.4 | ObstructionToMixingPartII 2.9 | yes (accepted design on the board) | yes |  |
| 1.4 | ObstructionToMixingPartII 2.10 | yes (accepted design on the board) | yes |  |
| 1.4 | SimultaneousArithmeticRealization 1.1 | no text readable | not checkable | filed text of that roadmap, §1, states it |
| 1.4 | SimultaneousArithmeticRealization 1.2 | no text readable | not checkable | filed text of that roadmap, §2, states it |
| 1.4 | SimultaneousArithmeticRealization 1.6 | no text readable | not checkable | filed text of that roadmap, §6, states it |
| 1.5 | ObstructionToMixing 4.21 | yes (package README on the board main) | yes |  |
| 1.5 | ObstructionToMixing 5.27 | yes (package README on the board main) | yes |  |
| 1.5 | ObstructionToMixingPartII 2.8 | yes (accepted design on the board) | yes |  |
| 1.5 | ObstructionToMixingPartII 2.10 | yes (accepted design on the board) | yes |  |
| 1.5 | ObstructionToMixingPartII 4.17 | yes (accepted design on the board) | yes |  |
| 1.5 | ObstructionToMixingPartII 4.20 | yes (accepted design on the board) | yes |  |
| 1.5 | SimultaneousArithmeticRealization 1.1 | no text readable | not checkable | filed text of that roadmap, §1, states it |
| 1.5 | SimultaneousArithmeticRealization 1.2 | no text readable | not checkable | filed text of that roadmap, §2, states it |
| 1.5 | SimultaneousArithmeticRealization 1.6 | no text readable | not checkable | filed text of that roadmap, §6, states it |
| 2.6 | ObstructionToMixing 3.15 | yes (package README on the board main) | partly | gives 1/8 ≤ β ≤ α; α ≤ 1 is in 3.13(a) (R01) |
| 2.6 | ObstructionToMixing 3.17 | yes (package README on the board main) | yes |  |
| 2.6 | ObstructionToMixing 3.18 | yes (package README on the board main) | yes | heading and key terms opened, clauses not read line by line |
| 2.6 | ObstructionToMixing 4.19 | yes (package README on the board main) | yes | heading and key terms opened, clauses not read line by line |
| 2.6 | ObstructionToMixing 4.22 | yes (package README on the board main) | yes |  |
| 2.6 | ObstructionToMixing 5.26 | yes (package README on the board main) | yes |  |
| 2.6 | ObstructionToMixing 5.27 | yes (package README on the board main) | yes |  |
| 2.6 | ObstructionToMixingPartII 1.3 | yes (accepted design on the board) | yes |  |
| 2.6 | ObstructionToMixingPartII 1.4 | yes (accepted design on the board) | yes | heading and key terms opened, clauses not read line by line |
| 2.6 | ObstructionToMixingPartII 2.8 | yes (accepted design on the board) | yes |  |
| 2.6 | ObstructionToMixingPartII 2.9 | yes (accepted design on the board) | yes |  |
| 2.6 | ObstructionToMixingPartII 2.10 | yes (accepted design on the board) | yes |  |
| 2.6 | ObstructionToMixingPartII 4.20 | yes (accepted design on the board) | yes |  |
| 2.6 | ActivationOfProjectedProductsPartII §4.14 | yes (open head) | yes |  |
| 2.7 | ObstructionToMixing 3.18 | yes (package README on the board main) | yes | heading and key terms opened, clauses not read line by line |
| 2.7 | ObstructionToMixing 4.20 | yes (package README on the board main) | yes | heading and key terms opened, clauses not read line by line |
| 2.7 | ObstructionToMixing 4.21 | yes (package README on the board main) | yes |  |
| 2.7 | ObstructionToMixingPartII 1.3 | yes (accepted design on the board) | yes |  |
| 2.7 | ObstructionToMixingPartII 3.14 | yes (accepted design on the board) | yes |  |
| 2.7 | ObstructionToMixingPartII 4.17 | yes (accepted design on the board) | yes |  |
| 2.7 | ObstructionToMixingPartII 4.20 | yes (accepted design on the board) | yes |  |
| 2.7 | ObstructionToMixingPartII 4.21 | yes (accepted design on the board) | yes |  |
| 2.7 | SimultaneousArithmeticRealization 1.2 | no text readable | not checkable | filed text of that roadmap, §2, states it |
| 3.8 | ObstructionToMixing 5.26 | yes (package README on the board main) | yes |  |
| 3.8 | ObstructionToMixingPartII 2.8 | yes (accepted design on the board) | yes |  |
| 3.8 | ObstructionToMixingPartII 2.9 | yes (accepted design on the board) | yes |  |
| 3.8 | ObstructionToMixingPartII 4.17 | yes (accepted design on the board) | yes |  |
| 3.9 | ObstructionToMixing 3.15 | yes (package README on the board main) | partly | gives 1/8 ≤ β ≤ α; α ≤ 1 is in 3.13(a) (R01) |
| 3.9 | ObstructionToMixing 5.26 | yes (package README on the board main) | yes |  |
| 3.9 | ObstructionToMixingPartII 4.16 | yes (accepted design on the board) | yes |  |
| 3.9 | ObstructionToMixingPartII 4.17 | yes (accepted design on the board) | yes |  |
| 3.9 | ObstructionToMixingPartII 4.20 | yes (accepted design on the board) | yes |  |
| 3.10 | ObstructionToMixing 2.8 | yes (package README on the board main) | yes | heading and key terms opened, clauses not read line by line |
| 3.10 | ObstructionToMixing 3.15 | yes (package README on the board main) | partly | gives 1/8 ≤ β ≤ α; α ≤ 1 is in 3.13(a) (R01) |
| 3.10 | ObstructionToMixing 5.24 | yes (package README on the board main) | yes |  |
| 3.10 | ObstructionToMixing 5.26 | yes (package README on the board main) | yes |  |
| 3.10 | ObstructionToMixingPartII 4.17 | yes (accepted design on the board) | yes |  |
| 3.10 | ObstructionToMixingPartII 4.20 | yes (accepted design on the board) | yes |  |
| 4.11 | ObstructionToMixingPartII 1.1 | yes (accepted design on the board) | yes |  |
| 4.11 | ObstructionToMixingPartII 2.10 | yes (accepted design on the board) | yes |  |
| 4.11 | SimultaneousArithmeticRealization 1.2 | no text readable | not checkable | filed text of that roadmap, §2, states it |
| 4.11 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes |  |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes |  |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted design on the board) | yes |  |
| 4.12 | ObstructionToMixingPartII 4.17 | yes (accepted design on the board) | yes |  |
| 4.12 | SimultaneousArithmeticRealization 1.2 | no text readable | not checkable | filed text of that roadmap, §2, states it |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted design on the board) | yes |  |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes |  |
| 4.13 | ObstructionToMixingPartII 3.13 | yes (accepted design on the board) | yes |  |
| 4.13 | ObstructionToMixingPartII 3.14 | yes (accepted design on the board) | yes |  |
| 4.13 | ObstructionToMixingPartII 3.15 | yes (accepted design on the board) | yes |  |
| 4.13 | ObstructionToMixingPartII 4.16 | yes (accepted design on the board) | yes |  |
| 4.13 | ObstructionToMixingPartII 4.17 | yes (accepted design on the board) | yes |  |
| 4.13 | ObstructionToMixingPartII 4.18 | yes (accepted design on the board) | yes |  |
| 4.13 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes |  |
| 4.13 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted design on the board) | yes |  |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted design on the board) | yes |  |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes |  |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted design on the board) | yes |  |
| 5.14 | ObstructionToMixing 1.1 | yes (package README on the board main) | yes |  |
| 5.14 | ObstructionToMixing 3.14 | yes (package README on the board main) | yes | heading and key terms opened, clauses not read line by line |
| 5.14 | ObstructionToMixing 3.15 | yes (package README on the board main) | partly | gives 1/8 ≤ β ≤ α; α ≤ 1 is in 3.13(a) (R01) |
| 5.14 | ObstructionToMixing 4.21 | yes (package README on the board main) | yes |  |
| 5.14 | ObstructionToMixing 5.24 | yes (package README on the board main) | yes |  |
| 5.14 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes |  |
| 5.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes (accepted design on the board) | yes |  |
| 5.14 | HyperfiniteLengthCategoriesPartII 2.7 | yes (accepted design on the board) | yes |  |
| 5.14 | SamplingFromExpandingNets §1.1 | yes (open head) | yes |  |
| 5.15 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes |  |
| 5.15 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted design on the board) | yes |  |
| 5.15 | SamplingFromExpandingNets §1.3 | yes (open head) | yes | heading and key terms opened, clauses not read line by line |
| 5.15 | SamplingFromExpandingNets §1.4 | yes (open head) | yes |  |
| 5.16 | ObstructionToMixing 3.15 | yes (package README on the board main) | partly | gives 1/8 ≤ β ≤ α; α ≤ 1 is in 3.13(a) (R01) |
| 5.16 | ObstructionToMixing 4.21 | yes (package README on the board main) | yes |  |
| 5.16 | ObstructionToMixingPartII 3.13 | yes (accepted design on the board) | yes |  |
| 5.16 | ObstructionToMixingPartII 4.20 | yes (accepted design on the board) | yes |  |
| 5.16 | ObstructionToMixingPartII 4.21 | yes (accepted design on the board) | yes |  |
| 5.16 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes |  |
| 5.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted design on the board) | yes |  |
| 5.16 | SamplingFromExpandingNets §1.3 | yes (open head) | yes | heading and key terms opened, clauses not read line by line |
| 5.16 | SamplingFromExpandingNets §1.4 | yes (open head) | yes |  |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted design on the board) | yes |  |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted design on the board) | yes |  |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted design on the board) | yes | heading and key terms opened, clauses not read line by line |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (accepted design on the board) | yes | heading and key terms opened, clauses not read line by line |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted design on the board) | yes |  |
| 5.17 | SamplingFromExpandingNets §1.5 | yes (open head) | yes |  |
| 5.18 | HyperfiniteLengthCategories 3.8 | yes (accepted design on the board) | yes | heading and key terms opened, clauses not read line by line |
| 5.18 | HyperfiniteLengthCategories 4.10 | yes (accepted design on the board) | yes |  |
| 5.18 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted design on the board) | yes |  |
| 5.18 | HyperfiniteLengthCategoriesPartII 2.7 | yes (accepted design on the board) | yes |  |
| 5.18 | HyperfiniteLengthCategoriesPartII 3.8 | yes (accepted design on the board) | yes |  |
| 5.18 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes |  |
| 5.18 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes |  |
| 5.18 | HyperfiniteLengthCategoriesPartIII 5.18 | yes (accepted design on the board) | yes |  |
| 5.18 | SamplingFromExpandingNets §1.5 | yes (open head) | yes |  |
| 5.18 | SamplingFromExpandingNets §1.6 | yes (open head) | yes |  |
| 5.18 | SamplingFromExpandingNets §1.7 | yes (open head) | yes |  |
| 5.18 | SamplingFromExpandingNets §4.21 | yes (open head) | yes |  |
| 6.19 | ObstructionToMixing 1.6 | yes (package README on the board main) | yes |  |
| 6.19 | ObstructionToMixing 2.8 | yes (package README on the board main) | yes | heading and key terms opened, clauses not read line by line |
| 6.19 | ObstructionToMixing 2.9 | yes (package README on the board main) | yes |  |
| 6.19 | ObstructionToMixing 2.12 | yes (package README on the board main) | yes |  |
| 6.19 | ObstructionToMixing 5.24 | yes (package README on the board main) | yes |  |
| 6.19 | ObstructionToMixing 5.27 | yes (package README on the board main) | yes |  |
| 6.19 | ObstructionToMixingPartII 4.16 | yes (accepted design on the board) | yes |  |
| 6.19 | ObstructionToMixingPartII 4.19 | yes (accepted design on the board) | yes |  |
| 6.19 | ObstructionToMixingPartII 4.20 | yes (accepted design on the board) | yes |  |
| 6.19 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes |  |
| 6.19 | HyperfiniteLengthCategoriesPartII 1.2 | yes (accepted design on the board) | yes |  |
| 6.19 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted design on the board) | yes |  |
| 6.19 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes |  |
| 6.19 | SamplingFromExpandingNets §1.6 | yes (open head) | yes |  |
| 6.19 | SamplingFromExpandingNets §1.7 | yes (open head) | yes |  |
| 6.20 | ObstructionToMixing 1.1 | yes (package README on the board main) | yes |  |
| 6.20 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes |  |
| 6.20 | HyperfiniteLengthCategories 3.6 | yes (accepted design on the board) | yes |  |
| 6.20 | HyperfiniteLengthCategories 3.7 | yes (accepted design on the board) | yes | heading and key terms opened, clauses not read line by line |
| 6.20 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted design on the board) | yes |  |
| 6.20 | HyperfiniteLengthCategoriesPartII 1.2 | yes (accepted design on the board) | yes |  |
| 6.20 | HyperfiniteLengthCategoriesPartII 5.14 | yes (accepted design on the board) | yes |  |
| 6.20 | SamplingFromExpandingNets §1.1 | yes (open head) | yes |  |
| 6.21 | ObstructionToMixingPartII 1.1 | yes (accepted design on the board) | yes |  |
| 6.21 | ObstructionToMixingPartII 2.10 | yes (accepted design on the board) | yes |  |
| 6.21 | SimultaneousArithmeticRealization 1.1 | no text readable | not checkable | filed text of that roadmap, §1, states it |
| 6.21 | SimultaneousArithmeticRealization 1.2 | no text readable | not checkable | filed text of that roadmap, §2, states it |
| 6.21 | ActivationOfProjectedProductsPartII §4.14 | yes (open head) | yes |  |
| 6.21 | HyperfiniteLengthCategories 2.4 | yes (accepted design on the board) | yes | heading and key terms opened, clauses not read line by line |
| 6.21 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes |  |
| 6.21 | HyperfiniteLengthCategoriesPartII 1.2 | yes (accepted design on the board) | yes |  |
| 6.21 | HyperfiniteLengthCategoriesPartII 5.14 | yes (accepted design on the board) | yes |  |
| 6.21 | HyperfiniteLengthCategoriesPartIII 1.2 | yes (accepted design on the board) | yes | heading and key terms opened, clauses not read line by line |
| 6.21 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (accepted design on the board) | yes | heading and key terms opened, clauses not read line by line |
| 6.21 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted design on the board) | yes |  |
| 6.21 | SamplingFromExpandingNets §1.1 | yes (open head) | yes |  |
| 6.21 | SamplingFromExpandingNets §1.6 | yes (open head) | yes |  |
| 6.21 | SamplingFromExpandingNets §1.7 | yes (open head) | yes |  |
| 6.21 | SamplingFromExpandingNetsPartII §4.19 | yes (open head) | yes |  |

Where each text was read: ObstructionToMixing in the package of that name on the board's main branch; ObstructionToMixingPartII and the three HyperfiniteLengthCategories roadmaps in their accepted designs on the board; SamplingFromExpandingNets, its Part II and ActivationOfProjectedProductsPartII at the heads of their open pull requests. SamplingFromExpandingNetsPartII §4.19(b) (6.21) states the sampling theorem with the hypotheses and the bound 6.21(e) and 5.18(e) use; SamplingFromExpandingNets §4.21 proves Synchrony(c, C) for every clock and length category.

## Dependency and section checks

The dependency check printed `depcheck: 155 roadmaps, 808 edges, 0 problem(s)`: no UPWARD, CYCLE or moved line. This roadmap is last in the merge order, after SamplingFromExpandingNetsPartII, its last supplier there.

The check of the needs of sections did not run in this checkout: it reported that the check itself failed (it could not make its copy of the content checkout, an invalid git object for another roadmap's README) and that nothing was checked. I wrote no check of my own. By reading: every numbered section 0.23–6.21 has a Needs line (6.22 is a comparison with none and says so), the internal needs point backwards except 4.12 → 0.23 and 4.13 → 0.24, which are Layer 0, and I found no cycle among them.

## Verified sound

- Declarations read: 0 (the Lean file declares nothing); its 73 lines and the 958 lines of the README read whole.
- Targets read: 24 sections (0.23, 0.24, 1.1–6.22), with 57 Checks evaluated; none false, none vacuous. The Checks that separate a wrong variant do so on recomputation (floor against truncation in 1.1, the twist at the source phase in 1.3, the sign of normY in 2.6, the order of subtraction in 3.8, the row–column order of a stanza in 3.9, quotient before res in 0.24).
- Locators verified: 12 of OAI26TSF (all the README cites: §8.1, Theorems 11.23, 11.24, 12.3, 12.9, Lemma 12.12, §§12.1.1, 12.4.2 and three named paragraphs, with their printed pages); of OAI26lib, Geo/Relative.lean only (Live.track with its three clauses, NeedsSampling, relative, the console fields hostAction, live, length, odd named in the locator of 4.11, and the use of block and realize).
- Pinned declarations opened: `Int.ediv_emod_unique''` (Mathlib/Data/Int/Lemmas.lean, with the statement the contract line gives), `Int.negOnePow`, `Int.negOnePow_add` (Mathlib/Algebra/Ring/NegOnePow.lean), `Finset.exists_subset_card_eq` (Mathlib/Data/Finset/Card.lean), `Fintype.equivOfCardEq` (Mathlib/Data/Fintype/EquivFin.lean), `LinearMap.IsIdempotentElem.isCompl` (Mathlib/LinearAlgebra/Projection.lean), `Nat.div_add_mod`, `Nat.div_mul_le_self`, `Nat.div_lt_iff_lt_mul` (Lean core, Init/Data/Nat/Div/Basic.lean). All exist under these names.
- Sibling citations checked: 185 items of Needs lines (table above); 172 against a readable text, all found, one section not stating what is used (R01); 13 of SimultaneousArithmeticRealization against that roadmap's filed text only.
- Ownership: 0.23 and 0.24 searched by object in the three length-category designs (idempotent, proportional, permutation-invariant): HyperfiniteLengthCategoriesPartIII §3.13(c) has the endomorphism ring but no calculus of idempotents; HyperfiniteLengthCategoriesPartII §§4.12–4.13 have sums and telescoping but no proportionality; ObstructionToMixingPartII §4.18 has the finite exchange and advance only. Both sections say where they belong. Nothing in `Suggested.lean` can clash with another roadmap's names. Ownership against the other open pull requests was checked through the overlap lists given to me (none found), not by a search of my own beyond these suppliers.
- Policy: the pull request changes the package's README, Lean file, metadata, additions record and report only; no pull-request number, process narrative, `lemma`, `set_option` or machine path in the README or the Lean file; the two additions are sections of this roadmap, as their record says, and no gap remains.
- Filed text: 22 sections compared (with the scope, status and notation paragraphs and the end goal of board issue 41708); departures: none. The statuses are carried as filed (every statement of 1.1–6.21 proved in the collection's Lean development; the veto conditional on activity only). The filed route of §13(c) is carried through 0.24, which is its general form, with the constant 2b in place of 1; the renamings (bands → breadth, phase → period, and the others) are listed in the Conventions. The end goal of the filed "Why it matters" is the first paragraph of the Summary.

## Not verifiable

- SimultaneousArithmeticRealization §§1.1, 1.2 and 1.6: that roadmap has no text I could read (it is not on main, not an open pull request, not in the merge order, and the board checkout holds its filed text and two reviews of a design, not the design). Its filed text, §§1, 2 and 6 (board issue 41546), states what this roadmap uses (validity with s^(−1000) ≤ zmin ≤ M and ε·M^10 ≤ 1, good cells with 1/M ≤ w ≤ s^1000, payload, tables read target first, Missing, Vote, Square, Ready, the pins (a) and (f)), and the reviews of its design speak of its sections 1.1, 1.3 and 1.6 with those subjects. The ids as the design numbers them could not be opened.
- OAI26lib beyond Geo/Relative.lean: the other 45 files named on the Locators lines, and Production.lean, are not among the texts I had, so the declaration names listed there, and the sentence that every statement of 1.1–6.21 has a closed term at its locator, were not checked file by file. The status is the filed one and is carried.
- The numerical side conditions of the T2 routes (1.4, 1.5(a)–(b), 2.6), which the README says are the library's.
- What the consumers do with 6.20–6.21: InterpolationAtRetainedPlacesPartV and VerticalFluxReductionPartIII cite §§20–21 of this roadmap in their filed texts; for VerticalFluxReductionPartII and RestrictionToSynchronizedIntervalsPartVIII I saw this roadmap named in their filed lists of roadmaps, not the sentence of use.
- The check of the needs of sections (above).

## Questions for the author

- 6.19(d) builds a pack whenever red is pending and n_blue(s) = 0; the cube of ObstructionToMixing §2.9 asks for one only when also n_fog(s) = spec. Is the stronger form what the library's Pocket.lean proves, or was the fog condition dropped in the restatement? Either way (e) holds; I could not open that file.

Source independence: 10 passages compared with 2 sources (OAI26TSF at Theorem 12.9, §12.1.1, §8.1, Lemma 12.12, the opening of §12.4.2 and its three named paragraphs; OAI26lib at the two docstrings of Geo/Relative.lean), none copied; the longest shared run is 11 words, in the list of bounds of Theorem 12.9 restated in 6.22 (a list of data with its constants); largest share OAI26lib, 23 of 29 locator places; contents compared with OAI26TSF §12.4.2: independent (its order is design rule, layers, choice of a layer, lengths of copies, one matrix, completion maps; the README's is recipes, activation test, bands, consoles, tracks, cube, with the dependencies it states forcing Layer 1 before 2 and 3, 0 before 4, 1–4 before 5, 5 before 6); the file listing of OAI26lib could not be read beyond one file, so the arrangement against it was not tested.

Research link: The goal of 6.21 is a hypothesis of the formal assemblies of the OpenAI mathematics collection (OpenAI, 2026) for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; its manuscript counterpart is Theorem 12.9 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*. Rests on the README Summary and 6.22, and on OAI26TSF pp. 338–339.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of fit: both sources are unrefereed texts of the OpenAI mathematics collection (openai/math, title page and repository read). Field: mathematics (nonstandard methods serving number theory). No author matches the pull request's. Lowest rungs 1.1 and 3.8(b) stand on Mathlib alone.

## Source issues

- none

## For the human reviewers

- **Not tested.** OAI26lib carries 23 of the 29 locator places; only Geo/Relative.lean of it was readable here, so wording and arrangement were not compared with its other 45 files.
- **Supplier without a text.** SimultaneousArithmeticRealization, cited by 13 Needs items, is not in the merge order and has no accepted design on the board; its citations were checked against its filed text only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "707882f3feb45f9c5a377735612d4840b82804e5", "job": "RT-ObstructionToMixingPartIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
