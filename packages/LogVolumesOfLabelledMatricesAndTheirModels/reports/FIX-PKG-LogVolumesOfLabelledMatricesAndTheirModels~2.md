# FIX-PKG-LogVolumesOfLabelledMatricesAndTheirModels~2: repair of the package review

Review settled: `REV-PKG-LogVolumesOfLabelledMatricesAndTheirModels` (one finding F01, small corrections C01–C03, format notes N01–N05). Its "For the human reviewers" section (scope, licence, suppliers) lists no finding and changed nothing.

## F01 (P2) — applied

Check of 2.2 (`packages/LogVolumesOfLabelledMatricesAndTheirModels/README.md`, Layer 2): "the pair has fibres with 2, 0, 0 and 2 elements on Ω_({0})" → "the pair has fibres with 1, 0, 0 and 1 elements on Ω_({0}), so it is not onto and not uniform (2.1(a))". Recomputed: a ↦ (a, a) on Ω_({0}) = Fin 2 has the fibres {0}, ∅, ∅, {1}; it misses (0, 1), and a uniform variable is onto by 2.1(a), so the pair is not uniform and, by 2.2(a), its two uniform members are not independent.

Pattern: every other fibre count in a Check was recomputed and is right: 1.1 (fibres 3 and 1), 2.1 (2 and 2 against 3 and 1 on Ω_({0,1})), 2.4 (ω(0) + 2ω(1) takes 0, 1, 2, 3 once each; 3ω(0) only 0 and 3), 2.6 (cells 1, 3, 1, 3 = n_a·m_b/8; 8, 24, 8, 24 after the fresh copy).

## C01 (small correction) — disputed

The premise does not hold: both roadmaps have companion Lean files, in their accepted packages. The review read the board's main checkout, where `packages/DimensionModulesAndDefinableSubspaces/` and `packages/DimensionModulesAndDefinableSubspacesPartII/` hold only their designs. Their packages are on the board branches `chris-x23/PKG-DimensionModulesAndDefinableSubspaces` (f006b90) and `chris-x23/PKG-DimensionModulesAndDefinableSubspacesPartII` (d27abb8). The board's main records both as accepted (commits d69f2c4 "REV-PKG-DimensionModulesAndDefinableSubspaces (accepted)" and 5a8039c "REV-PKG-DimensionModulesAndDefinableSubspacesPartII (accepted)").

Their `Suggested.lean` declare the eight definitions in their own namespaces. In `packages/DimensionModulesAndDefinableSubspaces/Suggested.lean` they are `CalculusData` (line 76), `CalculusData.IsSubmoduleCalculus` (94), `CalculusData.objDist` (131), `CalculusData.IsComplete` (137), `CalculusData.IsStrict` (146) and `CalculusData.IsBox` (346). In `packages/DimensionModulesAndDefinableSubspacesPartII/Suggested.lean` they are `CalculusData.IsExactMap` (195) and `LogVolumeFunction` (466); `IsLabelIncreasing` is at line 456 there too.

I compared each body with ours mechanically: I extracted each declaration from its keyword line to the next blank line and ran `diff`. All eight are identical, and so is `IsLabelIncreasing` against the Part II file. So "restated with identical bodies" (Conventions, Formal statements; the contracts From DimensionModulesAndDefinableSubspaces and From DimensionModulesAndDefinableSubspacesPartII; the eight docstrings) is true now. It stays true when these roadmaps, which come earlier in the merge order, reach the content repository. Rewording it as "written out from the definitions of those sections, to be replaced … when they exist" would make it false, and the "to be replaced" clause would be process language. No edit.

## N01 (format note) — disputed

The bare form `EntropyProfilesAndGaussianModels 1.1` on the needs lines and in the Dependencies paragraphs is deliberate. None of the suppliers it is used for (EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, DimensionModulesAndDefinableSubspaces and its Part II) is on the content repository's main branch. ArithmeticTensorPrices, the only supplier on main, appears only in prose and in the contracts. The section gate reads the README against main alone. It refuses a signed citation of a roadmap it cannot find there.

