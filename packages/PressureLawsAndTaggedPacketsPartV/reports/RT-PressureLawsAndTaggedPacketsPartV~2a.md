<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44112#issuecomment-8017061670 -->
Red team round 2 pass a (claude) of 45c8bf9

Verdict: needs_changes

**Source independence:** 9 passages compared with 3 sources (OAI26RHE, OAI26lib, Tao10), none shared; largest share OAI26lib, the Locators line of 9 of 9 sections (about 290 declaration names, against 22 numbered locators of OAI26RHE and 2 of Tao10); contents compared with the folder tree of OAI26lib and the section order of OAI26RHE 3.4.26.1 and 3.6.1–3.6.16: independent (Layers 1–4 against 3.4.26.1; 3.6.3; 3.6.6–3.6.8; 3.6.4, 3.6.5 and 3.6.14–3.6.16 is not a run in order, and the order of the layers is forced by the needs of 3.6 on 2.3–2.5, of 3.7 on 3.6 and of 4.9 on 3.7 and 4.8).

**Research link:** Layers 2–4 state the gate step of the packet calculus of OpenAI (2026), sections 3.6.3–3.6.8, and of its Lean library, an input of that collection's proofs on zeros of elliptic L-functions and ranks; 1.2(e) is the flow counterpart of Ruzsa's triangle inequality for Shannon entropy (Tao 2010, Theorem 1.10). Rests on the README Summary and on the three texts as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the three headlines, which openai/math carries (Flow/Rank.lean, Sharp/Gate/Microscope.lean, Sharp/Gates.lean, opened; unrefereed). Field: mathematics (number theory). No cited author matches the pull request's author. Tao10, compared only: Combin. Probab. Comput. 19 (2010), read in arXiv v5.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citations of PressureLawsAndTaggedPacketsPartIV on the needs line of 1.2 and in the Dependencies of Layer 1 carry no section sign, so the tools read "1.1" as this roadmap's own section 1.1 and check nothing against Part IV, although Part IV can now be read

   Re-raised: F01 (of the repair report of the package review, which answered it "not actionable in this package" for Part III and Part IV)

   A reader is not misled, but the merge order and the section check are built from these lines. An id after a roadmap's name with no sign is read as a section of this roadmap whenever it has one of that number, and this roadmap has a 1.1. So the edge from 1.2 to the consequences of the flow laws, on which the status T2 of 1.2(b)–(d) and (f) rests, is recorded nowhere and checked against nothing.

   The reason given for leaving it was that Part IV "has no pull request", so that the signed form could not resolve. That reason has lapsed, exactly as it did for Part III in round 1: PressureLawsAndTaggedPacketsPartIV is now an open roadmap pull request (head 3406cbf), and its README has the heading "1.1 Consequences of the flow laws", which opens with the definitions of bounded, shifted and additive tests and states clauses (o) and (a)–(f): monotonicity and vanishing below reveals (a), the reveal law and exact reads (b), the common shift (c), the growth bound for u below an exact read (d), the triangular law for additive tests with its equality case (e), and the calculus of ent with the triangular law (f). That is what 1.2 uses. How I know the edge is lost and that the repair works: the section check on the README as it stands lists the roadmaps it reads as PressureLawsAndTaggedPackets, ArithmeticTensorProductFormulaPartX, PressureLawsAndTaggedPacketsPartXI and PressureLawsAndTaggedPacketsPartIII, without Part IV; on a copy in which only these two citations were signed it reads

       sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 3406cbf); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); PressureLawsAndTaggedPacketsPartIII (#8415 at 16cd648)
       sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

   Part IV is earlier in the merge order than this roadmap, so the signed edge is not upward.

   The repair: on the needs line of 1.2 (line 116) write `PressureLawsAndTaggedPacketsPartIV §1.1`, and the same in the Dependencies of Layer 1 (line 138). Nothing else changes; the four citations of Part IV in prose (lines 32, 33, 109, 110) are signed already.

**Summary.** One finding (S01, P2: a supplier citation the tools cannot read although its supplier can now be read), one small correction and one format note. The three findings of round 1 are repaired at this head, and the repair introduced no error that I could find: every restored claim of 3.6 and 3.7 was compared with the library's declaration and recomputed where it has numbers (tables below). No statement of the README, of the supplier addition or of `Suggested.lean` was found false.

Source independence: 9 passages compared with 3 sources (OAI26RHE, OAI26lib, Tao10), none shared; largest share OAI26lib, the Locators line of 9 of 9 sections (about 290 declaration names, against 22 numbered locators of OAI26RHE and 2 of Tao10); contents compared with the folder tree of OAI26lib and the section order of OAI26RHE 3.4.26.1 and 3.6.1–3.6.16: independent (Layers 1–4 against 3.4.26.1; 3.6.3; 3.6.6–3.6.8; 3.6.4, 3.6.5 and 3.6.14–3.6.16 is not a run in order, and the order of the layers is forced by the needs of 3.6 on 2.3–2.5, of 3.7 on 3.6 and of 4.9 on 3.7 and 4.8).

Research link: Layers 2–4 state the gate step of the packet calculus of OpenAI (2026), sections 3.6.3–3.6.8, and of its Lean library, an input of that collection's proofs on zeros of elliptic L-functions and ranks; 1.2(e) is the flow counterpart of Ruzsa's triangle inequality for Shannon entropy (Tao 2010, Theorem 1.10). Rests on the README Summary and on the three texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the three headlines, which openai/math carries (Flow/Rank.lean, Sharp/Gate/Microscope.lean, Sharp/Gates.lean, opened; unrefereed). Field: mathematics (number theory). No cited author matches the pull request's author. Tao10, compared only: Combin. Probab. Comput. 19 (2010), read in arXiv v5.

## The findings of round 1 at this head

- **Pass a F01 and pass b F02 (P2), seven filed claims of §§6–7 and the outline of console supply not carried: repaired.** The claims now stand in the README with the filed status T2: 3.6(a)(v) "For every hue η of R, the still functions of η form a K-subalgebra of the K-valued maps on α", (vi) "A map x : α → K is frozen for η if and only if it is still", (vii) "For the trivial hue, a map f : α → β is frozen if and only if w vanishes on f" (line 268–270); 3.6(c) "under Probing …, Step(x, y, prev, c) gives Upgrade(x, y, prev, c)" (line 274); 3.7(a) "*A barrier gives slopes:* … s_i(tune(g ∘ f ∘ sym)) lies in Mark(l, t·r); in particular Slope(l, t, tune(g ∘ f ∘ sym)) holds" (line 301); 3.7(b) the split move "some desk y on Pad(e^(8g)) × α has Step(x, y, pr₂, e^(−g)), Barrier(y, l, t + e^(−32g), pr₁) and Barrier(y, −l, −t + e^(−32g), d)" and the ground move (lines 305–306); and the four-step outline under 3.7(e) (lines 322–326). Witness that the repair is right: each agrees, hypothesis by hypothesis, with the library's `still`, `frozen_tune`, `frozen_vanish` (Sharp/Test/Frozen.lean), `Step.upgrade` (Sharp/Test/Station.lean), `Barrier.mark` and `Barrier.slope` (Sharp/Realize/Barrier.lean), `Step.split` and `Step.ground` (Sharp/Realize/Moves.lean) and `Console.supply` (Sharp/Realize/Console.lean), all opened. "It leaves" (line 457) keeps only the proofs. No needs line gained a later roadmap: the two new inputs are PressureLawsAndTaggedPacketsPartXI §1.2(d)(ii) and (d)(iii), earlier in the merge order, and they state what 3.6 uses (table below).
- **Pass b F01 (P2), unsigned citations of PressureLawsAndTaggedPacketsPartIII: repaired.** The needs line of 4.8 reads "PressureLawsAndTaggedPacketsPartIII §4.10" (line 369), that of 4.9 "PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.10" (line 402), and the Dependencies of Layer 4 carry the same forms (line 418). The section check reads Part III at its head 16cd648 (output below).
- **Small corrections and notes of round 1: applied.** The consumer line of Part XII says what that roadmap does (line 439); the Numbering paragraph no longer speaks of filing (lines 21–23); the Comparison of 1.2 names "the route written for the Shannon form in EntropyAndSourceCoding §1.4" (line 122); 2.4 fixes the set J of axes (line 188). The remark on the two additions with the id 1.4 needs no edit and is N01 below.
- **New errors from the repair: none found.** The two added Checks (frozen maps grow with the hue; the fresh desk pays for the split) were recomputed and hold (table below). One citation that the repair left as it was is S01.

## C01 — "The wall of PressureLawsAndTaggedPackets §2.4" names a term that section does not use

In 3.7(a) (line 301) the barrier is said to be "the wall of PressureLawsAndTaggedPackets §2.4 for the normal tilt_l(t)", and the routes of 3.7 speak of cells "beyond the wall". At its head, §2.4 of that roadmap states the condition as the last part of the first clause of Angular (the projections vanish on every horizontally bounded cell on which ⟨n, q⟩ ≥ c for some c > 0) and the word "wall" occurs nowhere in its README; it is the library's name (`Wall`). A reader who searches §2.4 for a wall finds none. Would the sentence say "the vanishing condition of the first clause of Angular (PressureLawsAndTaggedPackets §2.4) for the normal tilt_l(t), which the library calls a wall", so that the later uses of the word have a definition.

## N01 — Two texts add a section 1.4 to Layer 1 of EntropyAndSourceCoding

On main Layer 1 of EntropyAndSourceCoding ends at 1.3, and the unit of this package takes 1.4; the open pull request that adds EntropyProfilesAndGaussianModels also adds "1.4 The equality case of relabelling" there. The second to merge renumbers its addition and its citations (here lines 118, 122, 459, 465 and 510, and the note of Tao10 in `sources.toml`).

## Declarations and targets

`Suggested.lean` declares nothing (one module docstring, one import, an empty namespace; no `set_option`, no `sorry`, no `lemma`). The supplier addition declares two theorems.

| declaration | context | README or unit statement | values on each side | result |
| --- | --- | --- | --- | --- |
| `labelEntropy_add_labelEntropy_mul_le_of_indepFun_pair` (addition) | no section variables; all binders explicit: groups G, G′ with measurable singletons, φ : G →* G′, probability measure μ, X, Z, W measurable, X independent of (Z, W), four finite sets holding the values | unit 1.4, first statement | X = Z fair bit, W = 0 in ℤ/2: left 2 log 2, right 0 + log 2, so independence is needed; X, Z, W independent uniform on G: both sides 2 log #G; non-abelian order: (XZ, Wφ(Z)) ↦ (XZ, Wφ(Z)φ(XZ)⁻¹) = (XZ, Wφ(X)⁻¹) since φ(XZ)⁻¹ = φ(Z)⁻¹φ(X)⁻¹ | agrees with the unit; true |
| `labelEntropy_mul_mul_add_labelEntropy_le_of_indepFun` (addition) | as above; B independent of (Y, X) and Y of X | unit 1.4, second statement | B = Y, X independent fair bits: left log 2 + log 2, right 0 + log 2; in general I(X; Bφ(YX)) ≤ I(X; YX) is data processing along X → YX → Bφ(YX) | agrees with the unit; true |

Headline theorems of the README and where they stand: the Ruzsa inequality for decks (1.2(e), with 1.2(f), (g)); the germ stage (2.5(c)); the gate step from its premises (4.9(b)). None is statable at the pins: Mathlib and Tau Ceti have no flow, scene, stage or setup (a search of both for declarations named `Flow`, `Scene`, `Stage`, `Desk`, `Deck` or `Tripods` finds only other notions: Mathlib's `Flow` of topological dynamics in `Mathlib/Dynamics/Flow.lean`, Tau Ceti's network `Flow` in `TauCeti/Combinatorics/Network/Flow.lean`, and its two `Stage`s, of a cellular tower and of the CAR algebra), and the module docstring names each with the carriers it lacks. Nothing is stated in their place. No padding: the file has no declaration.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2(b) rank ≤ (r − d)·ent under StartsGE | x = point(a); starts s ≥ d, t bounded by r | point: 0 ≤ 0; general: Part IV 1.1(d), third clause with t = 0, u = t∘f, x = r − d: u shifted by −(r − d) is bounded by d ≤ s_i, so Q ≤ (r − d)·ent(f) | true | none |
| 1.2(b) ent(x) ≤ log #support | one desk with two symbols | flow law ent(f) ≤ rangeLog f of PressureLawsAndTaggedPackets §1.8 gives log 2 | true; the law is cited on the needs line | none |
| 1.2(c) data processing | x = 0; y = point(0), b = 0, φ = id | x = 0: both sides equal; y = point(0): rank(x, t) ≤ w·ent(x), the StartsGE bound of (b) with r = d + w | consistent | none |
| 1.2(e) | x = 0; z = 0, b = 0 | x = 0: ent(φ(z) + b) ≤ ent(z) + ent(b); z = b = 0: ent(x) ≤ ent(x) + ent(flip φ(x)) | true | none |
| 1.2(g) route | joint value (X + U, φ(U) + V) under σ(s, t) = (s, t − φ(s)) | (X + U, φ(U) + V − φ(X) − φ(U)) = (X + U, V − φ(X)); pr₂∘σ∘inl = −φ gives flip(map(x, φ)) | route complete | none |
| 1.2(g) against the manuscript | φ = id, x = C, p = (A, B) | e(C) + e(A + B) ≤ e(A + C) + e(B − C), the inequality at OAI26RHE line 11061 (p. 216) | same statement | none |
| 1.2(f) | x = point(a); from (e) with z = x, w = flip x | ent(x + flip x) ≤ 2ent(x + x) − ent(x) = ent(x) + 2δ; excess ≤ (ent + δ) + (ent + 2δ) − 2ent = 3δ; point: 0 | true | none |
| 2.3 Check, point action | c = 1, −1, 0 | cut_n(1) = id, cut_n(−1) = 0, cut_n(0) + cut_(−n)(0) = 0 ≠ id; ceiling (n, c) for nonzero x iff c ≥ 0; rate 0 only | true | none |
| 2.4(c) rules | pair at c = 0; three tasks | 2/e = 0.7358 ≤ 1; 3e^(−2) = 0.4060 ≤ e^(−0.9) = 0.4066; 3 > e | true | none |
| 2.5 partitions and offsets | t = {1, 2} in the point action; same-sign offsets | pieces id, 0, 0, 0; cut_n(ε) + cut_(−n)(ε) = 2·id | Checks true | none |
| 3.6(a)(v), 1 on every hue | point (i, r), r = 1 | s_i(1) fixed by cut_h(1/2) (unit law, 0 ∈ {q₁ < 1/2}) and by cut_(−h)(−1/2) (rate 1); composite e_∅ = 0 | true | none |
| 3.6(a)(vi) | still = constants on α = {a, b}; still = all maps | constants: a, b blind, frozen = constants; all maps: no blind pair, frozen = all | iff holds both ways | none |
| 3.6(a)(vii) | f constant; β infinite | constant: frozen, and proj_U(c·1) = 0 on a positive cell (0 ∉ U); β infinite: f(α) finite, coded in O_K, as the library's `codec` | true | none |
| 3.6(c) upgrade | prev = id, Step(x, x, id, 0) | last clause of Upgrade becomes "Vanish_z(f) gives Vanish_z(f)"; home station needs forward worlds, which Probing gives | true under Probing, as stated | none |
| Check "frozen maps grow with the hue" | η = {0} ⊆ η′ | still(η) ⊆ still(η′), blind(η′) ⊆ blind(η), frozen(η) ⊆ frozen(η′) | true; reverse not claimed | none |
| 3.7(a) slopes, sign | ceiling (tilt_l(t), 0) at q₁ = r | t·r + q₂ ≤ 0 iff q₂ ≤ −t·r, which is cap(tilt_l(0), −t·r) = Mark(l, t·r); library `Barrier.mark` has `t*r` | sign right | none |
| 3.7(b) compact cost | g = 1 | #Pad(e) = 5; fee(−e^32)·log 5 ≤ e^(−32)·1.61 ≤ e^(−1); in general e^(−32g)(g + 2) ≤ e^(−g) | true | none |
| 3.7(b) split cost | g = 1, t = 0 | price(e^8) = log 5961 = 8.692994, price(e + e^8) = log 5967 = 8.694000; cost −8.692994 + (1/2 + e^(−32)/2)·17.386994 = 0.000503; bound 10e^(−32) + 4e^(−7) = 0.003648 ≤ e^(−1) | Check true | none |
| 3.7(b) split, the bound 4e^(−7g) | g ≥ 1 | (2e^g + 2)/(2e^(8g) − 1) ≤ 4e^(−7g) iff 6e^(8g) − 2e^(7g) ≥ 4 | true | none |
| 3.7(b) split, frozen clause | offsets δ > 0 and δ = 0 | −(−t + δ) = t − δ < t + δ; at δ = 0 the strict inequality fails; sum of the two maps is f∘pr₂ | δ > 0 needed and present | none |
| 3.7(b) ground | 42 lines on seven axes; rate 0 | costs c/2 + c/4 + … ≤ c; Mark(l, t_l·0) = Mark(l, 0) at every slice at rate 0, which is "rooted" | true | none |
| 3.7 Check, fees | t = 0, ±1, −10 | 1/2; 0.8536, 0.1464; 0.00248 ≤ 0.1; fee(t) + fee(−t) = 1 | true | none |
| 3.7(d) one play | N empty; N nonempty | empty: Step(x, x, id, 0), U = ∅, no clause on stations; nonempty: 0.9·#N·c < #N·c | true | none |
| 3.7(e) outline, sizes | g = 1 | u of size 8 ≤ 32; χ − u of size log(e + e^8) = 8.0009 ≤ 32; base∘r = prev since room(i) ⊆ {prev(i)} × ℕ | agrees with `Console.supply` | none |
| 4.8 Check, binary digits | H = 1, 2; w = 0; w = (k − 1) log 2 | κ₀ = 1.2279, D = 3.1490; D = 5.5975; sum at w = 0 is e^(Hκ₀)(2 + √2); ratio 2(√2 − 2^(−k/2))/(√2 − 1) exceeds 6.8284 from k = 35 | true | none |
| 4.9 Check, vacuity over ℚ | F = ℚ | only K = ℚ maps to ℚ, not totally complex: Engines(P, C) vacuous | true, and said | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes, open head 4300cfd | yes: flows, contexts with Ω the product of the symbol sets, Q_c, ent_c | |
| 1.2 | PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 | yes | yes: reads, tests, exact reads, ≤; the flow laws, among them ent(f) ≤ rangeLog f | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV 1.1 | yes, open head 3406cbf | yes: the three definitions and clauses (a)–(f) | no sign: S01 |
| 2.3 | PressureLawsAndTaggedPackets §§1.1 and 1.3 | yes | yes: scenes, frames, M_F, sites, cells; the six laws of a signal model, tandem one-sided | |
| 2.3 | ArithmeticTensorProductFormulaPartX §4.3 | yes, open head 23f50cc | yes: tripods datum on a set J with the two clauses | |
| 3.6 | PressureLawsAndTaggedPackets §§1.4, 1.5, 1.7, 1.9, 2.2 and 2.9 | yes | yes: W(A), e^W on cells, signal(f); forward, Carries reflexive and transitive; Dom; desks, liquid, worlds x_v; Probing with Sound (forward worlds); Upgrade with its five clauses | |
| 3.6 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head 820666f | yes: (d) vanishing on a world; (d)(ii) finite interpolation over a field; (d)(iii) separation for forward worlds on a finite set | Part XI is earlier in the order and cites nothing of this roadmap on a needs line |
| 3.7 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.3 and 2.4 | yes | yes: Carries on horizontally bounded cells; Grading's desk with e = log #α, ht = 0 and its merge clause; Angular's first clause with flankFee(n) = (1 + n₁/‖n‖)/2 | the word "wall" is not there: C01 |
| 4.8 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.9 and 2.10 | yes | yes: Scale, Fit, Cube; designs with M, I, b_i, w_i, prec_i, centres, goals, pad, v; Good in two modes | |
| 4.8 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes, open head 16cd648 | yes: layer structures at 2 with strictness; Local with r ≥ 1 | |
| 4.9 | PressureLawsAndTaggedPackets §§2.1, 2.5 and 2.10 | yes | yes: the world rules; Laws; Gates and Engines over Galois totally complex K with κ : K → F | |
| 4.9 | PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.10 | yes | yes: prisms at (v, J) with μ; Local | |
| EntropyAndSourceCoding 1.4 (addition) | ProbabilisticAndMetricNumberTheory §5.1a and §5.2 | yes, on main | yes: the chain rule; nonnegativity of mutual information, cited there as the supplier's own 1.3 cites them | 1.1 of the supplier has relabelling, conditioning on more, and conditional entropy as an average |

Downstream lines checked at the open heads: PressureLawsAndTaggedPacketsPartVI cites §2.3, §2.4 and §4.8(b) of this roadmap; PressureLawsAndTaggedPacketsPartIX cites 2.3, 2.4 and 4.8; PressureLawsAndTaggedPacketsPartXII names the gate step as stated here. PressureLawsAndTaggedPacketsPartXI §3.8(a) states the Ruzsa inequality for its combine as the Scope paragraph says (it is the first corollary of 1.2(e) with x, z, w the decks of Y, X, Z).

## Checks run

Dependency check on the README:

    depcheck: 108 roadmaps, 495 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Section check on the README as it stands:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); PressureLawsAndTaggedPacketsPartIII (#8415 at 16cd648)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

It is clean, and it does not read Part IV: that is S01. No Lean was run (this pass runs none); `Suggested.lean` is unchanged since round 1 and declares nothing, so there is no signature to compare.

## Verified sound

- Declarations read: 0 in `Suggested.lean` (the whole file read), 2 in the addition. Targets read: all nine sections, every clause, with the Conventions, the comparison, the consumers, the scope and the contracts (517 lines).
- Library statements opened and compared with the restored claims: 25 (`Hue.closed`, `still`, `Blind`, `Frozen`, `frozen_tune`, `frozen_split`, `frozen_vanish`, `codec`; `Station`, `Station.post`, `Station.home`, `Step` with `refl`, `mono`, `trans`, `upgrade`; `wall_slice`, `Barrier`, `Barrier.mark`, `Barrier.slope`; `Step.compact`, `Step.split`, `Step.ground`; `machine`, `runs`, `supply`). Each agrees with the README, including the forward world of a station, the rate r of `Barrier.mark`, the offsets ±t + e^(−32g) and the map `Pad.sub` of the split.
- Locators verified: 21 of OAI26RHE against the page each stands on (3.4.26.1, p. 214; Definition 3.92, p. 215; the inequality after Example 3.93, p. 216; 3.6.1, p. 242; 3.6.3 and Definition 3.113, p. 244; Definition 3.115, p. 245; 3.6.4, Definition 3.117 and Lemma 3.118, p. 246; Lemmas 3.121 and 3.122, pp. 250–251; Definitions 3.123 and 3.124, pp. 252–253; 3.6.6 and 3.6.7, p. 255; 3.6.8, p. 257; Lemma 3.130, p. 264; 3.6.14, 3.6.15, 3.6.16, pp. 278, 280, 282); 2 of Tao10 (Theorem 1.10 and (16) on p. 5; the entropy form for independent X, Y, Z and its proof in Section 2, p. 8, Tao10 lines 374–379); the import lines of Sharp/Gates.lean, Sharp/Flowering.lean, Sharp/Test/Transmission.lean, MNP.lean and EllipticRank/Ambient/Fees.lean, which bear out the sentences of the comparison on direct imports.
- Checks tested: every Check of the nine sections and of the unit read, 16 recomputed (table above and the unit's three); none false, none vacuous.
- Sibling citations checked: 13 rows (table above), each at the head named, plus three consumer lines and the Scope paragraph on Part XI §3.8(a).
- Supplier addition: 1.4 is free in Layer 1 of EntropyAndSourceCoding on main (the layer ends at 1.3); the unit is placed after the last unit, has a title, statements, a route from the sections its needs line cites, Checks and a needs line, no record line and no gap; it cites Tao10 with the locator this README gives; both statements are true (table above) and general (groups, a homomorphism), not this roadmap's special case. No gap token or "must provide" line anywhere in the package.
- Ownership: decks, stages, games, radios, consoles and the gate step are stated by no roadmap on main and by no other open head except as citations of this roadmap (Parts VI, IX, XII) or as the instance of Part XI §3.8(a) that the Scope paragraph records; neither pinned library has them.
- Policy: no pull-request number, process word, machine path or `lemma` in the README, the Lean file, the unit or the manifest; every section has a needs line and locators.
- Filed text: 9 sections compared (board issue 40909, §§1–9, with its scope paragraphs); departures: none. §§1–5, 8 and 9 are carried as filed; §§6 and 7 are carried again since the repair of round 1, with the filed status T2; 1.2(g), 2.3(f), the Mark form of 3.7(a) and the added Checks go beyond the filed text and are true.

## Not verifiable

- The four lemmas of the calculus on one stage that the outlines of 3.6 and 3.7 name by library file (`Stage.Hue.closed` through Sharp/Gate/Form.lean, `Port.Stable.on_iff`, `Rate.untilt`, `matches_split`): their uses were read in the files above, their own proofs not.
- The sentences of the comparison on import closures (as against direct imports): the closures were not recomputed; the direct imports that were read are consistent with them.
- Elaboration of the two declarations of the addition: not run in this pass; their binders were read against the supplier's `labelEntropy` on main (a `Fintype` codomain, which the subtypes of the four finite sets have).

## Questions for the author

- none

## Source issues

- none

## For the human reviewers

- Licence: the README restates, under the library's own names (Deck, Stage, Watch, Game, Console, Digits, Layouts, GateStep), definitions of the Lean library of github.com/openai/math, Apache-2.0 per `sources.toml`; `Suggested.lean` declares nothing.
- 1.2(g), the Ruzsa inequality for a joint deck, is in neither formal development; its counterpart is the manuscript's inequality on p. 216 of OAI26RHE, and its route is written in the README (recomputed above).
- Four steps of the T2 outlines of 3.6 and 3.7 are lemmas that PressureLawsAndTaggedPacketsPartVI, later in the merge order, is to state; here they are named by library file only, as the filed status T2 provides (board issue 40909, §§6–7).
- Two additions take the id 1.4 in EntropyAndSourceCoding (N01); the order of the merges decides which is renumbered.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "45c8bf9a7c0c1159b52ae041a764c4bd98e77476", "job": "RT-PressureLawsAndTaggedPacketsPartV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
