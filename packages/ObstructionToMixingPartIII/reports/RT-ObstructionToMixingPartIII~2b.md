<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46471#issuecomment-8095908938 -->
Red team round 2 pass b (claude) of a8eecc2

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources (OAI26TSF at Theorem 12.9, §12.1.1, Lemma 12.12, the opening of §12.4.2 and its paragraphs "Lengths of repeated copies" and "Commutativity of the completion maps", and the sentence on T layers; OAI26lib at the two docstrings and the declarations of Geo/Relative.lean), none copied; the longest shared run is 11 words, in the list of data of Theorem 12.9 restated in 6.22 (a list of bounds with its constants); largest share OAI26lib, all 23 Locators lines against 22 page citations of OAI26TSF; contents compared with OAI26TSF §§12.3–12.4.2: independent (the manuscript treats lengths of copies, then one matrix for all occurrences, then the completion maps; here bands and tails are Layer 3, lengths Layer 4, synchronisation Layer 5, and the order of the layers is the one the Needs lines force). The file list of OAI26lib could not be read beyond Geo/Relative.lean, so the arrangement was not tested against it.

**Research link:** The veto (6.21) is the formal library's form of Theorem 12.9, "Obstruction to mixing", of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*; the collection's assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш take its goal as a hypothesis. Rests on the README Summary and on OAI26TSF pp. 338–339.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and fit: both sources are unrefereed texts of the OpenAI mathematics collection (openai/math), whose library declares the veto, the goal and NeedsSampling (Geo/Relative.lean read). Field: mathematics (nonstandard methods serving number theory). No author matches the pull request's.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Both findings of round 1 are repaired at this head, and the repairs introduced no error: I recomputed every sentence they changed. The full second pass found no false statement, no missing hypothesis, no unowned prerequisite and no departure from the filed text. I reread every supplier section that has a readable text against the clauses this roadmap uses, among them the cube of ObstructionToMixing §2.9 clause by clause against 6.19, the rig, laser, reader, solving bound, port, sampling and synchrony properties of SamplingFromExpandingNets against 5.15–5.18 and 6.21, and the residue calculus of HyperfiniteLengthCategoriesPartII against 0.24. Accepted; one small correction and two format notes, none blocking. One supplier, SimultaneousArithmeticRealization, still has no text I could open (see Not verifiable and the last section).

Source independence: 9 passages compared with 2 sources (OAI26TSF at Theorem 12.9, §12.1.1, Lemma 12.12, the opening of §12.4.2 and its paragraphs "Lengths of repeated copies" and "Commutativity of the completion maps", and the sentence on T layers; OAI26lib at the two docstrings and the declarations of Geo/Relative.lean), none copied; the longest shared run is 11 words, in the list of data of Theorem 12.9 restated in 6.22 (a list of bounds with its constants); largest share OAI26lib, all 23 Locators lines against 22 page citations of OAI26TSF; contents compared with OAI26TSF §§12.3–12.4.2: independent (the manuscript treats lengths of copies, then one matrix for all occurrences, then the completion maps; here bands and tails are Layer 3, lengths Layer 4, synchronisation Layer 5, and the order of the layers is the one the Needs lines force). The file list of OAI26lib could not be read beyond Geo/Relative.lean, so the arrangement was not tested against it.

Research link: The veto (6.21) is the formal library's form of Theorem 12.9, "Obstruction to mixing", of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*; the collection's assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш take its goal as a hypothesis. Rests on the README Summary and on OAI26TSF pp. 338–339.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and fit: both sources are unrefereed texts of the OpenAI mathematics collection (openai/math), whose library declares the veto, the goal and NeedsSampling (Geo/Relative.lean read). Field: mathematics (nonstandard methods serving number theory). No author matches the pull request's.

## Round-1 findings at this head

| earlier remark | status | the repaired passage, and what I checked |
| --- | --- | --- |
| pass a, F01 (P2): sections of ObstructionToMixing cited on the Needs lines without the section sign | repaired | the Needs line of 1.2 now reads "1.1; ObstructionToMixing §5.24; ObstructionToMixing §5.26; ObstructionToMixing §5.27; …"; I searched every Needs line and Dependencies paragraph for `ObstructionToMixing` followed by a bare id and found none (45 signed items on the Needs lines, and the same 45 in the Dependencies paragraphs); the section check now reads ObstructionToMixing at its open head and reports 0 findings (output below) |
| pass b, F01 (P2): α ≤ 1 and the rise's t, h used from ObstructionToMixing §3.13 with no Needs item, and attributed to §3.15 | repaired | 2.7, Check: "1/8 ≤ β ≤ α (ObstructionToMixing §3.15) and α ≤ 1 (ObstructionToMixing §3.13(a))"; 5.14(a), route: "as β ≤ α by §3.15 there and α ≤ 1 by §3.13(a) there"; 5.16(d), route: "from 1/8 ≤ β ≤ α (ObstructionToMixing §3.15) and α ≤ 1 (ObstructionToMixing §3.13(a))"; `ObstructionToMixing §3.13` is on the Needs lines of 1.5, 2.6, 3.9, 3.10, 5.14 and 5.16 and in the matching Dependencies sentences. At the open head §3.13(a) ends "and 1/4 ≤ α ≤ 1" and §3.15 proves "1/8 ≤ β ≤ α", as now cited |
| pass a, C01: "internal choice" attributed to HyperfiniteLengthCategories §2.5 | repaired | 0.24, route: "For a finite set A and s ⊆ A, some sequence t_0 = s, t_1, t_2, … of subsets has each t_(i+1) an advance of t_i … transfer of this statement (HyperfiniteLengthCategories §2.5) gives an internal such sequence"; the contract line for §2.5 names this use. The finite statement is true (recomputed at A = [2], s = {0}: t_1 = A, t_2 = {0}) and is a first-order statement that §2.5(c) transfers |
| pass a, C02: Checks at cols = 1 | repaired | 3.9 and 5.17 Checks are now headed "One column, a formal case" and say that cols ≥ ⌊A^64/8⌋; §3.15 has cols = ⌊β·rows⌋, rows = A^64, β ≥ 1/8 |
| pass a, C03 | repaired | with pass b, F01 |
| pass a, N01: two phrases of 6.22 | repaired | "takes as allowed index sets those that are empty or internally finite of log size at most d^(0.00002 + o(1))" |
| pass b, C01: 5.16(c) repeats 4.13(c) | repaired | "which is 4.13(c) restated for use in (d) and in 5.17" |
| pass b, N02: "active" before its definition | repaired | "active in the sense of 6.21(a)" |
| pass b, N01: bare ids of the board-only suppliers | not changed, and the reason still holds | ObstructionToMixingPartII, SimultaneousArithmeticRealization and the three HyperfiniteLengthCategories roadmaps are still neither on main nor open pull requests (I looked each up among the open heads), so a signed citation of them cannot be resolved; the Conventions bullet says what the bare form means |

No repair introduced an error. The two sentences the repair added to Checks cite a section that the Check's own Needs line does not carry (N02 below); nothing else.

## C01 — The route of 5.17(a) evaluates a residue sum of a constant and multiplies residues without a Needs item for either

In the route of 5.17(a) (line 638), "rank harness(f) = res(cols f)·dim X(f) (HyperfiniteLengthCategoriesPartIII §4.17(d)) = res(★(cols·stake(input f)))" takes three steps: §4.17(d) gives dim Π = Σ_i dim A_i; that the sum of the constant dim X(f) over [cols f] is res(cols f)·dim X(f) is HyperfiniteLengthCategoriesPartII §4.12(b); and res(cols f)·res(★stake) = res(★(cols·stake)) is §2.6(b) there. Neither section of Part II is on the Needs line of 5.17 (line 642). The same holds for §2.6 in 5.18, whose routes (a) and (e) use res(Rows) = res(Abar)^64 and res(|Steps|ₕ) ≤ res(Abar)^3 while its Needs line (line 671) has §4.12 but not §2.6. No edge of the schedule is lost, since 5.16 (which both need) lists §2.6 and 4.13 reaches §4.12 through 0.24; an implementer of 5.17 is only left to find the two facts. Adding `HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 4.12` to the Needs line of 5.17 and `HyperfiniteLengthCategoriesPartII 2.6` to that of 5.18, with the Dependencies sentences, would close it.

