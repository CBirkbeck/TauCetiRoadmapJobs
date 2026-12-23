<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43572#issuecomment-7990348318 -->
Review (claude) of b339384

Verdict: accepted

**Source independence:** 16 passages compared with 2 sources (docstrings and header comments of LP.lean, LP/Exchange, Bid, Swap, Seeder, Chest, Cashbox, and the manuscript at 3.6.9–3.6.10), none shared beyond two short terms ("standard lowest digits", "width tax"); largest share OAI26lib, 14 of 14 Locators lines (OAI26RHE: 2 locators); contents compared with the file list of OAI26lib's folders and with the manuscript's 3.6.1–3.6.17: the five layers and their names are the roadmap's own and those of the filed text, the sections lie over the files in dependency order, no one-to-one mapping; the route of the width lemma (grid at z = 1/n) is not the outline in the library's comment: independent.

**Research link:** Layers 4 and 5 are the formal counterparts of the infimum at a prescribed width (Definition 3.127) and the lemma on packets at high frequencies (Lemma 3.130) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed); rests on the README's comparison lines and OAI26RHE 3.6.9–3.6.10, read.

**Scope:** in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets and central notions are carried by one of the two formal Lean developments) meets the published-mathematics, personal-mathematics and importance tests: all four headlines are declarations of the library of github.com/openai/math (read at commit 25d68c0), sourced only by that repository and an unrefereed preprint. Field: mathematics (number theory). No source author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design restates, in five layers and fourteen sections, the working calculus of desks, batches, swaps, wings, the descent of widths, the scalarised programme and the seed law, and every statement I sampled (all fourteen sections) agrees with the library declaration at its locator and survives recomputation. I found no error of mathematics, no missing hypothesis and no departure from the filed text. Accepted; five small corrections and one format note, none blocking. The seven unresolved citations the section check reports all point at Parts IV and V of the family, which are not roadmaps yet; they are a matter of merge order and are put to the human reviewers below.

## C01 — The finite interpolation of 1.2(d)(ii) has a close neighbour in the Tau Ceti library, which the README does not name

An implementer who does not know of it will prove the clause from nothing, and a reader is told by the consumer line (line 511) that other roadmaps "may cite 1.2(d)(ii)" for interpolation by a subalgebra, when the library already has a statement of that kind. The pinned Tau Ceti has, in `TauCeti/Topology/LocallyConstant/SeparatesPoints.lean`, `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints`: a subalgebra of the locally constant functions with values in a field that separates points contains, on every compact set, the indicator of every clopen set. On a finite discrete space this says that a point-separating subalgebra is everything. Clause (ii) (line 94) is a little more: only the pairs of points with different values of f need be separated, and α carries no topology; it follows from the library lemma on the quotient of α by "no member of M separates". The induction in the route (line 104) is correct as it stands (I checked it, the empty set and the case f(a) = f(a′) included). The smallest change: name the declaration in 1.2 and in the Mathlib/Tau Ceti contracts, with one sentence on the difference, and let the last consumer line say that roadmaps needing the point-separating case cite the library.

## C02 — Three `*Needs:*` lines omit sections of PressureLawsAndTaggedPackets whose classes their statements assume

A reader who schedules from the `*Needs:*` lines alone would not see that these sections take the classes as hypotheses. In 1.2 (line 109) clause (c) is "under Laws", and §2.5 is absent. In 3.10 (line 338) the clip is "under WAPI", and §2.1 is absent. In 4.11 (line 373) the descent is "under Laws, WAPI and Harvest", and §§2.1, 2.5 and 2.6 are absent. Nothing is out of order, since each is reached through a section already listed (1.3 lists §§2.1, 2.5 and 2.6), so this is not a scheduling fault. Add the three citations, and the same for the Dependencies paragraphs of Layers 1, 3 and 4.

## C03 — The comparison with the manuscript's descent of widths describes one of its two forms, loosely

The sentence under "Compared only" (line 572) says the manuscript's descent "divides a basis box by an integer side with standard lowest digits". At OAI26RHE 3.6.9 (p. 261; OAI26RHE lines 13320–13365) the comparison of widths is made in two forms: in archimedean coordinates, with N the ceiling of e^(w−w′) and representatives of least sup-norm, and in basis coordinates, dividing by the ceiling of the ratio of the sides and keeping standard lowest digits. What is divided by is that integer, not "an integer side". A reader comparing the two texts would look for one construction and find two. Say: "divides by the ceiling of the ratio of the sides, in archimedean coordinates with representatives of least sup-norm and in basis coordinates with standard lowest digits".

