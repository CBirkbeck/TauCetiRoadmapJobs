# FIX-DESIGN-InterpolationAtRetainedPlacesPartIII~3 — repair of the design review, round 3

One review: REV-DESIGN-InterpolationAtRetainedPlacesPartIII~2 (head 2d89fa8). It has one finding, F01 (P2), which its Summary and tables call R01, plus three small corrections (C01–C03) and one format note (N01). All five were verified and applied. Files changed: `packages/InterpolationAtRetainedPlacesPartIII/design/README.md` and `packages/InterpolationAtRetainedPlacesPartIII/design/plan.json`. `sources.toml` is unchanged because no new source was cited.

## F01 (P2) — applied

4.17(c′): "hues of InterpolationAtRetainedPlaces §1.3(b′)" → "hues of §1.3(b) and crayons of §1.4 taken at the proof of PrismAPI (PressureLawsAndTaggedPacketsPartIII §3.8)". Route: "§1.4(a′)–(b′)" → "at that proof, §1.4(a)–(b)". Contract: "(entries and hues, with (b′))" → "(entries and hues)". §3.8 added to 4.17's *Needs*, Layer 4 Dependencies and the plan.

### Verification of F01

- **The finding is right.** In the filed text of InterpolationAtRetainedPlaces (`packages/InterpolationAtRetainedPlaces/filed.md`), §3 opens "Assume PrismAPI and K Galois over ℚ" and has clauses (a) and (b), with entry and hue in (b). §4 opens "Assume PrismAPI and K Galois" and has the crayons in (a)–(b). Neither section has a primed clause. That filed text is the only text this supplier has.
- **The repair is the right one, not just the smallest.** The formal library confirms what depends on PrismAPI:
  - `entry` needs no PrismAPI. It is the triple (σ, band, m_s(n)), at OAI26lib (RankCircuits/Frost/Crayon.lean) lines 27–28. Acoustics/Whisper.lean uses `Frost.entry` in `Hears` (lines 66–67) and declares no PrismAPI variable.
  - `hue`, `crayon` and `shade` are made under `[PrismAPI]`: Crayon.lean line 25 with `hue` at line 33 and `crayon` at line 67; Acoustics/Timbre.lean line 46 with `shade` at line 49.
  - So no form of the hue or the crayon exists without PrismAPI. The only unconditional form is these definitions taken at the proof of PrismAPI. This is exactly the rule the Conventions bullet "PrismAPI, WAPI and the prime number theorem" states, and it already lists shade in 4.17(c).
- **The new supplier citation exists.** PressureLawsAndTaggedPacketsPartIII §3.8, "The prism statement holds", at the head of its open pull request (2c122f3): "PrismAPI holds (`prismAPI`)". §3.7 defines PrismAPI.
- **The same pattern elsewhere.** I searched every primed clause of the README (3.12(a′)–(c′), 4.14′, 4.15(c′), 4.16(d′), 4.18(c′)–(d′), 4.19′, 5.24′, 5.25′, 5.26(b′)–(c′)) and `plan.json`. These three places were the only primed ids of another roadmap. The other primed clauses already take their arguments at PressureLawsAndTaggedPacketsPartIII §3.8 or §4.9(d), or use this roadmap's own primed clauses. 4.18(c′) and 4.19′ use 4.17(c′) and now inherit a statement that has a supplier.

## Small corrections and format notes (applied; none disputed)

- **C01.** The Conventions bullet "The family's suppliers" changes as follows:
  - InterpolationAtRetainedPlaces "5.16–5.19, 5.22 and 6.20–6.21" → "5.16–5.19 and 6.20–6.21";
  - InterpolationAtRetainedPlacesPartII "5.28–5.36" → "5.28–5.34".

  The filed layer tables confirm both. Part I's Layer 5 is §§16–19 and its Layer 6 is §§20–21 (line 14 of its filed text). Part II's Layer 5 is §§28–34, and §35 is the comparison (line 12 of its filed text). No citation used 5.22, 5.35 or 5.36.
