# FIX-DESIGN-SimultaneousFeasibilityOfPrices~3: repair of the design after REV-DESIGN-SimultaneousFeasibilityOfPrices~2

The review has one finding (F01, P2) and three small corrections (C01–C03). It raises one question for the author. I checked every item against these texts:

- SimultaneousFeasibilityOfPricesPartII and ConvexAnalysisAndDuality at the head of #8496.
- PressureLawsAndTaggedPacketsPartV and EntropyAndSourceCoding at the head of #8425.
- The designs of SimultaneousFeasibilityOfPricesPartIII and PartIV on their board branches.
- The filed texts on the board.

Every item is applied; none is disputed. Files changed:

- `packages/SimultaneousFeasibilityOfPrices/design/README.md`
- `packages/SimultaneousFeasibilityOfPrices/design/plan.json`

`sources.toml` is unchanged, because no new source is cited.

## F01 (P2) — applied

Scope and ownership, first paragraph, gains one sentence. It says that SimultaneousFeasibilityOfPricesPartII states 1.1–1.7, 1.21, 2.8–2.10, 3.11, 3.12, 4.14, 4.15, 4.17 and 5.18–5.20 again in its Layer 0, under the same minor ids, as sections belonging here. They are owned here, and that Layer 0 stands for citations of them.

Three sentences were reworded:
- **Conventions, Numbering.** "cite … as §1–§20" → the family numbers them §1–§20. Part II restates them as 0.N, except 3.13 and 4.16.
- **4.16.** "number that the later parts cite" → "number 16 of the family's numbering".
- **Downstream consumers.** The Part II entry now names "its 0.7, 0.12, 0.14, 0.17, 0.18–0.20" and "its 0.5".

