<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46471#issuecomment-8094302049 -->
Red team round 1 pass a (claude) of 707882f

Verdict: needs_changes

**Source independence:** 9 passages compared with 2 sources (OAI26TSF at Theorem 12.9, §12.1.1, Lemma 12.12 and the paragraphs "Lengths of repeated copies" and "One matrix for all occurrences of a bit"; OAI26lib at the docstrings and declarations of Geo/Goal, Geo/Env, Geo/Attic and Geo/Relative), none shared beyond noun phrases of at most seven words that are terms of the theorem (N01); largest share OAI26lib, all 23 Locators lines against 22 page citations of OAI26TSF; contents compared with OAI26TSF §§12.3–12.4.2: independent (the manuscript is compared in 6.22 only, and no layer follows its sections). The file list of the library's Geo folder was not opened, and four of its 47 cited files were read in this pass.

**Research link:** The veto (6.21) is the formal library's form of Theorem 12.9, "Obstruction to mixing", of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*; that collection's assemblies for zeros of elliptic L-functions, rank and finiteness of Ш take its goal as a hypothesis. Rests on the README Summary and OAI26TSF pp. 338–339.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the test of published mathematics: both sources are unrefereed texts of the OpenAI collection, whose library declares the veto, the block and the lengths of seats. Field: number theory. Personal mathematics: no author matches. Fit: nothing is statable at the pins.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The sections of ObstructionToMixing are cited on the Needs lines without the section sign, although that roadmap is now readable, so the supplier edges to it are not read

   The project schedules work and builds the merge order from the Needs lines and the Dependencies paragraphs. Twelve Needs lines (those of 1.2, 1.4, 1.5, 2.6, 2.7, 3.8, 3.9, 3.10, 5.14, 5.16, 6.19 and 6.20; lines 190, 241, 268, 306, 331, 367, 398, 428, 560, 616, 718 and 749) and the Dependencies paragraphs of Layers 1, 2, 3, 5 and 6 (lines 285, 348, 445, 691 and 815) write `ObstructionToMixing 5.24`, `ObstructionToMixing 1.1` and so on, seventy-six citations in all, as the Conventions bullet "Citing the suppliers" (line 32) announces. The section check does not read a bare id as a citation of that roadmap, and two of them, `ObstructionToMixing 1.1` on the Needs lines of 5.14 and 6.20, carry the number of this roadmap's own section 1.1 (phase shifts), so that a reader of the line alone cannot tell which is meant.

   Re-raised: N03 (of the first design repair, answered "not actionable in this package: the sign waits for the suppliers to reach main"). The reason has ceased to hold for one of the six suppliers it covered, as follows.

   An earlier round left this form in place because a signed citation of a roadmap with no readable text was refused. That reason no longer holds for this supplier: ObstructionToMixing is now an open pull request that adds the roadmap, with the same section ids 1.1–5.27 (and 0.28, 0.29, 2.30) as the text the citations were checked against. I ran the section check on the README as it stands and on a copy in which only the citations of ObstructionToMixing take the sign (`ObstructionToMixing §5.24`): the first run reads three suppliers (ActivationOfProjectedProductsPartII, SamplingFromExpandingNets, SamplingFromExpandingNetsPartII) and does not read ObstructionToMixing; the second reads four, ObstructionToMixing among them, and reports 0 findings. The same change applied to HyperfiniteLengthCategoriesPartII is refused ("no roadmap has that name"), so the other five suppliers of the bullet must stay as they are.

   The smallest change: write `ObstructionToMixing §<id>` in the seventy-six places, one id per item as now, and move ObstructionToMixing in the Conventions bullet (line 32) from the list of roadmaps cited by bare id to the sentence that names SamplingFromExpandingNets, SamplingFromExpandingNetsPartII and ActivationOfProjectedProductsPartII as cited with the section sign everywhere; the example of that bullet would then be a section of another supplier, for instance `ObstructionToMixingPartII 2.8`.

**Summary.** One finding, and it is a matter of one sign in seventeen lines: ObstructionToMixing has become readable as an open pull request, and its sections are still cited on the Needs lines without the section sign, so those supplier edges are not read (R01). Everything else I recomputed holds: the two general sections written here (0.23, 0.24), the lengths of seats at every length (4.13(d)), every exponent and constant of Layers 5 and 6, all 185 supplier citations of the Needs lines, the manuscript locators, and the filed text section by section. Three small corrections and one format note, none blocking. Five of the nine suppliers have no package yet and were read as designs (see Not verifiable).

Source independence: 9 passages compared with 2 sources (OAI26TSF at Theorem 12.9, §12.1.1, Lemma 12.12 and the paragraphs "Lengths of repeated copies" and "One matrix for all occurrences of a bit"; OAI26lib at the docstrings and declarations of Geo/Goal, Geo/Env, Geo/Attic and Geo/Relative), none shared beyond noun phrases of at most seven words that are terms of the theorem (N01); largest share OAI26lib, all 23 Locators lines against 22 page citations of OAI26TSF; contents compared with OAI26TSF §§12.3–12.4.2: independent (the manuscript is compared in 6.22 only, and no layer follows its sections). The file list of the library's Geo folder was not opened, and four of its 47 cited files were read in this pass.

Research link: The veto (6.21) is the formal library's form of Theorem 12.9, "Obstruction to mixing", of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*; that collection's assemblies for zeros of elliptic L-functions, rank and finiteness of Ш take its goal as a hypothesis. Rests on the README Summary and OAI26TSF pp. 338–339.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the test of published mathematics: both sources are unrefereed texts of the OpenAI collection, whose library declares the veto, the block and the lengths of seats. Field: number theory. Personal mathematics: no author matches. Fit: nothing is statable at the pins.

## C01 — The supplier contract for HyperfiniteLengthCategories §2.5 names "internal choice", which that section does not state

The contract line (line 913) lists "internal choice" among what §2.5 provides, and the route of 0.24 ("A bounded progression", line 120) says "transfer of choice gives an internal sequence". §2.5 of that roadmap states transfer for the connectives and the quantifiers and the quotation (its clauses (a)–(e)); it has no clause on choice, and an implementer who looks for one finds nothing. What the route uses is transfer itself, applied to the ordinary statement that a relation with a successor for every element has a sequence from any start. Saying that in the contract line and in the route ("transfer of the existence of a sequence t_0 = s with Advance(s, t_i, t_(i+1)), for finite sets") would point at what §2.5 does state.

