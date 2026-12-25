# Design report: SimultaneousArithmeticRealizationPartV

Deliverables: packages/SimultaneousArithmeticRealizationPartV/design/README.md (904 lines), packages/SimultaneousArithmeticRealizationPartV/design/plan.json (24 targets, ids equal to the README sections, `gaps` empty), packages/SimultaneousArithmeticRealizationPartV/sources.toml (`cited_for` mapped to the README ids; `sources check`: 0 problems).

## What the design covers

A `part-ii` on SimultaneousArithmeticRealization, Part V of five, which proves the family's headline. Five layers, in the filed order, which the dependencies force; minor id = filed § number (the family's scheme; SimultaneousArithmeticRealizationPartIV's accepted design already names this part's sections 1.1–1.7, 3.13–3.15, 4.18–4.20, 5.21–5.24 in that scheme):

- Layer 1, absorption at piles: 1.1 hinges, gain, Steady; 1.2 bending; 1.3 the centre of a hinge, credit and open frame, bounds (a)–(i); 1.4 loot; 1.5 duo decks and test entropy against screens (screens recalled from SimultaneousArithmeticRealizationPartIV §4.13(e), not redefined); 1.6 lifted ask, squeeze, near-winners steady; 1.7 steady piles flat.
- Layer 2, tags of mask entries: 2.8 Marked, Manuscript, publishing; 2.9 Ink, Draft; 2.10 seals, posters, glyphs; 2.11 posters from slot and table plays; 2.12 mask entries steady.
- Layer 3, plays and casts: 3.13 supplier and cast (Quality, Meets); 3.14 steadiness from a house, with new 3.14(g); 3.15 a play exists; 3.16 winner bounds from plain agreement.
- Layer 4, the trip: 4.17 horn, fix, duplex, issue, trip; 4.18 absorption (new (b)); 4.19 payment (new (d)); 4.20 readiness (new (b)).
- Layer 5: 5.21 plain prices from quotes; 5.22 choruses; 5.23 voices; 5.24 the realization theorem, with new 5.24(d) (ready expeditions have contracts) and 5.24(e) (WAPI and PrismAPI discharged).
- A closing "Comparison with the manuscripts" (filed §25), no target.

Headline 5.24(c) under WAPI and PrismAPI, as filed; 5.24(e) unconditional in WAPI and PrismAPI. No statement concerns a curve, a height, an L-function or a count of primes; hosts and uniform fees are named in Scope only and composed with nothing (the triage's G7/G8, Part I's stance).

### Supplier forms

