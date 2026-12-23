<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43559#issuecomment-7999628724 -->
Review (claude) of 8eb8fb7

Verdict: accepted

**Source independence:** 12 passages compared with 3 sources (the aligned-entropy sentence on p. 216, Definition 3.113 with the paragraph on projections after it, and the opening of 3.6.1 of the manuscript; Theorem 1.10 and the rewriting of (16) in Section 2 of Tao10; the docstrings of Digits, Supplies, tokError, Address, Layout, Layout.Valid, Console and gates of the library), none shared beyond formulas and noun phrases of at most six words; largest share OAI26lib, about 205 of about 235 locators; contents compared with the library's folders and with Section 3.6 of the manuscript: independent (the order of Layers 2–4 is forced by the dependency lines: 2.4 and 2.5 need 2.3, 3.6 needs 2.3–2.5, 3.7 needs 3.6, 4.9 needs 3.7 and 4.8; the manuscript's 3.6.4 and 3.6.5 have no layer here and its 3.6.14–3.6.16 are split over 4.8).

**Research link:** Layers 2–4 restate the gate step of the formal proof accompanying OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026), 3.6.3–3.6.8; 1.2(e) is the analogue, for the entropy of a flow, of the Ruzsa triangle inequality for Shannon entropy of Tao (2010), Theorem 1.10. Rests on the README Summary, OAI26RHE pp. 216 and 244–257, and Tao10 p. 5.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for the OpenAI collection, whose declarations ruzsa_map, lens, Get.fraction, transmission and gates I opened; the manuscript is an unrefereed preprint. Field: mathematics. No cited author matches the roadmap's author. Tao10: Combin. Probab. Comput. 19 (2010), by the manifest's DOI, publisher page not opened.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the one finding of the first round (the Check on binary digits in 4.8) is repaired and recomputes correctly, the four small corrections and four format notes of that round are applied, and I found no new finding. All nine sections were checked again against the library files they locate (30 files, 205 declaration names, every one present), against the manuscript at its printed pages and against the suppliers as they stand. There are three small corrections and one format note, none blocking. Three suppliers are still board texts only, so five section citations stay unresolved by the tools; that and two other points are for the human reviewers.

Source independence: 12 passages compared with 3 sources (the aligned-entropy sentence on p. 216, Definition 3.113 with the paragraph on projections after it, and the opening of 3.6.1 of the manuscript; Theorem 1.10 and the rewriting of (16) in Section 2 of Tao10; the docstrings of Digits, Supplies, tokError, Address, Layout, Layout.Valid, Console and gates of the library), none shared beyond formulas and noun phrases of at most six words; largest share OAI26lib, about 205 of about 235 locators; contents compared with the library's folders and with Section 3.6 of the manuscript: independent (the order of Layers 2–4 is forced by the dependency lines: 2.4 and 2.5 need 2.3, 3.6 needs 2.3–2.5, 3.7 needs 3.6, 4.9 needs 3.7 and 4.8; the manuscript's 3.6.4 and 3.6.5 have no layer here and its 3.6.14–3.6.16 are split over 4.8).

Research link: Layers 2–4 restate the gate step of the formal proof accompanying OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026), 3.6.3–3.6.8; 1.2(e) is the analogue, for the entropy of a flow, of the Ruzsa triangle inequality for Shannon entropy of Tao (2010), Theorem 1.10. Rests on the README Summary, OAI26RHE pp. 216 and 244–257, and Tao10 p. 5.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for the OpenAI collection, whose declarations ruzsa_map, lens, Get.fraction, transmission and gates I opened; the manuscript is an unrefereed preprint. Field: mathematics. No cited author matches the roadmap's author. Tao10: Combin. Probab. Comput. 19 (2010), by the manifest's DOI, publisher page not opened.

## The first round, finding by finding

