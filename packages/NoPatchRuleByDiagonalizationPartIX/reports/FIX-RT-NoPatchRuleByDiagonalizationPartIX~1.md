# FIX-RT-NoPatchRuleByDiagonalizationPartIX~1: repair of red-team round 1

Both passes accept the roadmap. Neither raises a finding (no R or F). Pass a raises six small corrections (C01–C06) and three format notes (N01–N03). Pass b raises one format note (N01), which overlaps with a/N03. All are applied below; none is disputed. `Suggested.lean` is unchanged. Edits: `packages/NoPatchRuleByDiagonalizationPartIX/README.md` and the locator of `packages/NoPatchRuleByDiagonalizationPartIX/sources.toml`.

## RT-NoPatchRuleByDiagonalizationPartIX~1a/C01 (small correction) — applied

Route of 1.2: "(1.3(iii) there)", "(1.3(ii))", "(1.4)", "(1.3(iv))", "(1.8(a))", "(2.2)", "(2.3)" → "(NoPatchRuleByDiagonalizationPartIV §1.3(iii))", … "(NoPatchRuleByDiagonalizationPartIV §2.3)". I checked each at the head of NoPatchRuleByDiagonalizationPartIV (ebd31d1), and each states the quoted cost. Pattern: no other route of the README cites another roadmap by bare numbers. The "its §3.5" style in the Conventions refers by name to the roadmap of the same sentence.

## RT-NoPatchRuleByDiagonalizationPartIX~1a/C02 (small correction) — applied

Needs of 4.3: added "NoPatchRuleByDiagonalizationPartVIII §0.1". Layer 4 Dependencies: added "and its Checks use the environment sockets of NoPatchRuleByDiagonalizationPartVIII §0.1". Pattern: I also updated the Scope entry and the supplier contract for that section to name the Checks of 4.3. §0.1 at head 843b75d states that a map realises environment sockets iff each is the environment of the labelling by centres, including "every labelling realises its own environments", which is what the Checks use.

## RT-NoPatchRuleByDiagonalizationPartIX~1a/C03 (small correction) — applied

Two changes, as asked:
- NoPatchRuleByDiagonalizationPartII §5.1: "(6.1, 7.1, 7.2)" → "(7.1, 7.2)".
- NoPatchRuleByDiagonalizationPartIV: "§§4.1, 4.2 and 4.6" → "§§4.2 and 4.6". The zero vector at cost 0 is in the opening of §4.2.

Pattern: I compared every contract use-list mechanically with the `*Needs:*` lines and corrected the rest.
- NoPatchRuleByDiagonalization §1.4: "Layers 1, 2, 4, 8–10" → "Layers 1, 2, 4, 6, 8 and 9". No section of Layer 10 cites it, and 6.1 does.
- NoPatchRuleByDiagonalizationPartIV §§1.3–1.8: "Layers 1, 2, 9, 10" → "1.2, 9.3, 10.1". No section of Layer 2 cites them.
- Uses that the lists left out are added: base §1.3 (3.2), base §3.3 (Layer 6), base §4.1 (Layer 5), Part IV §§2.1–2.3 (Layers 1, 4), Part VII §0.1 (6.5), PlanarPricesInPositiveCharacteristic §2.2 (Layer 7).

## RT-NoPatchRuleByDiagonalizationPartIX~1a/C04 (small correction) — applied

Locator line of 1.1: "(GA) at a budget is the class Graded.Numeric there" → "The class (GA) is the class Graded.Numeric there, whose clauses range over every budget; (GA) at one budget is defined here."

Checked at OAI26lib, D/SeparatorGraded.lean at commit 25d68c0, `class Numeric`. Its field `fin` quantifies over every `Budget`. Its other fields quantify over every `Source`, and each `Source` carries its budget. The line of 1.3 already said this correctly.

## RT-NoPatchRuleByDiagonalizationPartIX~1a/C05 (small correction) — applied

Tau Ceti contract: "Tau Ceti has no derivations, presentations, soups, looms or port maps" → "no derivations of bits by Boolean gates and no presentations of sets by codes of bits (the bit language of NoPatchRuleByDiagonalization §1.4; the `TauCeti.Propositional.Derivable` of Tau Ceti is derivability of clauses by resolution, another notion), and no soups, looms or port maps."

Checked at the pin:
- `TauCeti/Logic/Propositional/Resolution.lean:157` declares `inductive Derivable` in `namespace TauCeti.Propositional`.
- Pattern: "presentations" had the same flaw. Tau Ceti has `Presentation` structures for adic spaces and for Grothendieck groups, so that word is qualified too.
- A grep finds no soups, looms or port maps (only "transport map" matches) and no Boolean circuits (only `circuitSimplex`).

