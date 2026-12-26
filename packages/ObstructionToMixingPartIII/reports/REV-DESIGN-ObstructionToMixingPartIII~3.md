<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46257#issuecomment-8091785091 -->
Review (claude) of 99e8136

Verdict: accepted

**Source independence:** 27 passages compared with 2 sources (15 sampled targets and 6 further passages against OAI26lib, 6 passages of 6.22, 4.13 and 5.18 against OAI26TSF), no explanatory passage shared; the longest shared run is 8 words, in the two calibration clauses of 6.22, which consist of the theorem's own terms (N02); largest share OAI26lib, named by all 23 Locators lines, against 3 comparisons (4.13, 5.18, 6.22) that cite OAI26TSF, so 23 of 26 locator lines; contents compared with OAI26TSF §§12.1–12.4: independent (OAI26lib is a set of modules with no table of contents).

**Research link:** OpenAI (2026), Geo/Relative.lean, proves the conditional obstruction (`relative`) that EllipticRank/Production.lean applies with the sampling theorem; OAI26TSF Theorem 12.9 is the manuscript counterpart in its programme toward finite Tate–Shafarevich groups. Rests on the formal library and manuscript as read here and on the README's downstream chain.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers published/personal mathematics and importance for the veto, block and seat formula carried by openai/math, Geo/Relative, Assemble and Attic (OpenAI, 2026; unrefereed). The field is mathematics; the lowest interfaces are additive maps, finite sets and ordered fields. The previous decision-based scope assessment is retained.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the three findings of the previous round are repaired, the repaired passages and the fifteen sampled targets agree with the formal library and the manuscript at their locators, and no statement was found false, unsupported or departing from the filed text. There are two small corrections and two format notes, none blocking. Elaboration is not available in this lane, and the design has no Lean file yet.

Source independence: 27 passages compared with 2 sources (15 sampled targets and 6 further passages against OAI26lib, 6 passages of 6.22, 4.13 and 5.18 against OAI26TSF), no explanatory passage shared; the longest shared run is 8 words, in the two calibration clauses of 6.22, which consist of the theorem's own terms (N02); largest share OAI26lib, named by all 23 Locators lines, against 3 comparisons (4.13, 5.18, 6.22) that cite OAI26TSF, so 23 of 26 locator lines; contents compared with OAI26TSF §§12.1–12.4: independent (OAI26lib is a set of modules with no table of contents).

Research link: OpenAI (2026), Geo/Relative.lean, proves the conditional obstruction (`relative`) that EllipticRank/Production.lean applies with the sampling theorem; OAI26TSF Theorem 12.9 is the manuscript counterpart in its programme toward finite Tate–Shafarevich groups. Rests on the formal library and manuscript as read here and on the README's downstream chain.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers published/personal mathematics and importance for the veto, block and seat formula carried by openai/math, Geo/Relative, Assemble and Attic (OpenAI, 2026; unrefereed). The field is mathematics; the lowest interfaces are additive maps, finite sets and ordered fields. The previous decision-based scope assessment is retained.

## C01 — The route of 4.13(d) applies 4.11–4.12 and 4.13(a)–(b) to an action that is not a console, without saying that those sections hold for it

An implementer of the lengths of seats at every length reads, in the route of 4.13(d), citations of 4.12(b), 4.12(d) and 4.13(a)–(b); but 4.11 ends with "From 4.12 to 6.19 a console on (p, V) is fixed", and a console has dim V = 1 and ker(id + id) = ⊥, which the action ρ of (d) need not have. The statement (d) is true: the route never uses either condition before the normalisation μ(all) = dim V/2. I checked this in the library: Geo/Window.lean, Geo/Wiring.lean and Geo/Cars.lean nowhere use the console's fields `length` or `odd`; only Geo/Attic.lean does (in `hub_all` and `bounded`), as the Locators line of 4.13 already says. What is missing is one sentence.

Add to the route of (d), at its start: "The statements 4.11(a)–(c), 4.12(a)–(e) and (a)–(b) above use neither dim V = 1 nor ker(id + id) = ⊥, so they hold for ρ." Nothing else changes.

## C02 — The Check "Width zero" of 3.8 calls all of (b) vacuous at w = 0, but its third clause is the true inequality 0 ≤ 0

