# Review of ActivationOfProjectedProductsPartIV (pull request #9036 at 3b3c639)
**Verdict:** accepted

**Summary.** Accepted: no finding. The fifteen sampled sections agree with the collection's Lean library and manuscript at their locators. Every supplier citation resolves to a section that states what is used. The Checks and worked arithmetic recompute correctly, and the routes of the clauses written here (every prime, every beat, every dimension) hold step by step. There are two small corrections, both about wording: the description calls the radar unconditional, and the README calls Part I "planned" although its text is now in an open pull request. There are no format notes, and nothing is left for a human to decide beyond the final approval.

## C01 — The description calls the radar unconditional, but 4.18 still assumes a bank arena or modular prices

The last sentence of **Approach and generality** in the description reads "The world rules always hold, so the radar is unconditional." What 4.18 removes is the instance argument WAPI and nothing else: 4.18(a) still takes a bank arena of H at v, and 4.18(b) a scene with modular prices. Only 4.18(c), for the star scene, has no hypothesis. A reader of the description would therefore take the radar to need nothing. The README's own Summary says it correctly ("so that it also holds without them"). A correct wording would be: "The world rules always hold, so the radar needs no hypothesis on them (4.18(a)), and for the star scene none at all (4.18(c))." The repair is that sentence of the summary block, or a new block written from the README.

## C02 — Part I is called "the planned ActivationOfProjectedProducts", but its text now exists in an open pull request

This happens twice in the Conventions: "Part I is the planned ActivationOfProjectedProducts" (line 36) and "the charts of the planned ActivationOfProjectedProducts" (line 43). The roadmap ActivationOfProjectedProducts is now added by an open pull request, #9034, which this pull request's merge order lists before it. Its README defines the charts that the homonym note warns about (its line 40: a chart there is a finite set of spots). "Planned" tells a reader that there is no text to look up. Drop the word in both places. "The planned SimultaneousArithmeticRealizationPartV" on line 43 stays accurate, since that roadmap has no pull request yet.

## Verified sound

