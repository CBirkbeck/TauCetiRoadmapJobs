<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46471#issuecomment-8095897272 -->
Red team round 2 pass a (claude) of a8eecc2

Verdict: accepted

**Source independence:** 10 passages compared with 2 sources (OAI26TSF at Theorem 12.9, §12.1.1, Definition 12.10 with Lemma 12.12, the opening of §12.4.2 and its paragraphs "Lengths of repeated copies", "One matrix for all occurrences of a bit" and "Commutativity of the completion maps"; OAI26lib at the two docstrings and the two proofs of Geo/Relative.lean), none copied: the longest shared run is 9 words, a section title, and 8 words in prose, a term of Theorem 12.9 restated in 6.22; largest share OAI26lib, 23 Locators lines against 22 page citations of OAI26TSF; contents compared with OAI26TSF §12.4.2: independent. Of OAI26lib only Geo/Relative.lean was readable, so its file order was not compared.

**Research link:** The goal of 6.21 is a hypothesis of the formal assemblies of the OpenAI mathematics collection (OpenAI, 2026) for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; its manuscript counterpart is Theorem 12.9 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*. Rests on the README Summary and 6.22, and on OAI26TSF pp. 338–339.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of fit: both sources are unrefereed texts of the OpenAI collection (openai/math), whose library states the veto (Geo/Relative.lean read). Field: mathematics (nonstandard methods serving number theory). No author matches. Lowest rungs 1.1 and 3.8(b) stand on Mathlib.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and three format notes, none blocking. Both findings of round 1 are repaired at this head, the repairs introduced no error, and every small correction of round 1 that asked for a change is applied. In the full pass I recomputed all 24 sections and 57 Checks, reopened the cited sections of the nine suppliers where a text exists, and compared the filed text section by section: no stated result is false, unsupported or departs from what was filed. What remains is two Needs lines that omit the section defining a term their statements use (C01), one Check that credits another Check with a value it does not give (C02), and matters of form.

Source independence: 10 passages compared with 2 sources (OAI26TSF at Theorem 12.9, §12.1.1, Definition 12.10 with Lemma 12.12, the opening of §12.4.2 and its paragraphs "Lengths of repeated copies", "One matrix for all occurrences of a bit" and "Commutativity of the completion maps"; OAI26lib at the two docstrings and the two proofs of Geo/Relative.lean), none copied: the longest shared run is 9 words, a section title, and 8 words in prose, a term of Theorem 12.9 restated in 6.22; largest share OAI26lib, 23 Locators lines against 22 page citations of OAI26TSF; contents compared with OAI26TSF §12.4.2: independent. Of OAI26lib only Geo/Relative.lean was readable, so its file order was not compared.

Research link: The goal of 6.21 is a hypothesis of the formal assemblies of the OpenAI mathematics collection (OpenAI, 2026) for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; its manuscript counterpart is Theorem 12.9 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*. Rests on the README Summary and 6.22, and on OAI26TSF pp. 338–339.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of fit: both sources are unrefereed texts of the OpenAI collection (openai/math), whose library states the veto (Geo/Relative.lean read). Field: mathematics (nonstandard methods serving number theory). No author matches. Lowest rungs 1.1 and 3.8(b) stand on Mathlib.

## The findings of round 1, at this head

| round 1 remark | state | witness at this head |
| --- | --- | --- |
| pass a, F01 (P2): the sections of ObstructionToMixing cited without the section sign | repaired | No bare id of that roadmap is left (searched: 0 occurrences of the name followed by a digit). The Needs line of 1.2 (line 190) reads "ObstructionToMixing §5.24; ObstructionToMixing §5.26; ObstructionToMixing §5.27"; the Conventions bullet (line 32) ends "ObstructionToMixing, SamplingFromExpandingNets, SamplingFromExpandingNetsPartII and ActivationOfProjectedProductsPartII are cited with the section sign everywhere". The section check now reads that roadmap at its open head and reports 0 findings. |
| pass b, F01 (P2): α ≤ 1 and the rise's t, h taken from ObstructionToMixing §3.13, which no Needs line listed, and credited to §3.15 | repaired | Check of 2.7 (line 340): "1/8 ≤ β ≤ α (ObstructionToMixing §3.15) and α ≤ 1 (ObstructionToMixing §3.13(a))"; route of 5.14(a) (line 556): "as β ≤ α by §3.15 there and α ≤ 1 by §3.13(a) there"; route of 5.16(d) (line 614) likewise. `ObstructionToMixing §3.13` is on the Needs lines of 1.5, 2.6, 3.9, 3.10, 5.14 and 5.16 (lines 268, 306, 398, 428, 560, 616) and in the Dependencies of Layers 1, 2, 3 and 5. At the open head, §3.13 defines t, u, h, I, α and its (a) ends "1/4 ≤ α ≤ 1"; §3.15 proves "1/8 ≤ β ≤ α". |
| pass a, C01: "internal choice" credited to HyperfiniteLengthCategories §2.5 | repaired | Route of 0.24 (line 120): "For a finite set A and s ⊆ A, some sequence t_0 = s, t_1, t_2, … of subsets has each t_(i+1) an advance of t_i … transfer of this statement … gives an internal such sequence"; the contract line (line 913) no longer names choice. Recomputed on A = [2], s = {0}: t_1 = A, t_2 = {0}, each step with δ(t_(i+1)) − δ(t_i) = δ(s). |
| pass a, C02: the Checks "One column" read cols = 1 as a case that occurs | repaired | Lines 407 and 650 are headed "a formal case" and say that no step has cols = 1, as cols ≥ ⌊A^64/8⌋. |
| pass a, C03 | repaired | settled with pass b, F01 (same passages). |
| pass a, N01: two phrases of 6.22 ran with the manuscript | repaired | Line 795: "takes as allowed index sets those that are empty or internally finite of log size at most d^(0.00002 + o(1))". |
| pass b, C01: the first clause of 5.16(c) is 4.13(c) | repaired | Line 607: "which is 4.13(c) restated for use in (d) and in 5.17". |
| pass b, N01: bare ids of the board-only suppliers | unchanged, and rightly | The five roadmaps (ObstructionToMixingPartII, SimultaneousArithmeticRealization, HyperfiniteLengthCategories and its Parts II and III) still have no text in the content repository, on main or in an open pull request; the note asked for nothing until they do. |
| pass b, N02: "active" used before 6.21(a) | repaired | Line 472: "active in the sense of 6.21(a)". |

The repair changed 30 lines of the README and nothing else in the folder. I read each changed line against the line it replaced: the changes are the section signs, the item `ObstructionToMixing §3.13` added to six Needs lines and `ObstructionToMixing §3.15` to that of 2.7, each with its Dependencies sentence, the two attributions in the Conventions and the contract line for §§3.13–3.15, and the passages quoted above. The Dependencies paragraphs still equal the Needs lines, section by section (23 of 23).

## C01 — The statements of 1.5 and 3.10 use Seat, and 3.10 the scene of a board, but their Needs lines do not list the sections of ObstructionToMixingPartII that define them

An implementer who takes 1.5 or 3.10 with the sections its Needs line names has no definition of Seat(X), nor, for 3.10, of scene(s). 1.5(c) and (d) (lines 260–261) speak of Seat(input f) and Seat(output f), and 3.10(c) and (d) (lines 417–418) of Seat(scene f.s) and Seat(head f). In the design of ObstructionToMixingPartII, Seat(X), the stage slots whose node lies in the mask X, is defined in §3.14, and scene(s) in §4.16. The Needs line of 1.5 (line 268) lists 2.8, 2.10, 4.17 and 4.20 of that roadmap, and that of 3.10 (line 428) lists 4.17 and 4.20; neither reaches §3.14 or §4.16 through its own earlier sections either (1.1, 1.2 and 3.8 do not list them). Sections 1.3, 2.7 and 4.13 do list §3.14, so the roadmap as a whole is not missing the edge. Adding `ObstructionToMixingPartII 3.14` to the Needs lines of 1.5 and 3.10 and `ObstructionToMixingPartII 4.16` to that of 3.10, with the matching words in the Dependencies of Layers 1 and 3, would close it; the contract line for §3.14 (line 890) would then name 1.5 and 3.10 among its users.

