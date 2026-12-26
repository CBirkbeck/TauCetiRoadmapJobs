# FIX-RT-RestrictionSpacesOfStationsPartV~1

Two red-team passes, ~1a and ~1b. Each raises one finding (P2): ~1a/F01 is about the Summary's description of the volume, and ~1b/F01 is about how the family suppliers are cited on the *Needs:* lines. ~1b/C03 is the same point as ~1a/F01 and is settled in that section. Every small correction and format note of both passes is applied; none is disputed.

## RT-RestrictionSpacesOfStationsPartV~1a/F01 (P2) — applied

The finding is right. 1.1 sets freq_c = b_i, and 1.3 gives the chip (v, i) the measure weight b_i·(1/a_i − 1/b_i)/[K:ℚ]. So the volume Σ weight·len/(freq_c·area) of 1.6 is Σ (1/a_i − 1/b_i)·len/([k:ℚ]·area). The weight on a length is 1/a − 1/b, not b(1/a − 1/b). The factor b(1/a − 1/b) = err is the measure's weight, and it multiplies the density, not the length.

Change (Summary, second paragraph): "sums their lengths with the weight b(1/a − 1/b) of the cell [a, b]" → "sums their lengths, the length at a chip of the cell [a, b] with the weight 1/a − 1/b, divided by [k:ℚ]·area, a constant of the station described next (k its field, area = [k:ℚ]·#L·n² for its lanes L and precision n)". This is the review's repair, plus a gloss on k and area so that the Summary still reads cold.

Witness (p = 2, N = 10): at cell 0 the weight on a length is 1 − 2^(−0.1) = 0.066967, and at cell 9 it is 2^(−0.9) − 1/2 = 0.035887. The wrong weight is err = 0.071773 at every cell.

Pattern: the only other occurrences of b_i·(1/a_i − 1/b_i) are in 1.3 (the measure, its clause (a) and its Check). There it is the measure's weight, which is correct, so nothing else changed. This also settles ~1b/C03.

## RT-RestrictionSpacesOfStationsPartV~1b/F01 (P2) — applied differently