- **F01 (P2), the Check "Binary digits digitize ℚ" of 4.8: repaired.** The Check now reads "For w < 0 the only one with abs(x) ≤ e^w is 0, and the empty family serves … Let w ≥ 0, let k be least with 2^k > e^w, so that k ≥ 1 and 2^(k−1) ≤ e^w", and the constant is `log(4 + 2√2)`. Recomputed: at H = 1, κ₀ = 1.227947 and D = 3.149042; at H = 2, κ₀ = 1.838200 and D = 5.597494; Σ e^(−κ_i) ≤ 1 for every k from 1 to 59 (0.5 at k = 1, 0.999996 at k = 35); the ratio of the weighted sum to e^(Hκ₀ + w) at w = (k − 1)·log 2 is 3.414214 at k = 1, 6.828390 at k = 34, 6.828401 at k = 35 and at most 6.8284271 < 4 + 2√2 = 6.8284271247 for k ≤ 59, so the bound holds and the sentence "exceeds 6.8284·e^(Hκ₀ + w) once k ≥ 35" is right. The refuting instance of the first round (w = −10) now falls under the empty family: both sums are 0.
- **C01 (the fourth headline): repaired.** The Summary states the gate step from its premises "as a named statement, proved in the collection's Lean development; its route is that of PressureLawsAndTaggedPacketsPartX", and 4.9(c) says "This is bookkeeping, not a headline".
- **C02 (two pointers): repaired.** The Conventions, the Scope and the contract now say "PressureLawsAndTaggedPacketsPartIV §1.1, which opens with the definitions of additive, bounded and shifted tests"; that section, as that part's design has it, opens with exactly those definitions. The comparison with AlmostPeriodicityAndBohrSets §3.1 stands inside statement (i) of the planned section.
- **C03 (the expected id): repaired.** The plan's unit is headed `1.N` with the sentence that the package takes the id from the supplier as it then stands; the README cites the section by layer and description.
- **C04 (the route of 3.6(a)(ii)): repaired.** The route now localises: K is the localisation of O_K at the nonzero integers, M → Q is the localisation of the module M, and its kernel is the ℤ-torsion of M, which is 0. The three Mathlib names it uses exist at the pin (below) with the hypotheses the route supplies.
- **N01–N04: repaired.** No word of the process is left in the README; `NumberField.IsTotallyComplex` carries its namespace in all three places; 2.3 is on the `*Needs:*` line of 3.7; the EntropyAndSourceCoding sentence stands after the `*Needs:*` line of 1.2, not on it.

The same patterns elsewhere: no other Check or route uses a "least k" construction; no other route infers a kernel from surjectivity; no other Mathlib name lacks its namespace.

## C01 — The Comparison leaves out that the import closure of the file proving the gate step contains a file of the folder on the extended Riemann hypothesis

A reader who wants to know what the library's proof of 4.9(b) drags in is told (Comparison with the manuscript, the bullet on imports, line 413) that Sharp/Gates.lean reaches the file of the two prime-count statements only through Sharp/Flowering.lean, and nothing more. The specification (board issue 40909, §9, "Manuscript and differences") adds that through the same file and MNP.lean the closure contains one file of definitions, Price/Defs.lean of lean/OAI/NumberTheory/ExtendedRiemannHypothesis. That holds: Sharp/Flowering.lean takes a hypothesis `h : MNP` in the theorem after GateStep (OAI26lib, Sharp/Flowering.lean, the last theorem of the file), and MNP.lean imports `OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Defs` (its third import). Add the clause to the bullet; it is a file of definitions (prices), and the sentence that no section uses a zero stays true.

## C02 — The Summary says Parts XI and XII use the decks; the consumer list of the same README, and Part XII's own text, give Part XI only

The Summary (line 3) speaks of "a calculus of decks that the family's Parts XI and XII use for the entropy of independent sums". Under Downstream consumers (lines 424–425) PressureLawsAndTaggedPacketsPartXI uses 1.1 and 1.2 and PressureLawsAndTaggedPacketsPartXII uses 4.9; the text filed for Part XII cites this part three times, each time for its §9, and never for the decks. Would the Summary say "that Part XI uses", or the consumer list name the sections of Layer 1 that Part XII uses, whichever is meant.

## C03 — "whose step on zeros has its route outside this roadmap" (Conventions, line 41) is unclear about what it refers to

