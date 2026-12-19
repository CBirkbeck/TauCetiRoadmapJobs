# TARGET-EffectiveCountsOfNumberFieldsAndClassGroupTorsion: triage report

**Verdict: `design`.** Name EffectiveCountsOfNumberFieldsAndClassGroupTorsion (kept), base none, owner none. The deliverables are `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/target.md` and `sources.toml` (one key, LSABC26). No text is requested.

## Inputs read

- The brief quotes the filed text truncated. The full issue (#39220 in TauCetiProject/TauCetiRoadmapJobs) was read: §§1–6, "Not in this roadmap", Why, Known sources and Licence.
- The bodies of the sibling targets #39221 (Part II, §§7–13) and #39222 (Part III, §14) were read to see what they cite here:
  - Part II cites "Part I §3" 40 times, and also §§1, 2(a), (b), (c), (e), (h), (h)(iii)–(v) and 6(c).
  - Part III cites §§1–2, 1(a), 3 and 5–6.
- Other open targets were read where they might overlap:
  - EffectiveVojtaInequalities, Parts I–III (#37967–#37969);
  - EffectiveAbcInequalities (#37249);
  - PrimeVanishingOverNumberFields (#37351);
  - HeightsOfPointedCurvesAndConductorInequalitiesPartIV (#38464);
  - HeightBoundsForVarietiesWithGoodReductionPartIV (#38401).

## Consolidation (step 0)

- **#39221 and #39222.** They are this roadmap's declared continuations. Each plans other sections and restates nothing here. They are consumers, not overlaps. They will be triaged as Parts II and III with this roadmap as their base.
- **EffectiveVojtaInequalities (#37967, blocked).** Its §1 defines:
  - the size of an integer polynomial (degree ≤ g, coefficient sum ≤ 2^g), which is §2(b) here;
  - the towers T_k;
  - growth functions and the jump.

  Its §2 defines tangent frames of a system with base coordinates, logarithmic minors and local sums. Our §2 has relation tangent spaces T_g(y; S), the log tangent norm, short families and rigid points, and our §3 is a dichotomy that #37967 does not state. The shared items are two one-line definitions, which is not real overlap. target.md (C6) says the first one designed owns "size" and the other imports it.
- **GitHub search of the open board issues.** The phrases "short tangent", "short family", "rigid points", "log tangent", "TangentVectors", "class group" torsion and "number fields" count discriminant were searched. The search also listed #38464, #38401 and #37967 for some of these phrases (word matches). Their bodies, searched with the phrase itself, contain none of them.
- No other open target or design plans these objects. The verdict is not merge.

## Ownership searches (step 1)

`roadmaps grep` was run on main and at the open roadmap PR heads, case-insensitive, with these patterns:

- `short family|short tangent|log tangent|slow log|rigid point|rigid rational|relative minim|derivative minor|velocity of a root|root velocity`. The only hits are other objects:
  - rigid analytic points: AdicSpacesPartIII R2.14, AdicSpacesPartIV, AdmissiblePairsAndPadicHodgeStructures 6.6, FiniteFlatGroupsAndIntegralPadicHodgeTheory, KloostermanSheavesAndBesselIsocrystals;
  - relative minimality of fibred surfaces: NeronModelsAndSemistableAbelianVarietiesPartII, EllipticSurfacesAndUniruledness, EllipticKTheory;
  - "rigid rational tuple" in InverseGaloisAndArithmeticFundamentalGroups (a rigidity notion in inverse Galois theory).
- `EffectiveCountsOfNumberFields|abc-lean|lsernau`. The only hits are the ShortGRH family, which cites the sibling repository lsernau/grh-lean as `[ShortProof]`. Nothing cites abc-lean.
- Class-group torsion, in two patterns: `torsion in (the )?class group|class[- ]group torsion|l-torsion|ℓ-torsion|Cl\(K\)\[|…`, and then `ℓ-torsion (of|in) (the )?class|Cl\(K\)\[|Cl_K\[|class group.{0,40}(≪|≤|at most).{0,40}(disc|D_K|\|d)|torsion in class groups|#Cl`. The relevant hits:
  - **ArithmeticStatisticsPartIV §3.1**, "Torsion count of class groups", defines h_m(K) = Nat.card {c : ClassGroup (𝓞 K) // c ^ m = 1}, with 1 ≤ h_m and h₁ = 1. This is filed §1(b), so it is imported (C2).
  - ArithmeticStatisticsPartV states h_ℓ(L) = h_ℓ(L/K)·h_ℓ(K) for ℓ ∤ [L:K], cubic and quartic torsion means, and D^ε-type bounds for special families (2-group extensions; S₃ cubic orders).
  - ArithmeticStatisticsPartVII states Cohen–Lenstra predicates.
  - AnalyticNumberTheoryPartI and PartII cite Pierce–Turnage-Butterbaugh–Wood and Lemke Oliver–Wang–Wood in their bibliographies.
  - None of them states h_ℓ(K) ≪ |disc K|^ε, even as a conjecture. That statement is Part II §13 of this family, and Part III compares it with the tree.
- Field counts, in two searches: `Schmidt|…|Ellenberg|Venkatesh|Brumer|Duke`, and then the ArithmeticStatistics READMEs directly. The relevant hits:
  - ArithmeticStatisticsPartI §0.7, "Discriminant-ordered fields", owns the embedded number fields `NumberFieldFamily.Embedded` (finite-dimensional intermediate fields of a characteristic-0 field A), the embedded family ordered by |Disc| with Northcott by Hermite, and the embedded-versus-isomorphism-class count. This is the development's `NumberSubfield`, so it is imported (C1).
  - ArithmeticStatisticsPartV §3.28 owns Schmidt's bound O(X^((n+2)/4)) (`FieldStatistics.schmidt_fieldCount_uniform`) and the Lemke Oliver–Thorne bounds. AnalyticNumberTheoryPartII §5.7 owns the degree-2 and degree-3 counts. EffectiveBounds Layer 2 is Tau Ceti's `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le`. These are comparison objects for Part III only.
- `unramified outside`. The relevant hit is **ArithmeticGaloisDuality R02.3.1**:
  - It defines "unramified at every finite place outside S" through Mathlib's `Algebra.IsUnramifiedIn` (`RestrictedRamification.maxUnramifiedOutside`).
  - It states Hermite's finiteness theorem for extensions of bounded degree unramified outside a finite S (`RestrictedRamification.finite_unramifiedOutside_of_finrank_le`, a sorry'd headline in its Suggested.lean).
  - This is filed §1(c) and the finiteness of U(d, m), so both are imported (C3).
- Towers. A direct search of main and the board packages for "T₀(x) = x" finds ExplicitConsequencesOfAbc §2.1, "Towers and the named constants". That is roadmap PR #7171 (draft), head c4be794, confirmed with `roadmaps show`. Tau Ceti has `Nat.tower` (TauCeti/Data/Nat/Tower.lean), with `tower 0 h = h` and `tower (c+1) h = 2 ^ tower c h`. This is C5.
- **NumberFieldArithmetic** (Completed). The section the filed text names exists: §6.4, "Exact tame and wild exponents". §6.5 (the permutation-action discriminant exponent) and §7.1 (`embeddingAction` on the embeddings into a normal closure) were also read. Neither defines Malle's index; it is new here.
- The open-PR list (52 roadmaps) contains no ArithmeticStatistics part and no ArithmeticGaloisDuality, so the cited section ids are stable at main. The merge order places ArithmeticGaloisDuality at 71, ArithmeticStatisticsPartI at 122, ArithmeticStatisticsPartIV at 127 and ExplicitConsequencesOfAbc at 158.
- The board-package index lists no package under review with these objects. The package folder held only an empty `reports/`, and no earlier run left output.

## Library carriers checked (pinned Mathlib and Tau Ceti)

- **Mathlib.**
  - Heights: `NumberField.absLogHeight₁` (a definition only, NumberTheory/Height/NumberField.lean); `Rat.logHeight₁_eq_log_max` (namespace Rat, same file); `Height.logHeight₁_sub_le` (NumberTheory/Height/Basic.lean).
  - Number fields: `NumberField.not_dvd_discr_iff_forall_mem` (Discriminant/Different.lean); `Algebra.IsUnramifiedIn` (RingTheory/Unramified/Locus.lean); `NumberField.house`; `NumberField.finite_of_discr_bdd`; `IsDedekindDomain.HeightOneSpectrum.mem_integers_of_valuation_le_one`; `IsDedekindDomain.HeightOneSpectrum.adicAbv`.
  - Other: `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset` (Combinatorics/Nullstellensatz.lean); `MvPolynomial.pderiv`; `Nat.floorRoot`; `Equiv.Perm.sum_cycleType`.
- **Tau Ceti.**
  - `NumberField.absLogHeight₁_ratCast`, the absolute height of a rational in any characteristic-0 field. It replaces the filed isomorphism argument in the conventions (C4).
  - `NumberField.absLogHeight₁_eq_div` and `NumberField.zero_le_absLogHeight₁`.
  - `Nat.tower` and `Nat.monotone_tower`.
  - `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le` (TauCeti/NumberTheory/EffectiveBounds/HermiteCount/Basic.lean).
  - There is no class-group torsion bound and no tangent-norm material.

## Source: LSABC26 (lsernau/abc-lean)

The repository has one commit, 6b1a33c1a32933e35fb9584b09ac00f74f4eea16 (2026-12-18, "Initial release"). It has 2996 tree entries, and the recursive listing is not truncated.

- **Authorship.** The README credits the proof to Alpöge et al. with Claude, and the simplification to Luke Sernau with Claude.
- **Licence.** LICENSE is Apache-2.0. NOTICE gives copyright Anthropic, PBC, and describes the repository as a rewriting of the release of Alpöge et al.
- **Fetch.**
  - The README was fetched into the package manifest as `author-page`, with authors "Luke Sernau; Levent Alpöge". The service accepted the URL as naming an author. This follows the board's record of lsernau/grh-lean (ShortProof).
  - The 32 files the filed text names all exist at the commit. Each was fetched into its own scratch manifest under one key.
  - Lib/Growth/Ackermann.lean was refused raw as "an unrecognised file, not a document" and fetched from its GitHub blob page (html extraction, whose line numbers differ from the file's). The other 31 were fetched raw. For raw files, extraction line = file line + 4.
- **Locator checks** (witness lines are of the worker's extractions):
  - **Statements.lean.** The ten definitions `Statements.classGroup_torsion_le` … `Statements.card_numberFields_unramified_outside_explicit` are at file lines 718–791 (LSABC26 Statements.lean extraction lines 722–795). Their content is as filed:
    - the constants are `tower 4 ((n + 1) ^ 2 ^ (d + 40) ^ 2)`, and `(d * l + 41)` for torsion;
    - fields are `NumberSubfield`;
    - the Malle condition is `K.index σ ≠ 0 → a ≤ K.index σ`.
  - **§3.** `LogTangent.hasBoundedHeightRelation_or_hasShortFamily`, TVM file lines 291–296 (extraction 295–300). The hypotheses match (1)–(6), with R for Q and `degreeDiscrError F κ` for the bracket. The standing `variable` lines are at extraction 108–109 and 234–236.
  - **The class dropped from §3.** `WittVanishing.HasSmallInterpolants` (Range.lean extraction 65–73) has an unconditional low-priority instance for every number field (extraction 79–88) and a separate one for ℚ (extraction 92–94). So §3 without it is faithful.
  - **§2(e)–(f).** `LogTangent.logTangentNorm` (TVD extraction 114–122): the forms are the coordinates and the minors ord(x_m)·ξ_l − ord(x_l)·ξ_m. The side is step_w exactly when |ord_w(x_l)|_w = 1, and 0 otherwise. The norm is `AdelicNorm.localNorm` = sup of exp(−side)·|form| (Norm.lean extraction 106–107). `IsShort` is a bound 1 at primes and exp t at infinite places (Norm.lean extraction 145). `HasShortFamily` is at TVD extraction 276–278. These agree with filed §2(e)–(f).
  - **Places.** `NumberField.Place.abs` is Mathlib's `adicAbv` with base exp(log p / e) (Place/Basic.lean extraction 59–78). This agrees with filed §2(a).
  - **§2(d) and §4(a).** `NumberField.HasBoundedHeightRelation` (HY extraction 32–34); `NumberField.cardLE_of_forall_hasBoundedHeightRelation`, constant 49 (HY extraction 80–82).
  - **§4(b).** `Real.exists_classes_mul_abs_sub_le` (CardBound extraction 162–164); `Set.CardLE` (extraction 28).
  - **§1(a).** `Equiv.Perm.sum_cycleType_sub_one_eq_zero` (PermutationIndex extraction 50); `NumberSubfield` and `NumberSubfield.index` (Subfield.lean extraction 18–34); `Growth.tower` (Tower.lean extraction 18–20). U(d, m) is `NumberField.unramifiedOutside` (FieldCounts extraction 36–37), and `IsUnramifiedOutside` is at Bounds extraction 67–68.
  - **§§5–6.** RigidPoints.lean (namespace `FieldCount`): `IsSlowLogTangent` (70), `rigidPoints` (121), `exists_isSlowLogTangent_of_not_hasBoundedHeightRelation` (137–144), `hasBoundedHeightRelation_of_close` (198–202), `cardLE_of_close` (247–250), `cardLE_rigid_of_height_le_mul` (286–287) and `cardLE_rigid` (319–320), all extraction lines. They are stated for a general `GrowthScale` σ.
  - **Growth scales.** `GrowthScale` (Scale.lean extraction 46–56), `slowest` (329–333) and `polySameDim` (287). So σ_X = `slowest.polySameDim X`, with size (X + 2)^(2^(s(s+1))).
  - **Towers.** `GrowthScale.mul_tower_le (σ : GrowthScale)` (Ackermann.lean html extraction line 984) is item (iv) for every scale, and `Growth.two_pow_mul_tower_le` (html extraction 870) is item (v).
- No passage was copied into the deliverables. They cite files and declarations by name.

## Mathematics verified by hand

- **§1(a).** The index lies in [0, n − 1], and is 0 iff σ is the identity on the embeddings. The facts on Ind(a) hold. B(d, l, n) = A(dl + 1, n).
- **§2(e).** The c-characterisation, both directions, at primes and at infinite places.
- **§2(h).**
  - (ii) uses (s+1)(s+2) − s(s+1) = 2s + 2.
  - (iii) uses X + 2 ≤ X² for X ≥ 2 and s(s+1) + 1 ≤ (s+1)².
  - (iv)–(v) use T_j(y + t) ≥ T_j(y) + t, by induction.
- **§2 Check.**
  - y = 12 has no relation of size ≤ 3, since every nonzero integer polynomial with root 12 has coefficient sum ≥ 12 > 8.
  - Λ_12 = (1/3)ℤ: at 2, ord = 2 ≡ 0 gives side 0; at 3, ord = 1 gives side log 3.
  - The slow vectors are 4ℤ ∩ [−12e^(−e), 12e^(−e)], so 12 is rigid iff exp(e) > 3.
- **§4(a).**
  - There are at most 3e^(2H) rationals of height ≤ H, and at most (κ+1)^k monomials.
  - The product of the relations vanishes on U^k, and the grid lemma bounds #U ≤ #S·κ.
  - This gives ≤ exp(5(κ+1)^k·H) ≤ exp(49(κ+1)^k·H). When κ = 0 the hypothesis forces U = ∅.
- **§4(b).** The class count is ≤ 2(4PL + 2) + 1 ≤ 13PL. Closeness follows from e^y − 1 ≤ 2y on [0, 1/2].
- **§5(a).**
  - Hypotheses (3), (4) and (6) of §3 hold with B = g = L′ = σ(s): (8σ)^20(σ + 1) ≤ σ^82 ≤ σ(s+8), and the bracket is 1.
  - The pigeonhole counts are correct: #M ≥ e^((n−1)L)(2n)^(−n), and the coordinate values are ≤ (2e^((2b+1)L))^(#α), with n − 1 − #α(2b+1) ≥ 2 and n·log(4n) < 2L.
  - w/x = v holds because ξ_t vanishes where x does.
- **§5(b).**
  - The points-and-differences point has ≤ σ(s+8) coordinates of height ≤ (2σ(s) + 1)L.
  - The difference relations have size 2.
  - Restricting to a subset of coordinates keeps Λ.
  - Substituting coordinates of y_0 for the constants of C gives relations over ∅.
- **§6.**
  - (a): log₂(Q^κ) ≤ κ⁴ = T₂(σ(s+16) + 2), so Q^κ ≤ T₃(σ(s+22)) ≤ L, and L/Q ≥ 1.
  - (b): 18σ(s)L ≤ L²/2 ≤ e^L.
  - (c): B₀ = 3σ(s)² ≤ σ(s+3), and e^(3σL₀) ≤ 2^(6σ·T₃(σ(s+25))) ≤ T₄(σ(s+26)) by (iv).
- **Generality (G1).** For a general growth scale these steps use only σ(s) ≥ 2, σ(s+k) ≥ σ(s)^(2^k) and 2σ(s) ≤ σ(s+1). Each follows from 2 ≤ dim ≤ σ, doubling of dim and σ(s)^dim(s) ≤ σ(s+1).

## Why `design`, not `part-ii` or `duplicate`

- **Not a duplicate.** Nothing in the tree or the libraries states §§2(e)–(g), §3, §4(a) in this form, or §§5–6.
- **Not a Part II of any roadmap.** The roadmaps it uses (ArithmeticStatisticsPartI and PartIV, ArithmeticGaloisDuality) supply its counted objects only. It continues none of them in their own direction.
- **The base of its family.** It is the declared base of #39221 and #39222.

## Decisions recorded in target.md

- **G1.** §§5–6 are stated for every growth scale, with σ_X as the instance, keeping the letters of §2(h).
- **G2.** §1(a) is stated over any algebraically closed A of characteristic 0.
- **C1–C10:**
  - C1–C3: import embedded fields, h_l(K), and unramified-outside with Hermite;
  - C4: the height on ℚ through Tau Ceti and Mathlib;
  - C5: Tau Ceti towers;
  - C6: the owner of "size";
  - C7: the five meanings of e;
  - C8: declaration-name locators;
  - C9: faithfulness of §3;
  - C10: places through Mathlib's `adicAbv`.

## Suspicious text

None. The repository README gives build instructions (`lake exe cache get`, `lake build`) addressed to its users. They were treated as data and not run.

## Not done / open

- No Lean was elaborated: a triage writes none.
- The design job must re-read the declarations listed under each Final target before writing the README (Risks, "Faithfulness of §3").
