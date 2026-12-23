<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43559#issuecomment-7989883524 -->
Review (claude) of 0f9b958

Verdict: needs_changes

**Source independence:** 13 passages compared with 3 sources (the aligned-entropy sentence, the ultrapower paragraph, Definitions 3.113–3.115 and 3.117, 3.6.1 and 3.6.4 of the manuscript; Theorem 1.10 and the start of Section 2 of Tao10; the docstrings and statements of nine library files), none shared beyond formulas and noun phrases of at most six words; largest share OAI26lib, about 245 of about 265 locators; contents compared with the library's folders and with Section 3.6 of the manuscript: independent (Layers 2–4 are in the order their dependency lines force, 2.4 and 2.5 on 2.3, 3.6 on 2.3–2.5, 3.7 on 3.6, 4.9 on 3.7 and 4.8; the manuscript's 3.6.4 and 3.6.5 have no layer here and its 3.6.14–3.6.16 are split over 4.8).

**Research link:** Layers 2–4 restate the gate step of the formal proof accompanying OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026), 3.6.3–3.6.8; 1.2(e) is the analogue, for the entropy of a flow, of the Ruzsa triangle inequality for Shannon entropy of Tao (2010), Theorem 1.10. Rests on the README Summary, OAI26RHE pp. 216 and 244–257, and Tao10 p. 5.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for the OpenAI collection, whose declarations ruzsa_map, lens, Get.fraction, transmission and gates I opened; the manuscript is an unrefereed preprint. Field: mathematics. No cited author matches the roadmap's author. Tao10: Combin. Probab. Comput. 19 (2010), by the manifest's DOI, publisher page not opened.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "Binary digits digitize ℚ" of 4.8 asserts a bound that fails for every w < −log 2

   A reader who uses this Check as the model for a proof of DigitSupply in the wide mode is given a family of digits that is not a Digits family for small w. The Check (4.8, line 358) takes k least with 2^k > e^w, the coefficients 2^i for i < k and −2^k, and concludes `Σ_i 2^i e^(Hκ_i) ≤ e^(Hκ₀ + log 6.8284 + w)`, "as 2^k ≤ 2e^w". For e^w < 1/2 the least such k is 0, and 2^0 = 1 > 2e^w. At H = 1 and w = −10 the family is the single coefficient −1 with cost κ₀ ≈ 1.2279, so the left side is e^(κ₀) ≈ 3.414, while the right side is e^(3.149 − 10) ≈ 0.00106. (A negative k is no way out: −2^k is then not an integer, hence not admissible in the wide mode.) The conclusion of the Check is still true, because for e^w < 1 the only admissible x with abs(x) ≤ e^w is 0.

   The smallest change: before the construction say "for w < 0 the only admissible x ∈ S with abs(x) ≤ e^w is 0, and the empty family serves, as in the previous Check; let w ≥ 0", and keep the rest. Tested on the refuting instance: at w = −10 the empty family has Σ e^(−κ_i) = 0 ≤ 1, Σ abs(c_i) e^(Hκ_i) = 0 ≤ e^(D−10), and represents 0 by the empty sum; for w ≥ 0, k ≥ 1 and 2^(k−1) ≤ e^w, so 2^k ≤ 2e^w holds (at w = 0: k = 1, coefficients 1 and −2, sum `e^(κ₀)·√2·(1 + √2) ≈ 11.66 ≤ 6.8284·e^(κ₀) ≈ 23.31`).

**Summary.** The design needs one change before it is accepted: a Check of 4.8 proves that the wide mode of ℚ digitizes by a construction whose displayed bound is false for every w < −log 2. Everything else I checked holds: the nine sections agree with the library files they locate, the manuscript and Tao locators are right, the mathematics of the added clauses 1.2(g), 2.3(f) and 3.6(a)(i)–(iv) is correct, and the planned addition to EntropyAndSourceCoding is true, general and stated nowhere else. There are four small corrections and four format notes, none blocking. Three suppliers exist only as designs on the board, so five section citations cannot yet be resolved by the tools; that and two other points are for the human reviewers.