Everywhere else in this README "this roadmap" is Part V, and then the clause says only that a route of PressureLawsAndTaggedPackets §5.8 is not in Part V, which is true of every section of another roadmap. A reader takes it to say more: that the step on zeros behind §5.8 is proved outside the family. At the head of its pull request §5.8 gives its own route inside PressureLawsAndTaggedPackets (caps from its 2.13, then 5.2, 5.5, 5.4, its 3.8 for P(1/2), 5.6 and 5.7), and its `*Needs:*` line names sections of that roadmap only. Say what is meant, for instance "rests on PressureLawsAndTaggedPackets §5.8, which that roadmap proves from its §§2.13, 3.8, 5.2 and 5.4–5.7", or end the sentence at "§5.8".

## N01 — The plan keeps the planned section as a prerequisite of 1.2c and 1.2e, and the README says no clause of 1.2 rests on it

`design/plan.json` lists `gap:entropy-products-independent-labels` among the prerequisites of the targets 1.2c and 1.2e, while the README (line 119) says "no clause of 1.2 rests on it". Would the plan record it as a comparison (the entry's `neededBy` already names the two targets), so that the package stage does not schedule 1.2 behind the addition.

## Adversarial table

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 4.8 Check, binary digits (repaired) | H = 1, 2; k = 1…59; w = −10; w = 0 | Σ e^(−κ_i): 0.5 (k = 1), 0.999995 (k = 34), ≤ 1 always; ratio 3.414214 (k = 1, = 2 + √2, half of 4 + 2√2), 6.828390 (k = 34), 6.828401 (k = 35), max 6.8284271 < 6.8284271247; w = −10: empty family, sums 0; two's complement with k = 3 gives every integer in [−8, 7] | true |
| 4.8 Check, equal costs | κ_i = log(k + 1) | Σ e^(−κ_i) = 1; weighted sum ≥ 2^k(k + 1)^H > 2^k e^D > e^(D+w) once (k + 1)^H > e^D | true |
| 4.8(b) Digits, DigitSupply against the library | Sharp/Zoom.lean | bits ℤ-valued in {0, 1}; repr for x ∈ s with Bound w x; Σ e^(−cost) ≤ 1; weighted ≤ e^(D+w) at active σ; D ≥ 1 before K, D′ ≥ 1 after K | agrees |
| 4.8(c) Layouts against the library | Sharp/Layout.lean | order A, C ≥ A, K, ϖ, B ≥ 1, D ≥ B, soft, (m, L, a), g ≥ C, R, U ≥ 1, w₀, "eventually in v", b, d; budget finrank·L·e^(−g)/2; output bound e^(Lz + BL(g + log L)); e_j ∈ R(address) and dyadic | agrees |
| 3.6(a)(ii) route (repaired) | K = ℚ; ℤ/2 for W(A_w); ℤ² → ℤ → ℚ | `IsIntegralClosure.isLocalization` with A = ℤ, C = O_K, L = K gives K as the localisation at the image of ℤ∖{0}; `IsLocalizedModule.eq_zero_iff` gives kernel = elements killed by a nonzero integer; ℤ/2: M = (ℤ/2)^(n_K) is all torsion, image 0; the old inference fails on ℤ² → ℤ → ℚ (kernel ℤ), the new one does not use it | true |
| Summary, fourth headline, against 4.9(a), (b) | library GateStep, transmission, gates | GateStep: F Galois, `Tripods S →`, Laws, Engines P C; transmission concludes for every F with `games : ConsoleSupply` as a hypothesis; gates derives ConsoleSupply from Console.supply and restricts to Galois F | agrees |
| 4.9(c) | unfold the two named statements | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors (PressureLawsAndTaggedPackets §2.5), so ConsoleSupply (Angular, Grading) gives Games for every P with Laws; modus ponens | true, bookkeeping |
| 4.9 Check, F = ℚ | K with a ring map to ℚ | K = ℚ, one real place: Engines vacuous | true |
| 1.1 Checks | x with support {0, 1} over ℤ | support(x + flip x) = {−1, 0, 1}; prod(x, x) has 4 points, the diagonal 2; mk(c, s, const a) = point(a) by dropping c | true |
| 1.2(c) data processing, second form | x = point(a); y = point(a) | x = point: 0 ≤ rank(y) + w·0; y = point: rank(x, v, t) ≤ w·ent(x), the StartsGE law at r = d + w | consistent |
| 1.2(e) Ruzsa | x = 0; library ruzsa_map | x = 0: ent(φz + b) ≤ ent(z) + ent(b), subadditivity and monotonicity; library: x.ent + (z.map f + b).ent ≤ (x + z).ent + ((x.map f).flip + b).ent | true, agrees |
| 1.2(g) joint deck | φ = id; Shannon model with X independent of (U, V) | reads e(C) + e(A + B) ≤ e(A + C) + e(B − C), the manuscript's display on p. 216 with (A, B) independent of C; H(X) + H(φU + V) ≤ H(X + U, φU + V) = H(X + U, V − φX) ≤ H(X + U) + H(V − φX) | true |
| 1.2(f) excess, fusion | library fusion_excess, FullAt.rank_fusion | coordinates x + x and x + flip x: (ent + δ) + (ent + 2δ) − 2 ent = 3δ; (φ ⊕ ψ) ∘ Δ = φ − ψ; library has `w * (3 * x.defect)` | true, agrees |
| 2.3 Check, point action | c > 0, c < 0, c = 0; rate | cut = id, 0; at 0 the sum is 0 ≠ id; nonzero x under the ceiling (n, c) iff c ≥ 0; Ge(r) needs −r ≥ 0 and Le(r) needs r ≥ 0: rate 0 only | true |
| 2.3(f)(iv) | sites | tilt_(−l)(t): (t, ray(i, s)) = site of −tilt_l(−t); −tilt_l(t): (−t, ray(i, s)) | true |
| 2.4(c) rules | c = 0; n = 3, a = 2, b = 0.9; n = 0 | 2/e = 0.735759; e^(1.1) = 3.004166 ≥ 3 > e; 3e^(−2) = 0.406006 ≤ e^(−0.9) = 0.406570; empty family Win(0, ⊤); bind rule checked at U = sees(t) | true |
| 2.4(b) Live against the library | Sharp/Gate/Game.lean | compact: Get g, Slope l (−exp(32g)); split: u + v = s, Integer(32g), Slope l (t + exp(−32g)) and Slope (−l) (−t + exp(−32g)) | agrees |
| 2.5(b), (c) | t = {1, 2} in the point action; equal offsets; both signs | pieces id, 0, 0, 0; equal signs give 2·id; high(l, t) + high(−l, −t) = cut_n(±ε) + cut_(−n)(∓ε) = id; ceiling: {⟨v, q⟩ < e} ⊆ {⟨v, q⟩ < d} for e ≤ d, negative e included; library offset is ε if fst < snd, else −ε | true, agrees |
| 2.5 Check, principal ultrafilter | i₀ = (t₀, ε₀), c ∉ t₀ | the set of indices above (t₀ ∪ {c}, ε₀) misses i₀ | true |
| 3.6(c) Step against the library | Sharp/Test/Station.lean | five clauses: dom, carry, liquid, loss x.e − y.e ≤ cost, clear (frozen prev ∘ sym gives frozen sym) | agrees |
| 3.7(a), (b) | t = 0, ±1, −10; g = 1 | fee: 0.5, 0.853553, 0.146447, 0.002481 ≤ 0.1; e^(32) = 7.896·10^13; #Pad(e) = 5; library: price(e^g) ≤ g + 2, fee(−t) ≤ 1/t, compact_cost | true, agrees |
| 3.7(d) one play | N = ∅; N ≠ ∅ | cost 0 with Step.refl and the empty scope; 0.9·#N·c < #N·c; library lanes has the station clause under `∀ _ : N` | true, agrees |
| Planned section (i) | X = Z fair bit, W = 0 in ℤ/2; non-abelian relabelling | 2 log 2 against log 2 without independence; (u, v) ↦ (u, v·φ(u)⁻¹) sends (XZ, Wφ(Z)) to (XZ, Wφ(X)⁻¹); triangle form with (Y, Z⁻¹, X) for (X, Z, W) | true |
| Planned section (ii) | B = Y fair bits; route | 2 log 2 against log 2 without independence; claim ⟺ I(S; X) ≤ I(V; X) ⟺ H(X \| V) ≤ H(X \| S), and H(X \| S) ≥ H(X \| S, B, V) = H(X \| B, V) = H(X \| V) | true |

## Duplication, ownership and suppliers

Mathlib declarations opened at the pin, each present with the hypotheses the README states: `Filter.Germ.const_inj` (asks `NeBot`), `Filter.Germ.LiftPred`, the `CommRing` instance on germs and no `Algebra` instance (`Mathlib/Order/Filter/Germ/Basic.lean`); `Ultrafilter.of`, `Ultrafilter.of_le`, `Ultrafilter.eventually_or` (`Mathlib/Order/Filter/Ultrafilter/Defs.lean`); `Filter.atTop_neBot` (`Mathlib/Order/Filter/AtTopBot/Basic.lean`); `IsIntegralClosure.isLocalization` (`Mathlib/RingTheory/DedekindDomain/IntegralClosure.lean`); `isLocalizedModule_iff_isBaseChange` (`Mathlib/RingTheory/Localization/BaseChange.lean`); `IsLocalizedModule.eq_zero_iff` (`Mathlib/Algebra/Module/LocalizedModule/Basic.lean`); `NumberField.IsTotallyComplex` (`Mathlib/NumberTheory/NumberField/InfinitePlace/TotallyRealComplex.lean`); `NumberField.RingOfIntegers.basis` (`Mathlib/NumberTheory/NumberField/Basic.lean`); `MonoidHom.coprod` with its additive form (`Mathlib/Algebra/Group/Prod.lean`).

No roadmap on main or open, and neither pinned library, states an entropy inequality for sums or products of labels in a group: the search of every README for Ruzsa beside entropy finds nothing; Mathlib has the set forms only (`Mathlib/Combinatorics/Additive/PluenneckeRuzsa.lean`); DifferentialEntropyAndEntropyPower has h(X + Y) ≥ h(X) for densities, another object. Decks, stages, watches, games, radios, stations, consoles, Digits, Layouts and GateStep are owned by no other roadmap.

The planned section: its supplier EntropyAndSourceCoding is on main; its Layer 1, "entropy of families of labels", ends at 1.3; its 1.1 has relabelling, "conditioning on more reduces entropy" and "conditional entropy as an average", and already takes ProbabilisticAndMetricNumberTheory §5.1a (the chain rule) and §5.2 (the paragraph on finite mutual information and its nonnegativity, which is the subadditivity the route uses). The statement is general (any groups, a homomorphism, X independent of the pair only), true (table above), stated nowhere, and the README lists it under its supplier as a section the package adds. Two packages now plan a section at the end of that layer (this one and EntropyProfilesAndGaussianModels): the second to merge renumbers its addition and its citations.

Supplier citations resolved now: PressureLawsAndTaggedPackets §§1.1, 1.3–1.9, 2.1–2.5, 2.9–2.11 and 5.8 at the head of its open pull request (flankFee(n) = (1 + n₁/‖n‖)/2 and the flank clause in §2.4; Laws as the conjunction in §2.5; Engines over Galois totally complex K in §2.10). PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.10 at its package on the board (PrismAPI with the clauses fine and local fractions; layer structures with strictness, silence and decoding; Local with r ≥ 1). ArithmeticTensorProductFormulaPartX §4.3 at its package on the board (the tripods datum on a set J with both clauses). PressureLawsAndTaggedPacketsPartIV §1.1 at its design on the board (the opening definitions; clauses (a)–(f), with the growth bound in (d), the triangular law and its equality case in (e), the calculus of ent in (f)). RankAndOrderOfVanishing §4.1 (the prime count), SaturationAndQuantifierElimination §0.4, AlmostPeriodicityAndBohrSets §3.1, TateShafarevichFiniteness and ZerosOfEllipticLFunctions exist as named.

Overlap check: read PressureLawsAndTaggedPackets, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIX, ArithmeticTensorProductFormula, QueueingNetworksAndReversibility; flows, worlds, setups, the pressure laws and engines are owned by PressureLawsAndTaggedPackets and cited here; nothing else shared.

The dependency check:

    candidate: PressureLawsAndTaggedPacketsPartV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
    depcheck: 96 roadmaps, 414 edges, 0 problem(s)

The section check:

    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:117: PressureLawsAndTaggedPacketsPartIV §1.1: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:176: ArithmeticTensorProductFormulaPartX §4.3: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:351: PressureLawsAndTaggedPacketsPartIII §4.10: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:384: PressureLawsAndTaggedPacketsPartIII §3.7: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:384: PressureLawsAndTaggedPacketsPartIII §4.10: no roadmap has that name
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (pull request 7656 at 4300cfd)
    sections: 5 finding(s)

The five lines are true of the tree as it is: the three roadmaps are texts on the board, neither on main nor in a roadmap pull request. Each cited section exists in the board text and states what is used (above), and these are the citations the specification makes; I raise no finding on them and report the sequencing to the human reviewers. No UPWARD, CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

## Verified sound

- Sources, the seeded sample (all nine sections). Manuscript: 3.4.26.1 p. 214; Definition 3.92 and Example 3.93 p. 215; the display for aligned entropies p. 216, stated with (A, B) independent of C; Section 3.6 and 3.6.1 p. 242 (a Galois subfield K, not asked totally complex); 3.6.3 and Definitions 3.113, 3.114 p. 244; 3.115 p. 245; 3.6.4, 3.117, 3.118 p. 246; 3.6.5 and 3.121 p. 250; 3.122 p. 251; 3.123 p. 252; 3.124 p. 253; 3.6.6, 3.6.7 p. 255; 3.6.8 p. 257; 3.130 p. 264; 3.6.14 p. 278; 3.6.15 p. 280; 3.6.16 p. 282: 25 locators, each at its printed page (the running head of p. 216 carries the number). Tao10: Theorem 1.10 and (16) p. 5; Section 2 pp. 8–9.
- Library: the 30 files the nine sections locate were read at commit 25d68c0 and every one of the 205 declaration names the Locators lines give is declared in the file named. Statements read in full and compared: FullAt, StartsGE, Full, StartsGE.rank_le, rank_triangular, dpi, Full.ent_dpi, ent_triangular, ruzsa_map, ent_add_flip, fusion_excess, FullAt.rank_fusion (Flow/Rank.lean); Watch, Game, Win, Get, Integer, Live (Sharp/Gate/Game.lean); ultra, Piece, Partition, offset, angular (Sharp/Gate/Microscope.lean); Station, Step (Sharp/Test/Station.lean); Safe, watch, Console, Games, Console.lanes (Sharp/Test/Console.lean); supply (Sharp/Realize/Console.lean); fee, cheap, price, upper, compact_cost (Sharp/Realize/Fee.lean, Pad.lean); Half, Zoom, Digits, Digitizes, DigitSupply (Sharp/Zoom.lean); Supplies, tokError, tint, Address, Layout, answer, Valid, Layouts (Sharp/Layout.lean); GateStep (Sharp/Flowering.lean); ConsoleSupply, transmission (Sharp/Test/Transmission.lean); gates (Sharp/Gates.lean). All as the README states them.
- Principles: no route-specific shortcut, no re-planned roadmap, no upward `*Needs:*` (no such line names Parts VI–XII), no algorithm, no copied passage, no machine path, no pull-request number. The layers are named by their mathematics. A design has no Lean file; this lane does not elaborate.
- Completeness: every section has its `*Needs:*` line, locators, status and Checks; 29 Checks, all true and each telling the stated object from a named wrong variant.
- Downstream use: the Ruzsa inequality for decks, 6 clauses: flow with the flow laws → PressureLawsAndTaggedPackets §§1.7, 1.8; decks over A, B → 1.1(a); independent sum, map, flip → 1.1(c); ent → 1.2(a); homomorphism φ → Mathlib; the inequality → 1.2(e) from 1.2(g).
- Downstream use: the gate step from its premises, 11 clauses: number field F → Mathlib; scene → PressureLawsAndTaggedPackets §1.1; tripods datum on seven axes → ArithmeticTensorProductFormulaPartX §4.3 through 2.3(a); setup with Laws → PressureLawsAndTaggedPackets §§1.9, 2.5; Engines(P, C) → PressureLawsAndTaggedPackets §2.10; the prism statement → PressureLawsAndTaggedPacketsPartIII §3.7; Local → PressureLawsAndTaggedPacketsPartIII §4.10; DigitSupply → 4.8(b); Layouts → 4.8(c); Games and ConsoleSupply → 3.7(d), (e), resting on 2.3(d), 2.4, 2.5, 3.6; Transmission and GateStepAll → 4.9(a), (b).
- Downstream use: the decks for the mixing step of PressureLawsAndTaggedPacketsPartXI, 3 clauses: decks → 1.1; data processing and fusion → 1.2(c), (f); the Ruzsa inequality → 1.2(e).
- Filed text: 9 sections and the 5 paragraphs before them compared (board issue 40909); departures: none.

## Filed text

| Filed section | In the design | Result |
| --- | --- | --- |
| Scope and the paragraphs before §1 | Summary, Conventions, Scope and ownership | reworded; the citations follow the filed ones to the ids the suppliers have now (Part I §§1–5, 8, 9, 16 → its README ids; Part III §§7, 8, 10 → 3.7, 3.8, 4.10; Part IV §1 → 1.1; ArithmeticTensorProductFormulaPartX §12(b) → 4.3; RankAndOrderOfVanishing §5 → §4.1) |
| §1 | 1.1 | same, clauses (a)–(c) |
| §2 | 1.2 | same, clauses (a)–(f); (g) added beside (e), which is said to follow from it; the addition to EntropyAndSourceCoding carried as the planned section, at the end of Layer 1 |
| §3 | 2.3 | same, clauses (a)–(e), on any set J of axes with the filed seven from Layer 3 on; (f) added |
| §4 | 2.4 | same |
| §5 | 2.5 | same; the partition is the standard one, stated precisely |
| §6 | 3.6 | definitions and the claims with routes from earlier sections same; the tuner given by a formula; four claims cited: PressureLawsAndTaggedPacketsPartX (below) |
| §7 | 3.7 | definitions, the debit claim, the compact move, the machine game, consoles and one play same; (e) the same statement and hypotheses, as the named statement ConsoleSupply; the slope from a barrier, the split and ground moves and the route of (e) cited: PressureLawsAndTaggedPacketsPartX |
| §8 | 4.8 | same |
| §9 | 4.9 | same: (a), (b) with the filed status; GateStepAll and (c) added; the outline kept as orientation |

The seven claims of §§6–7 that are not stated here (the still functions form a subalgebra; frozen exactly when still; the criterion for the trivial hue; under Probing a step is an upgrade; a barrier gives a slope at every station; the split and ground moves; the proof of the console supply) each rest on a statement of a part that consumes this one, so stating them here would make the supply cyclic. The triage of this part moves them, and the triage of PressureLawsAndTaggedPacketsPartX takes each by name as its own (its §§1(d) and 7(d)–(g)); the Scope of this README names that owner. I read them as carried by their owner; the human reviewers are told below.

## Not verifiable

- PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV and ArithmeticTensorProductFormulaPartX were read as board texts under review; their ids can still move.
- Parts VI–XII are filings with triages; what the Scope and the Downstream consumers say of them was compared with the triage of Part X and the filing of Part XII only.
- The sentences of the Comparison on import closures were checked one step deep (the imports of Sharp/Gates.lean, Sharp/Flowering.lean, Sharp/Test/Transmission.lean and MNP.lean); the full closures were not computed.
- The library files of the outline after 4.9 and EllipticRank/Ambient/Fees.lean were not opened; the outline is orientation and no target rests on them.
- Tao10 was read in arXiv version 5; the journal's page was not opened.
- Ownership against open pull requests was checked through the search of the open roadmaps and the lists of closest roadmaps, not by reading every open roadmap.
- Automatic checks set aside as false positives: none. The five unresolved lines of the section check are true of the tree as it is.

## Source issues

- none

## For the human reviewers

- Sequencing: PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV and ArithmeticTensorProductFormulaPartX are board texts, not yet roadmap pull requests; the five unresolved section citations clear only when they are submitted.
- Filed claims moved: the triage (packages/PressureLawsAndTaggedPacketsPartV/target.md, G1) moves seven claims of the filed §§6–7 to PressureLawsAndTaggedPacketsPartX to break a supply cycle; both reviews treated them as carried by their owner.
- Licence: openai/math is Apache-2.0 with the copyright placeholder unfilled and no copyright line in the Lean files; 4.8(c) and 2.3(d) restate the fields of Layout.Valid and Stage one by one, in prose (Sharp/Layout.lean, Sharp/Gate/Stage.lean).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8eb8fb7ca29b12c8c8f434c691770cd5851d1c35", "job": "REV-DESIGN-PressureLawsAndTaggedPacketsPartV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