## C02 — The Checks "One column" of 3.9 and 5.17 instantiate cols = 1, which no stage has

Both Checks (lines 407 and 650) read their clause at cols = 1 as if it were a case of the palette. By ObstructionToMixing §3.15, cols = ⌊β·rows⌋ with β ≥ 1/8 and rows = A^64, so cols ≥ ⌊A^64/8⌋ for every stage, and for every internal stage by transfer. The computations are right as readings of the formulas (stake(clip(u, k)) is linear in k, and res(1) = 1), so nothing stated is false; a reader is only misled about what is being tested. Either say that the case is formal, or test the clause on values that occur: for 3.9(c), stake(head)/stake(input) = good/C = cols by the stake of a clip.

## C03 — β ≤ 1 is cited to ObstructionToMixing §3.15, which states β ≤ α; α ≤ 1 is its §3.13(a)

The Check "β is a fraction" of 2.7 (line 340), the route of 5.14(a) ("cols ≤ β·rows ≤ rows", line 556) and the route of 5.16(d) ("1/8 ≤ rate(f) ≤ 1", line 614) give §3.15 for the upper bound. §3.15 there proves 1/8 ≤ β ≤ α; the bound 1/4 ≤ α ≤ 1 is in §3.13(a). The supplier contract covers it (it lists §§3.13–3.15 together), but the Needs lines of 5.14 and 5.16 do not name 3.13. Citing §3.13(a) beside §3.15 in the three places, and adding `ObstructionToMixing §3.13` to those two Needs lines, would make the bound traceable.

## N01 — Two phrases of 6.22 still run with the manuscript

In the account of §12.1.1 (line 795), "the internally finite sets of log size" and "together with the empty set" are the manuscript's words (OAI26TSF lines 16334–16336, seven and five words). Both are terms of the definition and I do not count them as copying; "its index sets are empty or internally finite of log size at most d^(0.00002 + o(1))" would be further from the source.

## Verified sound

Counts: 0 declarations of `Suggested.lean` read (the file declares nothing; its module docstring read whole); 24 sections read whole (0.23, 0.24, 1.1–6.22), with their 76 lettered clauses under Prove and Theorem and their 57 Checks (those with numbers recomputed, table below); 185 supplier citations of the Needs lines resolved (table below); 12 printed pages of OAI26TSF verified against the statements cited to them; 4 files of OAI26lib opened and their declaration names matched; 8 Mathlib and core names opened at the pin.

### Headline theorems and `Suggested.lean`

The README's headlines are the veto (6.21), the block (6.19(f)) and the lengths of seats (4.13(c)–(d), with 0.24 behind them). None is statable at the pins: I searched the pinned Tau Ceti for length categories, internal types, hyperfinite sets and transfer and found none, and Mathlib's `Hyperreal` (Mathlib/Analysis/Real/Hyperreal.lean, `Germ (hyperfilter ℕ) ℝ`) carries no internal types, scales or residue fields. The module docstring names each headline and what it lacks, states nothing in its place, has no `set_option`, no sorry'd data and no padding. The statement of the veto in the docstring agrees with 6.21 and with the library (`Active`, `Veto`, `Can`, `Goal` in Geo/Goal.lean; `Large` and `env` in Geo/Env.lean; `NeedsSampling` and `relative` in Geo/Relative.lean): dim V = 1, ker(id + id) = ⊥, EjS_2 ≤ G, tolerance 1/L, and the failure of Port(clock_G, V). The elaborated-signature comparison has nothing to compare, the file having no declaration.

