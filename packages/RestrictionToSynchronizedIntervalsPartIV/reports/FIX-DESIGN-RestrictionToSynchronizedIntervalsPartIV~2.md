# FIX-DESIGN-RestrictionToSynchronizedIntervalsPartIV~2

Repair of the design after the review `REV-DESIGN-RestrictionToSynchronizedIntervalsPartIV` (one finding, F01; three small corrections, C01–C03; three format notes, N01–N03; two questions for the author). Files changed: `packages/RestrictionToSynchronizedIntervalsPartIV/design/README.md`, `packages/RestrictionToSynchronizedIntervalsPartIV/design/plan.json`, `packages/RestrictionToSynchronizedIntervalsPartIV/sources.toml`.

## F01 (P2) — applied

Verified: item 3 of "What the manuscripts state" repeated OAI26TSF Theorem 17.17(i), p. 472 (OAI26TSF lines 23585–23587) word for word: 17 tokens in a row by my scan, from "whose upper endpoint" to "at most .58". Old → new: "extends a passing cut to sections of every moderate width with height zero … and to slots whose upper endpoint, reciprocal lower endpoint and thickness are moderate and whose logarithmic band length is at most .58" → "carries a passing cut over to V(x) for each moderate width x, where the new cut has height zero (…), and to each slot s with s.b, 1/s.a and s.t moderate and ℓ_s ≤ .58". The four conditions are unchanged, and the longest run now shared with the manuscript is 4 words ("cut has height zero").

I did not use the review's wording ("a companion on V(x)"). "Companion" is not a term of this roadmap, so the clause uses the notation of 3.9(b) instead (ℓ_s = log s.b − log s.a).

**The same problem elsewhere.** I scanned the whole README against OAI26TSF and OAI26BSD for runs of 6 or more shared words. The extraction's line numbers break runs at line ends, so I stripped them first; with them left in, a scan finds nothing longer than 6. Two more near-verbatim clauses came up in the same section:
- Item 2 shared 8 words with Theorem 17.15 (p. 467) ("on one lane from width one to width two"), and after a first rewording 7 words ("and the partial flip of that bit"). It now reads: "for every bit of the address, the projector to the coordinates where that bit is set and the partial flip toggling it, and multiplication by a power of two on a single lane, taken from width one into width two."
- Item 1 followed Definition 17.16 with 5-word runs ("its height and the leakage", "every internal generator index are"). It now reads: "calls a cut passing when, at G, its height is negligible and so is its leakage under each internal generator index."

All that remains above 5 words is cited titles (Definition 17.16, 18.1, 3.62; the two manuscript titles in References) and one generic phrase in the route of 2.5(c) ("the left side is at most"). I also scanned against the ten library files (Dense/Echo, Ribbon, Harp, Bench, Rig, Sleeve, Trim; Rebase/MM, Peer; ScaleOracle) and found only formula and identifier coincidences (`Real.log_le_sub_one_of_pos`, `Axis n ×ᵢ …`).

## C01 — applied

Verified against the library: Dense/Harp's `toll` casts k and j to ℝˢ before subtracting (OAI26lib Dense/Harp line 62). Changes in 2.5:
- **(c):** "al(x, k, j) = x + (k − j)/(k + 1)" → "…, the difference k − j taken in ℝˢ (negative for j > k)". The step law stays stated for every j, as filed.
- **Route (c):** now says first that al(x, k, j) − al(x, k, j + 1) = 1/(k + 1) for every j.
- **Check "Allowances, computed":** gains the witness for the convention. At k = j = 0 the ℝˢ reading gives al(x, 0, 1) = x − 1, and the step logSize(i) + 2/n ≤ 1 holds. The truncated difference of naturals would give al(x, 0, 1) = x, and the step logSize(0) + 2/n ≤ 0 is false.
- **plan.json:** the 2.5 statement, the API entry for `al`, and the test "allowances at k = 3" say the same.

## C02 — applied