## RT-NoPatchRuleByDiagonalizationPartIX~1a/C06 (small correction) — applied

Summary: "is a *loom*: a sum over multisets of labels that weave into a map passing tests of radius one" → "is a *loom*: its value at an input adds one weighted term for each multiset of labels that meets the loom's checks there and labels some port map with the loom's local test holding at every vertex". This was checked against the definition of NoPatchRuleByDiagonalization §3.5 (head 665c444): weavable, valid, and value as a sum over valid multisets.

## RT-NoPatchRuleByDiagonalizationPartIX~1a/N01 (format note) — applied

DiskSpec was added to the list of files in the References entry ("…, DiskCable, DiskSpec and Final") and to the locator of `sources.toml` ("PhaseAWeave, DiskCable and DiskSpec (Layer 7)"). D/DiskSpec.lean at commit 25d68c0 declares `class SparseGenus`. Pattern: every other `D/<file>.lean` the README names is already in the list.

## RT-NoPatchRuleByDiagonalizationPartIX~1a/N02 (format note) — applied

API of 1.1: deleted "what holds at grade n holds at every higher grade (the first rule of 1.2);". 1.2 states it as its first target, and 1.2's needs cover it. The other API items of 1.1 do not depend on 1.2.

## RT-NoPatchRuleByDiagonalizationPartIX~1a/N03, RT-NoPatchRuleByDiagonalizationPartIX~1b/N01 (format note) — applied differently

The sampling of the old Checks is recorded nowhere, so no generator or seed can be named. I did not just drop the counts. I replaced each sample with an exhaustive enumeration that a reader can recompute. The statements tested are unchanged.

- **4.1.** "5,000 random multisets … (3,820 balanced)" became the following. Over three keys there are 6,561 records. Among the 21,533,203 multisets of at most two records, the inequalities hold exactly for the 577,135 balanced ones. Of these, 453,879 are pairs of records neither of which is balanced alone, so the inequalities cannot be checked record by record.
- **4.3.** "3,000 random maps … equality in 1,280" became the following. Take every port map on at most three vertices (10, 764 and 140,152 maps), every labelling by two labels, and every key map of the records to three keys: 30,015,468 cases. There are 0 violations. Equality holds in 22,473,516 cases and the inequality is strict in 7,541,952. A strict witness is given and recomputed by hand. The bound without the factor 2 fails in 20,997,816 cases.

