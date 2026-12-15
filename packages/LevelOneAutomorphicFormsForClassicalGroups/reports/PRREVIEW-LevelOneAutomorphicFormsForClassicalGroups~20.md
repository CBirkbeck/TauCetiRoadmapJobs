# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #4856 at 63d529e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 23 lines changed since `a3c0f35` (the Layer 3 Dependencies, one scope bullet and the supplier contracts), and a reading of the pull request's title and description against this head. Accepted, with no finding: the previous small correction is repaired, the citation of ModularityAndLanglandsExtensions §3.15 is gone from the README, and the new contract entry for EndoscopicTransferAndUnitaryTraceComparison §11.0g says what that section states. Two small corrections, both about the pull request's text (the description does not mention this repair; the title and the description give different totals), and four format notes carried over, none blocking. One question for the author and two facts for the human reviewers are carried over.

## C01 — The description does not say that this roadmap now cites EndoscopicTransferAndUnitaryTraceComparison §11.0g for local Arthur packets in place of ModularityAndLanglandsExtensions §3.15

A reader of the description learns of five closed contracts in this roadmap and of §6.12, and, in the paragraph on the earlier merged change to the same README, that in Layer 3 "this one cites AutomorphicFormsOnReductiveGroups §§6.7–6.9 in place of §§6.7–6.8". The head changes more in that paragraph and in two other places: the Layer 3 Dependencies (line 1191), the scope bullet on Arthur parameters (lines 2918–2926) and the ModularityAndLanglandsExtensions contract (lines 3126–3127) no longer cite that roadmap's §3.15, a number it does not use, and the supplier contracts gain a subsection `### From TauCetiRoadmap.EndoscopicTransferAndUnitaryTraceComparison` (line 3136), the one heading the folder adds against `main`. The *Needs:* line of §3.3 already cites §11.0g on `main`, so no supplier edge is new; the contract list and the scope bullet are.

A sentence after the one on `conway-group-average-charpoly` would do: "The Layer 3 dependencies, Scope and ownership and the supplier contracts cite EndoscopicTransferAndUnitaryTraceComparison §11.0g (local Arthur packets and their pairings), which the *Needs:* line of §3.3 names on main, in place of ModularityAndLanglandsExtensions §3.15, a number that roadmap does not use; the contracts gain an entry for that roadmap."

## C02 — The title counts 154 closed supplier gaps, the description 156

The title reads "Close 154 declared supplier gaps …"; the first paragraph of the description says "This pull request closes 156 of these declarations", and its own breakdown gives that number (130 declarations that become citations and 26 closed by statements of the consumer). One of the two is out of date; if the breakdown is right, the title should say 156.

## N01 — The Conway-group layer of CFSGBasicProperties is cited under two names

Unchanged from the previous review: the *Needs:* lines of §§8.4 and 8.5 (lines 2612, 2660) say "Layer 8"; lines 2596, 2647, 2846, 2913, 3187 and 3223 say "P2-L". Both resolve; one name throughout would read better.

## N02 — The heading "6.12 Böcherer's criterion in five cases" (line 2168) heads a statement for every `n ≡ 0 mod 8`, `g ≥ 1`, `ν ≥ 1`

Unchanged from the previous review. If the heading is reworded, keep the id and leave an anchor line for the old heading.

## N03 — Untouched text: the heading "4.13 Mass tables through SO₁₇ and Sp₁₆" (line 1484) and the label "4.17 The masses of Sp₁₆" (line 1563) name masses the text says are not determined

Unchanged from the previous review.

## N04 — Untouched text: §1.6 (line 286) does not name the Tau Ceti declarations that realise its first two items

Unchanged from the previous review: `TauCeti.ModularForm.ClassicalWeightVector`, `ClassicalWeightVector.ofDoubledCoords`, `ClassicalWeightVector.IsRegular` and `ClassicalWeightVector.isRegular_iff_no_repeated_coordinates_except_central_zero` in `TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.lean`. An *In Tau Ceti:* line after the statement would name them; the statement stays.

