<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46403#issuecomment-8091864234 -->
Review (claude) of 40a8a7b

Verdict: needs_changes

**Source independence:** 13 passages compared with 2 sources (eight comparisons with OAI26TSF, five definitions with the docstrings of OAI26lib), one clause of 14 words close to its source (N01), none else shared; largest share OAI26lib, 22 of 33 locators; contents compared with OAI26lib (a file tree with no order of its own: each section corresponds to one to three files, as the filed text assigns them, in an order the needs lines force except that Layers 3 and 4 do not need each other) and with OAI26TSF §13.2.5, whose four paragraphs treat in turn what Layers 2–5 treat while Layers 0, 1 and 6 have no counterpart there: independent.

**Research link:** 5.19(b) and 6.20 are the first half of the extraction theorem for Gaussian flags, OAI26TSF Theorem 13.5 (OpenAI, 2026), which the README's Summary says feeds the collection's assemblies on Tate–Shafarevich groups and on elliptic L-functions; 4.11 is a lattice form of Fano's theorem, 1.1(a) the CN inequality. Rests on the README and on OAI26TSF §13.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for OAI26TSF and OAI26lib (OpenAI Math Release, unrefereed; openai/math at 25d68c0, read), which carry 5.19(b) and 6.20; 0.21, 0.22 and the lattice Fano inequality generalise Shoal, stop and Two.fano by the same proofs. Field: mathematics. Author names: none match.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) 2.6(b) asks for small energy at every permutation focused on S, where the filed statement and the library ask it only of the permutation σ itself, and the routes of 2.7(b) and 5.18(c) have only the latter

   An implementer who proves 2.6(b) as written (line 292) cannot then prove the gate clause of Surf in the bundle theorem, which is a step of the headline 5.19(b). As written, 2.6(b) reads: X reads its masks, σ is pure on S, and E_X(S)(align τ) is T-small against m *for every τ focused on S*; then E_X(S)(align σ) is T-small. The filed text (board issue 42166, §6(b)) says: "E_X(S)(align g) is T-small against m whenever g is focused on S" for the same g, and the library agrees: in Reef/Drag.lean, gate_of_focus takes `Pure g S` and the single implication `Focus g S → Small T m (cost (X S) (align g))`. The design's own route for (b) (line 297) proves exactly this form: a pure σ either fixes the coordinates in S, where the energy is 0, or is itself focused on S.

   The difference matters where the statement is used. In 2.7(b) (line 318) the gate clause is wanted for σ ∈ f pure on S′, and what is known is the energy of the one permutation push(u, σ) = φ(c) when it is focused on block S′ (2.5(c), which speaks only of values φ(c) of the file); nothing bounds the energy of an arbitrary τ focused on S′. The same holds in 5.18(c) (line 612), where only the permutations of the menu f are controlled. Instance: A with two points, S = A, a menu f = {σ}; a board may have E_X(S)(align σ) small and E_X(S)(align τ) of order dim V for another τ focused on S, so the hypothesis of the README's (b) fails while the filed (b) applies.

   The smallest change is the hypothesis of (b): "If X reads its masks, σ is pure on S, and E_X(S)(align σ) is T-small against m in case σ is focused on S, then E_X(S)(align σ) is T-small against m." With it the instance above is covered and the routes of 2.7(b) and 5.18(c) go through as written. The one-line statement of 2.6 in the plan ("smallness of energies at focused permutations gives it at pure ones") should say "for the same permutation" too.

**Summary.** The design carries the twenty filed sections faithfully, and every statement of the sample that I recomputed is true and agrees with the formal library at its locator; one statement does not: 2.6(b) is stated with a stronger hypothesis than the filed text and the library give it, and in that form the routes of the bundle theorem (2.7(b)) and of the locating step (5.18(c)) cannot use it. That is the one finding (P2). There are seven small corrections and four format notes, none blocking. No Lean file exists at the design stage and this lane does not elaborate.

## C01 — The bare relation ≼ of 2.4(c) and 2.5(a) is never defined

In 2.4(c) (lines 232 and 236) and 2.5(a) (line 265) the comparisons are written with ≼ and no subscript. The README defines ≼_v(pebble) (in 2.2) and the relation ≼ between cut arrays (in 4.12), which is a different one; the filed text fixes the bare sign in its notation paragraph ("≼ at g = 2", from HyperfiniteLengthCategoriesPartII §1.1). The route of 2.4(c) treats it that way (a standard constant c₀ is absorbed). Add to the Conventions, or to 2.4, that ≼ without subscript is ≼_2 of HyperfiniteLengthCategoriesPartII §1.1.

