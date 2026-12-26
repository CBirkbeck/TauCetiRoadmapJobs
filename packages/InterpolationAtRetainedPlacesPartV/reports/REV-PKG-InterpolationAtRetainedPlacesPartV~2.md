<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46654#issuecomment-8098350683 -->
Review (claude) of 31d1c37

Verdict: accepted

**Source independence:** 24 passages compared with 3 sources (the README text of 2.9, 2.10, 3.14, 3.16, 4.22 and 5.27 against the nine library files read in this round, whose docstrings are a few words each, and the nine manuscript locators against the sentences that cite them), none shared, the longest common run being four words ("at every retained place"); largest share OAI26lib, 27 of 33 section–source links; contents compared with the folder arrangement of OAI26lib (Layer 2 draws on three of its folders, Layers 3–5 on two each) and with the subsections of Section 15 of OAI26TSF: independent.

**Research link:** 5.27 and 5.23 are the formal counterpart of OpenAI (2026), OAI26TSF Theorem 15.1, interpolation at all retained places, which that collection's proofs on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups use; this rests on the README's comparisons and on the theorem as I read it in OAI26TSF.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published and personal mathematics for the unrefereed openai/math sources: Soundings, Deadweight, CastOff and Perform were read there. The field is number theory; no cited author matches the pull request's author; contact with Mathlib is the filter and measure calculus.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: both findings of the first round are repaired, and the repaired passages agree with the suppliers they cite. The adversarial pass on every changed passage, the five sampled sections the first round had not read against the library (2.9, 2.10, 3.14, 3.16, 4.22), the filed text and the elaboration raise no finding. There is one small correction (two sections cited in the text are missing from the supplier contracts) and no format note; nothing blocks.

## C01 — The supplier contracts omit two sections that the text cites: SimultaneousArithmeticRealization §2.7 and HyperfiniteLengthCategoriesPartIII §2.6

A reader who takes `## Exact supplier contracts` as the list of what the roadmap uses from each supplier misses two sections. The Conventions (the bullet "Sceneries, productions and runs", line 33) now take n ≥ 10^6 from SimultaneousArithmeticRealization §2.7, the dials; the contract for that roadmap (line 993) lists §§2.8, 2.9, 3.15, 4.16 and 4.17, and so does the scope's list (line 917). And 5.23 needs HyperfiniteLengthCategoriesPartIII 2.6 (its *Needs:* line, line 770, and the Check "The germ is not trivial", which uses its clause (a)); the scope's list has §§2.5–2.7, but the contract (line 989) has "§§2.5 and 2.7".

The smallest change: in the contract of SimultaneousArithmeticRealization write "§2.7 (dials: N, n, … ≥ 10^6)" before §§2.8 and 2.9, add §2.7 to the scope's list, and in the contract of HyperfiniteLengthCategoriesPartIII write "§§2.5–2.7" with "elements of a zone at a precision" among the subjects. No *Needs:* line changes: no route uses n ≥ 10^6 (the route of 1.1(a) needs only n ∈ ℕ).

## The first round's remarks, one by one