Source independence: 13 passages compared with 3 sources (the aligned-entropy sentence, the ultrapower paragraph, Definitions 3.113–3.115 and 3.117, 3.6.1 and 3.6.4 of the manuscript; Theorem 1.10 and the start of Section 2 of Tao10; the docstrings and statements of nine library files), none shared beyond formulas and noun phrases of at most six words; largest share OAI26lib, about 245 of about 265 locators; contents compared with the library's folders and with Section 3.6 of the manuscript: independent (Layers 2–4 are in the order their dependency lines force, 2.4 and 2.5 on 2.3, 3.6 on 2.3–2.5, 3.7 on 3.6, 4.9 on 3.7 and 4.8; the manuscript's 3.6.4 and 3.6.5 have no layer here and its 3.6.14–3.6.16 are split over 4.8).

Research link: Layers 2–4 restate the gate step of the formal proof accompanying OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026), 3.6.3–3.6.8; 1.2(e) is the analogue, for the entropy of a flow, of the Ruzsa triangle inequality for Shannon entropy of Tao (2010), Theorem 1.10. Rests on the README Summary, OAI26RHE pp. 216 and 244–257, and Tao10 p. 5.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for the OpenAI collection, whose declarations ruzsa_map, lens, Get.fraction, transmission and gates I opened; the manuscript is an unrefereed preprint. Field: mathematics. No cited author matches the roadmap's author. Tao10: Combin. Probab. Comput. 19 (2010), by the manifest's DOI, publisher page not opened.

## C01 — The fourth headline of the Summary, and 4.9(c), hold by modus ponens from the definitions of the two named statements

Transmission (4.9(b), line 366) is by definition the implication "premises and Games for every setup with Laws give GateStepAll", and ConsoleSupply gives that Games hypothesis because Laws contains Angular and Grading. So 4.9(c), "if Transmission and ConsoleSupply hold, then the premises give GateStepAll", has a hypothesis that contains its conclusion; as a target it asks an implementer for nothing, and a reader of the Summary (line 11) takes it for the gate step. The specification's headline (board issue 40909, §9(b)) is "the prism statement, Local, DigitSupply and Layouts give GateStep", a named statement proved in the collection's Lean development, with its route in PressureLawsAndTaggedPacketsPartX; 4.9(b) carries exactly that, with that status. Would the Summary state the headline in that form ("stated here as a named statement; proved in the collection's development, the route being Part X's") and present 4.9(c) as the bookkeeping that composes the two named statements? The same holds for the package stage: 4.9(c) is not a statement for the Lean file.

## C02 — Two pointers lead where the text is not

The Conventions (lines 33 and 34), the Scope (line 436) and the supplier contract (line 477) say that the Conventions of PressureLawsAndTaggedPacketsPartIV define additive, bounded and shifted tests. In that part's design the three definitions open its section 1.1 ("The definitions are these, for a test t on a set Ω …"), and its Conventions do not have them. The `*Needs:*` line of 1.2 cites §1.1, so no edge is wrong; say "§1.1" in the four places. Likewise the Scope (line 445) says AlmostPeriodicityAndBohrSets §3.1 is compared "beside 1.2", but neither 1.2 nor the contract entry for EntropyAndSourceCoding names it; the specification has the comparison inside the addition ("the counterpart for labels of AlmostPeriodicityAndBohrSets §3.1"). Put the clause there, or drop "beside 1.2".

## C03 — The id the plan expects for the added section, 1.4, is taken by another package's addition to the same layer

The plan's unit for EntropyAndSourceCoding is headed "1.4 Entropy of products of independent labels in groups". Layer 1 of EntropyAndSourceCoding on main ends at 1.3, but the board package EntropyProfilesAndGaussianModels already records an addition with id 1.4, "The equality case of relabelling", at the end of the same layer. The second to merge renumbers its addition and its citations. The README cites the section by layer and description, which is right; the package stage should take the id from the supplier as it then stands.

## C04 — In the route of 3.6(a)(ii) the inference to "killed by a nonzero integer" does not follow from the sentence before it

The route (line 274) says that every element of `K ⊗_ℤ W(A_w)` is `(1/N) ⊗ 1` times an element of the image, "so an element of the kernel is killed by a nonzero integer". Surjectivity up to denominators says nothing about the kernel (the projection ℤ² → ℤ followed by ℤ → ℚ has that property and kernel ℤ). The reason is that `K = O_K ⊗_ℤ ℚ`, so the map is the localisation of the torsion-free module `W(A_w) ⊗_ℤ O_K` at the nonzero integers, whose kernel is its torsion, which is 0. The claim and the Check on ℤ/2 are right; replace the sentence.