## C02 — The comparison of 2.4 calls the manuscript's r a radius; it is a number of columns

The comparison in 2.4 (line 247) says the manuscript "maximises a weak L^p norm of a score divided by a power of the radius". In OAI26TSF, paragraph "Finding a scale with positive mass away from zero" (OAI26TSF lines 18024 and 18035), v_r is the score difference for a list of r independent columns and the quantity maximised is the weak norm of v_r divided by r^(3/4), over positive r within the padding limit; r is the length of the list, as the comparison of 2.7 says correctly ("takes r columns as one unit"). Write "divided by a power of the number r of columns".

## C03 — Two paragraph locators stop a page short

The comparison of 2.7 cites the paragraph "Finding a scale with positive mass away from zero" at p. 361 for the grouping of r columns into a unit and the division by a and m; that sentence stands on p. 362 (OAI26TSF line 18042, after the running head of p. 362). The comparison of 3.10 cites "Grading by the scores at one vertex" at p. 362 for the offset on equally spaced points; that sentence is on p. 363 (OAI26TSF line 18118). Give the paragraphs as pp. 361–362 and pp. 362–363, in the two comparisons, in the References and in the manifest.

## C04 — Scope and ownership says the lattice form of Fano's theorem "is stated by ProjectiveConfigurationTheorems"