## C04 — The section ids cited in Parts IV and V are expectations, and the README states them as facts

Neither part is a roadmap yet. Part IV has a submitted design, and I read there §1.1(a), (d), (e), (f) and §4.8(c) with the content the contracts quote (lines 560–563). Part V has a filed text and no design: §1.1 and §1.2(b)–(e) (lines 565–567, and line 292) are the ids its filed §§1 and 2 are expected to take, and the clause letters cannot be checked against anything. A reader takes them for existing sections. One sentence in the Conventions is enough: the ids of PressureLawsAndTaggedPacketsPartIV are those of its design, and those of PressureLawsAndTaggedPacketsPartV are the ones its filed §§1–2 are expected to take, to be confirmed when that part is designed.

## C05 — The reference entry for the library omits a file that 5.13 cites

The Locators line of 5.13 (line 454) cites `RC/Analytic/Calibration.lean` (Caps, Destruction); I opened the file and both declarations are there. The entry [OAI26lib] under References (line 577) lists `RC/Analytic/Box.lean` as the only file of that folder, and so does the locator recorded for the source. Add `RC/Analytic/Calibration.lean` to the reference entry.

## N01 — A sentence about the retrieval tool stands in the Locators line of 4.12

Line 408 says of `LP/Seed.lean` that "the sources service does not read this file, so its locators are by path only". That is a fact about tooling, not about the mathematics or the source. Write "LP/Seed.lean (the width lemma)" and leave the rest to the report.

## Adversarial table

Values computed by me, not copied from the design.

| Section | Case tried | Computed | Outcome |
|---|---|---|---|
| 1.1(d) split of a band of ratio ≤ 2 | band (1, 2), cut at t = 1.45 and t = 1.499 | ℓ_l + ℓ_r = 0.727049 and 0.693810 against ℓ = 0.693147; ratio 1.3793 ≤ 2; 10(μ_l + μ_r) = 5.230 ≤ 5.5; overlap witness (1.35, 1.55) | holds |
| 1.2(d)(ii) interpolation | α empty; one point; ℤ in place of a field | induction closes in each case; the subring of ℤ × ℤ generated by (1, 1), (0, 2) is {(a, a + 2b)} and misses (0, 1) | field needed, as the Check says |
| 1.3(e) lanes | one lane; product of lane sets | #N·e_y = e^desk_y and #N·h_y = ht_y in both | holds |
| 1.4(b) chest count | K = ℚ, w = log 100, r between 1 and 2 | #chest = 101; log 1.01 = 0.00995 ≤ 4r/100 ∈ [0.04, 0.08]; (e^w − 2r)(1 + 4r/e^w) ≥ e^w iff 4r ≤ e^w | holds; hypothesis 4r_K ≤ e^w is the one used |
| 2.5 cold cost | exact reads at depths d and 2d | cold is linear in the depth | Check true |
| 2.6 Refundable | identity map, ticket 0, rate ρ > 0; J empty | Refundable(id, 0, ρ) fails for e_x > 0; assembly over empty J is the trivial receipt | Check true and discriminating |
| 2.7(c) dock | #t lanes, #N tags, ε given | loss #t·#N(log 2 + δ) ≤ #N(#t log 2 + ε) at δ = ε/#t | holds |
| 3.8 balance | Y constant; x a point | combine = H_x(X); balance reduces to e_x + e_y; the Ruzsa form is the entropy triangle inequality | holds |
| 3.9 payout | q = D; q < D with the free read | total, recovered and payout re-derived in both alternatives; coefficients qΔ + DE + B(Δ + E) | holds |
| 3.10 wing | p = 1/3, m/L = 3/4 | q = 1/4; high band (4, 6), μ = 1/12; cost_t = a·excess/L; w/L − R_K/2 − 1 ≤ fuel ≤ w/L | holds |
| 4.11(a) register | 37 in base 10 | roll 0, 3, 37; mirrors 0.37, 3.7; digits 0, −1; bound 14/18 = 0.778 | holds; mirror exponent i − k confirmed |
| 4.11(b) radix | w = 10, v = 5, r = 2 | n = 154; log n = 5.0370 ≤ 5.0674; e^10/153 + 4 = 147.96 ≤ e^5 = 148.41 | holds |
| 4.12(c) envelope | A = {(0, 3), (2, −1)} | B_A(s) = min(4s, 2); with x + sd the value at 3 would be −1 | Check true and discriminating |
| 4.12(c) weight step | z = s = 1/2, Θ = 1 | w(1) = 20.318, w(1/2) = 11.199, w(1/4) = 6.119; step 9.119 ≥ 5.449; 6.119 ≤ 15 | holds |
| 4.12(c) width lemma | z = 1/2, X = Θ = 1; general z = 1/n | Y = 101, Y/z² = 404; grid in [0, (1 + z)z²]; slack non-increasing, ≤ qz at s₀; margin excess zX(98 − 100z) + zΘ(68 − 72z) ≥ zX(98 − 100z) + zΘ(65 − 70z) = 39 | holds, re-derived in full |
| 4.12(b) coarse | C = 1 | 101 + 408 + 5 + 14 = 528 = 122 + 406 | holds |
| 4.12(b) sharp | constants at the end | 4p + 2e^(−G) ≤ 6p ≤ 16p log(3/p) since log 3 > 1; 10CGp = 20CA·p log(3/p) | holds |
| Summary, programme headline | X < 0 | Seed with X < 0 is impossible (the low clause asks x ≥ 0 and a member with x ≤ X), so the omitted "0 ≤ X" costs nothing | true as stated |
| 5.13(a) low wing | g = 10 | cost 200e^(−g) + 10e^(−g) = 210e^(−g); deficit ≤ g + 1 − 1.419 + 5e^(−g) ≤ g + 2 | holds |
| 5.13(b) edge bound | band of ratio 10 (beyond b ≤ 2a) | bound is equivalent to log z ≤ z − 1; no ratio hypothesis in the library's `edge` | "every band" is right |
| 5.13(c′) floor from caps | cap T at width w | deficit ≥ −Te^(−w)/L; only the caps at orders m and 1 enter | holds |
| 5.14(a) kite | p = 1/3, τ = p/10000 | price change ≤ 8τ(v − u) ≤ 16τ; fold 16τ(w + 1) and 4τ dominate the 8τ(w + 1) and 3τ I obtain | holds, with room |
| 5.14(d)→(e) exchange clause | ε = τ(v − u), 0 < v − u ≤ 2 | 12ε ≤ v − u as τ ≤ 1/30000; D log(2L/ε) + R_K + 20 ≤ (3D + R_K + 20) log(3L/τ) log(8/(v − u)), since both logarithms exceed 1 | AtWidth's exchange is met |
| 5.14(e) constants | R_K = 0 and large | starting ∈ [0, R_K + 30] (10p log(3/p) ≤ 7.324 at p = 1/3); lag ≥ 1 for D ≥ 1 | holds |

