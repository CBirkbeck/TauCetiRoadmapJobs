<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46257#issuecomment-8089045343 -->
Review (claude) of 826a38b

Verdict: needs_changes

**Source independence:** 10 passages compared with 2 sources (the paraphrase of Theorem 12.9, the two comparison paragraphs of 4.13 and 5.18 and the line on Lemma 12.12 with OAI26TSF; the prose of 0.24, 1.2, 1.4, 2.7, 4.11 and 6.21 with the docstrings of Attic, Recipe, Overpass, Strobe, Console and Goal), none shared beyond formulas and runs of at most three words; largest share OAI26lib, 23 of 26 locator lines; contents compared with OAI26lib, which is a set of Lean files without a table of contents, and with OAI26TSF §12.4.2, whose paragraphs do not map onto the layers: independent.

**Research link:** the veto is the formal library's form (OpenAI, 2026, Geo/Relative.lean) of Theorem 12.9 of OpenAI, "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (preprint, 2026), an input of that collection's assemblies for finite Ш and for the zeros and ranks of elliptic L-functions; README Summary, 6.22 and OAI26TSF Theorem 12.9.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics and of importance for the veto, the block and 4.13(c), carried by openai/math (Geo/Relative, Assemble, Attic, read at commit 25d68c0; unrefereed). Field: mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The comparison 6.22 describes the manuscript's bounds as "bounded" and its layers as "boundedly many", where the manuscript and the filed text give explicit bounds e_j = exp((log d)^j) that are infinite at the infinite d of the theorem

   A reader of 6.22 who has not opened the manuscript learns that Theorem 12.9 produces boxes "of bounded log count", stacks "of bounded log count", graphs "with few seed bits", and (line 799, *Ranks per step*) that the manuscript works in "one of boundedly many layers chosen by a potential". The last is false and the others say less than was filed. The manuscript puts e_j = exp((log d)^j) (OAI26TSF line 8253, repeated at lines 11803 and 12969) and makes its construction in T = ⌈e_8⌉ layers (OAI26TSF line 16986, in §12.4.2, p. 341); at the infinite d at which Theorem 12.9 is applied, T is an infinite hypernatural, not a bounded number. Theorem 12.9 itself states: log count at most e_13 for the boxes and multipliers, a mass unit with absolute logarithm at most e_19, at most e_28 primitive stacks, each of log count at most e_21, and seeds of at most H0/(log d)^10 fair bits with H0 = ⌈d^0.000001⌉ (OAI26TSF lines 16850–16855 and 16867–16871, pp. 338–339). The filed text, §22 of board issue 41708, carries each of these, and also "T = ⌈e_8⌉ layers", the sample point "s ≤ d^110" (OAI26TSF line 17243) and the "J − 2I" overflow rows (OAI26TSF line 17289); the design drops all of them, so the *Parameters* line can no longer say which bounds have no counterpart.

   The smallest change is in three places of 6.22, each restoring the filed quantities in the roadmap's words: in the paraphrase of Theorem 12.9 (line 791), "log count at most e_13", "absolute logarithm at most e_19", "at most e_28 primitive stacks … log count at most e_21" and "seeds of at most H0/(log d)^10 fair bits", with one clause defining e_j = exp((log d)^j); in *Parameters* (line 795), "the manuscript's bounds e_13, e_19, e_21, e_28"; in *Ranks per step* (line 799), "one of T = ⌈e_8⌉ layers" for "one of boundedly many layers". The lines on interpolation and overflow would then also name s ≤ d^110 and J − 2I as filed. Tested on the instance that refutes the present text: with T = ⌈e_8⌉ written out, nothing in the section suggests a standard bound.

**Summary.** The design carries the filed text faithfully in 21 of its 22 sections, and every sampled statement agrees with the formal library at its locator, the headline included (`relative : NeedsSampling → Goal`). One finding blocks: the comparison 6.22 replaces the manuscript's explicit bounds by "bounded", "boundedly many" and "few", which departs from the filed §22 and is false for the number of layers, which is infinite. There are six small corrections and three format notes, none blocking.

## C01 — The first Check of 4.11 says that ker(id + id) = ⊥ "enters only through the beats of 5.15(b)", but 6.19(e) uses it directly