- Signed (`§`), roadmaps in open pull requests whose heads the section check reads: PressureLawsAndTaggedPackets (#7656), PressureLawsAndTaggedPacketsPartIII (#8415), PressureLawsAndTaggedPacketsPartIV (#8422), PressureLawsAndTaggedPacketsPartV (#8425), SimultaneousFeasibilityOfPricesPartII (#8496); ActivationOfProjectedProductsPartV (#8490) in prose only.
- Bare (`Name id`, the name before every id) on every *Needs:* line and Dependencies paragraph, signed in prose: SimultaneousArithmeticRealization, its Parts II, III and IV, SimultaneousFeasibilityOfPrices, its Parts III and IV, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII. These are board designs only (Parts II and IV of this family and SFP III/IV are accepted and in the merge order; the others are designs on board branches). Probe (scratch copy): adding one signed `SimultaneousArithmeticRealizationPartIV §4.13` and a bogus `PressureLawsAndTaggedPacketsPartIV §9.99` to the Needs line of 2.12 gave 45 UNRESOLVED lines — every bare SimultaneousArithmeticRealizationPartIV id of the README ("no roadmap has that name") plus the bogus id ("not in the README"). So the check reads these lines, and the bare form is the only form it accepts for a board-only supplier until that supplier has a pull request.
- Supplier texts read: SimultaneousArithmeticRealization at local branch chris-x65/DESIGN-SimultaneousArithmeticRealization (adb5d6e); SimultaneousArithmeticRealizationPartII and PartIV, SimultaneousFeasibilityOfPricesPartIII and PartIV in the board packages (design/README.md); SimultaneousArithmeticRealizationPartIII at fork/chris-x23/DESIGN-…PartIII (1063d8b); SimultaneousFeasibilityOfPrices at chris-x65/FIX-DESIGN-SimultaneousFeasibilityOfPrices_r3 (ccc271d); ActivationOfProjectedProducts at fork/chris-x64/DESIGN-… (103f10e); ActivationOfProjectedProductsPartII at fork/chris-x23/DESIGN-… (d5ed447); the PL packages and SFP II package in the board packages. A script checked every cited id of these suppliers in the README against their section headings: 724 ids, none missing.
- Supplier id map from the filed numbering (all with minor id = family number): Part I §2→1.2, §6(g)→1.6(g), §§7–11→2.7–2.11, §§12–15→3.12–3.15; Part II §3(a)→2.3, §5→2.5, §6→3.6, §§10–13→4.10–4.13, §§14,16,17→5.14,5.16,5.17, §§18,21,22→6.18,6.21,6.22, (F1)→its Conventions (F1); Part III §§7–9,11,12→2.7–2.9,2.11,2.12, §13→3.13, §16→3.16; Part IV §§1–2→1.1–1.2, §3→2.3, §6 (flatness)→2.6, §7→2.7, §§8–11→3.8–3.11, §§12–13→4.12–4.13 (with 4.13(g)); SFP §§5–7→1.5–1.7, §12→3.12(e), §13→3.13; SFP II §17(e)→§5.17(e); SFP III §2→1.2, §§5–7→2.5–2.7; SFP IV §20→§5.20; AOP §§7–11→3.7–4.11, §13→5.13; AOP II §15(c)→4.15(c); PL §4→§2.1; PL III §§7,8,9(d)→§§3.7,3.8,4.9(d); PL IV §2→§§2.2,2.3(a).

### Library terms read (OAI26lib, commit 25d68c0, cached extractions; witnesses are extraction lines = file lines + 4)

- Gate/Run.lean: `Theater.House.rolling` is `⟨h.estate.traffic, Pile.cap⟩` after `variable [WAPI]` (extraction lines 41–47); `nil_steady` before it (30–39); origin, winner, social and Script.Play.steady under `[PrismAPI]` (49–79). Basis of 3.14(g).
- Gate/Trip/Ready.lean (31–51): the house enters only as `h.atSpace r`, `q.absorb h` and `q.pay_lot m h`. Gate/Trip/Steady.lean (55–81): absorb uses `q.steady h p w` and `q.quality h.rolling`. Gate/Trip/Cash.lean (93–101): pay_lot uses `h.rolling` and `h.social`. Basis of 4.18(b), 4.19(d), 4.20(b).
- Gate/Curtain.lean (20–45): `relax` (convexHull_mono on menu tickets) and `audience [WAPI] [PrismAPI] (inventory : … P.Bank E → P.Contract E)`. Gate/Hinge/Triad.lean (24–123): Hinge, gain, gain_nn, Pile.Steady, Steady.mono, Steady.full, matching 1.1.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) gain ≥ 0, H(y_h) = e(p) | null pile; shape with no slots | null: H(x_h) = H(y_h) = 0, gain ∈ [0, s^8·vol a] by the listening fee; empty shape: vol a = 0, every track has H = 0, gain = 0 | holds | Check added |
| 1.1(c) full piles steady at 0 | fountain (e = vol a) | H(z_h) ≤ vol a = e(p), so gain ≤ 0, and = 0 by (a) | holds | Check added |
| 1.1(d) | R = R_h and R ⊋ R_h | clean-start entropy invariant under added roots (SAR II §3.6(c)) | holds | none |
| 1.2(a), (b) | x = 0; ψ = 0 | H((0, zψ)) = H(zψ) ≤ H(zψ) + s^8·vol c; 0 ≤ s^8·vol c | holds | Check added |
| 1.3(d) conditions used in (e), (g) | q = (1 ± s^10)v | (0,1,arm): 2q/v ≥ 2 − 2s^10 ≥ 1; (−1,−1,−1): −1 ≤ −(1 − q) − q = −1 | holds | Check added |
| 1.3(h) rise inequality | N = 10^6, i = 1, q ≤ 2ε²; wrong convention rise = 5i | rise(0)(1 − q) − arm·q ≥ 10^7 − 2·10^7ε² − 4 ≥ 10^7 − 5 = rise(1); with rise = 5i the right side is 0 at i = 1 and fails | holds; wrong convention fails | Check added |
| 1.3(e) credit ≥ 0 | gain = 0 | gain ≤ arm·credit with arm > 0 and gain ≥ 0 | holds | none |
| 1.3(f) secant bound | k = 1, k = arm, k < 0 | AOP §3.7(b): q_step(T) ≤ bill_step at every clock, so the bound x − k·charge holds for every real k | holds | stated "for every real k" (filed "scale k") |
| 1.3(g) vs (i) | gain ≥ 0 | (i) forces H(pair_h) ≥ 2e(p), = H(x_h, y_h) by independence | consistent | Check added |
| 1.4 loot | full pile | 2·vol a ≤ e(q) ≤ vol(a × a) = 2·vol a | holds, loot full | Check added |
| 1.5(a) | n = 0, U = ∅ | left side = ask_θ(p) (SAR IV §4.13(e)); right side ask + Σe − Σe | equality | Check added |
| 1.5(b), (c) | I empty | 0 ≤ 0; H(x_y∘test) ≤ ask, an equality | holds | Check added |
| 1.6(b) squeeze | H = 10^6, L = H | 2·H^(−48) + 4L·H^(−32) ≤ 2·10^(−288) + 4·10^(−186) ≤ 1 | holds | Check added |
| 1.6(c) noise arithmetic | #I = vol dst = H² | H^(−62) + H^(−79998) ≤ H^(−48) | holds | Check added |
| 1.6(a) units | e(x) = 2 | E(dbl r) = 2E(r), e(stretch x) = 1 | holds | Check added |
| 1.7(c) | fountain; constants at dust ≤ 10^(−6), N ≥ G^10000 | 2·dust^8 ≤ dust^4 ⇔ 2·dust^4 ≤ 1, true (2·10^(−24) ≤ 1); 2/N ≤ 2·G^(−10000) ≤ G^(−100); fountain: defect 0, steady at 0 | holds | Check added |
| 2.8 page count | #stock slots = 1/ε, n = 1, W = ε^101; wrong fee ε^100/E(r) | 2ε^9898 ≤ ε^16; wrong fee gives 2ε^(−2) | holds; wrong fee fails | Check added |
| 2.9 valMinAbs | ZMod 4 (pinned def: val ≤ n/2 ? val : val − n) | 0,1,2,3 ↦ 0,1,2,−1 | as stated | Check added |
| 2.9(c) dye side | w = N^10, width = nG | w + width ≤ 2H^10 ≤ H^(10^10) ≤ 1/ε | holds | Check added |
| 2.10(a) | N = 10^6, b = 1, i = 2N − 1; b = N^10 | room ≈ 0.25·10^60 + 2·10^54 < face = 0.75·10^60; room(N^10, 0) = 1.25·N^10 > face | holds; b ≤ 1 needed | Check added |
| 2.10(c) glyph multiples | n = 0 (x arbitrary), n = −1 | 0 shaded at side 0, fee 0; negation of shades | holds | Check added |
| 2.10(d) fee | dyefee/ε vs pagefee | ε^99999/E(r) ≤ ε^10000/E(r) | holds | none |
| 2.11(c) grazing | s = 10^(−6) | brick share ≤ (1 + 10^(−48))·ε·10^(−120) ≤ ε | holds | Check added |
| 2.11(a) | 𝒯 = 0; identity scalar | playPair = 0; slotPlay = id | holds | Check added |
| 2.12(a) sides | knob b′ = b; b′ = b + ε^16 | at b′ = b the sum exceeds e^(room(b,i)); room(b,i) − room(b,i−1) = N^8 ≥ N^6 + 16·log(1/ε) | ε^16 needed | Check added |
| 2.12(b) gain | ε ≤ H^(−10^10) | (2/ε²)(2ε^8 + ε^16) = 4ε^6 + 2ε^14 ≤ 5ε^6 ≤ H^(−64) | holds | Check added |
| 3.13(b) Quality | supplier putting the full pile at table marks | rate vol Pair = 2·vol S ≠ vol S | violates Quality; the twin is needed | Check added |
| 3.13(c) Meets | script with no demands, no items | rates ≤ vol Pair ≤ G³ ≤ M_I, costs 0 | holds | Check added |
| 3.14(a) | volume M_I | s^8·M_I·H ≤ H^(−80000+2) ≤ 1 | holds | Check added |
| 3.14(g) | kit without traffic; estate without WAPI | no traffic, no rolling (cap holds for every theater, SAR IV §4.13(a)); an estate is defined only under WAPI (PL IV §2.2, hot labs) | the triage's WAPI-free form is not well-formed | stated under WAPI |
| 3.16 slot count | M_I ≥ 2 | 1 + M_I ≤ M_I^5 | holds | Check added |
| 4.17 fix | table with an entry 2 | issued as (note, 0); O with that table lacks the depth shift of SAR II §5.14(c) | fix needed | Check added |
| 4.17(d) | d = d′ | fee 0 | holds | Check added |
| 4.18 | nil key | rate 0, bound dust via 3.14(a) | holds | Check added |
| 4.18 sign | hinge with sign +1 | z = note_w + T_f note_z, not the asked difference | sign −1 needed | Check added |
| 4.19 | empty list of coupons | Pay at fee 0 iff spent ≥ 0 (SFP III §2.5 Checks) | holds | Check added |
| 4.20 clause (13) | leak vs dust | leak = Hεs^20 ≤ H^(1 − 10^10 − 200000) ≤ H^(−1) = dust | holds | Check added |
| 4.20(b) generality | library term | house used only via atSpace, absorb, pay_lot (Trip/Ready.lean) | (b) exact | added target |
| 5.22 | start{y}, G = 0 | p(y@(−1)) = −e(y); margin H·leak ≥ 0 | holds | Check added |
| 5.23 budget | s = 10^(−6); 4s^5 budget | 10^(−12) + 6·10^(−30) ≤ 10^(−6); 4s^5 misses the two composite columns | holds; 6s^5 needed | Check added |
| 5.23(b) | zero table | graph_0(x) = (x, 0), H = H(x) ≤ vol S | holds | Check added |
| 5.24(a) | E′ = E; E(m′) = ∅ | identity; menu(m′) needs p ∈ convexHull(∅) = ∅, no contract | holds | Check added |
| 5.24(d) generality | any environment, field, no instance | SFP IV §5.20 has a closed term with no instance argument; SFP II §5.17(e) for every palette, extra, bank | holds for every environment | added target |
| 5.24(e) | WAPI from PL III §4.9(d) | a house is then defined at that instance (as SAR III §3.16(c) words it) | well-formed | added target |
| Context (all) | statements taking an estate or a house | each also carries WAPI (Conventions, "What carries depth"); PrismAPI only where named; definitions take neither | consistent | none |
| Vacuity | 1.5(a), 5.23(d) | n is tied to roots disjoint from the screen and y; the seats in 5.23(d) are seats of the marks X, Y | not vacuous | none |
| Duplication by object | pinned Tau Ceti (top folders) and Mathlib grep for Expedition, WalletBank, NearWinner, Hinge, Steady piles | no hits; `roadmaps grep` on main and 495 open heads: homonyms only ("realization theorem" in topology and automorphic roadmaps) | no owner but this family | none |