I tested this on a scratch copy of the README, changing only the needs line of 1.2 and the Dependencies sentence of 1.2 to the signed form (`EntropyProfilesAndGaussianModels §§1.1, 2.1 and 2.2`). The gate then reports `sections: 32 finding(s)`, all of them `UNRESOLVED: … EntropyProfilesAndGaussianModels §1.1: no roadmap has that name` and the like, from line 94 on. One signed occurrence makes every citation of that roadmap unresolved. With the bare form the gate reports 0 findings, and the dependency check still reads all 191 supplier edges, as the review itself notes ("nothing is lost").

The signs belong back in once these suppliers are on main. That is a note for the maintainer below, not an edit of this round.

## Small corrections and notes applied

- **C02, applied.** The Sources convention now names the exceptions: `symmetries` (source `PlaceModule.symmetries`, src/New/Foundations/Place/Basic.lean line 270), the field `vol` (source field of its log-volume structure, src/New/Foundations/RankModule/LogVolume.lean line 153). The same search over the 129 cached files of the source at commit 6b1a33c also found a third exception, which the review missed: our field `Alphabet.PathLabel.shift` against the source's `RealFiltration.shift` (src/Lib/ValuedLattice/RealFiltration/Basic.lean line 365). It is named as well. The References entry lists the two extra files "for names only".
- **C03, applied.** The route of the second inequality of 5.4 adds the shortest route: Mathlib `NumberField.norm_embedding_le_house` bounds every conjugate by house(z), and Tau Ceti `NumberField.abs_norm_le_pow` (TauCeti/NumberTheory/NumberField/RingOfIntegers/Norm.lean line 116 at the pin 9a422c5: `|(Algebra.norm ℚ x : ℝ)| ≤ C ^ finrank ℚ K` when every `‖σ x‖ ≤ C`) then gives abs(N(z)) ≤ house(z)^d. Also added: the 5.4 needs line, the contract From Tau Ceti, the Layer 5 Dependencies ("5.4 uses 5.1, 5.3, Mathlib and Tau Ceti") and the Tau Ceti clause of Scope and ownership.
- **N02, applied.** In 3.2, "For every real ξ" became "For every finitely supported ξ".
- **N03, applied.** Contract From Mathlib now reads: `Data/Finsupp/Defs.lean`: `Finsupp` (line 88 at the pin 0d8633e); `Data/Finsupp/Basic.lean`: `Finsupp.mapDomain` (line 264); `Setoid`, from core Lean (`Init/Core.lean` of the toolchain); `Order/Setoid/Basic.lean`: `Setoid.ker` (line 80), `Setoid.completeLattice` (186), `Setoid.comap` (462).
- **N04, applied, with the pattern.** The source lines now say which Checks are the source's examples. These are the first Check of 1.1 (Balanced.lean, file description), the Check *A negative coefficient* of 3.1 (description of PartitionProfile) and both Checks of 4.2 (description of frame). Searching every cited source file for "Example" found three more Checks of this kind, now named the same way:
  - the Check *The coin rotated* of 3.3 (description of rotate in Copies.lean);
  - the Checks J₀ and Δ_ℓ of 6.1, which follow the example in the description of ConvexLogVolume in LogVolume/Basic.lean;
  - the Check of 7.1, which follows the picture for zero profiles in the description of LocalLogVolumeFamily.
  The 6.3 and 7.2 lines already did this. The other source examples (SampleSpace.lean, Independent.lean 2.4(b), Copies.lean relabelling, Realization.lean) are not those of our Checks.
