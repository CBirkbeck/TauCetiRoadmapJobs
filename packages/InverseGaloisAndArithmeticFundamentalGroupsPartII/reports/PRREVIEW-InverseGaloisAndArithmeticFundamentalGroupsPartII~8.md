# Review of InverseGaloisAndArithmeticFundamentalGroupsPartII (pull request #5314 at 85a65fc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 25 lines changed in the supplier contracts since `9189cff`, together with the pull request's title and description read against this head. The entry on combinatorial balls now lists the three Tau Ceti declarations §2.6 uses, each present at the pin with the statement given, and the corrected contract on arc systems is true as written: the remark on three arcs at one boundary point was recomputed and holds. No finding; two small corrections, both carried over on untouched text, and no format notes. Nothing is left for the human reviewers.

## C01 — Untouched text: README.md, throughout; sources are located by line numbers of a private text extraction

Sixty-four locators have the form `<key> lines N` (for example "HW10 lines 1625–1643" in §2.2 and "EVW16 lines 1160–1251" in §2.5), and the References entries for EVW16 and SMA59 say that their locators give a line in the cached text (lines 1979 and 1989). A reader holding the article cannot resolve these. Each already has its theorem, section or printed page beside it, so the line clauses and the References sentences can be deleted without loss.

## C02 — Untouched text: four supplier gaps declared on main remain

`gap:algtop-borel-construction` (AlgebraicTopology Layer 5), `gap:dga-graded-tor-spectral-sequences` (DGAInfinity Layer 5), `gap:geomtop-arc-isotopy-extension` (GeometricTopology §3.3) and `gap:reductive-salvetti-homotopy-type` (ReductiveGroups Layer 11B) are still open contracts (the four paragraphs "What … must provide", lines 1867, 1907, 1941 and 1963). Each would be stated in its supplier as a new section at the end of the named layer, or here if it is special to this roadmap, and cited in place of the token. The third is now a true statement, so it can be written as it stands.

## Previous findings

The review of `9189cff` had no finding; its four small corrections are accounted for.

- C01 — repaired: "`…IsCombinatorialBall.isCombinatorialManifold` (`CombinatorialManifold/Link.lean`: a combinatorial `n`-ball is a combinatorial `n`-manifold); `…nonempty_homeomorph_closedBall` …; `…exists_homeomorph_stellarSubdivision` (`Subdivision/Stellar/Homeomorph.lean` …)".
- C02 — not repaired (untouched text): C01 above.
- C03 — not repaired (untouched text): C02 above.
- C04 — repaired: "initial vectors not tangent to `∂F`, and disjoint except at common endpoints, where their tangent directions are distinct: isotopy extension … for isotopies of such systems that are constant near the endpoints … share no point of `Λ` with it".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Arc contract: a diffeomorphism fixing `∂F` pointwise acts on cotangents of the arcs' angles by one affine map | `∂F` the `x`-axis at the point; derivative `[[1, a], [0, d]]`, `d > 0`; direction `(x, y)`, `y > 0` | image `(x + a y, d y)`; cotangent `c ↦ (c + a)/d`, affine with positive slope | holds | none |
| Arc contract: three directions at one boundary point cannot be moved independently | cotangents `c₁ < c₂ < c₃`; an isotopy moving `c₃` alone | `(c₁ − c₂)/(c₂ − c₃)` is invariant under `c ↦ (c + a)/d`; fixing `c₁, c₂` forces `a = 0`, `d = 1`, so `c₃` is fixed | holds; hence "constant near the endpoints" | none |
| Arc contract: two arcs suffice without that restriction | `c₁ < c₂` to `c₁′ < c₂′` | `d = (c₂ − c₁)/(c₂′ − c₁′) > 0`, `a = d c₁′ − c₁`: always solvable | consistent with "three" in the text | none |
| Arc contract against the README's own arcs | §2.2's arcs; a simplex of `A(D; {∗}, P)` | initial vector not tangent to `∂S`; distinct tangent directions at `∗`; distinct endpoints in `P`, so a further arc of the simplex shares no point of `Λ` | the contract's class contains the uses in §§2.2, 2.5, 2.6 | none |
| The three declarations added to the Tau Ceti entry | opened at the pin | `IsCombinatorialBall K n → IsCombinatorialManifold K n`; realization of an `n`-ball `≃ₜ closedBall 0 1` in `EuclideanSpace ℝ (Fin n)`; `∃ e`, a homeomorphism with coordinates `Finset.stellarSubdivisionLinearMap σ v` | agree with the entry's descriptions and files | none |
| Title and description against the head | files of the change; the contract paragraph; the table of declarations not closed | 10 READMEs and 5 Lean files changed, each Lean file accounted for in the text; the note "A contract corrected" names the three hypotheses the head has; token and uses unchanged (4 occurrences) | agrees | none |

