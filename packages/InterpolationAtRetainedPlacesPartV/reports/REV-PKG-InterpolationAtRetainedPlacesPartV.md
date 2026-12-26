<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46654#issuecomment-8096864843 -->
Review (claude) of 6456811

Verdict: needs_changes

**Source independence:** 26 passages compared with 3 sources (the 15 sampled sections and 3 further headline sections against the library's declarations and docstrings, 8 comparison sentences against the manuscripts), none shared, the longest common run being four words ("at every retained place"); largest share OAI26lib, 27 of 33 section–source links; contents compared with the folder arrangement of OAI26lib and with Sections 8 and 15 of OAI26TSF: independent.

**Research link:** 5.27 and 5.23 are the formal counterpart of OpenAI (2026), OAI26TSF Theorem 15.1, interpolation at all retained places, which that collection's proofs on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups use; this rests on the README's comparisons and on the theorem as I read it in OAI26TSF.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published and personal mathematics for the unrefereed openai/math sources: Soundings, Deadweight, CastOff and Perform were read there. The field is number theory; no cited author matches the pull request's author; contact with Mathlib is the filter and measure calculus.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) A scenery has bar ≥ 0, not bar > 0, and the Check that charge(Fl, O^I, v) > 0 for nonempty I fails at bar = 0

   A reader takes from the Conventions (the bullet "Sceneries, productions and runs", line 33) that InterpolationAtRetainedPlacesPartII §1.2 gives every scenery "an element bar > 0", and the route of 1.1(a) (line 86) and the Check "Charge of a land against itself" of 1.1 (line 102) both use it. The supplier does not say this. InterpolationAtRetainedPlacesPartII §1.2(a) asks "0 ≤ bar and 2·bar ≤ B_I", and the library's structure agrees: the field `depth_fit : 0 ≤ bar ∧ 2 * bar ≤ dial.I.B` of `Scenery` in Amb/Scenery.lean, which is also what `scanTime_nonneg` in Amb/Marina/Crosstalk.lean uses. So bar = 0 is a scenery.

   At bar = 0 the Check is false. RestrictionSpacesOfStationsPartV §1.1 has k_A = ⌈bar²·n/log p⌉ = 0 and beat(c) = ⌈b_i·(bar·n/4)/μ_c⌉ = 0, so Fl = crates_0, and crates_0 = O^I (the Check of RestrictionSpacesOfStationsPartV §1.2: C(0, d) = O). Then charge(Fl, O^I, v) = charge(O^I, O^I, v) = 0 for every I, by 1.1(b), against "For I nonempty, charge(Fl, O^I, v) > 0". No stated result changes: 1.1(a) needs only scanTime ≥ 0, which bar ≥ 0 and n > 0 give.

   The smallest change: in the Conventions write "an element bar ≥ 0" (and, since §1.2 of Part II lists no n, say that n is the n of the scenery's dial, as the library's `Scenery.n` in Amb/Menu/Flyer.lean has it, positive by SimultaneousArithmeticRealization §2.7, which gives n ≥ 10^6); in the route of 1.1(a) write "bar ≥ 0"; and in the Check add the hypothesis bar > 0 and the case it excludes as a negative control: at bar = 0, k_A = 0, Fl = O^I and the charge is 0. On a run nothing changes, since there bar = v(R) ≥ 2 (InterpolationAtRetainedPlacesPartII §5.28).

2. **F02** (P2) The legality of the fleet and of the rafts is cited to HyperfiniteLengthCategories §4.11, which does not state that images or reductions of zones are legal

   The buoyant data of RestrictionSpacesOfStationsPartVI §1.1(b) ask that master, hot and hotPair be legal families, and 5.23 takes this from "3.15, 3.16(a)". An implementer who follows the citations cannot close it. The route of 3.16(a) (line 519) reads "Images of legal families are legal (HyperfiniteLengthCategories §4.11)". I read that section: it gives the closure rules of legality (plots under the quotation, evaluation and the action of one internal map, logic, pairing and case distinctions) and says nothing of zones or their images. The statement used is axiom (L) of HyperfiniteLengthCategoriesPartIII §2.4: "0 and + on pins, the action, len, ⊥, image, ker and × are legal". No *Needs:* line of this roadmap lists that section. In the same way 3.15 calls fleet(p) = red₂(p, axis(master)) "a legal family" with no route; the legality of red in (p, A, U) is part of the definition of reduction data in RestrictionSpacesOfStations §5.17(a), and 3.15 lists only its §5.18. The library closes both by its `legal` tactic (`legal_fleet` in Amb/Tide/Anchor.lean, `legal_raft` through `legal_lock_im` in Amb/Tide/Raft.lean), which is consistent with these being the inputs.

   The smallest change: in the route of 3.16(a) cite HyperfiniteLengthCategoriesPartIII §2.4 for the legality of the image and keep HyperfiniteLengthCategories §4.11 for the composition with the legal lock (3.13(a)); in 3.15 add one sentence naming what gives the legality of the fleet (the legality of red is RestrictionSpacesOfStations §5.17(a), that of images HyperfiniteLengthCategoriesPartIII §2.4, composed by the closure rules of HyperfiniteLengthCategories §4.11); and add these sections to the *Needs:* lines of 3.15 and 3.16, with the Dependencies sentences of Layer 3 and the supplier contracts following.

**Summary.** The package needs changes: two findings, both small to repair and both about what a supplier states. The Conventions say a scenery has `bar > 0`, while InterpolationAtRetainedPlacesPartII §1.2 and the library give `0 ≤ bar`, and a Check of 1.1 is false at `bar = 0`; and the legality of the fleet and the rafts, which the fair boat needs, is cited to a section that does not state it. Everything else I checked holds: the fifteen sampled sections agree with the library files at their locators, all 289 supplier citations resolve, `Suggested.lean` elaborates with no message, and the filed text is carried. There are five small corrections and one format note, none blocking.

## C01 — The pins pin(v, k) and pins(v, k) of 5.25(d) and 5.26(a) are written peg and pegs in InterpolationAtRetainedPlacesPartIII §3.11(c)

The Conventions list three names that Part III writes differently (plain, roof, hall) so that a reader can match the two texts. A fourth is missing: Part III §3.11(c) defines pegs(v, k) and peg(v, k) and says these are "the library's pin and pins", kept apart from the pins of a length category. Here "pin" means both (5.25(d) "pin(v, cubeKey x)", 4.17 "a pin m of R"). Add the pair to that bullet.

## C02 — "Listener" is not defined here or in InterpolationAtRetainedPlacesPartIV, and "mild" is its §4.16, not §4.15(c)

4.19(b)–(d) and 4.20 speak of listeners, mild listeners and short listeners "(InterpolationAtRetainedPlacesPartIV §4.15)" and "§4.15(c)". Part IV never uses the word: its §§4.15–4.17 speak of arrows f out of the register (twice of "readers"), and Short(f) and Mild(f) are defined in its §4.16, while §4.15(c) is the monotonicity of Tight and the difference rule. Say in 4.19(b) that a listener of a session is an arrow from its register to the string wire, and cite §4.16 for mild and short. The *Needs:* line of 4.19 already lists both sections.

## C03 — The row for fields (5) and (16) in the table of 5.23 skips the step from 0 ≤ x ≤ bar to Size x

Fields (5) and (16) of Fair are stated for 0 ≤ x ≤ bar and about the sheet v(x), while 3.15(d) and 4.20(e) are stated for Size x and axis(x). The row for field (4) names the passage (the sheet is axis(x), and Size x by InterpolationAtRetainedPlacesPartIV §2.6(d)); the library uses the same two steps for all three fields (`axis_strip` and `strip_fits` in `under` and `clears` of Amb/Lighthouse/CastOff.lean). Say so in the rows of (5) and (16).

## C04 — In 2.9 the scanner is cited to RestrictionSpacesOfStationsPartV §1.1 where the filed text cites the route of PressureLawsAndTaggedPacketsPartIV, and nothing records the move

The filed §9 (board issue 41812) gives the scanner as "(PL-IV §7(2))". RestrictionSpacesOfStationsPartV §1.1 is where the scanner and its fit are stated as a definition, and it names step 2 of the route of PressureLawsAndTaggedPacketsPartIV §3.7 as their origin, so the citation follows the text to where it is stated and I count the filed citation as carried. A reader comparing with the filed text cannot see this from 2.9. Add "(the scanners of the route of PressureLawsAndTaggedPacketsPartIV §3.7)" there, as 1.1 already says of the probe calculus, and say it in the row for §9 of the package's filed-text table.

## C05 — The last clause of the Check of 5.25 does not say which product has one factor

"At r = solo, unit = res(1) = 1 and the product has one factor" follows a sentence about Π over the chorus, which 5.25(d) states only for the big rack. If the dimension clause dim plates(v, solo).v(x) = 1·res x is meant, say that.

## N01 — The nine suppliers written without a section sign on the *Needs:* lines take the sign once they are in the roadmap repository

The Conventions explain why `InterpolationAtRetainedPlacesPartIII 5.21` and its like carry no sign. When these roadmaps have content, the port writes `§` on those lines and drops the "Citation form" bullet; one id per item with the name repeated, as now, keeps every edge.

## Questions for the author

- 2.10(a) rests on "the audience and rent identities" of InterpolationAtRetainedPlacesPartIII §4.16(a). That clause, as I read it, gives attendance(r)·par = E(r) and attendance(r)·rent = Z(r); I did not derive stopMass(stops) = count·audience and taper(stops, I)/E = count·laneFactor(I)/n from it. Which clause gives the first identity?

## Verified sound

**Elaboration.** `lake env lean` on `packages/InterpolationAtRetainedPlacesPartV/Suggested.lean`, from the content checkout: no output, no warning, exit 0. The file has one import, a module docstring and an empty namespace: no declaration, no `sorry`, no `set_option`. There is nothing for the one-tactic probe to try, and no padding.

**Headline theorems.** The Summary names four: the sounding (1.6(b)), the weight of a lock (3.14), the fair boat (5.23) and the performance (5.27(c)–(d)). The docstring names each as not statable and lists the missing carriers. I checked the reason: sceneries, runs, WAPI, PrismAPI, soundstages and Delivered occur nowhere in the pinned Tau Ceti or Mathlib, and no supplier is on main with a `Suggested.lean` that declares them. The three clauses that are statable against Mathlib (4.20(f), 4.21(d), 4.21(e)) I stated and proved separately against the pinned Mathlib, each in a few lines; they are lemmas on arbitrary filters and measures, and leaving them out of the Lean file is right.

**Library names at the pin.** `Filter.atTop`, `Filter.bind`, `Filter.map`, `Filter.eventually_bind`, `Filter.eventually_map`, `Filter.eventually_congr`, `Filter.eventually_const` (it needs `NeBot`), `Filter.atTop_neBot` (it needs `IsDirectedOrder` and `Nonempty`), `Filter.inter_mem`, `IsDirectedOrder`, `MeasureTheory.measureReal_sdiff` (s₂ ⊆ s₁, s₂ measurable, μ s₁ finite) and `Chebyshev.tendsto_theta_div_atTop` all elaborate under `#check` with the signatures the README gives. The README backticks no name of its own.

**Sources: the seeded sample.** For each of the fifteen sampled sections I opened the library files at the commit of the manifest and compared declarations with clauses.

- 1.1: Amb/Marina/Sounding.lean (`Stops`, `stopMass` as a finsum, `taper`, `Focus` with its three fields), Klaxon.lean (`Port`, `scanTime`, `quay`, `charge`, `quay_floor`, `klaxon_pull`, `klaxon_shift`, `klaxon_additive`, `klaxon_bounded`, `alarmFee`), Baffle.lean (`Baffled`), RC/Rectangle/Probe/Pays.lean (`rate`, `Pays`, `free`, `smaller`, `enlarge`, `chain`, `gratis`, `Attest`, `attest`, `Checks`, `Checks.implies`, `Checks.probe`). Each rule of 1.1(d) is one of these, with the flow laws and Probing exactly where the README has them.
- 1.2: Clarion.lean (`scope`, `cell`, `slice`, `mass`). 1.3: Baffle.lean `pay_probe` (hits at m − 1 with 0 and at m with −μ, 0 ≤ μ) and Doppler.lean `tune` (the scan at Y pays the scan at X). 1.5: Crosstalk.lean `overlap` and `compare_fee`, both with 0 ≤ w.
- 2.7: DialPrice.lean (`earshot`, `dialFee`, `fee`, `meter`, `Bonus`, `bonus_le`). 2.8: Tide/Siren.lean, Delay.lean (`delay_lo`, `delay_hi` with the two inequalities as stated), Radio/Relay.lean, Reception.lean (`Trial`, `Sees`, `val`, `audibleTapes`, `Relay.sees`, `Relay.free`). 2.11: Humming.lean, Bullhorn.lean (`audible` with the margin + 4, `horn_on`), Rigging.lean (`focus_halyard`, `focus_braces`).
- 3.13: Floodgate.lean (`lock_digit`, and `lock_meter` with OffBook omitted, as the README says of 3.13(c)). 3.15: Mast.lean, Anchor.lean (`SpanIso` and its five consequences, `sail_iso`, `anchor`, `anchors`, `aboard_fleet`).
- 4.18: Shortwave.lean (`filter` with its three axioms proved as the route says, `Access.truth`). 4.19: Snow.lean, SpectrumKey.lean, Tonal.lean, TransferColor.lean, Waveband.lean (`wave_zero` without OffBook), SignalLamp.lean (`spec`, `spec_diff`, `spec_track`), SignalFlag.lean. 4.20: MarkerBuoy.lean, DepthChart.lean, Ration.lean, Till.lean (`clears`). 4.21: Shallows.lean (`holds_widen` with the implication, `dry_widen`), ChannelBuoy.lean (`deep`, `deep_sonar`, `deep_safe`), Graves.lean (`Safe`, `safe_charge` with 2·trim + 3·err).
- 5.23: CastOff.lean `flotilla`, `fair`, `launch`; the twenty fields of `fair` are filled by exactly the declarations behind the rows of the README's table. 5.25: CurtainCall.lean and Refreshment.lean, clause by clause.
- Headlines besides: Soundings.lean `sounding`, Quayside.lean `quayside` (its proof uses only the flow laws and Probing, which bears out 1.6(c)), Deadweight.lean, Perform.lean `perform` with `[PrismAPI] [Spectrum.WAPI]` and the six hypotheses in the order of 5.27(c), Schedule.lean, Delivered.lean and Premiere.lean.

The manuscript locators: OAI26TSF Definition 8.13 on p. 173 (OAI26TSF line 8540), Section 8.3 on p. 184 (line 9139), Section 8.7 on p. 219 (line 10953), Theorem 15.1 on p. 399 (line 19906), Section 15.1.5 on p. 402 (line 20056), Definition 15.15 on p. 403 (line 20141), Section 15.2 on p. 406 (line 20276), Section 15.2.2 on p. 414 (line 20674); OAI26BSD Definition 3.42 on p. 63 (OAI26BSD line 3067). All as cited. No locator was flagged by the author as unverified.

**Adversarial pass.**

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 Check, charge(Fl, O^I, v) > 0 | bar = 0; bar = 3, n = 5, p = 2 | bar = 0: k_A = ⌈0⌉ = 0, beat = 0, Fl = crates_0 = O^I, charge = 0. bar = 3: k_A = ⌈45/0.693147⌉ = 65, index q^(65·8·beat·…) > 1, charge > 0 | false at bar = 0 | R01 |
| 1.1(d) payment rules | Pays(t, 0, 0); Pays(0, u, r) at y = 0; chain | t + y + 0 = t + y; rate(u) ≤ rate(0) + r = r, with Q(v, s, 0) = 0 from PressureLawsAndTaggedPackets §1.8; chain as `Pays.chain` | true | none |
| 1.2 | band (1, 2), k = [−1, 1]; a_b = 0 | μ_b = 1/2, mass = 1/√2 = 0.707107, product 0.353553; equality since convex sets have null boundary (PressureLawsAndTaggedPacketsPartIV §5.10(b)); a_b = 0: Λ infinite | true | none |
| 1.3(a) | m = 0, m = 1 | in ℕ, 0 − (0 − 1) = 0, cost 0; 1 − 0 = 1, cost ≤ 0.353553·μ | true | none |
| 1.5(a) | w = 0 | sums in {−2, …, 2}, log 5 = 1.609438 ≤ 3; 2e^w ≤ e^(w+1) as 2 ≤ e; (w + 1) + 2 = w + 3 | true | none |
| 1.6(b), headline | both chains; X = O^I; X = Fl | first needs 3·taper ≤ 8·taper; second 2(w + 3) − w = w + 6 ≤ w + 8; at O^I the fee is ≤ 0 and ≥ 0; at Fl it needs ent ≤ (w + 8)·taper and Focus gives (w + 2)·taper | true | none |
| 2.7 | K quadratic, a ≡ 1; p not a prime of P | 2·(1/2)·1/Z = 1/Z; all earshots 0 and Pays(0, 0, 0) is rate(y) ≤ rate(y) | true | none |
| 2.8(b) | a = 0, d = 0 | both hypotheses read 0 ≤ 0; shift by −0 is the identity; the delayed earshot is the klaxon at scanTime − a·n (`delayed`) | true | none |
| 2.9(b) | w = 0, p = 2, j = 3; w = 1, p = 2, j = 2 | 2 ≤ 3·log 2 = 2.079442; 3 > 2·log 2 = 1.386294 and −2 ≡ 2 mod 4; e² = 7.389056 > 2 | threshold separates | none |
| 2.11(b) | ω = 0, k = 6 and k = 5 | 4 ≤ 4.158883 and 1 + log 2 = 1.693147 < 4.158883; 4 > 3.465736 | margin separates | none |
| 3.13(b) | n = 5, p = 2, w = 0, j = 3 and 2 | 3·log 2 = 2.079442 ≥ 2; 2·log 2 = 1.386294 < 2 | true | none |
| 3.14, headline | X = Fl; X = O^I; the margin | vol(Fl, Fl) = 0 with lock ⊥; at O^I the lock has the dimension of the flood; rangeLog(master) + 2 ≤ n·master needs n·fold ≥ 2, and n·fold ≥ tix + fader^10 > 2 (InterpolationAtRetainedPlacesPartII §5.28) | true | none |
| 3.15(e) | f = id; f killing a nonzero pin | SpanIso(X, id, X); dim f(X) = dim X − dim ker < dim X | true | none |
| 3.15, 3.16(a) legality | the cited section against the statement used | HyperfiniteLengthCategories §4.11 has no clause on zones; HyperfiniteLengthCategoriesPartIII §2.4 (L) and RestrictionSpacesOfStations §5.17(a) have them | unsupported as cited | R02 |
| 3.16 Check, 2·bar³ | bar on a run | bar = v(R) ≥ 2, so 2·bar³ ≥ 16 is not ≈ 0 and the fleet is not ⊥ | true | none |
| 4.18(a) | the command 0; silent a and u | the whole set; the set of a + u inside both; the filter may be ⊥ | true | none |
| 4.19(a), (d) | X whole; X = 0; loud = 1 | always; exactly x = y; slacks 4 and 3 | true | none |
| 4.20(f) | proof; ι = ∅; ι = {a, b} an antichain | proved by `eventually_bind`, `eventually_congr`, `eventually_const`; atTop = ⊥ in both degenerate cases, True ⟺ False | true, both hypotheses needed | none |
| 4.21(c)–(e) | ℓ = 1/2, t = 1/10, e = 1/100; s not ringing; L′ not measurable | 0.51 − 0.28 = 0.23 = 2t + 3e; ℓ + e ≤ 2t + e ≤ 2t + 3e; outer measures 1, 1, 1 with ℓ = 1, t = e = 0 break the bound; (d) and (e) proved in Lean | true | none |
| 5.23, headline | the twenty fields against RestrictionSpacesOfStationsPartVI §1.2; germ ⊥ | every field has a row and the cited clause states it (after C03); with germ ⊥ and a nonzero pin, field (12) at Fl reads False ⟺ True | true | C03 |
| 5.25(d) | r = big; r = solo | res(Ej_12)·1·res x = unit·res x; unit = res 1 = 1 | true | C05 |
| 5.27(c), headline | s.K0 = ★(10^12) + ε; the order swapped | no real K has ★K = ★(10^12) + ε; with ∀s ∃K0 one of 10^12, 10^12 + 1 falsifies the hypothesis | ∃K0 ∀s is the content | none |

**Supplier citations.** Every cited section exists, on the open pull request that adds its roadmap (twelve suppliers) or in the accepted design on the board (the family's Parts I–IV, HyperfiniteLengthCategories and its Parts II, III and V, ObstructionToMixingPartIII). InterpolationAtRetainedPlacesPartIV's design was accepted on the board's main branch after this branch was cut; I read it there, and the merge order there places it before this roadmap. SimultaneousArithmeticRealization has three open design submissions and no accepted text; the five cited sections and clauses are the same in all three, and the earlier round's point about it was answered as not actionable here with a reason that still holds, so I do not raise it again. In the table, "read" means I read the section or the cited clause against the use; "terms found" means I searched the section for the notions this roadmap takes from it and found each.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes | terms found |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes | yes | terms found |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes | yes | terms found |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes | yes | terms found |
| 1.1 | PressureLawsAndTaggedPackets §1.8 | yes | yes | read |
| 1.1 | PressureLawsAndTaggedPackets §2.2 | yes | yes | terms found |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | terms found |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | cited clause read |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | read |
| 1.1 | ActivationOfProjectedProductsPartII §1.2 | yes | yes | terms found |
| 1.1 | RestrictionSpacesOfStationsPartIV §1.1 | yes | yes | terms found |
| 1.1 | RestrictionSpacesOfStationsPartIV §2.9 | yes | yes | terms found |
| 1.1 | RestrictionSpacesOfStationsPartV §1.1 | yes | yes | read |
| 1.1 | RestrictionSpacesOfStationsPartV §1.2 | yes | yes | read |
| 1.1 | InterpolationAtRetainedPlaces 5.16 | yes | yes | read |
| 1.1 | InterpolationAtRetainedPlacesPartII 1.2 | yes | partly | it states 0 ≤ bar, not bar > 0: R01 |
| 1.1 | SimultaneousArithmeticRealization 2.9 | yes | yes | read |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes | yes | terms found |
| 1.2 | PressureLawsAndTaggedPackets §1.2 | yes | yes | read |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | read |
| 1.3 | PressureLawsAndTaggedPackets §1.5 | yes | yes | terms found |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | yes | yes | terms found |
| 1.3 | PressureLawsAndTaggedPackets §1.8 | yes | yes | read |
| 1.3 | PressureLawsAndTaggedPackets §2.2 | yes | yes | terms found |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | terms found |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | cited clause read |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | read |
| 1.3 | RestrictionSpacesOfStationsPartIV §1.1 | yes | yes | terms found |
| 1.3 | RestrictionSpacesOfStationsPartV §1.1 | yes | yes | read |
| 1.3 | InterpolationAtRetainedPlaces 5.16 | yes | yes | read |
| 1.4 | PressureLawsAndTaggedPackets §1.5 | yes | yes | terms found |
| 1.4 | PressureLawsAndTaggedPackets §2.1 | yes | yes | terms found |
| 1.4 | PressureLawsAndTaggedPackets §2.2 | yes | yes | terms found |
| 1.4 | PressureLawsAndTaggedPackets §2.5 | yes | yes | read |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | cited clause read |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | cited clause read |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | read |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes | yes | read |
| 1.4 | ActivationOfProjectedProductsPartII §1.2 | yes | yes | terms found |
| 1.4 | InterpolationAtRetainedPlaces 2.7 | yes | yes | read |
| 1.4 | SimultaneousArithmeticRealization 2.9 | yes | yes | read |
| 1.5 | PressureLawsAndTaggedPackets §2.5 | yes | yes | read |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | cited clause read |
| 1.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes | yes | terms found |
| 1.5 | PressureLawsAndTaggedPacketsPartV §1.2 | yes | yes | cited clause read |
| 1.5 | ActivationOfProjectedProductsPartII §1.2 | yes | yes | terms found |
| 1.5 | ActivationOfProjectedProductsPartII §1.3 | yes | yes | cited clause read |
| 1.5 | InterpolationAtRetainedPlaces 2.7 | yes | yes | read |
| 1.6 | PressureLawsAndTaggedPackets §2.1 | yes | yes | terms found |
| 1.6 | PressureLawsAndTaggedPackets §2.2 | yes | yes | terms found |
| 1.6 | PressureLawsAndTaggedPackets §2.3 | yes | yes | read |
| 1.6 | PressureLawsAndTaggedPackets §2.5 | yes | yes | read |
| 1.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | cited clause read |
| 1.6 | RestrictionSpacesOfStationsPartIV §1.1 | yes | yes | terms found |
| 1.6 | RestrictionSpacesOfStationsPartV §1.1 | yes | yes | read |
| 1.6 | RestrictionSpacesOfStationsPartV §1.2 | yes | yes | read |
| 1.6 | InterpolationAtRetainedPlaces 5.16 | yes | yes | read |
| 2.7 | PressureLawsAndTaggedPackets §1.6 | yes | yes | terms found |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | cited clause read |
| 2.7 | GlobalAndLocalRegisters §2.6 | yes | yes | terms found |
| 2.7 | GlobalAndLocalRegisters §3.9 | yes | yes | terms found |
| 2.7 | GlobalAndLocalRegisters §3.10 | yes | yes | terms found |
| 2.7 | SimultaneousArithmeticRealization 2.9 | yes | yes | read |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.3 | yes | yes | terms found |
| 2.7 | InterpolationAtRetainedPlacesPartIII 5.20 | yes | yes | terms found |
| 2.7 | InterpolationAtRetainedPlacesPartIII 5.22 | yes | yes | read |
| 2.8 | PressureLawsAndTaggedPackets §1.5 | yes | yes | terms found |
| 2.8 | PressureLawsAndTaggedPackets §1.6 | yes | yes | terms found |
| 2.8 | PressureLawsAndTaggedPackets §2.2 | yes | yes | terms found |
| 2.8 | PressureLawsAndTaggedPackets §2.5 | yes | yes | read |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | cited clause read |
| 2.8 | GlobalAndLocalRegisters §3.10 | yes | yes | terms found |
| 2.8 | RestrictionSpacesOfStationsPartV §1.1 | yes | yes | read |
| 2.8 | RestrictionSpacesOfStationsPartV §1.2 | yes | yes | read |
| 2.8 | RestrictionSpacesOfStationsPartV §1.5 | yes | yes | terms found |
| 2.8 | RestrictionSpacesOfStationsPartV §2.7 | yes | yes | terms found |
| 2.8 | InterpolationAtRetainedPlaces 5.16 | yes | yes | read |
| 2.8 | InterpolationAtRetainedPlacesPartII 5.28 | yes | yes | read |
| 2.8 | InterpolationAtRetainedPlacesPartIII 5.20 | yes | yes | terms found |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes | yes | terms found |
| 2.9 | PressureLawsAndTaggedPackets §1.8 | yes | yes | read |
| 2.9 | PressureLawsAndTaggedPackets §2.2 | yes | yes | terms found |
| 2.9 | PressureLawsAndTaggedPackets §2.5 | yes | yes | read |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | cited clause read |
| 2.9 | RestrictionSpacesOfStationsPartIV §2.9 | yes | yes | terms found |
| 2.9 | RestrictionSpacesOfStationsPartV §1.1 | yes | yes | read |
| 2.9 | RestrictionSpacesOfStationsPartV §1.2 | yes | yes | read |
| 2.9 | InterpolationAtRetainedPlaces 2.7 | yes | yes | read |
| 2.9 | InterpolationAtRetainedPlaces 5.16 | yes | yes | read |
| 2.10 | PressureLawsAndTaggedPackets §2.1 | yes | yes | terms found |
| 2.10 | PressureLawsAndTaggedPackets §2.5 | yes | yes | read |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | cited clause read |
| 2.10 | SimultaneousArithmeticRealization 2.9 | yes | yes | read |
| 2.10 | InterpolationAtRetainedPlacesPartIII 4.16 | yes | yes | terms found |
| 2.10 | InterpolationAtRetainedPlacesPartIII 5.20 | yes | yes | terms found |
| 2.10 | InterpolationAtRetainedPlacesPartIII 5.22 | yes | yes | read |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | cited clause read |
| 2.11 | GlobalAndLocalRegisters §3.10 | yes | yes | terms found |
| 2.11 | GlobalAndLocalRegisters §5.13 | yes | yes | terms found |
| 2.11 | InterpolationAtRetainedPlacesPartII 3.17 | yes | yes | terms found |
| 2.11 | InterpolationAtRetainedPlacesPartII 5.28 | yes | yes | read |
| 2.11 | InterpolationAtRetainedPlacesPartIII 4.18 | yes | yes | terms found |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.20 | yes | yes | terms found |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.21 | yes | yes | terms found |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.22 | yes | yes | read |
| 2.11 | InterpolationAtRetainedPlacesPartIV 1.3 | yes | yes | terms found |
| 3.12 | GlobalAndLocalRegisters §3.10 | yes | yes | terms found |
| 3.12 | GlobalAndLocalRegisters §5.13 | yes | yes | terms found |
| 3.12 | GlobalAndLocalRegisters §5.14 | yes | yes | read |
| 3.12 | RestrictionSpacesOfStations §5.18 | yes | yes | read |
| 3.12 | HyperfiniteLengthCategories 2.5 | yes | yes | terms found |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | terms found |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | cited clause read |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.21 | yes | yes | terms found |
| 3.13 | PressureLawsAndTaggedPackets §2.1 | yes | yes | terms found |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | terms found |
| 3.13 | GlobalAndLocalRegisters §5.14 | yes | yes | read |
| 3.13 | RestrictionSpacesOfStationsPartV §1.1 | yes | yes | read |
| 3.13 | RestrictionSpacesOfStationsPartV §1.2 | yes | yes | read |
| 3.13 | RestrictionSpacesOfStationsPartV §1.6 | yes | yes | read |
| 3.13 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | terms found |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes | yes | terms found |
| 3.13 | HyperfiniteLengthCategories 4.9 | yes | yes | terms found |
| 3.13 | InterpolationAtRetainedPlacesPartII 2.15 | yes | yes | terms found |
| 3.13 | InterpolationAtRetainedPlacesPartII 5.28 | yes | yes | read |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes | yes | terms found |
| 3.14 | RestrictionSpacesOfStations §5.18 | yes | yes | read |
| 3.14 | RestrictionSpacesOfStationsPartV §1.2 | yes | yes | read |
| 3.14 | RestrictionSpacesOfStationsPartV §1.6 | yes | yes | read |
| 3.14 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | terms found |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | terms found |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | terms found |
| 3.14 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | cited clause read |
| 3.14 | InterpolationAtRetainedPlacesPartII 2.15 | yes | yes | terms found |
| 3.14 | InterpolationAtRetainedPlacesPartII 5.28 | yes | yes | read |
| 3.14 | InterpolationAtRetainedPlacesPartIII 5.22 | yes | yes | read |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | terms found |
| 3.15 | RestrictionSpacesOfStations §5.18 | yes | yes | dimensions and products; legality of red is its §5.17(a): R02 |
| 3.15 | RestrictionSpacesOfStationsPartV §1.6 | yes | yes | read |
| 3.15 | RestrictionSpacesOfStationsPartV §2.9 | yes | yes | terms found |
| 3.15 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | cited clause read |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.28 | yes | yes | read |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.33 | yes | yes | terms found |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.34 | yes | yes | terms found |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.21 | yes | yes | terms found |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.23 | yes | yes | terms found |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | read |
| 3.16 | PressureLawsAndTaggedPackets §2.1 | yes | yes | terms found |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | terms found |
| 3.16 | GlobalAndLocalRegisters §5.14 | yes | yes | read |
| 3.16 | RestrictionSpacesOfStations §2.8 | yes | yes | terms found |
| 3.16 | RestrictionSpacesOfStationsPartV §1.5 | yes | yes | terms found |
| 3.16 | RestrictionSpacesOfStationsPartV §2.7 | yes | yes | terms found |
| 3.16 | RestrictionSpacesOfStationsPartV §2.9 | yes | yes | terms found |
| 3.16 | HyperfiniteLengthCategories 4.11 | yes | no | closure rules only; images of zones are legal by HyperfiniteLengthCategoriesPartIII §2.4: R02 |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | terms found |
| 3.16 | InterpolationAtRetainedPlacesPartII 2.15 | yes | yes | terms found |
| 4.17 | GlobalAndLocalRegisters §3.9 | yes | yes | terms found |
| 4.17 | GlobalAndLocalRegisters §3.10 | yes | yes | terms found |
| 4.17 | GlobalAndLocalRegisters §5.14 | yes | yes | read |
| 4.17 | HyperfiniteLengthCategories 2.5 | yes | yes | terms found |
| 4.17 | HyperfiniteLengthCategoriesPartIII 2.5 | yes | yes | terms found |
| 4.18 | HyperfiniteLengthCategories 2.5 | yes | yes | terms found |
| 4.19 | GlobalAndLocalRegisters §5.14 | yes | yes | read |
| 4.19 | RestrictionSpacesOfStationsPartV §1.2 | yes | yes | read |
| 4.19 | RestrictionSpacesOfStationsPartV §2.7 | yes | yes | terms found |
| 4.19 | RestrictionSpacesOfStationsPartV §2.8 | yes | yes | terms found |
| 4.19 | RestrictionSpacesOfStationsPartV §2.9 | yes | yes | terms found |
| 4.19 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | terms found |
| 4.19 | HyperfiniteLengthCategories 2.5 | yes | yes | terms found |
| 4.19 | InterpolationAtRetainedPlaces 5.16 | yes | yes | read |
| 4.19 | InterpolationAtRetainedPlacesPartIV 3.13 | yes | yes | read |
| 4.19 | InterpolationAtRetainedPlacesPartIV 4.15 | yes | yes | voiced lines, Tight monotone; Mild is its §4.16: C02 |
| 4.19 | InterpolationAtRetainedPlacesPartIV 4.16 | yes | yes | read |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | terms found |
| 4.20 | GlobalAndLocalRegisters §5.14 | yes | yes | read |
| 4.20 | RestrictionSpacesOfStationsPartVI §1.1 | yes | yes | read |
| 4.20 | RestrictionSpacesOfStationsPartV §1.2 | yes | yes | read |
| 4.20 | RestrictionSpacesOfStationsPartV §2.9 | yes | yes | terms found |
| 4.20 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | terms found |
| 4.20 | InterpolationAtRetainedPlacesPartII 5.33 | yes | yes | terms found |
| 4.20 | InterpolationAtRetainedPlacesPartIV 4.16 | yes | yes | read |
| 4.20 | InterpolationAtRetainedPlacesPartIV 4.17 | yes | yes | read |
| 4.21 | RestrictionSpacesOfStations §1.6 | yes | yes | terms found |
| 4.21 | RestrictionSpacesOfStationsPartV §1.3 | yes | yes | terms found |
| 4.21 | RestrictionSpacesOfStationsPartV §1.4 | yes | yes | terms found |
| 4.21 | RestrictionSpacesOfStationsPartV §1.6 | yes | yes | read |
| 4.21 | RestrictionSpacesOfStationsPartV §3.10 | yes | yes | terms found |
| 4.21 | HyperfiniteLengthCategories 2.5 | yes | yes | terms found |
| 4.21 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | terms found |
| 4.21 | HyperfiniteLengthCategoriesPartII 4.10 | yes | yes | terms found |
| 4.21 | InterpolationAtRetainedPlacesPartIII 4.15 | yes | yes | terms found |
| 4.22 | PressureLawsAndTaggedPackets §2.1 | yes | yes | terms found |
| 4.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | terms found |
| 4.22 | RestrictionSpacesOfStationsPartV §1.2 | yes | yes | read |
| 4.22 | RestrictionSpacesOfStationsPartV §2.7 | yes | yes | terms found |
| 4.22 | RestrictionSpacesOfStationsPartV §2.8 | yes | yes | terms found |
| 4.22 | RestrictionSpacesOfStationsPartV §3.10 | yes | yes | terms found |
| 4.22 | RestrictionSpacesOfStationsPartV §3.14 | yes | yes | terms found |
| 4.22 | RestrictionSpacesOfStationsPartV §3.16 | yes | yes | terms found |
| 4.22 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | terms found |
| 4.22 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | terms found |
| 4.22 | RestrictionSpacesOfStationsPartII §3.13 | yes | yes | terms found |
| 4.22 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | terms found |
| 4.22 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | terms found |
| 4.22 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | cited clause read |
| 4.22 | InterpolationAtRetainedPlaces 3.14 | yes | yes | terms found |
| 4.22 | InterpolationAtRetainedPlaces 5.17 | yes | yes | terms found |
| 4.22 | InterpolationAtRetainedPlacesPartII 2.15 | yes | yes | terms found |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.23 | yes | yes | terms found |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | read |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.25 | yes | yes | terms found |
| 4.22 | InterpolationAtRetainedPlacesPartIV 4.17 | yes | yes | read |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | yes | yes | terms found |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | terms found |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | terms found |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | terms found |
| 5.23 | RestrictionSpacesOfStationsPartVI §1.1 | yes | yes | read |
| 5.23 | RestrictionSpacesOfStationsPartVI §1.2 | yes | yes | read |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.6 | yes | yes | cited clause read |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | cited clause read |
| 5.23 | InterpolationAtRetainedPlacesPartII 2.15 | yes | yes | terms found |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | read |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.25 | yes | yes | terms found |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.26 | yes | yes | read |
| 5.23 | InterpolationAtRetainedPlacesPartIV 2.6 | yes | yes | terms found |
| 5.23 | InterpolationAtRetainedPlacesPartIV 5.26 | yes | yes | terms found |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | yes | yes | terms found |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | terms found |
| 5.24 | RestrictionSpacesOfStationsPartVI §1.3 | yes | yes | terms found |
| 5.24 | RestrictionSpacesOfStationsPartVI §1.4 | yes | yes | terms found |
| 5.24 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | terms found |
| 5.24 | RestrictionSpacesOfStationsPartII §4.18 | yes | yes | terms found |
| 5.24 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | terms found |
| 5.24 | InterpolationAtRetainedPlacesPartII 1.1 | yes | yes | read |
| 5.24 | InterpolationAtRetainedPlacesPartII 1.9 | yes | yes | terms found |
| 5.24 | InterpolationAtRetainedPlacesPartII 2.15 | yes | yes | terms found |
| 5.24 | InterpolationAtRetainedPlacesPartII 5.32 | yes | yes | terms found |
| 5.24 | InterpolationAtRetainedPlacesPartIII 3.11 | yes | yes | read |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | read |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.25 | yes | yes | terms found |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.26 | yes | yes | read |
| 5.25 | GlobalAndLocalRegisters §5.13 | yes | yes | terms found |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.9 | yes | yes | terms found |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | terms found |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | terms found |
| 5.25 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | terms found |
| 5.25 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | terms found |
| 5.25 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | terms found |
| 5.25 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | cited clause read |
| 5.25 | InterpolationAtRetainedPlacesPartIII 2.10 | yes | yes | terms found |
| 5.25 | InterpolationAtRetainedPlacesPartIII 3.11 | yes | yes | read |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.21 | yes | yes | terms found |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | read |
| 5.26 | GlobalAndLocalRegisters §5.13 | yes | yes | terms found |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | yes | yes | terms found |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | terms found |
| 5.26 | HyperfiniteLengthCategories 2.5 | yes | yes | terms found |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.33 | yes | yes | terms found |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.34 | yes | yes | terms found |
| 5.26 | InterpolationAtRetainedPlacesPartIII 3.11 | yes | yes | read |
| 5.26 | InterpolationAtRetainedPlacesPartIII 4.19 | yes | yes | terms found |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.21 | yes | yes | terms found |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | read |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.25 | yes | yes | terms found |
| 5.27 | PressureLawsAndTaggedPackets §2.1 | yes | yes | terms found |
| 5.27 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | terms found |
| 5.27 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | terms found |
| 5.27 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | terms found |
| 5.27 | GlobalAndLocalRegisters §5.15 | yes | yes | cited clause read |
| 5.27 | RestrictionSpacesOfStationsPartVI §1.4 | yes | yes | terms found |
| 5.27 | RestrictionSpacesOfStationsPartVI §5.31 | yes | yes | terms found |
| 5.27 | ObstructionToMixingPartIII 6.21 | yes | yes | cited clause read |
| 5.27 | SimultaneousArithmeticRealization 3.15 | yes | yes | cited clause read |
| 5.27 | SimultaneousArithmeticRealization 4.16 | yes | yes | cited clause read |
| 5.27 | SimultaneousArithmeticRealization 4.17 | yes | yes | cited clause read |
| 5.27 | HyperfiniteLengthCategories 2.5 | yes | yes | terms found |
| 5.27 | HyperfiniteLengthCategoriesPartV 1.2 | yes | yes | cited clause read |
| 5.27 | InterpolationAtRetainedPlacesPartII 1.1 | yes | yes | read |
| 5.27 | InterpolationAtRetainedPlacesPartII 2.15 | yes | yes | terms found |
| 5.27 | InterpolationAtRetainedPlacesPartII 3.18 | yes | yes | terms found |
| 5.27 | InterpolationAtRetainedPlacesPartII 3.19 | yes | yes | terms found |
| 5.27 | InterpolationAtRetainedPlacesPartII 5.28 | yes | yes | read |
| 5.27 | InterpolationAtRetainedPlacesPartII 5.32 | yes | yes | terms found |
| 5.27 | InterpolationAtRetainedPlacesPartIII 3.11 | yes | yes | read |
| 5.27 | InterpolationAtRetainedPlacesPartIII 3.12 | yes | yes | read |
| 5.27 | InterpolationAtRetainedPlacesPartIII 5.26 | yes | yes | read |
| 5.27 | InterpolationAtRetainedPlacesPartIV 2.11 | yes | yes | terms found |
| 5.27 | InterpolationAtRetainedPlacesPartIV 5.26 | yes | yes | terms found |

**Dependency check.**

```
depcheck: 155 roadmaps, 825 edges, 0 problem(s)
```

No UPWARD and no CYCLE line.

**Section check.**

```
sections: 0 finding(s) against 35027739ce35 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

It read the twelve suppliers that have content pull requests at their heads.

**Duplication and ownership.** I searched the twenty-two supplier texts for radio, scanner panel, Pays, klaxon, Baffled, sonar, deep filter, Same, SpanIso and raft as objects: none states them. Scanners and their fit are RestrictionSpacesOfStationsPartV §1.1's and are cited; Fair, boats and buoyant data are RestrictionSpacesOfStationsPartVI's; Launch, Delivered, Premiere and Virtuosity are InterpolationAtRetainedPlacesPartIII's, and 5.23 and 5.27 prove them without restating. `additions.json` is empty and no supplier is changed. The overlap report lists no dropped id, no second copy and no other pull request on this roadmap.

Overlap check: read RestrictionSpacesOfStationsPartVI, RestrictionSpacesOfStationsPartV, GlobalAndLocalRegisters; shared objects are cited from their owners (Fair, boats and pixels: RestrictionSpacesOfStationsPartVI; atlases, scanners, lands and volumes: RestrictionSpacesOfStationsPartV; commands and mutes: GlobalAndLocalRegisters); nothing has two owners. RestrictionSpacesOfStationsPartIII and GlobalAndLocalRegistersPartIII, the other two on the list, I did not open; no list names a roadmap on main.

**Downstream use.**

Downstream use: the performance (5.27(c), the statement the production theorem of RestrictionToSynchronizedIntervalsPartVIII applies), 9 clauses: PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.7; WAPI → PressureLawsAndTaggedPackets §2.1; goal → ObstructionToMixingPartIII 6.21(d); Audience → SimultaneousArithmeticRealization 3.15(e); Hospitality → SimultaneousArithmeticRealization 4.16(a); some K0 ≥ 10^12 with Uniform(K0) → SimultaneousArithmeticRealization 4.17(a); Ready → HyperfiniteLengthCategoriesPartV 1.2(d); a delivery → GlobalAndLocalRegisters §5.15(d); Delivered → InterpolationAtRetainedPlacesPartIII 3.11(f). Not statable at the pins; the library's `perform` has exactly these binders.

Downstream use: Fair of the boat of a coloured printing (5.23(a), the hypothesis of the headline of RestrictionSpacesOfStationsPartVI), 8 clauses: run → InterpolationAtRetainedPlacesPartIII 5.21; OffBook → InterpolationAtRetainedPlacesPartII 5.28; Starry → InterpolationAtRetainedPlacesPartIII 5.24(b); provisions → InterpolationAtRetainedPlacesPartII 2.15; coloured printing → InterpolationAtRetainedPlacesPartIII 5.25(b); boat(t, k) → InterpolationAtRetainedPlacesPartIII 5.26(a); buoyant data (fleet, raft, raft₂, their legality, deep) → 3.15, 3.16, 4.21, with the legality resting on the citation of R02; Fair → RestrictionSpacesOfStationsPartVI §1.2. The types fit: rafts are indexed by lands on the lanes and by grounds, and deep(p, o) is a filter on the pixels of the chassis, as §1.1(b) there asks.

**Completeness and form.** Each of the 27 sections has its hypotheses, a status, a locator and a *Needs:* line; each layer has Examples and Dependencies. The layers are the roadmap's own: Layer 2 draws on the library's folders Marina, Tide and Radio, Layer 3 on Marina and Tide, Layer 4 on Radio and Lighthouse, Layer 5 on Lighthouse and Foyer, and the order is the one the *Needs:* lines force (each layer needs the one before). No LaTeX, no pull-request number, no process word, no machine path. `metadata.toml` has `topic = "math.NT"` and `core = true`. The manifest records the three cited works, with no local path.

Filed text: 27 numbered sections and the 6 unnumbered paragraphs compared; departures: none. Every filed statement is carried with its status. The clauses 1.6(c), 3.15(e), 4.20(f), 4.21(d)–(e), 5.23(c) and 5.27(d) are additions beside the filed statements, and I checked each (4.20(f), 4.21(d)–(e) in Lean; 1.6(c) against the proof of `quayside`). The filed "Under WAPI" of §§23, 24(b), 26(b) and 27(a)–(b) is written "Under PrismAPI and WAPI", as the filed Notation and the library's `variable [PrismAPI] [Spectrum.WAPI]` have it. The one moved citation is C04.

## Copyright, licences and scope

Source independence: 26 passages compared with 3 sources (the 15 sampled sections and 3 further headline sections against the library's declarations and docstrings, 8 comparison sentences against the manuscripts), none shared, the longest common run being four words ("at every retained place"); largest share OAI26lib, 27 of 33 section–source links; contents compared with the folder arrangement of OAI26lib and with Sections 8 and 15 of OAI26TSF: independent.

Research link: 5.27 and 5.23 are the formal counterpart of OpenAI (2026), OAI26TSF Theorem 15.1, interpolation at all retained places, which that collection's proofs on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups use; this rests on the README's comparisons and on the theorem as I read it in OAI26TSF.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published and personal mathematics for the unrefereed openai/math sources: Soundings, Deadweight, CastOff and Perform were read there. The field is number theory; no cited author matches the pull request's author; contact with Mathlib is the filter and measure calculus.

## Not verifiable

- The statuses "proved in the collection's Lean development": I read the declarations at their locators and did not build the library or follow its import closure.
- 3.12, 3.14, 3.16, 4.17, 4.22, 5.24 and 5.26 were outside the sample; for them I checked the citations and the Checks, and for 3.14 and 3.16 the signatures in Deadweight.lean and Raft.lean, not every route step.
- SimultaneousArithmeticRealization has no accepted text; its five cited sections were read in the three open design submissions, which agree on them.

Automatic checks set aside as false positives: the ten citations listed as found nowhere are of roadmaps that are designs on the board, where I resolved each.

## Source issues

- none

## For the human reviewers

- The statuses "proved in the collection's Lean development" were read from the Lean files of openai/math at commit 25d68c0; no review round built that library (`sources.toml`, OAI26lib: "Consulted as text, not built").

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6456811794a755f53f965ef7c85b95d1b94aec44", "job": "REV-PKG-InterpolationAtRetainedPlacesPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x70"} -->
