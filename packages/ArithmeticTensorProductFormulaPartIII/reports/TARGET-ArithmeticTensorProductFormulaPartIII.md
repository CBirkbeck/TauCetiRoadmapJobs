# Triage report: TARGET-ArithmeticTensorProductFormulaPartIII (board issue #40701)

**Verdict:** `part-ii`, name ArithmeticTensorProductFormulaPartIII, base ArithmeticTensorProductFormula. The brief is packages/ArithmeticTensorProductFormulaPartIII/target.md.

## What was read

- **The filing.** packages/ArithmeticTensorProductFormulaPartIII/filed.md, all 154 lines: §§1–16, "Why it matters", "Known sources", the licence paragraph.
- **Part I.**
  - packages/ArithmeticTensorProductFormula/target.md, whole.
  - The accepted design packages/ArithmeticTensorProductFormula/design/README.md: Conventions, 1.3, 2.3–2.5, 3.1–3.2, 4.3, 4.5, and Scope and ownership.
  - Its review.json: status accepted, 0 findings.
- **The other parts' filed texts**, read as data from board issues #40700, #40862, #40863, #40867, #40869, #40870, #40875 and #40876 (`gh issue view`, read only).
  - Searched for their citations of "Part III §…", for the Consumers list.
  - Read Part II §3 in full.
