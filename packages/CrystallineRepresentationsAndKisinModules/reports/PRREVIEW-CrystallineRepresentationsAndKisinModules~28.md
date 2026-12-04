# Review of CrystallineRepresentationsAndKisinModules (pull request #3533 at 0310cfa)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 13 lines changed since `d7bbadb`, with the title and description read against this head. Accepted, with no finding and no small correction: both small corrections of the previous review are repaired, the sentence added to 5.6 is true (the example `ℤ_p(1)` was recomputed for an arbitrary Kummer chart, and the two definitions it cites were read at their locators), and the description agrees with the head, including its count of 30 renamed places. One format note on untouched text is carried over. Two facts are recorded for the human reviewers.

## N01 — Untouched text: README, table of notation, the row for `ι` (line 100)

The row gives `ι` only as the inclusion of `B_cris` in `B_max`, while the letter is used for other objects in Layers 1 and 6. Adding "(Layer 7)" to the row would remove the ambiguity.

## Previous findings

The previous review had no finding; its two small corrections and its format note are accounted for.

- C01 — repaired: 5.6 now says "The name has this meaning here only: the quasi-Kisin modules of Moon (2019, Definition 2.2) and of Du–Liu–Moon–Shimizu (2024, Definition 4.1) carry a Frobenius endomorphism of finite `E`-height"; both papers are under References.
- C02 — repaired: the Origin of 5.7 reads "here for the quasi-Kisin module of a Kummer chart inside `A_inf`"; the description now says "the 30 places", which is the count on `main` (14 + 3 + 11 + 2).
- N01 — not repaired: line 100 is unchanged; raised again above as a format note.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| 5.6, added sentence: for `L = ℤ_p(1)`, `φ(N(L)) ⊄ N(L)` | `L = ℤ_p(1)`, basis `e`, `a = 1`, any Kummer chart | forms: `λ(1⊗e) = c`, `j(g)c = χ(g)c` on `Γ'`; `j(Γ')` contains an open subgroup, so `c ∈ t·ℚ̄_p`; `τ^{−1}⊗e ∈ M(L)`; with (f), (i): `n = vτ^{−1}⊗e`, `v` a unit | `φ(n) = (φ(v)/(vξ))·n`; `θ(ξ) = 0`, so the coefficient is not in `A_inf` | true |
| same, sign control | `L = ℤ_p(−1)` | `c ∈ t^{−1}ℚ̄_p`; `M(L) = A_inf·τ⊗e`; `φ(τ⊗e) = ξ·τ⊗e ∈ M(L)` | the example needs the twist `+1`, as written | the stated twist is the right one |
| same, why the forms matter | `n = dτ^{−1}⊗e`, `d ∣ τ²` (all (f), (g), (i) allow) | `d = τ` would give `φ(n) = n`; `d` a unit gives `φ(n) ∉ M(L)` | the definition of `M(L)` forces `d` a unit (row 1) | claim rests on 5.6's definition, not on 5.8 alone |
| 5.6, added sentence: "5.8 (h) gives only `E^{a(L)} φ(N(L)) ⊆ N(L)`" | `ℤ_p(1)`: `φ(τ) = Eτv` | `E·φ(n) = (φ(v)/v)·(E/ξ)·n`, `E/ξ = v^{−1}` a unit | 5.8 (h) as stated, line 1427 | consistent |
| 5.6: cited definitions carry a Frobenius endomorphism of finite `E`-height | Moon Def. 2.2; Du–Liu–Moon–Shimizu Def. 4.1 | Moon2021 line 111: `φ_M : M → M`, cokernel of the linearisation killed by `E(u)` (height 1) | DuLiuMoonShimizu2024 line 1571: `φ_M` an endomorphism, `E`-height `≤ r` | as paraphrased |
| Origin of 5.7 (renamed phrase) | search for the old name across line breaks | 0 occurrences of "value-field module" in the four files at this head | `main`: 14, 3, 11, 2 | renamed everywhere |
| Description: undoing the rename gives `main` except in 5.6 and the two references | word diff of the folder against the merge base | 26 pairs old name / new name; the reworded sentence, the added sentence, two reference entries | description's "What does not change" | agrees |
| Description: statements on SelmerBoundsForAnticyclotomicTwists | its overview (lines 29–32), 3.3a (lines 770–776), References | gloss, one sentence in the overview, one in 3.3a, two references | description, fifth bullet of "What changes" | agrees |

The rows of the previous review for untouched statements stand as in that review, of `d7bbadb`.

- Changed passages: 10 inserted and 3 deleted lines, all in the README (5.6, the Origin of 5.7, References), read in full with 5.1 (c), 5.8 (f)–(i) and the conventions on groups over `G_p` and Kummer charts that the new sentence depends on. No statement, section id or Lean declaration changes. The seeded sample falls in the changed passages only at 5.6, checked above.
- Source locators checked against the text: 2 (Moon, arXiv:1808.01580v2, Definition 2.2; Du–Liu–Moon–Shimizu, arXiv:2203.03444v2, Definition 4.1); the years and versions in References agree with the texts read.
- Library declarations opened at the pin: none needed; `Suggested.lean` declares nothing, so no `#check @` comparison and no one-tactic probe apply.
- Cross-roadmap citations resolved: the citations of §5.6 from SelmerBoundsForAnticyclotomicTwists (3.3a and its dependency lines) at this head; ids kept.
- Outside the folder the pull request changes only SelmerBoundsForAnticyclotomicTwists and the family index, both its own.
- Automatic checks: all passed. Direction check: `depcheck: 22 roadmaps, 102 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message; single `import Mathlib`, no `set_option`, no declaration.
- Title and description read against the head and the change from `main`: no sentence contradicted, no change left unstated (revision of a roadmap on `main`; 7 layers kept, Layer 5 and 5.6, 5.8, 5.9 retitled with ids and subjects kept).

Overlap check: read WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology, CongruenceModulesOfThetaLifts (open) and SelmerBoundsForAnticyclotomicTwists, PadicComparisonForFunctorCohomology, PadicPeriodRings (`main`); `N(L)` is owned here (5.6) and cited by SelmerBoundsForAnticyclotomicTwists; Breuil–Kisin modules are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2 and not claimed here; nothing else shared.

Source independence: changed passages only: the added sentence of 5.6 and the two reference entries compared with 2 sources (Moon2021 Definition 2.2, DuLiuMoonShimizu2024 Definition 4.1), none shared; largest share of the README's source references is [ShortProof]; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 7 identifies the route's objects with Fontaine's crystalline representations, Colmez's `B_max` (Caruso 2019), the Bloch–Kato condition and the Breuil–Kisin embedding; 5.8 is set beside Kisin (2006) and Bhatt–Morrow–Scholze (2018). Rests on the README's Origin lines and References.

## Not verifiable

- The printed numbering of Moon (IMRN 2021) and of Du–Liu–Moon–Shimizu in its journal version: the arXiv versions were read, and the README cites those versions.
- The description's statement that "value-field module" occurs nowhere in the literature: not searched beyond the roadmaps.

## Source issues

- none

## For the human reviewers

- The title now names quasi-Kisin modules; the folder name `CrystallineRepresentationsAndKisinModules`, and with it the namespace and every citation, still names Kisin modules. The description keeps folder names unchanged.
- Licence: [ShortProof], cited in 5.6 beside the changed sentence, is a public repository the sources service places in no licence class; its status was not re-examined in this review.
