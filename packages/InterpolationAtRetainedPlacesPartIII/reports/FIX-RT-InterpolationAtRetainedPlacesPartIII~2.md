# FIX-RT-InterpolationAtRetainedPlacesPartIII~2

Repair of red-team round 2 (passes a and b) on the package of InterpolationAtRetainedPlacesPartIII. Both passes accepted the roadmap and raised no finding (no R or F item). They raised two small corrections and four format notes. Pass a's C02 and pass b's N03 are the same item, so there are six distinct items. Every item was checked against its source and all six are applied; none is disputed. Each has a section below, so that the answers can be checked. The evidence follows the sections.

## RT-InterpolationAtRetainedPlacesPartIII~2a/C01 (small correction) — applied

4.19(b) "then Sharp_v(k), with the limit" → "then Sharp_v(k) (InterpolationAtRetainedPlacesPartII §1.7(c)), with the limit". "InterpolationAtRetainedPlacesPartII 1.7" is added to the *Needs:* line of 4.19 and to its Dependencies sentence. The contracts already list §§1.1–1.9 of that roadmap ("notes and Sharp").

## RT-InterpolationAtRetainedPlacesPartIII~2a/C02, RT-InterpolationAtRetainedPlacesPartIII~2b/N03 (small correction) — applied

"ObstructionToMixingPartIII 6.21" → "ObstructionToMixingPartIII §6.21" in four places: the *Needs:* lines of 3.11 and 3.12 and both Dependencies sentences of Layer 3. In Conventions ("The family's suppliers"), the name leaves the list of roadmaps cited without a sign, and one sentence is added: "ObstructionToMixingPartIII is cited with the section sign everywhere."

## RT-InterpolationAtRetainedPlacesPartIII~2a/N01 (format note) — applied

5.26(b): "Provisions(z.p) …, Starry(run) and Colored(p) give some k with Fair(boat(p, k))" → "if Provisions(z.p) … and Starry(run), then for every printing p of sheets(run) with Colored(p) some k has Fair(boat(p, k))".

## RT-InterpolationAtRetainedPlacesPartIII~2a/N02 (format note) — applied

In `sources.toml`, "2.29" is added to the `cited_for` list of OAI26lib, between "2.10" and "3.11".

## RT-InterpolationAtRetainedPlacesPartIII~2b/C01 (small correction) — applied

4.28(a) now opens by defining a finite place as v = (p, ι_v), with ι_v : K → ℂ_p a ring map, as in PressureLawsAndTaggedPackets §2.5. Distinct embeddings over one prime ideal are distinct places, so exactly D lie over each prime p. In the route of (b), "every place v over p" gains "(one of the D pairs (p, ι_v) of (a))". A new Check, "Places are embeddings, not prime ideals", tells the two senses apart. In the contracts, PressureLawsAndTaggedPackets §2.5 now lists "finite places v = (p, ι_v)".

## RT-InterpolationAtRetainedPlacesPartIII~2b/N01 (format note) — applied

4.18(a) now reads "…with tix = (n + 1)^(−2) and s the parameter of the dial of z (SimultaneousArithmeticRealization §2.7, as in 4.13; not a stamp)". The route of (b) adds "s the dial's parameter as in (a)". The statement now cites SimultaneousArithmeticRealization §2.7, so "SimultaneousArithmeticRealization 2.7" is added to 4.18's *Needs:* line and to its Dependencies sentence.

## RT-InterpolationAtRetainedPlacesPartIII~2b/N02 (format note) — applied

5.21(d): "orePi(x) on many(W)" → "orePi(x) on the product register many(W) of GlobalAndLocalRegisters §3.7(b)". "Words with two meanings" gains an entry *many*: many(a) of 2.4(b) is a block map, and many(W) of 5.21(d) is a product register. The GlobalAndLocalRegisters contract now lists "the product register many(W)". §3.7 was already on 5.21's *Needs:* line.

## Evidence for the items above

**2a/C01.** In the accepted design of InterpolationAtRetainedPlacesPartII (`packages/InterpolationAtRetainedPlacesPartII/design/README.md`), §1.7(c) defines the following:
- Limit(u, b) = ★Limit(item u, b);
- Sharp(u): some b has Limit(u, b) and b ≤ₐ[G] rate(mask u);
- the rate of a mark at its key.

The route of 4.19(b) ("Limit(item k, b) … b ≲ rate(mask k)") is exactly that definition. Sections 2.9(c), 2.10 and 3.11(d) already cite §1.7(c) for Sharp, with 1.7 on their *Needs:* lines. No other section of the README uses Sharp. The edge to InterpolationAtRetainedPlacesPartII already existed, so the merge order does not change.

