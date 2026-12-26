<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45899#issuecomment-8083185172 -->
Review (claude) of 5848d24

Verdict: accepted

**Source independence:** 15 passages compared with 2 sources (the nine manuscript comparisons of 1.3, 1.5, 1.6, 2.8, 2.12, 3.13, 3.15, 3.16, 5.25 against OAI26TSF pp. 315, 338–343; the prose of 2.8, 2.9, 2.12, 1.3, 1.5 and 5.26 against the docstrings and structure comments of OAI26lib FW/Board, FW/Cube, FW/Stencil, Geo/Chip, Geo/Price, Geo/Medium), none shared; largest share OAI26lib, 29 of 38 locator lines; contents compared with OAI26lib (a tree of Lean files with no table of contents; its import order and the README's layer order agree only where the *Needs:* lines force it: 1.3 → 1.4 → 1.5 → 1.6, 2.9 → 2.10 → 2.11 → 2.12, 3.16 → 3.17 → 3.18, 5.23 → 5.25 → 5.26 → 5.27) and with the contents of OAI26TSF §§11–12 (no layer corresponds to one of its sections): independent.

**Research link:** The README and OAI26TSF §12.4 (OpenAI, 2026) place this finite design under the veto of ObstructionToMixingPartIII, which the collection's assemblies for zeros of elliptic L-functions, rank equal to order of vanishing, and finiteness of Tate–Shafarevich groups take as a hypothesis. Rests on the README's Summary and Downstream consumers and on OAI26TSF Theorem 12.9 and Lemma 12.12 as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the openai/math collection, whose files FW/Stencil, Geo/Pitch, Geo/Assign and Geo/Lanes carry the four headlines (opened at commit 25d68c0; unrefereed). Field: mathematics (finite combinatorics, real inequalities, lattices with valuations). Lowest rung: Mathlib reals, finite sets, idempotents.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: no finding. Of the earlier round's two findings, the false exponent in the comparison of 1.5 is repaired, and the dispute of the citation-form finding holds on my own test (a length-category id written after its roadmap's full name is not read as a section of this roadmap). Both earlier small corrections are applied. This round adds two small corrections (a missing locator name in 2.8, and a clause of the manuscript comparison in 3.16 whose place is §11.3.1) and four format notes, none blocking. No Lean was elaborated: this lane does not elaborate, and the design has no Lean file.

