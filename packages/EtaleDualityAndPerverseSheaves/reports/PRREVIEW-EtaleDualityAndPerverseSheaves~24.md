# Review of EtaleDualityAndPerverseSheaves (pull request #6510 at 9cba1d1)

**Verdict:** accepted

**Summary.** An incremental re-review of the two lines changed since `39a3c85`, together with a first reading of the pull request's title and description against this head. The one added sentence gives §1.4 its locator, [Milne-LEC] Theorem 23.4, p. 142, and the source says what the sentence says, over an algebraically closed field and without proof. Accepted with no finding; two small corrections, neither blocking (the title's count of roadmaps, and the duplicate graded definitions in untouched Lean text), and nothing left for a human to decide.

## C01 — The title says the six new sections lie in six roadmaps; they lie in five

The title reads "one Weil-realization spine (six sections in six roadmaps)". The description's own table of new sections lists six sections in five roadmaps: MotivesAndAlgebraicCycles §2.9, CrystallineCohomology §CR.3.6, EtaleDualityAndPerverseSheaves §1.4, CrystallineCohomologyPartII §§4.7 and 0.9, and CohomologyComparisons §6.16a. The sixth roadmap the pull request changes, PeriodsAndSpecialValues, gains no section (its citations are renamed), as the description's first paragraph says correctly ("Five sections are added and six roadmaps are edited … A sixth section, in CrystallineCohomologyPartII"). A reader of the title alone expects a new section in each of six roadmaps. A title that would be right: "… (six new sections, six roadmaps edited)". The description's sentences about this folder (the bullet for §1.4, "§1.3 is unchanged", the Milne entry under "Sources read", the order of supply) agree with the head.

## C02 — Untouched text: `Suggested.lean`, section `GradedReciprocity` (lines 129 and 136), defines `gradedEulerChar` and `gradedDelta` beside library definitions of the same names

Carried from the previous review; the file is unchanged. The pinned Tau Ceti has `TauCeti.gradedEulerChar` and `TauCeti.gradedDelta` in `TauCeti/LinearAlgebra/Graded/FrobeniusDuality.lean`, over the same range `0 ≤ i ≤ 2d`. On that range the two agree (for `d = 1`, Betti numbers `1, 0, 1`: both give `2`; for `d = 0`, `b₀ = 1`: both give `1`), so `poincareReciprocityExport` says the same thing either way, but a reader meets two objects under one name. A separate pull request could import that module and state the theorem with the library's definitions.

## Previous findings

The previous report (of `39a3c85`) raised no finding. Its two small corrections:

- C01 (no locator on §1.4) — repaired: "Over an algebraically closed field this is [Milne-LEC] Theorem 23.4, p. 142, stated there without proof." The source agrees; the repair introduces no new problem.
- C02 (duplicate `gradedEulerChar`, `gradedDelta`) — not repaired: `Suggested.lean` is unchanged; carried above as C02, not blocking.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §1.4 locator sentence against [Milne-LEC] Theorem 23.4 | text of §23, pp. 138–142 | README: algebraically closed field, p. 142, no proof. Source: Theorem 23.4 on the page headed 142; proof omitted; `k` algebraically closed, `X` nonsingular | sentence true | none |
| §1.4 with rational coefficients against Milne's range of `ℓ` | `X = ℙ²`, `ℓ = 2, 3` | `ℤ/ℓⁿ` form needs `(2·2 − 1)! = 6` invertible: excluded; `ℚ_ℓ` form has no restriction (p. 142); §1.4 states `ℚ_ℓ(r)` only | covered | none |
| §1.4, hyperplane (Check 1) | `H ⊂ ℙⁿ` over `k̄` | direct class: Gysin image of `1`, `= h`; Chern-class map: `c₁([O_H]) = 0 − c₁(O(−1)) = h` | agree | none |
| §1.4, point of `ℙ²` | Koszul resolution | direct: trace `1`; Chern: `c([O_pt]) = (1−2h)/(1−h)² = 1 − h²`, `(−1)¹c₂/1! = h²`, trace `1` | agree | none |
| C01: sections against roadmaps | headings added against the base | 6 section headings in 5 folders; PeriodsAndSpecialValues: 0 added, 1 contract heading retitled | title miscounts | C01 |
| C02: local and library `gradedEulerChar` | `d = 1`, `b = (1,0,1)`; `d = 0`, `b₀ = 1` | local: `2`, `1`; library: `2`, `1` | agree on `0 ≤ i ≤ 2d` | C02 |