| statement | instances tried | values computed (README side / check side) | result | change |
|---|---|---|---|---|
| 1.1 stencils, desks, bank | scalar chunk (1,1,1), q = 1/100, R(x) = 1 | R(y) = 25: 1 ≤ 4·0.01·25 = 1, payoff 0.8, credit 1.6 at h = 2; R(y) = 24: 0.96 < 1, Wet fails | true; fields = Weave/Stencil.lean, Bank/API.lean | none |
| 1.1 kept, Full/Ask | entry of (1,1,1); library `kept`, `full`, `ask` | kept(j; x, y) true, kept(j; y, x) false; Full target (d, 0), Ask target (h_k, 0), song over ordered pairs | matches Book.lean | none |
| 1.2 chords | I = {1,2}, φ constant; ℂ_2 witnesses | full e: (x₁+x₂)² both sides; equality e: 2 ≠ 4 at (1,1); 1 − 9 = −8, val 3·log 2; (9/4)² − (1/4)² = 5, norm 1 | true; hypotheses needed | none |
| 1.3 glasses, lenses | trivial glass; focus d = 1, δ = 0.3 | 1 + 1 − 0.3 = 1.7 ≤ 2; a_σ and b_ζ shift alike by 2(d − B); Glass.mass/view, Lens.Focus fields match | true | none |
| 1.19 quotes over 𝔽 | empty multiset; empty-tape model | quote(c, ∅) = E(c, 0); empty-tape model meets (a)–(c), fails (d) for every h > −log m | true; Impl.uniq, dup_le, mono match | none |
| 1.20 evaluation algebras | library World.A | World.A = SeparationQuotient (Evaluation.lean); Completion.lean completes only for the model; ‖1‖ ≤ 1, ‖aⁿ‖ = ‖a‖ⁿ proved | Check "not completed" true | none |
| 2.4 reaches, midpoint | empty command | Keeps with empty log gives cost(b) ≤ cost(t) ≤ β; Reach.mid needs ⊥ < cost(b); convex law asks real values (PressureLawsAndTaggedPacketsPartII §1.5) | true | none |
| 2.6 rigs | library Rig, exist_rig | eight rig fields agree; exist_rig hypotheses = 2.6(e); Σ_σ tone_σ = e_D(s)(sw_s) by Glass.view | true | none |
| 2.7(f) bank inequality (headline) | midpoint Check; earn_literal | (kept,6,1,2.375) and (kept,2,1,1.875) give (kept,4,1,2.125) = (kept,(10+6)/4,1,2+1/4−1/8); 4·payoff(h/4) = payoff(h) | true; = earn_literal | none |
| 2.8 banks from scenes (headline) | pool_bank, from_scene; +∞ engine | (a) = pool_bank, (b) = from_scene; pool (reps of fin(v), E_r, F.hot) as (c); +∞ satisfies blank and earn but is in no pool | true | none |
| 3.9 prisms, light | rigid tints; two-lane facet | (1e−6,1e−6,1e−12,0) good, (…,2e−12,0) not, (…,2e−12,1) good; triple (x(0,0),y,z(0,1)): 1 + 0 > 0, t-clause alone would force j = j′ | true; = Prism.Valid | none |
| 3.11 bins | q = h = 10⁻⁶ | n = 692800, n·h = 0.6928 ≥ 0.692731; c₀ = 1.000032, c_(n−1) = 1.999506 ≤ 1.999968; gap 1.000133e−6 > 1.000052e−6; (b) gives 40qh < 2qh | true; = Bins.lean | none |
| 3.12 lex scores; Lean (c) | K = {(0,0,1),(1,−5,0),(0,1,−3)}; non-closed K; n = 0 | f = 21x₁+4x₂+x₃ gives 1,1,1; −β ≥ 1 against β ≥ 1; Pi.Lex: ∃ i, x_j = 0 for j < i, x_i > 0; simp, aesop fail | true, not padding | none |
| 3.13(b),(d) shine (headline) | one facet at tint of 3.11 | credit/(b·c) ≥ 692800·0.999978/692454 = 1.000478; c_i(1−2q)b ≤ 2b as c_i ≤ 2; = Light.shine | true | none |
| 4.15 literal bit | p = 2, band (1,2) | d ≤ log 2/2 = 0.346574; radar d = 2·beat, d·b_b = log 2/2; copy and lamp signatures (Realizable.{1}) = (c), (b) | true | none |
| 4.16 cabins, Radar; (a) | one entry two wires; p = 13, 17 | air = wire_i·wire_k; 2bp = 2.2527 ≤ log 13 = 2.5649, 2.9459 > log 17 = 2.8332; p²b = log p/2 for b = log p/(2p²) | true; = Radar/Surface, API | none |
| 4.17 radar, (f) (headline) | chain; p = 3 | H(c+In)+ρ < R(Full)+credit−cap ≤ R(Ask) ≤ H(c+Out); b = 0.061034: 3b ≥ 2b, 9b = 0.549306 ≤ log 3, 2b = 0.122 < log 3 | true; = radar at p = 2 | none |
| 4.18 without WAPI | star scene | WAPI by PressureLawsAndTaggedPacketsPartIII §4.9(d) (at every scene and prime, PressureLawsAndTaggedPackets §2.1); ArithmeticTensorProductFormulaPartX §4.2(a′) for nonempty I | true | none |
| C01 description sentence | 4.18(a)–(c) | (a) assumes bank arena; (b) modular prices; (c) none | "unconditional" overstates | C01 |
| C02 "planned" Part I | open head of ActivationOfProjectedProducts | its README line 40 defines charts as finite sets of spots | out of date | C02 |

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
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | actions (b), no norm |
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
| 1.19 | PressureLawsAndTaggedPacketsPartIII §1.3 | yes | yes | implementing tapes named |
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
| 2.5 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | cages, hydro, spawn |
| 2.5 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | holding |
| 2.5 | PressureLawsAndTaggedPacketsPartII §1.5 | yes | yes | taps, Mix |
| 2.5 | PressureLawsAndTaggedPacketsPartIII §1.1 | yes | yes | words |
| 2.6 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | (a) cages on windows |
| 2.8 | ActivationOfProjectedProductsPartIII §3.16 | yes | yes | (a) E_r hydro, char 0 |
| 2.8 | PressureLawsAndTaggedPacketsPartII §1.4 | yes | yes | means |
| 2.8 | PressureLawsAndTaggedPacketsPartII §1.13 | yes | yes | (e) modular prices |
| 2.8 | PressureLawsAndTaggedPacketsPartII §2.7 | yes | yes | formulas |
| 2.8 | PressureLawsAndTaggedPacketsPartII §2.9 | yes | yes | formula exists |
| 2.8 | PressureLawsAndTaggedPacketsPartII §3.10 | yes | yes | (a) E_r, Hot(S, p, 1) |
| 2.8 | PressureLawsAndTaggedPacketsPartII §3.11 | yes | yes | (b) costs of a formula |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §1.3 | yes | yes | pools, (a), API |
| 2.8 | ArithmeticTensorProductFormulaPartX §2.5 | yes | yes | definition recalled |
| 3.9 | ActivationOfProjectedProductsPartII §4.14 | yes | yes | (a), (c) |
| 3.9 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | chunks, Wet |
| 3.9 | PressureLawsAndTaggedPackets §1.1 | yes | yes | cells |
| 3.9 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | cones, sectors |
| 3.10 | ActivationOfProjectedProductsPartII §4.14 | yes | yes | boxes of Conventions there |
| 3.10 | PressureLawsAndTaggedPackets §1.1 | yes | yes | cut rule |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (a) strict faces, (c) density |
| 3.11 | ActivationOfProjectedProductsPartII §4.14 | yes | yes | (e) tangents |
| 3.11 | PressureLawsAndTaggedPackets §1.1 | yes | yes | dilates of cells |
| 3.11 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (c) a·Λ, (d) |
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
| 4.15 | PressureLawsAndTaggedPacketsPartIII §2.4 | yes | yes | (b), (c) heads, Deep |
| 4.16 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | holding passes to sums |
| 4.16 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | costs |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes | yes | base, mono, wall, test, add_test |
| 4.17 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (d) WAPI holds |
| 4.18 | ArithmeticTensorProductFormulaPartX §3.3 | yes | yes | star scene over nonempty I |
| 4.18 | ArithmeticTensorProductFormulaPartX §4.2 | yes | yes | (a′) |

