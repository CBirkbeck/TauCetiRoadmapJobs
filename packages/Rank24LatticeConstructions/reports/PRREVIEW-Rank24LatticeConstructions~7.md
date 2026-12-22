# Review of Rank24LatticeConstructions (pull request #7831 at 29d17d8)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `3f88161`. The checks covered the rewritten route and needs line of §3.1, the fingerprint record that calls the change editorial, and the description's sentence about this roadmap. The mathematics is right: the unimodularity criterion the new sentence states holds (Chenevier 2020, §5.1 (a), (c)), and the pinned proof of §3.1 uses exactly §2.1 and `RootfulNiemeierType.isUnimodular_lattice_iff`, so dropping §2.2 from the needs is correct and the change is editorial. Accepted with no findings, three small corrections and two format notes, none blocking. Two of the corrections and one format note are in text this pull request did not write. They come from one fact: the pinned Tau Ceti now proves all eight theorems of `Suggested.lean` in their uniform form, and four names the README cites have gone.

## C01 — §3.1, which the change rewrites, is proved in the pinned Tau Ceti, and the item does not name the declaration

An implementer reading "Prove `isUnimodular_lattice`" (README line 485) takes §3.1 as open. However, `RootfulNiemeierType.isUnimodular_lattice` in `TauCeti/LinearAlgebra/IntegralLattice/Rank24/Niemeier.lean` proves it for every row. Its proof is `(isUnimodular_lattice_iff r).mpr (natCard_glueSubgroup r)`, which is exactly the route the new sentence describes. The smallest repair is to add, after the Needs line, the line `*In Tau Ceti:* `RootfulNiemeierType.isUnimodular_lattice`.` The statement stays, as the roadmap's record.

## C02 — Untouched text: `Suggested.lean` restates eight theorems the pinned Tau Ceti proves, and its docstring says they are proved only for model lattices

Lines 43–45 of the module docstring say that Tau Ceti proves unimodularity and the root theorem "only for separately glued model lattices … not for `N_r`". At the pin this is out of date. Each of the eight declarations has a uniform counterpart:
- `RootfulNiemeierType.natCard_glueSubgroup`, `isLagrangian_glueSubgroup` and `four_le_sum_glueMinimum_of_mem_glueSubgroup`, in `Rank24/Glue/Lagrangian.lean`;
- `RootfulNiemeierType.isUnimodular_lattice`, `image_vectorsOfNorm_two_lattice` and `span_vectorsOfNorm_two_lattice`, in `Rank24/Niemeier.lean`;
- `BinaryGolay.two_nsmul_discriminantGroup_constructionBLattice` and `BinaryGolay.isIsotropic_constructionBLattice_iff_of_natCard_eq_two`, in `Rank24/Leech/HalfLattice.lean`.

In a scratch copy, the first seven close by `exact` of these. The eighth is the library's theorem with the class of `2e_∞` written as an existential.

The pinned Tau Ceti now proves §§2.1, 2.2, 2.3, 3.2 and 6.1 as well, and these sections carry no `*In Tau Ceti:*` line. The repair, for a separate pull request, is:
- name these declarations in those sections;
- remove the eight restatements from `Suggested.lean`, which leaves a docstring-only file, or one that keeps the not-yet-proved §§3.3, 4.3, 5.3 and 5.4 if they are statable;
- correct the docstring sentence.

## C03 — Untouched text: four Tau Ceti names cited in §§2.1–2.3 and the Layer 3 record line do not exist at the pin

These four names are declared nowhere in the pinned Tau Ceti:
- `RootfulNiemeierType.natCard_glueSubgroup_of_ne` (§2.1, line 326);
- `RootfulNiemeierType.isLagrangian_glueSubgroup_of_ne` (§2.2, line 357);
- `RootfulNiemeierType.four_le_sum_glueMinimum_of_mem_glueSubgroup_of_ne` (§2.3, line 379);
- `RootfulNiemeierType.exists_lattice_carrier_eq_sup_span_glueMinimum` (Layer 3, line 481).

The row-by-row `_of_ne` checks became a private `glueChecks_of_ne` in `Rank24/Glue/Lagrangian.lean`. The repair, for a separate pull request, is to cite the uniform theorems of C02 in place of the first three. The likely replacement for the fourth is `RootfulNiemeierType.lattice_carrier_eq_sup_span_glueGeneratorVectors` (`Rank24/Generators.lean`).

