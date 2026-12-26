<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45734#issuecomment-8079458603 -->
Review (claude) of b0a9fcd

Verdict: accepted

**Source independence:** 10 passages compared with 2 sources, none shared beyond five forced words; largest share OAI26lib, 24 of 35 locators; contents compared with OAI26lib (its files under EllipticRank/Gate) and with Section 9 of OAI26TSF: independent, the order being the one the Needs lines force.

**Research link:** The headline is the formal counterpart of Theorem 9.27 of OpenAI, "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (2026), which Proposition 3.43 of OpenAI, "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q" (2026) uses; both unrefereed preprints. Rests on the README's comparison section and on the two texts, read at those places.

**Scope:** in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI mathematics collection): it meets the tests of published mathematics, personal mathematics and importance for this roadmap, whose headlines are `audience` and `fullAudience` of that collection's Lean (Gate/Curtain.lean, Gate/Audience.lean, read). Field: mathematics (entropy inequalities and a feasibility theorem in a number-theory programme). No refereed source; no author match with the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted, with one small correction and no format note; nothing blocks. The two repairs of the last round (the count in (D4) and the page range of the passage "One repetition count for all optimizers") are made and correct, and the fifteen sampled sections agree with the formal library at their locators, eight of whose files the earlier round had not read line by line. The earlier finding on the parent roadmap SimultaneousArithmeticRealization was answered "not actionable in this package"; I rechecked the reason, it is right on the facts, and by the rule on settled findings I do not raise it again. The 23 citations of the parent are still unverifiable, though, and the human reviewers should read the first bullet of the last section before this part is merged.

## Earlier findings, one by one

**F01 (P1, the parent roadmap has no text): answered "not actionable in this package"; the reason holds, so the finding is settled.** The reason given is that SimultaneousArithmeticRealization has no accepted text and no place in the merge order, that admitting it is a decision of the board, and that stating its objects here would plan it a second time. I checked each fact again at the present heads: the content repository's main branch has no folder of that name; the list of open roadmap pull requests has Parts II, III and IV and not the parent; the merge order has Parts II–V (lines 618 and 623–625) and no line for the parent; `packages/SimultaneousArithmeticRealization/` holds a filed text, a triage and two design reviews, and no README. Scripts, houses, casts, bookings and Audience are filed for the parent (the filed text of this part cites them as "Part I §§12–15"), so writing them here would re-plan it, which the principles forbid. The reason is therefore not wrong, and I do not re-raise the finding. What it leaves open is recorded as C01, under "Not verifiable" and for the human reviewers.

**C01 (the count in (D4)): repaired.** The Conventions now read "2M/s ≤ M² ≤ 1/ε, as 1/s ≤ M^(1/1000) and M ≥ 10^6; so the slots of Pair(r), 2·#slots·#D ≤ 2M/s in number, are at most 1/ε". Recomputed below.

**N01 (page range): repaired.** Item 9 of "Comparison with the manuscripts", the locator line of 3.15, the OAI26TSF entry of References and the manifest all read "(pp. 270–271)". The heading stands after the running head of p. 270 (OAI26TSF line 13491) and the bound of |S| by M^5 after that of p. 271 (line 13513).