In 6.19(e) (line 711) the clause (separated) of a cube is "ker(id + id) = ⊥ from the console", and the library does the same (`sep := a.odd` in Geo/Assemble.lean, buildCube). An implementer reading the Check would conclude that an object with 2-torsion fails only at the beats. "enters through the beats of 5.15(b) and the clause (separated) of the cube in 6.19(e)" is true.

## C02 — The Locators line of 4.13 says the library's route "reads dim V only through hub_all"; it also reads it in `bounded`

Geo/Attic.lean uses the console's field `length` twice: in `hub_all` (the two views add to 1) and in `bounded` (hubDim ≤ 1, from `Sub.dim_le` and `a.length`). The route of 4.13(d) is unaffected, since it bounds μ by dim V and 0.24 allows any bound b; only the sentence about the library is inexact. Say "through hub_all and the bound of the deficit".

## C03 — 6.19(c) states gap(19) + gap(30) ≤ toll where the filed text and the library state loss(r, f) + gap(30) ≤ toll

The filed text, §19(c) of board issue 41708, reads "If Running(r): loss + gap(30) ≤ toll", and the library's `Running.allowance` (Geo/Halt.lean) is loss(r, f) + gap(30) ≤ toll for every f. The design's inequality (line 701) does not mention the recipe and implies the filed one with loss ≤ gap(19), so nothing is lost, but the clause as written no longer needs its hypothesis Running(r). Add the filed form: "gap(19) + gap(30) ≤ toll, hence loss(r, f) + gap(30) ≤ toll for every f".

## C04 — Node masks are used throughout Layers 1–5 without the citation the filed text gives for them

The filed text cites "masks (§13; Yards.lean:25)" of ObstructionToMixingPartII, and its list of sections cited reads "Part II §§1, 3, 8–10, 13–21". The design cites §3.14 for Seat and §4.16 for stake, and never §3.13, where a mask is defined as a set of nodes with its share count (the filed text of ObstructionToMixingPartII, §13). Cite ObstructionToMixingPartII §3.13 where node masks first appear (1.3(d)) and in 4.13, and list it under that supplier. In the same way the filed range HyperfiniteLengthCategories §§9–12 is carried as §§4.9–4.11 only; if nothing of §4.12 is used, that is right, and one clause in the report of the repair would say so.

## C05 — "The order is forced by these dependencies" (line 15) is true of the dependencies between most layers but not of Layers 2 and 3

No section of Layer 3 needs a section of Layer 2 (3.8 needs only supplier sections; 3.9 needs 1.2, 1.3, 1.5 and 3.8; 3.10 needs 1.2 and 3.8), and Layer 0 is first used in 4.12. So Layers 2 and 3 can be built in either order or in parallel. The order of the layers is the filed one and is no defect; the sentence would be true as "Layers 2 and 3 are independent of each other and both rest on Layer 1; every other step of the order is forced".

## C06 — The Conventions plan a Lean file that states 1.1(a)–(c) and 3.8(b), which are not headline theorems

The bullet *Formal statements* (line 67) is right that the veto, the block, the lengths of seats and the synthesis cannot be stated against the pinned libraries. What it plans to state instead is the phase-shift calculus on `Fin half` and three facts of Euclidean division on ℕ. The second group follows from `Nat.div_add_mod`, `Nat.div_lt_iff_lt_mul` and `Nat.div_mul_le_self` in a line each and would be padding in an acceptance test; the first is elementary and names none of the headline objects. At the package stage the file's docstring should name the four headlines as not statable and say which carriers are missing; whether 1.1 is kept as the one statable piece is the author's choice, and 3.8(b) is better left to the README.

## N01 — Eight declarations listed under "From Mathlib" are Lean core

`Nat.div_add_mod`, `Nat.div_lt_iff_lt_mul`, `Nat.div_mul_le_self` (Init/Data/Nat/Div/Basic.lean of the pinned toolchain), `Fin`, `Option.bind` and `Option.map` are core declarations; lines 159, 363, 857 and 858 call them Mathlib's. "Lean core" beside them would do.

## N02 — In 6.21(b) the net is written π in edge(π, F) without being introduced, and π is the letter the Notation table reserves for switches