## N01 — In the new route sentence of §3.1, `|H|` is the order of the glue subgroup, while the table and §2.1 use `|H|` for the displayed entry

The new sentence (line 488) reads "or exactly when `|H|² = |A_R|`". Read with the table's meaning of `|H|`, this is the row identity that always holds, not the criterion. Writing `|H_r|² = |A_R|` there would match the clause that follows. §2.1, line 323 (untouched text), has the same double use; an earlier review raised it.

## N02 — Untouched text: §3.3 and §3.4 carry no locator

This was raised before and is not repaired. For §3.4, a pointer to Conway–Sloane 1982, Table V, for the 23 component lists would do.

## Previous findings

The previous review (of an earlier pull request on this roadmap) had no findings. Its remarks:
- N01 (`|H|` used for two numbers in §2.1): not repaired. README line 323 still reads "With `|H|² = |A_R|` it gives `|H_r|² = |A_R|`". It is untouched text, carried in N01 above.
- N02 (§3.3 and §3.4 have no locator): not repaired. It is untouched text, carried as N02.

## Verified sound

| statement | instances tried | values computed (README / independent) | result |
| --- | --- | --- | --- |
| §3.1: every `N_r` is unimodular (changed route) | `A₂₄`, `D₁₂²`, `E₈³`, `A₁²⁴`, `A₁₁ D₇ E₆` | `|A_R|/|H|²` = 25/5², 16/4², 1/1², 2²⁴/4096², 144/12²; all equal 1 | holds |
| §3.1 route: a glued lattice is unimodular ⇔ `H` is Lagrangian ⇔ `|H|² = |A_R|` | `D₈` along `[1]`; `D₁₆` with `H = 0`; `A₂₄` with `H = 0`; zero lattice | `D₈`: `μ = 2`, `2² = 4 = |A|`, gives `E₈`. `D₁₆`: `1 ≠ 4`, disc 4. `A₂₄`: `H^⊥ = ℤ/25 ≠ 0`, disc 25. Zero lattice: `1 = 1` | holds both ways; Chenevier §5.1 (a), (c) |
| §3.1: `isUnimodular_lattice_iff` states the second criterion as `|H_r|` = displayed order | pinned statement; `A₂₄` | `IsUnimodular ↔ Nat.card H_r = glueOrder`; via `glueOrder² = |A_R|`, `5 = 5 ⇔ 25 = 25` | holds |
| §3.1 needs: §2.1 alone, not §2.2 | pinned proof of `RootfulNiemeierType.isUnimodular_lattice` | `(isUnimodular_lattice_iff r).mpr (natCard_glueSubgroup r)`: uses §2.1's theorem only; Layer 3 Dependencies says "§2.1 for §3.1" | holds |
| §3.1 Check, `A₂₄` | index and discriminant | `|H| = 5`, disc `25/25 = 1` (not `25/5 = 5`); `[5]` has `μ = 5·20/25 = 4`, `[1]` has `μ = 24/25` | holds |
| §2.1, relied on by §3.1 (displayed orders) | rows `A₁₇E₇`, `A₁₅D₉`, `A₁₂²`, `A₁₁D₇E₆` | orders of the generators: lcm(6,2) = 6, lcm(8,4) = 8, 13, lcm(12,4,3) = 12; squares 36 = 18·2, 64 = 16·4, 169, 144 | holds |
| Headline 1 (table checks): `A₁₇ E₇` | `[31]` and its multiples | `μ = 3·15/18 + 3/2 = 4`; multiples have `μ` = 4, 6, 4, 4 | holds |
| Headline 2 (root systems): `D₁₆ E₈` | root counts | `2·16·15 + 240 = 480 + 240 = 720`, the displayed count | holds |
| Headline 3 (Leech): odd shift `s` | `B(s,s)`, `(1/2,…,1/2)` | `(9/4 + 23/4)/2 = 4`; `24·(1/4)/2 = 3`, value `1/2` | holds |
| C01 and C02: the pin proves the eight targets | scratch copy, `exact` of each Tau Ceti theorem | 7 of 8 close; the 8th rewrites to the library's form, `constructionBVectorClass` = class of `2e₀` | small correction |
| C03: four cited names | grep of the pinned Tau Ceti | 0 matches each; `glueChecks_of_ne` is private | small correction |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.1 | §2.1 (own) | yes, README line 317 | yes: `Nat.card H_r = r.glueOrder` | the only own need |
| §3.1 | Tau Ceti `RootfulNiemeierType.isUnimodular_lattice_iff` | yes, `Rank24/Niemeier.lean` | yes: unimodular ⇔ `|H_r|` = displayed order | no other roadmap cited |