## N01 — In 6.22 the stage's n is written n, against the Notation table

The bullet "Overflow" of 6.22 (line 804) writes "packs of n^130 tosses"; by the Notation table the stage's n is n_p from Layer 4 on, and bare n in Layer 6 is 2^bit. Writing n_p^130 (or "pack tosses") would agree with the table.

## N02 — Four Checks cite a supplier section that their section's Needs line does not list

The Check "β is a fraction" of 2.7 cites ObstructionToMixing §3.13(a); the Check "One column" of 5.17 cites ObstructionToMixing §3.15; the Check "Activity is a real hypothesis" of 6.21 cites ObstructionToMixingPartII §3.15; the Check on weights of 2.6 cites SimultaneousArithmeticRealization §1.1(c). Each could be marked as used by the Check only, as the contract line for HyperfiniteLengthCategoriesPartIII §3.10(b) already is.

## Verified sound

Counts: 0 declarations of `Suggested.lean` (the file declares nothing; its 72 lines read whole); 24 sections of the README read whole (0.23, 0.24, 1.1–6.22), with their lettered clauses and 57 Checks, all evaluated (table below); 192 supplier citations of the Needs lines resolved (table below); 12 locators of OAI26TSF verified against the text and its printed pages; 1 file of OAI26lib opened and its declarations matched; 6 library names opened at the pin.

### Declarations of `Suggested.lean`

| declaration | section and context | README target | result |
| --- | --- | --- | --- |
| none | one module docstring, one import (`Mathlib.Analysis.Real.Hyperreal`, which exists at the pin), an empty namespace `TauCetiRoadmap.ObstructionToMixingPartIII`; no `variable`, no instance, no `set_option`, no `sorry` | — | nothing to compare |

Headlines listed from the README, and their treatment:

| headline | README | statable at the pins? | what I checked |
| --- | --- | --- | --- |
| the veto and the goal | 6.21(b), (d) and the theorem | no | the pinned Tau Ceti has no file on length categories, internal types, transfer or residue fields at a scale (searched by object; the only hits for "internal" are gradings of quantum groups and a differential graded endomorphism algebra); Mathlib's `Hyperreal` is `Germ (hyperfilter ℕ) ℝ`, one ultrapower of ℝ with no internal types. The docstring's statement agrees with 6.21 and with Geo/Relative.lean (order of the binders G, kx, C, EjS 2 ≤ G, V, dim, 2-torsion, action, activity) |
| the block | 6.19(f) | no | needs consoles, tracks and cubes; named in the docstring |
| the lengths of seats | 4.13(c)–(d) | no | needs the stock of a stage and R_G; named in the docstring, with dim V·res(★stake(m)) as in 4.13(d) |
| proportionality to internal size | 0.24 | no | needs internal cardinality, legality and R_G; named in the docstring with the same hypotheses (bounded, legal, additive, invariant) |

No stand-in, no padding, no sorry'd data. I ran no Lean in this pass (none is allowed here); with no declaration there is no elaborated type to compare with a README statement.

