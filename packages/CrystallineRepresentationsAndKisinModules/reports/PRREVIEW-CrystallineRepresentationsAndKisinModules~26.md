# Review of CrystallineRepresentationsAndKisinModules (pull request #3533 at d7bbadb)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `c5393aa`. Accepted. Each renamed occurrence was checked against `main` in this folder, in SelmerBoundsForAnticyclotomicTwists and in the family index. The reworded sentence of 5.6 was checked against 7.6, against the scope section and against FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2, and the title and description against the head. No stated result changes, and there is no finding. There are two small corrections. First, "quasi-Kisin module" already names Kisin-type modules in the literature, and those have a Frobenius endomorphism that `N(L)` lacks: for `ℤ_p(1)`, `φ` does not preserve it. Second, one occurrence of the old name, in the Origin of 5.7, was not renamed. One format note on untouched text is carried over. For the human reviewers, the folder name and the licence of [ShortProof] are recorded as before.

## C01 — "Quasi-Kisin module" already names another object in the literature, one whose Frobenius preserves it, which `N(L)` does not do

A reader who looks up the new name will find two existing uses of it.

- Moon, *Extending p-divisible groups and Barsotti–Tate deformation ring in the relative case* (arXiv:1808.01580; IMRN 2021), Definition 2.2: a finite projective `R_0⟦u⟧`-module with a Frobenius endomorphism whose linearisation has cokernel killed by `E(u)`.
- Du–Liu–Moon–Shimizu, *Completed prismatic F-crystals and crystalline Z_p-local systems* (arXiv:2203.03444v2; Compositio 2024), Definition 4.1 and §4, titled "quasi-Kisin modules associated with crystalline representations": a Frobenius endomorphism of `E`-height `≤ r`, together with a connection.

Since `N(L)` is also attached to a crystalline lattice, that reader will take it for this object. It is not that object. Take `L = ℤ_p(1)`, with basis `e`, so that `a(L) = 1`:

- A form takes `1 ⊗ e` to `c·t` with `c ∈ K_{Γ'}`.
- For every `n ≥ 0`, `λ(φ^{n+1}(τ^{−1} ⊗ e)) = ct/([ε^{p^n}] − 1)` lies in `B_dR⁺`. So `τ^{−1} ⊗ e ∈ M(L)`, and 5.8 (f) gives `M(L) = A_inf·(τ^{−1} ⊗ e)`.
- By 5.8 (i), `N(L)` is the `S`-span of `n = v·τ^{−1} ⊗ e` for a unit `v` of `A_inf`.
- `φ(n) = φ(v)·μ^{−1} ⊗ e`. No power of `τ` brings this into `A_inf ⊗ L`: since `μ = ξτ`, that would make `ξ` divide `τ^{N−1}φ(v)`, but `θ(ξ) = 0` while `θ(τ) ≠ 0` (1.1, 1.2).
- So `φ` does not preserve `N(L)`. This is allowed by 5.8 (h) and by the Origin of 5.8, which states no finite height.

No stated result changes, because 5.6 defines the term. The sentence of 5.6 that explains the prefix (line 1319) could say so. For example: "The name is used here in this sense only; the quasi-Kisin modules of Moon (2021) and of Du–Liu–Moon–Shimizu (2024) have a Frobenius endomorphism of finite `E`-height." Both papers would then go under References. Alternatively, a name not already in use would avoid the clash.

## C02 — The Origin of 5.7 still calls `N(L)` the value-field module, a name the roadmap no longer defines

The rename missed one occurrence because a line break falls between "value-field" and "module": "here for the value-field module of a Kummer chart inside `A_inf`" (README, Origin of 5.7, lines 1362–1363). After this change no section defines that name, so a reader of 5.7 cannot tell that it means the `N(L)` of 5.6. Replacing it with "quasi-Kisin module" repairs it. The description's "in the 29 places where it occurs" would then read 30. Counted across line breaks, `main` has 14 occurrences in this README, 3 in `Suggested.lean`, 11 in SelmerBoundsForAnticyclotomicTwists and 2 in the family index.

## N01 — Untouched text: README notation table, the row for `ι` (line 100)

The row gives `ι` only as the inclusion of `B_cris` in `B_max`, while `ι` is also a finite index set (1.6 (b)) and the isomorphism `ℂ ≃ ℚ̄_ℓ` of 6.4. Adding "(Layer 7)" to that row would remove the clash.

## Previous findings

The previous review (of the pull request that introduced "value-field module", at `59c91a9`) accepted with no finding and no small correction.