- **F01 (bar ≥ 0): repaired.** The Conventions read "a real bar with 0 ≤ bar and 2·bar ≤ B_I (InterpolationAtRetainedPlacesPartII §1.2(a)), bar = 0 included"; the route of 1.1(a) reads "bar ≥ 0 (InterpolationAtRetainedPlacesPartII §1.2(a)) and n ∈ ℕ, so scanTime = 2·bar·n ≥ 0"; the Check of 1.1 reads "For I nonempty and bar > 0, charge(Fl, O^I, v) > 0" and carries the negative control "at bar = 0 … Fl = O^I, and charge(Fl, O^I, v) = 0 for every I". I read §1.2(a) of Part II ("0 ≤ bar and 2·bar ≤ B_I", the dial being that of SimultaneousArithmeticRealization §2.7) and recomputed the Check (table below).
- **F02 (legality of the fleet and the rafts): repaired.** 3.15 reads "the reduction red is legal in (p, A, U) (RestrictionSpacesOfStations §5.17(a)), the zone axis(master) is legal, as every zone is (axiom (L) of HyperfiniteLengthCategoriesPartIII §2.4), and a legal function applied to a plot … is a plot (HyperfiniteLengthCategories §§4.9(d) and 4.11(c))"; the route of 3.16(a) reads "the image of a zone under an arrow is a legal function of the zone and the arrow (axiom (L) …); pull and pull × pull are legal, as every arrow is (HyperfiniteLengthCategoriesPartIII §1.2(a))". Each cited clause says what is used (table of citations below). The *Needs:* lines, the Dependencies of Layer 3, the scope and the contracts follow. The same pattern in 3.13(a) was repaired too ("composed with the siren family, which is internal in (p, X) … and so legal (HyperfiniteLengthCategories §§4.9(d) and 4.10(b))"); I found no other legality claim in the README (lines 436, 474 and 519 are the only ones outside the scope and the contracts).
- **C01 (pin and pins): repaired**, "pin(v, k) and pins(v, k) (5.25(d), 5.26(a)) are the pegs peg(v, k) and pegs(v, k) of its §3.11(c)"; Part III's Conventions say the same of its pegs, and of its attendance, which the repair added for "audience".
- **C02 (listeners): repaired**, "A *listener* of a session is an arrow f from its register to the string wire … a listener is *short* or *mild* when Short(f) or Mild(f) holds (InterpolationAtRetainedPlacesPartIV §4.16)"; that section defines Short(f) = Tight_b(loud, f) and Mild(f) = Tight_b(5·loud, f).
- **C03 (rows (5) and (16) of the table of 5.23): repaired**, both rows now pass through "for 0 ≤ x ≤ bar the sheet v(x) is axis(x), with Size x (InterpolationAtRetainedPlacesPartIV §2.6(d))", and §2.6(d) there is "Strip x gives Size x".
- **C04 (the scanner citation of 2.9): repaired**, "(RestrictionSpacesOfStationsPartV §1.1; the scanners of the route of PressureLawsAndTaggedPacketsPartIV §3.7, its step 2)"; §1.1 of that roadmap names the same step as the origin of its scanners.
- **C05 (the Check of 5.25): repaired**, "the dimension clause reads dim plates(v, solo).v(x) = 1·res x = res x; the product clause is stated for the big rack only".
- **N01 (the section sign on nine suppliers): answered as not actionable in this package**, and the reason holds: those nine roadmaps have no content yet, and the sign is written when they do. I do not raise it again.
- **The question on 2.10(a): answered.** The route now names the clause behind each identity, and I recomputed all four (table below) and read them in the library's Tonnage.lean (`stopMass`, `taper`, `dialScan`, `dial_charge`).

## Verified sound

**Elaboration.** `lake env lean` on `packages/InterpolationAtRetainedPlacesPartV/Suggested.lean`, run from the content checkout: no output, exit 0. The file is unchanged since the first round: one import, the module docstring, an empty namespace; no declaration, no `sorry`, no `set_option`. With no theorem there is nothing for the one-tactic probe and no padding.

**Headline theorems.** The Summary names four: the sounding (1.6(b)), the weight of a lock (3.14), the fair boat (5.23) and the performance (5.27(c)–(d)). The docstring names each as not statable with its missing carriers. I checked the reason at the pins: PrismAPI, WAPI, sceneries, soundstages and playhouses occur nowhere in the pinned Mathlib or Tau Ceti, and none of the suppliers is on the content repository's main branch. The Mathlib-only clauses 4.20(f) and 4.21(e) I stated and proved against the pinned Mathlib (three rewrites; one rewrite and `linarith`); they are lemmas on arbitrary filters and measures and are rightly left out of the Lean file.

**Library names at the pin.** `Filter.atTop`, `Filter.bind`, `Filter.map`, `Filter.eventually_bind` (Mathlib/Order/Filter/Map.lean), `Filter.eventually_map`, `Filter.eventually_congr`, `Filter.eventually_const` (needs `NeBot`), `Filter.atTop_neBot` (needs `IsDirectedOrder` and `Nonempty`), `Filter.inter_mem`, `IsDirectedOrder`, `MeasureTheory.measureReal_sdiff` (s₂ ⊆ s₁, s₂ measurable, μ s₁ finite; Mathlib/MeasureTheory/Measure/Real.lean) and `Chebyshev.tendsto_theta_div_atTop` (Mathlib/NumberTheory/LSeries/WeakPNT.lean) exist with the signatures the README gives. The README backticks no name of its own.