The third bullet of Scope and ownership (line 693) reads as if ProjectiveConfigurationTheorems had the section; on main its Layer 1 ends with §1.3 (Fano's theorem on diagonal points) and has no lattice inequality. The supplier contracts say it correctly ("a section the package adds at the end of its Layer 1"). Say the same in the scope bullet: the lattice form is the section this roadmap adds to that Layer 1.

## C05 — The Formal-statements bullet promises Lean statements that would be padding

The bullet (line 71) says the companion Lean file will state 0.21, 0.22, 4.13(a) "and the finite forms behind 2.2(c), 2.3, 2.6(a), 4.13(c) and 5.15(b)". 4.13(a) is Mathlib `IsModularLattice.sup_inf_le_assoc_of_le` followed by two order steps (its route, line 112, is three inequalities), and the finite forms are identities of maxima, powers and injections that hold by a computation; none of them is a headline. The statable headlines are 0.21 and 0.22 (and the lattice form of Fano's theorem, whose signature goes with the supplier's unit). Reduce the bullet to those; the README keeps the others as targets.

## C06 — The needs lines of 4.12 and 4.14 omit the sum of flags

4.12(b) states bounds for mark(X + Y, ·) and 4.14(a) states d(a + c, b + d)² ≤ quadGap(a, b, c, d); the sum of flags and its cuts are HyperfiniteLengthCategoriesPartIV §1.4(d), and the cuts X_t are §1.2 there. Neither needs line (lines 462 and 515) lists them; 4.12 lists only §3.9 of that roadmap. Add HyperfiniteLengthCategoriesPartIV §§1.2 and 1.4 to 4.12 and §1.4 to 4.14, and to the layer's Dependencies.

## C07 — The section ids of ExtractionOfGaussianFlags and its Parts II and III are expectations, and the Conventions state them as facts

The Conventions (line 33) say "For ExtractionOfGaussianFlags, Layer 1 holds §§1–2, Layer 2 §§3–9 and Layer 3 §§10–14", and likewise for Parts II and III. These three roadmaps are filed targets on the board with no design: no README assigns those layers yet (the five HyperfiniteLengthCategories designs do exist, and I found each cited id there). The sentence that follows ("Where one of these roadmaps numbers its section k otherwise …") already makes the citations safe for a reader; say in the same place that for these three the layers are those their filed texts give, to be confirmed when their designs exist. The package must then resolve every id of the three again. Related, for whoever places this roadmap: its needs name Parts I–III, which the merge order does not list yet, so it must be placed after them, not only after SamplingFromExpandingNets.

## N01 — One clause of the comparison of 2.7 is the manuscript's sentence nearly word for word

"takes r columns as one unit and divides scores by a and masses by m" (line 320) shares eight consecutive words with OAI26TSF line 18042 and follows its clause order. It is short and the content leaves little room, but a rewording ("rescales scores by 1/a and masses by 1/m after merging r columns into a unit") costs nothing.

## N02 — The Check of 5.19 gets equality |f|ₕ = |l|ₕ + 1 from one fact where two are needed

The Check (line 644) says equality holds "unless braid is already of the form push(w, σ)". It also needs σ ↦ push(w, σ) to be injective on l (it is: on has one point and site is injective). The library's augment concludes only that |f|ₕ is locTier-moderate, which is all 5.19(b) uses.

## N03 — "Words with other meanings" could name the marks of SamplingFromExpandingNets

mark(X, t) of 4.12 is told apart from the marking of HyperfiniteLengthCategoriesPartIV §3.8; SamplingFromExpandingNets §2.12 also defines "marks" (antitone families of subobjects with a denominator), a third object in the same family of roadmaps.

## N04 — The quotient of 0.21 has a Mathlib carrier

L_N is Mathlib `Antisymmetrization` of the preorder ≼ (the library's Shoal is defined that way). Naming it in 0.21 or in the Mathlib contracts would fix the carrier of the planned Lean statement.

## Questions for the author

- Is there a published statement of the lattice inequality of 4.11 (for subspace lattices in characteristic ≠ 2, or as a lattice identity distinguishing characteristic 2)? The supplier unit the package adds may cite a source only with a locator one of the two READMEs already gives; none is given, so the unit will rest on its written derivation. I did not search the literature and raise nothing on it.

## Verified sound

**Principles.** No route-specific shortcut found: 0.21, 0.22 and the lattice form of Fano's theorem are stated in their general forms and the filed cases kept beside them (4.12(a), 4.13(b), 4.11(b)). No roadmap is re-planned; no algorithm; no sorry'd data or `set_option` (there is no Lean file). No machine path, no LaTeX delimiter, no pull-request number in the README.

**Sources: the sample.** I read the library at commit 25d68c0 file by file for the fifteen sampled sections, and the manuscript at its locators.

- 0.22 / 4.13(a)–(b): Reef/Trio.lean (slice, stop). Thresholds 1/10, 3/10, 8/10, hypotheses (xor), (ind), the six bases and the final basis (d, e, g) as in the route. The library's stop is over ℝˢ; the proof uses only `norm_num` inequalities among those rationals.
- 1.1: Grade/Pay.lean (bend, bend_nonneg, cat_mid, bend_le, bend_trim, d₁_mid_le, bill, sum_fat, excess_center, loss, loss_nonneg, loss_zero_bound, loss_center_bound, loss_edge): statements as written, including 16·r·(bill/ht) and 16·(r + ht)·(bill/ht).
- 2.4: Reef/Contest.lean (toe, radius, share, echo, prize, contest, Winner, winner) and Reef/Winner.lean (bang, shock, fits, saturated, best', tuning, ampR, mass, size, damp): as written.
- 2.5: Reef/Zoom.lean (zoom_ex, zoom_win, zoom_fee, zoom_escape, zoom_tail) and Reef/Wake.lean (zoom_d2, zoom_perm, zoom_gate, zoom_rect, zoom_loud): as written.
- 2.7: Reef/Bundle.lean (furnish, bundle): as written.
- 3.9: Reef/Float.lean (Float, Float.surf), Reef/Center.lean (Nest, sewBox, prints, nest_dim, nest_ex, nest_d, nest_pivot, Weir.stack, Weir.float): as written; prints is res of the number of shifts.
- 3.10: Reef/Drop.lean (drop): as written.
- 4.11: Reef/Two.lean (Two, mono, epi, stack, half, Fano, Two.fano, Two.dual): as written.
- 4.12: Reef/Shoal.lean (Fish, loss, the Preorder, plus_mono, meet_mono, Shoal, its Lattice, BoundedOrder and IsModularLattice instances, fano, dual, emit, the instance on the product with the order dual), Reef/Mark.lean (Pool, mark, mark_antitone, mark_le, mark_disjoint, mark_bot, strip, mark_near, mark_join, mark_absorb, mark_light), Reef/Overlap.lean (topHit, bottomHit, Quiet, faces, disj, reindex): as written.
- 4.13(c): Reef/Beam.lean (Pier, fst, snd, thd, braid, pair, pure, castForm, At, beam, xor): as written.
- 4.14: Reef/Span.lean (Silent, traceCut, light, addGap, link, upcost, below, first, second, over, braided), Reef/Chime.lean (note, tone, hush, loud_bound, impossible, ring_pivot): as written.
- 5.15: Reef/Side.lean (Side, hit, start, label, Pick, line, lo, hi, signal, mass_low, mass_high, near), Reef/Splice.lean (splice, diagonal, splice_on, splice_off), Reef/Roll.lean (Tight, row_tight, row_bill, sector_dim, wt, tick, rock, Away, Roll): as written.
- 5.17: Reef/Cool.lean (observer_mod, Roll.cool), Reef/Dock.lean (Dock, Roll.dock): as written.
- 5.19: Reef/Produce.lean (augment, produces): (b) as written; (a) see N02.
- 6.20: Fields.lean (Equipped.fields), a closed term (OAI26lib line 26); FirstSpec.lean (LocStep, Produces, Writes, Carries, Fields) and Input.lean (NoPort: dim O = 1, id + id injective, a clock with no port) agree with the README's reading and with the parenthesis of the Summary.
- Also read for the definitions the sample uses: Reef/Surf.lean (sizes, reed_card, Board, ex, Small, Mild, Surf, Smooth, Loud, Ground), Reef/Ramp.lean (wind, flex and its laws, flex_bank, flex_Q), Reef/Drag.lean (Reads, gate_of_focus, drag): as written except 2.6(b) (R01). None of the 34 files read contains `sorry`.
- OAI26TSF: Theorem 13.5 on p. 350 (line 17455); §13.2 on p. 352 (line 17534), with the five steps at lines 17540–17565; §13.2.5 from p. 361 (line 18018); Definition 13.11 on p. 361 (line 18026); "Grading by the scores at one vertex" from p. 362 (line 18069); "Overlap forced by the Fano plane" on pp. 364–365 (line 18136, the Serre quotient and the map x + y − z at lines 18188–18202, θ ∈ (.3, .7) at line 18155); "Retaining a positive second moment on the interval" on p. 365 (line 18203); Definition 13.13 on p. 365 (line 18214). The printed page numbers equal the page positions (running heads read on pp. 350, 352, 362–365). The comparisons of 3.10, 4.11, 4.14, 5.16, 5.18 and 6.20 say what the paragraphs say; those of 2.4 and 2.7 with C02, C03.

**Adversarial pass.** Values computed by me; the author's own table was read and not relied on.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.21(i) transitivity | Λ = ℤ, N = 2ℤ, chain with val 0, 1, 2, 3 | rel(c, a) = 3 − 1 = 2 ∈ N; rel(a, b) = 1 − 1 = 0; rel(c, b) = 3 − 2 = 1 ∉ N | fails exactly without convexity; hypothesis present | none |
| 0.21(ii) equality of classes | any a, b | val(a ⊔ b) − val(a ⊓ b) = val a + val b − 2val(a ⊓ b) = rel(a, b) + rel(b, a) by (V1) | holds | none |
| 0.21(iii) strict increase | Λ = ℝ × ℝ lex, N = 0 × ℝ, val (0,0), (0,1), (1,0) | rel(a, 0) = (0, 1) ∈ N; rel(b, a) = (1, −1) ∉ N; v̄ = 0 < 1 | two classes, strictly increasing | none |
| 0.21 inequality (h) used in (i) | Boolean lattice with counting measure, element in a ∩ a′ outside b only / outside both; element in a only | left 1, right 1; left 2, right 2; left ≤ 1, right ≥ left | consistent with ContinuousRankLatticesAndFiltrationsPartIII §2.1(h) | none |
| 0.22 route | bases (e₁, e₂₃, e₂), (e₂, e₃, e₁), (e₂₃, e₁₃, e₁₂₃) | e₁ ⊕ e₂₃ = e₁₂₃; e₂ ⊕ e₃ = e₂₃; e₂₃ ⊕ e₁₃ = e₁₂; determinant of rows 011, 101, 111 over 𝔽₂ = 1; 2·(3/10) + 1/20 = 13/20 ≤ 16/20; 2·(1/10) + 1/20 = 5/20 ≤ 6/20 | route sound over every ordered field | none |
| 0.22 without Fano | 𝔽₂-subspaces of 𝔽₂^Trio, Φ(w, t) = 𝔽₂w | (xor) x ⊕ y ∈ 𝔽₂x + 𝔽₂y; (ind) x, y, z independent for a basis; Φ(e₁₂₃, 8/10) has dimension 1 ≠ 0 | conclusion fails: the Check is true | none |
| 0.22 count of bases | maps Trio → Bool³ that are injective | 8! = 40320 | Check true | none |
| 1.1(a) | three lines in a plane, X = 1_ℓ₁, Y = 1_ℓ₂, Z = W = 1_ℓ₃ | bend = 1/2 − 0 = 1/2; d(mid, Z)² = 1/2, so 1/2 + 2·(1/2) = 3/2 = (2 + 2)/2 − 2/4; quadGap(X, Z, Y, Z) = 8 − 2 − 0 = 6 ≥ 4·(1/2) | holds | none |
| 1.1(a) quadrilateral bound, in general | algebra from the CN inequality | 0 ≤ [(dXZ² + dYZ²)/2 − dXY²/4 − 2bend + (dXW² + dYW²)/2 − dXY²/4]/2 − dZW²/4 ⟺ 4bend ≤ quadGap(X, Z, Y, W) | holds | none |
| 1.1(b)–(c) | n = 0 (one row); atom bounds with y ∈ [c − h, c + h] | slice (⊥, ⊤), fat(⊥) = 0, left side 0; x − r − ht − c ≤ x − r − y as y ≤ c + h | holds | none |
| 2.2(c) | u = 1, r = 1/2; r = −1/2 | 1/4 + 9/4 = 5/2 = 2(1 + 1/4); 1 ≤ 2·(1/4) + 2·(1/4) | holds, with equality | none |
| 2.4(c) constant and size | i ∈ deck, n = 1; n = 0 | echo({i}, 1) ≥ r·dim V/(2·10⁶) − (val r/Q_0²)·dim V ≥ r·dim V/(4·10⁶); share = (1 + 1/Q_0)²/8 ≥ 1/8; c₀ = 8·16·10¹² = 1.28·10¹⁴; n = 0 gives |S| + 1 ≤ c₀·2²⁰⁰/Q_0² < 1 | holds | C01 on the sign ≼ |
| 2.4(c) last clause | x/dim V ≤ r/res(β)³⁷ | κ_R²x/ϖ = x/echo ≤ √c₀(β + 1)/res(β)³⁷ ≤ res(β)⁻³⁵, √c₀ ≈ 1.13·10⁷ | water-tiny | none |
| 2.5(b) | n = 3, n = 5, n ≥ 4 general; tails at n′ = n·Q_(i+1) | (3 + 1/Q_0)·Q_0 = 3Q_0 + 1 ≤ 4 + 3Q_0; (5 + ε)/(1 + ε) ≤ 5; (4m + 3 + ε)/(m + ε) ≤ 7; (n + ε)/(nQ + ε) ≤ 2/Q | holds | none |
| 2.5(c) loud | S′ with |S′| = |S| | ϖ ≤ 2D(zoom(S), zoom(S′)∘ren π) + 2ex(zoom(S′), zoom(∅), 1), first term water-small | ex ≥ ϖ(1 − tiny)/2, not QS_0-small | none |
| 2.6(b) | A of two points, S = A, menu {σ}, another τ focused on S with large energy | README hypothesis false, filed hypothesis true, conclusion true | the README's form is not the one its consumers have | R01 |
| 2.7(a) sizes | extent·|A|; (extent + 1)·|f| | Slack_700000001·β²·|A| ≤ β³; ≤ 2β³ ≤ β¹⁰⁰ | holds | none |
| 3.9(b)–(c) | n = 0, k = 2 | Nest = V², dim 2·dim V; excess doubles; Float(sewBox, 1) fails on dim W ≤ c·dim V, Float(sewBox, 2) holds | holds | none |
| 3.10 | Ridge(water, 509999960); grain at water; Loud | Q_509999962 water-moderate, locTier ≤ QS_509999960; 1/Q_509999970 > 1/Q_509999990, not water-tiny; ex_Y(1) = 2(D_Y + dim W) − ex_Y(−1) ≥ prints·(ex_X(1) − 2B) | holds | none |
| 4.11 lattice form, first | ℤ³, 𝔽₂³: coordinate lines and the line of (1, 1, 1); general proof | right side = vectors of even coordinate sum, (1, 1, 1) has sum 3; in general (x − a) + (x − b) + (x − d) = 2x | fails without halving, holds with it | none |
| 4.11 lattice form, dual | 𝔽₂³ and ℚ³: coordinate planes and x₁ + x₂ + x₃ = 0 | over 𝔽₂ the joins x₂ = x₃, x₁ = x₃, x₁ = x₂ meet in 𝔽₂(1, 1, 1) ⊄ X; over ℚ the joins x₂ + x₃ = 0, … meet in 0; in general 2x − a − b − d = w + z − a = v + z − b = v + w − d | fails over 𝔽₂, holds with halving | none |
| 4.12(b) | X = Y = const_(3/8), t = 3/4, s = 3/8 and 1/2; absorb and light cases atomwise | s = 3/8: cuts ⊤, holds; s = 1/2: Lk(⊤, ⊥) = 1; x ≥ t, x + y < s ⇒ y < −strip and x ≥ strip | 2s ≤ t needed; the four leakages of (c) are those the two conclusions use | none |
| 4.13(c) | non-basis (e₁₂, e₁₃, e₂₃) | 4 values on Trio; 4^|R| patterns at the three points against 8^|R| | no permutation q | none |
| 4.14(b) thresholds | s = 1/10, t = 1/4; (ind) | 2s + 4·strip ≤ t − 5·strip ⟺ 0.209 ≤ 0.25; 0.1 − 0.001 − 0.003 = 0.096 ≥ 0.001; Rect({fst}, duo, {snd}, ∅) holds by the first alternative at fst and the second at snd | chain sound | none |
| 4.14(b) loud | y within strip, r ≥ 1 | (x − 1 − y)₊ ≤ (x − r − y)₊ + (r − 1), so the square ≤ 2r² + 2(x − r − y)₊²; nonzero only if |x| > 0.999 − … > 9/10 | ex(1) is QS_0-small, against Loud | none |
| 5.15(a) | plus and minus sides; start = 0 | slice 1 = (⊥, y_l), slice 0 = (y_l, ⊤); topHit ≤ dim y_strip ≤ dim y_l; bottomHit ≤ dim V − dim y_(−strip) ≤ dim V − dim y_l; (0.000999…)² ≈ 9.98·10⁻⁷ ≥ 10⁻⁸; (0.000099)² ≈ 9.8·10⁻⁹ ≥ 10⁻¹⁰ | holds; start = 0 breaks the mass bound | none |
| 5.15(b) | pairs (y, x) ↦ (splice(s, y, x), splice(s, x, y)) | an involution; the average of F(u, u) over pairs (u, v) is avg_u F(u, u) | holds | none |
| 5.17 | K a point; η = m/res v(ledgerD) | W = obj(t), p = 1; 1/val η = v(ledgerD)/val m is ledgerD-moderate; log|masks⁶| = 6|A|·log 2 | hypotheses of the freezing lemma met | none |
| 5.19(b) | the chain 5.19(a) → 2.7(b) → 3.10 → 4.11(a) → 4.14(c) → 5.16(c) → 5.17 → 5.18(c) | s ⊆ duo and block(a) ∩ duo = ∅ give block(a) ∩ s = ∅; |s| ≤ 2 pebble-moderate; |Reed| = 2⁶⁰·β¹⁵⁰²·Slack_700000001 ≤ β¹⁵⁰⁴ ≤ rowCap | every hypothesis of each step supplied, given R01 repaired | R01 |
| 6.20 | Fields against equipment | ledgerD ≤ G and G < H ⇒ G ≤ H; Gossip from a stack of itself; three fields from Part II | holds | none |

**Duplication audit.** Mathlib at the pin: `IsModularLattice` and `IsModularLattice.sup_inf_le_assoc_of_le` (Mathlib/Order/ModularLattice.lean), the instance on the order dual (same file), `Prod.instLattice` (Mathlib/Order/Lattice.lean), `Equiv.Perm.extendDomain` (Mathlib/Logic/Equiv/Basic.lean) exist; I found no modular-lattice instance on products and no Fano-type lattice inequality. Tau Ceti at the pin: `TauCeti.ConvexSubgroup` (order-convex subgroup of a partially ordered group), `TauCeti.ConvexSubgroup.quotientLinearOrder` and `TauCeti.ConvexSubgroup.quotientIsOrderedMonoid` (for a commutative linearly ordered group) exist in TauCeti/Algebra/Order/Group/ConvexSubgroup.lean; nothing there quotients a lattice by a valuation. Roadmaps on main and at the open heads: "isotone valuation" occurs only in the continuous-rank family, whose ContinuousRankLatticesAndFiltrationsPartIII §3.3 is the real case with N = 0 (read; 0.21 says so and does not restate it); no match for the lattice form of Fano's theorem, the stop lemma, located cubes or a quotient modulo a convex subgroup.

Overlap check: read SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, GlobalAndLocalRegisters, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartVI; nothing shared (balanced maps and ports are owned by SamplingFromExpandingNets and cited; its "marks" are another object, N03).

**The planned additions.** `lattice-form-of-fano`: supplier ProjectiveConfigurationTheorems, on main; its Layer 1 "configuration theorems over a division ring" exists and ends with §1.3, so the unit goes at its end; the statement is general (an abelian group and a family of subgroups closed under ∩, + and halving), I recomputed both inclusions and the three Checks, nothing states it already, and the README lists it under that supplier as a section the package adds. `valuation-quotient-convex-subgroup`: its owner ContinuousRankLatticesAndFiltrationsPartIII is still a pull request, so it is planned here as 0.21, which says where it belongs. No gap is left undeclared and no "must provide" line occurs.

**Supplier order.** Dependency check:

```
candidate: ExtractionOfGaussianFlagsPartIV is not in the merge order yet; checked as if placed after SamplingFromExpandingNets (the intake inserts it when its design is accepted)
depcheck: 151 roadmaps, 777 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 110 finding(s) against 3c5c0564d90c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 110 lines are `UNRESOLVED: … no roadmap has that name`, for the eight suppliers that exist only on the board: HyperfiniteLengthCategories 10, PartII 17, PartIII 10, PartIV 12, PartVI 27, ExtractionOfGaussianFlags 13, PartII 5, PartIII 16. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. I resolved these by hand: every cited id of the five HyperfiniteLengthCategories designs is a heading there (for example PartVI §§2.5, 2.7, 3.10, 4.11, 4.13–4.16; PartIII §§0.21, 2.8, 3.9, 3.13, 3.14, 4.15, 4.17, 2.22; PartIV §§1.2, 1.4, 2.5, 2.6, 3.9–3.11; PartII §§1.1, 1.2, 2.6, 3.8, 4.12, 5.14; the base §§2.5, 3.6–3.8, 4.9), and the clauses I opened state what is used (PartVI §4.13(b)–(e), §4.14(a)–(d), §4.15(a)–(d), §4.16(a), (c); PartIII §0.21, §3.9(b)–(c), §3.13(a), §3.14, §4.17; PartIV §1.4(d), §2.5(f), §2.6(b), §3.10(c)–(d), §3.11(c); PartII §2.7(d), §3.8(e), §5.14(b)–(d)). ContinuousRankLatticesAndFiltrationsPartIII §§2.1(b)–(d), (h), 3.1, 3.2, 3.3 and SamplingFromExpandingNets §1.2(a) state what is used, at their open heads. For ExtractionOfGaussianFlags and its Parts II and III I read the filed texts: §§4, 5, 7(a)–(c), (e), (f), 8 of the first; §§11, 15(c)–(d), 26 of the second; §§16(a), 17 of the third state what is used (C07 on the ids). No upward citation and no cycle: the first part names 5.19(b) and 6.20 only in prose, as the places where its statements are proved.

**Completeness.** Every section has a needs line, a locator and its hypotheses; every layer its Dependencies. I evaluated each Check of the sampled sections and of 0.21, 2.2, 2.3 and 3.8: all true, and each separates a wrong variant (the direction of excess, the offset 1/Q_0, the exponent of flex, the factor prints, the covering bins, 2s ≤ t, start = 0). The layers are named by their mathematics and the README does not say it follows a source.

**Headlines and downstream use.** The statements the roadmap is for, from the filed text and the consumers: the first half 6.20 and Produces 5.19(b).

- Downstream use: 6.20 (equipped and without a port ⇒ Fields), 11 clauses: scales G, H → HyperfiniteLengthCategoriesPartII §1.2; length categories C, E → HyperfiniteLengthCategoriesPartIII §2.4; recipient → ExtractionOfGaussianFlags §2.5(a); equipped → §2.5(b) there; no port → §2.5(c) there; Fields → §2.7(f) there; ledgerD ≤ G, G ≤ H → equipment; Produces(O) → 5.19(b); Gossip(O) → ExtractionOfGaussianFlagsPartII §4.15(d) with ExtractionOfGaussianFlags §2.4(b); Writes(O) → ExtractionOfGaussianFlagsPartII §3.11; Carries(O, P) → ExtractionOfGaussianFlagsPartII §5.26(c).
- Downstream use: 5.19(b) (ledgerD ≤ G, Gossip, no port ⇒ Produces), 12 clauses: Produces and located cubes → ExtractionOfGaussianFlags §2.7(a)–(b); stacks → §2.4 there; the augmented type, grid, pier and menu → 5.19(a); a board with Surf, Smooth, Loud → 2.7(b), whose gate clause rests on 2.6(b) (R01); grounding → 3.10; Two on the stack → 4.11(a) with §2.5(c) there; the pivot → 4.14(c); the roll → 5.16(c); the sample → 5.17(a); the dock → 5.17(b); locating → 5.18(c); |Reed|ₕ ≤ rowCap → 2.2(d).
- In Lean: there is no `Suggested.lean` at the design stage and this lane does not elaborate, so no trial statement was written. The carriers of 5.19(b) and 6.20 are in neither pinned library, as the README says; 0.21 and 0.22 are statable against Mathlib and Tau Ceti at the pins (C05 on what else the bullet promises).

**Copyright and scope.**

Source independence: 13 passages compared with 2 sources (eight comparisons with OAI26TSF, five definitions with the docstrings of OAI26lib), one clause of 14 words close to its source (N01), none else shared; largest share OAI26lib, 22 of 33 locators; contents compared with OAI26lib (a file tree with no order of its own: each section corresponds to one to three files, as the filed text assigns them, in an order the needs lines force except that Layers 3 and 4 do not need each other) and with OAI26TSF §13.2.5, whose four paragraphs treat in turn what Layers 2–5 treat while Layers 0, 1 and 6 have no counterpart there: independent.

Research link: 5.19(b) and 6.20 are the first half of the extraction theorem for Gaussian flags, OAI26TSF Theorem 13.5 (OpenAI, 2026), which the README's Summary says feeds the collection's assemblies on Tate–Shafarevich groups and on elliptic L-functions; 4.11 is a lattice form of Fano's theorem, 1.1(a) the CN inequality. Rests on the README and on OAI26TSF §13.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for OAI26TSF and OAI26lib (OpenAI Math Release, unrefereed; openai/math at 25d68c0, read), which carry 5.19(b) and 6.20; 0.21, 0.22 and the lattice Fano inequality generalise Shoal, stop and Two.fano by the same proofs. Field: mathematics. Author names: none match.

Filed text: 26 sections compared (Scope, Statuses, Owned elsewhere, Sizes, §§1–20 and the two additions of §§11 and 12, of board issue 42166); departures: R01.

## Not verifiable

- The section ids of ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII and ExtractionOfGaussianFlagsPartIII: these have filed texts and triages on the board and no README, so the layer numbers cannot be resolved; the statements were checked in the filed texts (C07).
- Elaboration: not available in this lane, and the design has no Lean file.
- Library files named at locators outside the sample that I did not open: Reef/Ex.lean, Reef/Route.lean, Reef/Grid.lean (2.2, 2.6(a)); for 3.8, 5.16 and 5.18 I read the definitions and signatures of Reef/Brake.lean, Reef/Pivot.lean, Reef/Reset.lean and Reef/Locate.lean only as far as the sampled sections use them.
- The filed status "proved in the collection's Lean development" was checked by reading the files as text (closed terms, no `sorry`); nothing was built.
- Automatic checks set aside as false positives: the 110 unresolved citations of the section check, which reads only main and open pull requests while the eight suppliers concerned are board designs or filed targets.

## Source issues

- none

## For the human reviewers

- Licence: the sources are the repository openai/math at commit 25d68c0, recorded in the manifest as an author's page; the filed text reports an Apache-2.0 licence file whose copyright placeholder is not filled in, and the Lean files carry no copyright line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "40a8a7b1296f29181424d0e9b88f78ee8da726a3", "job": "REV-DESIGN-ExtractionOfGaussianFlagsPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
