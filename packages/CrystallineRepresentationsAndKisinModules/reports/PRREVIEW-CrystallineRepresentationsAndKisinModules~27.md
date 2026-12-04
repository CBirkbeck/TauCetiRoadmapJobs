# Review of CrystallineRepresentationsAndKisinModules (pull request #3533 at d7bbadb)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `c5393aa`. Accepted: the change renames `N(L)` and rewords one sentence of 5.6, and no statement, section id or Lean declaration changes; every renamed occurrence was compared with `main` in this folder, in SelmerBoundsForAnticyclotomicTwists and in the family index, and the reworded sentence was checked against 5.8, 7.6 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2. There is no finding. There are two small corrections: "quasi-Kisin module" already names, in two published papers, a module with a Frobenius endomorphism, which `N(L)` does not have (for `ℤ_p(1)`, `φ` does not preserve it); and one occurrence of the old name, in the Origin of 5.7, was missed. One format note on untouched text is carried over. Two facts are recorded for the human reviewers.

## C01 — "Quasi-Kisin module" already names another object in the literature, one that its Frobenius preserves, which `N(L)` is not

The description gives as the reason for the rename that the former name occurs nowhere in the literature. The new one does occur, for a different object attached to the same input, so a reader who looks it up is misled:

- Moon, *Extending p-divisible groups and Barsotti–Tate deformation ring in the relative case* (arXiv:1808.01580; IMRN 2021), Definition 2.2: a finitely generated projective `R_0⟦u⟧`-module with a `φ`-semilinear endomorphism whose linearisation has cokernel killed by `E(u)`.
- Du–Liu–Moon–Shimizu, *Completed prismatic F-crystals and crystalline Z_p-local systems* (arXiv:2203.03444v2), Definition 4.1 and §4, "Quasi-Kisin modules associated with crystalline representations": a module with a Frobenius endomorphism of `E`-height `≤ r` and a connection, attached to a lattice in a crystalline representation.

`N(L)` is also attached to a crystalline lattice, but it is not stable under `φ`. Take `L = ℤ_p(1)` with basis `e`, so `a(L) = 1`. A form sends `1 ⊗ e` to `c·t` with `c` fixed by `Γ'`, and `λ(φ^{n+1}(τ^{−1} ⊗ e)) = ct/([ε^{p^n}] − 1) ∈ B_dR⁺` for all `n ≥ 0`, so `τ^{−1} ⊗ e ∈ M(L)`; with 5.8 (f), `M(L) = A_inf·(τ^{−1} ⊗ e)`. By 5.8 (i), `N(L) = S·n` with `n = v·τ^{−1} ⊗ e`, `v` a unit of `A_inf`. Then `φ(n) = φ(v)·μ^{−1} ⊗ e = φ(v)ξ^{−1}·τ^{−1} ⊗ e`, which lies in `M(L)` only if `ξ` is a unit of `A_inf`; it is not (`θ(ξ) = 0`). So `φ(N(L)) ⊄ N(L)`, as 5.8 (h) (`E^a φ(N(L)) ⊆ N(L)`) and the Origin of 5.8 (no finite height stated) allow.

No stated result changes, since 5.6 defines the term. The sentence of 5.6 that explains the prefix (line 1319) could add, for example: "The name is used here in this sense only: the quasi-Kisin modules of Moon (2021) and of Du–Liu–Moon–Shimizu (2024) carry a Frobenius endomorphism of finite `E`-height, which `N(L)` does not." with the two papers under References. A name not in use would avoid the clash; that choice is the author's.

## C02 — The Origin of 5.7 still calls `N(L)` the value-field module, a name the roadmap no longer defines

One occurrence was missed because a line break separates the two words: "here for the value-field module of a Kummer chart inside `A_inf`" (README, Origin of 5.7, lines 1363–1364). At this head no section defines that name, so a reader of 5.7 cannot tell that the `N(L)` of 5.6 is meant. Replace it with "quasi-Kisin module". The description's "in the 29 places where it occurs" then reads 30: counted across line breaks, `main` has 14 occurrences in this README, 3 in `Suggested.lean`, 11 in SelmerBoundsForAnticyclotomicTwists and 2 in the family index, and the head renames 13, 3, 11 and 2.

## N01 — Untouched text: README, table of notation, the row for `ι` (line 100)

The row gives `ι` only as the inclusion of `B_cris` in `B_max`, while the letter is used for other objects in Layers 1 and 6. Adding "(Layer 7)" to the row would remove the ambiguity.

## Previous findings