Downstream use: the radar 4.17 (ActivationOfProjectedProductsPartV §2.9(d)), 10 clauses: WAPI → PressureLawsAndTaggedPackets §2.1, discharged by PressureLawsAndTaggedPacketsPartIII §4.9(d); problem A → ActivationOfProjectedProductsPartII §4.14(a); chart a → PressureLawsAndTaggedPacketsPartIV §5.10(f); good beacon B → 3.13(a); coast C → 4.14(c); costs H → PressureLawsAndTaggedPacketsPartII §1.3; v : K → ℂ_2 → Mathlib `PadicComplex`; arena R → PressureLawsAndTaggedPacketsPartIII §1.2(b); bank → 1.1(d); Radar(H, v, C) → 4.16 with records of PressureLawsAndTaggedPacketsPartII §1.2.

Downstream use: banks from scenes 2.8(b) (ActivationOfProjectedProductsPartV §3.14(f)), 7 clauses: scene → PressureLawsAndTaggedPackets §1.1; modular prices → PressureLawsAndTaggedPacketsPartII §1.13(e); number field K → Mathlib `NumberField`; costs → PressureLawsAndTaggedPacketsPartII §1.3; ring map v : K → ℂ_p → Mathlib `PadicComplex`; arena → PressureLawsAndTaggedPacketsPartIII §1.2(b); bank → 1.1(d).

Downstream use: the shine theorem 3.13(b) (ActivationOfProjectedProductsPartV, after its §§1.4 and 1.5(e)), 5 clauses: problem A → ActivationOfProjectedProductsPartII §4.14(a); Light(A, c) → 3.9(e); chart → PressureLawsAndTaggedPacketsPartIV §5.10(f); good beacon at beat → 3.13(a), (c); credit → 1.1(a). None of the three is statable at the pins, because their carriers belong to roadmaps that are not on main; the module docstring names each with what it lacks, and that is correct.

