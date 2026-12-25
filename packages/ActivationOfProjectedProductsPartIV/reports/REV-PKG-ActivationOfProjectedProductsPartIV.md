<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45278#issuecomment-8065530154 -->
Review (claude) of 1550284

Verdict: accepted

**Source independence:** 21 passages compared with 2 sources (17 docstrings and structures of OAI26lib, 4 passages of OAI26TSF), none shared; the longest common run is the formula phrase "against dr/r² on (a, pa)" (OAI26TSF line 10574), which the mathematics forces; largest share OAI26lib, cited in all 18 sections (OAI26TSF in 9 sections and the consumers); contents compared with OAI26lib: it has no table of contents; its seven folders are grouped into four layers, the sections do not map one to one onto files (Bank/Earn.lean serves 2.7 and 2.8, Prism/Cuts.lean 3.9 and 3.10, Bank/API.lean sits in Layer 1, 2.5 draws on 21 files), and the needs lines force the order except Layer 2 before Layer 3, which the filed text fixes: independent.

**Research link:** the bank class, light with its beacons, and the radar are the three interfaces through which the formal library of the source collection (OpenAI, 2026) proves its activation inequality, the counterpart of Proposition 8.43 with Assumption 8.62 of the manuscript on finiteness of Tate–Shafarevich groups (OpenAI, 2026); rests on the README's Downstream consumers and on OAI26TSF pp. 203 and 222, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit, the sources being the unrefereed OpenAI manuscript and library (repository openai/math, 2026), whose declarations I read. Field: mathematics (p-adic analysis toward arithmetic). The every-prime and every-beat forms are generalisations with complete routes from the carried statements.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis and no departure from the filed text. Every sampled section agrees with the formal library's declarations and with the manuscript at the cited pages, every supplier section it cites exists and states what is used, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections (the citations of ActivationOfProjectedProductsPartII stand outside five *Needs:* lines; 1.3 lists a supplier its inequality does not need) and two format notes, none blocking.

Source independence: 21 passages compared with 2 sources (17 docstrings and structures of OAI26lib, 4 passages of OAI26TSF), none shared; the longest common run is the formula phrase "against dr/r² on (a, pa)" (OAI26TSF line 10574), which the mathematics forces; largest share OAI26lib, cited in all 18 sections (OAI26TSF in 9 sections and the consumers); contents compared with OAI26lib: it has no table of contents; its seven folders are grouped into four layers, the sections do not map one to one onto files (Bank/Earn.lean serves 2.7 and 2.8, Prism/Cuts.lean 3.9 and 3.10, Bank/API.lean sits in Layer 1, 2.5 draws on 21 files), and the needs lines force the order except Layer 2 before Layer 3, which the filed text fixes: independent.

Research link: the bank class, light with its beacons, and the radar are the three interfaces through which the formal library of the source collection (OpenAI, 2026) proves its activation inequality, the counterpart of Proposition 8.43 with Assumption 8.62 of the manuscript on finiteness of Tate–Shafarevich groups (OpenAI, 2026); rests on the README's Downstream consumers and on OAI26TSF pp. 203 and 222, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit, the sources being the unrefereed OpenAI manuscript and library (repository openai/math, 2026), whose declarations I read. Field: mathematics (p-adic analysis toward arithmetic). The every-prime and every-beat forms are generalisations with complete routes from the carried statements.

## C01 — Five sections use ActivationOfProjectedProductsPartII §4.14, and their *Needs:* lines do not list it

A reader who schedules from the *Needs:* lines would start 3.9, 3.10, 3.11, 3.13 or 4.14 without activation problems, groupings, boxes or tangents: 3.9 opens with "A an activation problem on ι (ActivationOfProjectedProductsPartII §4.14(a))" (line 343), 3.10(b) uses the boxes, the route of 3.11(d) the tangent comparison of §4.14(e), 3.13 and 4.14(d) the range and the validity of the grouping, and none of the five *Needs:* lines (355, 379, 410, 471, 515) names that roadmap. The text says so itself: the Conventions bullet "Needs lines and Dependencies" (line 40) sends the reader to the second paragraph of the `### Dependencies` of Layers 3 and 4 (lines 490 and 651), where the clauses are listed correctly. So nothing is hidden and no statement is affected; the prerequisite is only in an unusual place. I read ActivationOfProjectedProductsPartII where it stands today, as an accepted design on the board with no package yet, and its §4.14(a), (c) and (e) and its Conventions state what the five sections use.