Line 762. "a net π with vertices I and seeds J" and a row in the Notation table (the filed text writes p) would settle it.

## N03 — The sections of the six suppliers that exist only on the board are cited without the section sign on the Needs lines

This is deliberate (Conventions, *Citing the suppliers*), and with the sign the section check reports every such citation as unresolved because those roadmaps have no tree yet. The cost is that the check reads none of these citations: an id that does not exist there would pass. When ObstructionToMixing, ObstructionToMixingPartII, SimultaneousArithmeticRealization and the three length-category roadmaps reach the content repository, the citations take the sign (`ObstructionToMixing §§5.24, 5.26 and 5.27`), and the ids of the two suppliers that have no design yet are checked again.

## Questions for the author

- 1.5, first Check: "in a valid environment s ≥ M^(−1/1000) (from s^(−1000) ≤ zmin ≤ M) and ε ≤ M^(−10)". I could not open a text of SimultaneousArithmeticRealization §1.1 to confirm that validity includes s^(−1000) ≤ zmin ≤ M; for the environments of a stage both hold (exp(1000·n^40) ≤ e^L since L ≥ n^5000000, and exp(−L^30) ≤ exp(−10·L^20)). Is the general clause in §1.1 there?
- 1.5(b), route: the strip estimate is stated with w ≤ s^1000; the library has `w ≤ p.e.dust` (Geo/Glide.lean, strip). Is the environment's dust s^1000 in SimultaneousArithmeticRealization §1.1?

## Verified sound

### Fidelity to the filed text

Filed text: 22 sections compared; departures: R01.

Compared section by section with the filed text of board issue 41708: §§1–21 are carried with their statements, hypotheses, constants and statuses (T1/T2 as filed; "proved in the collection's Lean development" in the Conventions and in 6.21); the renamings are recorded in the Notation table; the citations of the suppliers follow the filed sections to layer ids (C04 for the one omitted). §13's inline argument is replaced by an application of 0.24, a change of route, the statement unchanged. §19(c) is stated in an implied form (C03). §22 is carried with its bounds removed (R01). Beyond the filed text the design adds 0.23, 0.24, 4.13(d), the Checks and the classification of 1.1 in ℤ[X]/(X^half + 1); each was checked below.

### Sources: the sample against the library and the manuscript

Read at commit 25d68c0, by declaration:

