# FIX-RT-InterpolationAtRetainedPlacesPartIII~1

Repair of red-team round 1 (passes a and b) on the package of InterpolationAtRetainedPlacesPartIII. Both findings were right and are applied. All small corrections and format notes are applied too, except 1a/N01, which belongs to the port. The evidence for every item is under `## Evidence for the items above`.

## RT-InterpolationAtRetainedPlacesPartIII~1a/F01 (P2) — applied

4.15 now defines surcharge(kit) = log[K : ℚ] + cost + 1 ≥ 0 (RestrictionSpacesOfStationsPartII §1.3(b)). The route of (c) uses surcharge ≥ 0 and surcharge ≤ N. 4.16(d) and 4.18(a) point to 4.15; the route of 4.19(a) names the overhead (§1.3(c)). §1.3 joins the Needs of 4.15, 4.16, 4.18 and 4.19, the Dependencies and the contracts.

## RT-InterpolationAtRetainedPlacesPartIII~1b/F01, RT-InterpolationAtRetainedPlacesPartIII~1a/C02 (P2) — applied

The route of 4.15(c) now says that 4.14's hypothesis, the qualitative prime number theorem, holds by Mathlib. The three Mathlib names are on 4.15's Needs line and in its Dependencies sentence. Conventions carries the filed sentence again: it is a hypothesis of 4.14 and 4.28(b) only; 4.15(c) supplies it, so 4.16(d), 4.18(d) and 4.19 omit it.

## RT-InterpolationAtRetainedPlacesPartIII~1a/C01, RT-InterpolationAtRetainedPlacesPartIII~1b/C04 (small correction) — applied

RestrictionSpacesOfStationsPartVI §5.31 is added to the Needs and Dependencies of 5.26. Checks-only needs are added to 1.2, 2.3, 2.7, 2.10, 2.29, 3.11 and 4.17, each marked "(for the Checks only)" with a matching Dependencies clause. A scan of all Checks found one more case, 5.21, whose Check uses InterpolationAtRetainedPlacesPartII §1.7(c); it is repaired the same way.

## RT-InterpolationAtRetainedPlacesPartIII~1a/C03 (small correction) — applied

"§8.2.6 (pp. 180–183)" → "(pp. 180–182)" in all four places: the Locators line of 4.14, item 7 of What the manuscripts state, References, and the locator in `sources.toml`.

## RT-InterpolationAtRetainedPlacesPartIII~1a/C04 (small correction) — applied

5.21(d) now defines both bundles. combine(x, y) is the product bundle prod(x, y) on pair(a, b) of GlobalAndLocalRegisters §3.9(c), so "binary products" and combine are one operation. gather(x) is orePi(x) of InterpolationAtRetainedPlaces §6.21(a). Zones are written zone(combine(x, y)) = zone(x) × zone(y) and zone(gather x) = Π_i zone(x(i)). The route names the fineness of prod and Cue of products.

## RT-InterpolationAtRetainedPlacesPartIII~1a/C05, RT-InterpolationAtRetainedPlacesPartIII~1b/C02 (small correction) — applied

In the Conventions numbering sentence, "5.16–5.19 and 6.20–6.21" → "5.16–5.19, 5.22 and 6.20–6.21" for InterpolationAtRetainedPlaces, and "5.28–5.34" → "5.28–5.36" for InterpolationAtRetainedPlacesPartII. These now match the section ids of both accepted designs.

## RT-InterpolationAtRetainedPlacesPartIII~1a/N01 (format note) — not actionable in this package: the nine suppliers cited bare are board-only, so a signed citation is refused now; the port restores the signs

No edit. The note itself says nothing is wrong today. The restoration is listed for the maintainer below.

## RT-InterpolationAtRetainedPlacesPartIII~1a/N02, RT-InterpolationAtRetainedPlacesPartIII~1b/C05 (small correction) — applied

The 3.12 Check "Virtuosity cannot be bought by a vacuous predicate" now ends "…not applicable with P ≡ false as soon as one such soundstage exists". It no longer concludes outright, since no section cited in 3.12 exhibits a soundstage.