The two scripts are in the job's scratch directory, not in the package. The 4.1 count was confirmed by a second method (a histogram of the charge vectors). The 4.3 count was confirmed against a direct enumeration of every key map for n ≤ 2 (26,652 cases, identical tallies).

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Summary, loom clause | definition of NoPatchRuleByDiagonalization §3.5; the loom with no marks; the empty multiset | value = Σ over valid μ of ω_φ(Σ exponent)·Π weight; valid = weavable + marks + charge + size + exponents; no marks: no valid μ, value 0; empty multiset: weavable (labels the empty map), valid at no input since N ≥ 1 marks are required | clause agrees with the definition, both terms ("checks", "local test") as in 5.1 | C06 |
| 1.1 locator sentence | class Numeric, fields fin, val, add, scale, lt, le, eq | fin: ∀ b : Budget; the other six: ∀ S : Source, with S.b the budget | the class is "(GA) at every budget"; at one budget it is not a library notion | C04 |
| 1.2 route citations | each cited Part IV clause at head ebd31d1 | §1.3(ii) ¬ at k + 1; §1.3(iii) ∧, ∨, → at k + l + 1; §1.3(iv) selector at k + l + m + 1; §1.4 ∀, ∃ at #I·(k + 1); §1.8(a) len c·(k + l + 2) and len c·(k + 2); §2.2 product k + l + 1, family #I·(k + 1); §2.3 components | every quoted cost equals the cited clause | C01 |
| 4.1 Check (new counts) | keys {a, b, c}; 0, 1 and 2 records | 1 + 6,561 + C(6,562, 2) = 21,533,203 multisets; balanced: 1 + 495 + 576,639 = 577,135 (histogram method: ordered pairs O with d + d′ = 0, (O − 495)/2 + 495 = 576,639); charge ≤ 0 everywhere ⇔ balanced in all 21,533,203; pairs of unbalanced records that are balanced 453,879 = 576,639 − C(496, 2) = 576,639 − 122,760 | true; the record-by-record variant is refuted | N03/N01 |
| 4.3 Check (new counts) | n = 1, 2, 3 vertices; two labels; key maps to three keys | cases 60 + 26,592 + 29,988,816 = 30,015,468; equality 60 + 23,904 + 22,449,552 = 22,473,516; strict 0 + 2,688 + 7,539,264 = 7,541,952; sum 30,015,468; violations 0; factor-1 failures 20,997,816 | true; n ≤ 2 matches the direct enumeration | N03/N01 |
| 4.3 strict witness | u, v labelled λ; (u, 3)–(v, 3); (v, 1)–(v, 2); keys distinct | records differ (port 1 of v records (λ, 2), of u (λ, 1)); crossing sockets ((λ, 3), (λ, 3)) are self-reverse, pulse 0; the loop's sockets at v cancel; left 0, right 2·2 = 4 | 0 < 4, strict | N03/N01 |
| 4.3 edge Check against the new Check | λ ≠ μ, (u, 0)–(v, 0), distinct keys | left 4, crossing 2; 4 ≤ 4, and 4 > 2 · 1 | consistent: an equality, and among the factor-1 failures | none |
| 4.3 needs, PartVIII §0.1 | statement at head 843b75d | "every labelling ℓ of G realises the family of environments of ℓ" | states what the Checks use; PartVIII is 573 in the merge order, this roadmap 576 | C02 |
| Contract use-lists | every `*Needs:*` line parsed, 44 (roadmap, section) pairs | e.g. base §1.4 cited by 1.1, 1.2, 2.1, 4.2, 6.1, 8.1, 9.2, 9.3 (no Layer 10); Part IV §1.x by 1.2, 9.3, 10.1 (no Layer 2) | every list now equals its needs lines | C03 |
| Tau Ceti contract | pin: Resolution.lean:157; grep for soup, loom, port map, circuit | `Derivable` = resolution derivations of clauses; `Presentation` only for adic spaces and Grothendieck groups; no soup, loom or port map | qualified claim true at the pin | C05 |

## Checks run

- **Elaboration.** `lake env lean packages/NoPatchRuleByDiagonalizationPartIX/Suggested.lean` (from the content checkout) exits with 0. It prints six warnings "declaration uses `sorry`" (lines 748, 753, 773, 900, 908, 921: the six theorems) and no error. `Suggested.lean` is unchanged in this round. No `#check @name` re-run was needed: the elaborated signatures on record (105 declarations, 0 lost binders) still apply.
- **Dependency check.**

      depcheck: 103 roadmaps, 454 edges, 0 problem(s)

- **Sections check.**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalizationPartIII (#8230 at 8427a1f); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalizationPartVII (#8160 at a61e54b); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartV (#8014 at a594509)
      sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Citations.** `roadmaps resolve` on the README finds no cross-roadmap citation and no Lean name that is found nowhere. It does not check Lean names outside TauCetiRoadmap. I checked the one new library name, `TauCeti.Propositional.Derivable`, at the pin by hand (above).

## For the maintainer

- No Lean name changed, no section id changed, and no target was added or removed. The roadmaps that cite this one (NoPatchRuleByDiagonalizationPartX) are unaffected.
- The one new supplier edge is NoPatchRuleByDiagonalizationPartVIII §0.1 from 4.3. 5.4 already cited that section, so it adds no supplier.
- `additions.json` stays `{"additions": []}`, and `design/plan.json` is unchanged.
- No new source was cited. The sentences changed here cite no fact from the literature. Their only source is OAI26lib, as before.
- The question both passes asked, about how the random samples were drawn, has no answer in the package's records. The Checks no longer depend on it.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1 (graded arithmetic) | 1.1, 1.2 | same; only the locator sentence of 1.1 (C04), one API item of 1.1 that restated 1.2 (N02) and the citations in the route of 1.2 (C01) changed |
| §4 (socket charges) | 4.1–4.3 | same statements; the filed Check "3,000 random multisets … 3,000 random port maps" is carried as exhaustive enumerations over stated small families (N03/N01); 4.3 now cites NoPatchRuleByDiagonalizationPartVIII §0.1 for its Checks (C02) |

## Beyond the filed text

No new targets. Beyond the filed text are the computed counts of the two exhaustive Checks of 4.1 and 4.3, including the strict witness and the factor-1 failures. The corrected use-lists of the supplier contracts are bookkeeping and state nothing new.

## Doubts about the filed text

None new.