## Questions for the author

- Carried over: §6.12 states the criterion for all `n ≡ 0 mod 8`, `g ≥ 1`, `ν ≥ 1`, while the one readable text (BoechererNote p. 1) states it for rank 16 or 24 and weight 13. Does Böcherer's Theorem 5 carry a further hypothesis that the general statement should repeat? Böcherer's 1989 paper is not among the recorded texts and I could not open it.

## Previous findings

The previous review (at `a3c0f35`) had no finding. Its remarks:

- C01 (three places cite ModularityAndLanglandsExtensions §3.15; the new supplier of §3.3 is in no list) — repaired: "EndoscopicTransferAndUnitaryTraceComparison §11.0g" in the Layer 3 Dependencies (line 1192), in a scope bullet of its own (lines 2924–2926) and in a new contract subsection (line 3136); no "§3.15" of that roadmap remains.
- N01 (two names for the Conway-group layer) — not repaired, untouched: N01 above.
- N02 (heading of §6.12) — not repaired, untouched: N02 above.
- N03 (headings 4.13 and 4.17) — not repaired, untouched: N03 above.
- N04 (§1.6 names no Tau Ceti declaration) — not repaired, untouched: N04 above.

The repair introduced no new problem in the folder: the contract entry for §3.17 now reads "Arthur's multiplicity formula, with the packets of unbounded localizations", which is part (a) of that section; the clause "under a fixed Whittaker datum", which the old entry attributed to the non-existent §3.15, is not attributed to §11.0g, which does not state it.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 3 Dependencies (line 1191) | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes (line 4550 at this head; heading also on `main`) | yes | local Arthur packets `Π̃_ψ` and pairings with `S_ψ`, split symplectic and quasi-split special orthogonal groups, characteristic-zero local field; used by §3.3 |
| Layer 3 Dependencies (line 1191) | ModularityAndLanglandsExtensions §§3.4, 3.8, 3.17, 3.20–3.22, 3.33, 3.34 | yes (§3.17 at line 1623) | yes | §3.17: multiplicity formula; (a) unbounded localizations by normalized induction, unramified and trivially paired almost everywhere; the other ids as in the previous review |
| Scope bullet (lines 2924–2926) | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | "with their pairings" is the section's pairing with `S_ψ` |
| Contract `From …EndoscopicTransferAndUnitaryTraceComparison` (line 3138) | §11.0g | yes | yes | outer-automorphism quotient for even orthogonal groups and "defined by the endoscopic character relations" both stated there ("Prove the endoscopic character relation defining the packets and pairings") |
| Contract `From …ModularityAndLanglandsExtensions` (lines 3126–3127) | §3.17 | yes | yes | "with the packets of unbounded localizations" is §3.17(a) |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.2 component group, against `S_ψ` of the newly listed §11.0g (cited by the changed contract) | `Sp₂`, parameters into `SO₃(ℂ)`: `χ₁ ⊕ χ₂ ⊕ χ₁χ₂` (three distinct quadratic characters); `χ ⊕ τ` with `τ` irreducible orthogonal of dimension 2; `[3]` | §3.2: `2^{|I|−1}` = 4, 2, 1. Centralizers in `SO₃`: `S(O₁³)` of order 4, `S(O₁ × O₁)` of order 2, trivial; centre of `SO₃` trivial. Supplier Check: `C₂`, two members | agree | none |
| §3.3 finite input against §3.17(a) and §11.0g | unramified `ψ_p` for `Sp₂` with `S_{ψ_p} = C₂` | packet has 2 members (§11.0g, bijective pairing at `p`-adic places); exactly one spherical, trivial character (§3.17(a): trivially paired where unramified) | consistent: packet not a singleton, one spherical member | none |
| Contract §11.0g, even orthogonal clause, against ModularityAndLanglandsExtensions §3.17(b) | `SO₄`, two distinct 2-dimensional orthogonal blocks; `Sp₄` | `m_ψ = 2` (even `N`, all blocks even); `m_ψ = 1` for `Sp_{2g}` (`N = 2g + 1` odd), so the level-one test of §3.3 has values 0 or 1 | consistent | none |