## RT-InterpolationAtRetainedPlacesPartIII~1b/C01 (small correction) — applied

The Conventions status sentence now lists "the Mathlib form of the table in 1.1(a) (its third bullet)" among what is written here, beside 2.29, 4.28, the primed clauses, the Checks and the worked values.

## RT-InterpolationAtRetainedPlacesPartIII~1b/C03 (small correction) — applied

"Words with two meanings" gains *rows*: Rows = L × Arch K, of cardinality rods (InterpolationAtRetainedPlacesPartII §1.2(a)), against the rows Fin 2N of a stage (SimultaneousArithmeticRealization §2.8). The route of 4.16(a) now writes "Pad × Rows, with Rows = L × Arch K of cardinality rods" and cites §1.2(a)–(b).

## RT-InterpolationAtRetainedPlacesPartIII~1b/N01 (format note) — applied

At the first use of Pod, 4.19(b) now reads "…+ 1/n, where Pod = ★Pad (InterpolationAtRetainedPlacesPartII §5.28)".

## RT-InterpolationAtRetainedPlacesPartIII~1b/N02 (format note) — applied

In the second Check of 3.12, "hypothesis (4)" (twice) → "the hypothesis on uniform fees" / "that hypothesis".

## Evidence for the items above

**1a/F01: the surcharge.**
- RestrictionSpacesOfStationsPartII §1.3(b), at the open head (#9230, c369113), states surcharge(k) = log[K : ℚ] + cost + 1 ≥ 0. It also gives the bound "coordinates ≤ e^w ⇒ |σ(x)| ≤ e^(surcharge + w)" that "Soft is Trim" uses.
- §1.3(c) of that roadmap defines overhead(z) as the transfer of the surcharge, ≥ 0 and moderate.
- A kit's cost is ≥ 0 by RestrictionSpacesOfStations §1.4 (open head #9131).
- A scenery carries a Galois field with a kit (InterpolationAtRetainedPlacesPartII §1.2(a), board design), so "the kit of z" is determined.
- InterpolationAtRetainedPlaces §2.9 (board design) names the surcharge of RestrictionSpacesOfStationsPartII §1.3. Its (a) is the bound used.
- The filed §15(c) has "surcharge(kit) ≤ N" and, in its route, "B = surcharge + n(x − fold) ≥ 0". The statement is unchanged; only the definition and the source of nonnegativity are added.

**1b/F01: the prime number theorem.**
- The filed "What the statuses mean" paragraph says the qualitative prime number theorem is "a hypothesis of §14, supplied by its closed term inside the proof of §15(c) and through it §§16(d), 18(d), 19". The package carried the first half only.
- At the Mathlib pin, `Chebyshev.isEquivalent_theta_id : θ ~[atTop] id` is in `Mathlib/NumberTheory/LSeries/WeakPNT.lean` (line 104), `Asymptotics.IsEquivalent.comp_tendsto` is in `Mathlib/Analysis/Asymptotics/AsymptoticEquivalent.lean` (line 473), and `Real.tendsto_exp_atTop` is in `Mathlib/Analysis/SpecialFunctions/Exp.lean` (line 212).
- Composing them gives θ(e^t) − e^t = o(e^t). PressureLawsAndTaggedPacketsPartIV (Conventions, at its open head) takes the same statement from Mathlib.
- The other hypotheses of 4.14 are met on the route of 4.15(c): K is Galois (InterpolationAtRetainedPlacesPartII §1.2(a)), and Laws, PrismAPI and WAPI are hypotheses of (c).

**1a/C01 and 1b/C04.**
- RestrictionSpacesOfStationsPartVI §5.31(a) (open head #9166, line 1025) reads "Regatta holds" for every boat with Fair.
- A scan of every `**Checks.**` block for roadmap citations missing from its section's *Needs:* line found:
  - 1.2: HyperfiniteLengthCategoriesPartIII §§2.22(c), 4.17(c) and RestrictionSpacesOfStationsPartII §3.8;
  - 2.3: HyperfiniteLengthCategoriesPartIII §2.22(c);
  - 2.7: HyperfiniteLengthCategoriesPartIII §3.13(a);
  - 2.10: InterpolationAtRetainedPlacesPartII §1.2(a);
  - 2.29: HyperfiniteLengthCategoriesPartIII §§2.22(c) and 3.23;
  - 3.11: InterpolationAtRetainedPlacesPartII §2.13;
  - 4.17: RestrictionSpacesOfStationsPartII §1.3(a);
  - 5.21: InterpolationAtRetainedPlacesPartII §1.7(c), which the review did not list.
- Every cited id exists: HyperfiniteLengthCategoriesPartIII design headings 2.22, 3.13, 3.23 and 4.17; the InterpolationAtRetainedPlacesPartII design 1.2, 1.7 and 2.13; RestrictionSpacesOfStationsPartII 1.3 and 3.8 at its head.

**1a/C03.** In the OAI26TSF extraction, the heading of §8.2.6 is at line 8927, after the page-180 marker (line 8902). §8.2.7 opens at line 9027, before the page-183 marker (line 9053), whose running head reads 183. So §8.2.6 ends on p. 182, and printed pages equal positions.

**1a/C04.** The formal library's `Ambient/Gallery/Feed.lean` (cached under another sha, read by its URL line) defines `combine x y := z.feed.prodOre x y` and `gather x := orePi x`. It proves `Feed.combine` from `fine_prodOre` and `cue_prod`, and `rc_combine` as the product of zones. GlobalAndLocalRegisters §3.9(c) (open head #9167) defines prod(x, y) on pair(a, b) and proves that fineness passes to it. §5.13(v) there gives zone(prod(x, y)) = zone(x) × zone(y).

**1a/C05 and 1b/C02.** The headings of the design of InterpolationAtRetainedPlaces end with 5.16–5.19, 5.22, 6.20, 6.21. Those of InterpolationAtRetainedPlacesPartII end with 5.28–5.36.

**1b/C03.** InterpolationAtRetainedPlacesPartII §1.2(a) (design) reads "Put Rows = L × Arch K and Pad = Fin pad", and §1.2(b) has "the lanes Pad × Rows". The filed text of SimultaneousArithmeticRealization §8 has "Rows: Fin 2N".

**1b/N01.** InterpolationAtRetainedPlacesPartII §5.28 (design) has "Pod = ★Pad" and "|Pod|ₕ = Ej_14".

**1a/N01.** The worker's sign check refuses `Name §id` for a roadmap that is neither on main nor in an open pull request ("no roadmap has that name"). Each bare id here has its roadmap's name directly before it, and the section check reports 0 findings.

### New supplier citations (changed sections)

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.22, 4.17 | board design | yes | 2.22(c) vector spaces; 4.17(c) dimension of products (Checks) |
| 1.2 | RestrictionSpacesOfStationsPartII §3.8 | open head | yes | section clause dim V(x) = unit·res(x) (Check) |
| 2.3 | HyperfiniteLengthCategoriesPartIII 2.22 | board design | yes | 2.22(c) (Check) |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | yes | 3.13(a) injective maps (Check) |
| 2.10 | InterpolationAtRetainedPlacesPartII 1.2 | board design | yes | pad ≠ 0 (Check) |
| 2.29 | HyperfiniteLengthCategoriesPartIII 2.22, 3.23 | board design | yes | the calculus in algebraic length categories (Check) |
| 3.11 | InterpolationAtRetainedPlacesPartII 2.13 | board design | yes | premises theorem for soundstages with √−1 (Check) |
| 4.15 | RestrictionSpacesOfStationsPartII §1.3 | open head | yes | (b) surcharge ≥ 0 and the coordinate–conjugate bound |
| 4.16 | RestrictionSpacesOfStationsPartII §1.3 | open head | yes | (b) surcharge in the statement of (d) |
| 4.17 | RestrictionSpacesOfStationsPartII §1.3 | open head | yes | (a) act through integral entries (Check) |
| 4.18 | RestrictionSpacesOfStationsPartII §1.3 | open head | yes | (b) surcharge in Curtained |
| 4.19 | RestrictionSpacesOfStationsPartII §1.3 | open head | yes | (c) overhead, the transferred surcharge |
| 5.21 | InterpolationAtRetainedPlacesPartII 1.7 | board design | yes | rate(full) = 2·volume (Check) |
| 5.21 | GlobalAndLocalRegisters §3.9 | open head | yes | (c) prod(x, y) and its fineness, already on the line |
| 5.26 | RestrictionSpacesOfStationsPartVI §5.31 | open head | yes | (a) Regatta holds |

## The adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| surcharge (4.15) | kit (1) of ℚ, cost 0; kit (1, i) of ℚ(i), cost 0 | 1; log 2 + 1 = 1.693147. For x = 1 + i (coords (1, 1), w = 0): \|σ(x)\| = 1.414214 ≤ e^1.693147 = 5.436564 | ≥ 0 and the bound holds | defined |
| B ≥ 0 (4.15(c)) | x = fold; x < fold; a variant with surcharge < 0 | B = surcharge ≥ 0; f = 0 by (a); a surcharge of −1 at x = fold gives B = −1, so 4.14 does not apply, and §1.3(b) excludes it | holds | route |
| B + 7 + N² ≤ ℓ(e) | general; N = 10^6, n ≥ N^10000 | surcharge ≤ N gives B + 7 + N² ≤ N + 7 + N² + nx − n·fold; 4.13(d) gives ≤ nx − 2nN²·trim ≤ ℓ(e) by (b) | holds | route |
| prime number theorem | t = 5, 10 | θ(e^5)/e^5 = 126.644/148.413 = 0.8533; θ(e^10)/e^10 = 21835.609/22026.466 = 0.9913 → 1 | consistent | route |
| combine (5.21(d)) | y the empty bundle on the empty register | zone(y) = ⊥ of dimension 0, so zone(x) × zone(y) has dim zone(x); count adds 0 | holds | defined |
| gather (5.21(d)) | the empty index; two factors | the empty product, dimension 0; zone(x(1)) × zone(x(2)) (InterpolationAtRetainedPlaces §6.21 Checks) | holds | defined |
| Rows vs rows (4.16(a)) | ℚ(i), #L = 3, pad = 2; N = 10^6 | #Rows = 6 = rods, #(Pad × Rows)/pad = 12/2 = 6; rows = Fin 2N, 2·10^6 of them | the two are distinct; W = rods·Σω holds | wording |
| Pod (4.19(b)) | cube(0) | \|Pod\|ₕ = Ej_14, b = (2·Ej_14 + 1)/n | agrees with the Check | wording |
| vacuous P (3.12 Check) | a soundstage exists; none exists | Choreography(false) fails; both Choreography(false) and Delivered vacuous | the conditional is what holds | Check |
| §8.2.6 pages | headings and markers | §8.2.6 starts at line 8927 (p. 180); §8.2.7 starts at line 9027 (p. 182) | pp. 180–182 | locator |

The Checks and statements that use the changed objects were recomputed: 4.15's Checks (core of (1, 2), Soft below fold), 4.16's Checks (count for ℚ(i), one slot), 4.19's cube Check and the 5.21 sock Check. All still hold, since no statement changed.

## Checks run

- `lake env lean packages/InterpolationAtRetainedPlacesPartIII/Suggested.lean` (from the content checkout): exit 0, no messages. `Suggested.lean` is unchanged and declares nothing, so there is no `#check @` comparison to make.
- Dependency check:

      depcheck: 159 roadmaps, 844 edges, 0 problem(s)

- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at e7d3cee); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3)
      sections: 0 finding(s) against 2959c83e5c5b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- `roadmaps resolve` on the README: the same eight leads as before the repair, all of them the board-only suppliers. No Lean name is found nowhere.
