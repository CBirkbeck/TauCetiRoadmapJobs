# Review of NoPatchRuleByDiagonalizationPartVI (pull request #8013 at 3c9d4af)
**Verdict:** accepted

**Summary.** Accepted: the ownership clarification matches the cited statements and leaves the mathematical targets unchanged. There is one small correction to the PR summary's quantifiers and one remaining format note, neither blocking. The previous licence question remains for human review.

## C01 — The PR summary omits the large-width restriction from the crossing-to-patch theorem

The `roadmap-summary` block says “every patch with at most K vertices, rules small at width w and s ≥ 1 distinct darts as legs” has the stated expansion, without restricting w. The headline in `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md`, line 11, and §5.4(c), line 514, instead require CR and sufficiently large w. Replace the sentence's opening condition with “Assuming CR, for each K and all L, H ∈ ℕ, for all sufficiently large w,” and retain the description of the expansion. This also makes clear that the premise is the quantified crossing rule of §1.1, rather than an approximation at one width.

## N01 — AlmostPeriodicityAndBohrSets still omits this consumer

The downstream-consumer list in `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/README.md`, line 1295, could name NoPatchRuleByDiagonalizationPartVI §3.1 as using §5.6. SymbolicMethodAndCombinatorialClasses now has its corresponding entry.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no P1 or P2 findings. Its remarks are accounted for below using their original identifiers.

- C01 — repaired: the Validation paragraph now identifies both supplier folders and the fingerprint-change record; the description also discloses the additional SymbolicMethodAndCombinatorialClasses edits.
- C02 — not repaired: deferred (D01).
- C03 — repaired: README line 570 identifies the five PlanarPricesInPositiveCharacteristic statements as instances and maps each to its general target here.
- N01 — partly repaired: SymbolicMethodAndCombinatorialClasses lines 1410–1412 name this consumer; AlmostPeriodicityAndBohrSets still lacks the entry.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §4.3 → PlanarPricesInPositiveCharacteristic §2.3(a) | K = 1, four stub legs, one state of weight 1, zero messages | s = 4 = 4K; at zero boundary, eval = 1 = Z | agrees | ownership clarified |
| §4.1(e) → §2.3(b) | N = 4; width-2 loop at 0 and width-1 strand (0,2) | loads (5,0,1,0); energy 0 + 4 = 4 ≤ 4²·5·4² = 1280 | agrees | ownership clarified |
| §4.2(b) → §2.3(c) | N = 2, k = 1, w = 4, C = 0; zero-width web | N²k = 4 ≤ 4; budget 402 ≤ 2^140; piece width 3·400+8 = 1208 | hypotheses and constants agree | ownership clarified |
| §4.4(b)–(c) → §2.3(e) | N = 5, quad (0,1,2,3), k = 3, u = v = 1, zero core | cross = 12, horizontal = 8, vertical = 10; old energy 36, new 18; 18+3 ≤ 36 | agrees | ownership clarified |
| §5.4(a)(i)–(iii) → §2.3(f) | one-state rule, weight 1; mask at width 2; leg messages (3,1) and (5,1) | masked weight and partition contribution: 1 = 1 for (3,1); 0 = 0 for (5,1) | both cases agree | ownership clarified |
| §5.4(c), PR summary | K = 1, M = 12003; w = 1 and 19 | count bound: 24010 > 4; 980404 ≤ 274877906944; threshold at 19: 456116 ≤ 524288 | large-width qualifier matters | C01 |

Rows for untouched statements stand as in the previous review of `a7eb065`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | PlanarPricesInPositiveCharacteristic §2.3 | #7654 at 031ad26 | yes | (a) → 4.3; (b) → 4.1(e); (c) → 4.2(b); (e) → 4.4(b)–(c); (f) → 5.4(a)(i)–(iii) |
| Scope and ownership | PlanarPricesInPositiveCharacteristic §3.1 | #7654 at 031ad26 | yes | exact resolutions modulo m |
| Scope and ownership | PlanarPricesInPositiveCharacteristic §3.2 | #7654 at 031ad26 | yes | residue crossing-to-patch implication |

- Source locators: five target groups rechecked in OAI26lib at 25d68c0: PatchInitial.lean `initial`; PatchPolygon.lean `Space.family`, `energy_le`, `Small.thin`; PatchUncross.lean `spot`, `Spot.child`; PatchFinish.lean `mask_small`, `mask_id`, `partition_mask`.
- Lean: no declarations changed; direct elaboration passed with exactly five `sorry` warnings and no errors. The existing elaborated signatures for `Mixing`, `Polygon` and `Polygon.isThin_eval` agree with the generality cited by the repair.
- Cross-roadmap citations: three cited sections resolved at the open supplier head; the five instance mappings above preserve hypotheses and constants.
- Automatic checks: the targeted build, dependency, section and supplier-gap checks passed at this head; the two outside-folder hits are set aside below. Rerun dependency output: `depcheck: 139 roadmaps, 690 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; the five open suppliers were read at their heads.
- PR text and scope of changes: this adds the roadmap; no old section or Lean declaration is removed from this folder. No paths remain outside the three designated roadmap folders and the designated fingerprint record. Core metadata is present; no existing unit of this folder changes fingerprint.
- Filed text: 5 sections compared (§§7–10 and §14 of board issue 40782); departures: none. The ownership clarification changes no filed statement or status and adds no target.

Overlap check: reread PlanarPricesInPositiveCharacteristic §§2.3, 3.1–3.2 and its scope; it states the polygon and patch instances, while this roadmap states the mixing-space and distinct-dart forms and their complete routes. The other overlap conclusions stand as in the previous review of `a7eb065`; no new object or overlap is introduced.

Source independence: changed passages only; one changed README passage compared with OAI26lib in four source files, with no copied expression. Largest share remains OAI26lib, 15 of 15 section locators. No layer was added, removed or reordered; the previous arrangement comparison stands.

Research link: 5.4(b) is input (b) of the failure of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1), proved in OpenAI's formal library (2026), whose PatchSpec.lean calls the patch rule a modular variant of the patch theorem of OpenAI's write-up "Exponential approximate stabilizer rank and Pauli tests for product states". Rests on the README and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests: openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal at commit 25d68c0 carries every headline and notion (5.4(c) is its assembly proof, which discards the stub and L, H hypotheses; 1.1(a) compares two of its formulations). Field: combinatorics. No cited source is the pull request author's.

## Not verifiable

- The previous limitation remains: the random-sample counts in the last Check of §4.1 have no recorded seed; this incremental change does not touch them.

Automatic checks set aside as false positives: the rule against changes outside the designated roadmap folders flags two files in SymbolicMethodAndCombinatorialClasses, but that folder is explicitly included in this pull request and assigned its own review, so neither change violates the permitted scope.

## Source issues

- none

## For the human reviewers

- Licence: `Label`, `Term`, `Term.contract`, `Term.HasHeight`, `CrossingRule`, `Noncrossing`, `Mixing`, `Piece` and `Piece.MeetsBounds` in `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/Suggested.lean` agree in statement, some in name, with openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal (PatchCrossing, PatchCut, PatchPolygon, PatchSpec), Apache-2.0.