The smallest change, to make when that roadmap has a text the citation can be resolved against: add `ActivationOfProjectedProductsPartII §4.14` to those five *Needs:* lines, fold the two "also use" paragraphs into the Dependencies sentences above them, and delete the Conventions bullet, which then describes nothing.

## C02 — The route of 1.3 cites PressureLawsAndTaggedPacketsPartIV §5.10 for a fact its inequality does not need

An implementer of glasses is placed behind the sectors and the polar form of Λ for no reason. The route of 1.3(a)–(b) (line 123) says "The pieces are disjoint and the hyperplanes are Λ-null (Λ has a density, PressureLawsAndTaggedPacketsPartIV §5.10(c)), so Σ mass(U_i) ≤ mass(U)". The inequality follows from disjointness alone: the pieces are disjoint subsets of U. Nothing else in 1.3 uses that section, and §5.10(c) is about Λ on Mom, while 1.3 works on the momentum space of an arbitrary frame; where absolute continuity of Λ on every finite-dimensional space is wanted, ArithmeticTensorProductFormulaPartII §1.4(d), already on the *Needs:* line, states it.

The smallest change: drop the parenthesis on null hyperplanes (or cite ArithmeticTensorProductFormulaPartII §1.4(d) for it), and remove PressureLawsAndTaggedPacketsPartIV §5.10 from the *Needs:* line of 1.3 (line 126) and from the sentence on 1.3 in the Dependencies of Layer 1 (line 143).

## N01 — One more homonym for the list of words with other meanings

The Conventions list the stencils of PressureLawsAndTaggedPacketsPartVIII; ArithmeticTensorProductFormulaPartVI §3.4 ("Stencils and moves") also defines a stencil, another object, and is not named. Would add it to the bullet "Words with other meanings" (line 42).

## N02 — In the Check "The cut at 0" of 3.10, the parenthesis reads as a reason and is not one

"{p_∗ > 0} is not a momentum cell (its Λ-mass is infinite)" (line 388): Mom itself is a cell of infinite mass. The reason is the one the sentence gives next, that the cut with constant 0 of a set containing 0 is excluded, so that a cell avoiding 0 stays away from 0 (PressureLawsAndTaggedPackets §1.1). Would move the parenthesis to the end as a consequence ("…, and its Λ-mass is infinite").

## Questions for the author

- `Suggested.lean` opens with `module` and plain `import` lines, and its theorem stands outside a `public section`. Is the declaration meant to be visible to a file that imports this one? The package of ActivationOfProjectedProductsPartIII uses `public import` and `@[expose] public section`; that of ActivationOfProjectedProductsPartV has the same header as this file. I could not test an importer from outside the build, so this is a question, not a remark.

## Verified sound

**Elaboration.** `lake env lean` on `packages/ActivationOfProjectedProductsPartIV/Suggested.lean`, from the content checkout: one message, `declaration uses 'sorry'` at line 64. No `set_option`, no sorry'd data, no `variable`; the four imports are Mathlib modules that exist at the pin. The elaborated type is `∀ (n : ℕ) {K : Set (Fin n → ℝ)}, IsCompact K → (∀ x ∈ K, toLex 0 < toLex x) → ∃ f, ∀ x ∈ K, 1 ≤ f x`, which is README 3.12(c) word for word.

**Padding probe.** The one sorried theorem was tried with `simp`, `rfl`, `infer_instance`, `aesop`, `simp_all`, `decide` and `exact ⟨0, by simpa using hpos⟩`: each leaves an error. It restates no definition, mirrors no Check and is no boundary case; nothing is padding.

**Headline theorems.** From the Summary: the bank inequality at one engine (2.7(f)), banks from scenes (2.8(b)), the shine theorem (3.13(b), (d)), the radar (4.17, 4.17(f), 4.18). None is statable at the pins: I confirmed that neither Mathlib nor Tau Ceti has scenes, frames, configurations, engines, arenas, activation problems or charts (they are sections of roadmaps that are still pull requests, whose modules may not be imported). The module docstring names all four with what each lacks, and states nothing in their place.

