<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44439#issuecomment-8063742924 -->
Review (claude) of 8d3f247

Verdict: accepted

**Source independence:** 18 passages compared with 2 sources (16 docstrings of OAI26lib, 2 paragraphs of OAI26TSF), none shared; the longest common run is the formula phrase "against dr/r² on (a, pa)" (OAI26TSF line 10574), which the mathematics forces; largest share OAI26lib, cited in all 18 sections (OAI26TSF in 9 sections and the consumers); contents compared with OAI26lib: it has no table of contents, its seven folders are grouped into four layers, and the needs lines order them except Layers 2 and 3, which nothing orders and which the filed text fixes: independent.

**Research link:** the bank class, light with its beacons, and the radar are the three interfaces through which the formal library of the source collection (OpenAI, 2026) proves its activation inequality, the counterpart of Proposition 8.43 with Assumption 8.62 of the manuscript on finiteness of Tate–Shafarevich groups (OpenAI, 2026); README, Downstream consumers, and OAI26TSF pp. 203 and 222, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit, the sources being the unrefereed OpenAI manuscript and library (repository openai/math, 2026), whose declarations I read. Field: mathematics (p-adic analysis toward arithmetic). The every-prime and every-beat forms are generalisations with complete routes from the carried statements.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: the one finding of round 2 is repaired on all seven lines, the passages the repair changed or added are true in everything I recomputed, and the fifteen sampled targets agree with the formal library and the manuscript at their locators. There is no finding. There are two small corrections and one format note, none blocking: the citations of ActivationOfProjectedProductsPartII still cannot carry their section sign, because that roadmap is still a design on the board, and the list of what ActivationOfProjectedProductsPartV uses leaves out one clause it cites.

Source independence: 18 passages compared with 2 sources (16 docstrings of OAI26lib, 2 paragraphs of OAI26TSF), none shared; the longest common run is the formula phrase "against dr/r² on (a, pa)" (OAI26TSF line 10574), which the mathematics forces; largest share OAI26lib, cited in all 18 sections (OAI26TSF in 9 sections and the consumers); contents compared with OAI26lib: it has no table of contents, its seven folders are grouped into four layers, and the needs lines order them except Layers 2 and 3, which nothing orders and which the filed text fixes: independent.

Research link: the bank class, light with its beacons, and the radar are the three interfaces through which the formal library of the source collection (OpenAI, 2026) proves its activation inequality, the counterpart of Proposition 8.43 with Assumption 8.62 of the manuscript on finiteness of Tate–Shafarevich groups (OpenAI, 2026); README, Downstream consumers, and OAI26TSF pp. 203 and 222, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit, the sources being the unrefereed OpenAI manuscript and library (repository openai/math, 2026), whose declarations I read. Field: mathematics (p-adic analysis toward arithmetic). The every-prime and every-beat forms are generalisations with complete routes from the carried statements.

## The finding and corrections of round 2

- **F01 (unsigned citations of ActivationOfProjectedProductsPartIII), repaired.** The needs lines of 1.2, 2.4, 2.5, 2.6 and 2.8 and the Dependencies paragraphs of Layers 1 and 2 now read, for example, "ActivationOfProjectedProductsPartIII §3.15" (2.4), "ActivationOfProjectedProductsPartIII §§2.18 and 3.15" (1.2, 2.5) and "ActivationOfProjectedProductsPartIII §3.16" (2.8). The section check now reads that roadmap at its open head and reports no finding (output below). No citation of the form "ActivationOfProjectedProductsPartIII" followed by a bare number is left in the README or the plan.
- **C01 (chunks and fleets), applied.** The Conventions read "are those of ActivationOfProjectedProductsPartIII §2.18 (cited as §4.14(d) of ActivationOfProjectedProductsPartII)", and §2.18 stands on the needs lines of 1.1, 1.2, 2.5, 3.9 and 3.13, in the Scope and under the contracts. I read §2.18 at its open head: chunks, Wet with its two cases, payoff and fleets are defined there as the design uses them (table below).
- **C02 (sign on the citations of ActivationOfProjectedProductsPartII), not applied, and still not applicable:** C01 below.
- **C03 (the radar at every prime in the Summary), applied.** The Summary now asks "a good beacon at a beat b and input depths dep(i) with 2b ≤ dep(i)·m_i ≤ (log p)/p", 4.16(a) names the condition ("b and dep are then *admissible for p*"), and 4.18(b) quantifies over "every b and dep admissible for p (4.16(a)), every good beacon at beat b". The new sentences and the new Check are true (table below).
- **C04 (the page of the copy distance), applied.** 4.16(a) and 4.17 read "§8.6.2, pp. 207 and 212". I read both pages: s = log(p)/(2p²) at OAI26TSF line 10308 under the page of printed number 207, and d = sp/a with the integration on (a, pa) at lines 10566–10574 under 212.