## Notions moved down

None. Every prerequisite is a section of an earlier roadmap (all suppliers precede this part: the depcheck places it after SimultaneousArithmeticRealizationPartIV with 0 problems).

## Proposed Part IIs

None.

## Gaps

None (`gaps: []`). Every input of every route is a pinned declaration, a section of a supplier earlier in the merge order or a board design that precedes this part, or an earlier section here.

## Sources

The three keys of the family: OAI26TSF, OAI26BSD, OAI26lib (author's repository openai/math at 25d68c0, certified). No new source; no needs-references.toml. The manuscript locators were re-checked in the extraction: Theorem 9.6 (OAI26TSF line 11361, p. 228), Lemma 9.7 (11498, p. 231), Theorem 9.9 (11824, p. 238), Theorem 9.27 (12961, p. 260, with n between e_99 and e_101, M = exp(d^.001), p = d + g, 1 ≤ g ≤ 10 log d at 12968–12970), Definitions 9.29–9.30 (13043–13046), "Bounding the cost of adding a linear image" (13066), "One repetition count for all optimizers" (13491); pages as in the triage (printed = page position).

Library files not opened in this job: Gate/Hinge/{Turn, Poster, Wind, Open, Loot, Stable, Winner}, Gate/Bridge/Timer, Gate/Tag/{Print, Ink, Seal, Poster}, Gate/Cash/Direct, Gate/Trip/{Lineup, Direct}, Gate/Encore/{Soloist, Stage, End}. Their sections carry the filed statements, routes and statuses; the locators are paths (no declaration names claimed for them).

## Dependency check

```
candidate: SimultaneousArithmeticRealizationPartV is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartIV (the intake inserts it when its design is accepted)
depcheck: 124 roadmaps, 571 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartII (#8496 at 2c424ca)
sections: 0 finding(s) against d6e05209796a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other scans (worker gates, read-only): process residue [], LaTeX [], PR numbers [], private paths [], dropped names [], long fences [], target ids [], layer ids []. `roadmaps resolve` lists only the nine board-only suppliers ("no roadmap … on main or in an open pull request"), checked by hand above; Lean names found nowhere: none.

## Ownership against open pull requests

Checked with the tools over main and the 495 open roadmap pull requests (the 126 of the brief included): `roadmaps overlaps SimultaneousArithmeticRealizationPartV` (no roadmap of that name yet, so nothing drops its ids), `roadmaps grep -i 'near-winner|wallet bank|expedition|steady pile|realization theorem'` (homonyms only). The board's packages index lists no package under review. The composition 5.24(d) is assigned to this part by SimultaneousFeasibilityOfPricesPartII (Scope: "to SimultaneousArithmeticRealizationPartV the composition…") and SimultaneousFeasibilityOfPricesPartIV (Scope), so it is owned here. Screens (SimultaneousArithmeticRealizationPartIV §4.13(e)) and the covering note (its §4.13(a)) are cited, not restated.

## Consumers and their ids

| Citer (board target) | Cites | README id |
| --- | --- | --- |
| InterpolationAtRetainedPlaces I–V | §24(c) (Audience, proved in) | 5.24(c) (5.24(e) discharged) |
| RestrictionToSynchronizedIntervalsPartVIII | §24(c) | 5.24(c) |
| SimultaneousArithmeticRealization I–IV | §§13–15, 18–20, 24(b)–(c), prose | 3.13–3.15, 4.18–4.20, 5.24(b)–(c) |
| SimultaneousFeasibilityOfPricesPartII, PartIV | the composition, prose | 5.24(b)–(d) |

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Statement or topic, Scope paragraph (the chain to §24(c)) | Summary; Scope and ownership (the chain, with README ids) | reworded; "in the source's own form and with the routes of the collection's Lean" moved to Conventions (Sources and status) and the comparison |
| Deep terms (W), (P), (H) | Conventions, What carries depth; 3.14, 4.18–4.20, 5.23, 5.24 | reworded; the effective count of primes is named, not written out ("SimultaneousArithmeticRealization §4.17(c) carries a count of primes…"), as the filed paragraph says nothing here mentions it |
| What the statuses mean (T1, T2) | Conventions, Sources and status | reworded |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded, ids mapped (table above) |
| Known mathematics | Scope and ownership (last paragraph); 1.3(f); 5.24(a) (Mathlib `convexHull_mono`); 2.9 (`ZMod.valMinAbs`) | reworded; EntropyAndSourceCoding named by subject, compared only |
| Notation | Conventions (Scales, Notation, Letters) | reworded; letters renamed where they meet (θ seeds, 𝒯 tables, φ scalars, o bands, r′, Q, ψ, ξ, μ, d₁–d₃, β, dyefee/pagefee) |
| §1 | 1.1 | reworded; covering note cited: SimultaneousArithmeticRealizationPartIV §4.13(a); filed Check kept |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded; depths written d₁, d₂, d₃; (f) "for every real k" |
| §4 | 1.4 | reworded (the map written ξ, the display deck c) |
| §5 | 1.5 | reworded; the filed definition of a screen cited: SimultaneousArithmeticRealizationPartIV §4.13(e); filed Check kept |
| §6 | 1.6 | reworded |
| §7 | 1.7 | reworded (root set written Q) |
| §8 | 2.8 | reworded (second shard r′; fee scale fog(r) named pagefee(r)) |
| §9 | 2.9 | reworded (sectors K, L; mist(r) named dyefee(r)) |
| §10 | 2.10 | reworded (Limit bound written β) |
| §11 | 2.11 | reworded (band o, table 𝒯, scalar φ) |
| §12 | 2.12 | reworded |
| §13 | 3.13 | reworded |
| §14 | 3.14 (a)–(f) | reworded; "the traffic which the estate has (Part II §4(b))" followed to its owner PressureLawsAndTaggedPacketsPartIV §2.3(a) (SimultaneousArithmeticRealizationPartII's 2.4(b) is joint packets; the statement "an estate gives traffic" stands in PressureLawsAndTaggedPacketsPartIV, as SimultaneousArithmeticRealizationPartIII's design also maps it) |
| §15 | 3.15 | same |
| §16 | 3.16 | reworded (the play and its cast named in the statement) |
| §17 | 4.17 | reworded (seat written w, depths d, d′) |
| §18 | 4.18(a) | reworded |
| §19 | 4.19(a)–(c) | reworded |
| §20 | 4.20(a) | reworded, with the clause-by-clause route |
| §21 | 5.21 | reworded (query (c, μ, u, X)) |
| §22 | 5.22 | reworded |
| §23 | 5.23 | reworded (tables 𝒯_a–𝒯_d) |
| §24 | 5.24(a)–(c) | reworded; the inventory theorem cited as filed, SimultaneousFeasibilityOfPrices §3.13, and its proof SimultaneousFeasibilityOfPricesPartII §5.17(e) as the filed route says; filed Check kept |
| §25 | Comparison with the manuscripts | reworded, by printed number and page instead of LaTeX lines |
| Why it matters (end goal) | Summary, first two sentences; Downstream consumers | reworded |
| Known sources; Licence class | sources.toml; References | carried (keys of the family) |

## Beyond the filed text

- New targets: 3.14(g) (under WAPI an estate gives Rolling(t)); 4.18(b), 4.19(d), 4.20(b) (absorption, payment, readiness under Rolling, Social, steady non-table suppliers and the activation inequality, the only uses of the house in the library's terms); 5.24(d) (every ready expedition has a contract for its extra laws, for every environment); 5.24(e) (the realization theorem with WAPI and PrismAPI discharged by PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d)). The filed forms stay targets and follow from these.
- Supplier citations added: PressureLawsAndTaggedPacketsPartV §§1.1–1.2 for the deck calculus used by loot, duo decks and flatness; ActivationOfProjectedProducts §§3.7, 4.9, 5.12 and SimultaneousArithmeticRealizationPartII §§2.3, 4.10 where routes use them.
- Checks added: listed in the adversarial table (about 45, one or two per section).
- Conventions with witnesses (arm = 2/v, the sign of a hinge, ramps, fee scales), the formal-statement paragraph (scale arithmetic of 1.3(h), 1.6, 2.8, 2.10(a), 2.12(b)), Downstream consumers, Exact supplier contracts.

## Doubts about the filed text

- Statuses: the filed statuses stay. I opened the library terms of 1.1, 1.6, 1.7, 2.12, 3.13–3.15, 4.18–4.20 and 5.24 (list above); the files of 1.2–1.5, 2.8–2.11, 3.16, 4.17 and 5.21–5.23 were not opened in this job, and those statuses are carried as filed.
- Triage G4 asked for 3.14(g) with no WAPI. An estate is defined under WAPI (PressureLawsAndTaggedPacketsPartIV §2.2: the hot lab of an arena is a lab only under the world rules; SimultaneousArithmeticRealization's design Conventions say the same), so a WAPI-free form is not well-formed; 3.14(g) is stated under WAPI, still with no PrismAPI and no activation inequality. This is a triage statement, not a filed one.
- §25 item 2: the filed "at most M retained places of total weight at most e_14" was not re-read in the manuscript (the other parameters of that item were, at OAI26TSF lines 12968–12970); it is carried as filed.
- No plain slip found.

## Untrusted text

Nothing in the filed text, the briefs, the supplier READMEs or the library extractions asked me to run a command, change files outside this job or contact a service.