**Backticked names.** The README's one name of its own, `exists_one_le_linearMap_of_isCompact_lexPos`, is declared. The 20 Mathlib names of the README (`PadicComplex`, `ZMod`, `EReal`, `EuclideanSpace`, `MvPolynomial`, `Ultrafilter`, `SeparationQuotient`, `IsUltrametricDist`, `InnerProductSpace.toDual`, `Nat.floor`, `geometric_hahn_banach_open`, `IsOpen.add_left`, `Convex.add`, `lebesgue_number_lemma_of_metric`, `IsCompact.uniformContinuousOn_of_continuous`, `MeasureTheory.tendsto_integral_of_dominated_convergence`, `Convex.addHaar_frontier`, `Real.add_one_le_exp`, `IsCompact.exists_isMinOn`, `isCompact_iff_ultrafilter_le_nhds`) all resolve by `#check` at the pin, and the files the contracts name for them are right (Analysis/LocallyConvex/Separation.lean, Topology/MetricSpace/Pseudo/Lemmas.lean, Topology/UniformSpace/HeineCantor.lean, MeasureTheory/Integral/DominatedConvergence.lean, Analysis/Convex/Measure.lean, Topology/Order/Compact.lean, Topology/Compactness/Compact.lean). `MeasureTheory.tendsto_integral_of_dominated_convergence` is the sequence form, as the route of 4.14(b) says.

**Sources: the sample.** All 15 sampled sections were read against the library files at commit 25d68c0 and, where cited, against the manuscript's pages.

- 1.1: AX/Weave/Stencil.lean (kept, Stencil, Desk, has, Scores with agree and gap, Good with its eight clauses, Fits, credit, cap), AX/Weave/Book.lean (song, full, ask, Full, Ask, full_valid, ask_valid), AX/Bank/API.lean (Bank, OAI26lib lines 24–31): hypotheses and quantifiers as in 1.1(a)–(d). OAI26TSF Definition 8.44 and Theorem 8.45 are on the page printed 204; the scalar bound hM(1 − M/B) is at OAI26TSF line 10186.
- 1.2: AX/Weave/Chord.lean (chord, chord_pull, chord_part), AX/Weave/Miss.lean (mul_miss, mul_miss_above with W above a and U, V above −a/4, mul_miss_window for two windows and a cell).
- 2.4: AX/Chorus/Base.lean (Keeps, Reach, Cmd with footprint, mono, achieve, install; Cmd.iff; Trio; Reach.mid with ⊥ < cost). "Convexity under translation" is on the page printed 205 (OAI26TSF line 10196); "bounded above on a half-line" at line 10456, inside §8.6.
- 2.5: AX/Chorus/Dial.lean (Guarded with the clause away, Dial, Dial.trio, Reach.buy on a window with a ≥ 0 and level 0, Reach.drive), AX/Chorus/Lift.lean (endpoint, Amplifies with finite, start, finish; lift), RC/Virtual/Value.lean (selector, pick, value_leaf: the retraction and its independence on held leaves).
- 2.6 and 2.7: AX/Bank/Ticket.lean (coverFee, Ticket, call, bid, Ticket.mid, swap, redeem with 1 ≤ d and L.d ≤ d, opening, settle with d = max(m, max(L.d, 1))), AX/Bank/Earn.lean (earn_literal: over any normed field, with both endpoints real). Theorem 8.45's Jensen rule is at OAI26TSF lines 10155–10159, page 204.
- 2.8: AX/Bank/Earn.lean (pool_bank), AX/Bank/FromScene.lean (from_scene: for every number field and scene with modular prices, a bank arena at every prime and embedding; the pool is built from the formula as 2.8(c) says).
- 3.9: AX/Prism/API.lean (Tint.Good, Spot.Good, Offers as `ENNReal.ofReal r < Λ(interior)`, GoodX, GoodY, GoodZ, Facet.Good, fuel, Prism.Valid with chi, select and payoff, Light). Definition 8.61 and Assumption 8.62 are on the page printed 222.
- 3.10: AX/Prism/Cuts.lean (univ, cut, away, iInter, ribbon, inside), AX/Prism/Rect.lean (rect_good, rect_money).
- 3.12: AX/Prism/Height.lean (Up, boost, shift, tunes: continuity everywhere, agreement on windows, the gap on closures).
- 3.13: AX/Prism/Beacon.lean (Wire, color, mark, parses, beat = log 2/8, minima, Beacon, Good with nine clauses), AX/Prism/Shine.lean (Light.shine).
- 4.14: AX/Mist/Halo.lean (tip, halo, halo_cover, halo_cell, halo_settles, dab, halo_iff, dab_low), AX/Mist/Flux.lean (through, through_limit), AX/Mist/Routing.lean (Coast, joins, Ready, Tint.Good.route), AX/Mist/Station.lean (depth, band, area, moment_limit, desk, fits). The integration of d·r against dr/r² on (a, pa) is at OAI26TSF line 10574, page 212.
- 4.15: AX/Hoist/Bool.lean (lit, Lit, Beam, beam, lamp, copy, at every prime, with ratio p and d·b ≤ log p), AX/Hoist/Forward.lean (easy, long_wall).
- 4.17 and 4.18: AX/Radar/Surface.lean (Cabin, air, In, Out, Port, color, send, Shield, Back, Shield.add, Back.add, Shield.air), AX/Radar/API.lean (toll, Radar), AX/Radar/Rate.lean (radar, under WAPI, for a bank and a good beacon, with loss(d) as in the route). s = log p/(2p²) is at OAI26TSF line 10308 on the page printed 207; the copy distance sp/a at lines 10565–10566 on page 212. 4.16(a), 4.17(f) and 4.18 are the README's own, and it says so; I checked their route step by step (table below).

