# Review of AdicSpacesPartII (pull request #4629 at ce4bb71)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 39 changed lines since `72435ad`. The change adds one supplier section, R0.23 (pseudoaffinoid algebras over a complete discrete valuation ring), cited by DiamondsAndVStacksPartII D10.7, and one reference line. I checked each clause of R0.23 against Lourenço's preprint at the stated locators, recomputed its three Checks, and confirmed that the consumer's use is covered. I also checked the placement and numbering, ownership against main and the open pull requests, the dependency order and the elaboration. There is no finding. Accepted with three small corrections and two format notes, none blocking: two concern the change, and three concern untouched text that the automatic checks flagged. Nothing is left for a human to decide.

## C01 — The downstream-consumers paragraph does not record that DiamondsAndVStacksPartII D10.7 now uses R0.23

A reader who looks up R0.23's users here finds none. At this head the paragraph at lines 11065–11068 still names only D7.1 (R0.22) and D7.2 (R0.21) of DiamondsAndVStacksPartII. In the same pull request, that roadmap's D10.7 cites R0.23 *pseudoaffinoid-jacobson* in its *Needs:* line (its README, line 1079). Its new D7.12 also cites R0.18 *banach-completed-tensor-field-exactness* (its *Needs:* line 277 and supplier contract, line 1818). A sentence at the end of the paragraph would bring the list up to date: "DiamondsAndVStacksPartII D10.7 uses R0.23 (*pseudoaffinoid-jacobson*)", and, if wished, "and D7.12 uses R0.18 (*banach-completed-tensor-field-exactness*)".

## C02 — The description gives no merge order against #6292, whose head conflicts with this one in this README

Whichever of the two merges second will hit a conflict that the description does not warn of. This head appends `[LOU17]` after `[Kedlaya-CM]`, the last line of References. At its head, #6292 appends `[Jantzen]` after the same line, so the two additions collide. The description settles the order with #6292 for PadicHodgeTheory but says nothing about AdicSpacesPartII, and its list of shared folders does not name AdicSpacesPartII. One sentence would do: "#6292 also changes AdicSpacesPartII; both add a reference at the end of its References, and whichever merges second is rebased onto the other and keeps both lines."

## C03 — Untouched text: 87 of the 96 `example`s of `Suggested.lean` are admitted with `sorry`

An admitted example tests nothing beyond the README Check it mirrors. The first ones are at lines 112–118 of `TauCetiRoadmap/AdicSpacesPartII/Suggested.lean`. A separate pull request could prove the examples that close quickly and leave the rest to the README Checks.

## N01 — Untouched text: the three links under "From the analytic suppliers" (README, lines 11324–11326) are pinned to commits

Each could link the README by its path on `main`, or just name the roadmap.

## N02 — Untouched text: `Suggested.lean` picks the ideal of `IsAdicRing.ideal` with `Classical.choose` (line 189), and the statement of `IsAdicRing.adicCompletion` contains a `letI` (line 202)

Taking the ideal as an argument, and naming the instance instead of using `letI`, would state both more cleanly.

## Verified sound