**2a/C02, 2b/N03.**
- ObstructionToMixingPartIII is an open roadmap pull request (#9311, head d047899). Its README has `### 6.21 The veto`: (b) is Veto(L, e, S) and (d) is the goal, as 3.11(e) and 3.12(c) use them.
- After the change, the section check lists "ObstructionToMixingPartIII (#9311 at d047899)" among the roadmaps it read, and reports 0 findings. Before, it did not list that roadmap, so the id was never checked.
- The roadmap is in the merge order before this one.
- The other eight roadmaps of the Conventions list are still board-only, and their form stays.

**2a/N01.** OAI26lib Ga/TicketHall.lean, `Launch` (at commit 25d68c0; lines 29–31 of the worker's extraction): "Provisions z.p → z.Starry → ∀ p : Printing z.sheets, z.Colored p → ∃ k, Fair (z.boat p k)". The repair states this quantifier order. z.p, the production of the playhouse, is a different object from the printing p, and the text keeps them apart.

**2a/N02.** The Locators line of 2.29 reads "OAI26lib Ar/Alto.lean (isGraph, …)".

**2b/C01.**
- PressureLawsAndTaggedPackets at its open head (#7656) defines a finite place in Conventions ("Embeddings") as a pair v = (p, ι_v) with ι_v : K → ℂ_p a ring map, distinct embeddings over the same prime ideal being distinct places. Its §2.5 opens "Let v = (p, ι_v) be a finite place".
- PressureLawsAndTaggedPacketsPartIV §3.6, step 2 of the route of (b) (#8422), says that each p has n_K embeddings into ℂ_p, and averages over the n_K colours.
- K/ℚ is separable of degree D and ℂ_p is algebraically closed of characteristic 0, so Hom(K, ℂ_p) has exactly D elements for every p, ramified or not.

**2b/N01.** OAI26lib Ac/Released.lean (at commit 25d68c0; lines 17–20 of the worker's extraction): `Scenery.Curtained` has the field `trim : z.tix + z.dial.s^5 ≤ z.trim`, so s is the dial's parameter. The same s appears in 4.13's route (H^10000 ≤ 1/s, ε ≤ s^(10^6), SimultaneousArithmeticRealization §2.7).

**2b/N02.**
- GlobalAndLocalRegisters §3.7(b) (open head #9167): for I small at G and a legal family w of registers, many(w) = pi₀(skeleton w), the transferred product.
- InterpolationAtRetainedPlaces §6.21(a) (accepted design) puts orePi(x) in Ore(many(W)) (GlobalAndLocalRegisters §3.7).
- The library's gather (Ga/Feed.lean at commit 25d68c0, lines 87–90 of the worker's extraction) lands in `Knobs.pi W`.
- 2.4(b)'s many(a) is the block map of HyperfiniteLengthCategoriesPartIII §4.15(c), another object.

## New supplier citations (changed sections)

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.11 | ObstructionToMixingPartIII §6.21 | open head (#9311) | yes | (b) Veto, used in 3.11(e) |
| 3.12 | ObstructionToMixingPartIII §6.21 | open head (#9311) | yes | (d) the goal, a hypothesis of 3.12(c) |
| 4.18 | SimultaneousArithmeticRealization 2.7 | open design submissions only (no accepted text; the reviews read it there) | yes, as the reviews report: the dial has the parameter s with H^10000 ≤ 1/s | the s of Curtained |
| 4.19 | InterpolationAtRetainedPlacesPartII 1.7 | board design | yes | (c) Limit, Sharp, rate of a mark |
| 4.28 | PressureLawsAndTaggedPackets §2.5 | open head (#7656) | yes | finite places v = (p, ι_v), already on the line |
| 5.21 | GlobalAndLocalRegisters §3.7 | open head (#9167) | yes | (b) many(w), already on the line |
| 5.26 | RestrictionSpacesOfStationsPartVI §1.2 | open head (#9166) | yes | Fair, unchanged citation |

## The adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| finite places, 4.28(a) | ℚ(i), p = 5 (split), p = 3 (inert), p = 2 (ramified); ℚ, any p | Hom(ℚ(i), ℂ_p) has 2 elements in each case: i ↦ ±√−1 ∈ ℚ_5, ∈ ℚ_9, ∈ ℚ_2(i). Prime ideals over p: 2, 1, 1. For ℚ: 1 place over each p, D = 1 | "exactly D over each p" holds for every p; it would fail for prime ideals at p = 3 | defined |
| averaging, route of 4.28(b) | ℚ(i), entry of colour τ, p ≡ 3 mod 4 in its window | Both places have Frob = c. σ = cτ fits at both (c·cτ = τ) and the other colour at neither. Sum over colours 2·coin + 0, mean coin. Prime-ideal reading: (coin + 0)/2 = coin/2 | holds as the route states; 1/f short in the other reading | new Check |
| averaging, general | K Galois of degree D, p unramified with residue degree f | Each of the D places fits exactly one colour per entry, so the sum over colours is D·coin and the mean is coin. With D/f prime ideals, the mean is coin/f | agrees with PressureLawsAndTaggedPacketsPartIV §3.6(b) step 2 | none |
| Launch, 5.26(b) | Colored(p) false for every p; Starry false | The first reading is vacuously true, matching the library (∀ p, Colored p → …). With Starry false the implication holds trivially in both readings. The old wording, read existentially in p, would ask for one printing only | quantifier fixed to the library's | reworded |
| Curtained, 4.18(a) | N = 10^6, s ≤ H^(−10000) | s^5 ≤ H^(−50000), so tix + s^5 ≤ trim asks a margin of at most (n + 1)^(−2) + H^(−50000). Reading s as a stamp s_f would make s^5 meaningless (a stamp is a band with a thickness) | the dial reading is the only one that types | named |
| Sharp, 4.19(b) | the Check of 4.19 (cube(0)) | b = (2·Ej_14 + 1)/n against rate(mask k) at G_v: tiny, so b ≲ rate(mask k) as §1.7(c) asks | unchanged | citation added |
| many(W), 5.21(d) | the empty family; a family of two registers | many(∅) is the transfer of the empty product, the empty register; many(W₁, W₂) ≅ pair(W₁, W₂); zone(gather x) = zone(x₁) × zone(x₂) | agrees with GlobalAndLocalRegisters §3.7(b) and InterpolationAtRetainedPlaces §6.21(a) | named |

## Checks run

**Elaboration of `Suggested.lean`** (unchanged this round; it declares nothing, so there are no `#check @name` signatures to compare). Run from the content checkout with `lake env lean` on the file: exit 0, no messages, 5.5 s.

**Dependency check:**

    depcheck: 160 roadmaps, 852 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

**Section check:**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at e7d3cee); SimultaneousFeasibilityOfPrices (#8975 at 2c1a1af); ObstructionToMixingPartIII (#9311 at d047899); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 493e61a); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3)
    sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The brief listed no gate failures.

## For the maintainer

- This round changed no Lean name and renamed no section. `additions.json` and `design/plan.json` are unchanged, and the two planned statements stay sections 2.29 and 4.28 of this roadmap.
- **Signs still to restore at the port.** Eight roadmaps are still written bare: HyperfiniteLengthCategories and its Parts II, III and V, InterpolationAtRetainedPlaces and its Part II, ObstructionToMixingPartII and SimultaneousArithmeticRealization. At the port these get section signs, and the sentence in Conventions shrinks with them. ObstructionToMixingPartIII is already signed.
- **No accepted text for SimultaneousArithmeticRealization.** Its 2.7 is now also cited by 4.18, beside 4.13.
- **Ownership and sources.** This round added no construction. The finite place is the convention of PressureLawsAndTaggedPackets, which is cited, not restated, so no ownership search was needed. No source was fetched, and `needs-references.toml` was not written.

## Beyond the filed text

- 4.28(a): the definition of a finite place as an embedding pair, and the Check "Places are embeddings, not prime ideals". 4.28 is a section of this roadmap that the design planned; it is not a filed section.
- Conventions: the *many* entry under "Words with two meanings", and the sentence on how ObstructionToMixingPartIII is cited.
- The supplier contracts now list finite places under PressureLawsAndTaggedPackets §2.5, and the product register many(W) under GlobalAndLocalRegisters §3.7.

## Doubts about the filed text

None.

## Filed text

| filed section | where | state |
| --- | --- | --- |
| §11 | 3.11 | same; only the sign of the ObstructionToMixingPartIII citation on its *Needs:* line changed |
| §12 | 3.12 | same; only the sign of the ObstructionToMixingPartIII citation on its *Needs:* line changed |
| §18 | 4.18 | reworded: filed (a) "tix + s^5 ≤ trim" now says that s is the dial's parameter; statement unchanged |
| §19 | 4.19 | same; a locator for Sharp_v(k) added in (b) |
| §21 | 5.21 | same; in (d), many(W) is named as the product register of GlobalAndLocalRegisters §3.7(b) (wording from the round-1 repair of 1a/C04) |
| §26 | 5.26 | reworded: filed (b) "Provisions(z.p), Starry and Colored(p) give some k with Fair(boat(p, k))" now quantifies p explicitly ("for every printing p of sheets(run) with Colored(p)"), as the library's Launch does |