The printed page numbers equal the page positions on pages 204, 205, 207 and 222 (running heads read).

**Supplier citations.** Each was read at the head of the pull request that adds the roadmap; ActivationOfProjectedProductsPartII at its accepted design on the board.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | chunks (l, m, n), slots, entries, Wet (0 < q ≤ 1/100, positive rates, scalar and matrix cases), payoff (1 − 20q)·Σ R(x), fleets, payoff(R, q, h) |
| 1.1 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | yes | yes | scenes, frames, cells and cuts; Λ, mass, moment |
| 1.1 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes | yes | core(r) = (r, 0); configurations, validity, holding; costs and flavours fin(v) |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes | yes | windows, tests (F, U, x, w, h, d), Valid, arenas |
| 1.2 | ActivationOfProjectedProductsPartIII §§2.18 and 3.15 | yes | yes | emit_e(w) = Σ_i w(x_ij)·w(y_ri) |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | (b): actions over a commutative ring, the laws of a signal model without norm |
| 1.2 | PressureLawsAndTaggedPackets §§1.1 and 1.3 | yes | yes | the cut, intersection and products laws |
| 1.3 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | yes | yes | cuts of a set avoiding 0 by any hyperplane are cells |
| 1.3 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (d): the tail of Λ is finite; Λ is absolutely continuous |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (c): the density on Mom; not needed (C02) |
| 2.4 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | the rows R(S, L) of its Conventions |
| 2.4 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5 | yes | yes | goodness; engines, tapes, used, Mix_u |
| 2.5 | ActivationOfProjectedProductsPartIII §§2.18 and 3.15 | yes | yes | fences and sides, west(ϱ), cages, ignite, spawn_s, flash, blank and earn |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | actions |
| 2.5 | PressureLawsAndTaggedPackets §1.3 | yes | yes | laws of a signal model |
| 2.5 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5 | yes | yes | holding; signals, taps, splits, Has, Mix_u of three taps |
| 2.5 | PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 1.3 | yes | yes | signal models over a normed field; Meets; implementing tapes and quotes. Its scope says this roadmap states the local worlds |
| 2.6 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | (a): a cage on every family of windows |
| 2.6 | PressureLawsAndTaggedPacketsPartIII §§1.2 and 1.3 | yes | yes | tests; quotes |
| 2.8 | ActivationOfProjectedProductsPartIII §3.16 | yes | yes | (a): E_r of fin(v) is a hydro engine, every field K and v : K → ℂ_p |
| 2.8 | PressureLawsAndTaggedPacketsPartII §§1.4, 1.13, 2.7, 2.9, 3.10 and 3.11 | yes | yes | means monotone between bounded functions; 1.13(e); formulas; 2.9; 3.10(a) with values at the empty tape bounded in r; 3.11(b) |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §1.3 | yes | yes | pools, quotes real and bounded in i, (a) the arena of a pool |
| 2.8 | ArithmeticTensorProductFormulaPartX §2.5 | yes | yes | recalls PressureLawsAndTaggedPacketsPartII §1.13(e) |
| 3.9 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | chunks, Wet |
| 3.9 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | yes | yes | cells; Λ |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | Mom, sectors, cones |
| 3.9 (Dependencies) | ActivationOfProjectedProductsPartII §4.14 | yes (accepted design) | yes | (a) problems, (c) groupings; see C01 |
| 3.10 | PressureLawsAndTaggedPackets §1.1 | yes | yes | intersection of cells |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (a) interior by strict face inequalities; (c) density c/abs(p)^(d+2) |
| 3.10 (Dependencies) | ActivationOfProjectedProductsPartII §4.14 | yes (accepted design) | yes | boxes of its Conventions with full widths; dens(R) |
| 3.11 | PressureLawsAndTaggedPackets §1.1 | yes | yes | t·U is a cell |
| 3.11 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (c) the image of Λ under x ↦ a·x is a·Λ; (d) |
| 3.11 (Dependencies) | ActivationOfProjectedProductsPartII §4.14 | yes (accepted design) | yes | (e): 2·abs(z − c) < abs(c − c′) gives tangent(c′, z) < tangent(c, z) |
| 3.13 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | both cases of Wet homogeneous in R |
| 3.13 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | charts (f) |
| 3.13 (Dependencies) | ActivationOfProjectedProductsPartII §4.14 | yes (accepted design) | yes | ranges (a), groupings (c) |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (a) cone closed, faces with −p_∗; (c) polar form |
| 4.14 | PressureLawsAndTaggedPackets §1.2 | yes | yes | mass of a slab 1/a − 1/b |
| 4.14 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (d) |
| 4.14 (Dependencies) | ActivationOfProjectedProductsPartII §4.14 | yes (accepted design) | yes | range with (p + q)_∗ = 1; validity of a grouping as an equivalence |
| 4.15 | PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1 | yes | yes | lifted projections e^W(x)(j) = e_(p^j U)(x(j)); forward worlds; rule (vi) with the slab {a < q₁ < pa}; WAPI at every scene and prime |
| 4.15 | PressureLawsAndTaggedPacketsPartII §§1.1 and 1.2 | yes | yes | core; records, holding |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 2.4 | yes | yes | 1.1(c) compactness; clauses compact, model, wall, copy_bit (record at core(x + d)); 2.4(b), (c) |
| 4.16 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3 | yes | yes | holding passes to sums; costs |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes | yes | clauses base, mono, model, wall, test, add_test with slack (a, b) and charge mass·a + moment·b |
| 4.17 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (d) WAPI holds |
| 4.18 | ArithmeticTensorProductFormulaPartX §§3.3 and 4.2 | yes | yes | star scene over nonempty I; 4.2(a′) modular prices |