## C02 — The Check "Everything and nothing" of 4.13 credits the first Check of 4.12 with the value dim V/2, which that Check does not give

The sentence (line 530) reads "(d) gives dim seats(all) = dim V/2, the dimension of the view of the stage slots by the first Check of 4.12". The first Check of 4.12 (line 500) gives only dim view(stage) + dim view(hub) = dim V = 1, for a console; that each of the two is half of dim V is the walk's doing, in the route of 4.13(d) (line 517: the two views have equal dimension). Nothing stated is false, since seats(all) is the view of the stage slots by definition and its dimension is dim V/2 by (d). "…the view of the stage slots, whose dimension is half of dim V by the walk (route of (d)); with the first Check of 4.12 the hub slots take the other half" would say where the half comes from.

## N01 — Five Checks cite a section that the Needs line of their section does not list or mark as used by the Check only

The Check of 2.6 on weights cites SimultaneousArithmeticRealization §1.1(c) (line 315); the Check of 2.7 cites ObstructionToMixing §3.13(a) (line 340); that of 5.17 cites ObstructionToMixing §3.15 (line 650); two Checks of 6.21 cite ObstructionToMixingPartII §3.15 and 4.13 (lines 790–791); the Check of 0.23 uses HyperfiniteLengthCategoriesPartIII §3.10, which only the contract line marks as used by that Check. Each could be listed, or marked "(Check only)".

## N02 — "cut" and "bite" in the side condition of 1.4 are named without their sections

Route (ii) of 1.4 (line 238) writes "10/M² ≤ cut·bite". cut = A^(−200) is ObstructionToMixing §3.14's and bite = u·total is ObstructionToMixingPartII §2.10's; a pointer after each would let a reader find them.

## N03 — The Summary and the docstring write "log L ≺ n" before n = 2^bit is introduced

In the veto of the Summary (line 7) and in the module docstring of the Lean file (line 46), n is the n of 6.20, not a stage's n; the Notation table says so only later. "n = 2^bit (6.20)" at the first use would do.

## Verified sound

Counts: 0 declarations of `Suggested.lean` (the file declares nothing; its 72 lines read whole); 24 sections of the README read whole (958 lines), with their 150 lettered clauses and route items and 57 Checks, all recomputed or re-derived, none false, none vacuous; 192 supplier citations of the Needs lines resolved (table below); 12 locators of OAI26TSF verified at their printed pages; 1 file of OAI26lib read; 5 Mathlib declarations opened at the pin.

### `Suggested.lean`

Table of declarations: none. The file is a module docstring, one import (`Mathlib.Analysis.Real.Hyperreal`, which exists at the pin and defines `Hyperreal` as a quotient of sequences of reals) and an empty namespace `TauCetiRoadmap.ObstructionToMixingPartIII`: no `variable`, no instance context, no `set_option`, no sorry'd data, no padding. Headlines of the README and their treatment:

| headline | README | statable at the pins? | checked |
| --- | --- | --- | --- |
| the veto and the goal | 6.21(b), (d), theorem | no | the pinned Tau Ceti has no internal types, scales, residue fields at a scale or length categories (searched by object; two unrelated files mention "length category"); the docstring states it as 6.21 does (dim V = 1, ker(id + id) = ⊥, G ≥ EjS_2, tolerance 1/L) |
| the block | 6.19(f) | no | needs consoles, tracks, cubes; named in the docstring |
| the lengths of seats | 4.13(c)–(d) | no | needs the stock of a stage and R_G; the docstring gives the form dim V·res(★stake(m)) of 4.13(d) |
| proportionality to internal size | 0.24 | no | needs internal cardinality, legality, R_G; named in the docstring |

No stand-in is stated. The elaborated-signature comparison has nothing to compare; I ran no Lean.