### Adversarial pass

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 0.23(a) | e = id, e = 0; e(a, b) = (a, 0) on ℚ² | range ⊤, ker ⊥; range ⊥, ker ⊤; dims 1 + 1 = 2; range(id − e) = ℚ·(0, 1) = ker e | holds |
| 0.23(b) and its Check | e(a, b) = (a, 0), f(a, b) = (a, a) | e∘f = e, f∘e = f; range(e∘f) = ℚ·(1, 0); range e ⊓ range f = 0 | Check right; commutation needed |
| 0.23(c) and its Check | e(a, b) = (a, 0), f(a, b) = (0, a + b) | e∘f = 0, f∘e(a, b) = (0, a); (e + f)²(1, 0) = (1, 2) ≠ (1, 1) | Check right |
| 0.24 | A empty; A = [2] with μ = [0 ∈ s]; μ = res(density)·x; \|A\|ₕ not moderate | 0 = 0; μ({1}) = 0 against 1/2; additive and invariant; μ({a}) = res(1/\|A\|ₕ)·μ(A) = 0 | holds; invariance needed |
| 0.24 route, advance | case \|s\| ≤ \|A∖t\|; the other case | δ(u) = δ(t) + δ(s); δ(u) = δ(s) − δ(v), δ(v) = δ(A∖t) = −δ(t) | both give δ(u) − δ(t) = δ(s) |
| 0.24 route, progression | n with res(n) ≥ 4b/\|c\| + 1 | res(n)·\|c\| ≥ 4b + \|c\| > 4b ≥ \|F(n) − F(0)\| | contradiction as claimed |
| 1.1(a) | half = 1; half = 2; a = half; a = 2·half·a′ | spin 0, twist (−1)^a; spin_1(1) = 0, twist_1(1) = −1; carry 1; carry 2a′ | holds |
| 1.1 Check, floor | half = 2, a = −1, b = 1, x = 1 | twist_0(1) = 1 = (−1)·(−1); truncation gives 1·(−1) | Check right |
| 1.1 Check, shift law | half = 3, w = 1, a = 1, x = 2, y = 0 | turn(1, 2, 0) = −1; turn(2, 2, 1) = (−1)^⌊4/3⌋ = −1; twist_1(0)·(−1) = −1 | Check right |
| 1.3(a), (b) | half = 2, a = 1, jump 0, ph x = ph z = 1 | pre entry = 1·twist_1(0) = 1 = turn(1, 0, 1); mul(rotor_a, rotor_b) entry twist_a(spin_b)·twist_b = twist_(a+b) | holds; source-phase twist |
| 1.4 | diamond (f, g, f′, g′) against ObstructionToMixing §5.27; table 0 | G = table(r, f) and G′ = table(r′, g) act first; jumps read at endpoints by read∘write = id and commutation of compatible blocks; Vote with c = 0 | consistent with Square(F, G, F′, G′) of the supplier |
| 1.5 Check, strip | a = 1 + ε/s, c = M², w = 1/M | \|x − c\| = w/2 + (ε/s)(M² + w/2) ≤ w/2 + 2·M^(−7); with s for ε/s: ≥ s·M² | Check right |
| 2.6 Checks | P false, P true; normY sign | 0 and ν^d members; (hop − d + a + d − level_t)/total = (a − level_s)/total; wrong sign gives a + 2d − level_s − 2·hop | Checks right |
| 2.7(a) and Check | κ = half; κ = 2·half·a | turn(half, u, v) = −turn(0, u, v); turn(4, 0, 0) = 1 at half = 2; bare entries are 0 or 1, as Ready requires entries ≥ 0 | holds |
| 3.8 | w = 3, k = 7, m = 3; w = 0; i = 5, j = 0, read = 6 | ⌊7/3⌋ = 2, 9 ≤ 9; empty band, 0 ≤ 0; key = 1, truncated form 6 | Checks right |
| 3.9(a), (c) | C = 2, R = 3, column 3, row 6 | λ(2, 1), remainders (1, 0); stake(head)/stake(input) = good/C = cols | holds (C02 on cols = 1) |
| 3.10(d) | i < pack | targets [i(I − good), (i + 1)(I − good)) ⊆ [0, I) by pack·(I − good) ≤ I; disjoint | holds |
| 4.12(b) | P = Q = all, dim V = 1; arbitrary P, Q | 1 against 2; view(P ∨ Q) = view(P) ⊔ view(Q ∧ ¬P) squeezed between the two sides | holds |
| 4.13(d) | m = all; m = ∅; dim V = 2 | dim V/2 = dim V·res(1/2); 0; store length 2·res(stake) | holds; (c) is dim V = 1 |
| 4.13(d) route | walk edges, both directions | hub → stage and stage → hub of one node (ObstructionToMixingPartII §3.15), so the two views have equal dim; μ(all) = dim V/2; density = \|b\|/(2·\|shares\|) | holds |
| 5.14(a) | exponents | 128·500 = 64000; ·64 = 4096000; ·3 = 192000; ·4000 = 256000000; ·400 = 25600000; 128·200 = 25600 | as stated |
| 5.16 | gaps | gap(62) = d_c^(−3968000), gap(99) = d_c^(−6336000); stake(input) ≤ A^(1 − 64) = A^(−63); loss term ≤ gap(100) + 0 | as stated |
| 5.17(a) | rank of the harness | res(cols)·res(stake(input)) = res(stake(head)) = dim head, both factors moderate | holds |
| 5.18(a) | arithmetic | gap(35) + gap(29) + gap(50) ≤ 3·gap(29) ≤ gap(25) as res(Abar)^4 ≥ 3; b² = res(Abar)^66 ≥ res(Rows) | holds; matches the solving bound res(m)·h + b·dim X + ε |
| 5.18(c) | margin | gap(24) − gap(25) = gap(25)(res(Abar) − 1) ≥ gap(25) = d_c^(−1600000), and 1 ≼_(d_c) gap(25) | holds |
| 5.18(d), (e) | J one point; Steps | F ≤ res(\|I\|)·γ weaker than F ≤ γ; res(\|Steps\|)·gap(24) ≤ gap(21) ≤ gap(19) | holds |
| 6.19(a), (c) | constants | 0.1665·N^(−1540) ≥ N^(−2500) = A^(−5) for N ≥ 2^40; toll ≥ N^(−2700) ≥ N^(−9500) + N^(−15000) | holds |
| 6.19(d), (e) | the twelve clauses of a cube | read(i)∘toss(i, 0) = proj(tail) = clip; disjoint targets give 0; store ⊓ ker clip ≤ head; signal/pop^200 = toll | each clause of ObstructionToMixing §2.9 met |
| 6.20(a) | exponents | 2^(K′ − 20)·2^20 = Qbits_K; 128 = 2^7, so 2^(K′ − 13), K′ = idx^(K+1) | holds |
| 6.20(b) | clock conditions of SamplingFromExpandingNets §1.1 | idx ≤ bit; bit·idx³ ≤ Qbits_K²; 11/1048576 < 57/100000; (bit·idx)² ≤ Qbits_K³ | clock and fast |
| 6.20(d), (e) | stage conditions | 128·500·10000 = 640000000 ≤ 611·2^20 = 640679936 (610·2^20 = 639631360); exp(−2·N0^40) ≤ 1/(2·exp N0) ≤ 1/N_c ≤ 1/M_c | holds |
| 6.21 Check, length 2 | dim V = 2 | \|2·stake − prize\| ≥ prize − 2·mist·N² > mist·N² ≈ 0.17·prize·N^(−38) | (rough) fails, as the Check says |

### Supplier citations of the Needs lines

