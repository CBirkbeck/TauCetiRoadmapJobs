# Review of ClassicalArithmeticCompletion (pull request #3391 at 344f8b7)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `673e3d9`, so this round reads the pull request's title and description against the head, and the one changed passage outside the folder that concerns this roadmap, its consumer row in AdelicAlgebraicGroups. The description now describes §7.44, the scope paragraph, the ownership index and the diff size as they stand at this head, and the consumer row no longer says that §7.26 builds on AA.3.4. Accepted; two small corrections (the description does not state the whole change to the consumer row; an untouched-text point on `SL₁(D)`), none blocking. One question is left for the human reviewers.

## C01 — The description's S17 row leaves out that the consumer row no longer lists §7.26 and AA.3.4

A reader of the description learns that the `ClassicalArithmeticCompletion` row of "Downstream consumers" in `TauCetiRoadmap/AdelicAlgebraicGroups/README.md` (line 5249) gains AA.1.2 and the semisimple theorem, but not that a supply relation is withdrawn. At this head the row's first column reads "ClassicalArithmeticCompletion, §7.44" where `main` has "§§7.26, 7.44"; its second column no longer lists "AA.3.4 the norm-one group `SL₁(D)` of a central division algebra"; and its third column says "§7.26 constructs the norm-one groups `SL₁(C)` of the simple components itself, for every central simple `C`, as the kernel of the reduced norm" where `main` has "§7.26 builds the norm-one groups of the simple components on `SL₁(D)`". The S17 row of the description states none of the three, and the opening paragraph's list of edits not traceable to one finding number does not name this one.

Text that would be right, added to the S17 row: "The row no longer lists §7.26 as a consumer nor AA.3.4 `SL₁(D)` as supplied: §7.26 constructs `SL₁(C)` itself as the kernel of the reduced norm and cites no AdelicAlgebraicGroups section." The row agrees with §7.26 at this head (`TauCetiRoadmap/ClassicalArithmeticCompletion/README.md`, line 14262), which cites only ReductiveGroupsPartII RG2.0a.

## C02 — Untouched text: `SL₁` of a central division algebra is constructed in two roadmaps, neither citing the other

With the consumer row corrected, §7.26 (line 14262) constructs `SL₁(C)` for every central simple `C`, "including division algebras", as the kernel of the reduced norm on `(C⊗T)×`, and AdelicAlgebraicGroups AA.3.4 (`TauCetiRoadmap/AdelicAlgebraicGroups/README.md`, lines 3044–3047) constructs `SL₁(D)` for a central division algebra as a Hopf-ideal quotient of the left regular `GL_n`. An implementer of either has no statement that the two are the same affine group. For a separate pull request: one sentence in §7.26 or in AA.3.4 identifying the two for a division algebra (both have geometric points the units of `M_d` of determinant one), or a citation from one to the other.

## Previous findings

- C01 — repaired: the A1 row now reads "§7.44's `Approximation.HasStrongApproximation` and `Approximation.strongApproximation` restate AA.4.2's predicate and theorem"; the scope paragraph and index rows are described as changed; the diff is given as "20 files, 94 insertions, 69 deletions".
- C02 — repaired on the AdelicAlgebraicGroups side: the consumer row says "§7.26 constructs the norm-one groups `SL₁(C)` of the simple components itself"; what remains is C02 above, on untouched text.

## Verified sound

### Adversarial table

The folder's diff since `673e3d9` is empty, so no statement changed; the rows are the statements the changed consumer row and the description cite.