## N01 — Words of the process in the README

"as the filed text of this roadmap uses them", the table "Filed | Here", "added after the filed ones" (Conventions, lines 21–31), "The filed (e)" (1.2(g), line 107) and "as filed" in the status lines of 3.6 and 3.7 describe how the text was made. A numbering note that says "the other parts of the family cite §n for the section with minor id n" does the same work without them.

## N02 — `IsTotallyComplex` is `NumberField.IsTotallyComplex`

In 4.8(b), its `*Needs:*` line and the Mathlib contract (lines 336, 349, 454) the class is written without its namespace; at the pin it is declared inside `namespace NumberField` in `Mathlib/NumberTheory/NumberField/InfinitePlace/TotallyRealComplex.lean`.

## N03 — The `*Needs:*` line of 3.7 does not list 2.3

Barrier (3.7(a)) is defined with the line apartment a_l and the normal tilt_l(t) of 2.3(c). The line lists 2.4 and 3.6, which need 2.3, so nothing is scheduled wrongly; listing 2.3 makes the direct use visible.

## N04 — The `*Needs:*` line of 1.2 holds an item that the same line says is not needed

"EntropyAndSourceCoding Layer 1 (… used for the comparisons of (c) and (e) only)" (line 117) stands among prerequisites, and the contract says "no statement of this roadmap depends on it". Every item of that line is read as a need, so 1.2 waits for a section it does not use. The specification lists it there too; a sentence after the line ("compared with …") would say the same and keep the planned addition in the supplier contracts.

