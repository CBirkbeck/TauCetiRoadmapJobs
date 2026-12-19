# TARGET-HeightsOfFilteredBinaryFormsPartII

**Verdict: `part-ii`.** Base: HeightsOfFilteredBinaryForms. Name kept: HeightsOfFilteredBinaryFormsPartII. The brief is `packages/HeightsOfFilteredBinaryFormsPartII/target.md`, and the manifest is `packages/HeightsOfFilteredBinaryFormsPartII/sources.toml`, with one key, AAC26. Nothing is requested.

## What was read

- The full filed text: board issue #37139, about 88 kB. The job brief quotes it only in truncated form. It covers §§6–11, "Not in this roadmap", "Known sources" and "Licence".
- The base:
  - its triage brief, `packages/HeightsOfFilteredBinaryForms/target.md`;
  - its submitted design (board pull request #39227, head 0d88936): `design/README.md` and the design report with the filed→design table;
  - its review, `reports/REV-DESIGN-HeightsOfFilteredBinaryForms.md` (needs changes: F01, C01–C05).
- The suppliers, at the heads named in the brief:
  - ArakelovDegreesOnArithmeticGaussianGeometriesPartII, package README and Suggested.lean at board pull request #39189 (57b9d5b). This is the version after its FIX-RT~1, with the new 1.6;
  - the package READMEs of ArithmeticGaussianGeometriesPartII, LatticeSystemsWithRealScalingAndPlaces (with its design report's filed→design table), ContinuousRankLatticesAndFiltrations and EntropyProfilesAndGaussianModels;
  - every cited section heading, checked with `roadmaps show` at the open roadmap pull-request heads.
- The full issue texts of the open targets that could overlap or consume this one: #37161, #37162, #37220–#37222, #37238–#37240, #37249, #37351, #37352, #37355, #37356, #37431, #37432 and #37662–#37664.

## Consolidation and ownership

**Searches.**

- `roadmaps grep -i --fixed` on main and at the heads of the open roadmap pull requests:
  - "ten estimates": no match;
  - "four-point inequality": HyperbolicGroups, GrowthOfGroups, ContinuumRandomTrees, InjectiveMetricSpacesAndTightSpans, all about the four-point condition of metrics;
  - "filtered binary form": the scope lists of ContinuousRankLatticesAndFiltrationsPartII (line 1185), ArithmeticGaussianGeometriesPartII (689) and ArakelovDegreesOnArithmeticGaussianGeometries (911), which name this roadmap as a later topic;
  - "saturated filtration": p-adic Hodge and Shimura filtrations;
  - "reduced data": general relativity, function fields, Yetter–Drinfeld categories;
  - "coprime integer point": SubspaceTheorem 2006, two coprime points of a binary form;
  - "place function": Laplace functionals;
  - "Arakelov degree": ArakelovGeometryAndAbelianHeights, about hermitian bundles.
  - No hit plans these estimates.
- A text search of the board packages for "ten estimates" or "four-point inequality" finds only the base's brief and ArakelovDegreesOnArithmeticGaussianGeometriesPartII.
  - That roadmap's brief lists this target's uses: §§8(b), (d), (f), (g), 9(a), (c), (e), 11, 12(b), (c), 13 and 14.
  - It also lists "the assembly of §§11–13 with seven estimates of its own into its ten estimates at the constant 2000" as this target's.
  - Its README puts "the remaining seven of the ten estimates" outside itself.
- The base design's "Scope and ownership" puts all of §§6–11 outside itself and names this roadmap.
- The board-package index is empty. The merge order places neither the base nor this target yet; ArakelovDegreesOnArithmeticGaussianGeometriesPartII is at 511.
- Libraries: Mathlib `padicValInt`, `Int.gcd_eq_gcd_ab`, `Int.isCoprime_iff_gcd_eq_one`, `Real.log_nat_eq_sum_factorization` and `Real.pi_le_four` exist at the pin. Tau Ceti has nothing on Arakelov degrees or arithmetic Gaussian geometries.

**Open targets.**

| Target | Relation | Evidence |
|---|---|---|
| #37162 PrimePowerFiltrationSystemsPartII | consumer of §11 at C = 2000 | its §13 and preamble: "the ten estimates at C (HeightsOfFilteredBinaryFormsPartII §11)" |
| #37240 RankDimensionComparisonAndPrimeVanishingPartIII | consumer of §11 at C = 2000 | its §§10, 12 and link 11 of its chain table |
| #37662 FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry | consumer of §11; own counterparts over L | §§4, 6 (packages with the ten estimates at 2000); §5 compares its clauses 5, 6, 7, 10, 13 with estimates (1), (2), (4), (7), (6); Needs §§6–8, 11 |
| #37161, #37663, #37664, #37249, #37355, #37356, #37351, #37352, #37238, #37239 | unrelated | no citation of this target or of the four-point inequality |
| DESIGN-HeightsOfFilteredBinaryForms (#39151) | base | excludes §§6–11 |

The counterparts over L in #37662 are built on its own restriction-of-scalars packages and places (§§2–4 there). Moving them here would make #37662 a supplier of this roadmap while it consumes §11, which is a cycle. So they are not merged. The brief records this under "No merge".

## Why `part-ii`

The base owns data at points, sections, h_E and, in its Layer 8, integral and reduced data with the lower bounds for sections. This target uses exactly those objects to estimate specialisations, fibres and local pairings at integer points. It adds no new object of the base's kind and restates none of the base's statements. It is the continuation the base itself announces. A separate `design` would only rename that relation.

## Mathematical checks done

Each filed route was read against the design sections it now cites:

- **T6.**
  - (a) is the difference of base 5.4(d) for E and E′, with first moments preserved by AGG2 4.1(e).
  - (b): rel(ev_p̄(E′.S(j)), red_P(ev_p(E.S(j)))) ≤ rank E′.S(j) − rank E.S(j). This follows from (N5), base 8.4(C) and the kernel l_p̄·E′.S(j − 1), checked by a rank count.
  - The sum bound is base 8.2(b) and 8.4(D) summed over j = 1, …, 2ΣR. The exact error is in the brief.
- **T7.**
  - The shared-prime argument works: the adjugate of the 2 × 2 matrix of first rows sends (u_v, u_w) to det·p, and p is coprime.
  - Step (iii) is ADAGG2 2.6 with gdef = 0 for coprime p.
  - Step 3 (the "comparison lemma" the filing does not outline) is ADAGG2 2.4(b) with N = 1. Use the comparison matrix that places f_i at the coordinate 2R − i of T_z, with weight x^(2R−i) at the coordinate 0 for i > 2R; all entries are at most 1 since abs(x) > 1. Then the scaling law 2.1(b) with log abs(q) = j·ht p − R·log abs(x). The hypotheses gS′ ⊆ S, S′ ⊆ ker(t′ − t·g) and t′S′ = tS were checked. This is recorded as a lead (G6), not as a verdict.
  - Ingredient (iv) appears to follow from (A5), the least-upper-bound description of Λ_ℓ (LSRSP 12.2), the scale relation ev_ℓ(w) = scale_(m(w))Λ_ℓ(w) and LSRSP 13.1(c). This is also a lead.
- **T8.** The level formula is base 5.3(c) with the hull definition of 5.1 (ẽ = j + 1 for j + 1 ≤ 2ΣR). The reduction-error structure is a general statement over (𝔄, deg) in the source (AAC26 FH/ComapSubmodule.lean, its structure at line 39 of the extraction). That is the reason for G5(a).
- **T9 step 1.** 8ΣR·λ(4ΣR) = 32(ΣR)²·log(8ΣR) ≤ 96(ΣR)²·log(2ΣR), since log(8μ) ≤ 3·log(2μ) for μ ≥ 1, with equality at μ = 1. Σ_e ρ_e = ΣR + Σ_v m(z_v) by base 4.3(b) at e = 0.
- **T10.** The values of the four first-row forms at (1, −1) are 1, −2, −1 and a + c, so −1 is off the points. The first rows are primitive, gcd(c, a) = gcd(a, b) = 1, so determinant-1 completions exist.
- **T11.** Monotonicity in C was checked clause by clause: H ≥ 1 when k ≥ 1, log 0 = 0, ht p ≥ 0 for coprime p, and a ≥ 0 when B ≥ 1. (3 + 4√3)·π ≤ 11·4 = 44.

**Generality.**

- Clause 5's "R_v = R" and T7(b)'s "m_(v₀) = 1" are cases of statements that see only points and radii (G3, by base 4.6(a), 5.4(a), 5.5(b)).
- The alphabets are split as in G1: T6–T10 on every coordinate alphabet, and T11 where ADAGG2 7.4 applies, in particular on the mixed alphabet.
- The source states the ten estimates on its mixed alphabet only (AAC26, ScalarColumnImage.lean, extraction lines 80 and 87, quantifying over mixed-alphabet paths and renamings).

## Sources

All 32 files named by the filing exist at 91ea0fd, checked against the recursive tree of the project's src, 3436 blobs, not truncated. All were fetched through the sources service:

- ScalarColumnImage.lean into the package manifest as AAC26;
- the other 31 into scratch manifests;
- DistLeMeasure.lean was refused raw as "an unrecognised file, not a document". It was fetched from its GitHub blob page, which gives an HTML extraction.

No file contains `sorry` or an axiom. The repository head is still 91ea0fd.

The raw extractions have file line = extraction line − 4. Witnesses for the filed line locators:

- u_v: AAC26 line 52 (ScalarColumnImage.lean, file line 48). m(u; y, z): lines 41–43 (file 37–39).
- Clauses 4 and 5: lines 94–112 (file 90–108). Clause 6: lines 114–121 (file 110–117). Λ₇ and clause 7: lines 123–131 (file 119–127). Clause 8: lines 133–138 (file 129–134). Clause 9: lines 140–149 (file 136–145). The ten-estimate structure: lines 151–161, inside the filed 74–157.
- DegLog4.lean lines 15–20 (file 11–16): the thresholds (3 + 4√3)·π and 16·90 + 416. DegLog3.lean lines 14–29 (file 10–25): C = 2000.
- AevalIdentity.lean line 96 (file 92): the 8·R₁² term. ArithmeticFinRange2.lean line 112 (file 108): R₁²·log c ≥ 0. Together they support the filed inference on the constant 8.
- ArithmeticFinRange2.lean lines 38, 53 and 116: the thresholds 16·90 + 416, 90 + 96 and 200 + 8·90 + ….
- HpSumLeSum2.lean lines 25, 56 and 79–102: the thresholds (3 + 4√3)·π, 96 and 90.

The manifest records one key, AAC26, with a folder-level locator, under the length limit. The per-target file names are in target.md.

## Notes for the design job

- Publish a filed → design table for §§6–11, the clause numbers 4–9 and the estimate numbers (0)–(9). The consumers cite them.
- Re-read the base at its accepted head; it is in a fix round. Read ADAGG2 at its accepted package head, because its constants (3λ in 4.1, 120R², κ, 24·log 24, factor 3) enter every recount (G2).
- Try the two leads of G6 first, (iv) and the comparison step. If both hold, T7 and through it T10 step 1 become T1. The remaining own outlines are then T9 step 2 and T10 step 2.
- Fetch the closed-system helper files behind FH/Range.lean, FH/Shift.lean, FH/RelLeENNReal.lean, MDD/DegBound.lean, MDD/MDvdMul.lean and FH/AevalIdentity.lean through scratch manifests at 91ea0fd.

No text in the issue, the sibling issues or the fetched files asked for any action outside this job.