3.12, 2.7 cite no other roadmap. The sections of ActivationOfProjectedProductsPartV that the consumer paragraph names (§§1.4, 1.5(e), 2.9(d), 3.14(c), (d), (f)) exist at that roadmap's head, and the list of what it uses equals the set of ids it cites (1.1(a), (d), 1.2(a), 2.8(b), 3.9 with (d), (e), 3.10(a), (b), 3.11, 3.13 with (b), 4.14(a), (b), (c), 4.16, 4.17).

**Adversarial pass.**

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 Check, scalar chunk | q = 1/100, R(x) = 1, R(y) = 25 and 24, h = 2 | 4q·R(y) = 1.00 ≥ 1 and 0.96 < 1; payoff 0.8; credit 1.6 | true | none |
| 1.1 Check, slots force inputs | Wet of the supplier | Wet asks R(s) > 0, so mass(D(s)) > 0 and D(s) ≠ ∅ | true | none |
| 1.1(d), empty fleet | Ask = ∅, credit 0 | reads cost(c, ts + Full) ≤ cost(c, ts) + Σ d·mass(U(i)); add_test with slack (d, 0) asks N(f_i cut V) ≤ e⁰, true as abs(f_i) ≤ 1 | consistent with the arena clauses | none |
| 1.2(a)(i) | I = {1, 2} onto one point, x = (1, 1) | full relation: (1 + 1)² = 4 = y_b²; equality relation: 1 + 1 = 2 ≠ 4 | hypothesis needed, as the Check says | none |
| 1.2(a)(iv) | ℂ_2: x = 1, y = 3; x = 9/4, y = 1/4 | 1 − 9 = −8, norm 1/8 ≤ 1/2; 81/16 − 1/16 = 5, norm 1 > 1/2 with abs(x) = 4 | true; bound needs val ≥ 0 | none |
| 1.2(b), second claim | split at q₁ = a/2 | upper + anything: sums in {q₁ > a/2 − a/4 = a/4}; lower + lower: sums < a | route holds | none |
| 1.3(d) | d = 1, δ = 0.3, scores 1, 1, 1, B = 1 | a_σ = 1, b_ζ = 1: 1 + 0.7 ≤ 2; general: a_σ + a_τ − b_ζ = m_σ + m_τ − n_ζ, shifts cancel | true | none |
| 2.4(a), empty command | P true | Reach(b, β, true) ⇔ cost(b) ≤ β, the forward direction from Keeps at w = ∅ | true | none |
| 2.5 Check, unheld leaf | α = {1, 2}, no record at core(x) | held maps are the constants (holding: labels related by every record at the site have equal values); f = (1, 0): f∘r is 1 or 0 | values differ; 2.5(d) needs held leaves | none |
| 2.7(e) and Check | d(L) = h = 1, δ = 1/8, a = 1, b = 2, q + cap = 10, p = 2 | tickets (6, 1, 2.375) and (2, 1, 1.875); midpoint (4, 1, 2.125) = ((10 + 6)/4, d′, 2 + 1/4 − 1/8); in general (b + h/2 − δ + 4d′ − b − δ)/2 = 2d′ + h/4 − δ | true | none |
| 2.7(f) | δ → 0 | p + 4·payoff(h/4 − δ) → p + payoff(h) = p + credit, payoff linear in h | true | none |
| 2.8 Check, constant +∞ | blank, earn | ∞ = ∞; ∞ + real ≤ ∞; not real at the empty tape | no pool | none |
| 3.9 Check, second level | two lanes, s = (1, 0, 0, 1, 0), t ≡ 0 | cross triple: 1 + 0 > 0, nothing asked; a clause on t alone: 0 + 0 ≤ 0 would force j = j′ | true | none |
| 3.10 Check | ι = ∅, box [1, 2] | c₀ = Γ(1) = 1; mass(1, 2) = 1/2; dens(2) = 1/4; (1 − q)/4 < 1/2 | true | none |
| 3.10 Check, cut at 0 | cells in ℝ | a cell avoiding 0 lies in {⟨x, ·⟩ < c}, c < 0, so 0 is not on its boundary | true; wording N02 | none |
| 3.11(a) | q = h = 10⁻⁶ | n = ⌊692800.6⌋ = 692800; n·h = 0.6928 ≥ 0.692731; c₀ = 1.000032; c_(n−1) = 2·e^(−0.000247) = 1.999506 ≤ 1.999968; gap 1.000133·10⁻⁶ > 1.000052·10⁻⁶ | true | none |
| 3.11(a), intervals | c ∈ [1 + 32q, 2 − 32q] | (1 + 32q)(1 − 2q) = 1 + 30q − 64q² > 1 + 10q; (2 − 32q)(1 + 2q) = 2 − 28q − 64q² < 2 − 10q | true | none |
| 3.11(b) | i ≠ k | (c_i + c_k)(1 + 20q)h < 2qh + (c_i + c_k)h gives c_i + c_k < 1/10, against c ≥ 1 | true | none |
| 3.11(d) | tangent | tangent(c, z) − tangent(c′, z) = (c − c′)(2z − c − c′) > 0 when 2·abs(z − c) < abs(c − c′); at w = 0 the X-bracket is 2(c_i − c_k)χ(p) = 0 by (b) | true | none |
| 3.12(c) (Lean) | n = 0; n = 3 with (1, −5, 0), (0, 0, −1), (−1, 5, 0) | n = 0: K = ∅; `toLex 0 < toLex ![1, -5, 0]` proved at index 0; the other two reduce to 0 < −1 | Mathlib's order is the README's, not the colexicographic one | none |
| 3.12 Checks | K = {(0,0,1), (1,−5,0), (0,1,−3)}; the non-closed set | 21x₁ + 4x₂ + x₃ gives 1, 21 − 20 = 1, 4 − 3 = 1; β ≥ 1 and α/m − β ≥ 1 for all m give −β ≥ 1 | true | none |
| 3.13(d) | beat b | thresholds c_i(1 − 2q)b ≤ 2b; credit b(1 − 2q)(1 − 20q)·n·Σ fuel; (1 − 2q)(1 − 20q)(1 − 600q) ≥ 1 − 622q; ratio at q = h = 10⁻⁶: 692800·0.999978/692454 = 1.000478 | true, linear in b | none |
| 4.14(a) Check | ι = ∅, d = 0.1, p_∗ = −0.05 | halo = {p_∗ > −0.1}; dab = 6.931472·0.05 = 0.346574 < 0.693147 | true | none |
| 4.14(b) | band (1, 2); ι a point, K = [−1, 1] | ∫ r·r⁻² dr = log 2; c₁ = Γ(3/2)/√π = 1/2, mass = (1/2)·[x/√(1 + x²)] from −1 to 1 = 1/√2; moment 0.490129 | true | none |
| 4.14(d) | 0 < d < qδ, s = p_∗ + p′_∗ + 2d | (1 + 10q)(1 − q) = 1 + 9q − 10q² ≥ 1 + q; (2 − 8q)(1 + q) = 2 − 6q − 8q² ≤ 2; so p′_∗ ∈ (δ, 2δ), p_∗ ∈ (1, 2) | true | none |
| 4.15(a) | V ⊆ slab(b), c ≤ d·q₁ | c ≤ d·b_b ≤ log p; rule (vi) of the supplier gives exp(−d·a_j) = Beam(·, j, 0) | true | none |
| 4.15(c), Long | U ⊆ {q₁ ≤ a}, a < 0, t ≥ 0 | wall with z = −t·H: β = −t·a ≤ −t·q₁; bound e^(t·a) | true | none |
| 4.16(a) | p = 2, 13, 17 at b = log 2/8; b = log p/(2p²) | 0.346574 ≤ 0.693147; 2.252728 ≤ 2.564949; 2.945876 > 2.833213; p·b ≥ 2b and p²·b = log p/2 | true | none |
| 4.17, the Theorem | loss(d) | cap + Σ(fee + d) = Σ 2·beat·mass + Σ(−2·beat·mass + depth·moment + d) = Σ(depth·moment + d) → toll | true | none |
| 4.17(c) | h_k against log 2 | 2·beat = 0.173287 ≤ 0.693147; chord − air − Σ echo ∈ 2·(integers), norm ≤ 1/2 | true | none |
| 4.17(e) | slack (−2·beat, depth) | −2·beat + depth·q₁ ≥ −2·beat + depth·minima = 0 on the band; add_test then asks the target 2·beat, the Full test | true | none |
| 4.17(f), step (b) | dab_p = (log p/log 2)·dab | {dab_p f > log p} = {dab f > log 2}; wall gives norm ≤ e^(−log p) = 1/p | true | none |
| 4.17(f), step (c) | p = 3 | 2b ≤ dep·minima ≤ log p/p ≤ log p; echoes ≥ log p ≥ h_k; capture into area ⊆ area_p, a cell | true | none |
| 4.17(f), step (e) | band_p = (m, p·m) | ratio p; dep·p·m ≤ log p; outside the halo val ≥ log p ≥ dep·q₁ on the slab; slack −2b + dep·q₁ ≥ 0 as dep·m ≥ 2b; fit: (m, 2m) ⊆ (m, p·m), h_k ≤ 2b | true | none |
| 4.17 Checks | X-wire toll; p = 3 | (log 2)²/4 = 0.120113; b = 0.061034, 9b = 0.549306 ≤ 1.098612, 2b = 0.122068 | true | none |
| 4.18(c) | star scene | 4.9(d) of the supplier discharges WAPI; 4.2(a′) gives modular prices for nonempty I | true | none |
| Conventions, valuations | ℂ_2 | ‖2‖ = 1/2 = e^(−0.693147); e^(−1) = 0.367879 < 1/2 | true | none |

