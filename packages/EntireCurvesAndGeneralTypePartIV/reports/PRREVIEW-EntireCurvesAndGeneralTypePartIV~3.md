# Review of EntireCurvesAndGeneralTypePartIV (pull request #7268 at ff3562b)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 6 lines changed since 16a381c finds no finding. The three changed passages (the Summary sentence on Lang's conjecture, the last sentence of the Remark after Theorem A, the Dem20 reference entry) agree with Demailly's survey at 4.5–4.8 and repair the previous small correction; the pull request's title and description agree with this head. The earlier finding that the base roadmap EntireCurvesAndGeneralType is not in the repository is deferred and still stands; it is settled outside this folder. There are no small corrections and no format notes. One licence question is left for the human reviewers.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — not repaired: deferred (D01)
- C01 (the Remark did not say that the implication is open in the literature) — repaired: the Remark of 21.2 (line 387) now ends "its Remark 4.8 derives it from the General Type Conjecture 4.6, whose direction from measure hyperbolicity to general type the paragraph before 4.6 records as known only for surfaces"; the Summary (line 12) and the Dem20 entry (line 500) say the same. The repair introduces no new problem.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 21.2 Remark, added sentence | Dem20 4.5, 4.6, 4.8, Prop. 2.4, the paragraph before 4.6 | 4.8 gets "only if" of 4.7 from 4.6 plus 2.4 (Dem20 lines 987–994); converse of 4.5 "known for surfaces" only (lines 976–977); measure hyperbolic = e_n degenerate on a proper subvariety (line 979) | true as written | none |
| Summary, changed sentence (line 12) | same locators; 4.6 attributed to Green–Griffiths | Dem20 line 978 heads 4.6 "Green-Griffiths [GrGr80]"; "only from" matches 4.8, which gives no other derivation | true | none |
| 21.2 Theorem A over ℂ, as the Remark reads it | ℙ¹; elliptic curve; abelian surface; genus 2; surfaces | (1, z) and σ³(℘, ℘′, 1) entire, not general type; ℂ → torus nonconstant, κ = 0; genus 2 hyperbolic, κ = 1; n = 2 is the case Dem20 records as known | consistent with the Remark | none |
| References, Dem20 entry | locators §0, 4.6, 4.7, 4.8 | Brody at Dem20 line 59; 4.6 line 978; 4.7 line 985; 4.8 line 987; arXiv:1801.04765v2 on the file's first page | locators resolve | none |

The rows for the untouched statements stand as in the previous review, of 16a381c.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 21.2 Remark | EntireCurvesAndGeneralType §1.2 (Remark), §§1.4(g), 1.5(h) | not in the repository (neither on main nor an open pull request) | citation unchanged by this diff; as recorded in the review of 16a381c | D01 |

- Source locators: 5 checked against the text of Dem20 (§0, 4.5 with the paragraph after it, 4.6, 4.7, 4.8), all as the README gives them; the added sentence uses no AAC26 locator.
- Library declarations: none touched by the diff; none reopened.
- Cross-roadmap citations: the diff adds none. EntireCurvesAndGeneralTypePartII and EntireCurvesAndGeneralTypePartIII are still open roadmap pull requests and precede this roadmap in the merge order; EntireCurvesAndGeneralType is still neither on main, nor open, nor in the merge order (D01).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 46 roadmaps, 153 edges, 0 problem(s)`; it does not see the edge to EntireCurvesAndGeneralType (D01).
- Elaboration of `TauCetiRoadmap/EntireCurvesAndGeneralTypePartIV/Suggested.lean`: four `declaration uses sorry` warnings (lines 204, 233, 248, 257) and nothing else; the file is unchanged since 16a381c.
- The pull request's text, read against this head: it says that the pull request adds the roadmap (three files; `metadata.toml` has `topic = "math.CV"`, `core = true`), names the four headline theorems as (59), 21.1, Theorem A and Theorem B, names the missing base as a prerequisite with Parts II (§§8.2, 8.3, 8.4, 11.2) and III (§§12.1, 12.6, 16.1, 16.6) as open suppliers, and its last sentence on the Remark matches the sentence this head adds. BallQuotientsAndComplexHyperbolicLattices and GeometricFreyMazur are on main and appear only in the boundary paragraphs; the consumers named match the Downstream consumers section. Nothing to correct.
- No change outside the folder.

Overlap check: read EntireCurvesAndGeneralTypePartII, EntireCurvesAndGeneralTypePartIII, BlochLandauAndSchottky, ComplexHessianEquations, SingularHermitianMetricsAndL2Methods (as in the review of 16a381c; the diff adds no object); the only shared objects are those of Parts II and III, which own them and are cited here.

Source independence: changed passages only: 3 passages compared with 1 source (Dem20 at 4.5–4.8), none shared beyond the name "General Type Conjecture" and three consecutive words; largest share AAC26 (18 of 20 locators at 16a381c; the diff adds Dem20 locators only: 4.6, 4.8 and the paragraph before 4.6); the arrangement was not compared again (no layer added, removed or reordered).

Research link: Theorem A over ℂ is the implication from hyperbolicity to general type in Lang's conjecture (Demailly 2020, 4.7), which that survey derives only from the General Type Conjecture of Green–Griffiths; AAC26 (Alpöge–Anonymous–Claude, 2026) uses it with Bombieri–Lang for finiteness of rational points. Rests on Dem20 and AAC26 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics, personal-mathematics and importance tests by source: (59), 21.1 and Theorems A and B are steps 59, 83, 84, 85 of project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd). Field: mathematics (complex and birational geometry). No author match. Lowest rung: pinned Mathlib and Tau Ceti.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: in `TauCetiRoadmap/EntireCurvesAndGeneralTypePartIV/Suggested.lean`, `Cone` (fields `eqn`, `smooth`), `Cone.pts`, `HasNoEntireCurve`, `IsClosedHomogeneous` and `HasChain` have the bodies of AAC26's HyperbolicCones/Cone.lean, Brody.lean and Chain.lean; the README states Apache-2.0 for that repository.
