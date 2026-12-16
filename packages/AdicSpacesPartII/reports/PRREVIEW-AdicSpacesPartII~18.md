# Review of AdicSpacesPartII (pull request #4629 at ce4bb71)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 39 changed lines since `72435ad`. The change adds one supplier section, R0.23 (pseudoaffinoid algebras over a complete discrete valuation ring), and one reference line; I read each clause of R0.23 against Lourenço's preprint at its locators, recomputed the three Checks, and checked placement, ownership, the dependency order and the elaboration. One finding: the second Check says the algebra `O⟦t⟧⟨π/t⟩[1/t]` contains no field "when `O` has characteristic zero", which is false for `O = ℚ⟦π⟧`; the hypothesis meant is mixed characteristic. The statement (i)–(iv) itself agrees with the source. There are three small corrections and two format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — The second Check of R0.23 says `A` contains no field whenever `O` has characteristic zero; this fails in equal characteristic zero

R0.23 is stated for every complete discrete valuation ring `O`, so its Checks are read at that generality, and a reader who takes `O = ℚ⟦π⟧` or `ℂ⟦π⟧` is told something false. The Check on `A = O⟦t⟧⟨u⟩/(tu − π)` with `t` inverted ends (README, line 8235): "when `O` has characteristic zero, `A` contains no field." Take `O = ℚ⟦π⟧`. It has characteristic zero, `A` is an `O`-algebra, and `A ≠ 0` because `A/πA = ℚ((t))` by the same Check; so the structure map embeds the field `ℚ` in `A`. The argument behind the sentence needs two different characteristics: `A` has characteristic 0 (it maps to `K` by `t ↦ π`, `u ↦ 1`) while `A/πA = k((t))` has characteristic `p > 0`, so a subfield would have to have both. That is the mixed-characteristic case, which is also what the source says ([LOU17] Example 4.4, p. 9).

The smallest repair: replace "when `O` has characteristic zero" by "when `O` has mixed characteristic". If wished, add the control: "in equal characteristic `A` contains the residue field of `O`".

## C01 — The downstream-consumers paragraph does not record that DiamondsAndVStacksPartII D10.7 uses R0.23

A reader who looks up the users of R0.23 in this README finds none. The paragraph at lines 11065–11068 names D7.1 (R0.22) and D7.2 (R0.21) of DiamondsAndVStacksPartII only, while in this pull request that roadmap's D10.7 cites R0.23 *pseudoaffinoid-jacobson* in its *Needs:* line (its README, line 1079) and in its supplier contract (line 1822). A sentence at the end of the paragraph would do: "DiamondsAndVStacksPartII D10.7 uses R0.23 (*pseudoaffinoid-jacobson*)."

## C02 — The description gives no merge order against #6292, whose head conflicts with this one in this README

Whichever of the two merges second meets a conflict the description does not announce. A trial merge of this head with the head of #6292 conflicts in `TauCetiRoadmap/AdicSpacesPartII/README.md`: this head appends `[LOU17]` after `[Kedlaya-CM]`, the last line of References, and #6292 appends `[Jantzen]` after the same line. The description's list of shared folders does not name AdicSpacesPartII. One sentence would do: "#6292 also changes AdicSpacesPartII; both add a reference at the end of its References, and the second to merge is rebased on the other and keeps both lines."

## C03 — Untouched text: 87 of the 96 `example`s of `TauCetiRoadmap/AdicSpacesPartII/Suggested.lean` are admitted with `sorry`

An admitted example tests nothing beyond the README Check it mirrors (the first are at lines 112–118). A separate pull request could prove those that close quickly and leave the rest to the README's Checks.

## N01 — Untouched text: the three links under "From the analytic suppliers" (README, lines 11324–11326) are pinned to commits

Each could link the README by its path on `main`, or name the roadmap alone.

## N02 — Untouched text: `Suggested.lean` picks the ideal of `IsAdicRing.ideal` with `Classical.choose` (line 189) and the statement of `IsAdicRing.adicCompletion` contains a `letI` (line 202)

Taking the ideal as an argument and naming the instance would state both more cleanly.

## Verified sound