- Source locators checked against the text: 11 of OAI26TSF (Proposition 8.43, p. 203; Definition 8.44 and Theorem 8.45 with hM(1 − M/B), p. 204, OAI26TSF line 10186; §8.6, p. 205; §8.6.2 and s = log p/(2p²), p. 207; d = sp/a, p. 212; Definition 8.61 and Assumption 8.62, p. 222). OAI26lib at 25d68c0 was opened for all 15 sampled sections: 27 files, including Weave/{Stencil, Book, Chord, High, Miss, Local, Glass, Lens}, Chorus/Base, Bank/{API, Rig, Earn, FromScene}, Prism/{API, Bins, Height, Beacon, Shine}, Hoist/{Bool, Forward}, Radar/{Surface, API, Rate}, Mist/Station, RC/Virtual/{Implement, Evaluation, Completion}.
- Library declarations opened at the pin: `geometric_hahn_banach_open`, `lebesgue_number_lemma_of_metric`, `IsCompact.uniformContinuousOn_of_continuous`, `MeasureTheory.tendsto_integral_of_dominated_convergence`, `Convex.addHaar_frontier`, `IsCompact.exists_isMinOn`, `isCompact_iff_ultrafilter_le_nhds`, `IsOpen.mul_left` (additive form), `Real.add_one_le_exp`, `InnerProductSpace.toDual`, and `Pi.Lex` with its `<` instance (Order/PiLex.lean), each in the file the supplier contracts name. No Mathlib or Tau Ceti statement of the lex separation was found.
- Cross-roadmap citations: 80 *Needs:* citations were resolved at the heads the section check reads (table above), together with the homonym pointers of the Conventions (PressureLawsAndTaggedPackets §§1.9, 4.1; PressureLawsAndTaggedPacketsPartIV §2.2; PressureLawsAndTaggedPacketsPartVIII; ArithmeticTensorProductFormulaPartV §7.1; ArithmeticTensorProductFormulaPartVI §3.4; SimultaneousFeasibilityOfPrices; ActivationOfProjectedProductsPartII §4.15(b)). The consumer ActivationOfProjectedProductsPartV cites only ids this README has.
- Automatic checks: dependency check `depcheck: 136 roadmaps, 667 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 211529247972`. `lake env lean` on Suggested.lean gives only `declaration uses 'sorry'` (line 69). The elaborated type of `exists_one_le_linearMap_of_isCompact_lexPos` equals README 3.12(c), and the one-tactic probe (simp, aesop) fails. No change outside the folder; metadata `math.NT`, `core = true`.
- Filed text: 17 sections compared, with the scope and end-goal paragraph; departures: none. The rows `corrected: RT-ActivationOfProjectedProductsPartIV~1b/F01` (1.1, 2.5) and `corrected: RT-ActivationOfProjectedProductsPartIV~2a/C01` (4.16) were checked against those findings. Family numbers follow their texts (PL §4 → PressureLawsAndTaggedPackets §2.1, ArithmeticTensorProductFormulaPartX §5 → §2.5, §12 → §4.2), and the statuses are as filed.
- Overlap check: read ActivationOfProjectedProductsPartV, ActivationOfProjectedProductsPartIII, PressureLawsAndTaggedPacketsPartIII, ActivationOfProjectedProductsPartII and SimultaneousArithmeticRealizationPartIII (the lists on main and by results are empty). Nothing is shared: PressureLawsAndTaggedPacketsPartIII names local worlds and implementing tapes only by locator and over ℂ_p, and 1.19 says where its general form belongs. No other roadmap defines stencils, desks, banks, prisms, beacons, halos or cabins.

Source independence: 19 passages compared with 2 sources (15 library files, 4 manuscript passages: Definition 8.44 and Theorem 8.45, Definition 8.61 and Assumption 8.62, pp. 207 and 212), none shared beyond forced formulas. Largest share: OAI26lib, cited in all 20 Locators lines (about 90 file paths), against 11 locators of OAI26TSF. Contents compared with the OAI26lib folders (Weave/Chorus/Bank, Prism, Mist/Hoist/Radar): the layer order is the one the needs lines force (2.7 needs 1.1–1.3; 3.13 needs 1.1; 4.17 needs 1.1, 1.2 and 3.13 through 4.14), and it does not follow the manuscript's §§8.5–8.7.

Research link: the headline targets are the bank, beacon and radar steps behind the activation inequality, OpenAI (2026), OAI26TSF Proposition 8.43 with Assumption 8.62 (pp. 203, 222), which that manuscript uses on its route to finiteness of Tate–Shafarevich groups. This rests on the README's Summary and Downstream consumers and on OAI26TSF §§8.5–8.7, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and importance tests for OAI26TSF and OAI26lib (openai/math at 25d68c0, machine-written, unrefereed). These carry 2.7(f), 2.8(b), 3.13(b) and 4.17 (earn_literal, from_scene, Light.shine, radar), and Theorem 8.45 at every prime. Field: number theory. No cited author matches CBirkbeck.

## Not verifiable

- The clauses written here (2.5(d), 2.8(c), 3.12(c)–(d), 3.13(c)–(d), 4.16(a), 4.17(f), 4.18) have no source text. I checked them by recomputing their routes step by step, not against a source.

## Source issues

- none

## For the human reviewers

- none