Each id was opened in the supplier named, in the text the "found" column gives; the clause letters are those I read. The citations of ObstructionToMixing are right in content and wrong in form (R01).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.23 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | length categories at a scale |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | (b) elements of ⊓ and ⊔, (c) modularity and U ≤ V with dim V ≤ dim U gives U = V |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | (a) maps form an abelian group, (b) range and kernel by elements, (c) rank–nullity |
| 0.23 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | yes | (a) injective iff ker = ⊥, dim f(U) = dim U |
| 0.24 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer (a)–(d) and the quotation (e); no clause named internal choice (C01) |
| 0.24 | HyperfiniteLengthCategories 3.6 | board design | yes | (c) internally finite, (e) std(n) < idx |
| 0.24 | HyperfiniteLengthCategories 3.7 | board design | yes | hyper arithmetic, floors and ceilings, exp and log |
| 0.24 | HyperfiniteLengthCategories 4.9 | board design | yes | spaces, laws, legal elements |
| 0.24 | HyperfiniteLengthCategories 4.10 | board design | yes | (c) a legal map on a testable type is internal |
| 0.24 | HyperfiniteLengthCategories 4.11 | board design | yes | closure rules of legality |
| 0.24 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (d) moderate and tiny, closure under powers |
| 0.24 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | (b) res: 0 off the moderate elements, additive, multiplicative, monotone on them |
| 0.24 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | (b) lifts, (c) sums and products legal, (d) small types |
| 0.24 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | (a) [n] small for moderate n, (b) Σ_s c = res(card s)·c, f(i) ≤ Σ f for f ≥ 0 |
| 0.24 | HyperfiniteLengthCategoriesPartII 4.13 | board design | yes | (e) telescoping for legal f on ℕˢ and small [n] |
| 0.24 | HyperfiniteLengthCategoriesPartII 5.14 | board design | yes | (b) Qbits, Q; (c) horizon with c = 57/100000; (e) Ejbits, Ej, EjS; (f) internal permutations |
| 1.2 | ObstructionToMixing 5.24 | open pull request head | yes | blocks, steps, id, slides, #steps ≤ A³ |
| 1.2 | ObstructionToMixing 5.26 | open pull request head | yes | media axioms, wipe, On, cylinders; (a) chosen medium, (c) source I / target 2I, (e) |
| 1.2 | ObstructionToMixing 5.27 | open pull request head | yes | mix, Link, diamonds; (a), (b), (c) pass and wipe, (d) |
| 1.2 | ObstructionToMixingPartII 2.8 | board design | yes | layers, nodes, shares, forks, batches, slots, ν, level, total, width |
| 1.2 | ObstructionToMixingPartII 2.9 | board design | yes | cells; (a) paint(t) = paint(s) + stripe(i); (b) Apart boxes, covering |
| 1.2 | ObstructionToMixingPartII 2.10 | board design | yes | flashes, cables, bricks, η, o, hop; (a) level(t) = level(s) + hop, |η| ≤ 1; (c) Fits |
| 1.2 | SimultaneousArithmeticRealization 1.2 | board design (not yet accepted) | yes | tables target first, scalars (0 is one), mul, post, pre, Missing, Vote, Square, Ready |
| 1.3 | ObstructionToMixingPartII 2.8 | board design | yes | layers, nodes, shares, forks, batches, slots, ν, level, total, width |
| 1.3 | ObstructionToMixingPartII 2.9 | board design | yes | cells; (a) paint(t) = paint(s) + stripe(i); (b) Apart boxes, covering |
| 1.3 | ObstructionToMixingPartII 2.10 | board design | yes | flashes, cables, bricks, η, o, hop; (a) level(t) = level(s) + hop, |η| ≤ 1; (c) Fits |
| 1.3 | ObstructionToMixingPartII 3.13 | board design | yes | masks and share counts |
| 1.3 | ObstructionToMixingPartII 3.14 | board design | yes | Seat, parades, Ready(1/L, table_out), equal to the star on Seat(X) |
| 1.3 | ObstructionToMixingPartII 4.20 | board design | yes | clips, input, output, head, ret_x, ret_z, lost; (a), (b) ≤ A/rows, (c) + 1/A^30 |
| 1.3 | SimultaneousArithmeticRealization 1.2 | board design (not yet accepted) | yes | tables target first, scalars (0 is one), mul, post, pre, Missing, Vote, Square, Ready |
| 1.4 | ObstructionToMixing 5.26 | open pull request head | yes | media axioms, wipe, On, cylinders; (a) chosen medium, (c) source I / target 2I, (e) |
| 1.4 | ObstructionToMixing 5.27 | open pull request head | yes | mix, Link, diamonds; (a), (b), (c) pass and wipe, (d) |
| 1.4 | ObstructionToMixingPartII 2.8 | board design | yes | layers, nodes, shares, forks, batches, slots, ν, level, total, width |
| 1.4 | ObstructionToMixingPartII 2.9 | board design | yes | cells; (a) paint(t) = paint(s) + stripe(i); (b) Apart boxes, covering |
| 1.4 | ObstructionToMixingPartII 2.10 | board design | yes | flashes, cables, bricks, η, o, hop; (a) level(t) = level(s) + hop, |η| ≤ 1; (c) Fits |
| 1.4 | SimultaneousArithmeticRealization 1.1 | board design (not yet accepted) | yes | environments and validity (s^(−1000) ≤ zmin ≤ M, ε·M^10 ≤ 1), cells, bricks, cones, stocks, Fits |
| 1.4 | SimultaneousArithmeticRealization 1.2 | board design (not yet accepted) | yes | tables target first, scalars (0 is one), mul, post, pre, Missing, Vote, Square, Ready |
| 1.4 | SimultaneousArithmeticRealization 1.6 | board design (not yet accepted) | yes | (a) Locked from a bridge, (f) Pinned(brick, q) |
| 1.5 | ObstructionToMixing 4.21 | open pull request head | yes | precision = A^4000, stamps, boosted ≤ 5, scan with (a)–(c) |
| 1.5 | ObstructionToMixing 5.27 | open pull request head | yes | mix, Link, diamonds; (a), (b), (c) pass and wipe, (d) |
| 1.5 | ObstructionToMixingPartII 2.8 | board design | yes | layers, nodes, shares, forks, batches, slots, ν, level, total, width |
| 1.5 | ObstructionToMixingPartII 2.10 | board design | yes | flashes, cables, bricks, η, o, hop; (a) level(t) = level(s) + hop, |η| ≤ 1; (c) Fits |
| 1.5 | ObstructionToMixingPartII 4.17 | board design | yes | switches, op, rev, diag, restrict and the product identities |
| 1.5 | ObstructionToMixingPartII 4.20 | board design | yes | clips, input, output, head, ret_x, ret_z, lost; (a), (b) ≤ A/rows, (c) + 1/A^30 |
| 1.5 | SimultaneousArithmeticRealization 1.1 | board design (not yet accepted) | yes | environments and validity (s^(−1000) ≤ zmin ≤ M, ε·M^10 ≤ 1), cells, bricks, cones, stocks, Fits |
| 1.5 | SimultaneousArithmeticRealization 1.2 | board design (not yet accepted) | yes | tables target first, scalars (0 is one), mul, post, pre, Missing, Vote, Square, Ready |
| 1.5 | SimultaneousArithmeticRealization 1.6 | board design (not yet accepted) | yes | (a) Locked from a bridge, (f) Pinned(brick, q) |
| 2.6 | ObstructionToMixing 3.15 | open pull request head | yes | rows, pack, β, cols, R, C, good and the five inequalities used; α ≤ 1 is from its 3.13 |
| 2.6 | ObstructionToMixing 3.17 | open pull request head | yes | assign, tails; (c) injectivity and at most s^80000·I tails |
| 2.6 | ObstructionToMixing 3.18 | open pull request head | yes | designs, cx, cy, cz, keepX, Inside |
| 2.6 | ObstructionToMixing 4.19 | open pull request head | yes | (a) retention frequencies |
| 2.6 | ObstructionToMixing 4.22 | open pull request head | yes | (a) score identity, (c) selection |
| 2.6 | ObstructionToMixing 5.26 | open pull request head | yes | media axioms, wipe, On, cylinders; (a) chosen medium, (c) source I / target 2I, (e) |
| 2.6 | ObstructionToMixing 5.27 | open pull request head | yes | mix, Link, diamonds; (a), (b), (c) pass and wipe, (d) |
| 2.6 | ObstructionToMixingPartII 1.3 | board design | yes | pieces, good, split, panels and validity (cols, rows, room), packed |
| 2.6 | ObstructionToMixingPartII 1.4 | board design | yes | weight(X) = #X·c for constant payload |
| 2.6 | ObstructionToMixingPartII 2.8 | board design | yes | layers, nodes, shares, forks, batches, slots, ν, level, total, width |
| 2.6 | ObstructionToMixingPartII 2.9 | board design | yes | cells; (a) paint(t) = paint(s) + stripe(i); (b) Apart boxes, covering |
| 2.6 | ObstructionToMixingPartII 2.10 | board design | yes | flashes, cables, bricks, η, o, hop; (a) level(t) = level(s) + hop, |η| ≤ 1; (c) Fits |
| 2.6 | ObstructionToMixingPartII 4.20 | board design | yes | clips, input, output, head, ret_x, ret_z, lost; (a), (b) ≤ A/rows, (c) + 1/A^30 |
| 2.6 | ActivationOfProjectedProductsPartII §4.14 | open pull request head | yes | (a) activation problems, (c) matrix certificates and activation, (e) knots |
| 2.7 | ObstructionToMixing 3.18 | open pull request head | yes | designs, cx, cy, cz, keepX, Inside |
| 2.7 | ObstructionToMixing 4.20 | open pull request head | yes | suites, Regular, Covered |
| 2.7 | ObstructionToMixing 4.21 | open pull request head | yes | precision = A^4000, stamps, boosted ≤ 5, scan with (a)–(c) |
| 2.7 | ObstructionToMixingPartII 1.3 | board design | yes | pieces, good, split, panels and validity (cols, rows, room), packed |
| 2.7 | ObstructionToMixingPartII 3.14 | board design | yes | Seat, parades, Ready(1/L, table_out), equal to the star on Seat(X) |
| 2.7 | ObstructionToMixingPartII 4.17 | board design | yes | switches, op, rev, diag, restrict and the product identities |
| 2.7 | ObstructionToMixingPartII 4.20 | board design | yes | clips, input, output, head, ret_x, ret_z, lost; (a), (b) ≤ A/rows, (c) + 1/A^30 |
| 2.7 | ObstructionToMixingPartII 4.21 | board design | yes | (c) balance, (d) suite(f) with stake(lost) ≤ 1/A^100 |
| 2.7 | SimultaneousArithmeticRealization 1.2 | board design (not yet accepted) | yes | tables target first, scalars (0 is one), mul, post, pre, Missing, Vote, Square, Ready |
| 3.8 | ObstructionToMixing 5.26 | open pull request head | yes | media axioms, wipe, On, cylinders; (a) chosen medium, (c) source I / target 2I, (e) |
| 3.8 | ObstructionToMixingPartII 2.8 | board design | yes | layers, nodes, shares, forks, batches, slots, ν, level, total, width |
| 3.8 | ObstructionToMixingPartII 2.9 | board design | yes | cells; (a) paint(t) = paint(s) + stripe(i); (b) Apart boxes, covering |
| 3.8 | ObstructionToMixingPartII 4.17 | board design | yes | switches, op, rev, diag, restrict and the product identities |
| 3.9 | ObstructionToMixing 3.15 | open pull request head | yes | rows, pack, β, cols, R, C, good and the five inequalities used; α ≤ 1 is from its 3.13 |
| 3.9 | ObstructionToMixing 5.26 | open pull request head | yes | media axioms, wipe, On, cylinders; (a) chosen medium, (c) source I / target 2I, (e) |
| 3.9 | ObstructionToMixingPartII 4.16 | board design | yes | stake = sh/(2·#shares), stake(all) = 1/2, coin, streak = coin·signal, 1/A³ ≤ coin ≤ 1 |
| 3.9 | ObstructionToMixingPartII 4.17 | board design | yes | switches, op, rev, diag, restrict and the product identities |
| 3.9 | ObstructionToMixingPartII 4.20 | board design | yes | clips, input, output, head, ret_x, ret_z, lost; (a), (b) ≤ A/rows, (c) + 1/A^30 |
| 3.10 | ObstructionToMixing 2.8 | open pull request head | yes | boards, pending, push; (a) pushes commute and keep other hues pending |
| 3.10 | ObstructionToMixing 3.15 | open pull request head | yes | rows, pack, β, cols, R, C, good and the five inequalities used; α ≤ 1 is from its 3.13 |
| 3.10 | ObstructionToMixing 5.24 | open pull request head | yes | blocks, steps, id, slides, #steps ≤ A³ |
| 3.10 | ObstructionToMixing 5.26 | open pull request head | yes | media axioms, wipe, On, cylinders; (a) chosen medium, (c) source I / target 2I, (e) |
| 3.10 | ObstructionToMixingPartII 4.17 | board design | yes | switches, op, rev, diag, restrict and the product identities |
| 3.10 | ObstructionToMixingPartII 4.20 | board design | yes | clips, input, output, head, ret_x, ret_z, lost; (a), (b) ≤ A/rows, (c) + 1/A^30 |
| 4.11 | ObstructionToMixingPartII 1.1 | board design | yes | actions with the seven laws used by 4.11 |
| 4.11 | ObstructionToMixingPartII 2.10 | board design | yes | flashes, cables, bricks, η, o, hop; (a) level(t) = level(s) + hop, |η| ≤ 1; (c) Fits |
| 4.11 | SimultaneousArithmeticRealization 1.2 | board design (not yet accepted) | yes | tables target first, scalars (0 is one), mul, post, pre, Missing, Vote, Square, Ready |
| 4.11 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer (a)–(d) and the quotation (e); no clause named internal choice (C01) |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | (a) maps form an abelian group, (b) range and kernel by elements, (c) rank–nullity |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | yes | (a) injective iff ker = ⊥, dim f(U) = dim U |
| 4.12 | ObstructionToMixingPartII 4.17 | board design | yes | switches, op, rev, diag, restrict and the product identities |
| 4.12 | SimultaneousArithmeticRealization 1.2 | board design (not yet accepted) | yes | tables target first, scalars (0 is one), mul, post, pre, Missing, Vote, Square, Ready |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | (b) elements of ⊓ and ⊔, (c) modularity and U ≤ V with dim V ≤ dim U gives U = V |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | (a) maps form an abelian group, (b) range and kernel by elements, (c) rank–nullity |
| 4.13 | ObstructionToMixingPartII 3.13 | board design | yes | masks and share counts |
| 4.13 | ObstructionToMixingPartII 3.14 | board design | yes | Seat, parades, Ready(1/L, table_out), equal to the star on Seat(X) |
| 4.13 | ObstructionToMixingPartII 3.15 | board design | yes | walk ready; nonzero entries join a hub and a stage slot of one node, in both directions |
| 4.13 | ObstructionToMixingPartII 4.16 | board design | yes | stake = sh/(2·#shares), stake(all) = 1/2, coin, streak = coin·signal, 1/A³ ≤ coin ≤ 1 |
| 4.13 | ObstructionToMixingPartII 4.17 | board design | yes | switches, op, rev, diag, restrict and the product identities |
| 4.13 | ObstructionToMixingPartII 4.18 | board design | yes | baskets, roof, load, density = #b/(2·#shares), Adds, Advance, exchange switch, roof(load X) |
| 4.13 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer (a)–(d) and the quotation (e); no clause named internal choice (C01) |
| 4.13 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | (b) res: 0 off the moderate elements, additive, multiplicative, monotone on them |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | (b) elements of ⊓ and ⊔, (c) modularity and U ≤ V with dim V ≤ dim U gives U = V |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | (a) maps form an abelian group, (b) range and kernel by elements, (c) rank–nullity |
| 4.13 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | yes | (a) injective iff ker = ⊥, dim f(U) = dim U |
| 5.14 | ObstructionToMixing 1.1 | open pull request head | yes | stage (n power of two ≥ 2^40, (n^500)^10000 ≤ L ≤ e^n, 1 ≤ half ≤ L), envelope, validity |
| 5.14 | ObstructionToMixing 3.14 | open pull request head | yes | tests = A^400 |
| 5.14 | ObstructionToMixing 3.15 | open pull request head | yes | rows, pack, β, cols, R, C, good and the five inequalities used; α ≤ 1 is from its 3.13 |
| 5.14 | ObstructionToMixing 4.21 | open pull request head | yes | precision = A^4000, stamps, boosted ≤ 5, scan with (a)–(c) |
| 5.14 | ObstructionToMixing 5.24 | open pull request head | yes | blocks, steps, id, slides, #steps ≤ A³ |
| 5.14 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer (a)–(d) and the quotation (e); no clause named internal choice (C01) |
| 5.14 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (d) moderate and tiny, closure under powers |
| 5.14 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | (b) lifts, (c) sums and products legal, (d) small types |
| 5.14 | SamplingFromExpandingNets §1.1 | open pull request head | yes | clock (g ≤ L, 2^(L·g³) moderate, 2^(q^10) ≤ horizonN), fast, (a) |
| 5.15 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | (a) maps form an abelian group, (b) range and kernel by elements, (c) rank–nullity |
| 5.15 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | (a) subobjects as objects, injective inclusion, corestriction |
| 5.15 | SamplingFromExpandingNets §1.3 | open pull request head | yes | (a) beats with ker(id + id) = ⊥, (b) screens, (c) readers |
| 5.15 | SamplingFromExpandingNets §1.4 | open pull request head | yes | (a) rigs with lock, plus, phase, momentum at 1/M; (b) lasers |
| 5.16 | ObstructionToMixing 3.15 | open pull request head | yes | rows, pack, β, cols, R, C, good and the five inequalities used; α ≤ 1 is from its 3.13 |
| 5.16 | ObstructionToMixing 4.21 | open pull request head | yes | precision = A^4000, stamps, boosted ≤ 5, scan with (a)–(c) |
| 5.16 | ObstructionToMixingPartII 3.13 | board design | yes | masks and share counts |
| 5.16 | ObstructionToMixingPartII 4.20 | board design | yes | clips, input, output, head, ret_x, ret_z, lost; (a), (b) ≤ A/rows, (c) + 1/A^30 |
| 5.16 | ObstructionToMixingPartII 4.21 | board design | yes | (c) balance, (d) suite(f) with stake(lost) ≤ 1/A^100 |
| 5.16 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer (a)–(d) and the quotation (e); no clause named internal choice (C01) |
| 5.16 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | (b) res: 0 off the moderate elements, additive, multiplicative, monotone on them |
| 5.16 | SamplingFromExpandingNets §1.3 | open pull request head | yes | (a) beats with ker(id + id) = ⊥, (b) screens, (c) readers |
| 5.16 | SamplingFromExpandingNets §1.4 | open pull request head | yes | (a) rigs with lock, plus, phase, momentum at 1/M; (b) lasers |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | (b) elements of ⊓ and ⊔, (c) modularity and U ≤ V with dim V ≤ dim U gives U = V |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | (a) subobjects as objects, injective inclusion, corestriction |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.15 | board design | yes | hyperfinite products with eval and single |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.16 | board design | yes | codiagonal and sums |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.17 | board design | yes | (d) dim Π = Σ dim for small I |
| 5.17 | SamplingFromExpandingNets §1.5 | open pull request head | yes | plays, choirs, run_k, menus, solving with res(m)·h + b·dim X + ε |
| 5.18 | HyperfiniteLengthCategories 3.8 | board design | yes | testable types |
| 5.18 | HyperfiniteLengthCategories 4.10 | board design | yes | (c) a legal map on a testable type is internal |
| 5.18 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | ≼_g, ≺_g, ≤ₐ_g as used in 5.18(c) and 6.20 |
| 5.18 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | (b) lifts, (c) sums and products legal, (d) small types |
| 5.18 | HyperfiniteLengthCategoriesPartII 3.8 | board design | yes | (e) extrema on nonempty testable types, (f) legal selections |
| 5.18 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | (a) [n] small for moderate n, (b) Σ_s c = res(card s)·c, f(i) ≤ Σ f for f ≥ 0 |
| 5.18 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | (a) maps form an abelian group, (b) range and kernel by elements, (c) rank–nullity |
| 5.18 | HyperfiniteLengthCategoriesPartIII 5.18 | board design | yes | (c) telescoping of legal families of maps |
| 5.18 | SamplingFromExpandingNets §1.5 | open pull request head | yes | plays, choirs, run_k, menus, solving with res(m)·h + b·dim X + ε |
| 5.18 | SamplingFromExpandingNets §1.6 | open pull request head | yes | (c) Port with 2^50 ≤ h ≤ q, 2^40·s ≤ h, expansion at res q with constant 100 |
| 5.18 | SamplingFromExpandingNets §1.7 | open pull request head | yes | (a) Sampling with the hypotheses 5.18(e) supplies, (b) echo, (c) Synchrony |
| 5.18 | SamplingFromExpandingNets §4.21 | open pull request head | yes | Synchrony(c, C) for every clock and length category |
| 6.19 | ObstructionToMixing 1.6 | open pull request head | yes | signal = (log 2)³/(2·N^40), count |
| 6.19 | ObstructionToMixing 2.8 | open pull request head | yes | boards, pending, push; (a) pushes commute and keep other hues pending |
| 6.19 | ObstructionToMixing 2.9 | open pull request head | yes | skeleton, pack, the twelve clauses of a cube; matched clause by clause with 6.19 |
| 6.19 | ObstructionToMixing 2.12 | open pull request head | yes | (c) no cube, for every scale, signature, category, object, internal stage |
| 6.19 | ObstructionToMixing 5.24 | open pull request head | yes | blocks, steps, id, slides, #steps ≤ A³ |
| 6.19 | ObstructionToMixing 5.27 | open pull request head | yes | mix, Link, diamonds; (a), (b), (c) pass and wipe, (d) |
| 6.19 | ObstructionToMixingPartII 4.16 | board design | yes | stake = sh/(2·#shares), stake(all) = 1/2, coin, streak = coin·signal, 1/A³ ≤ coin ≤ 1 |
| 6.19 | ObstructionToMixingPartII 4.19 | board design | yes | the three stake estimates |
| 6.19 | ObstructionToMixingPartII 4.20 | board design | yes | clips, input, output, head, ret_x, ret_z, lost; (a), (b) ≤ A/rows, (c) + 1/A^30 |
| 6.19 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer (a)–(d) and the quotation (e); no clause named internal choice (C01) |
| 6.19 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (d) moderate and tiny, closure under powers |
| 6.19 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | (b) res: 0 off the moderate elements, additive, multiplicative, monotone on them |
| 6.19 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | (a) maps form an abelian group, (b) range and kernel by elements, (c) rank–nullity |
| 6.19 | SamplingFromExpandingNets §1.6 | open pull request head | yes | (c) Port with 2^50 ≤ h ≤ q, 2^40·s ≤ h, expansion at res q with constant 100 |
| 6.19 | SamplingFromExpandingNets §1.7 | open pull request head | yes | (a) Sampling with the hypotheses 5.18(e) supplies, (b) echo, (c) Synchrony |
| 6.20 | ObstructionToMixing 1.1 | open pull request head | yes | stage (n power of two ≥ 2^40, (n^500)^10000 ≤ L ≤ e^n, 1 ≤ half ≤ L), envelope, validity |
| 6.20 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer (a)–(d) and the quotation (e); no clause named internal choice (C01) |
| 6.20 | HyperfiniteLengthCategories 3.6 | board design | yes | (c) internally finite, (e) std(n) < idx |
| 6.20 | HyperfiniteLengthCategories 3.7 | board design | yes | hyper arithmetic, floors and ceilings, exp and log |
| 6.20 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | ≼_g, ≺_g, ≤ₐ_g as used in 5.18(c) and 6.20 |
| 6.20 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (d) moderate and tiny, closure under powers |
| 6.20 | HyperfiniteLengthCategoriesPartII 5.14 | board design | yes | (b) Qbits, Q; (c) horizon with c = 57/100000; (e) Ejbits, Ej, EjS; (f) internal permutations |
| 6.20 | SamplingFromExpandingNets §1.1 | open pull request head | yes | clock (g ≤ L, 2^(L·g³) moderate, 2^(q^10) ≤ horizonN), fast, (a) |
| 6.21 | ObstructionToMixingPartII 1.1 | board design | yes | actions with the seven laws used by 4.11 |
| 6.21 | ObstructionToMixingPartII 2.10 | board design | yes | flashes, cables, bricks, η, o, hop; (a) level(t) = level(s) + hop, |η| ≤ 1; (c) Fits |
| 6.21 | SimultaneousArithmeticRealization 1.1 | board design (not yet accepted) | yes | environments and validity (s^(−1000) ≤ zmin ≤ M, ε·M^10 ≤ 1), cells, bricks, cones, stocks, Fits |
| 6.21 | SimultaneousArithmeticRealization 1.2 | board design (not yet accepted) | yes | tables target first, scalars (0 is one), mul, post, pre, Missing, Vote, Square, Ready |
| 6.21 | ActivationOfProjectedProductsPartII §4.14 | open pull request head | yes | (a) activation problems, (c) matrix certificates and activation, (e) knots |
| 6.21 | HyperfiniteLengthCategories 2.4 | board design | yes | internal types |
| 6.21 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer (a)–(d) and the quotation (e); no clause named internal choice (C01) |
| 6.21 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | (d) moderate and tiny, closure under powers |
| 6.21 | HyperfiniteLengthCategoriesPartII 5.14 | board design | yes | (b) Qbits, Q; (c) horizon with c = 57/100000; (e) Ejbits, Ej, EjS; (f) internal permutations |
| 6.21 | HyperfiniteLengthCategoriesPartIII 1.2 | board design | yes | signatures |
| 6.21 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | length categories at a scale |
| 6.21 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | (b) elements of ⊓ and ⊔, (c) modularity and U ≤ V with dim V ≤ dim U gives U = V |
| 6.21 | SamplingFromExpandingNets §1.1 | open pull request head | yes | clock (g ≤ L, 2^(L·g³) moderate, 2^(q^10) ≤ horizonN), fast, (a) |
| 6.21 | SamplingFromExpandingNets §1.6 | open pull request head | yes | (c) Port with 2^50 ≤ h ≤ q, 2^40·s ≤ h, expansion at res q with constant 100 |
| 6.21 | SamplingFromExpandingNets §1.7 | open pull request head | yes | (a) Sampling with the hypotheses 5.18(e) supplies, (b) echo, (c) Synchrony |
| 6.21 | SamplingFromExpandingNetsPartII §4.19 | open pull request head | yes | (b) Sampling(c, V) for every scale, signature, category, clock, object |

### Dependency and section checks

The dependency check prints `depcheck: 154 roadmaps, 802 edges, 0 problem(s)`: no UPWARD or CYCLE line. The section check prints that the citations of roadmaps not on main were read against the heads of the open pull requests that add ActivationOfProjectedProductsPartII, SamplingFromExpandingNets and SamplingFromExpandingNetsPartII, and `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line). That it reads three suppliers and not ObstructionToMixing is R01. The internal needs are acyclic and agree with "How to read the build": Layer 4 needs nothing of Layers 1–3, and Layers 2 and 3 do not need each other.

### Ownership and duplication

0.23 and 0.24 are recorded as sections of this roadmap for the two planned statements, each with the sentence saying where it belongs; their owners by subject are not on main, so no unit is added to another roadmap, and the pull request changes nothing outside the folder. I searched the roadmaps on main, the open heads and the designs of the six HyperfiniteLengthCategories parts for idempotent endomorphisms of an object of a length category and for proportionality of additive permutation-invariant functions to internal size: no owner. ObstructionToMixing §5.23 (idempotent splittings of abelian groups) and ObstructionToMixingPartII §4.18 (the finite exchange and advance of baskets) are different statements, as the Scope section says. Mathlib names checked at the pin: `Int.ediv_emod_unique''`, `Int.negOnePow_add`, `Finset.exists_subset_card_eq`, `Fintype.equivOfCardEq`, `IsIdempotentElem.isCompl` in Mathlib/LinearAlgebra/Projection.lean; `Nat.div_add_mod`, `Nat.div_lt_iff_lt_mul` and `Nat.div_mul_le_self` in Lean core.

### Sources

OAI26TSF: printed pages equal the page markers (running head of p. 339 read). Verified: §8.1 (p. 167, e_j); Theorem 11.23 (p. 315); Theorem 11.24 (p. 316); §12.1.1 (p. 328, Fine = e_9, the index sets); Theorem 12.3 (p. 329); Theorem 12.9 (pp. 338–339, every clause of the account in 6.22: e_13, e_19, e_28, [99, 101], e_21, H0, H0/(log d)^10, C = 100); Lemma 12.12 (p. 340, rational-linear abelian category); §12.4.2 (p. 341, T = ⌈e_8⌉ layers) to p. 348; "Lengths of repeated copies" (p. 345, doubling modulo the total, weights 2^(−i), Coarse errors); "One matrix for all occurrences of a bit" (p. 346, samples 1 ≤ s ≤ d^110, the triangular rank estimate); "Commutativity of the completion maps" (p. 347, the J − 2I overflow rows). OAI26lib: Geo/Goal.lean, Geo/Env.lean, Geo/Relative.lean and Geo/Attic.lean opened; every declaration name the Locators lines of 0.24, 4.13, 6.20 (Large, env, Live.track) and 6.21 give for them is there, with the statement the README makes.

### Policy

No pull-request number, process narrative, machine path, `lemma`, `set_option` or algorithm in the README or the Lean file; every section has a Locators line or says that it is written here; the layers are named by their mathematics and none follows a chapter of the manuscript.

Filed text: 22 sections compared, with the scope, status and ownership paragraphs (board issue 41708); departures: none. The statement of §13(c) is kept as 4.13(c) beside the added 4.13(d); the notation changes are those of the Notation table; §19(c) is carried with gap(19) + gap(30) ≤ toll stated first and the filed form derived from it; the citations follow the suppliers' ids by layer (§5 of HyperfiniteLengthCategories is its 2.5, §14(e) of its Part II is 5.14(e), §19(b) of SamplingFromExpandingNetsPartII is 4.19(b)).

## Beyond the filed text

The package adds 0.23 and 0.24 (general forms of the instances in §§12–13 of the filed text), 4.13(d) (the lengths of seats at every length), the Checks, the Conventions (medium, notation, witnesses), the supplier contracts and the consumers. Each was reviewed above; none is unsourced or untrue.

## Not verifiable

- ObstructionToMixingPartII, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII have no package yet: their sections were read in the designs on the board, where every cited id and clause exists and states what is used. A package may still renumber or restate them.
- SimultaneousArithmeticRealization is not in the merge order, not on main and not an open pull request; its design is not yet accepted. Its §§1.1, 1.2 and 1.6 were read in that design and state what is used (the ids of the Conventions bullet hold there). Whether it lands before this roadmap cannot be checked now.
- Of the 47 files of OAI26lib the Locators lines name, four were opened in this pass; a fifth request (Geo/Clock.lean) failed on the network. The others stand on the earlier rounds' sample.
- The numerical side conditions of the T2 routes (1.4(ii), 1.5(b), 2.6(c)) are the library's and were not recomputed.
- Whether any action is active on an object of length 1 (so that the veto is not vacuous) is outside this roadmap, which says so in 6.21(ii).
- Ownership against open pull requests was checked through the search of the open heads; the board lists no other package under review.

## Source issues

- none

## For the human reviewers

- **Not tested.** The file list of the Geo folder of OAI26lib, the source with the largest share of locators (all 23 Locators lines), was not opened; the arrangement was compared with OAI26TSF §§12.3–12.4.2 only.
- **Licence.** Both sources are unpublished texts of the repository openai/math at commit 25d68c0, under Apache-2.0 with an unfilled copyright line (sources.toml, both entries); the roadmap restates and quotes nothing.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "707882f3feb45f9c5a377735612d4840b82804e5", "job": "RT-ObstructionToMixingPartIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