- **N05, applied.** In Conventions (Formal statements) and in the module docstring of `Suggested.lean`, the four headlines of the Summary (2.6, 5.4, 6.2(c), 8.1 with 8.3) are listed first. 2.3(b), 2.4(b) and 3.3(c) are now listed as "further results the roadmap is built to reach". No declaration changed.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Check of 2.2, pair (ω(0), ω(0)) | Ω_({0}); Ω_({0,1}) | fibres over (0,0), (0,1), (1,0), (1,1): 1, 0, 0, 1 on Ω_({0}); 2, 0, 0, 2 on Ω_({0,1}); (0, 1) not a value | not onto, hence not uniform (2.1(a)), hence not independent (2.2(a)) | F01 count fixed |
| 3.2, var(ξ) = ‖x_ξ‖² | ξ = 1_n at size 2; ξ = (3/2)·1_m − 2·1_n at sizes 2, 3; ξ = 1 at every coordinate of the binary alphabet (not finitely supported) | log 2 = ‖F(π_({n}))‖²; (9/4)·log 2 + 4·log 3 ≈ 5.954; Σ_n log 2 diverges and x_ξ is no filtration | the finitely-supported hypothesis is needed | N02 |
| 5.4, second inequality by `NumberField.abs_norm_le_pow` | K = ℚ, z = 12; ℚ(i), z = 1 + i; ℚ(√2), z = 1 + √2; z = 2/3 ∈ ℚ | 12 ≤ 12¹; 2 ≤ (√2)² = 2 (equality); 1 ≤ (1 + √2)² ≈ 5.83; 2/3 ≤ 2/3 | holds; log step needs abs(N(z)) > 0, true as N(z) ≠ 0 for z ≠ 0 | C03 route added |
| C02 name list | every declaration and field name of `Suggested.lean` (last component) against `def`/`theorem`/`lemma`/`structure`/`class`/`abbrev`/`instance` names and structure fields in the 129 cached source files | hits: `symmetries` (Place/Basic.lean 270), `vol` (RankModule/LogVolume.lean 153), `shift` (RealFiltration/Basic.lean 365, 561, 588); no other hit | three exceptions | C02 with `shift` added |
| N03 file locations | the pinned Mathlib 0d8633e and the toolchain | `structure Finsupp` Data/Finsupp/Defs.lean 88; `def mapDomain` Data/Finsupp/Basic.lean 264; `class Setoid` Init/Core.lean 1617; `Setoid.ker` 80, `completeLattice` 186, `comap` 462 in Order/Setoid/Basic.lean; Data/Setoid/Basic.lean is a deprecated re-export | contract corrected | N03 |
| C01 "identical bodies" | the eight definitions and `IsLabelIncreasing` against the two accepted supplier packages | `diff` of each declaration body: empty in all nine cases | true | none |

## Checks

**Elaboration.** `lake env lean packages/LogVolumesOfLabelledMatricesAndTheirModels/Suggested.lean`, run from the content checkout, gives nine warnings "declaration uses `sorry`" (lines 319, 329, 345, 353, 363, 415, 484, 523, 536). There is no error and no other warning. Only the module docstring changed, which moved the line numbers by three.

**Signatures.** I made a scratch copy of the file with `#check @…` for all 48 declarations and elaborated it once: no error. Only the module docstring changed, so every elaborated type is the one in the review's signature table, compared there with the README. Nothing changed.

**Dependency check** (`gate --depcheck … --movable`):

```
depcheck: 55 roadmaps, 191 edges, 0 problem(s)
```

**Section check** (`gate --sections`):

```
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations** (`roadmaps resolve`): there are no Lean names found nowhere. Two cross-roadmap citations are found nowhere: DimensionModulesAndDefinableSubspacesPartII §13.3 and DimensionModulesAndDefinableSubspaces §8.2, both in Conventions. Both sections exist in those roadmaps' accepted packages and designs on the board (the review's "Not verifiable" made the same point).

**Ownership.** No construction was added. The one new input, `NumberField.abs_norm_le_pow`, is a pinned Tau Ceti declaration, cited in the supplier contracts.

**Gate failures listed in the brief:** none.

## For the maintainer

- **Signs on the needs lines (N01).** The citations of EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, DimensionModulesAndDefinableSubspaces and DimensionModulesAndDefinableSubspacesPartII on the needs lines and in the Dependencies paragraphs use the bare form, without `§`. That is the only form the section gate accepts while these suppliers are not on main. Restore the signs (`EntropyProfilesAndGaussianModels §§1.1, 2.1 and 2.2`) when they reach main.
- **Restated definitions.** The bodies restated from the DimensionModules packages are identical to those packages' declarations at f006b90 and d27abb8. If a later round of those packages changes a body, change ours to match.
- **Names.** No name that another roadmap cites changed. No section id changed. No supplier addition (`additions.json` stays empty).