At w = 0 the first two clauses of 3.8(b) have hypotheses that never hold (band(i·0, 0, k), and k < m·0), so they are vacuous as the Check says. The third clause, i·w + w ≤ m·w for i < m, has no such hypothesis and reads 0 ≤ 0. Write "the first two clauses of (b) are vacuous at w = 0, and the third reads 0 ≤ 0".

## N01 — The Check "Commutation is needed in (b)" of 0.23 cites HyperfiniteLengthCategoriesPartIII §3.10, which the supplier contracts do not list

The binary product V × V is used by that Check only, so it is rightly absent from the Needs line; the entry for HyperfiniteLengthCategoriesPartIII under Exact supplier contracts would name §3.10 (binary products) as used by a Check of 0.23. The section exists in that roadmap's design under that id.

## N02 — Two clauses of the paraphrase of Theorem 12.9 in 6.22 run close to the manuscript's sentence

The clauses on the diagonal masks and on the gates extended by zero (restored in the last repair) follow the manuscript's two sentences on p. 339 (OAI26TSF lines 16863–16866) in the same order, sharing a run of 8 words. Every noun phrase in them is a term of the theorem, so I do not count this as copying; a wording further from the source would be, for instance, "the diagonal mask of each sublist of occurrences in a stack has, through Fine, actual rank the sublist's volume, and so does each activation gate between two such sublists or whole stacks, extended by zero, for the volume of its source and of its target".

## Verified sound

### The previous round's findings

| Earlier finding | Repaired passage | Assessment |
| --- | --- | --- |
| F01 (P2): the paraphrase of Theorem 12.9 omitted the rank calibration and widened the error allowance | 6.22: "whose scalar and gate arrows are generating arrows forming legal families on every allowed internal index set, which satisfies the matrix identities of its §8.1 exactly except for an error of actual rank negligible at Fine in the commutative square identity, and whose ranks are calibrated through Fine: for every sublist … the diagonal scalar mask … and for every activation test … the gate extended by zero …"; the *Hypotheses* line now names "the masks of sublists and the gates of activation tests calibrated through Fine to the volumes" | Repaired. Read against OAI26TSF Theorem 12.9, pp. 338–339 (lines 16847–16879): the four requirements, the bounds e_13, e_19, e_28, e_21, the volume in [99, 101], H0 = ⌈d^0.000001⌉ and H0/(log d)^10 all agree. The added definitions of Fine (e_9), "through Fine" and the allowed index sets agree with §12.1.1, p. 328 (lines 16329–16336; running head 328 at line 16315). |
| F02 (P2): "only κ = 0 agrees with the ready table" was false | 2.7, first Check: tones not divisible by half move the phase; "The constant tone κ = half keeps the phase but gives table(solo(f, half), f) = −bare(f)"; "A tone whose every value is a multiple of 2·half gives bare(f) itself" | Repaired. Recomputed below. The plan's test of the same claim states the three cases. |
| F03 (P2): the zero recipe's table was identified with the bare table | 1.2, Check "The zero recipe": "It is not the bare table of 2.7, which is table(solo(f, 0), f) … at (z′, x, y) the zero recipe has entry 1 and the bare table 0" | Repaired. The witness z′ exists: recomputed below from the cylinder of ObstructionToMixing §5.26(c). |

The repaired patterns were searched for in the rest of the text. The other descriptions of Theorem 12.9 (the Scope sentence "approximate matrix identities", the comparison lines of 4.13 and 5.18) state nothing the theorem does not. No other sentence equates a toned or constant recipe with the bare table: Layer 1's Examples, the Check "Tones shift solo tables" of 1.5 and the Check "Designs do not matter" of 5.15 (which uses solo(f, 0)) are correct.

### Source sample

The author flags no locator as unverified. All 15 sampled targets were read at their locators in OAI26lib (commit 25d68c0) or OAI26TSF; nothing was unreadable.