**Duplication.** Mathlib has `Pi.Lex` and no separation theorem for lexicographically positive vectors; Tau Ceti uses `toLex` in files on orders, monomial orders and combinatorics, none about separation; no roadmap, open or on main, states one. The theorem would also follow from separating 0 from the convex hull of K, which is no one-line use of the library. Stencils, beacons, halos and the bank inequality are stated in no other roadmap (the stencils of PressureLawsAndTaggedPacketsPartVIII and of ArithmeticTensorProductFormulaPartVI §3.4 are other objects). No declaration of `Suggested.lean` carries the qualified name of another roadmap's.

Overlap check: read ActivationOfProjectedProductsPartV, ActivationOfProjectedProductsPartIII, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartIV (the lists of roadmaps on main and by results are empty); three objects in common: the local worlds and evaluation algebras behind the arena of a pool, which PressureLawsAndTaggedPacketsPartIII §1.3 uses through its API and whose scope says this roadmap states them: owner ActivationOfProjectedProductsPartIV §2.5; chunks, fleets, Wet and payoffs: owner ActivationOfProjectedProductsPartIII §2.18, cited here; banks, beacons and the radar, which ActivationOfProjectedProductsPartIII and ActivationOfProjectedProductsPartV name as this roadmap's: owner ActivationOfProjectedProductsPartIV.