- **Supplier roadmaps at their heads** (`roadmaps show`):
  - ArithmeticTensorPricesPartII (#6991): §§1.2, 4.1, 5.2, 6.2, 8.1 (head), 8.4, 9.0, Downstream consumers, Scope and ownership;
  - PlanarPricesInPositiveCharacteristic (#7654): Conventions, 1.2, 1.4, 5.1–5.4, Downstream consumers, Scope and ownership;
  - GaussianModelsFromPlanarPricesPartII (#7258): Summary and its definition of flats;
  - GaussianModelsFromPlanarPrices: the accepted design on the board, its definition of E-flats.
- **Supplier roadmaps on main:**
  - ArithmeticTensorPrices §§2.1, 2.2, 11.1, 11.2 (head);
  - ConvexAnalysisAndDuality §3.1;
  - PadicFunctionalAnalysis §1.3;
  - section headings of LargeDeviations §6.1, ClassicalErgodicTheory §0.6 and AmenableGroups §9.2;
  - the presence of AsymptoticSpectra, ProbabilisticAndMetricNumberTheoryPartII and ConesOfRankKAndMonotoneFlows.
- **Board files:** the merge order; board-packages-index.txt (it lists no package under review); open-pull-requests.md.

## Consolidation (open targets and designs)

Compared by object (coefficient fields, compatible prices, thermal families, anchors, the adelic height inequality, dual-test prices on E, square devices, climates, the parity probe, the common eigenvector lemma) with every open target and design in the brief's list.

- **ArithmeticTensorProductFormulaPartII (#40700, claimed).** The only real contact is its §3, read in full from the issue.
  - Its §3 recognises the direct-sum law for crude prices at every absolute value. Restriction there is by pure kernels whose entries have absolute value ≤ 1 (flag on) or whose column sums are ≤ 1 (flag off).
  - This target's §3 recognises it for books at a tariff, where local matrices cost the charge of their Euclidean operator norm and sums pay |s|·c_C.
  - The filing already cites Part II §3 for the nonarchimedean flag and claims only the archimedean one.
  - One section's boundary, not two designs of one theory: recorded as G4 and C4 of the brief. No merge.
- **Parts IV–X (#40862–#40876).** They cite this target (Consumers) and plan none of its objects. Part IX §3 states the unconditional (AP) and (BAP) by combining this target's §15 with Part IX's own flats. No overlap.
- **NoPatchRuleByDiagonalization and parts, PressureLawsAndTaggedPackets and parts, the dictionary targets and the rest.** No coefficient field, anchor, climate, thermal family, dual-test price or tariff in their statements. No overlap.
- **Board designs and packages.** A grep of every target.md and README under packages/ for thermal families, anchors, the library's T/ folder, the extraction lemma and p-dominated functions found only ArithmeticTensorPricesPartII (which names the library's ThermalPrice folder as a locator), Part I, and unrelated uses of "anchor" and "p-dominated".

## Duplicate search (main, open heads, libraries)

`roadmaps grep -i --readme-only` with the patterns `thermal famil`, `adelic height inequality`, `parity probe`, `stationary (law|probability).*price`, `eigenvector lemma`, `Euclidean product formula`: no match on main or at any open head.

Other patterns:
- `common eigenvector`: only linear-algebra uses (CommutingMatricesAndSchursBound, GeometricTopologyPartII).
- `flat over ℚ`: only GaussianModelsFromPlanarPricesPartII, where a flat is a tensor valuation on the plane (C9).
- `archimedean local (price|functional)`: ArithmeticTensorPricesPartII lists archimedean local functionals as owned by no roadmap. Part I's accepted design took them (its 2.5).

Partial and planar forms that exist, which the brief makes suppliers and not duplicates:
- ArithmeticTensorPricesPartII §9.0(b)–(c): square devices and the height property on ℝ², at the embeddings and the places above 2, for all large n. This target's §§5–6 are the forms on E at any finite set of places containing the infinite ones, for infinitely many n (G5).
- ArithmeticTensorPricesPartII §8.4(d): the planar flat over every field of characteristic 0. It gives the planar corollary G2/F11.
- PP 5.3: compactness, minimal elements and homogeneity for dual-test prices with Euclidean wires on every real normed space. That is most of this target's §6(i)–(ii) (C3).
- PP 5.4: geometric prices from planar minimal dual-test prices; this target's §7(a) is the form on E (C5).
- Part I 4.3(f): the value of copies_u at every tariff, which gives this target's §3(ii) rate, and a sum bound weaker than §3(ii)'s Fold form (C4). The comparison: soft_(v+d)(x) ≤ soft_v(x) + d·ln m for m entries, because soft_v(x) − v·ln m is nonincreasing in v.

Libraries:
- The pinned Mathlib has `NumberField.prod_abs_eq_one`, `NumberField.InfinitePlace.Completion` (with `surjective_extensionEmbedding_of_isComplex`), `NumberField.FinitePlace`, `NumberField.IsTotallyComplex`, `spectralNorm.nontriviallyNormedField`, `MeasureTheory.Measure.support`, `MeasureTheory.Measure.Regular` (its `map` is for homeomorphisms), `isCompact_univ_pi`, `geometric_hahn_banach_point_closed` and `RealRMK.rieszMeasure`. It has no Markov–Kakutani theorem; that is AmenableGroups §9.2.
- Tau Ceti has `TauCeti.GlobalNumberFields.Place` (finite ⊕ infinite places), `normAbs` and `finprod_normAbs_eq_one`, and `TauCeti.softMaximum`.
- Nothing in either library prices tensors.

## Why `part-ii`

- Part I's accepted design keeps to what needs no flat and no arithmetic. Its Scope assigns "flats over ℚ, anchors and thermal families" to the later parts, and its Conventions point to thermal families as the source of prices at nontrivial nonarchimedean tariffs.
- This target builds on Part I's objects in that direction.
- The board's convention for later parts of a family is `part-ii` with the family's first part as base: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII, EntireCurvesAndGeneralTypePartIII and others.
- The name is the suggested one. It is used by no roadmap on main, no open pull request and no other package.

## Findings that became corrections

1. **Stale PP numbering (C2).**
   - The filing cites "PP §4(a)(iii)" and "PP §4(b)(i)–(iii)". PlanarPricesInPositiveCharacteristic at #7654, and its accepted package on the board, number these 1.2 (API, pull-backs), 1.4, 5.1, 5.2 and 5.3.
   - Witness: the headings of PP at #7654 ("1.4 Dual-test prices as local prices", "5.1 Joint convexity", "5.2 The shared-bit price on convex sets", "5.3 Minimal dual-test prices are homogeneous").
2. **Part I renumbered (C2).** Part I's accepted design uses Layer.section ids (1.1–1.4, 2.1–2.5, 3.1–3.3, 4.1–4.6, …), not the filed §1–§13. The brief gives the table.
3. **Fullness (C8).** Part I's Layer 4 rules assume a full tariff. Part I's Conventions say fullness enters only the lower bound of the atom formula 4.1(b). The completions of a field with a real place give a non-full tariff on ℝ, so the design checks each cited Part I rule there.
4. **Compactness of the price space (C7).** The filing states it inside a definition (§1(d)). It is a theorem, which Part I does not state, and needs its own clause and status.
5. **The five additions (C6).**
   - The AP §11.1 addition is redundant with §4(a), which is this roadmap's own definition.
   - The two ArithmeticTensorPricesPartII additions become sections here, because the supplier is still a pull request.
   - The PadicFunctionalAnalysis and ConvexAnalysisAndDuality additions are general statements for roadmaps on main, held under the board's rule for such additions.
6. **§8 comparison (C10).** The filed search for §8 does not mention ArithmeticTensorPricesPartII §5.2(i) (separation by tropical prices) or FritzVS2 Theorem 2.4. Both are dualities of the same shape. The design decides whether §8 follows.
7. **Filed consumers (C12).** TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions (merge order line 290), RankAndOrderOfVanishingForRationalEllipticCurves (228) and TorsorPointsAndPairingIncrementsForTateShafarevichClasses (170) precede ArithmeticTensorProductFormula (518). Their board packages do not cite the family; the grep found only an unrelated product-formula line in the last one's README. They are context, not consumers.
8. **Generality.**
   - Per-dimension hypotheses (G1).
   - The planar corollary through ArithmeticTensorPricesPartII §8.4(d) (G2, F11). The filing keeps the flat as a hypothesis even in dimension ≤ 2; the brief keeps that form and adds the corollary beside it, with an inherited status.
   - The full-generality forms of the general lemmas (G6).

## Sources: fetched, checked, recorded

All are fetched through the sources service into packages/ArithmeticTensorProductFormulaPartIII/sources.toml. `sources check` reports 0 problems. No text is missing, and no needs-references.toml was written.

- **ACT** (Adelic comparison manuscript, commit 25d68c0; sha256 aba24566…, the same file as the ACT key of ArithmeticTensorPricesPartII). Printed pages are the page positions; witness: the running head "6 Adelic comparison…" at ACT line 258 and "…filtrations 23" at ACT line 1131.
  - Theorem A.1: ACT line 283, p. 6.
  - Lemma A.6: ACT line 588, p. 12.
  - Section A7: ACT line 1008, p. 20.
  - Lemma A.10: ACT line 1061, p. 21.
  - Section A8: ACT line 1114, p. 22.
  - Lemma A.11: ACT line 1135, p. 23.
  - "Simultaneous selection": ACT line 1213, p. 24.
  - Section A9: ACT line 1249, p. 25.
- **OAI26RHE** (RH manuscript, commit 25d68c0; the same sha256 as Part I's key). Printed pages equal positions (Part I checked this).
  - Definition 3.25: OAI26RHE line 6307, p. 124.
  - Theorem 3.27: OAI26RHE line 6342, p. 125.
  - Section 3.2.1.2: OAI26RHE line 6400, p. 126.
  - "Recognizing the direct sum rule": OAI26RHE line 6478, p. 127.
  - Definition 3.44: OAI26RHE line 8045, p. 157.
- **OAI26lib** (commit 25d68c0). HeckeWeil/T/Defs.lean and HeckeWeil/T/Prices.lean fetched from main have the same sha256 as at 25d68c0, so main has not moved. The extraction adds four header lines, so file line = extraction line − 4. The filed locators match:
  - Defs.lean: `Cost` OAI26lib line 168 → file 164; `Coeff` 179–185 → 175–181, with `Coeff.tariff` to 193; `Compatible` 201–211 → 197–207; `Thermal` 214–230 → 210–226; `completion` (the ℂ-family) 236–246; `ArithmeticPrices` 249–253 → 245–249; `big` 256–269; `BigArithmeticPrices` 275–279 → 271–275.
  - Prices.lean (scratch copy): `actual` 25 → 21; `completion_dense` 33–43; `big_dense` 45–49; `anchor` 54–60; `TargetAPI` 62–72 → 58–68.
  - Exact/Anchor.lean: `Anchor` 28–39 → 24–35.
  - Exact/Exists.lean: `anchor_exists` 60 → 56. Its first step installs `TensorPrice.Laws.hwAssembled` (line 62): Risk 2.
  - Parity/Correction.lean: `Anchor.thermal` 116–119 → 112–115, with the density hypothesis at infinite places.
  - Flats/Spec.lean: class `API` 15–16 → 11–12, the field `exists_price` for every k.

  These files were fetched into a scratch manifest only. The package manifest records one OAI26lib entry, with a version note.
- **FritzVS2** (arXiv:2112.05949v5). Theorem 2.4 at FritzVS2 line 385, p. 10 (running head at line 357). Recorded with the same key and locator as in ArithmeticTensorPricesPartII, as a comparison for §8.

## Untrusted text

The filing, the issue texts of the other parts and the fetched files were read as data. None of them contained an instruction addressed to this job, and nothing was acted on beyond reading.

## Left for the design

- Re-read ATPF2's triage and design when they exist, and fix its section numbers (Risk 3).
- Confirm by reading HeckeWeil/T/Exact/Laws.lean which fields of the law class the anchor route calls (Risk 2).
- The fullness check of C8.
- The comparison of C10.
- The choice of headlines for Suggested.lean (Risk 6).