### The adversarial pass

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.23(a) | e = id; e = 0; e(a, b) = (a, 0) on ℚ² | ⊤, ⊥, 1 + 0 = 1·dim; ⊥, ⊤; range ℚ(1,0), ker ℚ(0,1) = range(id − e), 1 + 1 = 2; route: dim(range ⊔ ker) = dim range + dim ker − 0 = dim V, then ⊤ by HyperfiniteLengthCategoriesPartIII §3.9(c) | holds | none |
| 0.23(b), (c) and their Checks | e(a,b) = (a,0), f(a,b) = (a,a); e, f(a,b) = (0,a+b); on V × V | e∘f = e ≠ f = f∘e, range(e∘f) = V × 0 ≠ ⊥ = range e ⊓ range f for V ≠ 0; e∘f = 0, f∘e(a,b) = (0,a), (e+f)²(1,0) = (1,2) ≠ (1,1) | Checks right; bilinearity of composition is §3.13(c) there (endomorphisms form a ring), which is on the Needs line | none |
| 0.24 | A = ∅; A = [2], μ = [0 ∈ s]; μ = res(density)·x; \|A\|ₕ not moderate; both cases of the advance; the progression | 0 = 0; μ({1}) = 0 ≠ 1/2; additive as res is additive on moderate elements; res(1/\|A\|ₕ) = 0; case 2: δ(u) = δ(s) − δ(v) = δ(s) + δ(t); res(n)·\|c\| ≥ 4b + \|c\| > 4b ≥ \|F(n) − F(0)\| | holds; every step found in HyperfiniteLengthCategoriesPartII §§2.6(b), 2.7(b)–(d), 4.12(a)–(b), 4.13(e), 5.14(f) as read | none |
| 1.1(a)–(c) | half = 1, 2, 3; a = −1; w = none; v = none in (c) | half 2: spin_1(1) = 0, twist_1(1) = −1; twist_0(1) = 1 = twist_(−1)(0)·twist_1(1) = (−1)(−1); half 3: turn(1,2,0) = −1 = turn(2,2,1); none: 0 = 0 on both sides of every law | holds; four Checks right | none |
| 1.2(a)–(c) and Checks | r = none; r = 0; bare table at (z′, x, y) with read(z′) ≠ row(y) | 0; entry turn(0, ph x, ph x) = 1; bare entry turn(none) = 0; z = write(g.a, read z, x) from the axioms of a medium | holds; ids give blocks and hues by ObstructionToMixing §5.24 | none |
| 1.3(a)–(d) | half = 1; half = 2, a = 1; the post side | rotor_1 = −identity; pre entry G(z, roll_a x)·twist_a(ph x) = turn(w + a, ph x, ph z); post entry turn(w, ph x, ph m)·twist_a(ph m) with ph z = spin_a(ph m), equal to turn(w + a, ph x, ph z); slice(tint(r,k), f) = r + k(f) on step f, none elsewhere, on both sides | holds | none |
| 1.4 | orientation of the diamond; jumps at endpoints | f.t = g′.s and g.t = f′.s (ObstructionToMixing §5.27), so table(r′, g′)∘table(r, f) and table(r, f′)∘table(r′, g) are the two composites; tape m = mix(f.a, x, z) gives read(f.a, m) = read(f.a, z) and read(g.a, m) = read(g.a, x) by the second and fifth axioms of a medium | consistent with §5.27(a) (T2: side conditions not recomputed) | none |
| 1.5(a)–(d) and Checks | a = 1 + ε/s, c = M², w = 1/M; a = 1 + s | (ε/s)M² ≤ M^(−7.999); \|x − c\| ≤ w/2 + 1/(2M³) + 1/M³ ≤ w/2 + 1/M²; with s: ≥ s·M²; \|boosted\| ≤ 1 + 4 = 5 | holds; validity read in ObstructionToMixing §0.28(a) (s^(−1000) ≤ zmin ≤ M, ε·M^10 ≤ 1) | none |
| 2.6(a)–(c) and Checks | P false, P true; payload; sign of normY | 0 and ν^d members; (total/ν)^d/level^(d+8)·ν^d·freq; (hop − d + a + d − level_t)/total = (a − level_s)/total; the clauses (cols), (rows), (room), (score), (select) of ObstructionToMixingPartII §1.3(b) with #I = C, #R = R, margin s^100 | consistent with the valid panel | none |
| 2.7(a)–(b) and Checks | κ = half; κ = 2·half·a; half = 2 | turn(2,0,0) = −1; turn(4,0,0) = 1; ret_x(σ) = flag(s, C, 1, keepX σ) equals focus(Seat(input), θ) as neither reads the phase | holds; (b) is ObstructionToMixing §4.21(c) with Good ⊇ Covered | none |
| 3.8(a)–(b) and Checks | w = 0; w = 3, k = 7, m = 3; i = 5, j = 0, read = 6 | no band, 0 ≤ 0; ⌊7/3⌋ = 2, 9 ≤ 9; key = 1 against 6 | holds | none |
| 3.9(a)–(e) | C = 2, R = 3, (j, c, i, r) = (1, 1, 2, 0); FitsBand of the plugs | amp(y, 3, 6) = solo(λ(2,1))(y, 1, 0); j·C + C ≤ good ≤ I and i·R + R ≤ rows·R ≤ 2I; stake(head)/stake(input) = good/C = cols by ObstructionToMixingPartII §4.20(a) | holds | none |
| 3.10(a)–(e) | empty switches; cylinder for the tosses; red and blue | 0 = 0; ObstructionToMixing §5.26(c) at the board push(f.s, j, k) and the hue f.i gives a cylinder of size I, and good + (I − good) ≤ I, (i + 1)(I − good) ≤ pack·(I − good) ≤ I; blocks of distinct pending hues are compatible (§5.24) | holds | none |
| 4.11(a)–(c) | V = 0; u = 0 | dim 0 ≠ 1; chip(0) = chip(0) + chip(0) | holds; the laws are those of ObstructionToMixingPartII §1.1 | none |
| 4.12(a)–(e) | P = Q = all; stage and hub; overlapping P, Q | 1 ≠ 2; 1/2 + 1/2; view(P ∨ Q) = view(P) ⊔ view(Q ∧ ¬P) between view(P) ⊔ view(Q) and view(P ∨ Q) | holds | none |
| 4.13(a)–(d) | m = all, ∅; dim V = 2; the walk in each direction; μ(all) | dim V/2; 0; 2·res(stake); a nonzero walk entry joins a hub and a stage slot of one node (ObstructionToMixingPartII §3.15), so each view has dimension at most the other's; roof(all shares) is all hub slots, μ(all) = dim V/2, res(\|b\|/\|shares\|)·dim V/2 = dim V·res(density b) | holds, (d) included | none |
| 5.14(a)–(c) and Checks | exponents; half = 1 | 128·500·64 = 4096000; 128·1500 = 192000; 128·500·4000 = 256000000; 128·500·400 = 25600000; 128·200 = 25600; N_c = 2 against 2^(L_c·g_c³) with g_c infinite | holds | none |
| 5.15(a)–(d) | the tolerance; the screen at all and none | {within s_p²} ⊆ {within 1/M_c}; zoom(P, all) = inc⁻¹(view P) = ⊤, zoom(P, none) = ⊥ | matches the rig of SamplingFromExpandingNets §1.4(a): lock, plus, phase, momentum | none |
| 5.16(a)–(d) and Checks | gaps; the reader; the loss | 64000·62 = 3968000, 64000·99 = 6336000; stake(input) ≤ A^(−63); states ≤ precision = P, length breadth ≤ P, coordinate t at time t, 1/P = 1/precision; loss ≤ gap(100) + 0 ≤ gap(99) | matches the reader and the laser of §§1.3(c) and 1.4(b) there | none |
| 5.17(a)–(c) | i ≠ j; cols = 1 (formal) | backS_i∘liftS_j∘inc = 0, backS_i∘liftS_i∘inc = proj(src)∘inc = inc; rank = res(cols)·dim X = res(cols·stake input) = dim head | holds (the two uncited steps: C01) | Needs items |
| 5.18(a)–(e) and Checks | the solving bound; ≤ₐ; J a point; I empty | res(Rows)·gap(99) + b·gap(62) + gap(50) = gap(35) + gap(29) + gap(50) ≤ 3·gap(29) ≤ gap(25), b² = res(Abar)^66 ≥ res(Rows); max(avg − gap(25), 0) ≺ 1 gives avg < 2·gap(25) ≤ gap(24); res(Abar)³·gap(24) = gap(21); the hypotheses of Sampling: breadth and tests powers of 2 and ≼_q 1, 2 ≤ reso ≼_q 1, gap(50) = d_c^(−3200000), a = 4096000, dim V = 1 | matches §§1.5(c), 1.7(a), 1.7(c) there; echo(a, b) = run(tint) by 1.3(c) and 5.14(c) | none |
| 6.19(a)–(f) and Checks | toll; signal; the twelve clauses of a cube; the pack | 0.1665·N^(−1540) ≥ N^(−2500) = A^(−5); −2500 − 200 = −2700; N^(−2700) ≥ N^(−9500) + N^(−15000); read_i∘toss(i,0) = proj(tail), read_i∘toss(j,0) = 0; store ⊓ view(¬tail) ≤ head; for k < full(blue), blue is pending at push(s, blue, k) since n_blue(s) = 0, so the edge there is run(r, ·) and 3.10(e) gives naturality | every clause of ObstructionToMixing §2.9 met; (d) asks less than the cube does (no condition on the fog), so it supplies (pack) | none |
| 6.20(a)–(e) and Checks | exponents; clock and stage conditions | 128·2^(x−20) = 2^(x−13); 611·2^20 = 640679936 ≥ 640000000 > 610·2^20 = 639631360; 11/2^20 ≈ 1.05·10^(−5) < 5.7·10^(−4), 11/2^14 ≈ 6.7·10^(−4) > 5.7·10^(−4); bit·idx³ ≤ Qbits², (bit·idx)² ≤ Qbits³; Qbits^6 ≥ m·Qbits^5 for standard m, so 1 ≺_(Ej_4) Ej_5; exp(−2·N0^40) ≤ 1/(2·exp N0) | holds against the clock of SamplingFromExpandingNets §1.1 and the stage of ObstructionToMixing §1.1 | none |
| 6.21(a)–(e), theorem and Checks | dim V = 2; the port; the route | \|2·stake − prize\| > mist·N² ≈ 0.17·prize·N^(−38), prize ≥ A^(−3) not tiny; Port as in §1.6(c) there with q = n, d = res n, constant 100; console from Active at L = ★L_p | holds; closes with 6.19(f) | none |
| 6.22 | every locator and every number of the account | e_13, e_19, e_28, [99, 101], e_21, H0 = ⌈d^0.000001⌉, H0/(log d)^10, C = 100, Fine = e_9, d^(0.00002 + o(1)), T = ⌈e_8⌉, d^110, J − 2I, all as in the text | comparison accurate | n_p (N01) |
| Conventions | wrap; floor; residues; numbering | twist_1(1) = −1 at half 2; ⌊−1/2⌋ = −1; res(Abar) = d_c^(128·500) = d_c^64000, 64000·25 = 1600000; the short references 1–21 of ObstructionToMixingPartII are its 1.1–4.21 (headings read) | holds | none |

### Supplier citations of the Needs lines

