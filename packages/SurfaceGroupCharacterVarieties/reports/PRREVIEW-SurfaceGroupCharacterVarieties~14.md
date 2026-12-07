# Review of SurfaceGroupCharacterVarieties (pull request #3797 at 3fc34e2)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `3fc34e2`: the folder is unchanged, and this round read the pull request's title and description against the head. They describe the change correctly except for one clause: the description says Cayley–Hamilton and its multilinear form are cited from SchurWeyl as corollaries, while the head proves the identities of §0.1 and the sum formula of §0.3 directly. Accepted; no finding, one small correction and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The description says Cayley–Hamilton and its multilinear form are cited as corollaries of SchurWeyl Layer 10; the head proves them directly

A reader of the description would expect §0.1 and the sum formula of §0.3 to wait on the SchurWeyl revision, and they do not. The description lists "Cayley–Hamilton and its multilinear form" among the specializations that "are stated here as corollaries at `n = 2` and cited". At the head, the supplier contract for SchurWeyl ends "The identities of §0.1 and the sum formula of §0.3 are the rank-two cases of §10.9 items 1–2 and are proved directly" (`TauCetiRoadmap/SurfaceGroupCharacterVarieties/README.md`, line 2822); the `*Needs:*` line of §0.1 (lines 280–282) names only Mathlib and Tau Ceti's `Matrix.adjugate_fin_two_eq_trace_smul_one_sub`, and the sum formula's `*Needs:*` entry (line 434) is Tau Ceti's `Matrix.sq_eq_trace_smul_sub_det_smul_one_fin_two`.

The smallest change is in the description: drop "Cayley–Hamilton and its multilinear form" from the parenthesis of cited specializations and add to the list of what is proved here, for instance, "Cayley–Hamilton and the basic trace identities of §0.1 and the sum formula of §0.3, proved directly from Tau Ceti's `2 × 2` identities (they are the rank-two cases of SchurWeyl §10.9 items 1–2)".

## N01 — The double-twist formulas in the description use symbols it does not introduce

The description writes `tr W_k = 2 + Φ_{−k}(t) Ψ_k(t) (c² − 2 − t)` and the identity for `W_k u − v W_k` without saying what `Ψ_k`, `W_k`, `t` and `c` are (the centralizer formula beside it does define its letters). One clause would do: "for `u, v ∈ SL₂(R)` with `tr u = tr v = c`, `t = tr(u v⁻¹)`, `W_k` the double-twist element of §0.7 and `Ψ_k = Φ_{k+1} − Φ_{k−1}`".

## Previous findings

- The previous report (of `3fc34e2`, the same head) had no finding (no R01), no small correction and no format note: it was an acceptance. Nothing is carried.

## Verified sound

The diff since `3fc34e2` changes no statement; the rows below are for statements the pull request's description quotes.

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §0.7, `tr W_k = 2 + Φ_{−k}(t) Ψ_k(t)(c² − 2 − t)` as the description and `trSL_doubleTwist` have it | `u = [[1,1],[0,1]]`, `v = [[1,0],[−2,1]]` (`c = 2`, `t = 4`), `k = −3 … 5` | both sides: `−16, 6, 0, 2, 0, 6, −16, 66, −240`; `k = 0` gives `2 = tr 1` | holds, negative and odd `k` included | none |
| same, second pair | `u = [[2,1],[1,1]]`, `v = [[1,1],[1,2]]` (`c = 3`, `t = 3`), `k = −3 … 5` | both sides: `18, −2, 6, 2, 6, −2, 18, −34, 102` | holds | none |
| §0.7, `W_k u − v W_k = q_k (u − v)`, `q_k = 1 − Φ_{−k}(t) Φ_{k−1}(t)(c² − 2 − t)` | both pairs, `k = −3 … 5` | first pair `q_k = −23, 7, −1, 1, 1, −1, 7, −23, 89`; second `25, −7, 5, 1, 1, 5, −7, 25, −59`; matrix equality true in all 18 cases | holds | none |
| §0.8, `tr⁅a, λ⁆ = 2 + β²(x² + y² + c² − c x y − 4)` | `a = [[1,1],[0,1]]`, `g = [[2,1],[1,1]]`; `(α, β) = (−3, 1), (0, 1), (−8, 3), (±1, 0)` | `3 = 3`; `3 = 3`; `11 = 11`; `2 = 2` (central `λ`) | holds | none |
| §0.4, `Aⁿ = S_{n−1}(tr A) A − S_{n−2}(tr A)`, `tr Aⁿ = C_n(tr A)` | `D = [[2,1],[1,1]]`, `n = −3, −1, 0, 2, 5` | matrix equality true each time; traces `18, 3, 2, 7, 123` on both sides | holds, negative `n` included | none |
| Description: SchurWeyl items "stated as corollaries and cited" | each named item against its `*Needs:*` line | traces of words §10.9 item 3 (§0.5), centralizers §10.11 item 1 (§0.8), adjoint trace §10.11 item 2 (§0.6), generation §§10.8, 10.10 (§0.3): cited; Cayley–Hamilton and multilinear form: proved directly (line 2822) | one clause wrong | C01 |

