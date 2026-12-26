# Review of Rank24LatticeConstructions (pull request #7831 at cf6e843)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `3f88161`. The checks covered the rewritten route, the needs line and the new `*In Tau Ceti:*` line of §3.1, the fingerprint record that calls the change editorial, and the description's sentence about this roadmap. The mathematics is right: the criterion in the route holds (Chenevier 2020, §5.1 (a), (c)), the pinned proof of §3.1 uses exactly §2.1 and `RootfulNiemeierType.isUnimodular_lattice_iff`, and the declaration the new record line names exists at the pin and states §3.1. This head repairs both remarks of the previous review that lay in changed text. Accepted with no findings, two small corrections and two format notes, none blocking; all four are in text this pull request did not write, and the one point left to the human reviewers is that *SPLAG* could not be read.

## C01 — Untouched text: `Suggested.lean` restates eight theorems the pinned Tau Ceti proves, and its docstring says they are proved only for model lattices

Lines 43–45 of the module docstring say that Tau Ceti proves unimodularity and the root theorem "only for separately glued model lattices … not for `N_r`". At the pin this is out of date. Each of the eight declarations has a uniform counterpart:
- `RootfulNiemeierType.natCard_glueSubgroup`, `isLagrangian_glueSubgroup` and `four_le_sum_glueMinimum_of_mem_glueSubgroup`, in `TauCeti/LinearAlgebra/IntegralLattice/Rank24/Glue/Lagrangian.lean`;
- `RootfulNiemeierType.isUnimodular_lattice`, `image_vectorsOfNorm_two_lattice` and `span_vectorsOfNorm_two_lattice`, in `Rank24/Niemeier.lean`;
- `BinaryGolay.two_nsmul_discriminantGroup_constructionBLattice` and `BinaryGolay.isIsotropic_constructionBLattice_iff_of_natCard_eq_two`, in `Rank24/Leech/HalfLattice.lean`.

§3.1 now names its declaration; §§2.1, 2.2, 2.3, 3.2 and 6.1 still carry no `*In Tau Ceti:*` line for theirs. The repair, for a separate pull request, is to name these declarations in those sections, remove the eight restatements from `Suggested.lean`, and correct the docstring sentence.

## C02 — Untouched text: four Tau Ceti names cited in §§2.1–2.3 and the Layer 3 record line do not exist at the pin

These four names are declared nowhere in the pinned Tau Ceti:
- `RootfulNiemeierType.natCard_glueSubgroup_of_ne` (§2.1, line 326);
- `RootfulNiemeierType.isLagrangian_glueSubgroup_of_ne` (§2.2, line 357);
- `RootfulNiemeierType.four_le_sum_glueMinimum_of_mem_glueSubgroup_of_ne` (§2.3, line 379);
- `RootfulNiemeierType.exists_lattice_carrier_eq_sup_span_glueMinimum` (Layer 3, line 481).

The row-by-row `_of_ne` checks became a private `glueChecks_of_ne` in `Rank24/Glue/Lagrangian.lean`. The repair, for a separate pull request, is to cite the uniform theorems of C01 in place of the first three; the likely replacement for the fourth is `RootfulNiemeierType.lattice_carrier_eq_sup_span_glueGeneratorVectors` (`Rank24/Generators.lean`).

## N01 — Untouched text: in §2.1, `|H|` stands for two numbers in one sentence

Line 323 reads "With `|H|² = |A_R|` it gives `|H_r|² = |A_R|`": the first `|H|` is the displayed table entry, the second the order of the subgroup. §3.1 now writes `|H_r|` for the order; "the displayed order" for the first would match it.

## N02 — Untouched text: §3.3 and §3.4 carry no locator

For §3.4, a pointer to Conway–Sloane 1982, Table V, for the 23 component lists would do.

## Previous findings

The previous review had no findings. Its remarks:
- C01 (§3.1 does not name the declaration that proves it): repaired. Line 494 reads "*In Tau Ceti:* `RootfulNiemeierType.isUnimodular_lattice`."
- N01 (`|H|` in the new route sentence of §3.1): repaired. Line 488 reads "or exactly when `|H_r|² = |A_R|`".
- C02, C03, N02 and the §2.1 half of N01: not repaired; untouched text, carried above as C01, C02, N02 and N01.

## Verified sound