Previous findings: none. The previous report (round 15) reviewed another pull request's head, which adds R1.10. It had no finding, and its remarks concern R1.10, which is absent here, or untouched text.

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| R0.23 definition of a pseudoaffinoid `O`-algebra | `O = ℤ_p`, `A₀ = ℤ_p⟨T⟩`; `A₀ = O⟦t⟧⟨u⟩/(tu−π)`; `ℂ_p`; zero ring | `(m,n) = (0,1)` and `(1,1)`: both quotients of `O⟦T⟧⟨X⟩`; `ℂ_p` has no noetherian ring of definition; `0 = O/(1)` | matches LOU17 Def. 4.1, p. 8 |
| R0.23 (i): tft `B` pseudoaffinoid, `B⁺ = B°`; rational subsets; morphisms tft | `B₀` noetherian; the rational subset `U = R(T/p)` of `Spa ℚ_p⟨T⟩` | `b ∈ B°` ⇒ `B₀[b] ⊆ ϖ^{−N}B₀` finite ⇒ `b` integral over `B₀`, so `B° ⊆ B⁺`; `O⁺(U) = ℤ_p⟨T/p⟩ = ℚ_p⟨T/p⟩°` | matches LOU17 Lemma 4.2 and next sentence, p. 8 |
| R0.23 (ii): strongly noetherian; `A/𝔪` complete; tft maps preserve `Max` | `A⟨X⟩ = A₀⟨X⟩[1/ϖ]`; Check 2's algebra | `A₀⟨X⟩` formally of finite type, so noetherian; `𝔪 = πA`, `A/𝔪 = k((t))` complete | matches LOU17 Def. 3.1 (p. 5), Prop. 4.6 (p. 9) |
| R0.23 (iii): Jacobson; maximal-support rank-one points dense, bijective onto `Max A` | `k = 𝔽_p(s)`, `𝔪 = πA` of Check 2; `A = 0` | an s-adic rank-two point has support `πA` for small `A⁺`: "rank-one" is needed, stated; one rank-one point per `𝔪`; `A = 0`: both empty | matches LOU17 Prop. 3.3(3), p. 6 |
| R0.23 (iv): excellent ring of definition | mixed and equal characteristic, `O = 𝔽_p(s)⟦π⟧` | `R/I` of finite type over `O/πⁿ` ⇒ `R` quasi-excellent (Gabber, Kurano–Shimomoto); `O⟦T⟧⟨X⟩` regular ⇒ universally catenary | true in every characteristic; matches LOU17 Prop. 4.6, p. 9 |
| Check 1 (`ℚ_p⟨T⟩`) | `O = ℤ_p` | (iii) gives Jacobson = *affinoid-jacobson* for this `A`; `R(T/p)` = `Spa(ℚ_p⟨T/p⟩, ℤ_p⟨T/p⟩)` | true |
| Check 2 (`O⟦t⟧⟨π/t⟩[1/t]`) | reduction mod `π`; map `t ↦ π, u ↦ 1` to `K` | `k⟦t⟧⟨u⟩/(tu)[1/t] = k((t))`; `p ↦ p ≠ 0` in `K`, so `char A = 0` while `char A/πA = p` ⇒ no subfield | true |
| Check 3 (zero algebra) | `A = 0` | `0` is a topologically nilpotent unit, `A₀ = 0`; `Max A = ∅`, `Spa = ∅` | true |
| Reference line `[LOU17]` | arXiv stamp, title, author | `1711.06903v1`, 18 Nov 2017; title and author agree; v1 page numbers = printed pages | true |
| Description: "AdicSpacesPartII gains R0.23 (…Jacobson–Tate with excellent rings of definition, after LOU17), cited by D10.7" | this head | R0.23 at line 8200 (ii), (iv); D10.7 *Needs:* line 1079 of the consumer | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R0.23 | AdicSpacesPartII R0.1 *noetherian-type-huber-ring* | line 468 | yes: a Tate ring with a noetherian ring of definition is strongly noetherian (line 487) | internal |
| R0.23 | AdicSpacesPartII R0.1 *huber-standing-class* | line 591 | yes: classes (a)/(b), stable under tft extensions | internal |
| R0.23 | AdicSpacesPartII R0.9 *affinoid-jacobson* | line 3843 | yes, for Check 1 | internal |
| R0.23 | Tau Ceti `TauCeti.Excellence.IsExcellentRing` | `TauCeti/RingTheory/RegularLocalRing/Excellent.lean` | yes: the predicate of (iv) | library |
| DiamondsAndVStacksPartII D10.7 (consumer) | AdicSpacesPartII R0.23 *pseudoaffinoid-jacobson* | this head, line 8200 | yes: (i) for rational localizations, (iii) for Jacobson | consumer |