## Verified sound

- **Sample.** All 14 sections (1.1–5.14) were checked against the text at their locators: 14 of 14 agree. For each I opened the library file and read the named declarations (their statements and hypotheses, about 250 names in 45 files of OAI26lib), and compared hypotheses clause by clause: Laws, WAPI, Galois, Harvest, Gaussian and Destruction stand where the README puts them. Points that support the design's additions: `Holds.of_dom` uses only the flow laws (1.2(c′)); `BandCost.edge` has no hypothesis on the ratio (5.13(b), "every band"); `Wing.floor` needs Galois and Destruction only, and `Kite.seed` reaches Destruction only through the bounds at the kite's order and at order 1 (5.13(c′), 5.14(e′)); `factor C = 122·C + 406·C^6` (4.12(b)); `theorem solution : Solution` with D = 16 + 20CA.
- **Manuscript locators.** OAI26RHE 3.6.9 with Definition 3.127 on printed p. 261 (OAI26RHE lines 13320, 13360) and 3.6.10 with Lemma 3.130 on p. 264 (OAI26RHE lines 13459, 13464) are where the README says; Definition 3.127 is the infimum of aX + s(w − e/d) that the classification of 4.12 reports.
- **Mathlib names.** All eleven named lemmas and notions exist at the pin with the stated meaning: `Ideal.pow_right_mono`, `Real.log_le_sub_one_of_pos`, `Real.one_sub_inv_le_log_of_pos`, `Real.add_one_le_exp`, `Nat.le_ceil`, `csInf_le`, `le_csInf`, `Real.eulerMascheroniConstant`, `Chebyshev.tendsto_theta_div_atTop`, `NumberField.discr`, `IsGalois`.
- **Suppliers.** Every cited section of PressureLawsAndTaggedPackets (§§1.1–1.11, 2.1–2.3, 2.5–2.9, 2.11–2.13, 5.8) exists at the head of its open pull request and states what is used: r_F in §2.12, Caps and Destruction in §2.11, caps from Laws and Rebates in §2.13, SeedGate, Upgrade, Free, Scale, Fit and rate in §2.9 (its interface fits 5.14(c): cube Lw + LD log(2L/ε)), strict passage inside a band in §1.9. Part IV's design has §1.1(a), (d), (e), (f) and §4.8(c) as quoted.
- **Routes.** Every T1 route was followed to the end; the routes of 3.9, 4.11(a), 4.12(c) and the coarse clause of 4.12(b) were re-derived independently. The two T2 routes (1.2(d)(iii), sharp clause of 4.12(b)) were compared step by step with the library's lemma statements.
- **Completeness.** Every statement has its hypotheses, a locator and a status; every layer has Examples and Dependencies; each Check is true and each fails for the wrong variant it names (side e^w against e^w/2, q_t = (m/L)p_t, exponent i − k, objective x + s(d + 1)).
- **Headlines.** The four headlines are the four results the later parts consume (swap balance, descent, programme, seed law); none is padding, and none is weaker than its section.
- **Plan.** 5 layers, 28 targets, no gaps; prerequisites agree with the `*Needs:*` lines up to C02.