| statement | instances tried | values computed (README / independent) | result |
| --- | --- | --- | --- |
| §3.1: every `N_r` is unimodular (changed route) | `A₂₄`, `D₁₂²`, `E₈³`, `A₁²⁴`, `A₁₁ D₇ E₆` | `|A_R|/|H_r|²` = 25/5², 16/4², 1/1², 2²⁴/4096², 144/12²; all equal 1 | holds |
| §3.1 route: glued lattice unimodular ⇔ `H` Lagrangian ⇔ `|H|² = |A_R|` | `D₈` along the spinor class; `D₁₆`, `A₂₄` with `H = 0`; zero lattice | `D₈`: `2² = 4 = |A|`, gives `E₈`. `D₁₆`: `1 ≠ 4`, disc 4. `A₂₄`: `1 ≠ 25`, disc 25. Zero: `1 = 1` | holds both ways; Chenevier §5.1 (a), (c) |
| §3.1: `isUnimodular_lattice_iff` states the second criterion as `|H_r|` = displayed order | pinned statement; `A₂₄` | `IsUnimodular ↔ Nat.card r.glueSubgroup = r.glueOrder`; with `glueOrder² = |A_R|`, `5 = 5 ⇔ 25 = 25` | holds |
| §3.1 needs: §2.1 alone | pinned proof of `isUnimodular_lattice` | `(isUnimodular_lattice_iff r).mpr (natCard_glueSubgroup r)`: §2.1's theorem and the criterion, nothing of §2.2 | holds |
| §3.1 record line | pinned `RootfulNiemeierType.isUnimodular_lattice` | type `(r : RootfulNiemeierType) : r.lattice.IsUnimodular`: every row, `N_r` itself, no extra hypothesis | names the right declaration |
| §3.1 Check, `A₂₄` | index and discriminant | `|H| = 5`, disc `25/5² = 1` (not `25/5 = 5`); `[1]` has `μ = 24/25`, `[5]` has `μ = 5·20/25 = 4` | holds |
| §2.1, relied on by §3.1 | rows `A₁₇E₇`, `A₁₅D₉`, `A₁₂²`, `A₁₁D₇E₆` | generator orders lcm(6,2) = 6, lcm(8,4) = 8, 13, lcm(12,4,3) = 12; squares 36 = 18·2, 64 = 16·4, 169, 144 | holds |
| C01, C02 (untouched text) | grep of the pinned Tau Ceti | uniform theorems present in `Lagrangian.lean`, `Niemeier.lean`; the four `_of_ne`/`glueMinimum` names: 0 matches | small corrections |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.1 | §2.1 (own) | yes, README line 317 | yes: `Nat.card H_r = r.glueOrder` | the only own need |
| §3.1 | Tau Ceti `RootfulNiemeierType.isUnimodular_lattice_iff` | yes, `Rank24/Niemeier.lean` | yes: unimodular ⇔ `|H_r|` = displayed order | no other roadmap cited |

- Downstream use: §3.1, 4 clauses: row `r` → `RootfulNiemeierType`; `N_r` → `RootfulNiemeierType.lattice`; unimodular → `IntegralLattice.IsUnimodular`; route → `isUnimodular_lattice_iff` with §2.1 (`RootfulNiemeierType.natCard_glueSubgroup`).
- Source locators: Chenevier 2020 §5.1 (a), (c) (Chenevier2020 lines 1065–1071, 1088–1092) read again for the route's criterion: a Lagrangian is isotropic with `I = I^⊥`, equivalently `|A| = |I|²`, and the overlattice is unimodular exactly then. The other sampled targets lie outside the changed and affected text.
- Library declarations opened at the pin: `isUnimodular_lattice_iff`, `isUnimodular_lattice` (`Rank24/Niemeier.lean`), `natCard_glueSubgroup` (`Rank24/Glue/Lagrangian.lean`), `glueOrder_sq_eq_natCard_glueModule` (`Rank24/Glue/Table.lean`).
- Fingerprint: `Rank24LatticeConstructions.3.1` is recorded editorial and read as editorial. The statement is the same on `main` and at the head; the needs go from the choice "§2.1 or §2.2" to §2.1, and a record line is added. Editorial is correct.
- Description: "§3.1 needs §2.1, whose order criterion its argument uses, and not §2.2" agrees with the head. No section, declaration or supplier is removed or added.
- Dependency check: `depcheck: 150 roadmaps, 767 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 3f881611a266 (CYCLE, UNRESOLVED and HELD block)`. No change outside the pull request's own folders and record file.
- Elaboration of `Suggested.lean`: eight `sorry` warnings and nothing else. The worker's checks all passed.
- Filed text: none found.

Overlap check: read OrthogonalTamagawaAndLatticeMass, IntegralLattices, LevelOneAutomorphicFormsForClassicalGroups, AlgebraicCodingTheory; nothing shared. The change adds no object; the other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only. 2 passages (the route sentence and the needs line of §3.1) compared with 1 source (Chenevier 2020 §5.1); nothing shared beyond the forced statement of the criterion. The largest share is *SPLAG*, whose text and contents cannot be read. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: the 23 glued lattices and the Leech lattice are Niemeier's 1973 list, in the glue-code form of Conway–Sloane (1982). Chenevier (2020, §5.1 and §5.3) takes exactly these Lagrangians as input for the characteristic masses of Niemeier lattices. This rests on the README's References and on Chenevier 2020 §5, read.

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