- Downstream use: DiamondsAndVStacksPartII D10.7's "`R` is Jacobson", 3 clauses: `R` pseudoaffinoid → R0.23 (i), its chart having ring of definition `B⟦t⟧⟨πⁿ/t⟩`, formally of finite type over `O_E`; Jacobson → R0.23 (iii); a point with support `𝔪 ∌ π` → Tau Ceti `TauCeti.ValuationSpectrum.exists_mem_spa_supp_eq_of_isMaximal`.
- The change: 39 insertions, 0 deletions in `README.md`, 1 heading added, none removed or retitled, 2 layers unchanged, `Suggested.lean` untouched. R0.23 is the next free id after R0.22, at the end of Layer R0 before its Examples, and no earlier text names R0.23. The added lines contain no hidden characters, HTML or links other than the arXiv URL.
- Sources: LOU17 read at Def. 3.1 (p. 5), Prop. 3.3 (p. 6), Def. 4.1, Lemma 4.2 (p. 8) and Prop. 4.6 (p. 9). None of the 15 seeded targets falls in changed or affected text, so none was reopened.
- Library: Tau Ceti `TauCeti.Excellence.IsExcellentRing` and its instances (perfect fields, localizations, transport by isomorphisms); `TauCeti/AlgebraicGeometry/AdicSpace/Spa/Zariski/Basic.lean` (the Jacobson property only for affinoid algebras over a field); `exists_mem_spa_supp_eq_of_isMaximal` in `Spa/Support.lean`. None states R0.23.
- Ownership: "pseudoaffinoid", "pseudorigid" and "Jacobson–Tate" occur in no other roadmap on main or at an open head. ResolutionOfSingularitiesCharacteristicZero §7.2 owns the quasi-excellence of adic completions for ℚ-algebras only. The heads of #6292, #2772 and #5417 of this README add no R0.23.
- Dependency check: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 158 `sorry` warnings and no other message. No declaration was added or changed, so no signature comparison was needed.
- Overlap check: read AdicSpacesPartIII, AdicEtaleGeometry, AdicSpacesPartIV, PerfectoidSpaces and DiamondsAndVStacks for pseudoaffinoid algebras, Jacobson–Tate rings and the excellence of rings formally of finite type over a DVR. Nothing is shared: AdicSpacesPartIV's excellence results concern dagger algebras in characteristic 0 (*dagger-algebra-excellent*), and the others have Jacobson radicals only.

Source independence: changed passages only; 6 passages of R0.23 (title, definition, (i)–(iv)) compared with 1 source, LOU17. The shared runs are the forced wording of the definition and of short statements, at most 8 words (`pseudoaffinoid O-algebra is a complete Tate O-algebra A`). Largest share of the README's locators: Huber96, 268 mentions by key, not cited by the change. Contents not compared: the change adds, removes and reorders no layer.

Research link: R0.23 states Lourenço's 2017 results on pseudoaffinoid algebras (the pseudorigid spaces of Johansson–Newton). DiamondsAndVStacksPartII D10.7 uses them for the density of the generic fibre (Anschütz–Gleason–Lourenço–Richarz Lemma 2.17; Scholze–Weinstein 2020, Proposition 18.4.1). The rest of the roadmap builds Huber's foundations (1994, 1996). This rests on LOU17 §§1 and 4, the README's overview and DiamondsAndVStacksPartII D10.7.

## Not verifiable

- none: the one source the change cites, LOU17, was read at every locator.

Automatic checks set aside as false positives: two names, `AdicSpace.IsFinite.finite_residueFieldCompletion` and `AdicSpace.IsFinite.residuePlus_eq_localization`, were reported as undeclared names presented as this roadmap's declarations. R0.22 (lines 8156–8157) introduces both with the words "suggested names", which marks them as proposals.

## Source issues

- none

## For the human reviewers

- none