**Supplier order.** The dependency check:

```
depcheck: 131 roadmaps, 631 edges, 0 problem(s)
```

The section check reads the eight suppliers that are pull requests at their heads and reports `sections: 0 finding(s)`, with no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. Every supplier is earlier in the merge order. No gap, no "must provide" line; `additions.json` is `{"additions": []}` and the plan declares none. One fact about the order, which is not this package's to change: it lists ActivationOfProjectedProductsPartV before this roadmap, and that roadmap cites sections of this one as a supplier; this README names it only as a consumer.

**Form.** `metadata.toml` has `topic = "math.NT"` and `core = true`, right for what the roadmap builds. The manifest records both cited works, with no local path; its page numbers are the printed ones. The README has no pull-request number, date, path or process word.

**Filed text.** Sections §1–§17 of the filed text of board issue 41538 were set beside 1.1–4.17. Statements, hypotheses, constants (10⁻⁶, 20q, 1000q, log 2/8, 32q, 100q, 500q, 600q) and statuses agree. The filed citation "Part II §14(d)" follows its text to ActivationOfProjectedProductsPartIII §2.18; the filed description of an action in §2(b) is carried as the citation of PressureLawsAndTaggedPacketsPartV §2.3(b), which states the same laws over a commutative ring; the filed line ranges of library files are carried as declaration names. The interior slopes x_K, which the filed §14 fixes, are data of the coast here, and every statement holds for every choice: stated precisely, not changed. The general forms (2.8(c), 3.12(c), (d), 3.13(c), (d), 4.16(a), 4.17(f), 4.18) stand beside the filed ones, which stay targets.