Overlap check: read PressureLawsAndTaggedPackets, ArithmeticTensorProductFormulaPartVIII, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartIV, ParetoEfficiencyAndScalarization (scope sections); nothing shared: tags, PowerTag, desks, batches and the classes are owned by PressureLawsAndTaggedPackets and cited here; the radix reduction of ArithmeticTensorProductFormulaPartVIII is an identity between permutation calls on circuits, not a register of digits in O_K; scalarisation of Pareto efficiency is compared only. No other roadmap states Refundable, the radix register, AtWidth or the seed exchange, and the pinned Tau Ceti has none of the objects (the neighbour of 1.2(d)(ii) is C01).

- **Supplier order.** Dependency check, output: `candidate: PressureLawsAndTaggedPacketsPartXI is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)` and `depcheck: 91 roadmaps, 373 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- **Section check**, output (the pull-request number written out in words):

```
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXI/README.md:109: PressureLawsAndTaggedPacketsPartIV §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXI/README.md:172: PressureLawsAndTaggedPacketsPartIV §4.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXI/README.md:206: PressureLawsAndTaggedPacketsPartIV §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXI/README.md:228: PressureLawsAndTaggedPacketsPartIV §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXI/README.md:292: PressureLawsAndTaggedPacketsPartIV §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXI/README.md:292: PressureLawsAndTaggedPacketsPartV §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXI/README.md:292: PressureLawsAndTaggedPacketsPartV §1.2: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (pull request 7656 at 4300cfd)
sections: 7 finding(s) against e335bcb5a91d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

  All seven lines say the same thing: Parts IV and V are not roadmaps on main or in an open pull request. The filed text itself cites them (Part IV §§1 and 8(c), Part V §§1–2), and the statements cited are those parts' own subjects (the calculus of the flow laws, the count of integers in Hartley boxes, decks and their Ruzsa inequality), so this roadmap can neither restate them nor add them to a supplier. No edit of this README clears the lines; they clear when the two parts are submitted. I have therefore not raised them as a finding against the design, and I say so plainly here and to the human reviewers, since the check counts them as blocking. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

Downstream use: the programme theorem 4.12(b), coarse clause (consumer: the coarse step of PressureLawsAndTaggedPacketsPartXII), 6 clauses: C ≥ 1, large t, M ≥ e^(t/10) → stated; region R → 5.14(a) (the region of a kite); Seed(R, X, Θ) → 5.14(e), (e′) or (e″) with X = starting(K), Θ = lag(K, D); 0 ≤ X ≤ Ct and 1 ≤ Θ ≤ Ct → 5.14(e) (starting ∈ [0, R_K + 30], lag ≥ 1) for large t; Hard(R, M, C, g ↦ C(t + g)) → the consumer's own propagation step, defined in 4.12(a) and not provided here, as the Boundaries say.

Downstream use: the seed law 5.14(e) (consumer: 4.12(b) through PartXII), 7 clauses: kite → 5.14(a); WAPI → PressureLawsAndTaggedPackets §2.1; Gaussian → §2.8 (through 5.13(a)); Harvest → §2.6; Destruction → §2.11, or the caps of §2.13 in (e′), (e″); K Galois → stated; SeedGate(D), D ≥ 1 → §2.9. Inside the proof, AtWidth's low clause ← 5.13(a) with 5.13(c); its exchange clause ← 5.14(d) with the gap of 5.14(b) (inequalities checked in the table); its high clause ← 4.11(b) and the fold.