- Downstream use: §3.1, 4 clauses: row `r` → `RootfulNiemeierType`; `N_r` → `RootfulNiemeierType.lattice`; unimodular → `IntegralLattice.IsUnimodular`; route → `isUnimodular_lattice_iff` with §2.1 (`RootfulNiemeierType.natCard_glueSubgroup`).
- Source locators: Chenevier 2020 §5.1 (a), (c) (Che20 lines 1065–1071, 1088–1092) for the route's criterion; Conway–Sloane 1982 Table V (CS82 lines 355–379) for §2.1's generators. Table V lists `g₁`, `g₂` and `N₂`, not `|H|`, which agrees with §2.1 sourcing the orders to *SPLAG*. The other sampled targets lie outside the changed and affected text and were not re-read this round.
- Library declarations opened at the pin: `isUnimodular_lattice_iff` and `isUnimodular_lattice` (`Rank24/Niemeier.lean`), the three uniform Layer 2 theorems (`Rank24/Glue/Lagrangian.lean`), the two Leech theorems (`Rank24/Leech/HalfLattice.lean`), and `lattice_carrier_eq_sup_span_glueGeneratorVectors` (`Rank24/Generators.lean`). The TauCeti and Mathlib pins are the same at the merge base, the head and `main`.
- Fingerprint: `Rank24LatticeConstructions.3.1` is recorded editorial and read as editorial. Main and the head have the same statement ("every `N_r` is unimodular"); the needs go from a choice "§2.1 or §2.2" to §2.1. It is correct.
- Description: the bullet "§3.1 needs §2.1, whose order criterion its argument uses, and not §2.2" agrees with the head. No section is removed or renumbered, no declaration is removed, and no supplier is added or dropped. No other roadmap cites Rank24LatticeConstructions §3.1.
- Dependency check: `depcheck: 80 roadmaps, 291 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 3f881611a266`. No change outside the pull request's own folders and record file.
- Elaboration of `Suggested.lean`: eight `sorry` warnings and nothing else. The worker's checks all passed.
- Filed text: none found.

Overlap check: read OrthogonalTamagawaAndLatticeMass, IntegralLattices, LevelOneAutomorphicFormsForClassicalGroups, ThetaSeries, OddUnimodularLatticesAndShadows, AlgebraicCodingTheory. Nothing is shared: all of them consume or cite the 23 row lattices and the Leech lattice as constructed here, and IntegralLattices 6E (line 3550) says it does not construct them. The change adds no object.

Source independence: changed passages only. 2 passages (the route sentence and the needs line of §3.1) were compared with 2 sources (Chenevier 2020 §5.1 (c), Conway–Sloane 1982 §2); nothing is shared beyond the forced statement of the criterion. The largest share is *SPLAG*, whose text and contents cannot be read. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: the 23 glued lattices and the Leech lattice are Niemeier's 1973 list, in the glue-code form of Conway–Sloane (1982). Chenevier (2020, §5.1 and §5.3) takes exactly these Lagrangians as input for the characteristic masses of Niemeier lattices. This rests on the README's References and on CS82 §4 and Che20 §5, both read.

Scope: mainstream mathematics — Niemeier, J. Number Theory 5 (1973), verified from CS82's reference list. Conway–Sloane, J. Number Theory 15 (1982), verified on the paper's first page. Chenevier, J. Théor. Nombres Bordeaux (2020), read in its HAL version. *SPLAG*, Springer (1999), not opened. The change adds no section, target or source.

## Filed text

Filed text: none found.

## Not verifiable

- *SPLAG* (Conway–Sloane 1999), Chapter 16 §1, cited by §3.1 and §2.1: paywalled, no legal open copy (settled as uncertified).
- Niemeier 1973, cited by §3.1: paywalled (settled as uncertified).

## Source issues

- none

## For the human reviewers

- Not tested: *SPLAG*, the source with the largest share of locators, could not be read legally, so the wording of §3.1's citations of it was not compared.
- Fact: all eight theorems of `Suggested.lean` are proved in the pinned Tau Ceti (C02), so the Layer 2, 3 and 6 headlines of this roadmap on `main` are complete in the library.