| Target | Read | Result |
| --- | --- | --- |
| 0.23 | Geo/Window.lean: proj_proj, proj_mem, mem_view, view_inf, view_sup, view_disj, dim_add, view_not, mem_not | The library proves the instances e = proj(P); the README says so and owns the general form. Its route was checked against HyperfiniteLengthCategoriesPartIII §§3.9(b)–(c) and 3.12(a)–(c) (design), which supply the abelian group of maps, elements of a range, modularity, U ≤ W with dim W ≤ dim U, and rank–nullity. |
| 1.1 | Geo/Reel.lean: spin, carry, twist, spun, spin_half, spin_period, spin_add, twist_add, turn, turn_ne, turn_single, turn_trit, turn_spin, spin_turn, glue, glue_comm, turn_glue, turn_both | (a)–(c) agree clause by clause, including the side on which the twist is taken in the two shift laws and the order of factors in turn_glue. |
| 1.2 | Geo/Recipe.lean: Path, jump, table, edge, gate, Path.pass; Geo/Glide.lean: Resident, Flash.Valid, Valid.tags | Path is validity of the id, two residences and equality of wipes, with no condition on digits; table and (a)–(c) agree. |
| 1.4 | Geo/Cross.lean: Resident.apart, Cross, paths, Path.first, Path.second, tally, vote, Cross.flip, tally_flip, square; Geo/Overpass.lean: overpass; Geo/Glide.lean: Flash.Valid.back | `square` is Square(table(t, g′), table(r, f), table(r, f′), table(t, g)), the README's order. The overpass has the stated hypotheses; the cone parameter is the library's guard, which the cover clause of Vote in the filed text of SimultaneousArithmeticRealization writes s^5. The side condition 10/M² ≤ cut·bite is the `margin` step of Flash.Valid.back. |
| 1.5 | Geo/Speed.lean: posX, posZ, posY, the three bounds, Resident.strip, Recipe.Path.speed; Geo/Solo.lean: solo, solo_phase, solo_edge, focus, solo_missing; Geo/Glide.lean: strip | (a)–(d) agree; the strip estimate has the hypotheses stated, and the side condition width_s/2 + width_t/2 + grain/2 + 3/M² ≤ total·s² is the step `gap`. |
| 2.6 | Geo/Beam.lean (strand, digit, fuel, west, east, Passes, beam, beam_good, beam_split); Geo/Farm.lean (farm, farm_card, farm_weight, farm_cover); Geo/Cast.lean (lamp, normX, normY, normZ, norm_sum); Geo/Shine.lean (tile_load, room, covers); Geo/Scenes.lean (interchanges, match_tile, select, score_add); Geo/Parade.lean (valid) | The lamp's fields, the column/row convention of a pitch, s^21000·C, (1 − s²)·C·(1 + t)^8 ≤ R, the payload and the score identity agree. |
| 2.7 | Geo/Strobe.lean: bare, test_gate, ok, theta, scan, focus_theta, focus_not_ok, coverage, start, next, final; Geo/Parade.lean: parade | (a) and the six clauses of (b) agree; g is the ready table of the parade and Q = Seat(ret_z(σ)). |
| 3.8 | Geo/Band.lean: band, ribbon, FitsBand, change, key, go, goes, maps, back, ferry, band_part, band_has, band_fit | Agree; `back` needs FitsBand at j only, as (a) says. |
| 3.10 | Geo/Parallel.lean: Switch.natural, parallel; Geo/Trail.lean: tail, no_tail, toss, toss_src, toss_dst, toss_unique, toss_natural | (a)–(e) agree, with both support equivalences in (a) and the four FitsBand hypotheses in (b). |
| 5.14 | Geo/Dial.lean: Track (rate, turn, tolerance), A_rule, rows_rule, reso_rule, tests_rule, bands_rule, cols_rule, step_rule, the two dyadic facts, the Small instances, rows_pow; Geo/Lens.lean: run, run_add, cross, wave, run_lock, phase, wave_stable, wave_zero, wave_add, wave_period, wave_half | Agree. |
| 5.15 | Geo/Aperture.lean: aperture, zoom, zoom_dim, screen, beat, subBeat, subBeat_stable; Geo/Loupe.lean: poses, note, shift, momentum, rig | Agree; the momentum hypothesis is at tolerance 1/M_c, and the proof passes to s_p² through the track's third clause, in the direction the Check describes. |
| 5.16 | Geo/Kine.lean: gap, rate, keep, good, reads, cols_rate, view_dim, loss_dim, input_dim, laser_ker, laser | Agree: parameters (reso, rate, gap 99), dim X ≤ gap(62), and loss = (dim X − dim zoom good) + dim(zoom keep ⊓ ker bare). |
| 5.18 | Geo/Select.lean: one, select; Geo/Rainbow.lean: split_run, num, num_inj, rainbow, tapestry, diagonal, num_rate, rainbow_run; Geo/Sync.lean: shared, loss, mean_loss, menu, synthesize | (a)–(e) agree, with b = res(Abar)^33 and the hypotheses of `shared` (I small, J testable and nonempty, F legal and ≥ 0). |
| 6.21 | Geo/Goal.lean: Active, Veto, Can, Goal; Geo/Relative.lean: Live.track, NeedsSampling, relative; Geo/Env.lean: Large, env | Agree, quantifier for quantifier; the proof of `relative` builds the console from the action, activity, dim V = 1 and the kernel condition, as the route says. |
| 6.22 | OAI26TSF: §8.1, p. 167 (e_j, line 8253); Theorem 11.23, p. 315; Theorem 11.24, p. 316; §12.1.1, p. 328; Theorem 12.3, p. 329; Theorem 12.9, pp. 338–339; Lemma 12.12, p. 340; §12.4.2, p. 341 (T = ⌈e_8⌉, line 16986); "Lengths of repeated copies", p. 345; "One matrix for all occurrences of a bit", p. 346 (sample points up to d^110, line 17243); "Commutativity of the completion maps", p. 347 (the J − 2I overflow rows, line 17289) | Every number, title and printed page is right, and each comparison line describes its paragraph correctly. |