The pattern of F01 survives only for ActivationOfProjectedProductsPartII (C01). The pattern of C03, a general form stated more widely than its theorem, does not occur elsewhere: 3.13(d), 2.8(c), 3.12(c) and 4.18(a) each carry the hypotheses of their routes.

## C01 — The sections of ActivationOfProjectedProductsPartII are still cited without a sign on seven lines, and the sign cannot be written yet

"ActivationOfProjectedProductsPartII 4.14" stands on the needs lines of 3.9, 3.10, 3.11, 3.13 and 4.14 and in the Dependencies paragraphs of Layers 3 and 4. A bare id after a roadmap's name is read as possibly this roadmap's own, and this roadmap has a section 4.14, so the scheduling tools record no tie from these five sections to ActivationOfProjectedProductsPartII. It cannot be repaired today: that roadmap is neither on main nor an open roadmap pull request (it is a design on the board), and I ran the section check on a copy of the README in which only these seven lines carry "§4.14": it answers "no roadmap has that name" five times, which would block. So the lines stay as they are until that roadmap can be read by name; whoever ports this roadmap then writes "ActivationOfProjectedProductsPartII §4.14" on the seven lines. For the merge order: at its present state the design of ActivationOfProjectedProductsPartII takes chunks and fleets from ActivationOfProjectedProductsPartIII §2.18, so the order is Part III, Part II, this roadmap, Part V. What this roadmap takes from Part II I read in its design as submitted: 4.14(a) (problems and ranges), 4.14(c) (groupings, specifications, blocks, with box(c, w) of its Conventions and dens(R) in the claim), 4.14(e) (tangent(c, z) = 2cz − c² and the comparison 2|z − c| < |c − c′| ⇒ tangent(c′, z) < tangent(c, z)) and 4.15(b), (c); each states what is used.

## C02 — The list of what ActivationOfProjectedProductsPartV uses names 4.14(a) and (c), and that roadmap also cites 4.14(b)

Under Downstream consumers the first item says that ActivationOfProjectedProductsPartV is to use "4.14(a) and (c)". At its open head that roadmap cites "ActivationOfProjectedProductsPartIV §4.14(b)" as well (the first moments of a halo), and the filed text (board issue 41538, "Why it matters for the library") gives §14 whole. Write "4.14(a), (b) and (c)". Every other id that ActivationOfProjectedProductsPartV cites exists here with its subject: §§1.1(d), 1.2(a), 2.8(b), 3.9(d) and (e), 3.10(a) and (b), 3.11, 3.13(b), 4.14(a) and (c), 4.16 and 4.17.

## N01 — "The consumers below are planned" is out of date for the first of them

ActivationOfProjectedProductsPartV is an open roadmap now and cites this one by section; the sentence opening Downstream consumers, and "is to use" after it, could say that it uses these sections.

## Verified sound

**Dependency check.**