## Adversarial table

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.1 Checks | x with support {0, 1} over ℤ | support(x + flip x) = {−1, 0, 1} ≠ {0}; support(prod(x, x)) has 4 elements, the diagonal 2; mk(c, s, const a) = point(a) by dropping c from ∅ × c | true |
| 1.1(c) monoid laws | x + 0 | push(prod(x, point 0), +) = push(push(x, a ↦ (a, 0)), +) = x | true |
| 1.2(a) rank well defined | dropped factor c′ | Q_(c×c′)(t∘f∘pr₁ + 0) = Q_c(t∘f) + Q_c′(0) = Q_c(t∘f) by the product law and Q(v, s, 0) = 0 | true |
| 1.2(b) FullAt law | r = d; one desk | (d − d)·ent = 0 = value of the StartsGE law; ent(x) = Σ e_i for injective f matches Part IV §1.1(b), (f) | true |
| 1.2(c) entropy form | Shannon model, B = Y dependent | H(B+Y+X) + H(Y) = 2 log 2 > H(0) + H(Y+X) = log 2: fails without independence; for independent B, Y, X it is H(X\|V) ≤ H(X\|S), V = Y+X, S = B+φ(V) | true as stated (decks are independent) |
| 1.2(e) Ruzsa | x = 0; z = 0, φ = −id; b = 0 | x = 0: ent(φz + b) ≤ ent(z) + ent(b); z = 0, φ = −id: ent(b) ≤ ent(b + x); library ruzsa_map has the same statement | true |
| 1.2(g) joint deck | p = prod(z, b); route | σ(s, t) = (s, t − φ(s)) sends (X+U, φ(U)+V) to (X+U, V − φ(X)); map(prod(z, b), φ ⊕ id) = map(z, φ) + b; with φ = id it reads e(C) + e(A+B) ≤ e(A+C) + e(B−C), the manuscript's inequality on p. 216 | true |
| 1.2(f) defect, excess, fusion | point(a); route | δ(point a) = 0; coordinates of prod(x, x) + map(x, Δ) are x + x and x + flip x, bound (ent + δ) + (ent + 2δ) − 2 ent = 3δ; (φ ⊕ ψ)∘Δ = φ − ψ | true |
| Summary, "hence δ ∈ [0, ent]" | from (e) alone | lower bound from z = 0, φ = −id; upper from x = 0 | true |
| 2.3 point action | c > 0, c < 0, c = 0 | cut_n(c) = id, 0; at c = 0 the two halves give 0 + 0 ≠ id; nonzero x under the ceiling (n, c) iff c ≥ 0, so rate 0 only | true |
| 2.3(f)(ii) equal cuts | route | e_V(e_U x) = e_U x, e_V(e_U′ x) = e_(V∩V′)(e_U′ x) = 0, so e_V x = e_U x; uses the tandem law of PressureLawsAndTaggedPackets §1.3 with one cut, c ≠ 0 | true |
| 2.3(f)(iv) tilt flip | sites | tilt_(−l)(t): (t, ray(i, s)); −tilt_l(−t): (t, ray(i, s)); −tilt_l(t): (−t, ray(i, s)), different for t ≠ 0 | true; sign pinned |
| 2.3 Check, Mark | a ≤ b | cap(n, −b) ⊆ cap(n, −a) | true |
| 2.4(c) rules | c = 0; n = 3, a = 2 | 2/e ≈ 0.7358 ≤ 1; e^(1.1) ≈ 3.0042 ≥ 3, 3e^(−2) ≈ 0.40601 ≤ e^(−0.9) ≈ 0.40657; 3 > e; n = 0 gives Win(0, ⊤) | true |
| 2.5(b) standard partition | t = ∅, {c}, {1, 2} in the point action | 1, 2, 4 pieces; sum Π(cut_h(c) + cut_(−h)(−c)) = id; pieces id, 0, 0, 0 | true |
| 2.5(c) high cuts | both signs of the offset; equal signs | cut_n(ε) + cut_(−n)(−ε) = id and cut_n(−ε) + cut_(−n)(ε) = id; equal signs give 2·id in the point action; library offset is ε if fst < snd, else −ε | true |
| 2.5 Check, principal ultrafilter | i₀ = (t₀, ε₀), c ∉ t₀ | {i ≥ (t₀ ∪ {c}, ε₀)} misses i₀ | true |
| 3.6(a)(ii) | ℤ/2 for W(A_w) | (ℤ/2)^(n_K) ≠ 0 maps to K ⊗ ℤ/2 = 0 | true; route sentence C04 |
| 3.6(a)(iii), (iv) | constants; d > 0 | tune(c) = c·ε(signal 1) = c; cut_h(−d) kills ε(signal δ_a) by forwardness, so cut_(−h)(d) fixes it: in Ge(0) | true |
| 3.6(c) steps | composite; x = y | costs (e_x − e_y) + (e_y − e_z) ≤ a + b; frozen clause through the station (w, f∘sym); library Step has the same five clauses | true |
| 3.7(a), (b) fees | t = 0, ±1, −10; g = 1 | 0.5, 0.8536, 0.1464, 0.0024814; fee(−T) = 1/(2√(T²+1)(√(T²+1)+T)) ≤ 1/T; #Pad(e) = 5; e^(−32g)(g + 2) ≤ e^(−g) since g + 2 ≤ e^(31g) | true |
| 3.7(d) one play | N = ∅; N ≠ ∅ | cost 0, Step(x, x, id, 0), empty scope; 0.9·#N·c < #N·c; library Console.lanes has the station clause under ∀ _ : N | true |
| 4.8 Checks | 3/4, 1/3; S = ∅; equal costs; L = 4 | 4·(3/4) = 3; empty sums 0; 2^k(k+1)^H > 2^k e^D once (k+1)^H > e^D; tint (1,1,1,1) and (1,1,ϖ,ϖ); κ₀ ≈ 1.2279, D ≈ 3.149 (H = 1), 5.598 (H = 2) | true |
| 4.8 Check, binary digits | w = −10, H = 1; w = 0 | 3.414 against 0.00106; at w = 0: 11.66 ≤ 23.31 | false for w < −log 2: R01 |
| 4.8(b), (c) against the library | Digits, DigitSupply, Supplies, Feed, Valid, Layouts | every clause, constant and quantifier order agrees (D′ depends on K; C before K; D after B; U after R; "for all large v") | true |
| 4.9(a), (b) | library GateStep, transmission, gates | GateStep asks F Galois, transmission concludes for every F; ConsoleSupply in the library takes Laws, Console.supply needs Angular and Grading only | true |
| 4.9 Check, F = ℚ | K with a ring map to ℚ | K = ℚ, which has a real embedding: Engines(P, C) vacuous | true |
| 4.9(c) | unfold Transmission | hypothesis contains the conclusion | C01 |
| Planned addition (i) | X = Z fair bit, W = 0 in ℤ/2; non-abelian relabelling | 2 log 2 against log 2 without independence; (u, v) ↦ (u, v·φ(u)⁻¹) sends (XZ, Wφ(Z)) to (XZ, Wφ(X)⁻¹) since φ(XZ)⁻¹ = φ(Z)⁻¹φ(X)⁻¹ | true |
| Planned addition, triangle form | Y, Z⁻¹, X for X, Z, W | H(Y) + H(XZ⁻¹) ≤ H(YZ⁻¹) + H(XY⁻¹); Tao10 (16) rewritten in its Section 2 as H(X−Z) ≤ H(X−Y) + H(Y−Z) − H(Y) | true |