### Adversarial pass

The rows cover the passages the repairs changed, the sampled targets, the headlines and the sections the remarks touch. Values are mine; for the sections no repair touched and outside the sample I relied on the previous round's rows, which carry computed values, after rereading each section.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.7 Check on tones (repaired) | half = 2: κ = 1, 2, 4 at phase 0 | κ = 1: spin_1(0) = 1 ≠ 0, the phase moves. κ = 2: spin_2(0) = 0, carry = 1, turn(2, 0, 0) = −1 against turn(0, 0, 0) = 1. κ = 4: carry = 2, turn(4, 0, 0) = 1. | The three cases are as stated | none |
| 1.2 Check, zero recipe (repaired) | a path (x, y, z) with y of step f; l < 2I with l ≠ row(y) | u = write(f.a, l, wipe(f.a, tape x)): wipe(f.a, u) = wipe(f.a, tape x), which is in the pool because x is On f.s and the two cylinders share the pool; read(f.a, u) = l < 2I ≤ rank, so u is On f.t. With z′ the stage slot of the batch of y at (f.t, u, ph x, the grid cell of z): Path(f, x, y, z′) holds; zero recipe: turn(0, ph x, ph x) = 1; bare: solo(f, 0)(y, read x, l) = none since l ≠ row(y), entry 0. 2I ≥ 2 gives such an l. | 1 against 0 | none |
| 6.22 calibration (repaired) | the zero mask on a sublist of volume 100 | actual rank 0 against 100: not equal through Fine (e_9), so excluded, as in the theorem | agrees with p. 339 | none |
| 0.23(a)–(c) | e = diag(1, 0) on ℚ²; e(a, b) = (a, 0), f(a, b) = (a, a); f(a, b) = (0, a + b) | dim range + dim ker = 1 + 1 = 2. f∘f(a, b) = (a, a) = f; e∘f = e, f∘e = f, so range(e∘f) has dimension 1 while range e ⊓ range f = 0. For the third pair e∘f = 0, f∘e(a, b) = (0, a), (e + f)²(1, 0) = (1, 2) ≠ (1, 1). | both hypotheses needed, both present | none |
| 0.24 | A empty; A = [2] with the point mass at 0; |A|ₕ not moderate; the progression | Empty: 0 = res(0)·0. Point mass: μ({1}) = 0 ≠ 1/2, not invariant. Not moderate: res(1/|A|ₕ) = 0, singletons weigh 0. Advance, second case: δ(u) = δ(s) − δ(v) = δ(s) + δ(t). F(i) = (i + 1)·c, so res(n)·|c| = |F(n) − F(0)| ≤ 4b, against res(n) ≥ 4b/|c| + 1. | route complete; quotient before residue | none |
| 1.1 | half = 3, a = 1, w = 1, x = 2; half = 2, a = −1, b = 1, x = 1 | turn(2, 2, 1) = (−1)^⌊4/3⌋ = −1 = twist_1(0)·turn(1, 2, 0) = 1·(−1). carry_(−1)(0) = −1, so twist_0(1) = 1 = (−1)·(−1); truncation would give −1. | floor convention pinned | none |
| 1.4 | two jumps a, b through m; no flash with the id of f | turn(b, m, z)·turn(a, x, m) = turn(a + b, x, z); with no flash both tables are 0 and the vote has coefficient 0 with (cover) not asked | agrees with tally and void | none |
| 1.5 strip | a = 1 + ε/s, c = M², x = a·c + a·w/2 | x − c = w/2 + (ε/s)(M² + w/2) ≤ w/2 + 2·M^(−7.999), using ε ≤ M^(−10) and s ≥ M^(−1/1000) | within w/2 + 1/M² | none |
| 2.6 | normX, normY, normZ at (a, d); the wrong sign of normY | (hop − d) + (a + d − level_s − hop) = a − level_s; with (d − hop): a + 2d − level_s − 2·hop, depends on d | score identity needs the stated sign | none |
| 3.8 | w = 3, k = 7, m = 3; w = 0; i = 5, j = 0, read = 6 | ⌊7/3⌋ = 2, 6 ≤ 7 < 9, 2·3 + 3 = 9. At w = 0: clauses 1 and 2 vacuous, clause 3 reads 0 ≤ 0. key = 0 + (6 − 5) = 1; (0 − 5) + 6 in ℕ is 6. | (b) true; the Check's word "vacuous" too wide | C02 |
| 3.10 | empty switches; pack·(I − good) ≤ I | 0 = 0; (I − good)/I ≤ 1/pack = n^(−130) | agrees | none |
| 4.13(d) | m = all; m empty; dim V = 2 | stake(all) = 1/2 gives dim V/2, the view of the stage slots; 0 = 0; at dim V = 2 a seat of stake 1/8 has length 1/4. The route uses dim V only in μ(all) = dim V/2 and the bound of μ. | true; its citations are stated for consoles | C01 |
| 5.14 | exponents | 128·500 = 64000; ·64 = 4096000; 128·1500 = 192000; 128·500·4000 = 256000000; 128·500·400 = 25600000; 128·200 = 25600 | agree | none |
| 5.16 | gaps | 64000·62 = 3968000; 64000·99 = 6336000; Abar^(−100) ≤ Abar^(−99) | agree | none |
| 5.18 | (a), (c), (e) | Abar^64·gap(99) = gap(35), Abar^33·gap(62) = gap(29), sum with gap(50) ≤ 3·gap(29) ≤ gap(25) as res(Abar)^4 ≥ 3; gap(24) − gap(25) = gap(25)·(res(Abar) − 1) ≥ gap(25); Abar^3·gap(24) = gap(21) ≤ gap(19) | agree | none |
| 6.19 (block) | toll | res(Abar)^(−5)·res(Nbar)^(−200) = res(Nbar)^(−2700) ≥ res(Nbar)^(−9500) + res(Nbar)^(−15000); 0.1665·N^(−1540) ≥ N^(−2500) since 0.1665 ≥ N^(−960) | agree | none |
| 6.20 | constants; the clock's axioms | 611·2^20 = 640679936 ≥ 640000000 > 610·2^20 = 639631360; 11/2^20 = 0.0000105 < 0.00057; idx ≤ bit, bit·idx³ ≤ Qbits_K², (bit·idx)² ≤ Qbits_K³: the four clauses of a fast clock of SamplingFromExpandingNets §1.1 | agree | none |
| 6.21 (veto) | V = 0; dim V = 2; the port's sizes | dim 0 = 0 ≠ 1, no console; at dim V = 2 the store has length about 2·res(prize) and (rough) fails by res(prize) > 0.17·res(prize)·res(Nbar)^(−38); 2^50 ≤ h′ ≤ n is nonempty as n = 2^bit is infinite | the three hypotheses have content | none |