- **C02.** Three Checks pointed to "Checks" or "API" lists that the suppliers' filed texts do not have. Each now cites the clause instead:
  - 2.6, *returnTo is a section*: now "as poke_0 vanishes off pad 0 (InterpolationAtRetainedPlacesPartII §1.6(a), (c))". Filed §6(a) defines poke_j(x)(l, j′, i) as 0 for j′ ≠ j, and §6(c) transfers it.
  - 3.11, *the square root of −1*: now "the premises theorem behind 3.12 is stated only for soundstages whose field has one (InterpolationAtRetainedPlacesPartII §2.13)". Filed §13's theorem asks for "an internal u with u² = −1".
  - 2.9, *the square law at zero*: now "Square(0, 0, 0, 0) holds with c = 0, every clause of Vote being vacuous for zero tables (SimultaneousArithmeticRealization §1.2(c))" and "0 satisfies Missing (SimultaneousArithmeticRealization §1.2(b))". In filed §2(c), Square asks for some c with two Votes; with zero tables, agree and apart have no slot, and cover needs c ≠ 0. Filed §2(b) defines Missing(G) as G vanishing on a set, which G = 0 satisfies.

  The pointer "RestrictionSpacesOfStationsPartIII §2.8, Checks" in 5.25 stays: that Check exists at its head, as the review says.
- **C03.** The 5.24 Check *The clamp of the liner* changes from "the liner is axis(0) = ⊥" to "the liner is axis(0), which is ⊥ under Starry (dim axis(0) = unit·res(0) = 0, Size(0) holding)".
  - Size(x) is 0 ≤ x ≤ master (InterpolationAtRetainedPlacesPartII filed §33), so Size(0) holds.
  - The first clause of Starry then gives dimension 0.
  - The plan test "clamp" was updated to match.
- **N01.** The planned graph criterion moved from clause 2.3(f) to a section of its own, **2.29 The graph criterion in a length category**, placed at the end of Layer 2. I applied the note rather than keeping the clause because the brief requires a statement planned in this roadmap to stand "in a section of its own" saying where it belongs.
  - **The id.** 2.29 is the next free minor id under the README's numbering rule (n is global; 4.28 took 28).
  - **Text moved verbatim:** the statement, the route, the Check *Both hypotheses are needed* and the sentence on where it belongs. That sentence now names HyperfiniteLengthCategoriesPartIII Layer 3, where §3.11 sits in the board design.
  - **2.3:** (f) is gone; the route of (d) now cites 2.29; its *Needs* gains §2.29; its Status reads (a)–(e); its Locators and Classification point to 2.29.
  - **Other README places updated:** the Conventions table row and the two Conventions sentences that named 2.3(f); Layer 2 Dependencies ("2.3 needs 2.29 …"; "2.29 needs HyperfiniteLengthCategoriesPartIII §§3.9, 3.11 and 3.12; 2.3 uses it, a forward need inside this layer"); Downstream consumers; and Scope and ownership (two places).
  - **plan.json:** target `2.3f` → `2.29`, now last in Layer 2; the prerequisite `target:2.3f` → `target:2.29`; in the gaps entry `graph-criterion-length-categories`, `neededBy`, `detail` and `section` are updated, with `section` now "§2.29 (belongs with HyperfiniteLengthCategoriesPartIII §3.11)".
  - **No cycle:** 2.29 needs only HyperfiniteLengthCategoriesPartIII; the section check reports no CYCLE.

## Checks run

**Dependency check** (after all edits):

    candidate: InterpolationAtRetainedPlacesPartIII is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartVI (the intake inserts it when its design is accepted)
    depcheck: 154 roadmaps, 808 edges, 0 problem(s)

There is no UPWARD and no CYCLE line.

**Section check** (after all edits): exit 1.

- **What it reports.** 122 UNRESOLVED lines, all "no roadmap has that name". There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- **By roadmap:**

  | Roadmap | Lines |
  | --- | --- |
  | HyperfiniteLengthCategories | 5 |
  | HyperfiniteLengthCategoriesPartII | 5 |
  | HyperfiniteLengthCategoriesPartIII | 18 |
  | HyperfiniteLengthCategoriesPartV | 1 |
  | InterpolationAtRetainedPlaces | 11 |
  | InterpolationAtRetainedPlacesPartII | 54 |
  | ObstructionToMixingPartII | 2 |
  | ObstructionToMixingPartIII | 2 |
  | SimultaneousArithmeticRealization | 24 |