The repaired patterns elsewhere: every other count that feeds a "≤ 1/ε" (2.8: #(stock slots) ≤ M ≤ 1/ε; 2.9(c): 2·#D ≤ 2/s ≤ 1/ε; 2.11: at most M stock slots and at most M² pairs of a label and a slot) carries its factor; every other page locator of OAI26TSF names a single page on which the whole cited matter stands (table below).

## C01 — The 23 pointers to sections of SimultaneousArithmeticRealization lead to a text that is not there yet, and stand only in the Dependencies paragraphs

A reader who follows "SimultaneousArithmeticRealization §3.15(c)" from 5.24(b), or §2.7 from the Scales, finds no roadmap of that name on main or among the open roadmaps, and the Conventions bullet "Needs lines and Dependencies" keeps these sections off the Needs lines, so nothing mechanical will notice when the parent arrives with other numbers. This is the residue of the settled finding and asks nothing of this package now. When the parent has an accepted text placed before SimultaneousArithmeticRealizationPartII in the merge order, the port should compare the cited ids (1.1, 1.2, 1.6, 2.7–2.11, 3.12–3.15, 4.16, 4.17) with that text, write the 23 ids of the Dependencies paragraphs on the fourteen Needs lines with their signs (`SimultaneousArithmeticRealization §§3.12, 3.13 and 3.15` on 3.13, and so on), and drop the first two sentences of that Conventions bullet.

## Verified sound

**Elaboration.** `lake env lean` on `packages/SimultaneousArithmeticRealizationPartV/Suggested.lean`, run from the content checkout: exit 0 and no output (no `sorry` warning, since the file declares nothing). The one import, `Mathlib.Basic.Real.Basic`, exists at the pinned Mathlib. No `set_option`, no sorry'd data, no declaration; so the `#check` comparison and the one-tactic probe have nothing to run on and nothing is padding.

**Headline theorems.** Four in the Summary: the realization theorem (5.24(c), (e)), ready expeditions have contracts (5.24(d)), absorption (1.6(c) with 1.7(c)), readiness (4.20). None is stated in Lean; the module docstring names each with the carriers it lacks. The reason holds at the pins: neither pinned library declares a structure named Theater, Hinge, Expedition or Palette (searched both trees), and every roadmap that owns a carrier is an open roadmap or the parent, none importable. The README attributes no backticked name to this roadmap. The three Mathlib names exist at the pin: `convexHull_mono` (`Mathlib/Analysis/Convex/Hull.lean`), `ZMod.valMinAbs` (`Mathlib/Data/ZMod/ValMinAbs.lean`), `Finset.expect` (`Mathlib/Algebra/BigOperators/Expect.lean`).

**Sources: the seeded sample.** Read in the formal library at commit 25d68c0, each file whole. Eight of these files the earlier round had not read line by line (Turn, Poster, Wind, Stable, Bridge/Timer, Tag/Print, Tag/Pass, Encore/Soloist), and it records no reading of Run.

- 1.1: GT/Hinge/Triad.lean. Hinge = two seats, a motor, three inequalities of roots, a Boolean sign; z = y + pm(go x); gain = H(z) − e; `gain_nn` by data processing with the zero homomorphism at the right seat; `Pile.Steady.mono` and `.full` are (b), (c). GT/Hinge/Turn.lean: `Pile.Steady.rate` is (d), with the three roots pairwise distinct and in the root set.
- 1.3: GT/Hinge/Poster.lean: `sum_ht` gives ht + ht (a); `triple` and `rolls` are (b); `center` = gas@(−1) + pair, `center_good`, `center_H` are (c). GT/Hinge/Wind.lean: `arm` = 2/v; `moved` has the hypothesis c ≤ l(1 − q) + d·q for every stroke, which is (d); `head` uses it at (l, c, d) = (0, 1, arm) and is (e); `tail` bids −2e − fuel, the step of (g); `previous` is the rise inequality of (h) with arm·q ≤ 4 and rise(prev)·q ≤ 1; `spin` is (i). GT/Hinge/Open.lean as in the earlier round ((f), (g), (h)).
- 1.4: GT/Hinge/Loot.lean. The four fields of Loot are the four clauses, the fee clause with H₀ on R_h ∪ R and an arbitrary map k; `collect` is the statement.
- 1.5: GT/Bridge/Timer.lean: `Screen.time` is (a), with root(y) off the screen, u ⊆ s disjoint from {root y} ∪ roots W, n live at the clean start of u, and the term −Σ_j e(pile_j). GT/Hinge/Stable.lean: `fog_price` is (b); `fog_steady` is the first bound of (c) (disjoint screens, the motor's root in s and off both, #I·δ); `screened` the second, with root(y) off both screens and distinct from root(f). GT/Hinge/Winner.lean: `test_low` is (d), with 2·ask + #I·δ + s^8·vol(dst) and the opposite sign in the call of `screened`.
- 1.7: GT/Hinge/Flat.lean. `launch` is (a) with 2·(vol/N) and vol ≤ H²; `display_sum` is (b); `Steady.flat` is (c).
- 2.8: GT/Tag/Print.lean. `fog` = ε^10000·D/Z (pagefee) and `mist` = ε^100000·D/Z (dyefee); `Marked` and `Manuscript` as defined; `publish` takes an estate under WAPI, k ≤ 2, E(s) = k·E(r), w ≤ N^10, liveness and the manuscript, and gives a pile with Marked, k·ht ≤ Σ ht and H ≤ k·e + ε^16.
- 2.9: GT/Tag/Ink.lean. Ink = ceiling w ≤ N^10, clearness of the `valMinAbs` representatives, liveness; `Marked.ink` takes an estate under WAPI; `Ink.draft` omits WAPI and has fee 0; `Ink.dye` gives trim m + 2ε, side e^(w + N/2), fee `mist`.
- 2.12: GT/Tag/Pass.lean. `ceiling` = room(b + ε^16); `print` is (a) at the clean frame of the hinge, under WAPI, PrismAPI and an estate, with trim(prev) + 2ε ≤ trim and N/2 ≤ N^6 in the side; `steady` takes Rolling, an initial supply and a top entry, publishes at k = 2 on the doubled shard, uses protection with ε^8 and closes with `spin`: dust^64.
- 3.13: GT/Cash/Company.lean. The four cases of the supplier, the cast with score = award; `honors` without Rolling; `quality` and `meets` under Rolling with M_I^4 and the score bound.
- 3.14: GT/Run.lean. `nil_steady` at vol ≤ M_I; `House.rolling` = ⟨the estate's traffic, the cap⟩ after `variable [WAPI]`; `origin` (dust^64, under PrismAPI), `winner` (scope H², dust^8), `social`, `Play.steady` at plain keys (dust).
- 3.16: GT/Cash/Direct.lean. The hypothesis is agreement on queries of at most M_I^5 plain slots; `fog_small` bounds the context of a demand; `direct` concludes.
- 4.17: GT/Trip/Lineup.lean. `horn` = seat 0; `fix`; `duplex`; `trip` with leak and raw = the station of the cast's packet; `issue_typed`, `issue_perm` (permutations fixing y), `issue_raw`, `issue_fee` (|d − e|·leak), `issue_live` are (a)–(e).
- 4.20: GT/Trip/Ready.lean. Sixteen fields in the order of the sixteen clauses; `issue_price` from `issue_fee` at (d, 0) with s^5 ≤ dust; `issue_leak` at (0, −1); the house enters through `atSpace`, `absorb` and the payment.
- 5.22: GT/Encore/Soloist.lean. Chorus has the three clauses stated (horn live; rate(pump) ≤ H(horn) + H·leak; for contexts of marks of size ≤ M_I^5, rosters off the frame's roots and every map f, the lyric entropy equals the spectator entropy of f∘line); `chorus` gives a chorus from any quote, by the rebate.
- 5.23: GT/Encore/Stage.lean (`rate`, `sealed`, `graph` at s, `active` at tol·vol S + s) and GT/Encore/End.lean (`echo` with 6·s^5 and err; `quiet` with err = s; `voice` under WAPI and PrismAPI with a house, keeps and keepsSlot through the posters and the seals).

In the manuscripts, by printed page (running heads read in the text): OAI26TSF Definition 5.24 p. 80; Theorem 9.6 p. 228; Lemma 9.7 p. 231; Theorem 9.9 p. 238; Theorem 9.27 p. 260 with e_99 ≤ n ≤ e_101, M = exp(d^0.001), 1 ≤ g ≤ 10·log d, at most M places of total weight at most e_14, all on that page; Definitions 9.29 (e_22 bits) and 9.30, the passage on a linear image with v·n^(−0.8) and the opening of Section 9.5, all p. 262; "One repetition count for all optimizers" pp. 270–271. OAI26BSD Proposition 3.43 "Uniformity in the coefficient field" is where the README says. The author flagged no locator as unverified.

**Adversarial pass.** Values computed this round. For the sections outside this table the earlier round's rows with computed values stand (1.2 through 5.24(a); their text is unchanged).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| (D4), repaired | M = 10^6 with 1/s = M^(0.001) ≈ 1.014; general M | 2M/s ≈ 2.03·10^6 ≤ 10^12 = M²; in general M²/(2M/s) ≥ M^0.999/2 ≥ 1; M² ≤ M^10000 ≤ 1/ε | holds | none |
| (D4), pairs of a label and a slot | M labels, M slots | M·M = M² ≤ 1/ε | holds | none |
| 2.9(c), lanes | #D = 1/s | 2/s ≤ 1/ε as ε ≤ s^(10^6) and s ≤ 1/2 | holds | none |
| 1.1(a), (c) | null pile; e = vol(a) | 0 ≤ H(z) − 0 ≤ s^8·vol(a); H(z) ≤ vol(a) = e so gain ≤ 0, and ≥ 0 by (a) | hold | none |
| 1.3(d) at the two depths used | (0, 1, arm); (−1, −1, −1) | 1 ≤ arm·q = 2q/v ≥ 2 − 2s^10; −1 ≤ −(1 − q) − q = −1 | hold | none |
| 1.3(h) rise inequality | N = 10^6, i = 1; wrong ramp 5i | 10^7(1 − q) − arm·q ≥ 10^7 − 1 − 4 = rise(1); with 5i: 5 ≤ 0 − arm·q fails | holds; wrong ramp excluded | none |
| 1.4 Check | e(p) = vol(a) | 2·vol(a) ≤ e(q) ≤ vol(a × a) = 2·vol(a) | holds | none |
| 1.5(a), (c) | n = 0; I empty | (a): H ≤ ask + Σe − Σe, an equality; (c): 0 ≤ 0 and H(x_y∘test) ≤ ask | hold | none |
| 1.5(d) | signs | 1.2(b) moves σ·T from z to the noise as −σ·T; (c) is then used at −σ, as `test_low` does | consistent | none |
| 1.6(c) noise arithmetic | #I = vol = H², H = 10^6 | H^(−62) + H^(−79998) ≤ 2·10^(−372) ≤ 10^(−288) = dust^48 | holds | none |
| 1.7(c) constants | dust = 10^(−6), N = G^10000 | 2·dust^8 = 2·10^(−48) ≤ 10^(−24); 2/N ≤ 1/G^100 as G^9900 ≥ 2 | holds | none |
| 2.8 page count | #slots = 1/ε, n = 1, W = ε^101, λ = 2 | 2·ε^(−1)·ε^10000·ε^(−101) = 2·ε^9898 ≤ ε^16; at the scale ε^100: 2·ε^(−2) | holds; wrong fee excluded | none |
| 2.9 Check | ℤ/4 | representatives 0, 1, 2, −1 in (−2, 2] | holds | none |
| 2.12(b) | gain arithmetic | (2/ε²)(2ε^8 + ε^16) = 4ε^6 + 2ε^14 ≤ 5ε^6 ≤ 5·H^(−6·10^10) ≤ H^(−64) | holds | none |
| 2.12 Check on the knob | room(b, i) = N^10/4 + i·N^8 + b; b′ = b and b′ = b + ε^16 | need 1 + e^(N^6 − N^8) ≤ e^(b′ − b): false at b′ = b; at ε^16 it asks N^8 − N^6 ≥ 16·log(1/ε), true as N ≥ (log(1/ε))^10000 | holds | none |
| 3.13(c) | mask(u); win(j); M_I ≥ G^64 | cost ≤ G^4 + 1/N ≤ M_I^4; vol Pair ≤ G³ ≤ M_I; |award| ≤ M_I³ ≤ M_I^5 | holds | none |
| 3.14(a), (f) | vol = M_I; mask(none) | s^8·M_I ≤ H^(−80000)·H ≤ 1/H; the pile at mask(none) is full, so steady at 0 ≤ dust | hold | none |
| 3.16 slot count | M_I = 2; M_I = 10^6 | 3 ≤ 32; 10^6 + 1 ≤ 10^30 | holds | none |
| 4.17(d) | d = d′; (0, −1) | fee 0; fee leak | hold | none |
| 4.20 (13), (14) | |d| = 1 | leak = H·ε·s^20 ≤ H^(1 − 10^10 − 200000) ≤ 1/H; (14) is 4.17(d) at (0, −1) | holds | none |
| 4.20(b) against (a) | the four hypotheses from a house | 3.14(b) Rolling, 3.14(e) Social, 3.14(f) steadiness, the house's inequality at space(r) | (a) follows from (b) | none |
| 5.22 Check | start{y}, G = 0 | p(y@(−1)) = −e(y) ≤ −e(y) + H·leak; e(y) ≤ H(horn) + H·leak with H(horn) = e(y) | holds | none |
| 5.23 error budget | s = 10^(−6) | s² + 6s^5 = 10^(−12) + 6·10^(−30) ≤ 10^(−6); ε^16 + 6s^5 ≤ s | holds | none |
| 5.24(a) | E′ = E; E(m′) = ∅ | identity; convexHull(∅) = ∅, so no contract to enlarge | holds | none |
| 5.24(c), (e) | a script without a house | hypothesis empty, nothing asserted; with a house the chain 3.15, 3.13, 4.20(a), wallet bank, inventory theorem, (a) | not vacuous: names scripts, houses, bookings | none |
| 5.24(d) | arbitrary environment and palette | wallet bank of a ready expedition (SimultaneousFeasibilityOfPricesPartIV §5.20), then the inventory theorem (SimultaneousFeasibilityOfPricesPartII §5.17(e)) | composition of two cited statements | none |

**Downstream use.**

- Downstream use: the realization theorem 5.24(c) and (e) (the filed headline, and the hypothesis Audience of the consumers the README names), 7 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.7, both discharged by its §§3.8 and 4.9(d); script → SimultaneousArithmeticRealization §3.12(d), no text to open (settled F01); house → SimultaneousArithmeticRealization §3.15(d), no text to open (settled F01), its ingredients at PressureLawsAndTaggedPacketsPartIV §2.2 and ActivationOfProjectedProductsPartII §4.15(c); booking with cast, Quality, Meets, Direct, Voice → SimultaneousArithmeticRealization §§3.13–3.15, no text to open (settled F01); contract → SimultaneousFeasibilityOfPrices §1.7(h); the proof → 3.13, 3.14, 3.15, 4.20, 5.21–5.23, SimultaneousFeasibilityOfPricesPartIV §5.20 and SimultaneousFeasibilityOfPricesPartII §5.17(e).
- Downstream use: ready expeditions have contracts, 5.24(d), 6 clauses: environment → ActivationOfProjectedProducts §1.1; palette → SimultaneousFeasibilityOfPrices §1.6; expedition → SimultaneousFeasibilityOfPricesPartIII §2.5; ready → its §2.6; extra laws → its §2.7; contract → SimultaneousFeasibilityOfPrices §1.7(h).
- In Lean neither can be written: no file at the pins or on main declares any of these carriers, as the module docstring says.

**Duplication audit.** Searched the roadmaps on main and the open roadmaps by object: "steady at dust", "hinge of a pile", duo decks and choruses match nowhere; "trip of a play" and "ready expedition" match only consumer sentences of SimultaneousFeasibilityOfPricesPartII, PartIII and PartIV and of SimultaneousArithmeticRealizationPartIV, each naming this part as the owner. The overlap report lists no shared roadmap, no dropped id, no second copy and no second adder.

Overlap check: read SimultaneousArithmeticRealizationPartIV, SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV; nothing shared.

**Supplier order.** The dependency check:

```
depcheck: 138 roadmaps, 691 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The section check read the thirteen suppliers that are open roadmaps at their heads and reports

```
sections: 0 finding(s) against d72692a4c207 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

It does not read the parent's citations (C01). The suppliers' heads are those at which the earlier round read the 160 citations of the Needs lines, so its table stands; `additions.json` is empty and the package adds nothing to another roadmap. The citations of the passages the repair touched:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions (D4) | SimultaneousArithmeticRealization §1.1 | no text to open | not checkable | settled F01; C01 |
| Conventions (D4) | SimultaneousArithmeticRealization §2.7 | no text to open | not checkable | settled F01; the dial facts used agree with the earlier round's reading of the library's dial |
| Conventions (D4) | SimultaneousArithmeticRealization §2.8 | no text to open | not checkable | settled F01; C01 |
| 3.15 | SimultaneousArithmeticRealizationPartIV §3.11 | "Mask supplies and plays" | yes | (c) a mask supply from initial supplies and full piles of height 0, (d) a play from it, both under WAPI and Rolling(t) |
| 3.15 | SimultaneousArithmeticRealizationPartIV §4.13 | "Players, matched tracks, runs, screens and pages" | yes | (b) the fountain has e = vol(a) and ht = 0 |
| 3.15 | SimultaneousArithmeticRealizationPartIII §3.16 | "Pools and the initial stock" | yes | (b) under WAPI and PrismAPI a house gives every item an initial supply |
| 3.15 | PressureLawsAndTaggedPackets §2.1 | "The world rules" | yes | heading resolved at its head; the instance WAPI |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | "Witt prisms" | yes | heading resolved at its head; the instance PrismAPI |

**Completeness and form.** Every section has its hypotheses, a status, a locator and a Needs line; every layer its Dependencies. The Checks of the sampled sections were recomputed (table) and each separates a wrong variant (arm = 1/v, an increasing ramp, the fee scale ε^100, the knob left at b). No machine path, pull-request number, date, LaTeX delimiter or `lemma` in the README or the Lean file. `metadata.toml` has `topic = "math.NT"` and `core = true`. The manifest records the three works cited, and its locator for OAI26TSF carries the repaired page range. The roadmaps named as consumers or end goals are named as planned where they are neither on main nor open (InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervalsPartVIII); TateShafarevichFiniteness is on main.

**Organisation.** Five layers named by their mathematics; the order of the sections is the family's numbering §§1–24, which the filed text fixes and the other parts cite, and which the Needs lines force except at 1.7 and 3.16.

**Copyright.** Wording compared at ten places with two sources: the docstrings of `bend`, `Screen.time`, `screened`, `publish`, `print`, `Chorus` and `head` in OAI26lib against 1.2, 1.5, 2.8, 2.12, 5.22 and 1.3, and OAI26TSF Theorem 9.27, Definition 9.29 and the passage on a linear image against the comparison section. The longest shared run is five words ("the hypotheses of Theorem 9.9"), forced by the citation. Arrangement and reuse as found in the earlier round: the sections follow groups of the library's files in the order the dependencies force, the layers cut across its folders, no table or list is taken over, and the Lean file declares nothing.

Source independence: 10 passages compared with 2 sources, none shared beyond five forced words; largest share OAI26lib, 24 of 35 locators; contents compared with OAI26lib (its files under EllipticRank/Gate) and with Section 9 of OAI26TSF: independent, the order being the one the Needs lines force.

Research link: The headline is the formal counterpart of Theorem 9.27 of OpenAI, "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (2026), which Proposition 3.43 of OpenAI, "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q" (2026) uses; both unrefereed preprints. Rests on the README's comparison section and on the two texts, read at those places.

Scope: in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI mathematics collection): it meets the tests of published mathematics, personal mathematics and importance for this roadmap, whose headlines are `audience` and `fullAudience` of that collection's Lean (Gate/Curtain.lean, Gate/Audience.lean, read). Field: mathematics (entropy inequalities and a feasibility theorem in a number-theory programme). No refereed source; no author match with the pull request's author.

Filed text: 32 sections compared (the Scope paragraph, §§13–25 and "Why it matters" of board issue 41551 reread in full this round; the rest on the earlier round's comparison, their text untouched by the repair); departures: none. The end goal filed in "Why it matters" (the three results and their roadmaps) opens the Summary. The filed citations of the parent ("Part I §…") are carried as filed, to the parent by name; the filed route of §14(b) is followed, as the earlier round recorded, to PressureLawsAndTaggedPacketsPartIV §2.3(a), where traffic from an estate is stated.

## Not verifiable

- The 23 citations of SimultaneousArithmeticRealization and every sentence that says what its sections state (the dial's inequalities, theaters, scripts, casts, Quality, Meets, Direct, Voice, bookings, houses, Audience): there is no roadmap text to open. I could compare them only with the parent's filed text and with the formal library.
- The supplier statements behind the Needs lines other than those of 3.15 were not reread this round; the suppliers' heads are unchanged and the earlier round's table of 160 citations is relied on, 53 of whose rows were resolved by heading and subject only.
- The library files GT/Hinge/Toll.lean, GT/Tag/Seal.lean, GT/Tag/Poster.lean, GT/Trip/Steady.lean, GT/Trip/Cash.lean, GT/Trip/Direct.lean, GT/Curtain.lean and GT/Audience.lean were not reread this round (their sections are outside this round's sample; the earlier round read all but Tag/Poster).

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- SimultaneousArithmeticRealization, which owns every carrier of the headline, has no roadmap text: its board folder holds a filed text and two design reviews asking for changes; the merge order has no line for it. This part's 23 citations of it cannot be checked before it exists.
- The sections of the README correspond to groups of files of the formal library openai/math (Apache-2.0) in its import order, by the filed numbering §§1–24; the wording is the roadmap's own and the Lean file declares nothing.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b0a9fcd53af542fca420590ad6d70d1373f597d8", "job": "REV-PKG-SimultaneousArithmeticRealizationPartV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