Denominators: half, I, C, R, total and the levels are positive in the suppliers' data; 0.24 treats A empty; the deficit c is divided by only when nonzero.

### Duplication, ownership and overlap

Mathlib has idempotent endomorphisms of modules (the `IsIdempotentElem` statements of Mathlib/LinearAlgebra/Projection.lean) but no length category at a scale, so 0.23 is not a restatement. The Mathlib declarations the README cites were opened at the pin: `Int.ediv_emod_unique''` (Mathlib/Data/Int/Lemmas.lean, line 116), `Int.negOnePow` and `Int.negOnePow_add` (Mathlib/Algebra/Ring/NegOnePow.lean, lines 31 and 35), `Finset.exists_subset_card_eq` (Mathlib/Data/Finset/Card.lean, line 679) and `Fintype.equivOfCardEq` (Mathlib/Data/Fintype/EquivFin.lean, line 142); each states what 1.1 and 0.24 use. Further, the pinned Tau Ceti has no length category, stock, console or sampling property (searched by object). A search of main and of the open roadmaps for an idempotent calculus in a length category and for proportionality of additive invariant functions to internal size found nothing. The two planned statements 0.23 and 0.24 are entries of the plan whose supplier is this roadmap; each has a section of its own that says where it belongs (HyperfiniteLengthCategoriesPartIII §§3.12–3.13, HyperfiniteLengthCategoriesPartII §§4.12–4.13), and each is general (every object of every length category at a scale; every internally finite internal type). The overlap facts list no dropped id, no id only a revision defines, no conflicting head and no second copy; the roadmap is not on main.