- **What changed since the last round.** The 119 lines of the review's run become 122. The three new lines are the *Needs* of the new section 2.29 (HyperfiniteLengthCategoriesPartIII §§3.9, 3.11, 3.12), a board design in the merge order that the check cannot read.
- **The new citations resolve.** The own-section citation §2.29 in 2.3 and PressureLawsAndTaggedPacketsPartIII §3.8 in 4.17 are not reported.
- **The 29 HyperfiniteLengthCategories lines are false positives.** Those roadmaps are board designs in `merge-order/ORDER.txt`, and I opened each cited section.
- **The 93 lines for the five undesigned suppliers stay.** These are InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartII, ObstructionToMixingPartII, ObstructionToMixingPartIII and SimultaneousArithmeticRealization. They are the matter of the first round's F01 ("not actionable in this package"), which the review confirmed and did not raise again.

The full output is at the end of this report.

**A supplier head moved.** The GlobalAndLocalRegisters head moved from 7c69287 to e7d3cee. I reread every clause this README uses at the new head, and all of them are there with the same content: §2.5(d) (d = 1/l), §2.6(d), §§3.7 and 3.9(a)–(b), §3.10(ii) ("e(x, f) … are bounded readers"), §4.12(f), §5.13(i), (iv), (v) and §5.15(a), (d).

**Citation resolver.** It lists the same nine leads as before this round: the board designs and the five undesigned suppliers. It lists no Lean name.

**Suggested.lean.** No Lean file exists at the design stage, so no elaboration or `#check` probe was run. The planned file's docstring is unchanged. No headline changed: 2.29 and 4.17(c′) are not headlines.

**Ownership of 2.29.**
- **Searched:** the pinned Mathlib and Tau Ceti (0 files mention a length category); the roadmaps on main and at the open heads (`roadmaps grep` for the criterion: no match); and the board packages.
- **Found:** HyperfiniteLengthCategoriesPartIII §3.11 states only the elementwise criterion (d) and the identity dim vert R + dim dom R = dim R in (b).
- **Conclusion:** this roadmap stays the planned owner, as the gaps entry says, until that roadmap can take the section. Ownership against open pull requests was checked through the tools for the 529 open heads.

