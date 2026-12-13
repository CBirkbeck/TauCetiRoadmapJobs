# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of the 9 lines changed since `e022175`, all of them *Needs:* lines (§§3.3, 6.12, 8.4, 8.5). Accepted, with no finding: each citation the changed lines make resolves at this head to a section that states what is used, and the previous small correction on §6.12 is repaired. One small correction (three places still cite ModularityAndLanglandsExtensions §3.15, a number that roadmap does not use, and the new supplier of §3.3 is in no list) and four format notes, none blocking; one question for the author and two facts for the human reviewers are carried over.

## C01 — Three places still cite ModularityAndLanglandsExtensions §3.15, which does not exist, and nothing but the *Needs:* line of §3.3 names the section that replaced it

A reader who follows the Layer 3 Dependencies (line 1191), the scope paragraph (line 2923) or the supplier contract "§3.15: local Arthur packets with their pairings, under a fixed Whittaker datum" (line 3123) finds no such section: ModularityAndLanglandsExtensions says in its own contracts that "the section numbers 3.12 and 3.15 are not used" and that Arthur's local classification is EndoscopicTransferAndUnitaryTraceComparison §11.0g. The *Needs:* line of §3.3 (line 910) now cites §11.0g correctly, but the roadmap has no `### From TauCetiRoadmap.EndoscopicTransferAndUnitaryTraceComparison` entry and the Layer 3 Dependencies do not name that roadmap. The three lines are untouched text, and no statement depends on the difference: §11.0g (local packets and pairings) with ModularityAndLanglandsExtensions §3.17(a) (unbounded localizations, unramified and trivially paired almost everywhere) covers what §3.3 uses.

Drop "3.15" from lines 1191 and 2923 and add "EndoscopicTransferAndUnitaryTraceComparison §11.0g" there; move the clause of line 3123 into a contract entry for that roadmap (§11.0g: local Arthur packets of split symplectic and quasi-split special orthogonal groups over a characteristic-zero local field, with their pairings).

## N01 — The Conway-group layer of CFSGBasicProperties is now cited under two names

The *Needs:* lines of §§8.4 and 8.5 say "Layer 8"; lines 2596, 2647, 2846, 2913, 3178 and 3214 still say "P2-L". Both resolve (the heading is "Layer 8: Golay code, Leech lattice and the Conway groups (P2-L)"); one name throughout would read better.

## N02 — The heading "6.12 Böcherer's criterion in five cases" (line 2168) heads a statement for every `n ≡ 0 mod 8`, `g ≥ 1`, `ν ≥ 1`

Unchanged from the previous review. If the heading is reworded, keep the id and leave an anchor line for the old heading.

## N03 — Untouched text: the heading "4.13 Mass tables through SO₁₇ and Sp₁₆" (line 1484) and the label "4.17 The masses of Sp₁₆" (line 1563) name masses the text says are not determined

Unchanged from the previous review.

## N04 — Untouched text: §1.6 (line 286) does not name the Tau Ceti declarations that realise its first two items

Unchanged from the previous review: `TauCeti.ModularForm.ClassicalWeightVector`, `ClassicalWeightVector.ofDoubledCoords`, `ClassicalWeightVector.IsRegular` and `ClassicalWeightVector.isRegular_iff_no_repeated_coordinates_except_central_zero` in `TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.lean`. An *In Tau Ceti:* line after the statement would name them; the statement stays.

## Questions for the author

- Carried over: §6.12 states the criterion for all `n ≡ 0 mod 8`, `g ≥ 1`, `ν ≥ 1`, while the one readable text (BoechererNote p. 1) states it for rank 16 or 24 and weight 13. Does Böcherer's Theorem 5 carry a further hypothesis that the general statement should repeat? Böcherer's 1989 paper is not among the recorded texts and I could not open it.

## Previous findings

The previous review (at `e022175`) had no finding. Its remarks:

- C01 (the *Needs:* line of §6.12 read as if MetaplecticAutomorphicForms §6.14 supplied the criterion) — repaired: "MetaplecticAutomorphicForms §6.14 only for the adelic comparison (the criterion itself is Böcherer's Theorem 5)" (line 2182); the contract bullet (line 3148) already says "the adelic counterpart".
- N01 (heading of §6.12) — not repaired, untouched: N02 above.
- N02 (headings 4.13 and 4.17) — not repaired, untouched: N03 above.
- N03 (§1.6 names no Tau Ceti declaration) — not repaired, untouched: N04 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3 *Needs:* | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes (line 4550 at this head; also on `main`) | yes | local Arthur packets and pairings with `S_ψ` for split symplectic groups over a characteristic-zero local field; bounded packets multiplicity free, pairing bijective at `p`-adic places |
| §3.3 *Needs:* | ModularityAndLanglandsExtensions §3.17 | yes (line 1623) | yes | multiplicity formula; (a) unbounded localizations by normalized induction, packets unramified and trivially paired almost everywhere; `m_ψ = 1` for `Sp_{2g}` (`Ĝ = SO_{2g+1}`, `N` odd) |
| §6.12 *Needs:* | MetaplecticAutomorphicForms §6.14 | yes (line 1778) | as the adelic comparison only, which the line now says | the criterion is cited to Böcherer's Theorem 5 through BoechererNote p. 1 and CT20 Proposition 5.12 |
| §8.4 *Needs:* | CFSGBasicProperties Layer 8 | yes (line 1139; §8.1) | yes | explicit equivalence of the `M24` model with the full permutation automorphism group of the Golay code |
| §8.4 *Needs:* | AlgebraicCodingTheory Layer 5; SporadicOrders Layer 1; Rank24LatticeConstructions Layer 6 | yes (lines 240, 197, 823) | yes | extended Golay code; `M24` model of order `244823040`; Leech lattice by Construction B; clauses untouched |
| §8.5 *Needs:* | CFSGBasicProperties Layer 8 and §8.5 | yes (lines 1139, 1229) | yes | `Co₀ = O(Leech)`, its order, simplicity of `Co₁` (§§8.2–8.3); average characteristic polynomial (§8.5) |
| §8.5 *Needs:* | OrthogonalTamagawaAndLatticeMass §4.2; Rank24LatticeConstructions Layer 6 | yes (lines 534, 823) | yes | clauses untouched, as in the previous review |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.3 Check (spherical member against whole packet) against the Check of the newly cited §11.0g | `Sp₂ = SL₂`, Frobenius `↦ diag(−1, −1, 1) ∈ SO₃` | centralizer `S(O₂ × O₁) ≅ O₂`, `π₀ = ℤ/2`; supplier: component group `C₂`, pairing bijective at `p`-adic places, so 2 members | agree | none |
| §3.3 Check (Saito–Kurokawa sign), with `ε_ψ` of §3.2 | `ψ = Δ_w[2] ⊕ [1]`, `w = 2k − 3`; `k = 10`, `k = 11` | `i^{w+1} = i^{2k−2} = (−1)^{k−1}`: `−1` at `k = 10` (lift exists), `+1` at `k = 11` (none) | holds | none |
| §8.4, order of `M24` cited from SporadicOrders Layer 1 | factorisation | `2¹⁰ · 3³ · 5 · 7 · 11 · 23 = 1024 · 27 · 5 · 7 · 11 · 23 = 244823040` | agrees with the supplier's value | none |
| §6.12, points of evaluation `n/2 − g` in the five cases | `(8,16)`, `(8,24)`, `(12,24)`, `(16,24)`, `(24,24)` | `0, 4, 0, −4, −12`: outside any first-occurrence range restriction, so §6.14 is a comparison, as the line now says | consistent | none |

The diff changes no statement; the rows of the previous review for untouched statements stand as in that review, of `e022175`.

- Cross-roadmap citations resolved at this head: the 7 rows above (11 cited sections or layers); EndoscopicTransferAndUnitaryTraceComparison §11.0g and ModularityAndLanglandsExtensions §3.17 read in full; ModularityAndLanglandsExtensions has no §3.15 at this head, on `main` or at `e022175` (C01).
- Source locators: no locator is added or changed; of the seeded sample none falls in a changed passage. BoechererNote p. 1 and CT20 Proposition 5.12 stand as checked in the previous review.
- Automatic checks: all passed, including the targeted build. Dependency check output: `depcheck: 35 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line. EndoscopicTransferAndUnitaryTraceComparison is on `main` and earlier in the merge order.
- Elaboration with `lake env lean`: `sorry` the only warning (lines 92, 135, 148, 160). `Suggested.lean` is unchanged, so no signature comparison or one-tactic probe was due.
- The roadmap as a record: the folder differs from the merge base in the README only (80 insertions, 81 deletions); 8 layers at both, no heading, id or item removed.
- Pull request's text: the sentences on this roadmap (§9B.6; the citations of §§6.9, 7.8, 3.34, 8.5; §4.2; §6.12; no supplier gap) hold at this head; the 9 changed lines alter nothing they describe.
- Overlap facts: one other open pull request changes this roadmap and merges cleanly with this one; no id this README cites is dropped or defined only by an open revision; the ids this pull request adds to other roadmaps that others add too (the second to merge renumbers its addition and its citations) are not cited by this README.

Overlap check: read SiegelModularForms, Rank24LatticeConstructions, OrthogonalTamagawaAndLatticeMass (on `main`; the closest open ones are revisions of these; the list by results and headings is empty); nothing shared.

Source independence: changed passages only; the 4 changed *Needs:* lines carry no source wording (0 passages to compare, 0 sources); largest share CT20, 122 of 182 source-key citations, as in the previous review; no layer added, removed or reordered, so contents not compared.

Research link: the targets are the level-one classifications of Chenevier–Lannes (2014) and Chenevier–Taïbi (2020), which rest on Arthur's multiplicity formula and Taïbi (2017); Chenevier–Taïbi (2019) realise the weight-13 forms on the Leech lattice, using Böcherer's criterion (1989) and Mœglin–Renard (2018). Rests on the README's sources.

## Not verifiable

- Böcherer, *Siegel modular forms and theta series* (1989), Theorem 5: not among the recorded texts; §6.12 stands on BoechererNote p. 1 and CT20 Proposition 5.12, which state it in the setting of the five cases.

## Source issues

- none

## For the human reviewers

- **Declared gaps.** `packages/LevelOneAutomorphicFormsForClassicalGroups/design/plan.json` still lists `sp2g-lowest-weight-modules` and `split-orthogonal-regular-form`; the README at this head cites AutomorphicFormsOnReductiveGroups §6.9 and ReductiveGroups §9B.6 for them.
- **Licence.** §6.12 rests on Böcherer (1989), Theorem 5, read only through BoechererNote, an unpublished three-page note on one author's page; the README's reference list carries the note, and the 1989 paper has no recorded text.
