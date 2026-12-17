# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #4856 at 1fc8d0f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 49 lines changed since `63d529e`. They lie in the two generated files `STATUS.md` and `PROGRESS.md`, which came with `main` merged in and are identical to `main`; `README.md` and `Suggested.lean` are unchanged. Accepted, with no finding. One small correction is carried over (the description still does not mention the new citation of EndoscopicTransferAndUnitaryTraceComparison §11.0g); the disagreement between the title's and the description's totals is repaired. Four format notes are carried over, none blocking, with one question for the author and one fact for the human reviewers.

## C01 — The description does not say that this roadmap now cites EndoscopicTransferAndUnitaryTraceComparison §11.0g for local Arthur packets in place of ModularityAndLanglandsExtensions §3.15

Carried over. A reader of the description learns of five closed contracts in this roadmap, of §6.12, and of lines shared with earlier merged changes (the dependencies of one layer; a *Needs:* line of Layer 8). It names §11.0g nowhere. At this head the Layer 3 Dependencies (line 1192), a scope bullet (lines 2924–2926) and the supplier contracts cite that section, the contracts gain the subsection `### From TauCetiRoadmap.EndoscopicTransferAndUnitaryTraceComparison` (line 3136, the one heading the folder adds against `main`), and no citation of ModularityAndLanglandsExtensions §3.15, a number that roadmap does not use, remains. The *Needs:* line of §3.3 (line 910) cites §11.0g on `main` already, so no supplier edge is new; the contract list and the scope bullet are.

A sentence after the one on `conway-group-average-charpoly` would do: "The Layer 3 dependencies, Scope and ownership and the supplier contracts cite EndoscopicTransferAndUnitaryTraceComparison §11.0g (local Arthur packets and their pairings), which the *Needs:* line of §3.3 names on main, in place of ModularityAndLanglandsExtensions §3.15, a number that roadmap does not use; the contracts gain an entry for that roadmap."

## N01 — The Conway-group layer of CFSGBasicProperties is cited under two names

Unchanged: the *Needs:* lines of §§8.4 and 8.5 (lines 2612, 2660) say "Layer 8"; lines 2596, 2647, 2846, 2913, 3187 and 3223 say "P2-L". Both resolve; one name throughout would read better.

## N02 — The heading "6.12 Böcherer's criterion in five cases" (line 2168) heads a statement for every `n ≡ 0 mod 8`, `g ≥ 1`, `ν ≥ 1`

Unchanged. If the heading is reworded, keep the id and leave an anchor line for the old heading.

## N03 — Untouched text: the heading "4.13 Mass tables through SO₁₇ and Sp₁₆" (line 1484) and the label "4.17 The masses of Sp₁₆" (line 1563) name masses the text says are not determined

Unchanged.

## N04 — Untouched text: §1.6 (line 286) does not name the Tau Ceti declarations that realise its first two items

Unchanged: `TauCeti.ModularForm.ClassicalWeightVector`, `ClassicalWeightVector.ofDoubledCoords`, `ClassicalWeightVector.IsRegular` and `ClassicalWeightVector.isRegular_iff_no_repeated_coordinates_except_central_zero` in `TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.lean`. An *In Tau Ceti:* line after the statement would name them; the statement stays.

## Questions for the author

- Carried over: §6.12 states the criterion for all `n ≡ 0 mod 8`, `g ≥ 1`, `ν ≥ 1`, while the one readable text (BoechererNote p. 1) states it for rank 16 or 24 and weight 13. Does Böcherer's Theorem 5 carry a further hypothesis that the general statement should repeat? Böcherer's 1989 paper is not among the recorded texts and I could not open it.

## Previous findings

The previous review (at `63d529e`) had no finding. Its remarks:

- C01 (the description does not mention the citation of §11.0g) — not repaired: the description names §11.0g nowhere; C01 above.
- C02 (title 154, description 156) — repaired: the title reads "Close 182 declared supplier gaps", the description "closes 182 of these declarations", and its breakdown gives 135 + 47 = 182.
- N01 (two names for the Conway-group layer) — not repaired, untouched: N01 above.
- N02 (heading of §6.12) — not repaired, untouched: N02 above.
- N03 (headings 4.13 and 4.17) — not repaired, untouched: N03 above.
- N04 (§1.6 names no Tau Ceti declaration) — not repaired, untouched: N04 above.

No repair touched the folder's README or Lean file, so none introduced a problem there.

## Verified sound