**Sources: the seeded sample.** Ten of the fifteen sampled sections (1.1, 1.2, 1.6, 2.7, 2.8, 2.11, 3.13, 4.21, 5.23, 5.27) were compared with named declarations in the first round, and no repair changed their statements; for them I rechecked what the repairs touched (the Check of 1.1, the route of 3.13(a), the table of 5.23) and, for 5.27, Perform.lean again: `perform [PrismAPI] [Spectrum.WAPI] (geo) (gate) (host) (fees : ∃ K0, 10^12 ≤ K0 ∧ Uniform K0) (ready) (mill) : Delivered`, the six hypotheses in the order of 5.27(c). The other five I read in the library at the manifest's commit:

- 2.9: Amb/Tide/Cleat.lean. `quay_crates` is (a); `cleat` has `j ≤ A.k`, `w + 2 ≤ j * ell p`, Laws, Focus, an arbitrary g and concludes the payment of the exact read at 0, which is (b); `siren_cleat` is (c). The proof bounds |δ| by 2e^w < e^(w+2), as the route says.
- 2.10: Amb/Tide/Tonnage.lean. `stopMass`, `taper`, `dialScan` and `dial_charge` are the four identities of (a); `weighing [Spectrum.WAPI] [Laws …] (E : Estate …) (hw : 0 ≤ w) … (hp : p ∈ P.primes) (hX : sea ≤ X)` has exactly the two inequalities of (b).
- 3.14: Amb/Tide/Deadweight.lean. `Laden` has the four fields of the definition; `cargo`, `weight_flood` and `lock_sea` are (a), `lock_sea` alone under OffBook, as the layer's preamble says; `weight_lock` and `lock_earth` are (b), under WAPI and provisions.
- 3.16: Amb/Tide/Raft.lean and Swell.lean. `raft`, `raft₂`, `legal_raft`, `legal_raft₂` (closed by the library's legality tactic from `lock_legal`), `raft_le`, `raft₂_le`, `raft_sea`, `raft_earth`, `raft_dim`, `raft₂_dim` and `raft_roll` are (a)–(d); `raft_roll` uses the low and high representatives of a play with `delay_lo` and `delay_hi`, as the route of (d) says.
- 4.22: Amb/Lighthouse/DeepChart.lean (`sound_through` is the general form of the route of (a); `deep_raft`, `deep_raft₂`), Beam.lean (`beam`, with the hypotheses wide, send and low of (b)), Daymark.lean (`monochrome`, for Live or Extra s, under WAPI and provisions, by r = 1 and e = 0) and Beacon.lean (`duplex`, without WAPI).

The manuscript locators, read again: OAI26TSF Definition 8.13 on p. 173 (OAI26TSF line 8540), Section 8.3 on p. 184 (line 9139), Section 8.7 on p. 219 (line 10953), Theorem 15.1 on p. 399 (line 19906), Section 15.1.5 on p. 402 (line 20056), Definition 15.15 on p. 403 (line 20141), Section 15.2 on p. 406 (line 20276), Section 15.2.2 on p. 414 (line 20674); OAI26BSD Definition 3.42 on p. 63 (OAI26BSD line 3067). All as cited, and the README's descriptions of Theorem 15.1 (inclusion of kernels, with equality at locally sufficient width) agree with its text. No locator was flagged as unverified.

**Adversarial pass.** The repaired and added passages, the sampled sections and the headlines.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: n ≥ 10^6, 0 ≤ bar, 2·bar ≤ B_I | bar = 0; bar = 3, n = 10^6 | Part II §1.2(a) has "0 ≤ bar and 2·bar ≤ B_I"; scanTime = 0 and 2·3·10^6 = 6·10^6, the witness of the Conventions | agrees with the supplier | none |
| 1.1 Check, charge(Fl, O^I, v) > 0 for I ≠ ∅ and bar > 0 | bar = 3, n = 10^6, p = 2, K = ℚ(i), #I = 2; bar = 10^(−10); bar = 0; I = ∅ | k_A = ⌈9·10^6/0.693147⌉ = 12984256, beat ≥ 1, exponent 2·k_A·8·beat·2 > 0, index > 1, len > 0, μ(cell) = 1/a_i − 1/b_i > 0; k_A = ⌈1.44·10^(−14)⌉ = 1; at bar = 0, k_A = beat = 0, C(0, 0) = O, index q^0 = 1, charge 0; I = ∅: exponent 0, charge 0 | true; the control at bar = 0 separates | none |
| 1.1(d) payment rules | Pays(t, 0, 0); Pays(0, u, r) at y = 0 | t + y + 0 = t + y; rate(u) ≤ rate(0) + r = r | true | none |
| 1.2(c) | band (1, 2), k = [−1, 1] | μ_b = 1/2, mass = 0.707107, bound 0.353553, attained since the boundary is null | true | none |
| 1.6(b), headline | constants; X = Fl; X = O^I | (w + 3) − w = 3 ≤ 8; 2(w + 3) − w = w + 6 ≤ w + 8; at Fl the second line reads 0 ≤ scanTime·((w + 8)·taper − ent) with ent ≤ (w + 2)·taper; at O^I the charge is 0 | true | none |
| 2.7 | K quadratic, a ≡ 1; p outside P | 2·(1/2)·1/Z = 1/Z; every earshot 0 | true | none |
| 2.8(b) | a = 0, d = 0 | both hypotheses read 0 ≤ 0 | true | none |
| 2.9(b) | w = 0, p = 2, j = 3; w = 1, p = 2, j = 2 | 2 ≤ 2.079442 and 2e^0 = 2 < e² = 7.389056 ≤ 8 = 2³; 3 > 1.386294 and −2 ≡ 2 mod 4 | hypothesis separates | none |
| 2.10(a) | K = ℚ, #L = #I = 1, count = 1, n = 10^6, audience a; [K:ℚ] = 2, #L = 3, #I = 6, count = 2, n = 10 | taper = a, E = a·1·10^6, ratio 10^(−6) = 1·1/10^6; Z = a·rent = a·par·n = E·n, so dialFee(scanTime·y) = 2·bar·n·y/(E·n) = 2·bar·y/E; second case taper/E = 24a/60a = 0.4 = 2·2/10 | true | none |
| 2.11(b) | ω = 0, k = 6; k = 5 | 4 ≤ 4.158883 and 1.693147 < 4.158883; 4 > 3.465736 | margin separates | none |
| 3.13(a) lock legal in (p, X) | X = Fl; p off the labels | the siren family is ★ of an ordinary map at the internal atlas, internal, legal (HyperfiniteLengthCategories §4.10(b)); mute legal on clear x, valid t (GlobalAndLocalRegisters §5.14(ii)); composite by §4.9(d) | true | none |
| 3.13(b) Check | p = 2, w = 0, j = 3 and 2 | 3·log 2 = 2.079442 ≥ 2; 2·log 2 = 1.386294 < 2; n·fare(p, j) = j·log p for every n | true | none |
| 3.14, headline | X = Fl; X = O^I; the margin; the error term | vol(Fl, Fl) = 0 and lock ⊥; at O^I val dim lock ≈ strings·vol(Fl, O^I) ≈ val dim flood; rangeLog(master) + 2 = n·master − n·fold + 2 ≤ n·master ≤ K_p·log p as n·fold ≥ tix + fader^10 > 2; (n(master − fold) + 8)/n = master − fold + 8/n ≈ master | true | none |
| 3.15 fleet legal in p | p off the labels; axis(master) = ⊥ | red_p(U) = 0 off the labels, a constant family; the pair (p, zone) is a plot by pairing, red legal (RestrictionSpacesOfStations §5.17(a)) | true | none |
| 3.16(a)–(d) | X = Fl; X = O^L; d = 0, t = 0 | image(⊥, pull) = ⊥; vol(Fl, O^L) ≈ 2·bar·1·bar² = 2·bar³ ≥ 16 on a run (bar ≥ 2), not ≈ 0; ρ_0 = id and time(0)^*X = X | true | none |
| 4.19(b), (d) after the repair | loud = 1 | Short at radius 1, Mild at 5; the difference of two short listeners at 1 + 1 = 2 ≤ 5; slacks 4 and 3 | true | none |
| 4.20(f) | proved at the pin; ι = ∅; ι a two-point antichain | `eventually_bind`, `eventually_congr`, `eventually_const`; atTop = ⊥ in both degenerate cases, True ⟺ False for Q false | true, both hypotheses needed | none |
| 4.21(d), (e) | 𝒟 = {∅}; ℓ = 1/2, t = 1/10, e = 1/100 | the family is F itself; 0.51 − 0.28 = 0.23 = 0.2 + 0.03; (e) proved at the pin | true | none |
| 4.22(a), (c) | X = Fl, i = 0 and i ≠ 0; r = 1, e = 0 | raft(Fl) = ⊥: for i = 0 both sides hold, for i ≠ 0 the left side is false, so color(i) ∈ Fl fails along deep; pen(U^(0)) = 1 and Note(s, 1, 1) | true | none |
| 5.23, headline | the twenty fields against RestrictionSpacesOfStationsPartVI §1.2; x = 0, x = bar in rows (5), (16) | fields in the order sharp, space, unit, strip, under, hot ≤, hotPair ≤, dim hot, dim hotPair, hot(Fl), hot(O), colour, pair colour, add, roll, clears, track, prune, monochrome, duplex: each row of the table cites the clause that states it; 0 ≤ 0 ≤ bar and 0 ≤ bar ≤ bar are Strip, hence Size | true | none |
| 5.25 Check | r = solo, x = 2 | unit = res 1 = 1, dim = 1·res 2 = res 2 | true | none |
| 5.27(c), headline | s.K0 = ★(10^12) + ε; the order swapped | no real K has ★K = ★(10^12) + ε; under ∀s ∃K0, one of 10^12 and 10^12 + 1 falsifies s.K0 = ★K0 | ∃K0 ∀s is the content | none |

**Supplier citations of the changed sections.** The repairs changed 1.1, 2.9, 2.10, 3.13, 3.15, 3.16, 4.19, 5.23 and 5.25. Every cited section exists: on the open pull request that adds its roadmap (twelve suppliers, read at their heads), or in the accepted design on the board (the family's Parts I–IV, HyperfiniteLengthCategories and its Parts II, III and V, ObstructionToMixingPartIII; Part IV's design is on the board's main branch, where the merge order places it before this roadmap). I resolved all 297 items of the 27 *Needs:* lines against the section headings of these texts: 290 resolve, and the other seven are the items of SimultaneousArithmeticRealization (under Not verifiable). "read" means I read the section or the clause against the use in this round.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 1.1 | PressureLawsAndTaggedPackets §1.8 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 1.1 | PressureLawsAndTaggedPackets §2.2 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 1.1 | ActivationOfProjectedProductsPartII §1.2 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 1.1 | RestrictionSpacesOfStationsPartIV §1.1 | yes | yes | read: len ≥ 0, len = 0 if Y ≤ X, lanes |
| 1.1 | RestrictionSpacesOfStationsPartIV §2.9 | yes | yes | read: C(k, d) = p^k·O + U^d·O, index q^(k·d·n_K), trace |
| 1.1 | RestrictionSpacesOfStationsPartV §1.1 | yes | yes | read: k_A = ⌈b²·n/log p⌉, beat = ⌈b_i·(b·n/4)/μ⌉, scanners and fit 2bn, A_p |
| 1.1 | RestrictionSpacesOfStationsPartV §1.2 | yes | yes | read: crates_j, Fl = crates_(k_A), C(0, d) = O |
| 1.1 | InterpolationAtRetainedPlaces 5.16 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 1.1 | InterpolationAtRetainedPlacesPartII 1.2 | yes | yes | read: (a) 0 ≤ bar and 2·bar ≤ B_I, the dial |
| 1.1 | SimultaneousArithmeticRealization 2.9 | no accepted text | yes, in its filed text | the theater, E and Z; see Not verifiable |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 2.9 | PressureLawsAndTaggedPackets §1.8 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 2.9 | PressureLawsAndTaggedPackets §2.2 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 2.9 | PressureLawsAndTaggedPackets §2.5 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 2.9 | RestrictionSpacesOfStationsPartIV §2.9 | yes | yes | read: C(k, d) = p^k·O + U^d·O, index q^(k·d·n_K), trace |
| 2.9 | RestrictionSpacesOfStationsPartV §1.1 | yes | yes | read: k_A = ⌈b²·n/log p⌉, beat = ⌈b_i·(b·n/4)/μ⌉, scanners and fit 2bn, A_p |
| 2.9 | RestrictionSpacesOfStationsPartV §1.2 | yes | yes | read: crates_j, Fl = crates_(k_A), C(0, d) = O |
| 2.9 | InterpolationAtRetainedPlaces 2.7 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 2.9 | InterpolationAtRetainedPlaces 5.16 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 2.10 | PressureLawsAndTaggedPackets §2.1 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 2.10 | PressureLawsAndTaggedPackets §2.5 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 2.10 | SimultaneousArithmeticRealization 2.9 | no accepted text | yes, in its filed text | the theater, E and Z; see Not verifiable |
| 2.10 | InterpolationAtRetainedPlacesPartIII 4.16 | yes | yes | read: attendance, par = rods·n, rent = par·n, clause (a) |
| 2.10 | InterpolationAtRetainedPlacesPartIII 5.20 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 2.10 | InterpolationAtRetainedPlacesPartIII 5.22 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.13 | PressureLawsAndTaggedPackets §2.1 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.13 | GlobalAndLocalRegisters §5.14 | yes | yes | read: (ii) mute legal on clear x and valid t |
| 3.13 | RestrictionSpacesOfStationsPartV §1.1 | yes | yes | read: k_A = ⌈b²·n/log p⌉, beat = ⌈b_i·(b·n/4)/μ⌉, scanners and fit 2bn, A_p |
| 3.13 | RestrictionSpacesOfStationsPartV §1.2 | yes | yes | read: crates_j, Fl = crates_(k_A), C(0, d) = O |
| 3.13 | RestrictionSpacesOfStationsPartV §1.6 | yes | yes | read: clauses (a), (b), (h), (i); vol(Fl, O^L) ≈ 2·bar³ |
| 3.13 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.13 | HyperfiniteLengthCategories 4.9 | yes | yes | read: (d) a legal function sends plots to plots |
| 3.13 | HyperfiniteLengthCategories 4.10 | yes | yes | read: (b) internal maps are legal |
| 3.13 | InterpolationAtRetainedPlacesPartII 2.15 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.13 | InterpolationAtRetainedPlacesPartII 5.28 | yes | yes | read: OffBook, inked, bar = v(R), fold, tix + fader^10 ≤ n·fold |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.15 | RestrictionSpacesOfStations §5.17 | yes | yes | read: (a) red legal in (p, A, U) |
| 3.15 | RestrictionSpacesOfStations §5.18 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.15 | RestrictionSpacesOfStationsPartV §1.6 | yes | yes | read: clauses (a), (b), (h), (i); vol(Fl, O^L) ≈ 2·bar³ |
| 3.15 | RestrictionSpacesOfStationsPartV §2.9 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.15 | HyperfiniteLengthCategories 4.9 | yes | yes | read: (d) a legal function sends plots to plots |
| 3.15 | HyperfiniteLengthCategories 4.11 | yes | yes | read: (c) pairing preserves plots |
| 3.15 | HyperfiniteLengthCategoriesPartIII 2.4 | yes | yes | read: axiom (L), every zone legal, image, ker and × legal |
| 3.15 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.28 | yes | yes | read: OffBook, inked, bar = v(R), fold, tix + fader^10 ≤ n·fold |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.33 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.34 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.21 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.23 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.16 | PressureLawsAndTaggedPackets §2.1 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.16 | GlobalAndLocalRegisters §5.14 | yes | yes | read: (ii) mute legal on clear x and valid t |
| 3.16 | RestrictionSpacesOfStations §2.8 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.16 | RestrictionSpacesOfStationsPartV §1.5 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.16 | RestrictionSpacesOfStationsPartV §2.7 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.16 | RestrictionSpacesOfStationsPartV §2.9 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.16 | HyperfiniteLengthCategories 4.9 | yes | yes | read: (d) a legal function sends plots to plots |
| 3.16 | HyperfiniteLengthCategories 4.11 | yes | yes | read: (c) pairing preserves plots |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 3.16 | HyperfiniteLengthCategoriesPartIII 1.2 | yes | yes | read: (a) every wire and every arrow legal |
| 3.16 | HyperfiniteLengthCategoriesPartIII 2.4 | yes | yes | read: axiom (L), every zone legal, image, ker and × legal |
| 3.16 | InterpolationAtRetainedPlacesPartII 2.15 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 4.19 | GlobalAndLocalRegisters §5.14 | yes | yes | read: (ii) mute legal on clear x and valid t |
| 4.19 | RestrictionSpacesOfStationsPartV §1.2 | yes | yes | read: crates_j, Fl = crates_(k_A), C(0, d) = O |
| 4.19 | RestrictionSpacesOfStationsPartV §2.7 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 4.19 | RestrictionSpacesOfStationsPartV §2.8 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 4.19 | RestrictionSpacesOfStationsPartV §2.9 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 4.19 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 4.19 | HyperfiniteLengthCategories 2.5 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 4.19 | InterpolationAtRetainedPlaces 5.16 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 4.19 | InterpolationAtRetainedPlacesPartIV 3.13 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 4.19 | InterpolationAtRetainedPlacesPartIV 4.15 | yes | yes | read: voiced, Tight, (c) monotone in the radius |
| 4.19 | InterpolationAtRetainedPlacesPartIV 4.16 | yes | yes | read: loud, Short, Mild, (b), (d), (g) |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.23 | RestrictionSpacesOfStationsPartVI §1.1 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.23 | RestrictionSpacesOfStationsPartVI §1.2 | yes | yes | read: fields (1)–(20) in the order of the table of 5.23 |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.6 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.23 | InterpolationAtRetainedPlacesPartII 2.15 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.25 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.26 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.23 | InterpolationAtRetainedPlacesPartIV 2.6 | yes | yes | read: (d) Strip x gives Size x |
| 5.23 | InterpolationAtRetainedPlacesPartIV 5.26 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.25 | GlobalAndLocalRegisters §5.13 | yes | yes | read: (v) the zone of a bundle, projections and products |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.9 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.25 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.25 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.25 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.25 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.25 | InterpolationAtRetainedPlacesPartIII 2.10 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.25 | InterpolationAtRetainedPlacesPartIII 3.11 | yes | yes | read: (c) traceMask, pegs, peg, ear_j |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.21 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | heading found at the head; content as resolved in round 1, passage unchanged |

**Dependency check.**

```
depcheck: 157 roadmaps, 831 edges, 0 problem(s)
```

No UPWARD and no CYCLE line.

**Section check.**

```
sections: 0 finding(s) against 09c0d3a637f4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

It read the twelve suppliers that have content pull requests at their heads.

**Duplication and ownership.** I searched the roadmaps on main and the open roadmap pull requests for klaxon, alarmFee, stopMass, the payment relation Pays, Baffled, SpanIso, raft₂, the sonar and the deep filter deep(p, o): no roadmap states any of them. Scanners and their fit are RestrictionSpacesOfStationsPartV §1.1's and are cited; Fair, boats and buoyant data are RestrictionSpacesOfStationsPartVI's; Launch, Delivered, Premiere and Virtuosity are InterpolationAtRetainedPlacesPartIII's, and 5.23 and 5.27 prove them without restating. The package adds nothing to a supplier (`additions.json` is empty) and changes no other folder. No open pull request changes this roadmap, drops an id it cites, or adds a second copy.

Overlap check: read RestrictionSpacesOfStationsPartVI, RestrictionSpacesOfStationsPartV, GlobalAndLocalRegisters; shared objects are cited from their owners (Fair, boats, buoyant data and Regatta: RestrictionSpacesOfStationsPartVI, whose consumers' list names this roadmap as the place where Fair is proved; atlases, scanners, lands, crates and volumes: RestrictionSpacesOfStationsPartV; commands, the zone of a bundle and the mute: GlobalAndLocalRegisters); nothing has two owners. No list names a roadmap on main.

**Downstream use.**

Downstream use: the performance (5.27(c), which the production theorem of RestrictionToSynchronizedIntervalsPartVIII applies), 9 clauses: PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.7; WAPI → PressureLawsAndTaggedPackets §2.1; the goal → ObstructionToMixingPartIII 6.21(d); Audience → SimultaneousArithmeticRealization 3.15(e); Hospitality → SimultaneousArithmeticRealization 4.16(a); some K0 ≥ 10^12 with Uniform(K0) → SimultaneousArithmeticRealization 4.17(a); Ready → HyperfiniteLengthCategoriesPartV 1.2(d); a delivery → GlobalAndLocalRegisters §5.15(d); Delivered → InterpolationAtRetainedPlacesPartIII 3.11(f). Not statable at the pins; the library's `perform` has exactly these binders.

Downstream use: Fair of the boat of a coloured printing (5.23(a), the hypothesis of the headline of RestrictionSpacesOfStationsPartVI), 8 clauses: run → InterpolationAtRetainedPlacesPartIII 5.21; OffBook → InterpolationAtRetainedPlacesPartII 5.28; Starry → InterpolationAtRetainedPlacesPartIII 5.24(b); provisions → InterpolationAtRetainedPlacesPartII 2.15; coloured printing → InterpolationAtRetainedPlacesPartIII 5.25(b); boat(t, k) → InterpolationAtRetainedPlacesPartIII 5.26(a); buoyant data (fleet, raft, raft₂ with their legality, deep) → 3.15, 3.16(a), 4.21, the legality now resting on clauses that state it; Fair → RestrictionSpacesOfStationsPartVI §1.2.

**Completeness and form.** Each of the 27 sections has its hypotheses, a status, a locator and a *Needs:* line; each layer has Examples and Dependencies, and the Dependencies paragraphs repeat the *Needs:* lines after the repair (the section ids of the two compared for all 27 sections, no difference). The layers are the roadmap's own and their order is forced: each layer's sections need sections of the layer before (2.7 needs 1.1, 3.12 needs 2.7, 4.17 needs 3.12, 5.23 needs 4.22). No LaTeX delimiter, no pull-request number, no process word, no machine path in the README, the Lean file or the manifest. `metadata.toml` has `topic = "math.NT"` and `core = true`. The manifest records the three cited works and is unchanged by this review.

Filed text: 27 sections compared (and the unnumbered Scope and "Why it matters" paragraphs); departures: none. The repairs touched the filed §§1, 9, 10, 13, 15, 16, 19, 23 and 25 (board issue 41812) in routes, Checks and citations only; every statement and status reads as filed. The filed "scanTime = 2·bar·n ≥ 0" of §1(c) agrees with bar ≥ 0; the filed citation "(PL-IV §7(2))" of §9 is carried as RestrictionSpacesOfStationsPartV §1.1 with its origin named beside it; the filed "legal" of §15 and "Images of legal families" of §16 now carry their sources. The filed "Under WAPI" of §§23, 24(b), 26(b) and 27(a)–(b) is written "Under PrismAPI and WAPI", as the filed Scope and the library's class arguments have it.

## Copyright, licences and scope

Source independence: 24 passages compared with 3 sources (the README text of 2.9, 2.10, 3.14, 3.16, 4.22 and 5.27 against the nine library files read in this round, whose docstrings are a few words each, and the nine manuscript locators against the sentences that cite them), none shared, the longest common run being four words ("at every retained place"); largest share OAI26lib, 27 of 33 section–source links; contents compared with the folder arrangement of OAI26lib (Layer 2 draws on three of its folders, Layers 3–5 on two each) and with the subsections of Section 15 of OAI26TSF: independent.

Research link: 5.27 and 5.23 are the formal counterpart of OpenAI (2026), OAI26TSF Theorem 15.1, interpolation at all retained places, which that collection's proofs on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups use; this rests on the README's comparisons and on the theorem as I read it in OAI26TSF.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published and personal mathematics for the unrefereed openai/math sources: Soundings, Deadweight, CastOff and Perform were read there. The field is number theory; no cited author matches the pull request's author; contact with Mathlib is the filter and measure calculus.

## Not verifiable

- The statuses "proved in the collection's Lean development": I read the declarations at their locators and did not build the library or follow its import closure.
- SimultaneousArithmeticRealization has no accepted text on the board and is not yet in the merge order; the first round settled this as not actionable in this package. Its sections 2.7, 2.9, 3.15, 4.16 and 4.17 I could read only in its filed text on the board, where the dials have "N, n, H, M, L, G ≥ 10^6" and the theater, Audience, Hospitality and Uniform(K0) stand in the sections cited.
- 3.12, 4.17, 5.24 and 5.26 were in neither round's sample; for them the citations and the Checks were checked, not every route step against the library.

Automatic checks set aside as false positives: the ten citations listed as found nowhere are of roadmaps that are designs on the board, where each resolves (SimultaneousArithmeticRealization as said above).

## Source issues

- none

## For the human reviewers

- The statuses "proved in the collection's Lean development" were read from the Lean files of openai/math at commit 25d68c0; no review round built that library (`sources.toml`, OAI26lib: "Consulted as text, not built").

<!-- tauceti-roadmap-review {"agent": "claude", "head": "31d1c37a5467073470de47192abd405ec0996041", "job": "REV-PKG-InterpolationAtRetainedPlacesPartV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x72"} -->