- Its N01, the row for `ι` in the notation table, is not repaired. Line 100 is unchanged, and the change does not affect it; it is carried as N01 above.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| 5.6: `N(L) = M(L)^𝒦`, now named quasi-Kisin module | `L = ℤ_p` trivial, `a = 0` | 5.8 (f), (g): `M(L) = A_inf ⊗ L`; 5.8 (h): `φ(N(L)) ⊆ N(L)`; free of rank 1 over `S` | Moon Def. 2.2 and Du–Liu–Moon–Shimizu Def. 4.1 ask for a `φ`-stable finite module | compatible at `a = 0` |
| same | `L = ℤ_p(1)`, `a = 1` | forms send `1 ⊗ e` into `K_{Γ'}·t`; `M(L) = A_inf·τ^{−1}⊗e`; `φ(n) ∈ A_inf^×·μ^{−1}⊗e`, outside `M(L)` | both papers: `φ_M : M → M` | differs; C01 |
| 5.8 (h), `E^a φ(N(L)) ⊆ N(L)` | `ℤ_p(1)` | `E·μ^{−1} = (E/ξ)·τ^{−1}`; `E/ξ` a unit, since `E` and `ξ` both generate `ker θ` (1.2, 7.6 (b)) | — | consistent at the level of `M(L)` |
| 5.6, reworded sentence: no section identifies `N(L)` or `M(L)` with Kisin modules | the README searched for identifications | 7.6 (last paragraph), "Not owned here" and the overview (line 40) all deny one | §R07.4.2 on `main`: finite free `𝔖`-module, Frobenius, cokernel killed by `E(u)^h`, as 5.6 paraphrases | true |
| 7.6 (b) (seeded; cites 5.6) | `K` unramified, `π = −p` | `w = −1`, `A = 1`, `E(u) = u + p`, `c = 1`: `X + p = E(X)`; `A(π) = −p/(−p) = 1` | 7.6 states `A = 1` | agrees |
| Description: undoing the rename gives `main` except the 5.6 sentence | word diff of the four changed files after back-substitution | only "No" → "The prefix quasi marks the difference: no" | — | agrees |
| Description: "the 29 places where it occurs" | occurrences counted across line breaks | `main`: 14 + 3 + 11 + 2 = 30; head: 29 renamed, 1 left (README 1362–1363) | description says 29 | C02 |
| Record | layers and sections at `c5393aa` against head | 7 layers, none missing; 5, 5.6, 5.8, 5.9 retitled with ids and subjects kept | no anchor link into these headings on `main` or at any open head | sound |

- Changed passages: 19 inserted and 18 deleted lines in the folder (README 31, `Suggested.lean` 6, docstring only), read in full together with 5.7 and 7.6, which use the renamed term. Outside the folder, the changes are only in SelmerBoundsForAnticyclotomicTwists and the family index, both named as the pull request's own.
- Source locators: FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2 checked against 5.6's paraphrase. To test the name, Moon arXiv:1808.01580 Def. 2.2 and Du–Liu–Moon–Shimizu arXiv:2203.03444v2 Def. 4.1 and §4 were read. Caruso2019 is cited in no changed passage, and the rest of the seeded sample lies in untouched, unaffected text.
- Library declarations opened at the pin: none needed. `Suggested.lean` declares nothing, so there is no `#check @` comparison and no one-tactic probe.
- Cross-roadmap citations resolved on `main`: 5, namely FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.4.2, R07.4.16; PrismaticCohomologyPartIII §7.21; IdelicReciprocityCountsAndCyclotomicClassGroups §5.1.
- Automatic checks: all passed on this head. Direction check: `depcheck: 22 roadmaps, 102 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message.
- Record: no Lean declaration removed, added or restated; no layer or item removed; the ids of all four retitled headings are kept with their subjects.
- Downstream use (the consumer whose text changed): SelmerBoundsForAnticyclotomicTwists 3.3a cites "the quasi-Kisin module of CrystallineRepresentationsAndKisinModules §5.6". That is one clause, provided by 5.6 (`N(L) = M(L)^𝒦`, defined under that name at this head).

Overlap check: read WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology and CongruenceModulesOfThetaLifts (open), and SelmerBoundsForAnticyclotomicTwists, PadicComparisonForFunctorCohomology and PadicPeriodRings (`main`). "Quasi-Kisin module" occurs in no other roadmap, on `main` or at any open head. `N(L)` is owned here (5.6) and cited by SelmerBoundsForAnticyclotomicTwists. Breuil–Kisin modules are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2, and Breuil–Kisin modules with descent by SelmerLengthBoundsAndLocalLifting through PrismaticCohomologyPartIII §7.22; neither is claimed here.

Source independence: changed passages only. The one reworded sentence of 5.6 and the renamed phrases were compared with 3 texts (FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2, Moon Def. 2.2, Du–Liu–Moon–Shimizu Def. 4.1), and no wording is shared. The largest share of the README's source references is [ShortProof] (41 mentions). No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layer 7 identifies the route's objects with Fontaine's crystalline representations, Colmez's `B_max` (Caruso 2019), the Bloch–Kato `H¹_f` and the Breuil–Kisin embedding (Kisin 2006). 5.8 is set beside Kisin (2006) and Bhatt–Morrow–Scholze (2018). This rests on the README's Origin lines and References.

## Not verifiable

- The numbering of Moon (IMRN 2021) and Du–Liu–Moon–Shimizu (Compositio 2024) in print: the arXiv versions were read (1808.01580, latest; 2203.03444v2).
- The description's statement that "value-field module" occurs nowhere in the literature: it concerns the former name, and was not searched beyond the roadmaps.
- That the forms of `ℤ_p(1)` take every value `c·t` with `c ∈ K_{Γ'}`: this was not needed for C01. Only the inclusion of their values in `K_{Γ'}·t` (1.6, invariants of `B_dR`) was used.

## Source issues

- none

## For the human reviewers

- The title now names quasi-Kisin modules. The folder name `CrystallineRepresentationsAndKisinModules`, and with it the namespace and every citation of the roadmap, still names Kisin modules; the description keeps folder names unchanged.
- Licence: [ShortProof], cited in 5.6 beside the changed sentence, is read from a public repository that the sources service places in no licence class (Apache 2.0 by its own statement, as earlier reviews recorded). It was not re-examined here.