Source independence: 15 passages compared with 2 sources (the nine manuscript comparisons of 1.3, 1.5, 1.6, 2.8, 2.12, 3.13, 3.15, 3.16, 5.25 against OAI26TSF pp. 315, 338–343; the prose of 2.8, 2.9, 2.12, 1.3, 1.5 and 5.26 against the docstrings and structure comments of OAI26lib FW/Board, FW/Cube, FW/Stencil, Geo/Chip, Geo/Price, Geo/Medium), none shared; largest share OAI26lib, 29 of 38 locator lines; contents compared with OAI26lib (a tree of Lean files with no table of contents; its import order and the README's layer order agree only where the *Needs:* lines force it: 1.3 → 1.4 → 1.5 → 1.6, 2.9 → 2.10 → 2.11 → 2.12, 3.16 → 3.17 → 3.18, 5.23 → 5.25 → 5.26 → 5.27) and with the contents of OAI26TSF §§11–12 (no layer corresponds to one of its sections): independent.

Research link: The README and OAI26TSF §12.4 (OpenAI, 2026) place this finite design under the veto of ObstructionToMixingPartIII, which the collection's assemblies for zeros of elliptic L-functions, rank equal to order of vanishing, and finiteness of Tate–Shafarevich groups take as a hypothesis. Rests on the README's Summary and Downstream consumers and on OAI26TSF Theorem 12.9 and Lemma 12.12 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the openai/math collection, whose files FW/Stencil, Geo/Pitch, Geo/Assign and Geo/Lanes carry the four headlines (opened at commit 25d68c0; unrefereed). Field: mathematics (finite combinatorics, real inequalities, lattices with valuations). Lowest rung: Mathlib reals, finite sets, idempotents.

## Earlier findings, one by one

- **F01 (P2, citation form of the length-category roadmaps): not repaired, disputed; the dispute holds.** The *Needs:* lines still read, for example in 2.9, "HyperfiniteLengthCategories 2.4; HyperfiniteLengthCategories 2.5; …", and the Conventions item "Citing the length-category roadmaps" is unchanged. I tested the one risk that form carries. On a copy of the README I added `HyperfiniteLengthCategoriesPartIII 2.8` to the *Needs:* line of 1.2 (this roadmap's own 2.8 needs 1.2, so an id read as this roadmap's own would close a cycle): the section check reported 0 findings. The control, the bare id `2.8` on the same line, reported 1 finding. So an id that follows its roadmap's full name, one id per item, is not taken for a section of this roadmap, and no false edge or cycle arises. The three roadmaps are designs on the board (their sections exist: see the resolved citations below), earlier in the merge order than the place the dependency check gives this roadmap. The signs are owed once those roadmaps can be read on main or in an open roadmap pull request: N01.
- **F02 (P2, exponent of the box width in 1.5): repaired.** The Locators line of 1.5 now reads "the mass of a lane as a constant times (√d·PQ)^(−p−2)·ε^g·(BR)^d, where p = d + g and g is the number of tag coordinates: the box width BR enters with exponent d and the radius √d·PQ with exponent −(p + 2)". OAI26TSF §12.4.2, p. 342 (OAI26TSF lines 17023–17033) has these factors. At BR = 2, d = 2, g = 6: width factor 2² = 4, radius exponent p + 2 = 10 = d + 8, the exponent of P in the price.
- **C01 (page of the spectator paragraph): applied.** 1.6 cites "(pp. 342–343)", and so do the References entry and the manifest locator; the paragraph begins at OAI26TSF line 17038 (p. 342) and reaches jh/2 + o(h) and j = 3 at lines 17079–17082 (p. 343).
- **C02 (the one-index Check of 2.12): applied.** It reads "For #ι = 1, (a) reads r − e ≤ dim D, and the hypotheses give the stronger bound r ≤ dim D"; at r = e = dim D = 1 the two read 0 ≤ 1 and 1 ≤ 1. The plan's test of 2.12(a) says the same.

The repaired pattern (an exponent moved between the two dials) was looked for in the rest of the text: 3.15 writes J = ⌈I(1 + t)^(p+2)/(1 − u)^d⌉, which is the manuscript's formula (OAI26TSF line 17101, p. 343), and 3.13's 2α/(1 + t)^8 = 2·h^d/(1 + t)^(d+8) agrees with the price B^d/P^(d+8). No other passage compares these exponents.

## C01 — The Locators line of 2.8 does not name the lemma behind "a push along a hue that is not pending is the identity".

A reader who looks up the clauses of 2.8(a) in the library finds no declaration for that one among the names listed. In FW/Board.lean the clause is `push_self` (a push along a hue whose count is full returns the board); the line lists push_zero, push_add, push_comm, push_off, push_glyph and push_move, and push_off is a different fact (the count at a hue other than the pushed one is unchanged). Add push_self to the Locators line of 2.8, line 325; the clause "pushing i changes neither whether a hue j ≠ i is pending nor its glyph" also uses push_glyph_off, which could be named beside push_glyph.

## C02 — "reversing one axis at a time" is in the manuscript's §11.3.1, not in §12.4.2.

The Locators line of 3.16 (line 559) says that OAI26TSF §12.4.2 builds each step by the design of Theorem 11.23 (p. 315), "reversing one axis at a time". §12.4.2 (p. 341, OAI26TSF lines 16979–16981) only says that it uses the design rule of Theorem 11.23 and its proof; the reversal of the interval relation one axis at a time is described where that proof is outlined, §11.3.1 on p. 317 (OAI26TSF lines 15776–15778). Give that clause its own locator, "(§11.3.1, p. 317)", in the line and in the manifest entry. The comparison itself is right, and the filed text has the same sentence.

## N01 — The length-category citations take their section signs once those three roadmaps are readable.

On the *Needs:* lines and in the Dependencies paragraphs of 0.29 and 2.9–2.12 the ids of HyperfiniteLengthCategories and its Parts II and III stand without a sign (about 80 ids). That is harmless today (the test above), but the house form is the signed one; the package or the port restores it, and the Conventions item that explains the unsigned form then goes.

## N02 — "environment" has a second meaning in the family that the list of homonyms omits.

ActivationOfProjectedProducts §1.1(a) calls an environment a number field with a scene, costs, a kit and units; here (0.28(a)) it is a tuple (d, s, zmin, M, ε). A line in "Words with other meanings" would spare a reader of both roadmaps the confusion.

## N03 — The plan lists 2.12(d) as needing the packing entry, but its prerequisites do not.

In `design/plan.json` the entry packing-by-relative-rank has `neededBy` 2.12a and 2.12d, while only the target 2.12a carries the prerequisite `gap:packing-by-relative-rank` (2.12d reaches it through target 2.12a, as the README's route says). Make the two lists agree.

## N04 — The title of the second Check of 2.12 reads as the opposite of what it shows.

"*No 2-torsion is needed.*" shows that the hypothesis ker(id + id) = ⊥ cannot be dropped; "The hypothesis on 2-torsion is needed" would say so.

## Verified sound

**Sample.** All fifteen sampled sections were checked against the library's files at commit 25d68c0, statement by statement (signatures and definition bodies read; nothing built), and the manuscript comparisons against OAI26TSF at their pages. No locator was flagged by the author as unverified. A script matched every declaration name on every Locators line of the README against its file: all are present (the fields of Cube and the lemma erase_move, which the line of 1.2 places in Geo/Pitch.lean, included).

| Section | Read | Outcome |
| --- | --- | --- |
| 1.3 | Geo/Chip.lean (chip … oy, q_add, q_pow, x_add, y_add, qy, collision, x_close, y_close, ox_small, oy_small); Geo/Pitch.lean (P, B, defect, P_tight, B_tight, P_rise, B_le, Move.P_eq, Move.B_eq, Move.defect_eq, Move.reciprocity); OAI26TSF p. 342 | definitions and (a)–(d) agree, with the hypothesis s_i = 0 on the defect formula and none on reciprocity; the manuscript's dials are sums over a signed list with a dummy width, as said |
| 1.4 | Geo/Defect.lean (drift, pair, pair_hi, identity, estimate, clear_close, clear_bound, clear_dial, defect_rule) | constants 1000·N^(−180), N^(−187), 2·N^(−186), 2000·N^(−180), 1000·N^(−80), N^(−139) agree; n_fog = 0 where stated |
| 1.5 | Geo/Price.lean (lanes, price, ratio, one_toll, one_tax, ratio_toll, toll_01, tax_01, price_le, loss, one_loss, clear_loss, fog_loss, fog_lead); OAI26TSF p. 342 | agree; fog_lead uses pair of erase_fog of the source, as written |
| 2.8 | FW/Board.lean, FW/Vertex.lean; OAI26TSF Definition 12.10, p. 339 | Compat, Board, push, terminal, one, pair and the three counts agree; C01 |
| 2.9 | FW/Cube.lean (Scene, pop, Skeleton, Pack, Cube) | the five pack conditions and the twelve cube conditions agree, exponents 200 and 2 included |
| 2.12 | FW/Stencil.lean (finite_peel, Pattern.*, Cube.absurd); OAI26TSF Theorem 12.9 p. 338, Lemma 12.12 and Definition 12.13 p. 340 | (a), (b), (c) agree; (d) is what Cube.absurd's last step proves; the manuscript's lemma is about a ℚ-linear abelian category with a faithful length, as said |
| 3.15 | Geo/Fraction.lean; OAI26TSF p. 343 | agree; the library's bound β ≤ 1 and beta_le give β ≤ α |
| 3.16 | Geo/Funnels.lean, Geo/Engine.lean; OAI26TSF pp. 315, 341 | agree, ceiling buckets and liveness included; C02 |
| 3.17 | Geo/Assign.lean | agree; injectivity needs assignment and tail together, as stated |
| 3.18 | Geo/Tiles.lean | agree, 4·field/K and A^(−495) included |
| 4.20 | Geo/Sample.lean (Atlas, Regular, regular, Covered, uncovered) | agree; fine and n ≤ s^(−10000) for (a), fine and regular for (b) |
| 4.21 | Geo/Clarity.lean, Geo/Decoder.lean | agree; boosted_probe needs Good at both points, robust needs Clear and m < 4A |
| 4.22 | Geo/Tone.lean, Geo/Score.lean | agree; the library chooses zsep from zsep_exists, and (d) holds (below) |
| 5.24 | Geo/Folio.lean | agree |
| 5.25 | Geo/Frames.lean; OAI26TSF Definition 12.14, p. 342 | tapeLight, Space, lights and the masses agree; width c = d^0.59 in the manuscript, cat = n^90 = d^0.45 here |

Also read outside the sample: Geo/Medium.lean (the six axioms of a medium, as in 5.26), Geo/Retention.lean (4.19), Geo/Relative.lean (`relative`, from the sampling hypothesis to the goal) and Production.lean (`production` applies it to the collection's sampling theorem), which bear out the status the Downstream consumers give Part III's headline. The twenty files of the sample contain no `sorry` and no axiom.

**Adversarial table** (values computed in this round; the unsampled sections rest on the earlier round's rows, which carry computed values, and on the checks listed after the table).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.3(d) reciprocity | P(e) = 21/10, B(e) = 19/10, q(s_i) = 3/2, q(k) = 5/4 | P(s) = 13/5, B(s) = 47/30, P(t) = 119/40, B(t) = 43/30; left 5593/1200 − 5590/1200 = 1/400; right (1/4)(1/100) = 1/400; without q(k): 1121/1200 | holds; q(k) needed | none |
| 1.3(d) defect at s_i = 0 | P = 21/10, B = 19/10, q(k) = 5/4 | both sides 11/200 | holds | none |
| 1.3(c) B ≤ 2 | a full non-fog hue | y(n_i) ≥ path(w) − path(spec)² ≥ path(w) − path(cat) ≥ ox, as (log 2)²N^(−120) ≤ log 2·N^(−110) | holds | none |
| 1.4(a) | terminal counts; n_red = n_blue = 0, n_mark = marker | 96(log 2)² = 46.1235 ≤ 1000; pair = 0 | both ends | none |
| 1.4(c) | fog move from a fog-free shape | 2000·N^(−180) + 3·log 2·N^(−60)·1000·N^(−80) = 2000·N^(−180) + 3000·log 2·N^(−140) | ≤ N^(−139) | none |
| 1.5(a) | the instance of 1.3 | 1 − toll = 5590/5593 = q(k)(B(t)/B(s))(P(s)/P(t)); 1 − tax = 104/119 = P(s)/P(t) | holds | none |
| 1.5(b) | a = 1/1000, n = 100 | 1 − 0.999^100 = 0.095208 ∈ [0.09, 0.1] | holds | none |
| 1.5 comparison (repaired) | BR = 2, d = 2, g = 6 | (BR)^d = 4; p + 2 = 10 = d + 8 | agrees with the price | none |
| 1.6(b) | general counts | both sides ((log 2)³/2)(N^(−40) + (n_red + n_blue − w)·n_mark·N^(−260)) | identity | none |
| 2.8 | glyph (0,0,0) against all 4096 | cross 0, 1, 2, 3: 3375, 675, 45, 1; orthogonal partners 3420; pair(red,y,mark,x): count 1; pair(red,x,blue,x): count 1 − 1 = 0 | Checks true | none |
| 2.9 | V = 0 | |unit| ≤ signal/pop and |unit − 48·signal| ≤ signal/pop give pop ≤ 1/24 | no cube on 0; (mist) is not vacuous | none |
| 2.11(e) → 2.12 | the four boards | r = (σ − 8δ) − 12δ = σ − 20δ; e = (σ + 3δ) − (σ − 8δ) = 11δ | the hypotheses of 2.12(d) | none |
| 2.12(b) | cross 3, 2, 1, 0 | coefficients 2, 1, 0, −1; with id + id = 0 the diagonal is 0 | 2-torsion hypothesis needed | N04 |
| 2.12(d), (c) | 4096 glyphs, 49 slots | 4096·(20 + 4096·11) + 147 = 184631443; 4096 − 2352 = 1744; quotient 105866.65 < 10^6; non-orthogonal pairs contribute D(⊥, Q) = 0 ≤ 11δ, which needs δ ≥ 0 | holds; σ > 0 not used in (d) | none |
| 2.12(a), #ι = 1 (repaired) | r = e = dim D = 1 | 0 ≤ 1 and 1 ≤ 1 | holds | none |
| 0.29 | three lines in K², Y = 0; chain in ℤ × ℤ | 3 − 3 = 0 ≤ 2, −6 ≤ 2, 3 ≤ 2 false without e; (1, −1) ≤ (1, 0); route: increments r − j·e sum to n·r − (n(n − 1)/2)·e | holds; e-term needed | none |
| 3.13(a) | bounds of 1.3 | t ∈ [0.2773/d, 0.9334/d], u ∈ [0.1373/d, 0.4621/d] | inside [1/(100d), 100/d] | none |
| 3.14(b) | t + u ≤ 1/100, t/u ≥ 3/5 | (3/5)(0.02)/1.01 = 0.01188/d ≥ 0.011/d; (3/5)(0.99/1.01) = 0.588 ≥ (3/5)(11/12) = 0.55; target ≥ 10K/11 | T ≥ 1; rate in [11/20, 11/10] | none |
| 3.15 | tail | I − good ≤ (A^(−38) + N^(−138))·I ≤ I/n^130 | pack·(I − good) ≤ I | none |
| 3.16(a)–(d) | every (A, K, T, bypass, d) with A ∈ {3,4,5}, K ∈ 5..9, K/T ∈ [11/20, 11/10], bypass ∈ {1,3,5}, d ≤ 3: 837 cases, my own program | widths in [A, 4A]; no emit at rate ≤ 1, no take at rate ≥ 1; |rate·send − k| ≤ 2; (send, step) injective on live pairs; steps stay live: 0 failures | holds | none |
| 3.16(d), floor in place of ceiling | K = 7, T = 9, width 4 | 3 buckets, divby 28/9; tickets 0 and 3: stamp 0, digit 0 both; with 4 buckets digits 0, 1, 2, 3 | the Check's counterexample is right | none |
| 3.16(b) | take and emit | take: 2g + 1 < 2m, ⌊a/2⌋ < ⌊(e + 1)/2⌋; emit: ⌊g/2⌋ < ⌊(m + 1)/2⌋, 2a + 1 < 2e | holds | none |
| 3.17 | the same 837 cases | (assign, tail) injective on Pass × RID; state(i + 1) = advance with probe(a, i): 0 failures | holds | none |
| 3.18(d) | identity | ymid(τ) − knot_K(field, k) = ((rate·τ − k) + (rate − 1)/2)·field/K; |·| ≤ 2 + 0.225 ≤ 4; span + 4·field/K ≤ 500/(dK) | holds | none |
| 3.18(a) Check | row = side + span | h/2 + field/2 − span ≤ 1/2 | holds | none |
| 4.20(a) | k = A^400, ε = A^(−47) | log #J ≤ log 2 + A^47 < 2·A^306 = 2kε² | hypothesis of the sampling theorem holds | none |
| 4.20(b) | uncovered g | deficit > A^(−40) − A^(−47) ≥ A^(−44); frequency ≤ 2·A^(−141) ≤ A^(−130) | holds | none |
| 4.21 | faces; probes 0, 1 | 8·A^901·N^200 = A^(901.4…) ≤ A^950; boosted in [−1/2, 1/2] or [7/2, 9/2] | holds | none |
| 4.22(b) | weights | Σ_(m>i) 2T·volume(m) ≤ 4T·s^500·volume(i) < volume(i)·gap, as 8u·s^400 < span² | holds | none |
| 4.22(d) | an arbitrary separator | the tone comparison uses only b ≤ left ends of the cells with τ < send, right ends ≤ b for the others, and |b| ≤ 1 (for the bound 2) | every separator | none |
| 5.24 | N = 2^40 | 4·(140·40 + 1) + 48 = 22452 < 40000 | holds | none |
| 5.25 | 2000 random pairs of glyphs | detect(g)(spread(h)(1)) = cross(g, h) mod 2 in all; masses 2^(cat+w), 2^(cat+47w), 2^(cat+marker), 2^(cat+spec); #Space exponent 4cat + 48w + marker − w + spec | holds | none |
| 5.26(b)–(e) | an arbitrary medium | x ↦ (wipe(a, x), read(a, x)) and (z, k) ↦ write(a, k, z) are inverse by the second, third and fourth axioms; the other pending hues by the fifth | only the axioms and #tapes = lanes(blank) are used | none |
| 5.27 Check | a step along i | bits ≥ s_i + full_j − w ≥ s_i, so lanes(s)/I is a power of two | no rounding in bypass | none |

Unsampled statements I recomputed without a row above: the calculus 0.28(c)–(e) with its four Checks, (1 + a)(1 − a/2) ≥ 1 on [0, 1] included; the budgets of 1.1 at N = 2^40 (1109.04 against 30.26; 1120.55 against 2494.96); the grid counts 1.7(c) with the Checks n = 3, l = −5/2, u = 1/2 (count 1 against 2) and the two knots; the write identities and masses of 5.23 with its three Checks; the exponents of 2.10 (pop^141/pop^200, pop^100/pop^120) and the bounds 2.11(a)–(e).

**Library declarations opened at the pin.** `Real.abs_exp_sub_one_sub_id_le` and `Real.add_one_le_exp` (Mathlib/Analysis/Complex/Exponential.lean; the first needs |x| ≤ 1), `one_add_mul_le_pow` (Mathlib/Algebra/Order/Ring/Pow.lean; −2 ≤ a), `Finset.dens` and its eight cited laws (Mathlib/Data/Finset/Density.lean and Mathlib/Algebra/BigOperators/Field.lean; `dens_univ` under `Nonempty`), `Fintype.card_piFinset` and `Fintype.card_pi` (Mathlib/Data/Fintype/BigOperators.lean), `Nat.ModEq.eq_of_abs_lt` (Mathlib/Data/Nat/ModEq.lean; the difference is taken in ℤ), `IsIdempotentElem.isCompl` and `Submodule.prodEquivOfIsCompl` (Mathlib/LinearAlgebra/Projection.lean), `AddMonoidHom.toIntLinearMap`, `Nat.card_prod`, `Nat.card_pi`, `Nat.card_congr` (Mathlib/SetTheory/Cardinal/Finite.lean), `Finset.sum_range_id_mul_two`, `IsOrderedAddMonoid`. All exist. The README attributes no backticked name to this roadmap.

**Cross-roadmap citations resolved.** On main: ApproximateNashEquilibria §3.1 (a k-uniform x′ supported in the support of x with x·f − ε ≤ x′·f for every f of a finite family with values in [0, 1], under log |J| < 2kε²: what 4.20(a) uses); SieveMethodsAndPrimePatterns §0.11a (Davenport's estimate; n = 1, H = 1 gives error 1 for a closed interval). At open heads: ContinuousRankLatticesAndFiltrationsPartIII Conventions and §2.1(b), (d), (e) and §2.3; ActivationOfProjectedProductsPartII §4.14(e) (the knot formula, bound, cover, gap and uniqueness, as the contract says). In the board's designs: HyperfiniteLengthCategories §§0.14, 2.4, 2.5, 3.6, 3.7, 4.9–4.11; HyperfiniteLengthCategoriesPartII §§1.1, 1.2 (with its Check "at ⊥, moderate means finite"), 2.6(a)–(b), 2.7(d), 4.12(b), 5.14; HyperfiniteLengthCategoriesPartIII §§0.21 (the laws of §§2.1 and 2.3 read in Γ), 1.2, 2.4, 2.7, 2.8(a), 3.9(c) (modular law, strict increase), 3.12(b)–(d), 3.13(a), (c), 3.14(b), 4.15(b)–(c), 4.17(c), 5.19(b), 5.20(a)–(c). Each exists and states what is used. SamplingFromExpandingNetsPartII §4.19(b) exists at its open head (Downstream consumers).

**Planned sections.** Both entries of the plan have this roadmap as supplier and a section of their own that says where it belongs: 0.28 (with SimultaneousArithmeticRealization, a design under review that the merge order does not hold) and 0.29 (with ContinuousRankLatticesAndFiltrationsPartIII §2.3, an open pull request). 0.29 is general (any lattice with ⊥, any linearly ordered abelian group, neither v(⊥) = 0 nor modularity of the lattice). No roadmap on main or open states Up and Close, a valid environment, the packing inequality, the stencil inequality or the coder (searched by object).

**Duplication and overlap.** Mathlib's density laws, Bernoulli's inequality and the idempotent decomposition are cited, not restated; 1.7(a) states only the product formula. The pinned Tau Ceti is not used.

Overlap check: read SamplingFromExpandingNetsPartII, RestrictionSpacesOfStations, ActivationOfProjectedProductsPartIV, ActivationOfProjectedProductsPartV and RestrictionSpacesOfStationsPartIII (the two other lists are empty); nothing shared: each cites the length-category calculus from HyperfiniteLengthCategories and its Parts, as this roadmap does, and their banks, plates, prisms, lexicographic scores of spots and sampling rigs are other objects than the cubes, coder, tiles and media here.

**Order and sections.**

    candidate: ObstructionToMixing is not in the merge order yet; checked as if placed after ActivationOfProjectedProductsPartII (the intake inserts it when its design is accepted)
    depcheck: 142 roadmaps, 703 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
    sections: 0 finding(s) against ba9855c7ab8f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD and no CYCLE line. Every section has a *Needs:* line; 1.6 needs 1.7 and 1.7 needs only 0.28, so the forward reference closes no cycle. No supplier is on the list of roadmaps never to cite.

**Headlines and downstream use.** The Summary's four headlines are 2.12(c) with 2.12(d), 1.3(d) with 1.5(a) and 1.6(c), 3.17(c), and 5.26(d); each is stated in its layer with the same hypotheses. The design has no Lean file; the Conventions say which of them the companion file will state against Mathlib and that Layer 2 is not statable at the pins (internal types, R_G and length categories are missing there), which is right at the pins.

Downstream use: no cube exists (2.12(c), applied by ObstructionToMixingPartIII), 6 clauses: scale, signature and length category → HyperfiniteLengthCategoriesPartII §1.2 and HyperfiniteLengthCategoriesPartIII §§1.2, 2.4; object and subobjects with dim in R_G → HyperfiniteLengthCategoriesPartIII §3.9; internal stage and scenes → 1.1, 2.8, HyperfiniteLengthCategories §§2.4, 2.5; cube → 2.9; the leakage bounds → 2.10, 2.11(e); the contradiction → 0.29, 2.12(b), (d).

Downstream use: assignment and tail determine pass and tile index (3.17(c), used by both later parts), 5 clauses: rise → 3.13; rate and bypass → 3.14; schedule, liveness, one-step injectivity → 3.16(a), (b), (d); assign and tail → 3.17; the count of tails → 3.16(a).

Downstream use: #Lanes(s) = 2^(bits(s) + 4cat) for every medium (5.26(d), (e)), 5 clauses: boards, blocks and ranks → 2.8, 5.24; medium → 5.26 (its definition; existence 5.26(a) from 5.23, 5.25); Lanes(s) → 5.26; lanes(s) → 1.5; the doubling along a step → 5.26(b), (c) and 1.5(a).

Filed text: 27 sections compared, with the scope, status, ownership and notation paragraphs and the fields on the library and the sources; departures: none.

Notes on that comparison (the filed text of board issue 41706): the statements, constants, quantifiers and statuses of §§1–27 are carried in 1.1–5.27 with their clause letters; the end goal of "Why it matters for the library" opens the Summary. The filed citations of SimultaneousArithmeticRealization §§1(a) and 3 are carried as section 0.28 of this roadmap, because that roadmap cannot be a supplier yet; the row of the design's report says so, and the plan records it. The filed addition to ContinuousRankLatticesAndFiltrationsPartIII §2.3 "written here" is 0.29, with the filed weak form kept as 2.12(a). §11(c)'s modular law is cited at HyperfiniteLengthCategoriesPartIII §3.9(c) (the law for subobjects) beside the filed §2.7. Routes differ from the filed ones in two harmless places (the exponents pop^130 and pop^100 in 2.10(e), where the filed route has the weaker pop^129 and pop^101; the third budget of 1.1(c)); no statement changes. Beyond the filed text the design adds 0.28 as a stated section, 2.12(d), 4.22(d), 5.26(e), 5.27(d) and the Checks; each was verified above.

## Not verifiable

- The library was read, not built: that every cited declaration has a closed proof term rests on the files containing no `sorry` and no axiom (checked on the twenty files of the sample), not on a compilation.
- SimultaneousArithmeticRealization has no design in the board checkout I could read; only its filed text, where environments are §1 and the logarithmic comparison §3, both in its Layer 1. That its design numbers them §§1.1(a) and 1.3, as 0.28 says, follows from the family's numbering rule and was not read.
- The repair's statement that the unsigned and the signed forms give identical lists of stated edges was not reproduced in full; I reproduced only that an unsigned id is not read as this roadmap's own.
- Elaboration: not available (this lane does not elaborate), and the design has no `Suggested.lean`; no one-tactic probe applies.

## Source issues

- none

## For the human reviewers

- Licence: the manifest records openai/math at commit 25d68c0 as Apache-2.0 with the copyright line of its appendix unfilled (the filed text says so); I compared wording only and did not audit the licence.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5848d2426fea92ec8e515e43efc8fd256688c95a", "job": "REV-DESIGN-ObstructionToMixing~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