The rows of the previous review for untouched statements stand as in that review, of `9189cff`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, From GeometricTopology | GeometricTopology §3.3 | yes | no, inherited gap | §3.3 has isotopy extension for a compact source in a boundaryless target, as the paragraph says; C02 |
| Exact supplier contracts, From GeometricTopology | GeometricTopology §1.7.2 | yes | yes | mapping class groups of compact surfaces; cited for cutting along one proper arc |
| Exact supplier contracts, From Tau Ceti (used in §2.6) | Tau Ceti, three declarations | yes | yes | files as named, under `TauCeti/AlgebraicTopology/SimplicialComplex/` |

- Source locators checked against the text: 0; the changed lines add or change no source locator, and no target of the seeded sample falls in them.
- Library declarations opened at the pin: 3 (`IsCombinatorialBall.isCombinatorialManifold` in `CombinatorialManifold/Link.lean`, `IsCombinatorialBall.nonempty_homeomorph_closedBall` in `CombinatorialManifold/Realization.lean`, `exists_homeomorph_stellarSubdivision` in `Subdivision/Stellar/Homeomorph.lean`).
- Cross-roadmap citations resolved: 2 (GeometricTopology §3.3 and §1.7.2 at this head).
- Automatic checks: the worker's all passed on this head; the four inherited gaps are C02; the whole-Mathlib import is a note, not a remark.
- Elaboration: exit 0, `sorry` the only warning (two declarations). `Suggested.lean` is unchanged since `9189cff`.
- Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Against `main` the pull request changes 15 files, all in its own ten folders.
- The README as a record: no heading and no layer removed, retitled or added.
- Title and description: read as quoted (the description is cut after its note on statements resting on a cited source; what follows was not read). Every sentence about this folder agrees with the head.

Overlap check: read SurfaceBundlesAndMappingClassGroupsOfSpheres (open), InverseGaloisAndArithmeticFundamentalGroups (main), GeometricTopology and TeichmullerGeometry (main); nothing shared. The changed lines state no new object. Two tree-wide open pull requests conflict with this README, as in the previous review; a third merges cleanly.

Source independence: changed passages only; 2 passages (the three added descriptions of Tau Ceti declarations and the corrected arc contract) compared with 0 sources, since neither cites or paraphrases one; largest share EVW16, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2–4 build the arc resolution, its spectral sequence and the homological stability theorem for Hurwitz spaces of Ellenberg–Venkatesh–Westerland (2016), used for Cohen–Lenstra-type counts over function fields; the arc-complex connectivity is Hatcher–Wahl's. Rests on the README's summary and on EVW16 §5 and HW10 §7 as read.

## Not verifiable

- The seeded sample (Layers 0–5) was not reopened: an incremental re-review checks it only where it falls in the change, and none of it does.
- The part of the description after the cut of the quoted text.

Automatic checks set aside as false positives: run by hand, the check for changes outside the folder reports the pull request's nine other roadmap folders as changes that are not supplier additions; they are the pull request's own folders, each with a review of its own, and the pull request changes nothing outside the ten.

## Source issues

- none

## For the human reviewers

- none