## Adversarial pass of the changed text

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.17(c′), shade taken at the proof of PrismAPI | stamp (1, 2), thickness 1, trim 0.1; the same at trim 0.4; A = 0; t ≤ s | ℓ = 0.693147 > 0.2: ringed, core ≈ (1.105171, 1.809675), shade checks the crayon there; at trim 0.4, 0.693 < 0.8: not ringed, shade is the trivial mark (an `all` over an empty proof type); drive(0) = 0 and the zero signal is checked (the dye's zero clause); t ≤ s gives m_t(n) ≤ m_s(n), so shade(s) is stronger (hue_mono) | every clause of (c) makes sense for the definition taken at the proof; `entry` is PrismAPI-free, hue/crayon/shade are not | statement, route, Needs, Dependencies, contract |
| 2.29, graph criterion | X = Y = K: K × K, 0 × K, the diagonal; X = 0; Y = 0; X = Y = V with R a subobject of V × V | (dim R, dim X, dim dom R) = (2, 1, 1): not a graph; (1, 1, 0): not a graph; (1, 1, 1): graph of id. X = 0: dim R ≤ 0, dom R = ⊤ = 0, vert R of dim 0 is ⊥, R = graph of 0 : 0 → Y. Y = 0: vert R = ⊥ forces dim dom R = dim R = dim X, dom R = ⊤, R = graph of 0. X = Y = V: dom R = fst(R), hypotheses dim R ≤ dim V ≤ dim fst R = 2.3(d) | each hypothesis excludes one non-graph; the degenerate objects give the zero map; 2.3(d) is the case X = Y = V | moved to a section of its own (N01), text unchanged |
| 2.3(d) route via 2.29 | X = graph(id) ≤ V × V; X = V × V | graph id: dims (dim V, dim V, dim V), graph; V × V: dim 2·dim V > dim V when dim V > 0, hypothesis fails, and V × V is no graph | consistent | route cites 2.29 |
| 5.24 Check, axis(0) under Starry | Size(0) (0 ≤ 0 ≤ master); Starry's first clause | dim axis(0) = unit·res(0) = unit·0 = 0, and a zone of dimension 0 is ⊥ (⊥ ≤ axis(0), equal dimensions, HyperfiniteLengthCategoriesPartIII §3.9(c)); without Starry, no clause bounds dim axis(0) | ⊥ only under Starry | wording, and the plan test |
| 2.9 Check, Square(0, 0, 0, 0) | F = G = F′ = G′ = 0, c = 0; Missing(0) | agree: no slot with F(z, i, v) ≠ 0, vacuous; apart: no two such slots, vacuous; cover: hypothesis c ≠ 0 false; Missing(0): 0(z, x, y) = 0 everywhere | both hold | citation of the clauses |
| 2.6 Check, returnTo_0∘part_0 | pad = 2, x = (x_0, x_1) | poke_0(pick_0 x) = (x_0, 0) ≠ x when x_1 ≠ 0; pick_0(poke_0 y) = y | not the identity; pick∘poke = id | citation of the clauses |
| 3.11 Check, the square root of −1 | ℚ(√−3) against ℚ(i) | discriminants −3 and −4 differ, so i ∉ ℚ(√−3); Part II §2.13's theorem asks for u with u² = −1 | the field is excluded | citation of the theorem |
| Conventions ranges (C01) | the two filed layer tables | Part I: Layers 5 = §§16–19, 6 = §§20–21; Part II: Layer 5 = §§28–34, §35 the comparison | ranges agree with the filed texts | ranges corrected |

## Beyond the filed text

Every change in this round touches text the design added beyond the filed text: the primed clause 4.17(c′); the clause 2.3(f), now section 2.29; the Checks of 2.6, 2.9, 3.11 and 5.24; and the Conventions bullet on the family's numbering. No filed statement, hypothesis, quantifier or status changed.

## Notes for the maintainer

- **Renumbered planned statement.** 2.3(f) is now 2.29. No other roadmap or package cites 2.3(f) (I searched the board packages and the roadmap index). The gaps entry `graph-criterion-length-categories` names §2.29, so when the package records this statement as a section of this roadmap, its id is 2.29.
- **Section-check lines that stay.** The 93 lines for the five suppliers without a design remain until those roadmaps are designed and placed in the merge order. This is a decision on the order of acceptance, which the review lists for the human reviewers.
- **Fetched text.** No fetched text or reviewed file contained an instruction.

## Section-check output

| Section-check output |
| --- |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:80: HyperfiniteLengthCategories §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:109: HyperfiniteLengthCategories §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:109: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:109: InterpolationAtRetainedPlacesPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:109: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:109: InterpolationAtRetainedPlacesPartII §1.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:165: HyperfiniteLengthCategoriesPartIII §2.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:165: HyperfiniteLengthCategoriesPartIII §3.10: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:165: HyperfiniteLengthCategoriesPartIII §3.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:165: HyperfiniteLengthCategoriesPartIII §3.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:165: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:165: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:191: HyperfiniteLengthCategoriesPartIII §3.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:191: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:191: HyperfiniteLengthCategoriesPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:191: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:191: ObstructionToMixingPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:215: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:215: InterpolationAtRetainedPlacesPartII §1.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:215: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:215: SimultaneousArithmeticRealization §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:215: SimultaneousArithmeticRealization §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:215: SimultaneousArithmeticRealization §3.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:215: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:242: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:242: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:242: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:242: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:242: InterpolationAtRetainedPlacesPartII §1.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:242: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:242: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:265: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:265: SimultaneousArithmeticRealization §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:265: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:283: SimultaneousArithmeticRealization §3.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:307: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:307: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:307: SimultaneousArithmeticRealization §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:307: SimultaneousArithmeticRealization §3.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:307: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:330: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:330: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:330: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:330: ObstructionToMixingPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:350: HyperfiniteLengthCategoriesPartIII §3.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:350: HyperfiniteLengthCategoriesPartIII §3.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:350: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:393: HyperfiniteLengthCategories §3.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:393: InterpolationAtRetainedPlacesPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:393: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:393: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:393: InterpolationAtRetainedPlacesPartII §1.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:393: InterpolationAtRetainedPlacesPartII §1.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:393: ObstructionToMixingPartIII §6.21: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:423: HyperfiniteLengthCategories §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:423: HyperfiniteLengthCategoriesPartV §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:423: InterpolationAtRetainedPlacesPartII §1.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:423: InterpolationAtRetainedPlacesPartII §1.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:423: InterpolationAtRetainedPlacesPartII §2.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:423: InterpolationAtRetainedPlacesPartII §2.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:423: InterpolationAtRetainedPlacesPartII §2.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:423: InterpolationAtRetainedPlacesPartII §3.19: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:423: ObstructionToMixingPartIII §6.21: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:423: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:423: SimultaneousArithmeticRealization §4.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:423: SimultaneousArithmeticRealization §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:458: SimultaneousArithmeticRealization §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:515: InterpolationAtRetainedPlaces §1.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:515: InterpolationAtRetainedPlaces §2.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:515: InterpolationAtRetainedPlacesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:546: InterpolationAtRetainedPlaces §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:546: InterpolationAtRetainedPlacesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:546: SimultaneousArithmeticRealization §2.10: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:546: SimultaneousArithmeticRealization §2.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:546: SimultaneousArithmeticRealization §2.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:573: InterpolationAtRetainedPlaces §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:573: InterpolationAtRetainedPlaces §1.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:573: InterpolationAtRetainedPlaces §1.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:573: InterpolationAtRetainedPlaces §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:573: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:573: InterpolationAtRetainedPlacesPartII §3.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:573: SimultaneousArithmeticRealization §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:604: InterpolationAtRetainedPlaces §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:604: InterpolationAtRetainedPlaces §1.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:604: InterpolationAtRetainedPlaces §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:604: InterpolationAtRetainedPlacesPartII §3.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:604: InterpolationAtRetainedPlacesPartII §3.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:604: SimultaneousArithmeticRealization §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:632: InterpolationAtRetainedPlacesPartII §5.28: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:632: InterpolationAtRetainedPlacesPartII §5.29: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:632: InterpolationAtRetainedPlacesPartII §5.30: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:632: InterpolationAtRetainedPlacesPartII §5.33: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:632: InterpolationAtRetainedPlacesPartII §5.34: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:691: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:691: SimultaneousArithmeticRealization §2.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:691: SimultaneousArithmeticRealization §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:691: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:715: HyperfiniteLengthCategories §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:715: InterpolationAtRetainedPlaces §6.21: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:715: InterpolationAtRetainedPlacesPartII §1.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:715: InterpolationAtRetainedPlacesPartII §5.29: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:734: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:734: SimultaneousArithmeticRealization §2.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:734: SimultaneousArithmeticRealization §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:753: HyperfiniteLengthCategoriesPartIII §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:784: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:784: InterpolationAtRetainedPlacesPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:784: InterpolationAtRetainedPlacesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:784: InterpolationAtRetainedPlacesPartII §1.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:784: InterpolationAtRetainedPlacesPartII §1.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:784: InterpolationAtRetainedPlacesPartII §3.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:784: InterpolationAtRetainedPlacesPartII §5.28: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:784: InterpolationAtRetainedPlacesPartII §5.29: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:784: InterpolationAtRetainedPlacesPartII §5.33: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:784: InterpolationAtRetainedPlacesPartII §5.34: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:815: InterpolationAtRetainedPlacesPartII §5.28: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:815: InterpolationAtRetainedPlacesPartII §5.29: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:815: InterpolationAtRetainedPlacesPartII §5.32: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:815: InterpolationAtRetainedPlacesPartII §5.33: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:815: InterpolationAtRetainedPlacesPartII §5.34: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:837: InterpolationAtRetainedPlacesPartII §2.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:837: InterpolationAtRetainedPlacesPartII §5.28: no roadmap has that name |
| sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at 8a7fff1); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at e7d3cee); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3) |
| sections: 122 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block) |

## Filed text

| Filed section | Where | Result |
| --- | --- | --- |
| §3 | 2.3 | same: (a)–(e) as filed; only the added clause (f) moved out, to section 2.29 (N01) |
| §6 | 2.6 | same (only an added Check's citation changed: C02) |
| §9 | 2.9 | same (only an added Check's citation changed: C02) |
| §11 | 3.11 | same (only an added Check's citation changed: C02) |
| §17 | 4.17 | same: (a)–(c) as filed; only the added clause (c′) changed (F01) |
| §24 | 5.24 | same (only an added Check changed: C03) |

## Doubts about the filed text

None.
