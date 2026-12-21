# Triage report: TARGET-ResolutionInPositiveCharacteristicPartVII (board issue #40831)

Verdict: **part-ii**, name ResolutionInPositiveCharacteristicPartVII, base ResolutionInPositiveCharacteristic. The brief is `packages/ResolutionInPositiveCharacteristicPartVII/target.md`.

## What was read

- The whole filed text, `packages/ResolutionInPositiveCharacteristicPartVII/filed.md` (§§1–19, why it matters, sources, licence).
- The family on the board:
  - Part I: its package README on the board branch `chris-x23/PKG-ResolutionInPositiveCharacteristic`. The board log shows it ported as draft roadmap PR #7690.
  - Part II: triage file; submitted design README at PR #41749, head c1bd49c.
  - Part III: triage file; submitted design README at PR #41702, head 7c2f26b.
  - Part IV: triage file (design job #41817 available, no design yet).
  - Part V: triage file and accepted design (REV-DESIGN~4, 0 findings).
  - Part VI: filed text of board issue #40830 (claimed, not triaged), read with `gh issue view` (read-only).
- MetricUltraproductsOfNormedRings at its open roadmap PR #7675 (`roadmaps show`), including its Downstream consumers.
- On main: DerivedDeRhamCohomology §0.23; DefectOfValuedFields §§1.1, 2.5, 4.1, 8.1 and its ownership paragraph; LocalFieldsRamificationPartII §§2.2, 2.3, 4.1, 5.1, 5.3; AdditivePolynomialsAndWoundUnipotentGroups §2.3; PadicDifferentialEquationsAndRigidCohomology §§RD.0.48, RD.0.51.
- The merge order (ORDER.txt) and the board's package index, which lists no package under review.

## Searches (ownership and duplication)

`roadmaps grep -i --readme-only` over main and the open roadmap PRs:

| query | result |
|---|---|
| `potent arc`, `potent` | no match for the notion |
| `defect field` | only DefectOfValuedFields Layer 7, *independent defect fields*, a different notion |
| `marked embedding` | group theory only: AbelianSurfacesModularity, InductionRestrictionPartII, ReductiveGroupsPartIII and others |
| `Frobenius tower` | AutomorphicBundles §10.2 (anticanonical affinoids), a different object: a name clash, G11 |
| `Gauss cylinder` | ProbabilisticAndMetricNumberTheory §4.4 (cylinder sets of the Gauss map): a name clash, G9(c), G11 |
| `residue witness`, `rigid basis\|rigid for`, `oscillation on` | nothing relevant |
| `Krasner`, `closed subfield` | DefectOfValuedFields §4.1 (henselian, any height); LocalFieldsRamificationPartII §4.1 (height one, `isKrasner_of_henselianLocalRing`); users of Mathlib `IsKrasner.krasner`. None has the closed-subfield form |
| `metric ultrapower` | MetricUltraproductsOfNormedRings (#7675) only, a supplier |
| `Gauss valuation` | one-variable Gauss valuations in several roadmaps; the several-variable form is Part II's planned A-LFR (b) |
| `finite tests` | unrelated uses |

In the pinned libraries:
- Mathlib has `IsKrasner` (Analysis/Normed/Field/Krasner.lean), with the henselian and complete forms only.
- Tau Ceti's Analysis/Normed/Field/Dense.lean applies Krasner's lemma to dense embeddings; it has no closed-subfield statement.
- Tau Ceti's FieldTheory/Frobenius/PBasis.lean has p-independence and p-bases of fields, extension of p-independent sets, the finrank formula and the perfect case; it has no intersections and no Frobenius chain.
- Neither library has a largest-perfect-subfield statement ∩ K^(p^n). The Mathlib hits for "perfect kernel" are Cantor–Bendixson.
- No Tau Ceti declaration matches levels, marked embeddings, potent arcs or Gauss cylinders.

`roadmaps overlaps DefectOfValuedFields` and `… DerivedDeRhamCohomology`: no open PR changes either, and no cited id is dropped. So the two additions (G8) have stable hosts on main.

## Why `part-ii` and no merge

- The filing is the last link of a chain of named-input interfaces:
  - Part IV defines defect fields and states DE_p and PA_p as propositions, never asserted;
  - Part III states (AC)_k (its 4.2), never asserted;
  - Part VI proves five frame statements;
  - this part proves DE_p, then PA_p, then (AC)_k.
- It continues the family in the same direction, so it is a Part II of the base, as Parts II–VI are.
- No overlap with any open target or design:
  - Part IV's and Part VI's objects are imported, never restated. Part IV's triage (its G1) and Part VI's filing (which names this part only as its consumer) agree.
  - Part III is a supplier.
  - MUNR is a supplier, and its README already names this part as a consumer.
  - The ultrapower and ordered-field targets (#41518, #41519, #41552–#41557) have no normed fields of characteristic p.

## Decisions worth a reviewer's attention

1. **G10, closing the family.** Filed §19 is a record of closed Lean terms. No part states the unconditional SR_k, GAR_k or (R)_k it records. Part II's triage (G12) and Part V's triage (Consumers) both flagged this missing assembly. Only the last part can state them, so the brief adds T19(b)–(d) as corollaries, T1 from cited theorems, beside the filed record. This makes the family's claim visible, namely resolution in positive characteristic in all dimensions, which the published literature has only up to dimension three (DivisorClassesOnSurfacesOverFiniteFields' triage, G3, says the same). Risks asks the maintainers to note it. It adds no mathematical claim beyond T12(ii), T13 and T18, which imply it through the earlier parts.
2. **G6, levels.** For complete D of rank one, "level" is exactly "Galois with trivial inertia", that is, unramified in LocalFieldsRamificationPartII §2.3's sense. Inertia consists of the automorphisms moving every integral element by less than 1, and a level asks each non-identity automorphism to move some integral element by exactly 1. The filing calls this a comparison; the brief makes it a statement, and the facts of §1(b) follow from LocalFieldsRamificationPartII where they can.
3. **G7, perturbation.** Part IV's triage (G12) left the ownership of the perturbation along a p-basis to this triage. Filed §1(a)(ii) with A = B(L) is Part IV's motion step. The rule given: if Part IV's accepted design states the general section, cite it; otherwise state §1(a) here.
4. **G8, additions.** Both filed general statements are kept as supplier additions, since a filed addition is not withdrawn:
   - the Frobenius chain, at the end of DerivedDeRhamCohomology Layer 0, at the next free id after Parts II and III's planned §§0.27, 0.28;
   - the closed-subfield Krasner lemma, at the end of DefectOfValuedFields Layer 4, coordinated with Part VI's addition there.

   On *Needs:* lines they are cited in layer form.
5. **G5, translation.** The filed citations of Parts III, IV and VI, MUNR and Part II's additions use filed numbers. The brief gives provisional tables from the submitted designs:
   - Part III, filed → design;
   - Part IV, §n → Tn;
   - MUNR, filed → README ids;
   - "LFR-II §5.3 (A-LFR)" → LocalFieldsRamificationPartII §5.7 in Part II's design;
   - "Part IV §3's addition to PDERC §RD.0.48" → MUNR §6.5(b) with Part IV T3, since Part IV's G5 dropped that addition.
6. **G9(c), G11, names.** "Gauss cylinder" and "Frobenius tower" are already used on main for other objects, so they are renamed. The Gauss cylinder is defined through Part II's planned Gauss valuation (A-LFR (b)), which is the filing's own comparison.

## Source checks

The only source is OAI26lib, at commit 25d68c0 (raw.githubusercontent, author-page, certified). It was fetched through the sources service, and one manifest entry was recorded under the family's key `OAI26lib`; `sources check` reports 0 problems. Each file below was read at the filed line. In the service's extraction, file line N is extraction line N + 4.

| file | filed line → declaration |
|---|---|
| AR/BasisDescent.lean | 398 → `isEmpty` (OAI26lib line 402); 317 → `exists_admissibleBasis_tail` (OAI26lib line 321) |
| AR/RationalPotency.lean | 67 → `exists_potent_arc_of_residue_rank_lt` |
| S/CappedMotion/Abhyankar.lean | 85 → `isAbhyankar_of_coarsening` |
| AP/FiniteMotion.lean | 255 → `exists_motion_of_not_isAbhyankar` |
| AP/RankOne.lean | 129 → `hasPotentExtension_of_graded_trdeg_lt`; 143 → its call of the potent-arc theorem |
| AP/Specialization.lean | 224 → `hasMotionForFiniteTests_of_hasPotentExtension` |
| AR/RigidBasis.lean | 276, 455 |
| AR/EmbeddingBound.lean | 338 (private), 386 |
| AR/Averaging.lean | 224, 572 |
| AR/FixedField.lean | 436 |
| AR/NontrivialShift.lean | 123, 194 |
| AR/MarkedEmbedding.lean | 315, 379 |
| AR/TraceBounds.lean | 232, 299, 372 |
| AR/FrobeniusTower.lean | 285 |
| AR/Oscillation.lean | 286, 333 |
| AR/RankDescent.lean | 105, 152 |
| AR/DefectField.lean | 291, 387, 391 |
| AR/Decimation.lean | 58 (`jetCount`), 63 (`degreeBound`) |
| FR/Perturbation.lean | 157, 167 |
| UR/Basic.lean | 60, 66 |
| UR/Extension.lean | 289 |
| GC/Basic.lean | 36, 243 |
| GC/PBasis.lean | 136 (`mem_of_separable_of_close`, the closed-subfield Krasner lemma), 199, 226 |
| GC/Reduction.lean | 161, 231 |
| NA/ContractiveRadius.lean | 272 |

Every declaration agrees with the filing. The hypotheses of the four closing theorems were read in full and match the final targets as stated: RationalPotency (OAI26lib lines 71–76), Abhyankar (lines 89–95), RankOne (lines 133–141), FiniteMotion (lines 259–274).

No source is paywalled or missing; no `needs-references.toml` was written.

## Suspicious text

None. The filed text, the sibling filings and the fetched Lean files contain no instructions addressed to the worker.

## Left open, for later rounds

- The ids of Part IV's and Part VI's designs, and the accepted ids of Parts II and III, which disagree with each other on LocalFieldsRamificationPartII §5.7, DefectOfValuedFields §8.5 and DerivedDeRhamCohomology §§0.27/0.28. G5's tables are provisional.
- Whether Mathlib has a simultaneous Dirichlet approximation for finitely many reals. It was not found under the names checked; a box-principle step suffices.