### The adversarial pass

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.23(a) | e = id; e = 0; e(a, b) = (a, 0) on ℚ² | ⊤, ⊥; ⊥, ⊤; range ℚ(1, 0), ker ℚ(0, 1) = range(id − e), 1 + 1 = 2 | holds | none |
| 0.23(b), Check | e(a, b) = (a, 0), f(a, b) = (a, a) | e∘f = e, f∘e = f; range(e∘f) = ℚ(1, 0) against range e ⊓ range f = 0 | commutation needed, as the Check says | none |
| 0.23(c), Check | e(a, b) = (a, 0), f(a, b) = (0, a + b) | e∘f = 0, f∘e(1, 0) = (0, 1); (e + f)²(1, 0) = (1, 2) ≠ (1, 1) | Check right | none |
| 0.24 | A = ∅; A = [2], μ = [0 ∈ s]; μ = res(density)·x; b = 0; \|A\|ₕ not moderate | 0 = 0; μ({1}) = 0 against 1/2; additive and invariant; μ = 0; μ({a}) = res(1/\|A\|ₕ)·μ(A) = 0 | holds; invariance needed | none |
| 0.24 route | both cases of the advance; the progression at res(n) ≥ 4b/\|c\| + 1 | δ(u) = δ(t) + δ(s); δ(u) = δ(s) − δ(v) with δ(v) = −δ(t); res(n)·\|c\| ≥ 4b + \|c\| > 4b ≥ \|F(n) − F(0)\| | contradiction as claimed | none |
| 1.1(a)–(c) | half = 1, 2, 3; a = −1; w = none | half 2: spin_1(1) = 0, twist_1(1) = −1; carry_(−1)(0) = −1, cocycle at (−1, 1, 1): 1 = (−1)(−1); half 3: turn(1, 2, 0) = −1 = turn(2, 2, 1), twist_1(0) = 1; none: 0 = 0 | holds; four Checks right | none |
| 1.2(a)–(c), Checks | r = none; r = 0; a cable | table 0; entries 0 and 1; a slot z′ with read ≠ row(y) exists as 2I ≥ 2, entry 1 against bare 0; 0 | holds | none |
| 1.3(a)–(d) | half = 1; half = 2, a = 1, jump 0, ph x = ph z = 1 | rotor_1 = −identity; pre entry 1·twist_1(0) = 1 = turn(1, 0, 1); post entry twist_a(ph m)·turn(w, ph x, ph m) = turn(w + a, ph x, ph z); target-phase twist would give −1 | holds | none |
| 1.4 | the diamond (f, g, f′, g′) of the supplier; the two jumps | f then g′, g then f′; read(f.a, mix) = read(f.a, tape z) and read(g.a, mix) = read(g.a, tape x) by the axioms of a medium; Square(F, G, F′, G′) has F after G in the supplier's Vote | orientation and endpoints consistent (side conditions are the library's) | none |
| 1.5(a)–(d), Checks | a = 1 + ε/s, c = M², w = 1/M; a = 1 + s; κ′ = κ + 1 | \|x − c\| = w/2 + (ε/s)(M² + w/2) ≤ w/2 + 2M^(−7); with s: ≥ s·M² ≥ M^1.999; \|(a − 1)c\| ≤ M^(−7.999) ≤ 1/M³; table(solo κ′) = pre(table(solo κ), rotor_1) | holds | none |
| 2.6(a)–(c), Checks | P false, P true; payload; sign of normY | 0 and ν^d members; (total/ν)^d/level^(d+8)·ν^d·freq = freq·total^d/level^(d+8); (hop − d + a + d − level_s − hop)/total = (a − level_s)/total | Checks right; clauses match the panel of the supplier | none |
| 2.7(a)–(b) | an edge of the star; κ = half; κ = 2·half·a at half = 2 | bare = twist_0 = 1 on Passes, and a nonzero bare entry between test seats is Passes; turn(2, 0, 0) = −1; turn(4, 0, 0) = 1; scan(σ, 0) = state 0 for every x; scan(σ, d) ≠ none exactly when keepX | holds | none |
| 3.8(a)–(b) | w = 0; w = 3, k = 7, m = 3; i = 5, j = 0, read = 6 | no band, 0 ≤ 0; ⌊7/3⌋ = 2, 9 ≤ 9; key = 1 against truncated 6; restoring the tape uses write(a, read(a, x), x) = x | holds | none |
| 3.9(a)–(e) | C = 2, R = 3, (j, c, i, r) = (1, 1, 2, 0); band ends | amp(y, 3, 6) = solo(λ(2, 1))(y, 1, 0); j·C + C ≤ good ≤ I, i·R + R ≤ rows·R ≤ 2I; stake ratio good/C = cols; (d) entrywise table(amp)(plugZ_i z, plugX_j x, y) | holds | none |
| 3.10(a)–(e) | empty switches; a slot outside the tail; i < pack | 0 = 0; read < I on f.s, so read < good; targets [i(I − good), (i + 1)(I − good)) ⊆ [0, I) and disjoint; (I − good)/I ≤ n^(−130) | holds | none |
| 4.11(a)–(c) | V = 0; u = 0 | dim 0 ≠ 1, yet all kernels ⊥; chip(0) = 2·chip(0) | holds | none |
| 4.12(a)–(e) | P = Q = all; overlapping P, Q; stage and hub | 1 against 2; view(P ∨ Q) = view(P) ⊔ view(Q ∧ ¬P) squeezed; view(Q) = ker proj(¬Q) | holds | none |
| 4.13(a)–(d) | m = all, ∅; dim V = 2; both directions of the walk | dim V/2; 0; 2·res(stake); stage slots of m to hub slots of m and back, so equal dimensions; μ(all) = dim V/2 and res(\|b\|/\|shares\|)·dim V/2 = dim V·res(density) | holds, (d) included | C02 on one Check |
| 5.14(a)–(c) | exponents; half = 1 | 128·500·64 = 4096000; 128·1500 = 192000; 128·500·4000 = 256000000; 128·500·400 = 25600000; 128·200 = 25600; wave(half) + wave(0) = chip(0) = 0; N_c = 2 impossible as g_c is infinite | holds | none |
| 5.15(a)–(d) | the tolerance clause; the four rig laws | s_p² ≤ 1/M_c puts the s_p²-set inside the 1/M_c-set; lock, plus, phase, momentum each matched with the supplier's clause | holds | none |
| 5.16(a)–(d) | gaps; the laser's clauses | 64000·62 = 3968000, 64000·99 = 6336000; coordinates ≤ 5 ≤ reso; dim X ≤ gap(63) ≤ 1 ≤ res(reso); 1/8 ≤ rate ≤ 1; loss ≤ gap(100) + 0; reader: #stamps ≤ precision, length breadth ≤ reso | holds | none |
| 5.17(a)–(c) | i ≠ j; the rank | backS_i∘liftS_j = 0; res(cols)·dim X = res(cols·stake(input)) = dim head | holds | none |
| 5.18(a)–(e) | arithmetic; J a point; the hypotheses of Sampling | gap(35) + gap(29) + gap(50) ≤ 3·gap(29) ≤ gap(25); b² = res(Abar)^66 ≥ res(Rows); error ≺_(d_c) 1 is below gap(25), so average ≤ 2·gap(25) ≤ gap(24); res(\|Steps\|ₕ)·gap(24) ≤ gap(21); I, D powers of 2 and ≼_(q_c) 1, 2 ≤ P ≼_(q_c) 1, ε = d_c^(−3200000), a = 4096000 | holds | none |
| 6.19(a)–(f) | constants; the pack clause by clause; the cube clause by clause | 0.1665·N^(−1540) ≥ N^(−2500); −2500 − 200 = −2700 against −9500, −15000; read_i∘toss(i, 0) = proj(tail), read_i∘toss(j, 0) = 0, store ⊓ ker clip ≤ head, naturality for k < ★full(blue); twelve clauses met | holds; (d) is stronger than the supplier's (pack), which also assumes n_fog = spec | none |
| 6.20(a)–(e) | exponents; the clock's four conditions; the stage's conditions | 2^(K′ − 20)·2^20 = Qbits_K, 128 = 2^7; idx ≤ bit, bit·idx³ ≤ Qbits_K², 11/1048576 < 57/100000, (bit·idx)² ≤ Qbits_K³; 640000000 ≤ 611·2^20 = 640679936, 610·2^20 = 639631360; exp(−2·N0^40) ≤ 1/(2·exp N0) | holds | none |
| 6.21(a)–(e), theorem | dim V = 2; the route against the library's proof | 2·res(stake) against res(prize): difference about res(prize) > 0.17·res(prize)·res(Nbar)^(−38); host(p), Fits by transfer, console from Active, track, fast, block | holds | none |
| 6.22 | every locator and clause | pp. 328, 338–341, 345–347 read; e_13, e_19, e_28, [99, 101], e_21, H0, H0/(log d)^10, C = 100, T = ⌈e_8⌉, 1 ≤ s ≤ d^110, J − 2I | comparison accurate | none |

### Supplier citations of the Needs lines