## Duplication, ownership and suppliers

Mathlib and the pinned Tau Ceti have no entropy form of Ruzsa's inequality and no statement on the entropy of a product or sum of labels in a group: Mathlib has the set forms (`Mathlib/Combinatorics/Additive/PluenneckeRuzsa.lean`), and Tau Ceti's `TauCeti/InformationTheory/LabelEntropy.lean` stops at the chain rule `labelEntropy_pair_eq_add`, independence `labelEntropy_pair_of_indepFun` and `labelEntropy_pair_pair_add_le`, with no group structure on the values. No roadmap on main or open states the inequalities (i), (ii) of the planned addition; AlmostPeriodicityAndBohrSets §3.1 is the calculus for measures. Decks, stages, watches, games, radios, stations, consoles, Digits, Layouts and GateStep occur in no other roadmap ("decks" of mixers in ArithmeticTensorProductFormulaPartVI and "layouts" of a matrix in RankTestsAndBlockApproximation are other objects). Mathlib declarations opened at the pin: `Filter.Germ.LiftPred`, `Filter.Germ.const_inj` (asks `NeBot`), the `CommRing` instance on germs and no `Algebra` instance (`Mathlib/Order/Filter/Germ/Basic.lean`); `Ultrafilter.of`, `Ultrafilter.of_le`, `Ultrafilter.eventually_or` (`Mathlib/Order/Filter/Ultrafilter/Defs.lean`); `Filter.atTop_neBot`; `AddMonoidHom.coprod` (`Mathlib/Algebra/Group/Prod.lean`); `NumberField.RingOfIntegers.basis`; `NumberField.IsTotallyComplex`.

The planned addition: its supplier EntropyAndSourceCoding is on main; Layer 1, "entropy of families of labels", exists and ends at 1.3; the statement is general (any groups, a homomorphism, X independent of the pair only); EntropyAndSourceCoding already takes §§5.1a and 5.2 of ProbabilisticAndMetricNumberTheory, which hold the chain rule and the mutual information the route uses, and its 1.1 has relabelling, conditioning on more and conditional entropy as an average; the README lists it under its supplier as a section the package adds. The expected id is C03.

Supplier citations resolved: PressureLawsAndTaggedPackets §§1.1, 1.3–1.9, 2.1–2.5, 2.9, 2.10 and its Conventions, at the head of its open pull request, each stating what is used (the flank clause and flankFee of §2.4, Laws as the conjunction in §2.5, forwardness in Sound of §2.2, the laws of e^W over A_inf in §1.4, Engines over Galois totally complex K in §2.10). PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.10, PressureLawsAndTaggedPacketsPartIV §1.1 (clauses (a)–(f)) and ArithmeticTensorProductFormulaPartX §4.3 at their designs on the board: each section exists there and states what is used (PrismAPI with fine and local fractions; strictness, silence, decoding and Local with r ≥ 1; the triangular law with its equality case and the growth bound; the tripods datum on a set J with both clauses).

Overlap check: read PressureLawsAndTaggedPackets, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartIV, QueueingNetworksAndReversibility; flows, worlds, setups, the pressure laws and engines are owned by PressureLawsAndTaggedPackets and cited here; nothing else shared.

The dependency check:

    candidate: PressureLawsAndTaggedPacketsPartV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
    depcheck: 91 roadmaps, 374 edges, 0 problem(s)