- No gate failures were listed for this round.

## Sources

There is no new source and no `needs-references.toml`. In `sources.toml`, only the OAI26TSF `locator` changed: §8.2.6 is now pp. 180-182. The formal library file `Ambient/Gallery/Feed.lean` was read only as a check on the definitions. It is not cited by a new locator; the Locators line of 5.21 already names it.

## Ownership

No new construction is introduced. The surcharge is RestrictionSpacesOfStationsPartII §1.3's, combine is GlobalAndLocalRegisters §3.9(c)'s prod, gather is InterpolationAtRetainedPlaces §6.21(a)'s orePi, and the prime number theorem is Mathlib's. `design/plan.json` and `additions.json` are unchanged: both `gaps` entries remain sections 2.29 and 4.28 of this roadmap.

## Notes for the maintainer

- **At the port, restore the signs (1a/N01).** When HyperfiniteLengthCategories (with its Parts II, III and V), InterpolationAtRetainedPlaces (with its Part II), ObstructionToMixingPartII, ObstructionToMixingPartIII or SimultaneousArithmeticRealization reaches the content repository, write their citations on the *Needs:* lines and in the Dependencies paragraphs as `Name §id`. This includes the Checks-only citations added in this round.
- **No name changes.** No name or section id changed, and no other roadmap is affected. The new Needs edges all go to suppliers that were already suppliers (RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartVI, HyperfiniteLengthCategoriesPartIII, InterpolationAtRetainedPlacesPartII). The depcheck edge count rose from 837 or 829 in the reviews to 844, with 0 problems.
- **SimultaneousArithmeticRealization still has no accepted design.** As both reviews say, its 24 citations stay unverifiable against a roadmap text.