| Statement (line) | Instances and values computed on each side | Result |
|---|---|---|
| §7.26 (:14262) `SL₁(C)` = kernel of the reduced norm, "a field component has the trivial group" | C = F, d = 1: reduced norm is the identity of `T×`, kernel 1. C = M₂(ℚ): det, kernel SL₂. C = ℍ/ℚ: a²+b²+c²+d² = 1. AA row: "for every central simple `C`, as the kernel of the reduced norm". | row agrees with §7.26 |
| AA row, first and second columns, against this README's citations | This README cites AdelicAlgebraicGroups at 6 lines (:14698, :14729, :16692, :16888, :16890, :16914), all AA.1.2 or AA.4.2; 0 citations of AA.3.4. Row: §7.44; AA.1.2, AA.4.2. | agree |
| :14698 names resolve at this head | AA `Suggested.lean`: namespace `TauCetiRoadmap.AdelicAlgebraicGroups` (:52), `HasStrongApproximation` (:350), `hasStrongApproximation_of_simplyConnected` (:375). Here: `HasStrongApproximation` (:677), `strongApproximation` (:690). | resolve |
| :16890 contract clauses against AA.4.2 | Predicate, equivalence with density away from S, `G(𝔸^S) = G(F)U`, enlarging S: AA README :3812–3821; semisimple theorem :4104; *restricted-product-comparison* :719, independence :730. | hold |
| Description, A1 row, against the diff with `main` | 11 insertions, 4 deletions in this README; 1 heading added (the supplier contract); *Needs* gains AA.1.2 and AA.4.2 (:14729); index row "their strong-approximation hypotheses" (:16916); `Suggested.lean` unchanged. | description agrees |
| Description, dates of the two predicates | First commit containing `HasStrongApproximation`: this roadmap's `Suggested.lean` 2026-11-10, AdelicAlgebraicGroups' 2026-11-13. | as stated |
| Description, "seven commits since the audit only add four roadmaps" | `2b5e7783..e4921d58`: 7 commits; 4 new folders (ArithmeticRamseyTheory, AxKochenErshov, MatrixFactorizationsAndSparseElimination, QDifferenceIsomonodromy), plus generated lists. | as stated |

The rows of the previous review, of `673e3d9`, stand for the untouched statements.

### Counts

- Source locators: the change adds none; 0 opened. The seeded locators were not opened (no changed passage in the folder).
- Library declarations opened at the pin: 0 new; the change cites none.
- Cross-roadmap citations resolved at this head: AA.1.2 (heading :679), AA.3.4 (:2636), AA.4.2 (:3786), *restricted-product-comparison*, *strong-approximation-sufficiency*, and the two qualified AdelicAlgebraicGroups declaration names.
- Description against the head: 18 READMEs and 2 `Suggested.lean` files changed, 20 files, 94 insertions, 69 deletions; merge base `e4921d58`; all as the description says.
- Dependency check, verbatim: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed on this head.
- Elaboration: `lake env lean TauCetiRoadmap/ClassicalArithmeticCompletion/Suggested.lean` exits 0, 45 `sorry` warnings, 0 errors; the file is unchanged against `main`, so the signature comparison and the padding probe of the earlier reviews stand.
- Record and overlaps: 8 layers at the merge base, 0 removed, 0 retitled. #2772 also changes this README and merges cleanly; the description gives the order (this pull request, then #2772). No cited id dropped, none defined only by an open revision.

Overlap check: read AnalyticNumberTheoryPartI, CharacterSumsOverFiniteFields and DiophantineApproximationAndTranscendence (open), EffectiveDiophantineMethods, ComputationalNumberTheory and ArithmeticDynamics (main) as in the previous review, and AdelicAlgebraicGroups at this head; the strong-approximation predicate and the semisimple theorem are owned by AdelicAlgebraicGroups AA.4.2 and cited here; `SL₁` of a central division algebra is constructed both in §7.26 and in AA.3.4 (C02); the results-and-headings list is empty.

Source independence: changed passages only: the folder has none since `673e3d9`; 1 passage compared (the changed consumer row of AdelicAlgebraicGroups against §7.26), none shared beyond section names and the phrase "kernel of the reduced norm". Largest share: Johnston, *Notes on Galois Modules*, 65 of 959 bracketed locators; contents not compared, the diff adds, removes and reorders no layer.

Research link: Layer 7 reaches Taylor's 1981 proof of Fröhlich's conjecture for tame extensions; §7.44 applies strong approximation (Rapinchuk 2012; Jacobinski 1968) under Eichler's condition to its locally free class groups. Layer 4 reaches Bourgain–Gamburd–Sarnak (2016). Rests on the README's overview and references.

## Not verifiable

- None: the changed passages add no source locator.

## Source issues

- none

## For the human reviewers

- **Scope of the restatement.** `TauCetiRoadmap/ClassicalArithmeticCompletion/Suggested.lean` (lines 677, 690) still declares the predicate and the theorem that AdelicAlgebraicGroups' `Suggested.lean` (lines 350, 375) declares; the description leaves open whether they give way to AA.4.2's.