Previous review (of this same head): no finding. Its three small corrections and two format notes are not repaired, the head being unchanged; they are C01–C03, N01, N02 above. R01 is new: the previous table computed Check 2 in mixed characteristic only.

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| R0.23 definition of a pseudoaffinoid `O`-algebra | `A₀ = ℤ_p⟨T⟩`; `A₀ = O⟦t⟧⟨u⟩/(tu−π)`; zero ring | `(m,n) = (0,1)`, `(1,1)` quotients of `O⟦T⟧⟨X⟩`; `0` is a Tate ring by R0.1's convention (line 488) | matches LOU17 Def. 4.1, p. 8; source's `K` has no characteristic hypothesis (Notation, p. 3) |
| R0.23 (i) | `B₀` noetherian; rational subset `{|T| ≤ |p|}` of `Spa ℚ_p⟨T⟩`; empty rational subset | `B⁺` = integral closure of `B₀` = `B°`; `ℤ_p⟨T/p⟩ = ℚ_p⟨T/p⟩°`; empty subset = `Spa 0`, `0` pseudoaffinoid | matches LOU17 Lemma 4.2 and the sentence after it, p. 8 |
| R0.23 (ii) | Check 2's algebra, `𝔪 = πA` | `A/𝔪 = k((t))` complete; strongly noetherian by R0.1 (line 487) | matches LOU17 Def. 3.1 (p. 5), Prop. 4.6 (p. 9) |
| R0.23 (iii) | `𝔪 = πA`; `A = 0` | one rank-one point per `𝔪` (a complete field has one rank-one class); `A = 0`: `Max` and `Spa` empty | matches LOU17 Prop. 3.3(3), p. 6 |
| R0.23 (iv) | `O = 𝔽_p(s)⟦π⟧`, `ℤ_p`, `ℚ⟦π⟧` | `R = O⟦T⟧⟨X⟩` is `(π,T)`-complete with `R/(π,T) = k[X]` excellent; `R` regular, so universally catenary | true in every characteristic; matches LOU17 Prop. 4.6, p. 9 |
| Check 1 (`ℚ_p⟨T⟩`) | `O = ℤ_p` | (iii) gives Jacobson = *affinoid-jacobson* (line 3843); `{|T| ≤ |p|}` = `Spa(ℚ_p⟨T/p⟩, ℤ_p⟨T/p⟩)` | true |
| Check 2 (`O⟦t⟧⟨π/t⟩[1/t]`) | `O = ℤ_p`; `O = ℚ⟦π⟧`; `O = 𝔽_p⟦π⟧` | `A/πA = k⟦t⟧⟨u⟩/(tu)[1/t] = k((t))` ✓; `ℤ_p`: char 0 vs char `p`, no subfield ✓; `ℚ⟦π⟧`: char 0 and `ℚ ⊆ A` ✗ | last clause false: R01 |
| Check 3 (zero algebra) | `A = 0` | `0` a topologically nilpotent unit, `A₀ = 0 = O/(1)`; `Max A = ∅ = Spa` | true |
| Reference line `[LOU17]` | arXiv stamp | `arXiv:1711.06903v1`, 18 Nov 2017; title and author agree | true |
| Description: "AdicSpacesPartII gains R0.23 (…), cited by D10.7" | this head | R0.23 at line 8200; D10.7 *Needs:* at line 1079 of the consumer | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R0.23 | AdicSpacesPartII R0.1 *noetherian-type-huber-ring* | line 468 | yes: a Tate ring with a noetherian ring of definition is strongly noetherian (line 487) | internal |
| R0.23 | AdicSpacesPartII R0.1 *huber-standing-class* | line 591 | yes: stability under topologically finite type extensions | internal |
| R0.23 | AdicSpacesPartII R0.9 *affinoid-jacobson* | line 3843 | yes, for Check 1 | internal |
| R0.23 | Tau Ceti `TauCeti.Excellence.IsExcellentRing` | `TauCeti/RingTheory/RegularLocalRing/Excellent.lean` | yes: the predicate of (iv) | library |
| DiamondsAndVStacksPartII D10.7 (consumer) | AdicSpacesPartII R0.23 *pseudoaffinoid-jacobson* | this head, line 8200 | yes: (i) for rational localizations, (iii) for Jacobson and density | consumer |

- Downstream use: DiamondsAndVStacksPartII D10.7's "the pseudoaffinoid chart is Jacobson with dense maximal-support points", 3 clauses: chart pseudoaffinoid → R0.23 definition and (i); Jacobson and density → R0.23 (iii); a point with maximal support → Tau Ceti `TauCeti.ValuationSpectrum.exists_mem_spa_supp_eq_of_isMaximal`.
- The change: 39 insertions, 0 deletions in `README.md`; one heading added, none removed or retitled; `Suggested.lean` untouched. R0.23 is the next free id after R0.22, at the end of Layer R0 before its Examples; no old line changed; the added lines hold no HTML, hidden characters or record line. The one added list line (`[LOU17]`, line 11434) is a true reference entry for the source R0.23 cites.
- Sources: 5 locators of LOU17 read in the arXiv v1 text (Def. 3.1 p. 5; Prop. 3.3 p. 6; Def. 4.1 and Lemma 4.2 p. 8; Prop. 4.6 and Example 4.4 p. 9). The locators are ones the consumer's README already gives. None of the 15 seeded targets lies in changed or affected text.
- Library: `TauCeti.Excellence.IsExcellentRing` opened at the pin; no declaration of the pinned Mathlib or Tau Ceti mentions pseudoaffinoid or pseudorigid algebras.
- Ownership: "pseudoaffinoid", "pseudorigid", "Jacobson–Tate" occur in no roadmap on main or at an open head other than this pull request's R0.23 and its consumer DiamondsAndVStacksPartII.
- Dependency check: `depcheck: 34 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0; 158 `sorry` warnings, no other message. No declaration added or changed, so no signature comparison was needed.
- Overlap check: read AdicSpacesPartIII, AdicEtaleGeometry, AdicSpacesPartIV, PerfectoidSpaces, DiamondsAndVStacks; nothing shared (none states pseudoaffinoid algebras, the Jacobson–Tate property or excellence of rings formally of finite type over a discrete valuation ring).

Source independence: changed passages only; 6 passages of R0.23 (definition, (i)–(iv), Check 2) compared with 1 source, LOU17; shared runs are the forced wording of the definition, at most 8 consecutive words; largest share of the README's locators Huber96, not cited by the change; contents not compared, the change adding, removing and reordering no layer.

Research link: R0.23 states Lourenço's 2017 results on pseudoaffinoid algebras (the pseudorigid spaces of Johansson–Newton), used by DiamondsAndVStacksPartII D10.7; the roadmap otherwise builds Huber's foundations of adic spaces (1994, 1996). Rests on LOU17 §§3–4 and the README's overview.

## Not verifiable

- none: the one source the change cites, LOU17, was read at every locator.

Automatic checks set aside as false positives: two names, `AdicSpace.IsFinite.finite_residueFieldCompletion` and `AdicSpace.IsFinite.residuePlus_eq_localization`, were reported as undeclared names presented as this roadmap's declarations; R0.22 (README, lines 8156–8157) introduces both as "suggested names", which marks them as proposals.

## Source issues

- none

## For the human reviewers

- none