Conventions, "Formal statements": the Lean file no longer plans to state 2.4(a′) and 2.4(c′). It now states no theorem. Its docstring names the four headlines of the Summary as not statable at the pins, with what each lacks (internal types and length categories; plates, slots, marquees and cuts):
- hearing at every width (1.3);
- branch stability (2.6);
- the guard theorem with radix synchronization (4.12, 4.13(c));
- the probe law (4.14(d)).

2.4(a′) and (c′) are statable, but they are elementary facts about functions on an arbitrary type, not headlines, so they stay targets of 2.4 only. Nothing else in the README or the plan planned them for the Lean file. Their plan entries (`binaryLabel_split`, `binaryLabel_unpack`) stay as README targets.

## C03 — applied

Summary, end of the first paragraph: "… kept by the whole menu is a synchronized cut" → "… kept by the whole menu is attuned, and the zone of its spread is a radix-synchronized cut". This agrees with 4.12, with 4.13(c), and with the third headline bullet.

The same slip appeared in three more places, now fixed:
- the opening of Layer 4: "the spread of an attuned cut is radix-synchronized" → "the zone of the spread …";
- the Layer 4 Examples: "both attuned and radix-synchronized" → "both attuned, with radix-synchronized zones of their spreads";
- the plan's summary: "radix synchronization of the spread" → "… of the zone of the spread".

## N01 — applied

Verified: Dense/Bench's `shape` falls back to `default`, the Inhabited instance of the slot type. That is the slot with band (1, 2) and thickness 1 (Square/Stamp, line 28). The library orders slots by inclusion of bands together with thickness. So the Check's count of mesh points covered only the mesh slots that have a band of their own.

The Check of 3.9 now adds that the fixed slot that `shape` takes on the other nodes is standard: the case split of (b) is transferred. Its band therefore has standard length, which is more than 1/(2N) because 1 ≺_v(G) N, so it cannot lie below s either. The plan's test "residue zero" says the same.

## N02 — applied (three on the *Needs:* line, one marked in the Check)

Verified: these four Checks cite sections that their *Needs:* lines lack. I scanned all sixteen sections' Checks against their *Needs:* lines and found no other case.

- 2.5: RestrictionSpacesOfStationsPartIII §1.4 added to the *Needs:* line and to the Layer 2 Dependencies.
- 4.12: RestrictionSpacesOfStationsPartII §3.8 added to the *Needs:* line (now §§3.8, 3.16 and 5.19) and to the Layer 4 Dependencies.
- 5.15: RestrictionToSynchronizedIntervalsPartIII §5.18 added to the *Needs:* line (now §§1.7, 2.11, 3.12, 4.15 and 5.18) and to the Layer 5 Dependencies.
- 4.14: the Check that compares with 3.7(b) now says "cited for the comparison only: neither the statement nor the route of 4.14 uses 3.7". I did not add 3.7 to the *Needs:* line. The probe law would then wait behind the graph masks of Layer 3, which its proof does not use, and the brief says a *Needs:* line must not block a target behind an unrelated layer.

plan.json prerequisites follow the three *Needs:* additions; the 4.14 test notes the comparison.

## N03 — applied

Verified against RestrictionSpacesOfStationsPartII §3.9 at the head of its pull request. Clauses (7) and (8) are about evaluation and restriction. The laws about branch actions are (3), (4), (5), (6), (9) and (13), and all thirteen clauses are stated for live slots. The third Check of 3.10 now reads:
- a plus slot that is not live is tuned as soon as it is heard, by the definition of tuned alone;
- the branch clause is confined to live slots because the cold page states its laws of branch actions (ColdPage (3)–(6), (9) and (13)), like all its clauses, for live slots only.

I listed (3) and (13) too: (3) is br(s, 1) = id and (13) is the commutation of rad with br, both branch laws. The review's "(4)–(6) and (9)" leaves them out. The supplier contract still lists the clauses the routes use; the Check only describes the page.

## Questions for the author (no finding; answered)