The diff changes no section of the README, so no changed section cites another roadmap; the citation table has the one row of the section that C01 concerns.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 3 Dependencies (line 1192), scope bullet (line 2926), contract (line 3138) | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | unchanged since `63d529e`, where it was read in full; lines confirmed at this head |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.4 Γ on `K∞`, cited by the changed status text (`Γ(s, I_w) = Γ_ℂ(s + w/2)`, additivity) | `I₀ = 1 + e` at `s = 1` | `Γ_ℝ(1)Γ_ℝ(2) = 1 · π⁻¹ = 1/π`; `Γ_ℂ(1) = 2(2π)⁻¹ = 1/π`; without the factor 2: `1/(2π)` | agree; the factor 2 is forced | none |
| §1.4 ε and det, against the status text's "ε is ±1 exactly when det = 1" | `1`, `e`, `e + e`, `I_w` for `w = 0, 1, 11` | ε: `1, i, −1, i, −1, 1`; det: `1, e, 1, e, 1, 1` (`det I_w = e^{w+1}`, `e² = 1`) | agree in every case; `ε(I₀) = ε(1)ε(e) = i` | none |

The diff changes no statement; the rows of the previous reviews for untouched statements stand as in the previous review, of `63d529e`.

- Changed lines: 49, all in `STATUS.md` and `PROGRESS.md` of the folder; both files are identical to `main` at this head. `README.md` and `Suggested.lean` do not differ from `63d529e`.
- The roadmap as a record: against the merge base the folder changes the README only (93 insertions, 85 deletions); no heading removed, one added (the contract subsection of C01); no Lean declaration removed, added or restated.
- Outside the folder: against the merge base the pull request changes 64 files, all inside the 51 roadmap folders it names; nothing else.
- Automatic checks: all passed, including the targeted build. Dependency check output: `depcheck: 39 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration with `lake env lean`: `sorry` the only warning (lines 92, 135, 148, 160). The Lean file is unchanged, so no signature comparison or one-tactic probe was due.
- Source locators: the diff adds or changes none, and none of the seeded sample falls in a changed passage. Venue read from a source itself: Tai17 (the Numdam copy of the Annales, 10.24033/asens.2321).
- Pull request's text, read in full as it stands on the pull request: the sentences on this roadmap (§9B.6 in the *Needs:* line of §1.3, line 231, and in the ReductiveGroups contract, line 3237; `CFSGBasicProperties Layer 8 and §8.5` on line 2660; §6.12; no `gap:` token in the README, 0 occurrences) hold at this head; what they leave out is C01.
- Overlap facts: one other open pull request changes this roadmap and merges cleanly with this one; no id this README cites is dropped or defined only by an open revision; the ids this pull request adds to other roadmaps that another adds too (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11; the second to merge renumbers its addition and its citations) are not cited by this README (0 occurrences of each).

Overlap check: read SiegelModularForms, OrthogonalTamagawaAndLatticeMass, HoffsteinLockhart (on `main`; the closest open ones are revisions of the first two and two roadmaps a meta pull request touches; the list by results and headings is empty); nothing shared, as in the previous review: the README is unchanged.

Source independence: changed passages only; the changed lines are in two generated files and carry no source wording (0 passages to compare, 0 sources); largest share CT20, 122 of 182 source-key citations, as in the previous review; no layer added, removed or reordered, so contents not compared.

Research link: the targets are the level-one classifications of Chenevier–Lannes (2014) and Chenevier–Taïbi (2020), which rest on Arthur's multiplicity formula and Taïbi (2017); Chenevier–Taïbi (2019) realise the weight-13 forms on the Leech lattice, using Böcherer's criterion (1989) and Mœglin–Renard (2018). Rests on the README's sources.

Scope: mainstream mathematics — number theory (level-one automorphic forms). Headlines: Chenevier–Taïbi, Publ. Math. IHÉS 131 (2020), read in its HAL version, venue as the README gives it; Taïbi, Ann. Sci. ÉNS 50 (2017), verified on the Numdam copy; Chenevier–Lannes (arXiv; Springer, 2019). No cited author matches the pull request's author. The pinned Tau Ceti already has parts of Layer 1.

## Not verifiable

- Böcherer, *Siegel modular forms and theta series* (1989), Theorem 5: not among the recorded texts; §6.12 stands on BoechererNote p. 1 and CT20 Proposition 5.12, which state it in the setting of the five cases.
- The number of gap declarations the pull request closes across its 51 READMEs was not recounted; only that the title and the description's breakdown now agree (182).
- The journal of CT20 and the publisher of the book form of CL14 were not read on a publisher's page: the recorded texts are the HAL and arXiv versions.

## Source issues

- none

## For the human reviewers

- **Licence.** §6.12 rests on Böcherer (1989), Theorem 5, read only through BoechererNote, an unpublished three-page note on one author's page; the README's reference list carries the note, and the 1989 paper has no recorded text.