```
candidate: ActivationOfProjectedProductsPartIV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartV (the intake inserts it when its design is accepted)
note: supplier ActivationOfProjectedProductsPartIII of ActivationOfProjectedProductsPartIV is not in the merge order; it must be inserted before ActivationOfProjectedProductsPartIV
depcheck: 131 roadmaps, 623 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartIII (#8480 at 872a870); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6)
sections: 0 finding(s) against ad31ef464125 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

This lane does not elaborate Lean, and a design has no Lean file.

**Principles.** No route-specific shortcut: the general forms 2.8(c), 3.12(c)–(d), 3.13(c)–(d), 4.16(a), 4.17(f) and 4.18 stand beside the filed ones, each filed form kept as a target. Nothing is planned again; supply runs one way; no copied passage; no algorithm. The plan has `"gaps": []`, no prerequisite of the form `gap:`, and the README no "must provide" line. I searched the README for machine paths, pull-request numbers and process words and found none.

**Sources, the seeded sample.** All fifteen sampled targets were checked at their locators, in the library's files at commit 25d68c0 and in the manuscript. No locator is flagged as unverified by the author.

- OAI26TSF: Proposition 8.43 (line 10117, printed p. 203); Definition 8.44, Theorem 8.45 and the Wishart estimate (lines 10134, 10139, 10160, p. 204); §8.6 opening on p. 205 (line 10189); §8.6.2 on p. 207 with s = log(p)/(2p²) (lines 10306–10308); the copy distance and the integration on (a, pa) on p. 212 (lines 10566–10574); Definition 8.61 and Assumption 8.62 on p. 222 (lines 11061, 11094).
- OAI26lib, declarations opened this round and compared with the README clause by clause: `Fleet.kept`, `Stencil`, `Desk`, `Stencil.has`, `Stencil.Scores`, `Stencil.Good`, `Stencil.Fits`, `Stencil.credit`, `Desk.cap` (AX/Weave/Stencil.lean); `old`, `song`, `full`, `ask` (AX/Weave/Book.lean); `Bank` (AX/Bank/API.lean); `chord`, `chord_pull`, `chord_part` (AX/Weave/Chord.lean); `mul_miss`, `mul_miss_above`, `mul_miss_window` (AX/Weave/Miss.lean); `local_left`, `local_pair` (AX/Weave/Local.lean); `Glass` with its field `view` over every action, `mesh`, `focus` (AX/Weave/Glass.lean); `Lens`, `Hits`, `Route`, `Focus`, `refine_score` (AX/Weave/Lens.lean); `Theater`, `Log`, `Keeps`, `Reach`, `Cmd`, `Cmd.zero`, `Cmd.add`, `Cmd.iff`, `Trio`, `Trio.and`, `Trio.all`, `Reach.mid` (AX/Chorus/Base.lean); `Dial`, `Dial.trio`, `Reach.buy`, `Reach.drive` (AX/Chorus/Dial.lean); `endpoint`, `Amplifies`, `amplify`, `lift` (AX/Chorus/Lift.lean); `Rig`, `exist_rig` (AX/Bank/Rig.lean); `earn_literal`, `pool_bank` (AX/Bank/Earn.lean); `from_scene` (AX/Bank/FromScene.lean); `Tint.Good`, `Spot.Good`, `Spot.Offers`, `GoodX`, `GoodY`, `GoodZ`, `Facet.Good`, `fuel`, `Prism.Valid`, `Light` (AX/Prism/API.lean); `step`, `n`, `c`, `count`, `left`, `right`, `gap`, `middle`, `in_y`, `rigid` (AX/Prism/Bins.lean); `Up`, `boost`, `shift`, `tunes` (AX/Prism/Height.lean); `tip`, `halo`, `halo_cover`, `halo_cell`, `halo_settles`, `dab`, `halo_iff`, `dab_low` (AX/Mist/Halo.lean); `Coast`, `joins`, `Good.Ready`, `ready` (AX/Mist/Routing.lean); `depth`, `band`, `area`, `moment_limit`, `desk`, `fits` (AX/Mist/Station.lean); `Long`, `easy`, `long_wall` (AX/Hoist/Forward.lean); `lit`, `Lit`, `Beam`, `beam`, `lamp`, `copy` (AX/Hoist/Bool.lean); `Cabin`, `air`, `In`, `Out`, `Port`, `Shield`, `Back`, `Shield.add`, `Back.add`, `Shield.air` (AX/Radar/Surface.lean); `toll`, `Radar` (AX/Radar/API.lean); `radar` (AX/Radar/Rate.lean). Two points where the README is deliberately wider than the library, both said in the text: the interior slope of a sector is carried by the coast here and chosen in the library (Conventions, Choices), and the library's radar is at the prime 2 only (4.17, Locators).

**Adversarial table.** Values computed by me this round.

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Summary and 4.16(a), which beats are admissible | beat log 2/8 at p = 2, 3, 13, 16, 17 | p·log 2/4 against log p: 0.346574 ≤ 0.693147; 0.519860 ≤ 1.098612; 2.252728 ≤ 2.564949; 2.772589 = 2.772589 (equality at 16); 2.945876 > 2.833213; the difference has derivative log 2/4 − 1/p > 0 for p > 5.77 | "only for p ≤ 13" true for primes | none |
| 4.16(a), existence of a depth | minima(i) > 0; dep(i) = 2b/minima(i) | a depth needs 2b/minima ≤ dep ≤ log p/(p·minima), nonempty iff 2bp ≤ log p; the instance has dep·minima = 2b and dep·p·minima = 2bp | true as stated, for a good tint | none |
| 4.16(a), the manuscript's constants | b = log p/(2p²), dep = p·b/minima; p = 3 | dep·minima = p·b ≥ 2b; dep·p·minima = p²·b = log p/2; at 3: b = 0.061034, 9b = 0.549306 ≤ 1.098612 | true | none |
| 4.17(e) and (f), the price of the tilt | slack (−2b, dep(i)) against the clause add_test of the supplier | target left to meet: (0 + 2b) + (dep − dep)·r = 2b, the Full threshold; −2b + dep·q₁ ≥ 0 for q₁ > minima as dep·minima ≥ 2b; price −2b·mass + dep·moment = fee; cap + Σ(fee + d) = Σ(dep·moment + d) | true at every admissible (b, dep) | none |
| 4.15(c), the wall behind | z = −t·H in the clause wall | ⟨z, q⟩ = −t·q₁ ≥ −t·a on {q₁ ≤ a}, so N ≤ e^(t·a): Long(·, t) | true, as `long_wall` | none |
| 4.17(c) at p | least nonnegative representatives | chord(wire) − air − Σ echo = p·m in ℤ, of norm ≤ 1/p; h_k ≤ 2b ≤ 2bp ≤ log p | true | none |
| 4.17 Check, the toll at 2 | X-wire | (log 2/4)·log 2 = 0.480453/4 = 0.120113 per unit of mass | true | none |
| 1.1 Check, scalar chunk, against §2.18 of Part III | (1, 1, 1), q = 1/100, R(x) = 1, R(y) = 25, then 24 | 1 ≤ 4·0.01·25 = 1; payoff 0.8; credit 1.6 at h = 2; at 24: 0.96 < 1, and the matrix case fails too (1 > 10⁻⁴·1) | true | none |
| 1.1, a chunk with entries and no slots | shape (0, m, n), n ≥ 1 | scalar case needs l = 1; matrix case needs n ≤ q²·0; Wet fails, so a good stencil with an entry has slots, and then a wire | consistent with 4.17(c) | none |
| 1.2 Checks | I = {1, 2}; ℂ_2 | (1 + 1)² = 4 against 1 + 1 = 2; 1 − 9 = −8, of norm 1/8; (9/4)² − (1/4)² = 80/16 = 5, of norm 1 | true | none |
| 2.4(a), forward direction | the empty command | Keeps at the empty log gives cost(b) ≤ cost(t) ≤ β | true, as `Cmd.iff` | none |
| 2.7 Check, midpoints | the README's numbers | (6 + 2)/2 = 4; (1 + 1)/2 = 1; (2.375 + 1.875)/2 = 2.125 = 2 + 1/4 − 1/8 | true | none |
| 2.8(a), real quotes | the supplier's convention that an infinite quote reads as 0 | for valid pairs E(c, ∅) ≤ quote ≤ E(c, ∅) + b, and Valid(c, ts + Full), Valid(c, ts + Ask) by 1.1(c): the convention never enters | true | none |
| 3.9(d), nested clause | against the field `select` | the t-clause is asked only under equality of the s-level, in both | same | none |
| 3.10 Check, box on the line | [1, 2] | mass 1 − 1/2 = 1/2; offer (1 − q)/4 < 1/2 | true | none |
| 3.11(a) and its Check | q = h = 10⁻⁶ | n = ⌊0.9995·693147.18⌋ = 692800; c_(n−1) = 2·e^(−0.0002469) = 1.999506 ≤ 1.999968 | true | none |
| 3.11(b) | the two bounds | (c_i + c_k)·20q·h < 2q·h gives c_i + c_k < 1/10 against c_i, c_k ≥ 1 | contradiction, as claimed | none |
| 3.12 Check | f = 21x₁ + 4x₂ + x₃ | (0, 0, 1) ↦ 1; (1, −5, 0) ↦ 21 − 20 = 1; (0, 1, −3) ↦ 4 − 3 = 1 | true | none |
| 3.13 Check, credit of one facet | q = h = 10⁻⁶ | 692800·0.999978 = 692784.76 against 0.999·693147.18 = 692454.03; ratio 1.000478 | true | none |
| 4.14 Checks | d = 0.1, p_∗ = −0.05; band (1, 2) | dab = (0.693147/0.1)·0.05 = 0.346574 < 0.693147; ∫ from 1 to 2 of r·r⁻² dr = log 2 | true | none |

**Duplication audit.** The Mathlib declarations cited stand as the earlier rounds opened them at the pin; the repair added none. Neither Mathlib nor Tau Ceti at the pins has the roadmap's objects (the earlier rounds' search by object stands, the pins being unchanged). Supplier sections resolved now, at the heads the section check names. Moved since round 2 and read again: PressureLawsAndTaggedPacketsPartIII §1.1(c) (compactness), §1.2 (tests, Meets, the clauses base, mono, model, wall, test, add_test and copy_bit, each as 4.15 and 4.17 use it), §1.3 (pools, quotes with their bounds, the arena of a pool), §2.4(b), (c) and §4.9(d); PressureLawsAndTaggedPacketsPartIV §5.10(a), (c), (f); ArithmeticTensorProductFormulaPartX §§2.5, 3.3 and 4.2(a′). Unmoved and read again: ActivationOfProjectedProductsPartIII §§2.18, 3.15 (fences, cages, ignite, flash, spawn, emit, the laws blank and earn, and (a)) and 3.16(a), with the rows R(S, L) in its Conventions. The sections of PressureLawsAndTaggedPackets, its Parts II and V and ArithmeticTensorProductFormulaPartII that the design cites exist under their ids at heads unchanged since round 2. The overlap facts list no pull request changing this roadmap, no dropped id and no second copy.

Overlap check: read ActivationOfProjectedProductsPartV, ActivationOfProjectedProductsPartIII, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartIV (the lists of roadmaps on main and by results are empty); three objects in common: the local worlds and evaluation algebras behind the arena of a pool, which PressureLawsAndTaggedPacketsPartIII §1.3 uses through its API and names by library locator: owner ActivationOfProjectedProductsPartIV §2.5; chunks, fleets, Wet and payoffs: owner ActivationOfProjectedProductsPartIII §2.18, cited here; banks, beacons and the radar, which ActivationOfProjectedProductsPartIII and ActivationOfProjectedProductsPartV name as this roadmap's: owner ActivationOfProjectedProductsPartIV.

**Completeness.** Every section has its status, its locators and a needs line; every Check I evaluated is true and separates its object from a named wrong variant. Layers 2 and 3 are independent of each other; Layer 3 needs 1.1; Layer 4 needs 3.10, 3.13, 1.1, 1.2 and, for 4.18, 2.8. The organisation is the roadmap's own, and that of the filed text.

**Headline theorems.** The bank inequality at one engine (2.7(f)), banks from scenes (2.8(b)), the shine theorem (3.13(b), (d)) and the radar (4.17, 4.17(f), 4.18). None is statable at the pins: scenes, configurations, engines, arenas, activation problems and charts are carriers of other roadmaps, as the Conventions say.

Downstream use: banks from scenes (2.8(b), with the bank class 1.1(d)), 7 clauses: scene with modular prices → PressureLawsAndTaggedPacketsPartII §1.13(e); number field and costs over (S, K) → PressureLawsAndTaggedPacketsPartII §1.3; prime p and ring map K → ℂ_p → Mathlib `PadicComplex`; arena of costs at v → PressureLawsAndTaggedPacketsPartIII §1.2(b); good stencil fitting a desk, credit, cap → 1.1(a)–(b), with fleets, Wet and payoff of ActivationOfProjectedProductsPartIII §2.18; Full and Ask → 1.1(c); held symbols of size at most 1 and Valid → PressureLawsAndTaggedPacketsPartII §1.2, PressureLawsAndTaggedPacketsPartIII §1.2(a).

Downstream use: the shine theorem (3.13(d)), 5 clauses: activation problem and grouping → ActivationOfProjectedProductsPartII §4.14(a), (c) (a board design, C01); Light(A, c) → 3.9(e); chart → PressureLawsAndTaggedPacketsPartIV §5.10(f); good beacon at beat b → 3.13(a), (c); credit → 1.1(a).

Downstream use: the radar (4.17, 4.17(f) and 4.18(a)), 9 clauses: WAPI → PressureLawsAndTaggedPackets §2.1, discharged by PressureLawsAndTaggedPacketsPartIII §4.9(d); good beacon at a beat → 3.13(a), (c); beat and depths admissible for p → 4.16(a); coast with its slopes → 4.14(c); costs and H_fin(v) → PressureLawsAndTaggedPacketsPartII §1.3; bank arena → 1.1(d); cabin, In, Out, Shield, Back, toll → 4.16; valid configurations and records → PressureLawsAndTaggedPacketsPartII §§1.1 and 1.2; here(a, ·) and dab → Conventions (PressureLawsAndTaggedPacketsPartIV §5.10(f), Mathlib `InnerProductSpace.toDual`) and 4.14.

**Copyright and scope.** The three lines are at the head of this report. The eighteen passages: the prose of 1.1(a), (b) and (d), 1.3(a), (b) and (c), 2.4 (Keeps, Reach, commands and (a)), 2.5 (Amplifies), 3.9(d), 4.14 (Ready), 4.15(c) and 4.16 (Shield, Radar) beside the docstrings of `Stencil.Good`, `Stencil.Fits`, `Bank`, `Glass`, `mesh`, `Focus`, `Keeps`, `Reach`, `Cmd`, `Cmd.iff`, `Amplifies`, `Prism.Valid`, `Good.Ready`, `copy`, `Shield` and `Radar`; and the manuscript sentences of 4.14 and 4.17 beside §8.6.2 at its opening and on p. 212. Nothing is taken over as it stands: no table, figure, list of examples or data.

Filed text: 17 sections compared (with the Scope, the Notation, the end goal and the Sources of board issue 41538); departures: none. Statuses are as filed in every section. The filed citation of Part II §14(d) for chunks and fleets follows its text to ActivationOfProjectedProductsPartIII §2.18, where the board placed the definitions, and the README says so in its Conventions; the filed "Part III §15" and "§16" are carried as §§3.15 and 3.16 with their sign.

## Not verifiable

- ActivationOfProjectedProductsPartII was read as a design on the board, as submitted; its ids may still move before it becomes a roadmap.
- The library's files not opened this round (the earlier rounds opened most of them): AX/Weave/High.lean; AX/Chorus/Build.lean, Slots.lean, Flash.lean, Tests.lean; AX/Bank/Loud.lean, Reel.lean, Tune.lean, Ticket.lean; AX/Prism/Cuts.lean, Rect.lean, Scale.lean, Trace.lean, Beacon.lean, Laser.lean, Seek.lean, Shine.lean; AX/Mist/Flux.lean; AX/Radar/Receiver.lean, Spray.lean, Mixer.lean, Response.lean, Charge.lean; and the files of RC/Virtual. For 2.6, 3.10 and 3.13 I rely on what I opened of them (`Rig`, `exist_rig`; the uses of `Cell.inside` in `halo_cell`; `Beacon.Good` through `Station.lean` and `Routing.lean`) and on the earlier rounds' reading of the rest; the T2 routes of 2.5(b)–(c) and 2.6 were checked at the level of the statements, not step by step.
- Elaboration: not available in this lane, and a design has no Lean file.

## Source issues

- none

## For the human reviewers

- Licence: both sources are files of the repository openai/math, Apache-2.0 with the copyright placeholder of the licence's appendix unfilled (filed text, licence field); the manifest records them as the authors' own pages.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8d3f247a6bcf39852709c5749d12cb698b1aa379", "job": "REV-DESIGN-ActivationOfProjectedProductsPartIV~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