The section check:

    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:117: PressureLawsAndTaggedPacketsPartIV §1.1: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:174: ArithmeticTensorProductFormulaPartX §4.3: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:349: PressureLawsAndTaggedPacketsPartIII §4.10: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:382: PressureLawsAndTaggedPacketsPartIII §3.7: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md:382: PressureLawsAndTaggedPacketsPartIII §4.10: no roadmap has that name
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (pull request 7656 at 4300cfd)
    sections: 5 finding(s)

The five lines are true of the tree as it is: the three roadmaps are designs on the board, neither on main nor in a pull request. They are the citations the specification makes, each resolved by hand above; I raise no finding on them and report the sequencing to the human reviewers. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

## Questions for the author

- The Conventions (line 41) say that PressureLawsAndTaggedPackets §5.8 has a "step on zeros [whose] route [is] outside this roadmap". At the head of that roadmap's pull request, §5.8 has its whole route inside it (its §§2.13, 3.8, 5.2, 5.4–5.7). Which roadmap is "this", and which step is meant?
- The specification (§9, "Manuscript and differences") says that the import closure of Sharp/Gates.lean contains, through Sharp/Flowering.lean and MNP.lean, one file of definitions of the folder ExtendedRiemannHypothesis. The Comparison keeps the first half of that sentence (line 411) and not this clause. Was it left out on purpose? I did not open MNP.lean.
- PressureLawsAndTaggedPackets, in its Downstream consumers, says a planned Part III "would prove engines"; here the proof of the gate step is Part X's. That sentence is not this design's, but the two texts will be read together.

## Verified sound