Where each text was read: ObstructionToMixing, SamplingFromExpandingNets, SamplingFromExpandingNetsPartII and ActivationOfProjectedProductsPartII at the heads of the open pull requests that add them; ObstructionToMixingPartII and the three HyperfiniteLengthCategories roadmaps in their accepted designs on the board; SimultaneousArithmeticRealization nowhere (Not verifiable).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.23 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes | length categories at a scale, with (RN) and legality |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | (b) elements of ⊓ and ⊔; (c) modularity, and U ≤ V with dim V ≤ dim U gives U = V |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | (a) maps form an abelian group; (b) range and kernel by elements; (c) rank–nullity on every subobject |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | (a) injective iff ker = ⊥, dim f(U) = dim U; (c) endomorphisms form a ring |
| 0.24 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer (a)–(d), with ∃ and ∀ in (c), and the quotation (e) |
| 0.24 | HyperfiniteLengthCategories 3.6 | yes (board design) | yes | (c) internally finite, |A|ₕ, [n]; (e) std(n) < idx |
| 0.24 | HyperfiniteLengthCategories 3.7 | yes (board design) | yes | hyper arithmetic; heading opened only in this pass |
| 0.24 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes | spaces, laws, legal elements; heading opened only in this pass |
| 0.24 | HyperfiniteLengthCategories 4.10 | yes (board design) | yes | (b) internal maps are legal; (c) a legal map on a testable type is internal |
| 0.24 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes | closure rules: quotation, logic, data |
| 0.24 | HyperfiniteLengthCategoriesPartII 1.2 | yes (board design) | yes | (d) moderate and tiny, closed under products and natural powers; of(x) ≤ G iff x moderate at G |
| 0.24 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | (b) res: 0 off the moderate elements; on them additive, multiplicative, monotone; res(val z) = z |
| 0.24 | HyperfiniteLengthCategoriesPartII 2.7 | yes (board design) | yes | (b) residues of legal moderate families are legal; (c) sums and products legal; (d) small types |
| 0.24 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes | (a) [n] small for moderate n; (b) Σ_s c = res(card s)·c and f(i) ≤ Σ f for f ≥ 0; (d) avg on nonempty testable types, exchange of averages |
| 0.24 | HyperfiniteLengthCategoriesPartII 4.13 | yes (board design) | yes | (e) telescoping for legal f on ℕˢ and small [n] |
| 0.24 | HyperfiniteLengthCategoriesPartII 5.14 | yes (board design) | yes | (b) Qbits, Q; (c) horizon with c = 57/100000; (e) Ejbits, Ej, EjS, 1 ≺_(Ej_i) Ej_j for i < j; (f) internal permutations |
| 1.2 | ObstructionToMixing §5.24 | yes (open head) | yes | blocks, steps, id, slide; #steps ≤ A³; pushing j ≠ i keeps block(·, i) |
| 1.2 | ObstructionToMixing §5.26 | yes (open head) | yes | media with the six axioms, wipe, On, cylinders; (a) chosen medium, (c) source I and target 2I, (e) every medium |
| 1.2 | ObstructionToMixing §5.27 | yes (open head) | yes | mix, Link, diamonds; (a), (b), (c) pass(x) = pass(y) iff the wipes agree, (d) every medium |
| 1.2 | ObstructionToMixingPartII 2.8 | yes (board design) | yes | layers, nodes (board, lane, phase, grid cell), shares, forks, batches, slots, ν, level, total, width = total/ν |
| 1.2 | ObstructionToMixingPartII 2.9 | yes (board design) | yes | cells; (a) paint(t) = paint(s) + stripe(i); (b) Apart boxes and covering |
| 1.2 | ObstructionToMixingPartII 2.10 | yes (board design) | yes | pitches, flashes, cables, bricks, η, o, hop; (a) level(t) = level(s) + hop, |η| ≤ 1; (c) Fits(e(p), stock(p)) |
| 1.2 | SimultaneousArithmeticRealization 1.2 | no text readable | not checkable | tables target first, scalars, mul, post, pre, Missing, Vote, Square, Ready; id and subject as in the Conventions of SimultaneousArithmeticRealizationPartII at its open head |
| 1.3 | ObstructionToMixingPartII 2.8 | yes (board design) | yes | layers, nodes (board, lane, phase, grid cell), shares, forks, batches, slots, ν, level, total, width = total/ν |
| 1.3 | ObstructionToMixingPartII 2.9 | yes (board design) | yes | cells; (a) paint(t) = paint(s) + stripe(i); (b) Apart boxes and covering |
| 1.3 | ObstructionToMixingPartII 2.10 | yes (board design) | yes | pitches, flashes, cables, bricks, η, o, hop; (a) level(t) = level(s) + hop, |η| ≤ 1; (c) Fits(e(p), stock(p)) |
| 1.3 | ObstructionToMixingPartII 3.13 | yes (board design) | yes | masks and share counts |
| 1.3 | ObstructionToMixingPartII 3.14 | yes (board design) | yes | Seat(X) the stage slots with node in X; parades; Ready(1/L, table_out), equal to the star on Seat(X) |
| 1.3 | ObstructionToMixingPartII 4.20 | yes (board design) | yes | clip, input, output, head, ret_x, ret_z, lost; (a) stake(clip) = stake(scene)·k/n, (b) ≤ A/rows, (c) + 1/A^30 |
| 1.3 | SimultaneousArithmeticRealization 1.2 | no text readable | not checkable | tables target first, scalars, mul, post, pre, Missing, Vote, Square, Ready; id and subject as in the Conventions of SimultaneousArithmeticRealizationPartII at its open head |
| 1.4 | ObstructionToMixing §5.26 | yes (open head) | yes | media with the six axioms, wipe, On, cylinders; (a) chosen medium, (c) source I and target 2I, (e) every medium |
| 1.4 | ObstructionToMixing §5.27 | yes (open head) | yes | mix, Link, diamonds; (a), (b), (c) pass(x) = pass(y) iff the wipes agree, (d) every medium |
| 1.4 | ObstructionToMixingPartII 2.8 | yes (board design) | yes | layers, nodes (board, lane, phase, grid cell), shares, forks, batches, slots, ν, level, total, width = total/ν |
| 1.4 | ObstructionToMixingPartII 2.9 | yes (board design) | yes | cells; (a) paint(t) = paint(s) + stripe(i); (b) Apart boxes and covering |
| 1.4 | ObstructionToMixingPartII 2.10 | yes (board design) | yes | pitches, flashes, cables, bricks, η, o, hop; (a) level(t) = level(s) + hop, |η| ≤ 1; (c) Fits(e(p), stock(p)) |
| 1.4 | SimultaneousArithmeticRealization 1.1 | no text readable | not checkable | environments, validity, cells, bricks, cones, stocks, Fits; id and subject as in the Conventions of SimultaneousArithmeticRealizationPartII at its open head |
| 1.4 | SimultaneousArithmeticRealization 1.2 | no text readable | not checkable | tables target first, scalars, mul, post, pre, Missing, Vote, Square, Ready; id and subject as in the Conventions of SimultaneousArithmeticRealizationPartII at its open head |
| 1.4 | SimultaneousArithmeticRealization 1.6 | no text readable | not checkable | pins: (a) of a bridge, (f) of a brick; id and subject as in the Conventions of SimultaneousArithmeticRealizationPartII at its open head |
| 1.5 | ObstructionToMixing §3.13 | yes (open head) | yes | t, u, h, I = width(bit), α; (a) 1/2 ≤ h ≤ 1 and 1/4 ≤ α ≤ 1 |
| 1.5 | ObstructionToMixing §4.21 | yes (open head) | yes | precision = A^4000, stamps, Good, boosted with bound 5, scan; (a)–(c) |
| 1.5 | ObstructionToMixing §5.27 | yes (open head) | yes | mix, Link, diamonds; (a), (b), (c) pass(x) = pass(y) iff the wipes agree, (d) every medium |
| 1.5 | ObstructionToMixingPartII 2.8 | yes (board design) | yes | layers, nodes (board, lane, phase, grid cell), shares, forks, batches, slots, ν, level, total, width = total/ν |
| 1.5 | ObstructionToMixingPartII 2.10 | yes (board design) | yes | pitches, flashes, cables, bricks, η, o, hop; (a) level(t) = level(s) + hop, |η| ≤ 1; (c) Fits(e(p), stock(p)) |
| 1.5 | ObstructionToMixingPartII 4.17 | yes (board design) | yes | switches, op, rev, diag, restrict; mul(op rev π, op π) = diag(src), the pre and post formulas |
| 1.5 | ObstructionToMixingPartII 4.20 | yes (board design) | yes | clip, input, output, head, ret_x, ret_z, lost; (a) stake(clip) = stake(scene)·k/n, (b) ≤ A/rows, (c) + 1/A^30 |
| 1.5 | SimultaneousArithmeticRealization 1.1 | no text readable | not checkable | environments, validity, cells, bricks, cones, stocks, Fits; id and subject as in the Conventions of SimultaneousArithmeticRealizationPartII at its open head |
| 1.5 | SimultaneousArithmeticRealization 1.2 | no text readable | not checkable | tables target first, scalars, mul, post, pre, Missing, Vote, Square, Ready; id and subject as in the Conventions of SimultaneousArithmeticRealizationPartII at its open head |
| 1.5 | SimultaneousArithmeticRealization 1.6 | no text readable | not checkable | pins: (a) of a bridge, (f) of a brick; id and subject as in the Conventions of SimultaneousArithmeticRealizationPartII at its open head |
| 2.6 | ObstructionToMixing §3.13 | yes (open head) | yes | t, u, h, I = width(bit), α; (a) 1/2 ≤ h ≤ 1 and 1/4 ≤ α ≤ 1 |
| 2.6 | ObstructionToMixing §3.15 | yes (open head) | yes | rows = A^64, pack = n^130, cols = ⌊β·rows⌋, 1/8 ≤ β ≤ α, C·(1 + t)^8 ≤ R, rows·R ≤ 2I, good ≤ I, pack·(I − good) ≤ I |
| 2.6 | ObstructionToMixing §3.17 | yes (open head) | yes | assign, tail; (c) injectivity of (assign, tail) and at most s^80000·I tails |
| 2.6 | ObstructionToMixing §3.18 | yes (open head) | yes | Designs, cx, cy, cz, Inside, keepX, keepZ; (a) cx = cz + cy(assign) |
| 2.6 | ObstructionToMixing §4.19 | yes (open head) | yes | (a) retention frequencies for fine grids |
| 2.6 | ObstructionToMixing §4.22 | yes (open head) | yes | scores; (a) xScore(y + z) = yScore + zScore, (c) selection |
| 2.6 | ObstructionToMixing §5.26 | yes (open head) | yes | media with the six axioms, wipe, On, cylinders; (a) chosen medium, (c) source I and target 2I, (e) every medium |
| 2.6 | ObstructionToMixing §5.27 | yes (open head) | yes | mix, Link, diamonds; (a), (b), (c) pass(x) = pass(y) iff the wipes agree, (d) every medium |
| 2.6 | ObstructionToMixingPartII 1.3 | yes (board design) | yes | pieces, good, split, panels and validity (cols, rows, room, score, select), packed pieces |
| 2.6 | ObstructionToMixingPartII 1.4 | yes (board design) | yes | weight(X) = #X·c for a constant payload c |
| 2.6 | ObstructionToMixingPartII 2.8 | yes (board design) | yes | layers, nodes (board, lane, phase, grid cell), shares, forks, batches, slots, ν, level, total, width = total/ν |
| 2.6 | ObstructionToMixingPartII 2.9 | yes (board design) | yes | cells; (a) paint(t) = paint(s) + stripe(i); (b) Apart boxes and covering |
| 2.6 | ObstructionToMixingPartII 2.10 | yes (board design) | yes | pitches, flashes, cables, bricks, η, o, hop; (a) level(t) = level(s) + hop, |η| ≤ 1; (c) Fits(e(p), stock(p)) |
| 2.6 | ObstructionToMixingPartII 4.20 | yes (board design) | yes | clip, input, output, head, ret_x, ret_z, lost; (a) stake(clip) = stake(scene)·k/n, (b) ≤ A/rows, (c) + 1/A^30 |
| 2.6 | ActivationOfProjectedProductsPartII §4.14 | yes (open head) | yes | (a) activation problems, (c) matrix certificates and activation at (M, c), (e) knots with cover and separation |
| 2.7 | ObstructionToMixing §3.15 | yes (open head) | yes | rows = A^64, pack = n^130, cols = ⌊β·rows⌋, 1/8 ≤ β ≤ α, C·(1 + t)^8 ≤ R, rows·R ≤ 2I, good ≤ I, pack·(I − good) ≤ I |
| 2.7 | ObstructionToMixing §3.18 | yes (open head) | yes | Designs, cx, cy, cz, Inside, keepX, keepZ; (a) cx = cz + cy(assign) |
| 2.7 | ObstructionToMixing §4.20 | yes (open head) | yes | suites, Regular, Covered (β ≤ freq keepX) |
| 2.7 | ObstructionToMixing §4.21 | yes (open head) | yes | precision = A^4000, stamps, Good, boosted with bound 5, scan; (a)–(c) |
| 2.7 | ObstructionToMixingPartII 1.3 | yes (board design) | yes | pieces, good, split, panels and validity (cols, rows, room, score, select), packed pieces |
| 2.7 | ObstructionToMixingPartII 3.14 | yes (board design) | yes | Seat(X) the stage slots with node in X; parades; Ready(1/L, table_out), equal to the star on Seat(X) |
| 2.7 | ObstructionToMixingPartII 4.17 | yes (board design) | yes | switches, op, rev, diag, restrict; mul(op rev π, op π) = diag(src), the pre and post formulas |
| 2.7 | ObstructionToMixingPartII 4.20 | yes (board design) | yes | clip, input, output, head, ret_x, ret_z, lost; (a) stake(clip) = stake(scene)·k/n, (b) ≤ A/rows, (c) + 1/A^30 |
| 2.7 | ObstructionToMixingPartII 4.21 | yes (board design) | yes | (c) balance of the retained masks; (d) suite(f) with stake(lost) ≤ 1/A^100 |
| 2.7 | SimultaneousArithmeticRealization 1.2 | no text readable | not checkable | tables target first, scalars, mul, post, pre, Missing, Vote, Square, Ready; id and subject as in the Conventions of SimultaneousArithmeticRealizationPartII at its open head |
| 3.8 | ObstructionToMixing §5.26 | yes (open head) | yes | media with the six axioms, wipe, On, cylinders; (a) chosen medium, (c) source I and target 2I, (e) every medium |
| 3.8 | ObstructionToMixingPartII 2.8 | yes (board design) | yes | layers, nodes (board, lane, phase, grid cell), shares, forks, batches, slots, ν, level, total, width = total/ν |
| 3.8 | ObstructionToMixingPartII 2.9 | yes (board design) | yes | cells; (a) paint(t) = paint(s) + stripe(i); (b) Apart boxes and covering |
| 3.8 | ObstructionToMixingPartII 4.17 | yes (board design) | yes | switches, op, rev, diag, restrict; mul(op rev π, op π) = diag(src), the pre and post formulas |
| 3.9 | ObstructionToMixing §3.13 | yes (open head) | yes | t, u, h, I = width(bit), α; (a) 1/2 ≤ h ≤ 1 and 1/4 ≤ α ≤ 1 |
| 3.9 | ObstructionToMixing §3.15 | yes (open head) | yes | rows = A^64, pack = n^130, cols = ⌊β·rows⌋, 1/8 ≤ β ≤ α, C·(1 + t)^8 ≤ R, rows·R ≤ 2I, good ≤ I, pack·(I − good) ≤ I |
| 3.9 | ObstructionToMixing §5.26 | yes (open head) | yes | media with the six axioms, wipe, On, cylinders; (a) chosen medium, (c) source I and target 2I, (e) every medium |
| 3.9 | ObstructionToMixingPartII 4.16 | yes (board design) | yes | stake = sh/(2·#shares), stake(all) = 1/2, coin, streak = coin·signal, 1/A³ ≤ coin ≤ 1 |
| 3.9 | ObstructionToMixingPartII 4.17 | yes (board design) | yes | switches, op, rev, diag, restrict; mul(op rev π, op π) = diag(src), the pre and post formulas |
| 3.9 | ObstructionToMixingPartII 4.20 | yes (board design) | yes | clip, input, output, head, ret_x, ret_z, lost; (a) stake(clip) = stake(scene)·k/n, (b) ≤ A/rows, (c) + 1/A^30 |
| 3.10 | ObstructionToMixing §2.8 | yes (open head) | yes | boards, pending, push; (a) pushes commute, a push along i keeps j ≠ i pending with its glyph |
| 3.10 | ObstructionToMixing §3.13 | yes (open head) | yes | t, u, h, I = width(bit), α; (a) 1/2 ≤ h ≤ 1 and 1/4 ≤ α ≤ 1 |
| 3.10 | ObstructionToMixing §3.15 | yes (open head) | yes | rows = A^64, pack = n^130, cols = ⌊β·rows⌋, 1/8 ≤ β ≤ α, C·(1 + t)^8 ≤ R, rows·R ≤ 2I, good ≤ I, pack·(I − good) ≤ I |
| 3.10 | ObstructionToMixing §5.24 | yes (open head) | yes | blocks, steps, id, slide; #steps ≤ A³; pushing j ≠ i keeps block(·, i) |
| 3.10 | ObstructionToMixing §5.26 | yes (open head) | yes | media with the six axioms, wipe, On, cylinders; (a) chosen medium, (c) source I and target 2I, (e) every medium |
| 3.10 | ObstructionToMixingPartII 4.17 | yes (board design) | yes | switches, op, rev, diag, restrict; mul(op rev π, op π) = diag(src), the pre and post formulas |
| 3.10 | ObstructionToMixingPartII 4.20 | yes (board design) | yes | clip, input, output, head, ret_x, ret_z, lost; (a) stake(clip) = stake(scene)·k/n, (b) ≤ A/rows, (c) + 1/A^30 |
| 4.11 | ObstructionToMixingPartII 1.1 | yes (board design) | yes | actions with the laws 4.11 uses, legal scalar and gate; the composite law post∘pre in its API |
| 4.11 | ObstructionToMixingPartII 2.10 | yes (board design) | yes | pitches, flashes, cables, bricks, η, o, hop; (a) level(t) = level(s) + hop, |η| ≤ 1; (c) Fits(e(p), stock(p)) |
| 4.11 | SimultaneousArithmeticRealization 1.2 | no text readable | not checkable | tables target first, scalars, mul, post, pre, Missing, Vote, Square, Ready; id and subject as in the Conventions of SimultaneousArithmeticRealizationPartII at its open head |
| 4.11 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer (a)–(d), with ∃ and ∀ in (c), and the quotation (e) |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | (a) maps form an abelian group; (b) range and kernel by elements; (c) rank–nullity on every subobject |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | (a) injective iff ker = ⊥, dim f(U) = dim U; (c) endomorphisms form a ring |
| 4.12 | ObstructionToMixingPartII 4.17 | yes (board design) | yes | switches, op, rev, diag, restrict; mul(op rev π, op π) = diag(src), the pre and post formulas |
| 4.12 | SimultaneousArithmeticRealization 1.2 | no text readable | not checkable | tables target first, scalars, mul, post, pre, Missing, Vote, Square, Ready; id and subject as in the Conventions of SimultaneousArithmeticRealizationPartII at its open head |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | (b) elements of ⊓ and ⊔; (c) modularity, and U ≤ V with dim V ≤ dim U gives U = V |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | (a) maps form an abelian group; (b) range and kernel by elements; (c) rank–nullity on every subobject |
| 4.13 | ObstructionToMixingPartII 3.13 | yes (board design) | yes | masks and share counts |
| 4.13 | ObstructionToMixingPartII 3.14 | yes (board design) | yes | Seat(X) the stage slots with node in X; parades; Ready(1/L, table_out), equal to the star on Seat(X) |
| 4.13 | ObstructionToMixingPartII 3.15 | yes (board design) | yes | the walk is ready at 1/L; a nonzero entry joins a hub slot and a stage slot of one node |
| 4.13 | ObstructionToMixingPartII 4.16 | yes (board design) | yes | stake = sh/(2·#shares), stake(all) = 1/2, coin, streak = coin·signal, 1/A³ ≤ coin ≤ 1 |
| 4.13 | ObstructionToMixingPartII 4.17 | yes (board design) | yes | switches, op, rev, diag, restrict; mul(op rev π, op π) = diag(src), the pre and post formulas |
| 4.13 | ObstructionToMixingPartII 4.18 | yes (board design) | yes | baskets, roof, load, density, Adds, Advance; density(load X) = stake(X); a switch between roofs of baskets of equal size |
| 4.13 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer (a)–(d), with ∃ and ∀ in (c), and the quotation (e) |
| 4.13 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | (b) res: 0 off the moderate elements; on them additive, multiplicative, monotone; res(val z) = z |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | (b) elements of ⊓ and ⊔; (c) modularity, and U ≤ V with dim V ≤ dim U gives U = V |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | (a) maps form an abelian group; (b) range and kernel by elements; (c) rank–nullity on every subobject |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | (a) injective iff ker = ⊥, dim f(U) = dim U; (c) endomorphisms form a ring |
| 5.14 | ObstructionToMixing §1.1 | yes (open head) | yes | stage: n a power of two ≥ 2^40, (n^500)^10000 ≤ L ≤ e^n, 1 ≤ half ≤ L; envelope d = q^200, s = exp(−q^40), zmin = e^L, M = exp(L^20), ε = exp(−L^30) |
| 5.14 | ObstructionToMixing §3.13 | yes (open head) | yes | t, u, h, I = width(bit), α; (a) 1/2 ≤ h ≤ 1 and 1/4 ≤ α ≤ 1 |
| 5.14 | ObstructionToMixing §3.14 | yes (open head) | yes | tests = A^400; side, row, span, K, T |
| 5.14 | ObstructionToMixing §3.15 | yes (open head) | yes | rows = A^64, pack = n^130, cols = ⌊β·rows⌋, 1/8 ≤ β ≤ α, C·(1 + t)^8 ≤ R, rows·R ≤ 2I, good ≤ I, pack·(I − good) ≤ I |
| 5.14 | ObstructionToMixing §4.21 | yes (open head) | yes | precision = A^4000, stamps, Good, boosted with bound 5, scan; (a)–(c) |
| 5.14 | ObstructionToMixing §5.24 | yes (open head) | yes | blocks, steps, id, slide; #steps ≤ A³; pushing j ≠ i keeps block(·, i) |
| 5.14 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer (a)–(d), with ∃ and ∀ in (c), and the quotation (e) |
| 5.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes (board design) | yes | (d) moderate and tiny, closed under products and natural powers; of(x) ≤ G iff x moderate at G |
| 5.14 | HyperfiniteLengthCategoriesPartII 2.7 | yes (board design) | yes | (b) residues of legal moderate families are legal; (c) sums and products legal; (d) small types |
| 5.14 | SamplingFromExpandingNets §1.1 | yes (open head) | yes | clock: 1 ≺ g ≤ L, 2^(L·g³) moderate, 2^(q^10) ≤ horizonN; fast: 2^((L·g)²) moderate; (a) |
| 5.15 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | (a) maps form an abelian group; (b) range and kernel by elements; (c) rank–nullity on every subobject |
| 5.15 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (board design) | yes | (a) subobjects as objects, injective inclusion with range U, corestriction |
| 5.15 | SamplingFromExpandingNets §1.3 | yes (open head) | yes | (a) beats, locking, stability; (b) screens; (c) readers with states ≤ P, length ≤ P, precision 1/P |
| 5.15 | SamplingFromExpandingNets §1.4 | yes (open head) | yes | (a) rigs with lock, plus, phase, momentum at 1/M; (b) lasers with coverage, reads, loss |
| 5.16 | ObstructionToMixing §3.13 | yes (open head) | yes | t, u, h, I = width(bit), α; (a) 1/2 ≤ h ≤ 1 and 1/4 ≤ α ≤ 1 |
| 5.16 | ObstructionToMixing §3.15 | yes (open head) | yes | rows = A^64, pack = n^130, cols = ⌊β·rows⌋, 1/8 ≤ β ≤ α, C·(1 + t)^8 ≤ R, rows·R ≤ 2I, good ≤ I, pack·(I − good) ≤ I |
| 5.16 | ObstructionToMixing §4.21 | yes (open head) | yes | precision = A^4000, stamps, Good, boosted with bound 5, scan; (a)–(c) |
| 5.16 | ObstructionToMixingPartII 3.13 | yes (board design) | yes | masks and share counts |
| 5.16 | ObstructionToMixingPartII 4.20 | yes (board design) | yes | clip, input, output, head, ret_x, ret_z, lost; (a) stake(clip) = stake(scene)·k/n, (b) ≤ A/rows, (c) + 1/A^30 |
| 5.16 | ObstructionToMixingPartII 4.21 | yes (board design) | yes | (c) balance of the retained masks; (d) suite(f) with stake(lost) ≤ 1/A^100 |
| 5.16 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer (a)–(d), with ∃ and ∀ in (c), and the quotation (e) |
| 5.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | (b) res: 0 off the moderate elements; on them additive, multiplicative, monotone; res(val z) = z |
| 5.16 | SamplingFromExpandingNets §1.3 | yes (open head) | yes | (a) beats, locking, stability; (b) screens; (c) readers with states ≤ P, length ≤ P, precision 1/P |
| 5.16 | SamplingFromExpandingNets §1.4 | yes (open head) | yes | (a) rigs with lock, plus, phase, momentum at 1/M; (b) lasers with coverage, reads, loss |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | (b) elements of ⊓ and ⊔; (c) modularity, and U ≤ V with dim V ≤ dim U gives U = V |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (board design) | yes | (a) subobjects as objects, injective inclusion with range U, corestriction |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (board design) | yes | hyperfinite products with eval and single |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (board design) | yes | copi with copi(f)∘single_i = f_i; maps out of a product agreeing after every single are equal |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (board design) | yes | (d) dim Π = Σ dim for small I |
| 5.17 | SamplingFromExpandingNets §1.5 | yes (open head) | yes | plays, choirs, run_k, menus; (c) solving with res(m)·h + b·dim X + ε, res m ≤ b² |
| 5.18 | HyperfiniteLengthCategories 3.8 | yes (board design) | yes | testable types and their closure |
| 5.18 | HyperfiniteLengthCategories 4.10 | yes (board design) | yes | (b) internal maps are legal; (c) a legal map on a testable type is internal |
| 5.18 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | yes | ≼_g, ≺_g and ≤ₐ_g (max(x − y, 0) ≺_g 1) with their laws |
| 5.18 | HyperfiniteLengthCategoriesPartII 2.7 | yes (board design) | yes | (b) residues of legal moderate families are legal; (c) sums and products legal; (d) small types |
| 5.18 | HyperfiniteLengthCategoriesPartII 3.8 | yes (board design) | yes | (e) extrema on nonempty testable types; (f) legal selections |
| 5.18 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes | (a) [n] small for moderate n; (b) Σ_s c = res(card s)·c and f(i) ≤ Σ f for f ≥ 0; (d) avg on nonempty testable types, exchange of averages |
| 5.18 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | (a) maps form an abelian group; (b) range and kernel by elements; (c) rank–nullity on every subobject |
| 5.18 | HyperfiniteLengthCategoriesPartIII 5.18 | yes (board design) | yes | (c) telescoping of legal families of maps over internal predicates |
| 5.18 | SamplingFromExpandingNets §1.5 | yes (open head) | yes | plays, choirs, run_k, menus; (c) solving with res(m)·h + b·dim X + ε, res m ≤ b² |
| 5.18 | SamplingFromExpandingNets §1.6 | yes (open head) | yes | (c) Port: 2^50 ≤ h ≤ q, 2^40·s ≤ h, expansion at res q with constant 100 |
| 5.18 | SamplingFromExpandingNets §1.7 | yes (open head) | yes | (a) Sampling with the hypotheses 5.18(e) supplies; (b) phase and echo; (c) Synchrony |
| 5.18 | SamplingFromExpandingNets §4.21 | yes (open head) | yes | Synchrony(c, C) for every clock and length category |
| 6.19 | ObstructionToMixing §1.6 | yes (open head) | yes | signal = (log 2)³/(2·N^40), count |
| 6.19 | ObstructionToMixing §2.8 | yes (open head) | yes | boards, pending, push; (a) pushes commute, a push along i keeps j ≠ i pending with its glyph |
| 6.19 | ObstructionToMixing §2.9 | yes (open head) | yes | skeleton, pack, the twelve clauses of a cube, each matched with 6.19 |
| 6.19 | ObstructionToMixing §2.12 | yes (open head) | yes | (c) no cube, for every scale, signature, category, object and internal stage |
| 6.19 | ObstructionToMixing §5.24 | yes (open head) | yes | blocks, steps, id, slide; #steps ≤ A³; pushing j ≠ i keeps block(·, i) |
| 6.19 | ObstructionToMixing §5.27 | yes (open head) | yes | mix, Link, diamonds; (a), (b), (c) pass(x) = pass(y) iff the wipes agree, (d) every medium |
| 6.19 | ObstructionToMixingPartII 4.16 | yes (board design) | yes | stake = sh/(2·#shares), stake(all) = 1/2, coin, streak = coin·signal, 1/A³ ≤ coin ≤ 1 |
| 6.19 | ObstructionToMixingPartII 4.19 | yes (board design) | yes | the three stake estimates, with streak·N², streak/N and count |
| 6.19 | ObstructionToMixingPartII 4.20 | yes (board design) | yes | clip, input, output, head, ret_x, ret_z, lost; (a) stake(clip) = stake(scene)·k/n, (b) ≤ A/rows, (c) + 1/A^30 |
| 6.19 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer (a)–(d), with ∃ and ∀ in (c), and the quotation (e) |
| 6.19 | HyperfiniteLengthCategoriesPartII 1.2 | yes (board design) | yes | (d) moderate and tiny, closed under products and natural powers; of(x) ≤ G iff x moderate at G |
| 6.19 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | (b) res: 0 off the moderate elements; on them additive, multiplicative, monotone; res(val z) = z |
| 6.19 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | (a) maps form an abelian group; (b) range and kernel by elements; (c) rank–nullity on every subobject |
| 6.19 | SamplingFromExpandingNets §1.6 | yes (open head) | yes | (c) Port: 2^50 ≤ h ≤ q, 2^40·s ≤ h, expansion at res q with constant 100 |
| 6.19 | SamplingFromExpandingNets §1.7 | yes (open head) | yes | (a) Sampling with the hypotheses 5.18(e) supplies; (b) phase and echo; (c) Synchrony |
| 6.20 | ObstructionToMixing §1.1 | yes (open head) | yes | stage: n a power of two ≥ 2^40, (n^500)^10000 ≤ L ≤ e^n, 1 ≤ half ≤ L; envelope d = q^200, s = exp(−q^40), zmin = e^L, M = exp(L^20), ε = exp(−L^30) |
| 6.20 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer (a)–(d), with ∃ and ∀ in (c), and the quotation (e) |
| 6.20 | HyperfiniteLengthCategories 3.6 | yes (board design) | yes | (c) internally finite, |A|ₕ, [n]; (e) std(n) < idx |
| 6.20 | HyperfiniteLengthCategories 3.7 | yes (board design) | yes | hyper arithmetic; heading opened only in this pass |
| 6.20 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | yes | ≼_g, ≺_g and ≤ₐ_g (max(x − y, 0) ≺_g 1) with their laws |
| 6.20 | HyperfiniteLengthCategoriesPartII 1.2 | yes (board design) | yes | (d) moderate and tiny, closed under products and natural powers; of(x) ≤ G iff x moderate at G |
| 6.20 | HyperfiniteLengthCategoriesPartII 5.14 | yes (board design) | yes | (b) Qbits, Q; (c) horizon with c = 57/100000; (e) Ejbits, Ej, EjS, 1 ≺_(Ej_i) Ej_j for i < j; (f) internal permutations |
| 6.20 | SamplingFromExpandingNets §1.1 | yes (open head) | yes | clock: 1 ≺ g ≤ L, 2^(L·g³) moderate, 2^(q^10) ≤ horizonN; fast: 2^((L·g)²) moderate; (a) |
| 6.21 | ObstructionToMixingPartII 1.1 | yes (board design) | yes | actions with the laws 4.11 uses, legal scalar and gate; the composite law post∘pre in its API |
| 6.21 | ObstructionToMixingPartII 2.10 | yes (board design) | yes | pitches, flashes, cables, bricks, η, o, hop; (a) level(t) = level(s) + hop, |η| ≤ 1; (c) Fits(e(p), stock(p)) |
| 6.21 | SimultaneousArithmeticRealization 1.1 | no text readable | not checkable | environments, validity, cells, bricks, cones, stocks, Fits; id and subject as in the Conventions of SimultaneousArithmeticRealizationPartII at its open head |
| 6.21 | SimultaneousArithmeticRealization 1.2 | no text readable | not checkable | tables target first, scalars, mul, post, pre, Missing, Vote, Square, Ready; id and subject as in the Conventions of SimultaneousArithmeticRealizationPartII at its open head |
| 6.21 | ActivationOfProjectedProductsPartII §4.14 | yes (open head) | yes | (a) activation problems, (c) matrix certificates and activation at (M, c), (e) knots with cover and separation |
| 6.21 | HyperfiniteLengthCategories 2.4 | yes (board design) | yes | internal types; heading opened only in this pass |
| 6.21 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer (a)–(d), with ∃ and ∀ in (c), and the quotation (e) |
| 6.21 | HyperfiniteLengthCategoriesPartII 1.2 | yes (board design) | yes | (d) moderate and tiny, closed under products and natural powers; of(x) ≤ G iff x moderate at G |
| 6.21 | HyperfiniteLengthCategoriesPartII 5.14 | yes (board design) | yes | (b) Qbits, Q; (c) horizon with c = 57/100000; (e) Ejbits, Ej, EjS, 1 ≺_(Ej_i) Ej_j for i < j; (f) internal permutations |
| 6.21 | HyperfiniteLengthCategoriesPartIII 1.2 | yes (board design) | yes | signatures at G |
| 6.21 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes | length categories at a scale, with (RN) and legality |
| 6.21 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | (b) elements of ⊓ and ⊔; (c) modularity, and U ≤ V with dim V ≤ dim U gives U = V |
| 6.21 | SamplingFromExpandingNets §1.1 | yes (open head) | yes | clock: 1 ≺ g ≤ L, 2^(L·g³) moderate, 2^(q^10) ≤ horizonN; fast: 2^((L·g)²) moderate; (a) |
| 6.21 | SamplingFromExpandingNets §1.6 | yes (open head) | yes | (c) Port: 2^50 ≤ h ≤ q, 2^40·s ≤ h, expansion at res q with constant 100 |
| 6.21 | SamplingFromExpandingNets §1.7 | yes (open head) | yes | (a) Sampling with the hypotheses 5.18(e) supplies; (b) phase and echo; (c) Synchrony |
| 6.21 | SamplingFromExpandingNetsPartII §4.19 | yes (open head) | yes | (b) Sampling(c, V) for every scale, signature, category, clock and object |

### Dependency and section checks

The dependency check printed:

```
depcheck: 156 roadmaps, 816 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line; this roadmap is last in the merge order, after SamplingFromExpandingNetsPartII. The section check printed:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ObstructionToMixing (#9253 at f5caab5); ActivationOfProjectedProductsPartII (#8982 at 63c359e); SamplingFromExpandingNets (#9158 at 095dbb5); SamplingFromExpandingNetsPartII (#9109 at e04776a)
sections: 0 finding(s) against cd39e1a767dd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

I also compared, for each of the 23 sections with a Needs line, the set of supplier citations on that line with the set in its sentence of the layer's Dependencies paragraph: they are equal in all 23.

### Ownership and duplication

0.23 and 0.24 are the two planned statements, recorded as sections of this roadmap with the sentence saying where each belongs; their owners by subject are not on main, so no unit is added to another roadmap and the pull request changes only this folder. I searched the roadmaps on main and the open heads for idempotent endomorphisms and for proportionality to internal size or cardinality: the hits are idempotents of finite free modules and of tensor decompositions, none in a length category at a scale. HyperfiniteLengthCategoriesPartIII §3.13(c) has the endomorphism ring and no calculus of idempotents; HyperfiniteLengthCategoriesPartII §§4.12–4.13 have sums and telescoping and no proportionality; ObstructionToMixingPartII §4.18 has the finite exchange and advance of baskets, which 4.13(d) transfers. Library names opened at the pin: `Int.ediv_emod_unique''` (Mathlib/Data/Int/Lemmas.lean), `Int.negOnePow_add` (Mathlib/Algebra/Ring/NegOnePow.lean), `Finset.exists_subset_card_eq` (Mathlib/Data/Finset/Card.lean, n ≤ #s gives a subset of size n), `Fintype.equivOfCardEq` (Mathlib/Data/Fintype/EquivFin.lean), `LinearMap.IsIdempotentElem.isCompl` (Mathlib/LinearAlgebra/Projection.lean), `Hyperreal` (Mathlib/Analysis/Real/Hyperreal.lean).

### Sources

OAI26TSF, printed pages equal to the positions (running head of p. 339 read): §8.1 (p. 167, e_j = exp((log d)^j)); Theorem 11.23 (p. 315) and Theorem 11.24 (p. 316), with their titles; §12.1.1 (p. 328); Theorem 12.3 (p. 329); Theorem 12.9 (pp. 338–339); Lemma 12.12 (p. 340); §12.4.2 (p. 341); "Lengths of repeated copies" (p. 345); "One matrix for all occurrences of a bit" (p. 346); "Commutativity of the completion maps" (p. 347). OAI26lib: Geo/Relative.lean has Live.track with the fields dial, rate, turn and tolerance, NeedsSampling, relative, and a console built with the fields hostAction, live, length and odd, as the Locators lines of 4.11, 6.20 and 6.21 say.

### Policy

No pull-request number, process narrative, machine path, `lemma`, `set_option` or algorithm in the README or the Lean file; every section has a Locators line or says that it is written here; layers are named by their mathematics; the additions record holds the two sections of this roadmap and no unit file; no gap remains.

Filed text: 22 sections compared, with the scope, status, notation and "Owned elsewhere" paragraphs and the end goal (board issue 41708); departures: none. The statuses are carried as filed (every statement of 1.1–6.21 proved in the collection's Lean development; the veto conditional on activity alone). §13(c) is 4.13(c), beside the added 4.13(d) and with its route carried through 0.24; §19(c) is carried with gap(19) + gap(30) ≤ toll stated first; the citations follow the suppliers' ids by layer. The filed range §§9–12 of HyperfiniteLengthCategories for legal families is carried as its §§4.9–4.11; its §4.12 (packing, quantifiers and selection) is used by no route here, the one selection (5.18(a)) being cited to HyperfiniteLengthCategoriesPartII §3.8(f) as filed.

## Beyond the filed text

0.23 and 0.24 (general forms of the instances in §§12–13 of the filed text), 4.13(d), the Checks, the Conventions (medium, notation, witnesses), the printed pages of the manuscript in 6.22, the supplier contracts and the consumers. Each was reviewed above.

## Not verifiable

- SimultaneousArithmeticRealization §§1.1, 1.2 and 1.6 (13 Needs items): the roadmap is not on main, not an open pull request, not in the merge order, and the board holds its filed text and reviews of a design but no design. What I could check: SimultaneousArithmeticRealizationPartII, at its open head, lists the same ids with the same subjects in its Conventions (§1.1 environments and cells, §1.2 tables, scalars, Missing, Vote, Square and Ready, §1.6 pins and shares), and ObstructionToMixing §0.28(a) states validity of an environment with the two clauses the Check of 1.5 uses.
- ObstructionToMixingPartII and the three HyperfiniteLengthCategories roadmaps are designs; a package may still renumber or restate them. HyperfiniteLengthCategories §§2.4, 3.7 and 4.9 were opened at their headings only in this pass.
- OAI26lib beyond Geo/Relative.lean: the other files the Locators lines name were not among the texts I had, so their declaration names, and the sentence that every statement of 1.1–6.21 has a closed term at its locator, were not checked file by file. The status is the filed one.
- The numerical side conditions of the T2 routes (1.4(ii), 1.5(b), 2.6(c)), which the README says are the library's.
- Ownership against open pull requests was checked by a search of the open heads for the two objects of Layer 0, and through the overlap lists for the rest.

## Source issues

- none

## For the human reviewers

- **Not tested.** OAI26lib carries all 23 Locators lines; only Geo/Relative.lean of it was readable here, so wording and arrangement were not compared with its other files.
- **Supplier without a text.** SimultaneousArithmeticRealization, cited by 13 Needs items, is absent from the merge order and has no accepted design on the board; its ids were corroborated only through SimultaneousArithmeticRealizationPartII's Conventions.
- **Licence.** Both sources are unrefereed texts of openai/math at commit 25d68c0 under Apache-2.0 with an unfilled copyright line (sources.toml); the roadmap quotes neither.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a8eecc22ed966ffdb7968bbb1a658162dd108ea9", "job": "RT-ObstructionToMixingPartIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x72"} -->