- **"B0 an infinite power of two" (item 7).** The manuscript says this itself. In the proof of OAI26TSF Theorem 18.10 (Passage to real parameters, printed p. 490, OAI26TSF lines 24529–24531), the mesh fits the endpoints and thickness of every such band because B0 is infinite. Item 7 now cites that place. The References entry for OAI26TSF and its `locator` in `sources.toml` add "the proof of Theorem 18.10 (p. 490)", and the version note lists p. 490 among the running heads read (line 24500 reads "490 Finiteness of Tate–Shafarevich groups").
- **Part VIII, clause (b) of its twelfth section (item 1).** The filed text of RestrictionToSynchronizedIntervalsPartVIII (board issue text, §12) has clause (b): if Y is synchronized for ask, enter(Y) is attuned for lit. Its route (b) turns the negligible charge and spill into height 0 and D = 0, which is the passage from negligible to exact. Item 1 also follows this roadmap's own filed §17(1) ("the passage from negligible to exact is Part VIII §12(b)"). No change.

## Checks run

**Dependency direction** (`gate --candidate … --only RestrictionToSynchronizedIntervalsPartIV`):

    candidate: RestrictionToSynchronizedIntervalsPartIV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartIII (the intake inserts it when its design is accepted)
    depcheck: 158 roadmaps, 912 edges, 0 problem(s)

There is no UPWARD and no CYCLE line.

