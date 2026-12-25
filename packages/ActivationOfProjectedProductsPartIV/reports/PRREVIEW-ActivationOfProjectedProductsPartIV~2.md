# Review of ActivationOfProjectedProductsPartIV (pull request #9036 at 3b3c639)
**Verdict:** needs changes

**Summary.** Needs changes, for one clause: the route of 3.10(b) ends a chain of inequalities with "> 0", which is false when q ≥ 1, a case the statement allows. The statement 3.10(b) itself is true, and dropping the clause repairs it. The head is the one the previous review read, so its two small corrections (the description's "unconditional", and "planned" for Part I) are still open and are repeated here. Everything else was checked again and holds: the fifteen sampled sections agree with their sources, every supplier citation states what is used, and the Checks recompute.

## R01 (P2) — The route of 3.10(b) asserts (1 − q)·dens(R)·Π_k w_k > 0, which fails for q ≥ 1

The route of 3.10(b) (README line 435) ends: "so Λ(interior) ≥ dens(R)·Π_k w_k > (1 − q)·dens(R)·Π_k w_k > 0." Statement (b) assumes only q > 0. At q = 1 the middle term is 0, and at q = 2 it is −dens(R)·Π_k w_k, so the last inequality is false. On the Check's box [1, 2] with q = 1 the chain reads 1/2 ≥ 1/4 > 0 > 0.

The statement does not need it. By 3.9(b) a spot offers r when max(r, 0) < Λ(interior D), so (b) needs Λ(interior) to exceed both (1 − q)·dens(R)·Π_k w_k and 0, and Λ(interior) ≥ dens(R)·Π_k w_k > 0 gives both for every q > 0. The source agrees with the statement: `Spot.rect_money` in OAI26lib AX/Prism/Rect.lean assumes 0 < q and nothing more. The filed text's route does not have this chain.

Repair, in the route only: "so Λ(interior) ≥ dens(R)·Π_k w_k, which exceeds both (1 − q)·dens(R)·Π_k w_k and 0."

## C01 — The description calls the radar unconditional, but 4.18 still assumes a bank arena or modular prices

Not repaired since the previous review (the head is unchanged). The last sentence of **Approach and generality** in the description reads "The world rules always hold, so the radar is unconditional." What 4.18 removes is the instance argument WAPI and nothing else: 4.18(a) still takes a bank arena of H at v, and 4.18(b) a scene with modular prices. Only 4.18(c), for the star scene, has no hypothesis. A correct wording: "The world rules always hold, so the radar needs no hypothesis on them (4.18(a)), and for the star scene none at all (4.18(c))."

## C02 — Part I is called "the planned ActivationOfProjectedProducts", but its text now exists in an open pull request

Not repaired since the previous review. The Conventions say "Part I is the planned ActivationOfProjectedProducts" (line 36) and "the charts of the planned ActivationOfProjectedProducts" (line 43). That roadmap is now added by an open pull request that this pull request's merge order lists before it, and its README defines the charts the homonym note warns about (finite sets of spots). Drop "planned" in both places. "The planned SimultaneousArithmeticRealizationPartV" on line 43 stays accurate.

## Verified sound

| statement | instances tried | values computed (README side / check side) | result | change |
|---|---|---|---|---|
| 1.1 stencils, desks, bank | library Stencil, Desk, Good, Fits, credit, cap, Full, Ask, Bank.earn | fields and hypotheses agree one by one; Full target (d, 0), Ask target (h_k, 0); full_valid, ask_valid present | true; = Weave/Stencil, Weave/Book, Bank/API | none |
| 1.2 chords | I = {1,2}; ℂ_2 witnesses of the Checks | (x₁+x₂)² both sides; 2 ≠ 4 at (1,1); 1 − 9 = −8; (9/4)² − (1/4)² = 5, norm 1 | true; = chord_pull, chord_part, mul_miss, mul_miss_window | none |
| 1.3 glasses, lenses | library Glass (mesh, focus), Lens.refine_score | focus d = 1, δ = 0.3: 1 + 1 − 0.3 = 1.7 ≤ 2; fields match | true | none |
| 1.20 evaluation algebras | library World.A, completion file | World.A is a separation quotient; completion used only for the model | Check "not completed" true | none |
| 2.4 reaches, midpoint | library Keeps, Reach, Cmd.iff, Trio, Reach.mid | Reach.mid needs ⊥ < cost(base), as the README states; convex law asks real values (PressureLawsAndTaggedPacketsPartII §1.5) | true | none |
| 2.5 dials, amplification | library Dial, Dial.trio, Reach.buy, drive, amplify, lift; Check on an unheld leaf | value of a word with an unheld leaf changes with the retraction; values used in (d) do not | true | none |
| 2.6 rigs | library Rig, exist_rig, Rehearsal, Cue, stage, play_word | rig fields agree; exist_rig hypotheses = 2.6(e); stage needs a nonempty index, as stated | true | none |
| 2.7(e),(f) bank inequality (headline) | two midpoints; Check numbers | (has, q+cap, 0, h), (has, p, 2a, 2b−2δ) → (has, (q+cap+p)/2, a, b+h/2−δ); (6,1,2.375), (2,1,1.875) → (4,1,2.125); 4·payoff(h/4) = payoff(h) | true; = earn_literal | none |
| 2.8 banks from scenes (headline) | pool_bank, from_scene; +∞ engine | (a) = pool_bank, (b) = from_scene; +∞ engine satisfies blank and earn, and lies in no pool | true | none |
| 3.10(b) boxes | box [1, 2], ι empty; q = 1/2, 1, 2 | mass 1/2, dens(2) = 1/4; offers (1−q)/4: 1/8, 0, −1/4, all with max(·, 0) < 1/2 | statement true; route's "> 0" false at q ≥ 1 | R01 |
| 3.10(a) momentum cells | {p_∗ > 0}; rect_good, Cell.cut, Cell.away | Λ({p_∗ > 0}) = ∞; set meets every neighbourhood of 0, so not a cell (PressureLawsAndTaggedPackets §1.1) | true | none |
| 3.12 lex scores; Lean (c) | K = {(0,0,1),(1,−5,0),(0,1,−3)}; non-closed K; n = 0 | f = 21x₁+4x₂+x₃ gives 1, 1, 1; −β ≥ 1 against β ≥ 1; simp, aesop, exact?, rfl fail | true, not padding | none |
| 3.13(b),(d) shine (headline) | tint q = h = 10⁻⁶, n = 692800 | (1−2q)(1−20q)(1−600q) ≥ 1−622q; 692800·0.999978/692454 = 1.000478; beat = log 2/8 = 0.086643 | true; = Light.shine | none |
| 4.14 halos, desk | line, d·b_b at the radar's depth | dab value 0.346574; mass([−1,1]) = 1/√2, moment 0.490129; s(1−q) ≥ 1+q, s(1+q) ≤ 2 for d < qδ | true | none |
| 4.15 literal bit | p = 2 | d·b_b = 4·beat = log 2/2 = 0.346574; copy and lamp signatures as (c), (b) | true; = Hoist/Bool, Hoist/Forward | none |
| 4.16 cabins, Radar; (a) | p = 13, 17 | 2bp: 2.252728 ≤ log 13 = 2.564949; 2.945876 > log 17 = 2.833213; p·log 2/4 − log p increasing for p > 5.77 | true; = Radar/Surface, API | none |
| 4.17 radar, (f) (headline) | chain; p = 3 | H(c+In)+ρ < R(Full)+credit−cap ≤ R(Ask) ≤ H(c+Out); b = 0.061034, 9b = 0.549306 ≤ log 3, 2b = 0.122068; toll (log 2)²/4 = 0.120113 | true; = radar at p = 2 | none |
| 4.18 without WAPI | star scene | WAPI by PressureLawsAndTaggedPacketsPartIII §4.9(d); star scene by ArithmeticTensorProductFormulaPartX §§3.3, 4.2(a′) for nonempty I | true | none |
| C01 description sentence | 4.18(a)–(c) | (a) assumes a bank arena; (b) modular prices; (c) none | "unconditional" overstates | C01 |
| C02 "planned" Part I | open head of ActivationOfProjectedProducts | its README defines charts as finite sets of spots | out of date | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | chunks, Wet, payoff |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes | frames, cells, slabs |
| 1.1 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ, mass |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.1 | yes | yes | sites, core |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | configurations, holding |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | costs, fin(v) |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes | yes | tests, arenas (b) |
| 1.2 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | entries, slots |
| 1.2 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | emit_e |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | actions (b) |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes | yes | cuts, cells convex |
| 1.2 | PressureLawsAndTaggedPackets §1.3 | yes | yes | projection laws |
| 1.3 | PressureLawsAndTaggedPackets §1.1 | yes | yes | cuts by hyperplanes |
| 1.3 | PressureLawsAndTaggedPackets §1.2 | yes | yes | additivity of Λ |
| 1.3 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (d) finite tail mass |
| 1.19 | PressureLawsAndTaggedPackets §1.1 | yes | yes | fences cut cells |
| 1.19 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | holding |
| 1.19 | PressureLawsAndTaggedPacketsPartII §1.5 | yes | yes | tapes, taps, mono_tap |
| 1.19 | PressureLawsAndTaggedPacketsPartIII §1.1 | yes | yes | words over L |
| 1.19 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes | yes | tests, Meets over ℂ_p |
| 1.19 | PressureLawsAndTaggedPacketsPartIII §1.3 | yes | yes | implementing tapes, quotes |
| 1.19 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | west fence |
| 1.20 | PressureLawsAndTaggedPackets §1.1 | yes | yes | sites |
| 1.20 | PressureLawsAndTaggedPackets §1.3 | yes | yes | signal-model laws |
| 1.20 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | holding |
| 1.20 | PressureLawsAndTaggedPacketsPartII §1.5 | yes | yes | Has, splits |
| 1.20 | PressureLawsAndTaggedPacketsPartIII §1.1 | yes | yes | signal models over L |
| 1.20 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | actions |
| 1.20 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | fences, sides |
| 2.4 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | rows (Conventions there) |
| 2.4 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | good configurations |
| 2.4 | PressureLawsAndTaggedPacketsPartII §1.5 | yes | yes | Mix_u, convex |
| 2.5 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | Wet, payoff |
| 2.5 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | cages, hydro, ignite |
| 2.5 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | holding |
| 2.5 | PressureLawsAndTaggedPacketsPartII §1.5 | yes | yes | taps, Mix |
| 2.5 | PressureLawsAndTaggedPacketsPartIII §1.1 | yes | yes | words |
| 2.6 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | (a) cages on windows |
| 2.8 | ActivationOfProjectedProductsPartIII §3.16 | yes | yes | (a) E_r hydro |
| 2.8 | PressureLawsAndTaggedPacketsPartII §1.4 | yes | yes | means |
| 2.8 | PressureLawsAndTaggedPacketsPartII §1.13 | yes | yes | (e) modular prices |
| 2.8 | PressureLawsAndTaggedPacketsPartII §2.7 | yes | yes | formulas |
| 2.8 | PressureLawsAndTaggedPacketsPartII §2.9 | yes | yes | formula exists |
| 2.8 | PressureLawsAndTaggedPacketsPartII §3.10 | yes | yes | (a) E_r |
| 2.8 | PressureLawsAndTaggedPacketsPartII §3.11 | yes | yes | (b) costs of a formula |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §1.3 | yes | yes | pools, (a) arena of a pool |
| 2.8 | ArithmeticTensorProductFormulaPartX §2.5 | yes | yes | definition recalled |
| 3.9 | ActivationOfProjectedProductsPartII §4.14 | yes | yes | (a), (c) |
| 3.9 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | chunks, Wet |
| 3.9 | PressureLawsAndTaggedPackets §1.1 | yes | yes | cells |
| 3.9 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | cones, sectors |
| 3.10 | ActivationOfProjectedProductsPartII §4.14 | yes | yes | boxes of Conventions there |
| 3.10 | PressureLawsAndTaggedPackets §1.1 | yes | yes | cut rule; cell without 0 avoids a neighbourhood of 0 |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (a) strict faces, (c) density |
| 3.11 | ActivationOfProjectedProductsPartII §4.14 | yes | yes | (e) tangents |
| 3.11 | PressureLawsAndTaggedPackets §1.1 | yes | yes | dilates of cells |
| 3.11 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (c), (d) |
| 3.13 | ActivationOfProjectedProductsPartII §4.14 | yes | yes | ranges, groupings |
| 3.13 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | fleets |
| 3.13 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | cones dilation-invariant |
| 4.14 | ActivationOfProjectedProductsPartII §4.14 | yes | yes | (a) range homogeneous |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (a) closed cone, (c) polar form |
| 4.14 | PressureLawsAndTaggedPackets §1.2 | yes | yes | slab mass |
| 4.14 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (d) |
| 4.15 | PressureLawsAndTaggedPackets §1.4 | yes | yes | ghosts, lifted projections |
| 4.15 | PressureLawsAndTaggedPackets §1.5 | yes | yes | worlds, forward |
| 4.15 | PressureLawsAndTaggedPackets §2.1 | yes | yes | rule (vi), WAPI |
| 4.15 | PressureLawsAndTaggedPacketsPartII §1.1 | yes | yes | sites |
| 4.15 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | records |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §1.1 | yes | yes | (c) compactness |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes | yes | compact, model, wall, copy_bit |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §2.4 | yes | yes | (b), (c) heads |
| 4.16 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | holding passes to sums |
| 4.16 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | costs |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes | yes | base, mono, wall, test, add_test |
| 4.17 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (d) WAPI holds |
| 4.18 | ArithmeticTensorProductFormulaPartX §3.3 | yes | yes | star scene over nonempty I |
| 4.18 | ArithmeticTensorProductFormulaPartX §4.2 | yes | yes | (a′) |

Downstream use: the radar 4.17 (ActivationOfProjectedProductsPartV §2.9(d)), 10 clauses: WAPI → PressureLawsAndTaggedPackets §2.1, discharged by PressureLawsAndTaggedPacketsPartIII §4.9(d); problem A → ActivationOfProjectedProductsPartII §4.14(a); chart a → PressureLawsAndTaggedPacketsPartIV §5.10(f); good beacon B → 3.13(a); coast C → 4.14(c); costs H → PressureLawsAndTaggedPacketsPartII §1.3; v : K → ℂ_2 → Mathlib `PadicComplex`; arena R → PressureLawsAndTaggedPacketsPartIII §1.2(b); bank → 1.1(d); Radar(H, v, C) → 4.16 with records of PressureLawsAndTaggedPacketsPartII §1.2.

Downstream use: banks from scenes 2.8(b) (ActivationOfProjectedProductsPartV §3.14(f)), 7 clauses: scene → PressureLawsAndTaggedPackets §1.1; modular prices → PressureLawsAndTaggedPacketsPartII §1.13(e); number field K → Mathlib `NumberField`; costs → PressureLawsAndTaggedPacketsPartII §1.3; ring map v : K → ℂ_p → Mathlib `PadicComplex`; arena → PressureLawsAndTaggedPacketsPartIII §1.2(b); bank → 1.1(d).

Downstream use: the shine theorem 3.13(b) (ActivationOfProjectedProductsPartV, which cites §3.13), 5 clauses: problem A → ActivationOfProjectedProductsPartII §4.14(a); Light(A, c) → 3.9(e); chart → PressureLawsAndTaggedPacketsPartIV §5.10(f); good beacon at beat → 3.13(a), (c); credit → 1.1(a). None of the three is statable at the pins, because their carriers belong to roadmaps that are not on main; the module docstring names each with what it lacks, and that is correct.

- Previous review: it had no findings; its two small corrections are unrepaired at this unchanged head and are C01 and C02 above.
- Source locators checked against the text: OAI26TSF Proposition 8.43 (p. 203); Definition 8.44 and Theorem 8.45 with hM(1 − M/B) (p. 204, OAI26TSF line 10186); §8.6 (p. 205); §8.6.2 and s = log p/(2p²) (p. 207, OAI26TSF line 10308); d = sp/a (p. 212); Definition 8.61 and Assumption 8.62 (p. 222). OAI26lib at 25d68c0 was opened for all 15 sampled sections, about 30 files, among them Weave/{Stencil, Book, Chord, Miss, Glass, Lens}, Bank/{API, Rig, Ticket, Earn, FromScene}, Chorus/{Base, Dial, Lift, Build}, Burn/Hydro, Prism/{Cuts, Rect, Height, Beacon, API, Shine}, Hoist/{Bool, Forward}, Radar/{Surface, API, Rate}, Mist/Station and RC/Virtual/{Fence, Evaluation, Completion, Value}.
- Library declarations checked at the pin, all present: `IsCompact.exists_isMinOn`, `geometric_hahn_banach_open`, `lebesgue_number_lemma_of_metric`, `IsCompact.uniformContinuousOn_of_continuous`, `MeasureTheory.tendsto_integral_of_dominated_convergence`, `Convex.addHaar_frontier`, `isCompact_iff_ultrafilter_le_nhds`, `IsOpen.add_left`, `Convex.add`, `Real.add_one_le_exp`, `InnerProductSpace.toDual`, `PadicComplex`, `SeparationQuotient`, `IsUltrametricDist`. No Mathlib or Tau Ceti statement of the lex separation was found.
- Cross-roadmap citations: 80 *Needs:* citations resolved at the heads the section check reads (table above), with the homonym pointers of the Conventions. The consumer ActivationOfProjectedProductsPartV cites only ids this README has (§§1.1, 1.2, 2.8, 3.9, 3.10, 3.11, 3.13, 4.14, 4.16, 4.17).
- Automatic checks, run again: dependency check `depcheck: 137 roadmaps, 677 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 211529247972`. Merge order: ActivationOfProjectedProductsPartIII, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII come before this roadmap and ActivationOfProjectedProductsPartV after; no upward edge.
- Lean: `lake env lean` on Suggested.lean gives only `declaration uses 'sorry'` (line 69). The type of `exists_one_le_linearMap_of_isCompact_lexPos` equals README 3.12(c). The one-tactic probe (simp, aesop, exact?, infer_instance, rfl) fails. No change outside the folder; metadata `math.NT`, `core = true`.
- Filed text: 17 sections compared, with the scope and end-goal paragraph (the filed text, board issue 41538); departures: none. The three rows recorded as corrected (1.1, 2.5, 4.16) were checked against the findings they name. Family numbers follow their texts, and the statuses are as filed. The chain of R01 is an addition here, not in the filed route.
- Additions beyond the filed text (1.19, 1.20, 2.5(d), 2.8(c), 3.12(c)–(d), 3.13(c)–(d), 4.16(a), 4.17(f), 4.18): each route was recomputed step by step and holds.

Overlap check: read ActivationOfProjectedProductsPartV, ActivationOfProjectedProductsPartIII, PressureLawsAndTaggedPacketsPartIII, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealizationPartIII; nothing shared. The lists on main and by results are empty. 1.19 states over every normed field what PressureLawsAndTaggedPacketsPartIII §§1.2–1.3 state over ℂ_p, and says where the general form belongs. No other roadmap defines halos, beacons, banks or local worlds; the stencils of ArithmeticTensorProductFormulaPartVI and PressureLawsAndTaggedPacketsPartVIII are the homonyms the Conventions disclaim.

Source independence: about 36 passages compared with 2 sources (about 30 library files, 6 manuscript passages: Proposition 8.43, Definition 8.44 with Theorem 8.45, §8.6.2 at pp. 207 and 212, Definition 8.61, Assumption 8.62), none shared beyond forced formulas. Largest share: OAI26lib, cited in all 20 Locators lines. The layer order is the one the needs lines force (2.7 needs 1.1–1.3; 3.13 needs 1.1; 4.17 needs 1.1, 1.2 and 3.13 through 4.14), and it does not follow the manuscript's §§8.5–8.7.

Research link: the headline targets are the bank, beacon and radar steps behind the activation inequality, OpenAI (2026), OAI26TSF Proposition 8.43 with Assumption 8.62 (pp. 203, 222), which that manuscript uses on its route to finiteness of Tate–Shafarevich groups. This rests on the README's Summary and Downstream consumers and on OAI26TSF §§8.5–8.7, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and importance tests for OAI26TSF and OAI26lib (openai/math at 25d68c0, machine-written, unrefereed). These carry 2.7(f), 2.8(b), 3.13(b) and 4.17 (earn_literal, from_scene, Light.shine, radar), and Theorem 8.45 at every prime. Field: number theory. No cited author matches CBirkbeck.

## Not verifiable

- The clauses written here (2.5(d), 2.8(c), 3.12(c)–(d), 3.13(c)–(d), 4.16(a), 4.17(f), 4.18) have no source text. I checked them by recomputing their routes step by step, not against a source.
- The sections outside the sample (1.19, 3.9, 3.11, 4.14) were read and recomputed, but their locators were opened only where a sampled section led to them.

## Source issues

- none

## For the human reviewers

- none