Each row is one item of a Needs line. ObstructionToMixing, SamplingFromExpandingNets, its Part II and ActivationOfProjectedProductsPartII were read at the heads of the open pull requests that add them; ObstructionToMixingPartII and the three HyperfiniteLengthCategories roadmaps in their accepted designs on the board; SimultaneousArithmeticRealization has no roadmap text, and its rows give what its filed text states.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.23 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, accepted board design | yes | heading opened this round; clauses as read in round 1 |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted board design | yes | (b) elements of ⊓ and ⊔ are the common elements and the sums; modular lattice |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted board design | yes | (a) maps form an abelian group; (b) images, kernels, ranges by elements |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted board design | yes | (a) injective exactly when ker = ⊥; dim f(U) = dim U for injective f |
| 0.24 | HyperfiniteLengthCategories 2.5 | yes, accepted board design | yes | transfer for equality, connectives and quantifiers, (a)–(c) read |
| 0.24 | HyperfiniteLengthCategories 3.6 | yes, accepted board design | yes | internal maps, predicates, finiteness, the index; opening and (a) read |
| 0.24 | HyperfiniteLengthCategories 3.7 | yes, accepted board design | yes | heading opened this round; clauses as read in round 1 |
| 0.24 | HyperfiniteLengthCategories 4.9 | yes, accepted board design | yes | heading opened this round; clauses as read in round 1 |
| 0.24 | HyperfiniteLengthCategories 4.10 | yes, accepted board design | yes | (c) a legal map on a testable type is internal |
| 0.24 | HyperfiniteLengthCategories 4.11 | yes, accepted board design | yes | heading opened this round; clauses as read in round 1 |
| 0.24 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted board design | yes | (d) moderate and tiny elements, closed under the operations used |
| 0.24 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted board design | yes | (b) res: 0 off the moderate elements; additive, multiplicative and monotone on them; res(val z) = z |
| 0.24 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted board design | yes | (b) lifts; (c) legal operations of R_G; (d) small types |
| 0.24 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted board design | yes | (a) [n] small for moderate n; (b) Σ_s c = res(card s)·c, f(i) ≤ Σ f for f ≥ 0; (d) averages and their exchange |
| 0.24 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted board design | yes | (e) Σ over [n] of f(i + 1) − f(i) equals f(n) − f(0) for legal f and small [n] |
| 0.24 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted board design | yes | (b) Qbits, Q; (c) horizon with c = 57/100000 read; (e), (f) as read in round 1 |
| 1.2 | ObstructionToMixing §5.24 | yes, open pull request head | yes | blocks, steps, id, slides; #steps ≤ A³; pushing j ≠ i keeps block(·, i) |
| 1.2 | ObstructionToMixing §5.26 | yes, open pull request head | yes | media axioms, among them write(a, read(a, x), x) = x and commutation of compatible blocks; On; cylinders; (c) source I, target 2I |
| 1.2 | ObstructionToMixing §5.27 | yes, open pull request head | yes | mix, Link, diamonds with f.t = g′.s and g.t = f′.s; (a); (b); (c) equal passes exactly when the wipes agree |
| 1.2 | ObstructionToMixingPartII 2.8 | yes, accepted board design | yes | layers, nodes, shares, forks, batches, hub and stage slots; ν, level, total, width = total/ν |
| 1.2 | ObstructionToMixingPartII 2.9 | yes, accepted board design | yes | cells; (a) paint(t) = paint(s) + stripe(i); (b) Apart boxes and cover |
| 1.2 | ObstructionToMixingPartII 2.10 | yes, accepted board design | yes | hop, bite, grain, η, o, flashes, cables, stock(p); (a) level(t) = level(s) + hop, |η| ≤ 1 |
| 1.2 | SimultaneousArithmeticRealization 1.2 | no roadmap text; filed text only | not checkable against a roadmap text; yes in its filed text | filed §2 (board issue 41546): tables read (target, source, label); scalars; mul, post, pre; Missing; Vote; Square; Ready with entries ≥ 0 |
| 1.3 | ObstructionToMixingPartII 2.8 | yes, accepted board design | yes | layers, nodes, shares, forks, batches, hub and stage slots; ν, level, total, width = total/ν |
| 1.3 | ObstructionToMixingPartII 2.9 | yes, accepted board design | yes | cells; (a) paint(t) = paint(s) + stripe(i); (b) Apart boxes and cover |
| 1.3 | ObstructionToMixingPartII 2.10 | yes, accepted board design | yes | hop, bite, grain, η, o, flashes, cables, stock(p); (a) level(t) = level(s) + hop, |η| ≤ 1 |
| 1.3 | ObstructionToMixingPartII 3.13 | yes, accepted board design | yes | masks and share counts sh(X) |
| 1.3 | ObstructionToMixingPartII 3.14 | yes, accepted board design | yes | Seat(X); parades; Ready(1/L, table_out); table_out = table_star on Seat(X) |
| 1.3 | ObstructionToMixingPartII 4.20 | yes, accepted board design | yes | clip, head, input, output, ret_x, ret_z, lost; (a); (b) stake(input) ≤ A/rows; (c) + 1/A^30 |
| 1.3 | SimultaneousArithmeticRealization 1.2 | no roadmap text; filed text only | not checkable against a roadmap text; yes in its filed text | filed §2 (board issue 41546): tables read (target, source, label); scalars; mul, post, pre; Missing; Vote; Square; Ready with entries ≥ 0 |
| 1.4 | ObstructionToMixing §5.26 | yes, open pull request head | yes | media axioms, among them write(a, read(a, x), x) = x and commutation of compatible blocks; On; cylinders; (c) source I, target 2I |
| 1.4 | ObstructionToMixing §5.27 | yes, open pull request head | yes | mix, Link, diamonds with f.t = g′.s and g.t = f′.s; (a); (b); (c) equal passes exactly when the wipes agree |
| 1.4 | ObstructionToMixingPartII 2.8 | yes, accepted board design | yes | layers, nodes, shares, forks, batches, hub and stage slots; ν, level, total, width = total/ν |
| 1.4 | ObstructionToMixingPartII 2.9 | yes, accepted board design | yes | cells; (a) paint(t) = paint(s) + stripe(i); (b) Apart boxes and cover |
| 1.4 | ObstructionToMixingPartII 2.10 | yes, accepted board design | yes | hop, bite, grain, η, o, flashes, cables, stock(p); (a) level(t) = level(s) + hop, |η| ≤ 1 |
| 1.4 | SimultaneousArithmeticRealization 1.1 | no roadmap text; filed text only | not checkable against a roadmap text; yes in its filed text | filed §1 (board issue 41546): validity with s^(−1000) ≤ zmin ≤ M and ε·M^10 ≤ 1; good cells with 1/M ≤ w ≤ s^1000; payload; cones; stocks; Fits |
| 1.4 | SimultaneousArithmeticRealization 1.2 | no roadmap text; filed text only | not checkable against a roadmap text; yes in its filed text | filed §2 (board issue 41546): tables read (target, source, label); scalars; mul, post, pre; Missing; Vote; Square; Ready with entries ≥ 0 |
| 1.4 | SimultaneousArithmeticRealization 1.6 | no roadmap text; filed text only | not checkable against a roadmap text; yes in its filed text | filed §6 (board issue 41546): (a) Locked from a bridge with two rides; (f) Pinned |
| 1.5 | ObstructionToMixing §3.13 | yes, open pull request head | yes | t, u, h, I = width(bit), α; (a) 1/4 ≤ α ≤ 1 |
| 1.5 | ObstructionToMixing §4.21 | yes, open pull request head | yes | precision = A^4000, #stamps ≤ precision, boosted with bound 5, Good, scan |
| 1.5 | ObstructionToMixing §5.27 | yes, open pull request head | yes | mix, Link, diamonds with f.t = g′.s and g.t = f′.s; (a); (b); (c) equal passes exactly when the wipes agree |
| 1.5 | ObstructionToMixingPartII 2.8 | yes, accepted board design | yes | layers, nodes, shares, forks, batches, hub and stage slots; ν, level, total, width = total/ν |
| 1.5 | ObstructionToMixingPartII 2.10 | yes, accepted board design | yes | hop, bite, grain, η, o, flashes, cables, stock(p); (a) level(t) = level(s) + hop, |η| ≤ 1 |
| 1.5 | ObstructionToMixingPartII 4.17 | yes, accepted board design | yes | switches, op, rev, diag, restrict; mul(op rev π, op π) = diag(src) |
| 1.5 | ObstructionToMixingPartII 4.20 | yes, accepted board design | yes | clip, head, input, output, ret_x, ret_z, lost; (a); (b) stake(input) ≤ A/rows; (c) + 1/A^30 |
| 1.5 | SimultaneousArithmeticRealization 1.1 | no roadmap text; filed text only | not checkable against a roadmap text; yes in its filed text | filed §1 (board issue 41546): validity with s^(−1000) ≤ zmin ≤ M and ε·M^10 ≤ 1; good cells with 1/M ≤ w ≤ s^1000; payload; cones; stocks; Fits |
| 1.5 | SimultaneousArithmeticRealization 1.2 | no roadmap text; filed text only | not checkable against a roadmap text; yes in its filed text | filed §2 (board issue 41546): tables read (target, source, label); scalars; mul, post, pre; Missing; Vote; Square; Ready with entries ≥ 0 |
| 1.5 | SimultaneousArithmeticRealization 1.6 | no roadmap text; filed text only | not checkable against a roadmap text; yes in its filed text | filed §6 (board issue 41546): (a) Locked from a bridge with two rides; (f) Pinned |
| 2.6 | ObstructionToMixing §3.13 | yes, open pull request head | yes | t, u, h, I = width(bit), α; (a) 1/4 ≤ α ≤ 1 |
| 2.6 | ObstructionToMixing §3.15 | yes, open pull request head | yes | rows = A^64, pack = n^130, cols = ⌊β·rows⌋, R, C, good; 1/8 ≤ β ≤ α; C(1 + t)^8 ≤ R; rows·R ≤ 2I; good ≤ I; pack(I − good) ≤ I |
| 2.6 | ObstructionToMixing §3.17 | yes, open pull request head | yes | assign, tails; (c) injectivity and at most s^80000·I tails |
| 2.6 | ObstructionToMixing §3.18 | yes, open pull request head | yes | Designs, cx, cy, cz, Inside, keepX, keepZ |
| 2.6 | ObstructionToMixing §4.19 | yes, open pull request head | yes | (a) retention frequencies, Close(s^300) |
| 2.6 | ObstructionToMixing §4.22 | yes, open pull request head | yes | (a) xScore(y + z) = yScore + zScore; (c) selection |
| 2.6 | ObstructionToMixing §5.26 | yes, open pull request head | yes | media axioms, among them write(a, read(a, x), x) = x and commutation of compatible blocks; On; cylinders; (c) source I, target 2I |
| 2.6 | ObstructionToMixing §5.27 | yes, open pull request head | yes | mix, Link, diamonds with f.t = g′.s and g.t = f′.s; (a); (b); (c) equal passes exactly when the wipes agree |
| 2.6 | ObstructionToMixingPartII 1.3 | yes, accepted board design | yes | pieces, good, split, panels and validity; payload = Π w_i/z^(d+8) |
| 2.6 | ObstructionToMixingPartII 1.4 | yes, accepted board design | yes | weight(X) = #X·c for constant payload c |
| 2.6 | ObstructionToMixingPartII 2.8 | yes, accepted board design | yes | layers, nodes, shares, forks, batches, hub and stage slots; ν, level, total, width = total/ν |
| 2.6 | ObstructionToMixingPartII 2.9 | yes, accepted board design | yes | cells; (a) paint(t) = paint(s) + stripe(i); (b) Apart boxes and cover |
| 2.6 | ObstructionToMixingPartII 2.10 | yes, accepted board design | yes | hop, bite, grain, η, o, flashes, cables, stock(p); (a) level(t) = level(s) + hop, |η| ≤ 1 |
| 2.6 | ObstructionToMixingPartII 4.20 | yes, accepted board design | yes | clip, head, input, output, ret_x, ret_z, lost; (a); (b) stake(input) ≤ A/rows; (c) + 1/A^30 |
| 2.6 | ActivationOfProjectedProductsPartII §4.14 | yes, open pull request head | yes | (a) activation problems; (c) matrix certificates; (e) knots |
| 2.7 | ObstructionToMixing §3.15 | yes, open pull request head | yes | rows = A^64, pack = n^130, cols = ⌊β·rows⌋, R, C, good; 1/8 ≤ β ≤ α; C(1 + t)^8 ≤ R; rows·R ≤ 2I; good ≤ I; pack(I − good) ≤ I |
| 2.7 | ObstructionToMixing §3.18 | yes, open pull request head | yes | Designs, cx, cy, cz, Inside, keepX, keepZ |
| 2.7 | ObstructionToMixing §4.20 | yes, open pull request head | yes | suites, Regular, Covered (β ≤ frequency of keepX) |
| 2.7 | ObstructionToMixing §4.21 | yes, open pull request head | yes | precision = A^4000, #stamps ≤ precision, boosted with bound 5, Good, scan |
| 2.7 | ObstructionToMixingPartII 1.3 | yes, accepted board design | yes | pieces, good, split, panels and validity; payload = Π w_i/z^(d+8) |
| 2.7 | ObstructionToMixingPartII 3.14 | yes, accepted board design | yes | Seat(X); parades; Ready(1/L, table_out); table_out = table_star on Seat(X) |
| 2.7 | ObstructionToMixingPartII 4.17 | yes, accepted board design | yes | switches, op, rev, diag, restrict; mul(op rev π, op π) = diag(src) |
| 2.7 | ObstructionToMixingPartII 4.20 | yes, accepted board design | yes | clip, head, input, output, ret_x, ret_z, lost; (a); (b) stake(input) ≤ A/rows; (c) + 1/A^30 |
| 2.7 | ObstructionToMixingPartII 4.21 | yes, accepted board design | yes | (c) Close(s^10) of the retained share counts; (d) suite(f) with stake(lost) ≤ 1/A^100 |
| 2.7 | SimultaneousArithmeticRealization 1.2 | no roadmap text; filed text only | not checkable against a roadmap text; yes in its filed text | filed §2 (board issue 41546): tables read (target, source, label); scalars; mul, post, pre; Missing; Vote; Square; Ready with entries ≥ 0 |
| 3.8 | ObstructionToMixing §5.26 | yes, open pull request head | yes | media axioms, among them write(a, read(a, x), x) = x and commutation of compatible blocks; On; cylinders; (c) source I, target 2I |
| 3.8 | ObstructionToMixingPartII 2.8 | yes, accepted board design | yes | layers, nodes, shares, forks, batches, hub and stage slots; ν, level, total, width = total/ν |
| 3.8 | ObstructionToMixingPartII 2.9 | yes, accepted board design | yes | cells; (a) paint(t) = paint(s) + stripe(i); (b) Apart boxes and cover |
| 3.8 | ObstructionToMixingPartII 4.17 | yes, accepted board design | yes | switches, op, rev, diag, restrict; mul(op rev π, op π) = diag(src) |
| 3.9 | ObstructionToMixing §3.13 | yes, open pull request head | yes | t, u, h, I = width(bit), α; (a) 1/4 ≤ α ≤ 1 |
| 3.9 | ObstructionToMixing §3.15 | yes, open pull request head | yes | rows = A^64, pack = n^130, cols = ⌊β·rows⌋, R, C, good; 1/8 ≤ β ≤ α; C(1 + t)^8 ≤ R; rows·R ≤ 2I; good ≤ I; pack(I − good) ≤ I |
| 3.9 | ObstructionToMixing §5.26 | yes, open pull request head | yes | media axioms, among them write(a, read(a, x), x) = x and commutation of compatible blocks; On; cylinders; (c) source I, target 2I |
| 3.9 | ObstructionToMixingPartII 4.16 | yes, accepted board design | yes | stake = sh/(2·#shares), stake(all) = 1/2, scene, coin, streak = coin·signal, 1/A³ ≤ coin ≤ 1 |
| 3.9 | ObstructionToMixingPartII 4.17 | yes, accepted board design | yes | switches, op, rev, diag, restrict; mul(op rev π, op π) = diag(src) |
| 3.9 | ObstructionToMixingPartII 4.20 | yes, accepted board design | yes | clip, head, input, output, ret_x, ret_z, lost; (a); (b) stake(input) ≤ A/rows; (c) + 1/A^30 |
| 3.10 | ObstructionToMixing §2.8 | yes, open pull request head | yes | boards, pending, push; (a) pushes commute and keep the pending state and glyph of other hues |
| 3.10 | ObstructionToMixing §3.13 | yes, open pull request head | yes | t, u, h, I = width(bit), α; (a) 1/4 ≤ α ≤ 1 |
| 3.10 | ObstructionToMixing §3.15 | yes, open pull request head | yes | rows = A^64, pack = n^130, cols = ⌊β·rows⌋, R, C, good; 1/8 ≤ β ≤ α; C(1 + t)^8 ≤ R; rows·R ≤ 2I; good ≤ I; pack(I − good) ≤ I |
| 3.10 | ObstructionToMixing §5.24 | yes, open pull request head | yes | blocks, steps, id, slides; #steps ≤ A³; pushing j ≠ i keeps block(·, i) |
| 3.10 | ObstructionToMixing §5.26 | yes, open pull request head | yes | media axioms, among them write(a, read(a, x), x) = x and commutation of compatible blocks; On; cylinders; (c) source I, target 2I |
| 3.10 | ObstructionToMixingPartII 4.17 | yes, accepted board design | yes | switches, op, rev, diag, restrict; mul(op rev π, op π) = diag(src) |
| 3.10 | ObstructionToMixingPartII 4.20 | yes, accepted board design | yes | clip, head, input, output, ret_x, ret_z, lost; (a); (b) stake(input) ≤ A/rows; (c) + 1/A^30 |
| 4.11 | ObstructionToMixingPartII 1.1 | yes, accepted board design | yes | actions: legal scalar and gate with the seven laws 4.11 reads |
| 4.11 | ObstructionToMixingPartII 2.10 | yes, accepted board design | yes | hop, bite, grain, η, o, flashes, cables, stock(p); (a) level(t) = level(s) + hop, |η| ≤ 1 |
| 4.11 | SimultaneousArithmeticRealization 1.2 | no roadmap text; filed text only | not checkable against a roadmap text; yes in its filed text | filed §2 (board issue 41546): tables read (target, source, label); scalars; mul, post, pre; Missing; Vote; Square; Ready with entries ≥ 0 |
| 4.11 | HyperfiniteLengthCategories 2.5 | yes, accepted board design | yes | transfer for equality, connectives and quantifiers, (a)–(c) read |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted board design | yes | (a) maps form an abelian group; (b) images, kernels, ranges by elements |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted board design | yes | (a) injective exactly when ker = ⊥; dim f(U) = dim U for injective f |
| 4.12 | ObstructionToMixingPartII 4.17 | yes, accepted board design | yes | switches, op, rev, diag, restrict; mul(op rev π, op π) = diag(src) |
| 4.12 | SimultaneousArithmeticRealization 1.2 | no roadmap text; filed text only | not checkable against a roadmap text; yes in its filed text | filed §2 (board issue 41546): tables read (target, source, label); scalars; mul, post, pre; Missing; Vote; Square; Ready with entries ≥ 0 |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted board design | yes | (b) elements of ⊓ and ⊔ are the common elements and the sums; modular lattice |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted board design | yes | (a) maps form an abelian group; (b) images, kernels, ranges by elements |
| 4.13 | ObstructionToMixingPartII 3.13 | yes, accepted board design | yes | masks and share counts sh(X) |
| 4.13 | ObstructionToMixingPartII 3.14 | yes, accepted board design | yes | Seat(X); parades; Ready(1/L, table_out); table_out = table_star on Seat(X) |
| 4.13 | ObstructionToMixingPartII 3.15 | yes, accepted board design | yes | walk ready; a nonzero entry joins a hub slot and a stage slot of one node, in both directions |
| 4.13 | ObstructionToMixingPartII 4.16 | yes, accepted board design | yes | stake = sh/(2·#shares), stake(all) = 1/2, scene, coin, streak = coin·signal, 1/A³ ≤ coin ≤ 1 |
| 4.13 | ObstructionToMixingPartII 4.17 | yes, accepted board design | yes | switches, op, rev, diag, restrict; mul(op rev π, op π) = diag(src) |
| 4.13 | ObstructionToMixingPartII 4.18 | yes, accepted board design | yes | baskets, roof, load, density, Adds, Advance; roof(load X) = hub slots of X; a switch between roofs of baskets of equal size |
| 4.13 | HyperfiniteLengthCategories 2.5 | yes, accepted board design | yes | transfer for equality, connectives and quantifiers, (a)–(c) read |
| 4.13 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted board design | yes | (b) res: 0 off the moderate elements; additive, multiplicative and monotone on them; res(val z) = z |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted board design | yes | (b) elements of ⊓ and ⊔ are the common elements and the sums; modular lattice |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted board design | yes | (a) maps form an abelian group; (b) images, kernels, ranges by elements |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted board design | yes | (a) injective exactly when ker = ⊥; dim f(U) = dim U for injective f |
| 5.14 | ObstructionToMixing §1.1 | yes, open pull request head | yes | n a power of two ≥ 2^40, (n^500)^10000 ≤ L ≤ e^n, 1 ≤ half ≤ L; envelope d = q^200, s = exp(−q^40), zmin = e^L, M = exp(L^20), ε = exp(−L^30) |
| 5.14 | ObstructionToMixing §3.13 | yes, open pull request head | yes | t, u, h, I = width(bit), α; (a) 1/4 ≤ α ≤ 1 |
| 5.14 | ObstructionToMixing §3.14 | yes, open pull request head | yes | tests = A^400; also cut = A^(−200), side, row, span |
| 5.14 | ObstructionToMixing §3.15 | yes, open pull request head | yes | rows = A^64, pack = n^130, cols = ⌊β·rows⌋, R, C, good; 1/8 ≤ β ≤ α; C(1 + t)^8 ≤ R; rows·R ≤ 2I; good ≤ I; pack(I − good) ≤ I |
| 5.14 | ObstructionToMixing §4.21 | yes, open pull request head | yes | precision = A^4000, #stamps ≤ precision, boosted with bound 5, Good, scan |
| 5.14 | ObstructionToMixing §5.24 | yes, open pull request head | yes | blocks, steps, id, slides; #steps ≤ A³; pushing j ≠ i keeps block(·, i) |
| 5.14 | HyperfiniteLengthCategories 2.5 | yes, accepted board design | yes | transfer for equality, connectives and quantifiers, (a)–(c) read |
| 5.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted board design | yes | (d) moderate and tiny elements, closed under the operations used |
| 5.14 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted board design | yes | (b) lifts; (c) legal operations of R_G; (d) small types |
| 5.14 | SamplingFromExpandingNets §1.1 | yes, open pull request head | yes | clock: 1 ≺ g, g ≤ L, 2^(L·g³) moderate, 2^((2^L)^10) ≤ horizonN; fast: 2^((L·g)²) moderate; (a) |
| 5.15 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted board design | yes | (a) maps form an abelian group; (b) images, kernels, ranges by elements |
| 5.15 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted board design | yes | (a) a subobject as an object, injective inclusion with range U, corestrictions |
| 5.15 | SamplingFromExpandingNets §1.3 | yes, open pull request head | yes | (a) beats; (b) screens; (c) readers with at most P states and P steps |
| 5.15 | SamplingFromExpandingNets §1.4 | yes, open pull request head | yes | (a) rigs with lock, plus, phase, momentum at 1/M; (b) lasers: bound P, dim X ≤ res P, 0 ≤ p ≤ 1, coverage, reads, loss |
| 5.16 | ObstructionToMixing §3.13 | yes, open pull request head | yes | t, u, h, I = width(bit), α; (a) 1/4 ≤ α ≤ 1 |
| 5.16 | ObstructionToMixing §3.15 | yes, open pull request head | yes | rows = A^64, pack = n^130, cols = ⌊β·rows⌋, R, C, good; 1/8 ≤ β ≤ α; C(1 + t)^8 ≤ R; rows·R ≤ 2I; good ≤ I; pack(I − good) ≤ I |
| 5.16 | ObstructionToMixing §4.21 | yes, open pull request head | yes | precision = A^4000, #stamps ≤ precision, boosted with bound 5, Good, scan |
| 5.16 | ObstructionToMixingPartII 3.13 | yes, accepted board design | yes | masks and share counts sh(X) |
| 5.16 | ObstructionToMixingPartII 4.20 | yes, accepted board design | yes | clip, head, input, output, ret_x, ret_z, lost; (a); (b) stake(input) ≤ A/rows; (c) + 1/A^30 |
| 5.16 | ObstructionToMixingPartII 4.21 | yes, accepted board design | yes | (c) Close(s^10) of the retained share counts; (d) suite(f) with stake(lost) ≤ 1/A^100 |
| 5.16 | HyperfiniteLengthCategories 2.5 | yes, accepted board design | yes | transfer for equality, connectives and quantifiers, (a)–(c) read |
| 5.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted board design | yes | (b) res: 0 off the moderate elements; additive, multiplicative and monotone on them; res(val z) = z |
| 5.16 | SamplingFromExpandingNets §1.3 | yes, open pull request head | yes | (a) beats; (b) screens; (c) readers with at most P states and P steps |
| 5.16 | SamplingFromExpandingNets §1.4 | yes, open pull request head | yes | (a) rigs with lock, plus, phase, momentum at 1/M; (b) lasers: bound P, dim X ≤ res P, 0 ≤ p ≤ 1, coverage, reads, loss |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted board design | yes | (b) elements of ⊓ and ⊔ are the common elements and the sums; modular lattice |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted board design | yes | (a) a subobject as an object, injective inclusion with range U, corestrictions |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted board design | yes | heading opened this round; clauses as read in round 1 |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted board design | yes | heading opened this round; clauses as read in round 1 |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, accepted board design | yes | (d) dim Π A_i = Σ dim A_i for small I |
| 5.17 | SamplingFromExpandingNets §1.5 | yes, open pull request head | yes | plays, choirs, run_k, menus; solving with res(m)·h + b·dim X + ε |
| 5.18 | HyperfiniteLengthCategories 3.8 | yes, accepted board design | yes | heading opened this round; clauses as read in round 1 |
| 5.18 | HyperfiniteLengthCategories 4.10 | yes, accepted board design | yes | (c) a legal map on a testable type is internal |
| 5.18 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted board design | yes | x ≼_g y, x ≺_g y (the failure of y ≼_g x), x ≤ₐ_g y (max(x − y, 0) ≺_g 1) |
| 5.18 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted board design | yes | (b) lifts; (c) legal operations of R_G; (d) small types |
| 5.18 | HyperfiniteLengthCategoriesPartII 3.8 | yes, accepted board design | yes | (e) extrema on nonempty testable types; (f) legal selections |
| 5.18 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted board design | yes | (a) [n] small for moderate n; (b) Σ_s c = res(card s)·c, f(i) ≤ Σ f for f ≥ 0; (d) averages and their exchange |
| 5.18 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted board design | yes | (a) maps form an abelian group; (b) images, kernels, ranges by elements |
| 5.18 | HyperfiniteLengthCategoriesPartIII 5.18 | yes, accepted board design | yes | (c) telescoping of legal families of maps over internal predicates |
| 5.18 | SamplingFromExpandingNets §1.5 | yes, open pull request head | yes | plays, choirs, run_k, menus; solving with res(m)·h + b·dim X + ε |
| 5.18 | SamplingFromExpandingNets §1.6 | yes, open pull request head | yes | (c) Port: 2^50 ≤ h ≤ q, 2^40·s ≤ h, a net expanding at res q with constant 100 |
| 5.18 | SamplingFromExpandingNets §1.7 | yes, open pull request head | yes | (a) Sampling with the hypotheses 5.18(e) supplies; (b) echo; (c) Synchrony |
| 5.18 | SamplingFromExpandingNets §4.21 | yes, open pull request head | yes | Synchrony(c, C) for every clock and length category |
| 6.19 | ObstructionToMixing §1.6 | yes, open pull request head | yes | signal = (log 2)³/(2·N^40); count |
| 6.19 | ObstructionToMixing §2.8 | yes, open pull request head | yes | boards, pending, push; (a) pushes commute and keep the pending state and glyph of other hues |
| 6.19 | ObstructionToMixing §2.9 | yes, open pull request head | yes | skeleton, pack and the twelve clauses of a cube; its (pack) also assumes n_fog = spec |
| 6.19 | ObstructionToMixing §2.12 | yes, open pull request head | yes | (c) no cube, for every scale, signature, category, object and internal stage |
| 6.19 | ObstructionToMixing §5.24 | yes, open pull request head | yes | blocks, steps, id, slides; #steps ≤ A³; pushing j ≠ i keeps block(·, i) |
| 6.19 | ObstructionToMixing §5.27 | yes, open pull request head | yes | mix, Link, diamonds with f.t = g′.s and g.t = f′.s; (a); (b); (c) equal passes exactly when the wipes agree |
| 6.19 | ObstructionToMixingPartII 4.16 | yes, accepted board design | yes | stake = sh/(2·#shares), stake(all) = 1/2, scene, coin, streak = coin·signal, 1/A³ ≤ coin ≤ 1 |
| 6.19 | ObstructionToMixingPartII 4.19 | yes, accepted board design | yes | the three stake estimates (rough, fog-free, full fog) |
| 6.19 | ObstructionToMixingPartII 4.20 | yes, accepted board design | yes | clip, head, input, output, ret_x, ret_z, lost; (a); (b) stake(input) ≤ A/rows; (c) + 1/A^30 |
| 6.19 | HyperfiniteLengthCategories 2.5 | yes, accepted board design | yes | transfer for equality, connectives and quantifiers, (a)–(c) read |
| 6.19 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted board design | yes | (d) moderate and tiny elements, closed under the operations used |
| 6.19 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted board design | yes | (b) res: 0 off the moderate elements; additive, multiplicative and monotone on them; res(val z) = z |
| 6.19 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted board design | yes | (a) maps form an abelian group; (b) images, kernels, ranges by elements |
| 6.19 | SamplingFromExpandingNets §1.6 | yes, open pull request head | yes | (c) Port: 2^50 ≤ h ≤ q, 2^40·s ≤ h, a net expanding at res q with constant 100 |
| 6.19 | SamplingFromExpandingNets §1.7 | yes, open pull request head | yes | (a) Sampling with the hypotheses 5.18(e) supplies; (b) echo; (c) Synchrony |
| 6.20 | ObstructionToMixing §1.1 | yes, open pull request head | yes | n a power of two ≥ 2^40, (n^500)^10000 ≤ L ≤ e^n, 1 ≤ half ≤ L; envelope d = q^200, s = exp(−q^40), zmin = e^L, M = exp(L^20), ε = exp(−L^30) |
| 6.20 | HyperfiniteLengthCategories 2.5 | yes, accepted board design | yes | transfer for equality, connectives and quantifiers, (a)–(c) read |
| 6.20 | HyperfiniteLengthCategories 3.6 | yes, accepted board design | yes | internal maps, predicates, finiteness, the index; opening and (a) read |
| 6.20 | HyperfiniteLengthCategories 3.7 | yes, accepted board design | yes | heading opened this round; clauses as read in round 1 |
| 6.20 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted board design | yes | x ≼_g y, x ≺_g y (the failure of y ≼_g x), x ≤ₐ_g y (max(x − y, 0) ≺_g 1) |
| 6.20 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted board design | yes | (d) moderate and tiny elements, closed under the operations used |
| 6.20 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted board design | yes | (b) Qbits, Q; (c) horizon with c = 57/100000 read; (e), (f) as read in round 1 |
| 6.20 | SamplingFromExpandingNets §1.1 | yes, open pull request head | yes | clock: 1 ≺ g, g ≤ L, 2^(L·g³) moderate, 2^((2^L)^10) ≤ horizonN; fast: 2^((L·g)²) moderate; (a) |
| 6.21 | ObstructionToMixingPartII 1.1 | yes, accepted board design | yes | actions: legal scalar and gate with the seven laws 4.11 reads |
| 6.21 | ObstructionToMixingPartII 2.10 | yes, accepted board design | yes | hop, bite, grain, η, o, flashes, cables, stock(p); (a) level(t) = level(s) + hop, |η| ≤ 1 |
| 6.21 | SimultaneousArithmeticRealization 1.1 | no roadmap text; filed text only | not checkable against a roadmap text; yes in its filed text | filed §1 (board issue 41546): validity with s^(−1000) ≤ zmin ≤ M and ε·M^10 ≤ 1; good cells with 1/M ≤ w ≤ s^1000; payload; cones; stocks; Fits |
| 6.21 | SimultaneousArithmeticRealization 1.2 | no roadmap text; filed text only | not checkable against a roadmap text; yes in its filed text | filed §2 (board issue 41546): tables read (target, source, label); scalars; mul, post, pre; Missing; Vote; Square; Ready with entries ≥ 0 |
| 6.21 | ActivationOfProjectedProductsPartII §4.14 | yes, open pull request head | yes | (a) activation problems; (c) matrix certificates; (e) knots |
| 6.21 | HyperfiniteLengthCategories 2.4 | yes, accepted board design | yes | heading opened this round; clauses as read in round 1 |
| 6.21 | HyperfiniteLengthCategories 2.5 | yes, accepted board design | yes | transfer for equality, connectives and quantifiers, (a)–(c) read |
| 6.21 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted board design | yes | (d) moderate and tiny elements, closed under the operations used |
| 6.21 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted board design | yes | (b) Qbits, Q; (c) horizon with c = 57/100000 read; (e), (f) as read in round 1 |
| 6.21 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, accepted board design | yes | heading opened this round; clauses as read in round 1 |
| 6.21 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, accepted board design | yes | heading opened this round; clauses as read in round 1 |
| 6.21 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted board design | yes | (b) elements of ⊓ and ⊔ are the common elements and the sums; modular lattice |
| 6.21 | SamplingFromExpandingNets §1.1 | yes, open pull request head | yes | clock: 1 ≺ g, g ≤ L, 2^(L·g³) moderate, 2^((2^L)^10) ≤ horizonN; fast: 2^((L·g)²) moderate; (a) |
| 6.21 | SamplingFromExpandingNets §1.6 | yes, open pull request head | yes | (c) Port: 2^50 ≤ h ≤ q, 2^40·s ≤ h, a net expanding at res q with constant 100 |
| 6.21 | SamplingFromExpandingNets §1.7 | yes, open pull request head | yes | (a) Sampling with the hypotheses 5.18(e) supplies; (b) echo; (c) Synchrony |
| 6.21 | SamplingFromExpandingNetsPartII §4.19 | yes, open pull request head | yes | (b) Sampling(c, V) for every scale, signature, category, clock and object |

### Dependency and section checks

The dependency check prints `depcheck: 156 roadmaps, 816 edges, 0 problem(s)`: no UPWARD, CYCLE or moved line. The section check prints that the citations of roadmaps not on main were read against the heads of the open pull requests that add ObstructionToMixing, ActivationOfProjectedProductsPartII, SamplingFromExpandingNets and SamplingFromExpandingNetsPartII, and `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line). This roadmap is last in the merge order, after SamplingFromExpandingNetsPartII.

### Ownership, duplication and policy

The two planned statements are sections 0.23 and 0.24 of this roadmap, each saying where it belongs; their owners by subject are not on main, so nothing is added to another roadmap and no gap is left. The pull request changes only this package's README, Lean file, metadata, additions record and reports. The overlap lists name no second owner; the closest open roadmaps are the three suppliers of the family. Mathlib names opened at the pin: `Int.ediv_emod_unique''` (Mathlib/Data/Int/Lemmas.lean, with the statement the contract line gives), `Int.negOnePow_add` (Mathlib/Algebra/Ring/NegOnePow.lean), `Finset.exists_subset_card_eq` (Mathlib/Data/Finset/Card.lean), `Fintype.equivOfCardEq` (Mathlib/Data/Fintype/EquivFin.lean), `LinearMap.IsIdempotentElem.isCompl` (Mathlib/LinearAlgebra/Projection.lean). No pull-request number, process narrative, machine path, `lemma`, `set_option` or algorithm in the README or the Lean file; every section has a Locators line or says that it is written here.

The four sentences of "Downstream consumers" were read against the filed texts of the consumers: InterpolationAtRetainedPlacesPartV takes the goal of §21(d) as its first hypothesis and names the veto of §21(b); VerticalFluxReductionPartII asks the veto of §21(b) of a setup; VerticalFluxReductionPartIII uses the clock of §20, §20(a) and §21; RestrictionToSynchronizedIntervalsPartVIII uses the goal of §21 in its chain.

### Sources

OAI26TSF: §8.1 (p. 167: e_j = exp((log d)^j)); Theorem 12.3 (p. 329); §12.1.1 (p. 328: the scale Fine, the index sets); Theorem 12.9 (pp. 338–339, every clause of 6.22); Definition 12.10 and Lemma 12.12 (pp. 339–340: tagged decompositions of 𝔽₂³, a rational-linear abelian category); §12.4.2 (p. 341: T = ⌈e_8⌉ layers, the potential); "Lengths of repeated copies" (p. 345: doubling modulo the total count, weights 2^(−i), errors negligible at its coarse scale); "One matrix for all occurrences of a bit" (p. 346: the interpolating polynomial, samples 1 ≤ s ≤ d^110); "Commutativity of the completion maps" (p. 347: the J − 2I overflow rows); Theorems 11.23 (p. 315) and 11.24 (p. 316), by title. OAI26lib, Geo/Relative.lean: Live.track with its three clauses, NeedsSampling, and relative, whose proof takes host(p), the fit by transfer, a console from the activity, the track, the fast clock and the block, as the route of 6.21 does.

Filed text: 22 sections compared, with the scope, status, notation and ownership paragraphs and the end goal (board issue 41708); departures: none. The statuses are carried as filed; §13(c) stays as 4.13(c) beside the added 4.13(d); §16(c) stays with its remark; §19(c) is carried with gap(19) + gap(30) ≤ toll stated first; the citations follow the suppliers' ids by layer; the end goal opens the Summary.

## Beyond the filed text

The package states 0.23 and 0.24 (general forms of the instances in §§12–13 of the filed text), 4.13(d), the Checks, the Conventions, the supplier contracts and the consumers; the repair of round 1 added the formal-case remarks of two Checks and the finite statement transferred in the route of 0.24. Each was recomputed above; none is untrue or unsourced.

## Not verifiable

- SimultaneousArithmeticRealization §§1.1, 1.2 and 1.6: that roadmap has no design or package text on the board, is not in the merge order, not on main and not an open pull request. Its filed text (board issue 41546), §§1, 2 and 6, states everything this roadmap uses; the ids are the ones its layer numbering would give, and two reviews of its design speak of its 1.1 and 1.6 with these subjects.
- ObstructionToMixingPartII and the three HyperfiniteLengthCategories roadmaps were read as accepted designs; a package may still restate them. Of their sections, nine were opened at the heading only in this round (marked in the table).
- OAI26lib beyond Geo/Relative.lean: the other 46 files named on the Locators lines are not among the texts I had, so the declaration names listed there, and the sentence that every statement of 1.1–6.21 has a closed term at its locator, rest on the filed status and on round 1.
- The numerical side conditions of the T2 routes (1.4(ii), 1.5(b), 2.6(c)), which the README says are the library's.
- Elaboration of `Suggested.lean`: not run here; the file has no declaration, and the repair of round 1 reports that it elaborates.
- Ownership against open pull requests was checked through the overlap lists and the suppliers' heads, not by a further search of my own.

## Source issues

- none

## For the human reviewers

- **Not tested.** OAI26lib carries all 23 Locators lines; only Geo/Relative.lean of it was readable here, so wording and arrangement were not compared with its other 46 files.
- **Licence.** Both sources are unpublished texts of the repository openai/math at commit 25d68c0, under Apache-2.0 with an unfilled copyright line (sources.toml, both entries); the roadmap quotes nothing.
- **Supplier without a text.** SimultaneousArithmeticRealization, cited by 13 Needs items, is not in the merge order and has no accepted design on the board (two design reviews ask for changes).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a8eecc22ed966ffdb7968bbb1a658162dd108ea9", "job": "RT-ObstructionToMixingPartIII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