The rows of the previous reviews for every other statement stand as they are in the previous review, of `3fc34e2`.

- Pull request text against the head, sentence by sentence: title; the three paragraphs of the summary block (sections 0.1–0.8, the two new conventions at lines 207–224, §7.5's `*Needs:*` now naming §§0.1, 0.2; Layers 1–7 kept, 0 headings removed, 0 declarations removed); the formulas for `Aⁿ`, `tr Aⁿ`, the double twist and the centralizer, each equal to the README's and to the Lean statement; suppliers (Mathlib, Tau Ceti, NonabelianLevelStructures §5.1, SchurWeyl Layer 10) equal to the Dependencies paragraph of Layer 0 (lines 688–692). One clause contradicted (C01).
- Cross-roadmap claims of the description resolved: SchurWeyl Layer 10 with §§10.7–10.11 exists only at the open head `062e583` of the SchurWeyl revision, which the description names as merging first; NonabelianLevelStructures §5.1 (`integral_trace_coordinates`) is on main; GeometricTopologyPartII (open head `ac35033`, §§2.1, 7.2 and its scope) and TanglesLongKnotsAndSatellites (open head `105d18d`, §6.4 and its scope) cite Layer 0 as a supplier, as the description says.
- Library declarations opened at the pin: `Matrix.SpecialLinearGroup.trace_commutatorElement_fin_two` and `Matrix.SpecialLinearGroup.trace_commutatorElement_sub_two_fin_two`, both in `TauCeti/LinearAlgebra/Matrix/Trace/FinTwo.lean`, as the description cites them.
- Changes of the pull request the description does not state, none a reader needs: three locators of LandesmanLitt2024 reworded ("the remark after" to "the paragraph after" Definition 1.1.1) and "GeometricTopology, Part II" written as GeometricTopologyPartII.
- Source locators checked against the text this round: none; no passage changed, no locator is flagged as unverified, and no target of the seeded sample has a changed statement or locator.
- Automatic checks: all passed on this head. Dependency check, rerun: `depcheck: 49 roadmaps, 238 edges, 0 problem(s)`, no UPWARD or CYCLE line. No file outside the folder is changed by the pull request.
- Elaboration: `lake env lean` on `Suggested.lean` gives 32 warnings, all ``declaration uses `sorry` ``, and no error.

Overlap check: read SchurWeyl (open head; Layer 10 headings and §§10.7–10.11), and the scope lines of GeometricTopologyPartII and TanglesLongKnotsAndSatellites; invariant theory of matrix tuples for general `n`, trace polynomials of words in `SL_n`, centralizers and the adjoint trace: owner SchurWeyl Layer 10, cited here; the explicit rank-two identities, the Fricke–Klein presentation and the double-twist matrix identities: owner this roadmap; knot groups, Riley's normal form, criterion and polynomial: owner TanglesLongKnotsAndSatellites §§6.1–6.4; character curves: owner GeometricTopologyPartII. MappingClassGroupsAndCanonicalRepresentations, TeichmullerGeometry, AutomorphismsOfFreeGroups and SurfaceBundlesAndMappingClassGroupsOfSpheres: nothing shared with what this round read, as in the previous reviews.

Source independence: changed passages only. 0 passages compared with 0 sources, since the folder did not change since `3fc34e2`; largest share in Layer 0 Goldman2009, as counted earlier (10 of 21 locators); no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 0 is the `SL₂` trace calculus of Vogt 1889 and Fricke–Klein as surveyed by Goldman 2009 for trace coordinates on Fricke spaces, the rank-two case of Procesi's invariant theory of matrix tuples, now in the integral form of Donkin and Domokos–Kuzmin–Zubkov through SchurWeyl §§10.8, 10.10; §0.7 follows Macasieb–Petersen–van Luijk 2011. Rests on the README and the sources read.

## Not verifiable

- The theorems behind SchurWeyl §10.7 (Sibirskii 1968, Drensky 2007) are that roadmap's sources and are not among this roadmap's texts; the citation was checked against SchurWeyl's statements at its open head, not against those works.

## Source issues

- none

## For the human reviewers

- none