The finding is right for three of the six suppliers and wrong for the other three. RestrictionSpacesOfStations (#9131), RestrictionSpacesOfStationsPartIII (#9112) and RestrictionSpacesOfStationsPartIV (#9137) are now open new-roadmap pull requests. Every id this roadmap cites from them exists at those heads (RSS 1.5–1.7; RSS III 1.2, 1.6; RSS IV 1.1–1.5, 2.6–2.9, 3.13, 3.14, 4.15–4.17, 5.18, 5.21). Their citations are now signed on every *Needs:* line and in every Dependencies paragraph: 136 ids, for example `RestrictionSpacesOfStationsPartIV §2.9`. The Conventions sentence *Citations of the family* now names only the three bare suppliers.

The section check now reads all three at their heads: "RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartIV (#9137 at e5203eb); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)", with 0 findings.

A test confirms the review's witness. The 2.9 *Needs:* line was given the nonexistent id 1.99 in both forms:
- original bare README, `RestrictionSpacesOfStations 1.99`: "0 finding(s)", so the bare id was never read;
- signed README, `RestrictionSpacesOfStations §1.99`: "UNRESOLVED: … README.md:428: RestrictionSpacesOfStations §1.99: not in the README", so the signed id is checked against the head.

The review also asks for signs on RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII. That part is not applied, because the signed form is refused for them. None of the three is on content main or in an open pull request (the open-PR index of 2026-12-26 and `roadmaps list`); they stand only in the board's merge order (lines 623, 528 and 526, all before this roadmap at 625). A probe copy with all six signed gives "sections: 65 finding(s)", every one "no roadmap has that name": 31 for RestrictionSpacesOfStationsPartII, 20 for HyperfiniteLengthCategoriesPartII and 14 for HyperfiniteLengthCategories. Those three keep the bare form `Name id`, which is one id per opener with the full name before each. The bare form is not read as this roadmap's own ids: the section check gives 0 findings with it, and the depcheck counts are the same for the original and the changed README (143 roadmaps, 717 edges in one run).

## Small corrections and format notes (applied)

- ~1a/C01, ~1b/C01: `weightedLength_comap_eq_map` was deleted from `Suggested.lean`. A scratch file closes it in two lines with `Submodule.map_toAddSubgroup` and `AddSubgroup.relIndex_comap`. 0.22(e) keeps the statement in prose; "Formal statements" and the module docstring no longer name it.
- ~1a/C02: `telescoping_geometricMesh` was deleted from `Suggested.lean`. It concerns a free function of a real variable and is not a Summary headline; README 0.23 keeps it. The Summary's weighted-length bullet now states the debt law that `weightedDebt_add` states.
- ~1a/C03: the band condition 0 < a < b now cites PressureLawsAndTaggedPackets (Conventions), and b ≤ 2a cites RestrictionSpacesOfStations §1.6.
- ~1a/C04, ~1b/N02: the 0.22 Locators read "stated there at a station" (OAI26lib R/Engine/Volume.lean, `variable [PrismAPI] (z : Params)`; worker extraction line 32).
- ~1b/N01: the 0.22(c) route reads [Z_c : W_c ∩ Z_c].
- ~1a/N01: 2.7 adds RestrictionSpacesOfStationsPartIV §§2.9, 4.16; 4.18 adds RestrictionSpacesOfStationsPartIV §§1.2, 1.3.
- ~1a/N02: 2.9 adds 1.1, 1.2; 3.10 adds 1.2.
- ~1b/C02 (repaired for every section, not only the three examples): each section that uses a scale fact or names a supplier's notion now lists that section. F1, F3, F4, the menu, bar and area come from RestrictionSpacesOfStations §1.7(c)–(d); F2 from RestrictionSpacesOfStations §§1.5(b) and 1.7(c); F5 and live slots from RestrictionSpacesOfStationsPartII §1.1; fare, load, step, diff, OK and OkLocal from RestrictionSpacesOfStationsPartII §1.2; modes from RestrictionSpacesOfStationsPartII §1.6; stamps from RestrictionSpacesOfStations §1.6. The additions by section:
  - 1.4: RestrictionSpacesOfStations §§1.5, 1.7
  - 1.5: RestrictionSpacesOfStations §1.7
  - 1.6: RestrictionSpacesOfStations §1.5
  - 2.9: RestrictionSpacesOfStations §1.7
  - 3.10: RestrictionSpacesOfStations §1.7
  - 3.11: RestrictionSpacesOfStations §1.6 and RestrictionSpacesOfStationsPartII 1.6
  - 3.12: RestrictionSpacesOfStations §§1.5, 1.7 and RestrictionSpacesOfStationsPartII 1.1, 1.2, 1.6
  - 3.13: RestrictionSpacesOfStations §§1.5, 1.7 and RestrictionSpacesOfStationsPartII 1.2
  - 3.14: RestrictionSpacesOfStations §§1.5, 1.7, RestrictionSpacesOfStationsPartII 1.1, 1.2 and HyperfiniteLengthCategoriesPartII 1.2
  - 3.15: RestrictionSpacesOfStationsPartII 1.2
  - 4.17: RestrictionSpacesOfStations §1.6
  - 4.19: RestrictionSpacesOfStations §§1.5, 1.7
  - 4.20: RestrictionSpacesOfStationsPartII 1.2

  The Dependencies paragraphs were regenerated from the *Needs:* lines, and the script confirms that all 22 agree. The usage parentheses under *Exact supplier contracts* follow the new lines.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary: weight of a length is (1/a − 1/b)/([k:ℚ]·area) | p = 2, N = 10, cells 0 and 9; against 1.6 and 1.3 with freq_c = b_i | 0.066967 and 0.035887 (each over [k:ℚ]·area); measure weight b_i(1/a_i − 1/b_i) = err = 0.071773 divided by freq_c = b_i gives the same | agrees with 1.6 | new text |
| Summary: debt additive for all real weights under X ⇄ Y ⇄ Z | ℤ, w = 1: X = 2ℤ, Y = 3ℤ, Z = 4ℤ; w = −1; X = 0, Y = ℤ, Z = 2ℤ | (log 2 − log 3) + (log 3 − log 4) = −0.693147 = debt(2ℤ, 4ℤ) = 0 − log 2; w = −1 negates both sides; 0 + (−log 2) ≠ 0 = debt(0, 2ℤ) | true; commensurability needed | new text, = `weightedDebt_add` |
| 0.22(c) route, last index [Z_c : W_c ∩ Z_c] | ℤ²: W = 2ℤ ⊕ ℤ, Z = ℤ ⊕ 2ℤ, X = W, Y = Z | [Z : X ∩ Z] = [Z : W ∩ Z] = 2; the old [Z : W] is not a relative index (W ⊄ Z) | corrected | N01 |
| Conventions: band 0 < a < b (PL), b ≤ 2a (RSS §1.6) | band (1, 3) | a band (PL Conventions at its head: 0 < a < b) but not a stamp (RSS §1.6 Check: 3 > 2·1) | attribution now matches the suppliers | C03 |
| *Needs:* additions | each added section against the use in its statement or route | e.g. 3.12(c) uses live s (RSS II §1.1), load(e) and fare (RSS II §1.2), B_s(sep) (RSS II §1.6), F2, F4 (RSS §§1.5(b), 1.7(c)) | true needs; no own cycle (2.9 → 1.1, 1.2 and 3.10 → 1.2 point down) | C02, N01, N02 |
| `Suggested.lean` after deletions | `#check @name` of all 5 declarations | every binder in each signature; types equal README 0.22 and 0.22(a), (c), (f) | unchanged statements | C01, C02 |

## Checks

- Elaboration (`lake env lean` on `packages/RestrictionSpacesOfStationsPartV/Suggested.lean`, from the content checkout): exit 0, with three warnings "declaration uses `sorry`" (lines 61, 71 and 81) and nothing else. `#check @name` was run in one scratch copy on `weightedLength`, `weightedDebt`, `weightedLength_add`, `weightedLength_le_of_commensurable` and `weightedDebt_add`. Each elaborated type carries every binder (`Fintype C`, the ring, group and module instances, the commensurability and order hypotheses, and `0 ≤ w c` for (c)) and matches its README statement. No binder changed in this round.
- Dependency check:

      depcheck: 143 roadmaps, 717 edges, 0 problem(s)

  This is the same for the original README in the same run. One earlier run gave 142/716 for the changed README; the counts drift between runs with nothing changed.
- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartIV (#9137 at e5203eb); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
      sections: 0 finding(s) against cb394234721b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- No gate failures were listed for this round. `additions.json` stays `{"additions": []}`; `design/plan.json`, `sources.toml` and `metadata.toml` are unchanged.

## For the maintainer

- No section id and no Lean name that another roadmap cites changed. The two deleted Lean names were declared only here; RestrictionSpacesOfStationsPartVI cites sections, not these names.
- The citations of RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIII and RestrictionSpacesOfStationsPartIV now depend on the ids at those heads. If those pull requests renumber, the section check will report it.
- Once RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII have content pull requests, their bare citations should be signed in the same way.
- No new source was cited. No ownership question arose, since nothing new is owned.

## Beyond the filed text

- The Summary's debt clause restates 0.22(f), a section that was already beyond the filed text.
- The *Needs:* lines name supplier sections the filed Needs lines leave implicit: the Part I and Part II scale facts of the filed Conventions (Part I §§5(b), 7(c), Part II §1(b)–(c)), and the Part I/II vocabulary the statements use.

## Filed text

| filed section | here | status |
| --- | --- | --- |
| Owned elsewhere: Part I stamps on the bands of PressureLawsAndTaggedPackets, s.b ≤ 2s.a (§6(a)–(b)) | Conventions, *Slots and their numbers* | reworded: the attribution now follows the filed paragraph (bands from PL, b ≤ 2a from Part I §6) |
| §1 | 1.1 | same; *Needs:* signs on RestrictionSpacesOfStations ids |
| §2 | 1.2 | same; signs on RestrictionSpacesOfStationsPartIV ids |
| §4 | 1.4 | same; *Needs:* adds RestrictionSpacesOfStations §§1.5, 1.7 (filed Conventions F2, F4) |
| §5 | 1.5 | same; *Needs:* adds RestrictionSpacesOfStations §1.7 (F4) |
| §6 | 1.6 | same; *Needs:* adds RestrictionSpacesOfStations §1.5 (F2); signs |
| §7 | 2.7 | same; *Needs:* adds RestrictionSpacesOfStationsPartIV §§2.9, 4.16 (its Check) |
| §8 | 2.8 | same; signs |
| §9 | 2.9 | same; *Needs:* adds 1.1, 1.2 and RestrictionSpacesOfStations §1.7; signs |
| §§10–20 | 3.10–4.20 | same; *Needs:* additions as listed above; signs |
| Why it matters (end goal) | Summary, first paragraph | unchanged; the second paragraph's sentence on the volume corrected (not a filed statement) |