- 0.24 and 4.13: Geo/Attic.lean (large_int, bounded_arith with |f| ≤ 1 and 3/|c|, hubDim, walk_le, loaded, hub_all = 1/2, deficit, bounded, adds, twin, advance, deficit_zero, size, sized) and Geo/Cars.lean (liftS, backS, lift_range, back_range, back_lift, lift_back, separates, trade). All names of the Locators lines exist; 4.13(a)–(c) are as stated.
- 1.2: Geo/Recipe.lean (Recipe, Path with fields valid, src, dst, wipe; jump; table; edge; gate; Path.pass) and Geo/Glide.lean (Resident, Flash.Valid, Step.same_i, Valid.tags, strip, strip_brick, strip_cell).
- 1.4: Geo/Cross.lean (`square (r t) (d : Diamond f g f' g') : Square p.e p.stock (t.table g') (r.table f) (r.table f') (t.table g)`, vote with coefficient tally r t f g′, tally_flip) and Geo/Overpass.lean (overpass, with the hypotheses of the route and f.i ≠ g.i).
- 1.5: Geo/Speed.lean (posX, posZ, posY, bounds 5, 5, 1; `Path.speed` with conclusion ≤ p.e.s^2 and the side condition width/2 + width/2 + grain/2 + 3/M² ≤ total·s²) and Geo/Solo.lean (solo, solo_phase, solo_edge, focus, solo_missing).
- 2.6: Geo/Beam.lean (strand, digit, fuel_inj, west, east, Passes, beam_good, beam_split), Geo/Farm.lean (farm_card = gridN^d·freq, farm_weight = freq·total^d/level^(d+8)), Geo/Shine.lean (tile_load ≤ s^21000·C, room), Geo/Scenes.lean (score_add), Geo/Parade.lean (valid, with rows: (1 − s²)·C·(1 + t)^8 ≤ R).
- 2.7: Geo/Parade.lean (parade) and Geo/Strobe.lean (bare, test_gate with Q = Seat(testZ σ) and Ready at L⁻¹, ok, theta, scan, focus_theta, focus_not_ok, coverage, start, next, final).
- 3.8: Geo/Band.lean (band, ribbon, FitsBand, key = j + (read − i), go, goes, maps, back, ferry, band_part, band_has, band_fit).
- 3.10: Geo/Parallel.lean (Switch.natural, parallel) and Geo/Trail.lean (tail, no_tail, toss, toss_src, toss_dst, toss_unique, toss_natural).
- 4.11: Geo/Console.lean (model, host, Console with hostAction, live, length, odd; every law of (a)–(c)).
- 5.14: Geo/Dial.lean (Track with dial, rate, turn, tolerance; A_rule, rows_rule, reso_rule, tests_rule, bands_rule, rows_pow with exponent 4096000) and Geo/Lens.lean (run, cross, wave, run_lock, phase, wave_stable, wave_zero, wave_add, wave_period, wave_half).
- 5.16: Geo/Kine.lean (rate, keep, good, reads, cols_rate, view_dim, loss_dim ≤ gap 99, input_dim ≤ gap 62, laser_ker, laser).
- 5.18: Geo/Select.lean (one with b = res(Abar)^33, select: gap 50 → gap 25), Geo/Rainbow.lean (num, num_inj, rainbow, tapestry, diagonal, num_rate, rainbow_run), Geo/Sync.lean (shared, loss, mean_loss: gap 25 → gap 24, menu, synthesize: gap 19, under a fast meter).
- 6.19: Geo/Avatar.lean, Geo/Haze.lean (rough, clear at n_fog = 0, foggy at n_fog = spec), Geo/Halt.lean (Running, toll, allowance, short), Geo/Pocket.lean (supply), Geo/Assemble.lean (buildCube, block).
- 6.20–6.21 (headline): Geo/Base.lean, Clock.lean, Env.lean (Large: 0 < L, 1 ≺ₐ[Ej 4] L, log L ≺ n), Realize.lean (Live, realize), Goal.lean (Active, Veto, Can, Goal as in 6.21(a)–(d)), Relative.lean (Live.track, NeedsSampling, relative).
- 6.22: OAI26TSF Theorem 11.23 (p. 315, line 15722), Theorem 11.24 (p. 316, line 15740), Theorem 12.3 (p. 329, line 16396), Theorem 12.9 (pp. 338–339, lines 16847–16879), Lemma 12.12 (p. 340, line 16908), §12.4.2 (p. 341, line 16979), "Lengths of repeated copies" (p. 345, line 17191; running head of p. 345 at line 17165), "One matrix for all occurrences of a bit" (p. 346, line 17222). Numbers and pages are right; the paraphrase is R01.

15 sampled targets checked; the author flagged no locator as unverified.

### Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) cocycle | half = 2, a = −1, b = 1, x = 1 | twist_0(1) = 1; twist_(−1)(spin_1(1) = 0)·twist_1(1) = (−1)^⌊−1/2⌋·(−1)^⌊2/2⌋ = (−1)(−1) = 1 | holds | none |
| 1.1(b) both shift laws | w = t, general; half = 3, t = a = 1, x = 2 | turn(t + a, x, spin_a y) ≠ 0 iff y = spin_t x, value twist_a(y)·twist_t(x); numerically turn(1, 2, 0) = −1, turn(2, 2, 1) = (−1)^⌊4/3⌋ = −1, twist_1(0) = 1 | holds | none |
| 1.1(c) with v = none | w = t, turn(t, x, y) ≠ 0 | left side turn(none, y, z)·… = 0; right side turn(glue(t, none), x, z) = turn(none) = 0 | holds | none |
| 1.3(a), (c) | half = 1; slice of a tint | rotor_a = (−1)^a·identity; tint(r, k)(y) = r + k(step y), filtered at step y = f gives r + k(f), else none | holds | none |
| 1.3(b), Check | half = 2, a = 1, jump 0 at phases (1, 1) | pre at x′ = x.set(0): G(z, roll_1 x′ = x)·twist_1(0) = 1·1; table(offset(r, 1))(z, x′) = turn(1, 0, 1) = twist_1(0) = 1 | holds | none |
| 1.4 orientation | diamond (f, g, f′, g′) with 4.11(c), 5.14(b), 6.19(b) | Square(F, G, F′, G′) gives play F∘play G = play F′∘play G′: run(g′)∘run(f) = run(f′)∘run(g); library: Square (t.table g′) (r.table f) (r.table f′) (t.table g) | consistent in all four places | none |
| 1.4 Check, disjoint ids | f′ = slide of f | id(slide(f, j)) = id(f) (ObstructionToMixing §5.24), so table(r, f′) = 0 as well and both composites vanish | holds | none |
| 1.5 strip estimate | a = 1 + ε/s, c = M², w = 1/M | x − c = (ε/s)·M² + (1 + ε/s)·w/2; with ε ≤ M^(−10), s ≥ M^(−1/1000): ≤ w/2 + 2·M^(−7) ≤ w/2 + 1/M² | holds given the two bounds (question above) | none |
| 2.6(c) normalisation | coordinates a, d | ((hop − d) + (a + d − level_t))/total = (a − level_s)/total with level_t = level_s + hop; scores: −xScore(nX) + yScore(nY) = −zScore(nZ) is xScore(y + z) = yScore(y) + zScore(z) | holds | none |
| 3.8(b) | w = 3, k = 7, m = 3; w = 0 | ⌊7/3⌋ = 2, 6 ≤ 7 < 9, 2 < 3, 2·3 + 3 = 9 ≤ 9; band(i, 0, k) false | holds | none |
| 3.9(a), (c) | C = 2, R = 3, column 3, row 6; cols = 1 | λ(⌊6/3⌋, ⌊3/2⌋) = λ(2, 1), residues (1, 0); good = cols·C = C | holds | none |
| 3.10(a) | four cases of (x ∈ src π, z ∈ dst π′) | pre(g, op π)(z, x) = g(z, πx)[x ∈ src π]; post(op π′, g)(z, x) = g(π′⁻¹z, x)[z ∈ dst π′]; equal on (in, in) by the invariance, both 0 on the mixed cases by the two support conditions | holds | none |
| 3.10(d) | i < pack | targets [i·(I − good), (i + 1)·(I − good)) ⊂ [0, pack·(I − good)) ⊂ [0, I), pairwise disjoint | holds | none |
| 0.23(b), (c) Checks | ℚ²: e = (a, 0), f = (a, a); f = (0, a + b) | e∘f = e, f∘e = f, range(e∘f) = ℚ(1, 0) ≠ 0; e∘f = 0, f∘e(a, b) = (0, a), (e + f)²(1, 0) = (1, 2) ≠ (1, 1) | hypotheses needed, as stated | none |
| 0.24 statement | μ = standard part of the density, at a scale where R_G is non-archimedean | bounded, additive, invariant, yet μ(s) = 0 ≠ res(1/v(G))·1 on a set of density 1/v(G); it is excluded by legality only: telescoping over an infinite [n] (HyperfiniteLengthCategoriesPartII §4.13(e)) fails for it | the hypothesis "legal" carries the theorem, and the route uses it exactly there | none |
| 0.24 route | advance; the progression | case |s| ≤ |A∖t|: δ(u) = δ(t) + δ(s); else δ(s) = δ(u) + δ(A∖t) and δ(A∖t) = −δ(t); res(n) ≥ 4b/|c| + 1 gives res(n)·|c| ≥ 4b + |c| > 4b ≥ |F(n) − F(0)| | holds | none |
| 0.24 degenerate | A empty; A = [2], μ = [0 ∈ s]; |A|ₕ not moderate | 0 = 0; μ({1}) = 0 ≠ 1/2; res(1/|A|ₕ) = 0 | Checks true | none |
| 4.13(d) | μ(all), density | stage and hub views equal and disjoint with sum dim V, so μ(all) = dim V/2; res(|b|/|shares|)·dim V/2 = dim V·res(#b/(2·#shares)) | holds; (c) is dim V = 1 | none |
| 4.11 Check on 2-torsion | 6.19(e) | (separated) taken from the console | the Check's "only" is wrong | C01 |
| 5.14(a), gaps | exponents | 128·500·64 = 4096000; 128·1500 = 192000; 128·500·4000 = 256000000; 128·500·400 = 25600000; 128·200 = 25600; 64000·25 = 1600000; 64000·62 = 3968000; 64000·99 = 6336000 | holds | none |
| 5.18(a), (c), (e) | gap arithmetic | Abar^64·gap(99) = gap(35); Abar^33·gap(62) = gap(29); 3·gap(29) ≤ gap(25); gap(24) = res(Abar)·gap(25) ≥ 2·gap(25); Abar^3·gap(24) = gap(21) | holds | none |
| 5.18(c) direction | Synchrony with dim f_j(U) = dim head − loss | dim head − loss(slice) ≤ₐ dim head − avg loss(rainbow), so avg loss(rainbow) ≤ₐ gap(25) | holds | none |
| 6.19(a), (c) | constants | (log 2)³/2 = 0.1665; A^(−3)·N^(−40) = N^(−1540); N^(−2500) = A^(−5); toll ≥ N^(−2700) ≥ N^(−9500) + N^(−15000) | holds | C03 on the form |
| 6.20(a), (b), (d) | constants | 128·2^(k−20) = 2^(k−13); 11/2^20 = 1.049·10^(−5) < 5.7·10^(−4); 611·2^20 = 640679936 ≥ 640000000 > 610·2^20 = 639631360; bit·idx³ ≤ Qbits², (bit·idx)² ≤ Qbits³ | holds | none |
| 6.21 Check, dim V = 2 | (rough) for the avatar | dim store ≈ 2·res(prize); bound res(mist)·res(Nbar)² = 0.1665·res(coin)·res(Nbar)^(−38) ≪ res(prize) > 0 | the Check is true | none |
| 6.22 | T = ⌈e_8⌉, e_j = exp((log d)^j) | infinite at infinite d | "boundedly many" false | R01 |

Context: every statement of Layers 4–6 names its console, track and fast meter in its own section; the library's `synthesize` and `block` carry the same instance `(meter p G).Fast`. Vacuity: the veto quantifies over actions of the stock the realisation produces, and Port(clock_G, V) has admissible sizes (2^50 ≤ h′ ≤ n with n = 2^bit infinite).

### Duplication and ownership

- Mathlib at the pin: `Int.ediv_emod_unique''` (Mathlib/Data/Int/Lemmas.lean, as the README describes it), `Int.negOnePow` and `Int.negOnePow_add` (Mathlib/Algebra/Ring/NegOnePow.lean), `Finset.exists_subset_card_eq` (Mathlib/Data/Finset/Card.lean), `Fintype.equivOfCardEq` (Mathlib/Data/Fintype/EquivFin.lean). The three `Nat` lemmas are core (N01).
- 0.23 and 0.24 by object: no roadmap on main or open, and none of the board designs of the length-category roadmaps, states idempotents of an object of a length category or a proportionality of additive invariant residue functions. ObstructionToMixing §5.23 treats idempotent splittings of abelian groups with masses, another object. Both planned sections say where they belong (HyperfiniteLengthCategoriesPartIII §§3.12–3.13, HyperfiniteLengthCategoriesPartII §§4.12–4.13), are stated in the generality of those roadmaps, and are listed in the plan with the two targets that use them (4.12, 4.13).
- The overlap facts list no pull request that changes this roadmap, no dropped id and no second copy.

Overlap check: read SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, GlobalAndLocalRegisters, RestrictionSpacesOfStationsPartVI, SimultaneousArithmeticRealizationPartIII; clocks, beats, screens, rigs, lasers, menus, nets, Port, Sampling and Synchrony are owned by SamplingFromExpandingNets, the sampling theorem by SamplingFromExpandingNetsPartII, and both are cited here; nothing else shared (the rotor of RestrictionSpacesOfStationsPartVI is a homonym the Conventions name).

### Suppliers

Dependency check:

```
candidate: ObstructionToMixingPartIII is not in the merge order yet; checked as if placed after SamplingFromExpandingNetsPartII (the intake inserts it when its design is accepted)
depcheck: 152 roadmaps, 791 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (#8982 at 63c359e); SamplingFromExpandingNets (#9158 at 095dbb5); SamplingFromExpandingNetsPartII (#9109 at e04776a)
sections: 0 finding(s) against 594cffc40f55 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citations resolved, with what the cited section states:

- SamplingFromExpandingNets at its open head: §1.1 (clock: g ≤ L, 2^(L·g³) moderate, 2^((2^L)^10) ≤ horizonN; fast: 2^((L·g)²) moderate; (a)), §1.3 (beat with w(N/2) = −id and ker(id + id) = ⊥; screens; readers), §1.4 (rig with lock, plus, phase, momentum at 1/M; laser with dim X ≤ res P, 0 ≤ p ≤ 1, coverage, reads, loss), §1.5 (run_k; solving: dim ker ≤ res(m)·h + b·dim X + ε with res m ≤ b²), §1.6(c) (Port, word for word 6.21(b)), §1.7 (Sampling, echo, Synchrony), §4.21. Its consumers list names this roadmap with these sections.
- SamplingFromExpandingNetsPartII §4.19(b): Sampling(c, V) for every scale, signature, length category, clock and object. ActivationOfProjectedProductsPartII §4.14(a), (c), (e).
- ObstructionToMixing (accepted board design): §§1.1, 1.6 (signal = (log 2)³/(2·N^40)), 2.8, 2.9 (skeleton, pack, the twelve clauses of a cube, with signal/pop^200, n_fog = 0 and n_fog = spec as in 6.19), 2.12(c), 3.13–3.15 (cols = ⌊β·rows⌋, C·(1 + t)^8 ≤ R, rows·R ≤ 2I, pack·(I − good) ≤ I, 1/8 ≤ β ≤ α), 3.17, 3.18, 4.19–4.22, 5.24 (id(f) = (block, s_i), slides keep the id), 5.26 (media, cylinders, pool), 5.27.
- HyperfiniteLengthCategories (accepted board design) §§2.4, 2.5, 3.6–3.8, 4.9–4.11; HyperfiniteLengthCategoriesPartII §§1.1, 1.2(d), 2.6(b), 2.7(b)–(d), 3.8(e)–(f), 4.12(b), (d), 4.13(e), 5.14(b), (c), (e), (f); HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 3.9(b)–(c), 3.10, 3.12(b)–(c), 3.13(a), 3.14(a), 4.15–4.16, 4.17(d), 5.18(c). Each states what is used.

No upward citation and no cycle. The two planned sections are reviewed above; no other gap.

### Completeness

Every section has its hypotheses, a Needs line, a Locators line and a status; every layer has Examples and Dependencies; the Checks I evaluated (all of Layers 0, 1, 3, 4 and 6, and those of 2.6, 5.14, 5.16, 5.18) are true and each excludes a named wrong variant, C01 aside. This lane does not elaborate, and a design has no Lean file: nothing was elaborated.

### Headlines and downstream use

Headlines, from the Summary: the veto (6.21), the block (6.19(f)), the lengths of seats (4.13(c)–(d), with 0.24). None is statable at the pins: stocks, tables, internal types, R_G and length categories are in neither pinned library (C06 on the plan for the Lean file).

- Downstream use: the theorem of 6.21 (taken from the filed text and from InterpolationAtRetainedPlacesPartV, VerticalFluxReductionPartII–III and RestrictionToSynchronizedIntervalsPartVIII, whose filed texts cite §§20–21), 9 clauses: L ∈ ℝˢ with Large(L) → 6.20 with HyperfiniteLengthCategoriesPartII §§1.1 and 5.14; env(L) → 6.20 with ObstructionToMixing §1.1; an internal stock with ★Fits → SimultaneousArithmeticRealization §1.1(e), ObstructionToMixingPartII §2.10(c); a scale G ≥ EjS_2 → HyperfiniteLengthCategoriesPartII §5.14(e); signature, length category, object, dim V = 1, ker(id + id) = ⊥ → HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 3.9, 3.12; an action of S on V → ObstructionToMixingPartII §1.1; Active and Ready → 6.21(a), SimultaneousArithmeticRealization §1.2(d)–(e), ActivationOfProjectedProductsPartII §4.14; Port(clock_G, V) fails → 6.20(b), SamplingFromExpandingNets §1.6(c); NeedsSampling → 6.21(e), SamplingFromExpandingNets §1.7(a), SamplingFromExpandingNetsPartII §4.19(b).
- Downstream use: the block 6.19(f), 4 clauses: a console → 4.11; a track with fast meter → 5.14, SamplingFromExpandingNets §1.1; Sampling(meter, V) → SamplingFromExpandingNets §1.7(a); Port fails → SamplingFromExpandingNets §1.6(c), through 5.18(e), 6.19(e) and ObstructionToMixing §2.12(c).
- Downstream use: the lengths of seats 4.13(d), 4 clauses: an action of host(p) with injective ready gates → 4.11, ObstructionToMixingPartII §§1.1 and 3.15; internal node masks and seats → ObstructionToMixingPartII §§3.13–3.14 (C04); dim → HyperfiniteLengthCategoriesPartIII §3.9; res(★stake(m)) → ObstructionToMixingPartII §4.16, HyperfiniteLengthCategoriesPartII §2.6.

### Copyright, licences and scope

Source independence: 10 passages compared with 2 sources (the paraphrase of Theorem 12.9, the two comparison paragraphs of 4.13 and 5.18 and the line on Lemma 12.12 with OAI26TSF; the prose of 0.24, 1.2, 1.4, 2.7, 4.11 and 6.21 with the docstrings of Attic, Recipe, Overpass, Strobe, Console and Goal), none shared beyond formulas and runs of at most three words; largest share OAI26lib, 23 of 26 locator lines; contents compared with OAI26lib, which is a set of Lean files without a table of contents, and with OAI26TSF §12.4.2, whose paragraphs do not map onto the layers: independent.

Research link: the veto is the formal library's form (OpenAI, 2026, Geo/Relative.lean) of Theorem 12.9 of OpenAI, "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (preprint, 2026), an input of that collection's assemblies for finite Ш and for the zeros and ranks of elliptic L-functions; README Summary, 6.22 and OAI26TSF Theorem 12.9.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics and of importance for the veto, the block and 4.13(c), carried by openai/math (Geo/Relative, Assemble, Attic, read at commit 25d68c0; unrefereed). Field: mathematics. No cited author matches the pull request's author.

## Not verifiable

- ObstructionToMixingPartII and SimultaneousArithmeticRealization have no design in the board's packages. Their cited ids follow the numbering their triages fix (filed §§8–10 become 2.8–2.10, and so on), and I read only the filed texts of ObstructionToMixingPartII §§1, 4, 13, 16 and 18; the clauses cited of §§1.3, 2.8–2.10, 3.14, 3.15, 4.17 and 4.19–4.21 there, and of SimultaneousArithmeticRealization §§1.1, 1.2 and 1.6, were not opened.
- Library files not opened: Loop, Mural, Wiring, Aperture, Loupe, Harness, Codec (sections outside the sample); Cast, Shine and Scenes were opened only at the declarations named above.
- The numerical side conditions that the T2 routes of 1.4, 1.5 and 2.6 leave to the library were not recomputed.
- Elaboration: not available in this lane.

Automatic checks set aside as false positives: the six citations reported as found nowhere (ObstructionToMixing §1.1, ObstructionToMixingPartII §2.8, SimultaneousArithmeticRealization §1.2, HyperfiniteLengthCategoriesPartII §2.6, HyperfiniteLengthCategories §2.4, HyperfiniteLengthCategoriesPartIII §2.4) are of roadmaps that exist as board packages; four of the six were resolved in their accepted designs.

## Source issues

- none

## For the human reviewers

- Beyond the formal library (a fact, not a scope flag): 0.23, 0.24 and 4.13(d) are generalisations written in the design; the formal library proves only their instances (Geo/Window.lean, Geo/Attic.lean at dim V = 1). The Summary lists 4.13(d) among the headlines. No refereed source states them; each has a full route.
- Licence: `sources.toml` records both sources as author-page, Apache-2.0, unrefereed; the filed text says the licence's copyright placeholder is unfilled and the Lean files carry no copyright line. I did not open the LICENSE file.
- Order: two suppliers, ObstructionToMixingPartII and SimultaneousArithmeticRealization, have no accepted design and are not in the merge order; this roadmap can be placed only after both.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "826a38b139b56292f1b74e16f14c5cbe1627769b", "job": "REV-DESIGN-ObstructionToMixingPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