Downstream use: the chest count 1.4(b) (consumers: 4.11(b), 5.14(c)), 3 clauses: box of O_K in Hartley coordinates → PressureLawsAndTaggedPacketsPartIV §4.8(c) (design read; both directions with the side conditions s + 2r_K ≤ e^w and e^w + 2r_K ≤ s); r_K → PressureLawsAndTaggedPackets §2.12; 4r_K ≤ e^w → stated.

Filed text: 14 sections compared, with the scope, analytic-input, status, ownership and notation paragraphs (board issue 40995); departures: none. Each of §§1–14 is carried with every clause, constant, quantifier and status (T1 and T2 as filed; §12(b) "proved in the collection's Lean development"). The citations of Part I follow its text to the sections where the statements now stand; Part IV §§1, 8(c) and Part V §§1–2 are carried as citations (see C04 and the section check). The filed remark that the route of Part V §6(a) takes the lemma of §2(d) is carried as the consumer line for PressureLawsAndTaggedPacketsPartX, where that part's planning has since placed the claim. Beyond the filed text the design adds 1.2(c′), 1.2(d)(ii), 3.8(b′), 5.13(c′), (c″), 5.14(e′), (e″), the edge bound for every band, the existence of rounding maps and the Checks; each is true (checked above), each is sourced by the library declarations named, and none changes a filed statement.

Source independence: 16 passages compared with 2 sources (docstrings and header comments of LP.lean, LP/Exchange, Bid, Swap, Seeder, Chest, Cashbox, and the manuscript at 3.6.9–3.6.10), none shared beyond two short terms ("standard lowest digits", "width tax"); largest share OAI26lib, 14 of 14 Locators lines (OAI26RHE: 2 locators); contents compared with the file list of OAI26lib's folders and with the manuscript's 3.6.1–3.6.17: the five layers and their names are the roadmap's own and those of the filed text, the sections lie over the files in dependency order, no one-to-one mapping; the route of the width lemma (grid at z = 1/n) is not the outline in the library's comment: independent.

Research link: Layers 4 and 5 are the formal counterparts of the infimum at a prescribed width (Definition 3.127) and the lemma on packets at high frequencies (Lemma 3.130) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed); rests on the README's comparison lines and OAI26RHE 3.6.9–3.6.10, read.

Scope: in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets and central notions are carried by one of the two formal Lean developments) meets the published-mathematics, personal-mathematics and importance tests: all four headlines are declarations of the library of github.com/openai/math (read at commit 25d68c0), sourced only by that repository and an unrefereed preprint. Field: mathematics (number theory). No source author matches the pull request's author.

- **Elaboration.** Not available: this review does not elaborate, and a design has no `Suggested.lean`.
- **Licences.** Both sources are certified in the manifest as author-page copies under Apache-2.0; the README quotes no passage, and its statements are in its own words.

## Not verifiable

- `Sharp/LP/Seed.lean` (the width lemma of 4.12(c) and the consequences of Seed) could not be opened: the retrieval of sources refuses the file. I re-derived the width lemma by hand from the definitions in `LP.lean` and the lemmas of `LP/Exchange.lean`, and the coarse clause that uses it agrees with `LP/Coarse.lean`; that the library's statement has exactly the constants X + 100z(X + Θ) and Y/z² is inferred from that agreement, not read.
- PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2(b)–(e): the part has no design, so neither the ids nor the clause letters can be checked. The Ruzsa inequality as the contract quotes it agrees with the library's statement used in `Mixing.lean`.
- The library was read as text and not built; "proved in the collection's Lean development" for 4.12(b) rests on the declarations being present without `sorry` in the files read.
- The sharp clause of 4.12(b) and 1.2(d)(iii) are T2: I checked the steps the README gives against the library's lemma statements and the arithmetic of the constants, not every intermediate estimate of the library's proofs.

## Source issues

- none

## For the human reviewers

- Order: the suppliers PressureLawsAndTaggedPacketsPartIV (design submitted) and PartV (filed text only) are not roadmaps yet; the section check reports their seven citations as unresolved. This roadmap should enter the merge order after both.
- The sources are a machine-written, unrefereed preprint and its Lean library; scope rests on the maintainers' decision 1 alone.
- The library's Apache-2.0 licence file leaves the copyright placeholder unfilled, as the filed text records.
- One library file, `Sharp/LP/Seed.lean`, could not be read; the width lemma was verified by hand instead.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b3393843ca0cb2b282d41cf30731042e05270d6d", "job": "REV-DESIGN-PressureLawsAndTaggedPacketsPartXI", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