The previous review read this same head and accepted with no finding. Its two small corrections and its format note stand unrepaired, as the head has not changed: C01 (the name is in use: line 1319 unchanged), C02 (lines 1363–1364 still read "value-field module"), N01 (line 100 unchanged). Each was verified again independently and is raised above.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| 5.6: `N(L) = M(L)^𝒦`, named quasi-Kisin module | `L = ℤ_p(1)`, `a = 1` | `M(L) = A_inf·τ^{−1}⊗e`; `φ(n) = φ(v)ξ^{−1}τ^{−1}⊗e ∉ M(L)` since `θ(ξ) = 0` | Moon Def. 2.2, DLMS Def. 4.1: `φ_M : M → M` | differs: C01 |
| same | `L = ℤ_p`, `a = 0` | 5.8 (f), (g): `M(L) = A_inf ⊗ L`; (h): `φ(N(L)) ⊆ N(L)` | `φ`-stable, rank 1 | agrees at `a = 0` |
| 5.8 (h), `E^a φ(N(L)) ⊆ N(L)` | `ℤ_p(1)` | `E·ξ^{−1}` is a unit of `A_inf` when `E`, `ξ` both generate `ker θ`; `Eφ(n) ∈ A_inf^×·τ^{−1}⊗e` | — | consistent in `M(L)` |
| 5.9 (b), membership in `M(L)` (seeded; retitled) | `L = ℤ_p`, `x = τ^{−1}` | definition: `λ(φ^{n+1}x) = c/([ε^{p^n}]−1) ∉ B_dR⁺` for `c ≠ 0`; so `x ∉ M(L)` | (b): `E^n c/τ ∉ B⁺`, `τ` vanishing at `θ∘φ`, `E` not | both exclude `x` |
| 5.6, reworded sentence: no section identifies `N(L)`, `M(L)` with Kisin modules | README searched for "Kisin" | overview (line 40), 7.6 (lines 1991–1993), scope list: each denies it | §R07.4.2 on `main`: finite free `𝔖`-module, `φ`, cokernel killed by a power of `E(u)`: as paraphrased | true |
| Description: undoing the rename gives `main` except one sentence | word diff of the four files | removed/added words: only "value-field"/"quasi-Kisin" (13 pairs outside folder; folder diff read in full) plus the 5.6 sentence | — | agrees |
| Description: "the 29 places" | counts across line breaks | `main` 14+3+11+2 = 30; head renames 29 | 29 | C02 |
| Record | layers and sections, `c5393aa` against head | 7 layers kept; 5, 5.6, 5.8, 5.9 retitled, ids and subjects kept; no declaration changed | no roadmap on `main` links to the old heading anchors | sound |

- Changed passages: 19 inserted, 18 deleted lines in the folder, read in full with 5.7, 5.8, 5.9 and 7.6, which use the renamed term. Outside the folder only SelmerBoundsForAnticyclotomicTwists and the family index change, both the pull request's own.
- Source locators checked against the text: 3 (FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2 on `main`; Moon arXiv:1808.01580 Def. 2.2; Du–Liu–Moon–Shimizu arXiv:2203.03444v2 Def. 4.1 and §4). Caruso2019 is cited in no changed or affected passage; the seeded sample other than 5.9 and 7.6 lies in untouched, unaffected text.
- Library declarations opened at the pin: none needed; `Suggested.lean` declares nothing, so no `#check @` comparison and no one-tactic probe apply.
- Cross-roadmap citations resolved on `main`: FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.4.2, R07.4.16; the 11 renamed occurrences in SelmerBoundsForAnticyclotomicTwists cite §§5.6–5.9 here, whose ids are kept.
- Automatic checks: all passed. Direction check: `depcheck: 22 roadmaps, 102 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message; single `import Mathlib`, no `set_option`.
- Downstream use (the consumer whose text changed): SelmerBoundsForAnticyclotomicTwists cites "the quasi-Kisin module of CrystallineRepresentationsAndKisinModules §5.6", 1 clause: the module → 5.6 (`N(L) = M(L)^𝒦`, defined under that name at this head).

Overlap check: read WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology, CongruenceModulesOfThetaLifts (open) and SelmerBoundsForAnticyclotomicTwists, PadicComparisonForFunctorCohomology, PadicPeriodRings (`main`); "quasi-Kisin" occurs in no roadmap outside this pull request; `N(L)` is owned here (5.6) and cited by SelmerBoundsForAnticyclotomicTwists; Breuil–Kisin modules are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2 and not claimed here.

Source independence: changed passages only: the reworded sentence of 5.6 and the renamed phrases compared with 3 texts (FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2, Moon Def. 2.2, Du–Liu–Moon–Shimizu Def. 4.1), none shared; largest share of the README's source references is [ShortProof]; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 7 identifies the route's objects with Fontaine's crystalline representations, Colmez's `B_max` (Caruso 2019), the Bloch–Kato condition and the Breuil–Kisin embedding; 5.8 is set beside Kisin (2006) and Bhatt–Morrow–Scholze (2018). Rests on the README's Origin lines and References.

## Not verifiable

- The printed numbering of Moon (IMRN 2021) and of Du–Liu–Moon–Shimizu in its journal version: the arXiv versions were read.
- The description's statement that "value-field module" occurs nowhere in the literature: not searched beyond the roadmaps.
- That nonzero forms on `ℤ_p(1)` exist over every Kummer chart: C01 uses 5.8 (f) and (i) for the shape of `M(L)` and `N(L)` instead.

## Source issues

- none

## For the human reviewers

- The title now names quasi-Kisin modules; the folder name `CrystallineRepresentationsAndKisinModules`, and with it the namespace and every citation, still names Kisin modules. The description keeps folder names unchanged.
- Licence: [ShortProof], cited in 5.6 beside the changed sentence, is a public repository the sources service places in no licence class; its status was not re-examined in this review.