Overlap check: read SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, GlobalAndLocalRegisters, RestrictionSpacesOfStationsPartVI, SimultaneousArithmeticRealizationPartIII; nothing shared (clocks, rigs, lasers, menus, ports, the sampling and synchrony properties are owned by SamplingFromExpandingNets and the sampling theorem by its Part II, both cited here; the other three own registers, boats and printing, and reels, which are other objects).

### Supplier order

The dependency check:

```text
candidate: ObstructionToMixingPartIII is not in the merge order yet; checked as if placed after SamplingFromExpandingNetsPartII (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 801 edges, 0 problem(s)
```

The section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (#8982 at 63c359e); SamplingFromExpandingNets (#9158 at 095dbb5); SamplingFromExpandingNetsPartII (#9109 at e04776a)
sections: 0 finding(s) against 3c5c0564d90c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. Every Needs line was read. All 45 section ids cited from ObstructionToMixing (18), HyperfiniteLengthCategories (8), its Part II (8) and its Part III (11) are headings of those designs on the board. The citations I opened for content: ObstructionToMixing §5.26 (media, cylinders, (c) with the two cylinders of a step) and §2.12(c) (no cube, for every scale, signature, category, object and internal stage); HyperfiniteLengthCategoriesPartIII §§3.9, 3.10, 3.12; SamplingFromExpandingNets §1.1 (clocks and fast clocks), §1.6 (Port, word for word the unfolding in 6.21(b)), §1.7(a) (the hypotheses the route of 5.18(e) discharges) and §4.21; SamplingFromExpandingNetsPartII §4.19(b), which ends by stating Sampling(c, V) for all data, that is NeedsSampling. For ObstructionToMixingPartII (15 ids) and SimultaneousArithmeticRealization (3 ids) only filed texts were available: their layers hold the short references 1–7, 8–10, 11–15, 16–21 and 1–6, as the Conventions say, and every cited short reference is a section of those filed texts.

### Completeness and form

Every section has its statement with hypotheses, a route, a Needs line, a Locators line and a status; every layer ends with its Dependencies; the stated forced orders (1 before 2 and 3, 0 before 4, 1–4 before 5, 5 before 6) are those of the Needs lines, and the README says which layers are independent. The Checks were each evaluated; all are true and each separates the stated object from a named wrong variant, except the wording of C02. No machine path, pull-request number, TeX delimiter or process word was found in the README, the plan or the manifest. The manifest records both cited works with the locators the README uses. The plan has 23 targets (6.22 is a comparison), 56 tests and the two planned sections; its test of the tones states the three cases.

### Headline theorems

The headlines are the veto 6.21, the block 6.19(f) and the lengths of seats 4.13(c)–(d) with 0.24. None is statable at the pins: internal types and legality, R_G, length categories at a scale, the stock of a stage, clocks and ports are in neither pinned library. The design plans a Lean file that states no theorem and names each headline with its missing carriers, which is the right form; there is no Lean file at this stage, so there was nothing to probe for padding. Elaboration: not available (this lane does not elaborate; say so in the report).

Downstream use: the goal 6.21(d) with the veto 6.21(b), 9 clauses: Large(L) → 6.20; env(L) → 6.20; an internal stock fitting env(L) → 6.20(d) and ObstructionToMixingPartII §2.10(c); every scale G ≥ EjS_2, signature and length category → HyperfiniteLengthCategoriesPartII §5.14(e), HyperfiniteLengthCategoriesPartIII §§1.2, 2.4; dim V = 1 and ker(id + id) = ⊥ → 4.11; an action of the stock → ObstructionToMixingPartII §1.1; Active(L, ρ) → 6.21(a), SimultaneousArithmeticRealization §1.2(d)–(e); clock_G fast with its track → 6.20(b), (e); Port(clock_G, V) fails → 6.19(f), SamplingFromExpandingNets §1.6(c), SamplingFromExpandingNetsPartII §4.19(b).

Downstream use: block 6.19(f), 5 clauses: a console → 4.11; a track with a fast meter → 5.14, SamplingFromExpandingNets §1.1; Sampling and Port → SamplingFromExpandingNets §§1.6–1.7; one running recipe → 5.18(e); the cube and its refutation → 6.19(a)–(e), ObstructionToMixing §2.12(c).

Downstream use: lengths of seats 4.13(d), 5 clauses: an action with injective ready gates → ObstructionToMixingPartII §1.1 and the hypothesis; node masks, seats and stakes → ObstructionToMixingPartII §§3.13, 3.14, 4.16; views and their dimensions → 4.12 with 0.23 (see C01); baskets, roofs and the switch between baskets of equal size → ObstructionToMixingPartII §4.18; proportionality → 0.24.

### Filed text

All 22 sections of the filed text of board issue 41708 were compared with 1.1–6.22, statement by statement: definitions, clauses, constants, quantifiers, statuses (T1/T2 per section and "proved in the collection's Lean development") and citations of other roadmaps are carried, the citations by the layer-numbered ids the Conventions tabulate. The renamings are those of the Notation table. In §13 the filed statement (c) stays a target and its route now passes through the added 0.24 and (d). §22 is carried with the hypotheses the filed paragraph lists. The Summary opens with the end goals the filed text names (the zeros and the rank statement for elliptic curves over ℚ, finiteness of Tate–Shafarevich groups) and the roadmaps between.

Filed text: 22 sections compared; departures: none.

## Beyond the filed text

The general sections 0.23 and 0.24, the clause 4.13(d), the polynomial reading of phase shifts in 1.1, the Checks and worked values, the definitions of Fine and of the allowed index sets in 6.22 with their printed-page locator, and the statement of which layer orders are forced.

## Not verifiable

- The designs of ObstructionToMixingPartII and SimultaneousArithmeticRealization are not on the board in the copy I had (only their filed texts), so the ids 1.1–4.21 and 1.1–1.6 cited from them were checked against the filed sections and the layer ranges, not against headings.
- The numerical side conditions the T2 routes of 1.4, 1.5 and 2.6 leave to the library (the steps closed by its arithmetic tactics) were read as statements, not recomputed.
- Elaboration is not available in this lane, and the design has no Lean file.

Automatic checks set aside as false positives: the six citations reported as found nowhere (ObstructionToMixing §1.1, ObstructionToMixingPartII §2.8, SimultaneousArithmeticRealization §1.2, HyperfiniteLengthCategories §2.4, HyperfiniteLengthCategoriesPartII §2.6, HyperfiniteLengthCategoriesPartIII §2.4) name roadmaps that are packages on the board, not on main or in an open pull request; four resolve in designs there and two in filed texts, as above.

## Source issues

- none

## For the human reviewers

- Supplier order: ObstructionToMixingPartII and SimultaneousArithmeticRealization are in the merge order under neither name and have no accepted design on the board; this roadmap cites 15 and 3 of their sections and must follow both.
- Licence: `packages/ObstructionToMixingPartIII/sources.toml` records both sources as author-page, Apache-2.0, unrefereed; the repository's LICENSE file was not opened in this review.
- The general statements 0.23, 0.24 and 4.13(d) are written here; the formal library proves only their instances (Geo/Window.lean, Geo/Attic.lean), so their routes rest on this roadmap's own argument.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "99e8136c28bc9548ed2a97d1a030796c222b7434", "job": "REV-DESIGN-ObstructionToMixingPartIII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