The diff changes no statement; the rows of the previous review for untouched statements stand as in that review, of `a3c0f35`.

- Cross-roadmap citations resolved at this head: the 5 rows above; EndoscopicTransferAndUnitaryTraceComparison §11.0g and ModularityAndLanglandsExtensions §3.17 read in full at this head; ModularityAndLanglandsExtensions has no §3.15, and this README no longer cites one (the three remaining "3.15" are its own §3.15 and CL14 Lemme 3.15).
- Source locators: the diff adds or changes none; none of the seeded sample falls in a changed passage.
- Automatic checks: all passed, including the targeted build. Dependency check output: `depcheck: 33 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line. EndoscopicTransferAndUnitaryTraceComparison is on `main` and earlier in the merge order.
- Elaboration with `lake env lean`: `sorry` the only warning (lines 92, 135, 148, 160). `Suggested.lean` is unchanged since `a3c0f35`, so no signature comparison or one-tactic probe was due.
- The roadmap as a record: against the merge base the folder changes the README only (93 insertions, 85 deletions); 8 layers at both, no heading removed, one added (the new contract subsection).
- Outside the folder: against the merge base the pull request changes nothing outside the roadmap folders it names; the two issue-template files changed since `a3c0f35` came with `main` merged in and do not differ from the merge base.
- Pull request's text, read at its full length: the sentences on this roadmap (§9B.6 in the *Needs:* line of §1.3 and the ReductiveGroups contract; AutomorphicFormsOnReductiveGroups §§6.9 and 7.8; ModularityAndLanglandsExtensions §3.34; CFSGBasicProperties §8.5; §4.2 from AutomorphicSpectralTheory §6.20 and §4.3; §6.12; no supplier gap, no `gap:` token in the README) hold at this head; what they leave out is C01, and the title's count is C02.
- Overlap facts: one other open pull request changes this roadmap and merges cleanly with this one; no id this README cites is dropped or defined only by an open revision; the ids this pull request adds to other roadmaps that another adds too (the second to merge renumbers its addition and its citations) are not cited by this README.

Overlap check: read SiegelModularForms, OrthogonalTamagawaAndLatticeMass, HoffsteinLockhart (on `main`; the closest open ones are revisions of the first two; the list by results and headings is empty); nothing shared.

Source independence: changed passages only; the 3 changed passages (a Dependencies line, a scope bullet, two contract entries) carry no source wording (0 passages to compare, 0 sources); largest share CT20, 122 of 182 source-key citations, as in the previous review; no layer added, removed or reordered, so contents not compared.

Research link: the targets are the level-one classifications of Chenevier–Lannes (2014) and Chenevier–Taïbi (2020), which rest on Arthur's multiplicity formula and Taïbi (2017); Chenevier–Taïbi (2019) realise the weight-13 forms on the Leech lattice, using Böcherer's criterion (1989) and Mœglin–Renard (2018). Rests on the README's sources.

## Not verifiable

- Böcherer, *Siegel modular forms and theta series* (1989), Theorem 5: not among the recorded texts; §6.12 stands on BoechererNote p. 1 and CT20 Proposition 5.12, which state it in the setting of the five cases.
- The true number of gap declarations the pull request closes across its 51 READMEs (C02) was not recounted; only the disagreement between the title and the description's own breakdown was checked.

## Source issues

- none

## For the human reviewers

- **Declared gaps.** `packages/LevelOneAutomorphicFormsForClassicalGroups/design/plan.json` still lists `sp2g-lowest-weight-modules` and `split-orthogonal-regular-form`; the README at this head cites AutomorphicFormsOnReductiveGroups §6.9 and ReductiveGroups §9B.6 for them.
- **Licence.** §6.12 rests on Böcherer (1989), Theorem 5, read only through BoechererNote, an unpublished three-page note on one author's page; the README's reference list carries the note, and the 1989 paper has no recorded text.