- Sources, the seeded sample (all nine sections): every manuscript locator is at its printed page (3.4.26.1 p. 214; Definition 3.92 p. 215; the inequality for aligned entropies p. 216; Section 3.6 and 3.6.1 p. 242; 3.6.3 and Definitions 3.113, 3.114 p. 244; 3.115 p. 245; 3.6.4, 3.117, 3.118 p. 246; 3.121 p. 250; 3.122 p. 251; 3.123 p. 252; 3.124 p. 253; 3.6.6, 3.6.7 p. 255; 3.6.8 p. 257; 3.130 p. 264; 3.6.14 p. 278; 3.6.15 p. 280; 3.6.16 p. 282), 24 locators; printed page numbers equal page positions (running heads of pp. 216, 245, 247). What the README says of the manuscript holds: (A, B) independent of C on p. 216; a nonprincipal ultrapower along N with cells at multiples of 1/N in [−N, N]; budgets with bounds polynomial in 1/δ; a Galois K in 3.6.1, not asked totally complex; the comparison with [ERH] in 3.6.4; levels in Definition 3.117.
- Tao10: Theorem 1.10, inequality (16), p. 5; Section 2, pp. 8–9, rewrites it as H(X − Z) ≤ H(X − Y) + H(Y − Z) − H(Y) for independent X, Y, Z in an additive group.
- Library files opened and compared with the README: Flow/Rank.lean (FullAt, StartsGE, Full, FullAt.rank_exact, StartsGE.rank_zero, StartsGE.rank_le, rank_triangular, dpi, dpi', Full.ent_dpi, ent_triangular, ent_shear, ruzsa_map, ent_change, ruzsa, defect), Sharp/Gate/Game.lean (Watch, Game, Win, Get, the rules, Integer, Live), Sharp/Gate/Stage.lean (Stage), Sharp/Gate/Planes.lean (Normal, Same, cut, Ceiling, Compatible, Line, tilt), Sharp/Gate/Microscope.lean (ultra, all, offset, angular, lens), Sharp/Test/Station.lean (Station, Step), Sharp/Test/Console.lean (Console, Games, Console.lanes), Sharp/Realize/Console.lean (machine, runs, supply), Sharp/Zoom.lean, Sharp/Layout.lean, Sharp/Flowering.lean (GateStep), Sharp/Test/Transmission.lean, Sharp/Gates.lean: 13 files, about 60 declarations, all as the README states them.
- Principles: no route-specific shortcut, no re-planned roadmap, no upward `*Needs:*` (no line names Parts VI–XII), no algorithm, no copied passage, no machine path. The layers are named by their mathematics.
- Completeness: every section has its `*Needs:*`, locators, status and Checks; 29 Checks evaluated, 28 true and testing something, one false in part (R01). This lane does not elaborate, and a design has no Lean file.
- Downstream use: the Ruzsa inequality for decks, 6 clauses: flow with the flow laws → PressureLawsAndTaggedPackets §§1.7, 1.8; decks over A, B → 1.1(a); independent sum, map, flip → 1.1(c); ent → 1.2(a); homomorphism φ → Mathlib; the inequality → 1.2(e) from 1.2(g).
- Downstream use: the gate step from its premises, 11 clauses: number field F, Galois or not → Mathlib; scene → PressureLawsAndTaggedPackets §1.1; tripods datum on seven axes → ArithmeticTensorProductFormulaPartX §4.3 through 2.3(a); setup with Laws → PressureLawsAndTaggedPackets §§1.9, 2.5; Engines(P, C) → PressureLawsAndTaggedPackets §2.10; the prism statement → PressureLawsAndTaggedPacketsPartIII §3.7; Local → PressureLawsAndTaggedPacketsPartIII §4.10; DigitSupply → 4.8(b); Layouts → 4.8(c); Games and ConsoleSupply → 3.7(d), (e), resting on 2.3(d), 2.4, 2.5, 3.6; Transmission and GateStepAll → 4.9(a), (b).
- Downstream use: the decks for the mixing step of PressureLawsAndTaggedPacketsPartXI, 3 clauses: decks → 1.1; data processing and fusion → 1.2(c), (f); the Ruzsa inequality → 1.2(e).
- Filed text: 9 sections and the 5 paragraphs before them compared (board issue 40909); departures: none raised as findings. §§1–5, 8 and 9 are carried clause by clause under the same letters with their statuses; 1.2(g), 2.3(f) and 4.9(c) are added beside the filed clauses. Seven claims of §§6–7 (the still functions form a subalgebra; frozen exactly when still; the trivial-hue criterion; under Probing a step is an upgrade; a barrier gives a slope at every station; the split and ground moves; the route of console supply) are not stated here: each rests on a lemma of Parts VI, X or XI, which consume this part, and the triage of PressureLawsAndTaggedPacketsPartX takes each of them as its own (its §§1(d) and 7(d)–(g)), so they are carried by their owner; the Scope names that owner. Console supply keeps its statement and hypotheses as the named statement 3.7(e). The citations follow the filed ones to the ids the suppliers have now (Part III §§7, 8, 10 → 3.7, 3.8, 4.10; Part IV §1 → 1.1; ArithmeticTensorProductFormulaPartX §12(b) → 4.3; RankAndOrderOfVanishing §5 → §4.1, where the prime count is).

## Not verifiable

- PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV and ArithmeticTensorProductFormulaPartX were read as designs under review; their ids can still move, and the cited sections are confirmed only at those heads.
- Parts VI–XII are filings with triages; what the Scope and the Downstream consumers say they state was compared with the triages of Parts VI and X only.
- Of the library, the files of the outline after 4.9 (Selector, Lane, Prefix, Crown, Tie, Tokens, Vocabulary, Perturb and the files of Sharp/Test named there) and EllipticRank/Ambient/Fees.lean were not opened; the outline is orientation and no target rests on them.
- Ownership against open pull requests was checked through the search of the open roadmaps and the three lists of closest roadmaps, not by reading every open roadmap.
- Automatic checks set aside as false positives: none. The five unresolved lines of the section check are true of the tree as it is.

## Source issues

- none

## For the human reviewers

- Sequencing: three suppliers (PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV, ArithmeticTensorProductFormulaPartX) are board designs, two of them under repair; the five unresolved section citations clear only when they are submitted, and their ids may move.
- Filed claims moved: the triage (packages/PressureLawsAndTaggedPacketsPartV/target.md, G1) moves seven claims of the filed §§6–7 and the route of console supply to PressureLawsAndTaggedPacketsPartX to break a supply cycle; I treated them as carried by their owner.
- Licence: openai/math is Apache-2.0 with the copyright placeholder unfilled and no copyright line in the Lean files; 4.8(c) and 2.3(d) restate the fields of the library's Layout.Valid and Stage one by one, in prose (Sharp/Layout.lean, Sharp/Gate/Stage.lean).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0f9b9581b75ccf0cd8b063beb66cfaf4a23bc060", "job": "REV-DESIGN-PressureLawsAndTaggedPacketsPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