Filed text: 17 sections compared (with the Scope, the Notation, the end goal and the Sources of board issue 41538); departures: none

Downstream use: the bank class and banks from scenes (1.1(d), 2.8(b); what ActivationOfProjectedProductsPartV §3.14(f) composes), 6 clauses: scene with modular prices → PressureLawsAndTaggedPacketsPartII §1.13(e); number field and ring map K → ℂ_p → Mathlib `NumberField`, `PadicComplex`; costs over (S, K) → PressureLawsAndTaggedPacketsPartII §1.3; arena → PressureLawsAndTaggedPacketsPartIII §1.2(b); good stencil fitting a desk, Full, Ask, credit, cap → 1.1(a)–(c) with ActivationOfProjectedProductsPartIII §2.18; held symbols of size ≤ 1 → PressureLawsAndTaggedPacketsPartII §1.2.

Downstream use: the shine theorem (3.13(b); used by ActivationOfProjectedProductsPartV after its §§1.4 and 1.5(e)), 4 clauses: activation problem with its range → ActivationOfProjectedProductsPartII §4.14(a); Light(A, c) → 3.9(e); chart → PressureLawsAndTaggedPacketsPartIV §5.10(f); good beacon and its credit → 3.13(a) with 1.1(a).

Downstream use: the radar (4.17; used by ActivationOfProjectedProductsPartV §2.9(d)), 7 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; bank arena at v : K → ℂ_2 → 1.1(d); good beacon → 3.13(a); coast → 4.14(c); cabin, Shield, Back, In, Out → 4.16; toll → 4.16; H_fin(v) → PressureLawsAndTaggedPacketsPartII §1.3. In Lean: not statable at the pins, as the module docstring says; its reason (the carriers are sections of roadmaps, not library declarations) holds for the suppliers as they are now.

## Not verifiable

- ActivationOfProjectedProductsPartII has no package and no pull request: I read its accepted design on the board. Its section numbers (§4.14, §4.15) are those of that design and may move when its package is written.
- The steps of the T2 routes of 2.5 and 2.6 inside RC/Virtual (Yard, Fence, Band, Project, Execute, Multiply, Probe, Quote, Pull, Block) were not followed line by line: I read the statements they serve (Dial, Reach.buy, Amplifies, lift, the rig lemmas used by the tickets) and RC/Virtual/Value.lean. The README claims no more of them than an outline.
- Nothing was built from the source library; "proved in the collection's Lean development" was checked as the README defines it, by the presence of the declaration with a closed term in the file read.
- LeanSearch did not answer for the one declaration; the duplication check rests on Loogle's empty result and on my own search of the pinned libraries.

## Source issues

- none

## For the human reviewers

- Licence: both sources are files of the repository openai/math, Apache-2.0 with the copyright placeholder of the licence's appendix unfilled (filed text, licence field); `sources.toml` records them as the authors' own pages.
- Clauses 2.5(d), 2.8(c), 3.12(c), (d), 3.13(c), (d), 4.16(a), 4.17(f) and 4.18 are stated and routed by this roadmap alone ("written here" in their Locators lines); the formal library proves the cases p = 2, beat log 2/8 and ℝ³.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1550284fa19f49f58f059b7c7413db52ebfba1ed", "job": "REV-PKG-ActivationOfProjectedProductsPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