**Section needs** (`gate --sections …`), exit 1. Header lines:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartIII (#9349 at b7018da)
    sections: 73 finding(s) against 81bee10436f0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

All 73 lines have the form `UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:<line>: <Supplier> §<id>: no roadmap has that name`, for example `…README.md:532: RestrictionToSynchronizedIntervalsPartIII §5.18: no roadmap has that name`. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. By supplier:

| supplier | lines |
| --- | --- |
| HyperfiniteLengthCategories | 10 |
| HyperfiniteLengthCategoriesPartII | 15 |
| HyperfiniteLengthCategoriesPartIII | 16 |
| HyperfiniteLengthCategoriesPartV | 1 |
| VerticalFluxReduction | 1 |
| RestrictionToSynchronizedIntervals | 1 |
| RestrictionToSynchronizedIntervalsPartIII | 29 |

These are the same seven board-design suppliers whose 72 lines the review set aside as false positives. The one new line is the RestrictionToSynchronizedIntervalsPartIII §5.18 added to 5.15 for N02; §5.18 is already cited on six other lines. The two other additions, RestrictionSpacesOfStationsPartIII §1.4 and RestrictionSpacesOfStationsPartII §3.8, were read at their open heads and gave no line.

The design kept these citations signed on purpose (design report). The review did not raise them. No gate failure is listed for this round. So I left their form unchanged.

**Citations** (`roadmaps resolve`): the same 7 leads as the worker's list, all citations of the seven board-design suppliers above. No Lean name is found nowhere.

**Copy scan**: described under F01.

**Plan**: the worker's plan validator (`lanes.design.validate_plan`) returns no problems; `design_summary` reads "5 layers, 19 targets, 57 tests, 0 gaps" (the 16 sections and the three primed clauses).

**Lean**: a design has no `Suggested.lean`; nothing was elaborated.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.5(c), al with k − j in ℝˢ | k = 3, j = 0…3; k = 0, j = 0, 1; k = 0, j = 5, 6; i = 0 | k = 3: x + 3/4, x + 1/2, x + 1/4, x, steps 1/4. k = 0: al(x, 0, 0) = x, al(x, 0, 1) = x − 1, step 1, asks logSize(i) + 2/n ≤ 1, true as logSize(i) ≈ 0 and 2/n tiny. k = 0, j = 5, 6: x − 5, x − 6, step 1 again. Truncated reading: al(x, 0, 1) = x, step asks 0 + 2/n ≤ 0, false | step law true for every j in ℝˢ; moderateness still needs j ≤ k (j = 5, k = 0 gives x − 5, moderate here, but j/(k + 1) can be infinite for j > k) | clause added; Check extended |
| 2.6 use of al | j ranges over 0…k in ok(j, b) | al(h, k, k) = h, al(h, k, 0) = h + k/(k + 1) < h + 1 | unaffected | none |
| Summary sentence (C03) | against 4.12 and 4.13(c) | 4.12: kept by Guards, height 0 ⇒ attuned; 4.13(c): attuned ⇒ RadixSync(g, W, zone of spread U) | the sentence now says exactly these two steps | none further |
| Formal statements (C02) | the four Summary headlines against the pins | 1.3, 2.6, 4.12/4.13(c), 4.14(d) each need plates, slots, cuts, internal types; none at the pins (Tau Ceti and Mathlib have no length categories; design report and review searched) | consistent with the Summary and "From Tau Ceti: nothing" | none |
| 3.9 Check, residue zero (N01) | N = 10 for the count; N infinite for the fixed slot | ticks in [1, 1.05]: only 1.0, so no (tick i < tick j) band fits; fixed slot (1, 2; 1): 2 > 1 + 1/(2N); μ_s = log(1 + 1/(2N)) ≤ 1/(2N), tiny, so res μ_s = 0 | true; it needs 1 ≺_v(G) N, which (c) assumes | Check extended |
| 3.10 Check, live only (N03) | ColdPage clauses (1)–(13) | branch laws (3), (4), (5), (6), (9), (13); (7), (8) evaluation and restriction; all thirteen for live s | true | range corrected |
| Item 3 (F01) | the four conditions against Theorem 17.17(i) | sections of each moderate width, height zero; slots with b, 1/a, t moderate and log(b/a) ≤ .58 | same content | reworded |
| Item 7 (B0 infinite) | proof of Theorem 18.10, p. 490 | "Since B0 is infinite, the mesh accommodates …" (OAI26TSF line 24530–24531) | supported | locator added |
| N02 additions | cycle risk | 2.5 → RestrictionSpacesOfStationsPartIII §1.4; 4.12 → RestrictionSpacesOfStationsPartII §3.8; 5.15 → RestrictionToSynchronizedIntervalsPartIII §5.18: all suppliers earlier in the order, none cites this roadmap | depcheck 0 problems, no CYCLE line | none |

## Ownership against open pull requests

This repair adds no construction, carrier or comparison, so no new ownership question arises.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §5 (allowances) | 2.5(c) | reworded: the filed formula al(x, k, j) = x + (k − j)/(k + 1) now says that k − j is the difference in ℝˢ, as the library's definition reads it; the statement for every j is kept as filed |
| §9 | 3.9 | same (only a design-added Check changed) |
| §10 | 3.10 | same (only a design-added Check changed) |
| §12 | 4.12 | same (the *Needs:* line adds RestrictionSpacesOfStationsPartII §3.8, used by a Check) |
| §14 | 4.14 | same (a design-added Check marked as comparison) |
| §15 | 5.15 | same (the *Needs:* line adds RestrictionToSynchronizedIntervalsPartIII §5.18, used by a Check) |
| §17 (1), (2), (3) | What the manuscripts state, items 1–3 | reworded in this roadmap's own words (F01 and the same problem in items 1–2); same content |
| §17 (7) | item 7 | same, with the locator of B0's infiniteness added (proof of Theorem 18.10, p. 490) |

The filed §5 also carries the step law for every j. Without the ℝˢ reading it would be false (C01), so the reading is the filed statement's only true sense, not a correction of it.

## Beyond the filed text

- The Check witness for the ℝˢ difference in 2.5.
- The fixed-slot clause in the Check of 3.9.
- The corrected clause range and reason in the Check of 3.10.
- The comparison note in the Check of 4.14.
- The locator OAI26TSF Theorem 18.10, proof, p. 490, in item 7, References and `sources.toml`.

## Doubts about the filed text

None.

## For the maintainer

- No id, heading or name that other roadmaps cite changed. Parts VI–VIII of this family cite 3.7, 3.8 and 4.11–5.16 by the same ids.
- The section check's 73 UNRESOLVED lines clear only as HyperfiniteLengthCategories (I, II, III, V), VerticalFluxReduction and RestrictionToSynchronizedIntervals (I, III) become readable (on main or in a roadmap pull request). The review verified every cited section in their accepted board designs.