Evidence, at the head of #8496:
- Part II's Layer 0 has the headings 0.1–0.12, 0.14, 0.15, 0.17–0.21, with the same titles as 1.1–5.20 here.
- All 19 sections open with "This section belongs in SimultaneousFeasibilityOfPrices, Layer k", and k is the right layer each time (Part II's README at #8496, lines 39–399).
- Its Conventions say that Layer 0 has no 0.13 and no 0.16, and that it cites ConvexAnalysisAndDuality §1.5 directly. Its 0.17 *Needs:* line names that section.
- Its 5.17 *Needs:* line reads "§§0.6, 0.7, 0.12, 0.14, 0.17, 0.18, 0.19, 0.20, …". It never cites this roadmap.

So the three old sentences were false of Part II as it stands.

The Parts III and IV designs (board branches at 9b00ea092 and 2e014b0c7) do cite this roadmap's ids 1.1–5.18 on their *Needs:* lines. That is why the Conventions keep "the family numbers its sections §1–§20".

The 1.1(b) counting statement and 1.1(f) are not in Part II's Layer 0. They are owned here alone and are not in the list.

**Pattern.** Scope and ownership, the bullet on the alternatives for convex sets, said "4.16 records statement (1) for the later parts". It now says "under the family's number 16, and SimultaneousFeasibilityOfPricesPartII cites ConvexAnalysisAndDuality §1.5 for it directly".

`plan.json`: the consumer entry for SimultaneousFeasibilityOfPricesPartII is reworded the same way and records the restated sections.

**A wording the dependency check misreads.** I first wrote the 4.16 clause as "SimultaneousFeasibilityOfPricesPartII, whose Layer 0 has no section 0.16, cites …". The dependency check then printed "note: supplier SimultaneousFeasibilityOfPricesPartII of SimultaneousFeasibilityOfPrices is not in the merge order; it must be inserted before SimultaneousFeasibilityOfPrices". That is a false supplier edge.

I bisected it by masking each line that names Part II: only that 4.16 line produced the note. I moved the clause about Part II into the Scope bullet, and the note is gone (checks below). No sentence of the README makes Part II a supplier.

## Small corrections (applied; none disputed)

**C01.** Confirmed at the head of #8496: `### 1.5 Alternatives for convex sets` is added at the end of ConvexAnalysisAndDuality Layer 1. Main's Layer 1 still ends at §1.4. The section has the same two statements, with routes from `geometric_hahn_banach_open` and `geometric_hahn_banach_compact_closed`.

Changes:
- **Exact supplier contracts**, under ConvexAnalysisAndDuality: one sentence. Part II adds the same section, with the same two statements and routes from the same Mathlib theorems, and the two additions are one section.
- **Scope bullet**: now "added by this roadmap, and by SimultaneousFeasibilityOfPricesPartII with the same two statements".
- **`plan.json`**: the supplier entry's `what` notes it.

The `gaps` entry stays, since at the design stage it is a planned addition. Once #8496 is on main, the package cites §1.5 there and drops the entry and its `gap:` prerequisites.

**C02.** 1.6(c) uses the scale (M, l of 1.5), and nothing on 1.6's line reached 1.5. Changes:
- 1.6 *Needs:* is now "§§1.1, 1.4 and 1.5".
- The Layer 1 Dependencies now read "1.6 needs 1.1, 1.4 and 1.5".
- The plan's 1.6 gains `target:1.5`.

2.10(f) uses Clamp (1.7(a)). Changes:
- 2.10 *Needs:* is now "§§1.21, 1.3, 1.4, 1.7 and 2.9".
- The Layer 2 Dependencies were changed to match.
- The plan's 2.10 gains `target:1.7`.

Neither change makes a cycle: 1.5 needs only the libraries, and 1.7 needs only 1.1–1.6. The section check is still clean.

I swept every section's direct uses against its *Needs:* line, transitively. Uses of the scale in 2.8, 3.11, 3.12, 4.14, 4.15, 4.17, 5.18 and 5.20 reach 1.5 through 1.6 or 1.7. 4.17's use of 2.10(f) reaches it through 4.15. 1.6 was the only section with no chain to what it uses.

The filed §6 ("Needs: §§1, 4") and §10 ("Needs: §§3, 4, 9; …") have the same slips.

**C03.** Confirmed at the head of the pull request of PressureLawsAndTaggedPacketsPartV (#8425):
- Its README cites "EntropyAndSourceCoding §1.4" at lines 119, 123 and 461, and lists §1.4 under its supplier contracts.
- At that head, EntropyAndSourceCoding has `### 1.4 Entropy of products of independent labels in groups`. Main's Layer 1 ends at 1.3.

The Scope sentence was "plans … as a section of EntropyAndSourceCoding Layer 1". It is now "states … in the section it adds at the end of EntropyAndSourceCoding Layer 1, which it numbers 1.4 there". I wrote the number without a `§` sign and without the roadmap's name directly before it. Otherwise the tools would read either our own 1.4 or a dependency on #8425, and this roadmap only compares with that section.

## Checks

Dependency check (after the edits), in full:

    candidate: SimultaneousFeasibilityOfPrices is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
    depcheck: 113 roadmaps, 519 edges, 0 problem(s)

There is no UPWARD, CYCLE or "note" line. The counts differ from the review's run (119 roadmaps, 535 edges) because the open-PR index was refreshed. The README as it was before this round gives the same 113/519 today.

Section check (after the edits), in full:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
    sections: 0 finding(s) against 5139c361619f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Other checks:
- **Citation resolver:** no cross-roadmap citation and no Lean name found nowhere.
- **Process-residue scan:** `[]`.
- **Never-cite names:** none in the README.
- **`plan.json`:** parses, and its diff is 6 lines.
- **Lean:** a design has no `Suggested.lean`, so nothing was elaborated.
- **Gate failures:** none were listed for this round.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, Numbering (F01) | Part II's Layer 0 headings at #8496; Part III/IV designs' Needs lines | Part II ids {1–12, 14, 15, 17–21}; ours {1–21} by minor id; missing 13 (3.13, recalled), 16 (4.16); 0.21 ↔ 1.21. Part III cites "SimultaneousFeasibilityOfPrices 1.1"…"3.12"; Part IV "§§1.4, 1.5, 3.11 and 3.12" | "the same sections" alone was false at 3.13 and 4.16 | "3.13 and 4.16 excepted", "0.21 for 1.21" |
| Scope ownership sentence (F01) | the 19 sections of Part II's Layer 0 | 19 opening lines "belongs in SimultaneousFeasibilityOfPrices, Layer k": 0.1–0.7, 0.21 → Layer 1 (8); 0.8–0.10 → 2 (3); 0.11–0.12 → 3 (2); 0.14, 0.15, 0.17 → 4 (3); 0.18–0.20 → 5 (3) | list 1.1–1.7, 1.21, 2.8–2.10, 3.11, 3.12, 4.14, 4.15, 4.17, 5.18–5.20 = 19 sections | none |
| Downstream consumers, Part II (F01) | Part II 5.17 Needs; Standing data | "§§0.6, 0.7, 0.12, 0.14, 0.17, 0.18, 0.19, 0.20, …"; T, F, R from §0.5(a) | true (0.6 also used; the sentence names the main ones, as before) | none |
| 4.16 and Scope bullet, number 16 (F01) | Conventions table; Part II Conventions | §§14–17 ↔ 4.14–4.17; Part II: "no 0.13 or 0.16 … separation of convex sets ConvexAnalysisAndDuality §1.5"; its 0.17 Needs names CAD §1.5 | true | clause moved to Scope (false supplier edge in 4.16) |
| CAD §1.5 two adders (C01) | #8496 head, CAD lines 238–299 | (1) convex s ⊆ ι → ℝ avoiding {x_i < 0 ∀i} ⇒ p ≥ 0, Σp = 1, ⟨p, x⟩ ≥ 0; (2) compact convex K avoiding {x_i ≤ 0 ∀i} ⇒ ⟨p, x⟩ > 0; routes `geometric_hahn_banach_open`, `geometric_hahn_banach_compact_closed`; ι nonempty in both | same statements as ours; same Mathlib inputs | none |
| 1.6 Needs + 1.5 (C02) | 1.6(c) clauses | uses M (pads, keys, rates ≤ M^4, coupons, S at most M^5 in absolute value) and l (Σ wt ≤ l): both of 1.5(a); 1.5 needs only libraries | edge needed; no cycle | added |
| 2.10 Needs + 1.7 (C02) | 2.10(f) | Clamp(A, d) defined in 1.7(a); 1.7 needs 1.1–1.6 only | edge needed (was transitive via 2.9 → 2.8 → 1.7); no cycle | added |
| Needs sweep (C02 pattern) | 2.8, 3.11, 3.12, 4.14, 4.15, 4.17, 5.18–5.20 | scale symbols (M, T, G, l, dust, fee, H) reach 1.5 via 1.6/1.7; Clamp of taps in 4.17(a) reaches 2.10 via 4.15 | covered transitively | none |
| Scope, Shannon pointer (C03) | #8425 head | ESC headings 1.1, 1.2, 1.3, 1.4 "Entropy of products of independent labels in groups"; PL-V supplier contract "§1.4 … a homomorphism φ : G → G′ …" | true as reworded | reworded |
| Dependency-check edge (wording) | masking each of the 12 lines naming Part II | note present for 11 masks, absent only when line 485 masked; after moving the clause: no note, 113/519 = before-round count | false edge removed | reworded |

## Answer to the question for the author

The question was which of the two texts reaches main first. That is not this design's to decide. The README now says that the sections are owned here, which agrees with the "belongs in" sentences of Part II's own Layer 0.

- **If this roadmap reaches main first:** Part II's Layer 0 becomes citations of 1.1–5.20.
- **If Part II merges first, with its Layer 0:** main owns those objects in Part II, and this roadmap would have to become citations of Part II's Layer 0 or be narrowed. That is a human decision about the merge order.

## Beyond the filed text

- The ownership sentence about SimultaneousFeasibilityOfPricesPartII's Layer 0, in Scope and ownership.
- The Conventions clause naming Part II's 0.N ids.
- The Downstream consumers' mapping to 0.N.
- The sentence that Part II adds the same ConvexAnalysisAndDuality section.
- The *Needs:* edges 1.6 → 1.5 and 2.10 → 1.7.

## For the maintainer

- **Clause letters of 0.1.** Part II's Conventions say its Layer 0 keeps "the same clause letters". Its 0.1 does not:
  - Its (b) slot lists, (c) clocks and (d) catalogs are (c), (d) and (e) here.
  - The counting statement 1.1(b) and the general counting 1.1(f) are absent there.
  - A citation "§1(c)" means slot lists here and clocks there. When Part II's Layer 0 becomes citations, 0.1's letters should follow these.
- **No cited name changed.** No section id, heading or proposed name moved.
- **ConvexAnalysisAndDuality §1.5 has two adders:** this package and #8496. Whichever merges second cites the first. Since the statements coincide, no second unit is wanted.
- **Ownership against open pull requests** was checked for the objects of F01 and for C01 and C03, at the heads of #8496 and #8425. No construction was added.
- **No suspicious passage** was found in the review.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §6 Rolls, coupons, palettes | 1.6 | same statement; the *Needs:* line adds 1.5, which (c) uses (C02; the filed "§§1, 4" omits it) |
| §10 Tapes, scenes, clamps, data processing | 2.10 | same statement; the *Needs:* line adds 1.7, for Clamp in (f) (C02; the filed "§§3, 4, 9" omits it) |
| §16 Separation from the open negative orthant | 4.16 | same statement; only the sentence on its number is reworded (F01) |
| §20 Discrepancy and risk (pointer to PressureLawsAndTaggedPacketsPartV §2 and its addition to EntropyAndSourceCoding Layer 1) | Scope and ownership | reworded: the addition is now said to be stated there, numbered 1.4 (C03) |
| Scope paragraphs | Scope and ownership, Conventions, Downstream consumers | reworded: ownership of the sections Part II restates is recorded here (F01) |