The rows of the previous review for the untouched statements stand as in the previous review, of `39a3c85`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.4 | MotivesAndAlgebraicCycles §2.4 | yes, at this head | yes: `cycleClassFromChern` over any field, characteristic-zero coefficients, uniqueness from first Chern classes | unchanged since `39a3c85` |
| §1.4 | MotivesAndAlgebraicCycles §2.7 | yes, at this head | yes: the étale realization, cycle map that of §2.4 for the Kummer first Chern class | unchanged since `39a3c85`; the changes to that folder since are in §2.9 and its contracts |
| §1.4 | SchemeAndStackFoundations §5.4 | yes, on `main` | yes: projective bundles and Chow Chern classes | |

- Source locators checked against the text: 1 new (Theorem 23.4, Milne-LEC line 5459, on the page whose running head is 142; proof line 5460; the `ℚ_ℓ` passage at lines 5462–5467), with the setting of §23 (lines 5305–5325, p. 138).
- Seeded sample: of the 15 sampled targets only §1.4 lies in the changed passage; its locator is the one checked. §1.1 and the 13 others are untouched and stand as reviewed. The README flags no locator as unverified.
- Library declarations opened at the pin: `TauCeti.gradedEulerChar` and `TauCeti.gradedDelta` (`TauCeti/LinearAlgebra/Graded/FrobeniusDuality.lean`), still present.
- Cross-roadmap citations resolved: 3 (the table above). MotivesAndAlgebraicCycles' Downstream consumers still names this roadmap's §1.4.
- Record: against the merge base, 0 layers and 0 headings removed or retitled, 2 headings added, 0 Lean declarations changed; no change outside the six folders the pull request owns.
- Elaboration of `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/Suggested.lean` with `lake env lean`: 7 `sorry` warnings, no error; the file is unchanged.
- Dependency check: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- The pull request's text: title and description read against this head; one miscount in the title (C01); the description's statements about this folder agree with the head. The other open revisions of this folder merge cleanly with this one, and the description's shared-folders paragraph states the rule for the order.

Overlap check: read EtaleCohomologyFoundations, LefschetzPencilsAndVanishingCycles and ClassicalAdicEtaleCohomology as in the previous review, and MotivesAndAlgebraicCycles for the changed section; the added sentence is a locator and changes no ownership. MotivesAndAlgebraicCycles owns the Weil realization and `cycleClassFromChern`; this roadmap owns the comparison of §1.4. Nothing else shared.

Source independence: changed passages only; 1 passage (the locator sentence of §1.4) compared with 1 source, [Milne-LEC] §23, p. 142, none shared (the sentence is a citation with a description of nine words); largest share [BBD-1982], unchanged by this diff; the diff adds no layer, so the arrangement was not compared.

Research link: §1.4 is the agreement of the directly defined étale cycle map with Grothendieck's Chern-class cycle map (Grothendieck 1958; Milne-LEC Theorem 23.4), which lets the ℓ-adic realization of MotivesAndAlgebraicCycles §2.7 carry one cycle class, the setting of homological equivalence; rests on the README and on Milne-LEC, which was read.

## Not verifiable

- none

## Source issues

- **Misprint** in Milne-LEC at §23, p. 141: the map from cycles to `K(X)` is written as an alternating sum of Chern characters of a resolution, which lies in cohomology; it should be the alternating sum of the classes of the resolving sheaves in `K(X)`; affects nothing.

## For the human reviewers

- none