## Filed text

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| "What the statuses mean" | Conventions, bullet "PrismAPI, WAPI and the prime number theorem" | reworded: its sentence "a hypothesis of §14, supplied … inside the proof of §15(c) and through it §§16(d), 18(d), 19" is carried again (1b/F01). "PL §15(b)" stays Mathlib, the plain slip the design report recorded. |
| "Owned elsewhere" | Scope and ownership; Exact supplier contracts | reworded: RSS II §1.3 (surcharge, overhead), GLR prod, and HLC III §§2.22 and 3.23 for the Checks are named |
| §2 | 1.2 | same (Needs line only: Checks) |
| §3 | 2.3 | same (Needs line only: Checks) |
| §7 | 2.7 | same (Needs line only: Checks) |
| §10 | 2.10 | same (Needs line only: Checks) |
| §11 | 3.11 | reworded as before (Needs line only: Checks) |
| §12 | 3.12 | reworded as before; two Checks reworded |
| §14 | 4.14 | same; the comparison locator is now pp. 180–182 |
| §15 | 4.15 | same statement; surcharge(kit) defined as RSS II §1.3(b) gives it; the route supplies the prime number theorem, as filed |
| §16 | 4.16 | reworded as before; "surcharge" is pointed to 4.15; the route says Rows = L × Arch K |
| §17 | 4.17 | reworded as before (Needs line only: Checks) |
| §18 | 4.18 | same; "surcharge" is pointed to 4.15 |
| §19 | 4.19 | same; Pod = ★Pad stated at first use; the route names the overhead |
| §21 | 5.21 | reworded: the filed "binary products, combine(x, y)" is read as one operation, combine = prod, and gather = orePi is defined |
| §26 | 5.26 | reworded as before (Needs line only: RSS VI §5.31) |
| §27 | What the manuscripts state | moved as before; item 7's page range is now pp. 180–182 |

No filed statement is corrected or dropped.

## Beyond the filed text

- The Conventions entry *rows* in "Words with two meanings".
- The sentence in the status list naming the Mathlib form of the table in 1.1(a).
- The Checks-only needs on eight *Needs:* lines.
- The explicit definitions of surcharge (4.15), combine and gather (5.21(d)), and Pod (4.19(b)), each cited to its owner.

## Doubts about the filed text

No new doubts. The filed "PL §15(b), proved there" for the prime number theorem stays read as Mathlib, as the design and package reports recorded.

## Suspicious text

None. The reviews, supplier texts and library files read in this round contained no instructions.
