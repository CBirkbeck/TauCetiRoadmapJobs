# Review of RealisationOfMatrixRankFunctionals (pull request #7014 at e4af498)

**Verdict:** accepted

**Summary.** Possibly out of scope: every headline realisation theorem rests on AAC26, a machine-written, unrefereed Lean repository; only the one-label case meets refereed literature. Accepted with no findings: this is an incremental re-review of the two locator lines changed since 25af71a, and of the title and description. Both small corrections of the previous review are repaired, the locators of 7.6 and 9.2 now name the files that state each claim, and the description agrees with the head. One format note is carried over; it does not block. Scope and the licence of three structures that match the source field by field are left to the human reviewers.

## N01 — At R = ℤ the existentially bound module structure of the realisation theorems is not the canonical one

Carried from the previous review; the text is unchanged. The Downstream consumers use 9.4 at R = ℤ. A consequence of `IsShiftPreorderFunctional.exists_rel_colSpan_eq` written with the result type `∃ (W : Type) (_ : AddCommGroup W) (_ : Module ℤ W) …` fails to elaborate as soon as it mentions `Submodule.pi`: Lean finds `AddCommGroup.toIntModule` where the bound instance is expected. The same statement over a general `R` elaborates. No statement changes; a line in the Conventions saying that consumers at ℤ should keep `R` general, or transport along the uniqueness of ℤ-module structures, would spare them the search.

## Previous findings

The previous review had no findings (R); its small corrections and its format note are accounted for here.

- C01 — repaired: 7.6 (line 815) now reads "TFR/TagPreorder.lean, for tags, the exponential shift law and N′; TFR/Reindex.lean, for the shift law of N′"; 9.2 (line 1031) credits the first two laws to the source and says "The last two laws are this roadmap's, by the route above". Both checked against the files (table below).
- C02 — repaired: the description now says "The realisation routes go through length functions, a universal module of a preorder, and the quotients, ultraproducts and completions …; words in distinguished subspaces, their normal forms and the read maps of interval systems are developed for the consumers."
- N01 — not repaired: no line on R = ℤ in the Conventions; carried above as a format note.

## Verified sound

| statement | instances tried | computed | other side (README, Lean or source) | result |
|---|---|---|---|---|
| 7.6, shift law of N′(b, a, m) = N(−a, −b, mᵀ) | raise column labels of N′ by u; raise row labels by u; point example N((d),(c),(1)) = e^(c−d) | −(a+u) = (−a) − u in the row slot of N: factor e^(−(−u)) = e^u; row raise: column slot lowered, e^(−u); N′((d),(c),(1)) = e^(c−d) | AAC26 Reindex.lean line 34: theorem, proved from the row law with −c and the column law; structure of the law at TagPreorder.lean line 101, N′ at line 79, tags at lines 28–38 | agrees; locator now right |
| 9.2, laws 1–2 (r ≥ 0, r(0, l) = 0, reindexing along f, equality for onto f) | κ′ empty in (r5); f onto with right inverse g | r(v·0) = 0 ≤ r(v, l); r(0, l) ≤ r(empty) = 0; (v_f)_g = v | AAC26 Below.lean lines 16, 20, 24, 35: the four theorems, same hypotheses (l′_j ≤ l_f(j); f surjective), over ℤ | agrees; "for the first two laws" is right |
| 9.2, laws 3–4 (equivalent labellings; o_φ′ ≤ o_φ for φ ≤ φ′) | T = ℝ, sh_ϑ(x) = x + ϑ, o = 0, φ = 1, φ′ = 2; q = identity both ways | o_φ = −φ: −2 ≤ −1; o_φ′ ≤ sh_(φ′−φ)(o_φ′) ≤ o_φ by (s4), (s2); identity label-increasing both ways gives two inequalities | neither Below.lean nor ShiftPreorder.lean (structures only, lines 19 on) states them; the README now says they are its own | agrees |

The rows for every other statement stand as in the previous review, of 25af71a.

The changed passages (the closing locator lines of 7.6 and 9.2) cite no other roadmap; their sections' *Needs:* lines name only 7.1, 7.2, 7.5 and 1.1, 9.1, so there is no supplier citation to tabulate for this change.

- Source locators checked against the text: 4 (AAC26 TagPreorder.lean, Reindex.lean, Below.lean, ShiftPreorder.lean at commit 91ea0fd), each claim of the two changed lines found in the file now named.
- Library declarations opened at the pin: none needed by the change.
- Cross-roadmap citations resolved: none in the changed passages; the list of citations found nowhere is empty, and the five Lean names it flags are this roadmap's own theorem names, declared in `Suggested.lean`.
- Title and description against the head: the folder is added (README, `Suggested.lean`, `metadata.toml`; 58 headings, 16 declarations), no file outside the folder changes, the one supplier still open is ContinuousRankLatticesAndFiltrations as stated; "additive on block-diagonal" is the equality of 6.2, derived from (diag) and (tri); no sentence contradicts the head and no change is left unstated.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, seven `sorry` warnings and nothing else.
- Dependency check: `depcheck: 40 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlaps: no other open pull request changes this roadmap, drops an id it cites, or adds the same id.

Overlap check: read ContinuousRankLatticesAndFiltrations and ContinuousRankLatticesAndFiltrationsPartII (both open; no roadmap on main and none by results is listed); nothing shared. ContinuousRankLatticesAndFiltrations owns systems, quotients, ultraproducts, completions and sub-quotients and places the realisation of labelled matrix rank functionals outside itself; Part II (cones of filtrations) is disjoint.

Source independence: changed passages only: 2 passages compared with 1 source (AAC26, Lean code without prose), none shared; largest share AAC26, 38 of 41 locator lines; no layer added, removed or reordered, so the arrangement stands as compared in the previous review: independent.

Research link: 6.4 identifies the one-label functionals with N((1)) = 1 with the Sylvester matrix rank functions of Malcolmson (Li 2021, Definition 2.2, Theorem 2.4), and 8.3 is compared with bivariant Sylvester module rank functions (Li 2021, Theorem 3.3). Rests on README 6.4 and 8.3 and on Li21 §§2–3 as read.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for the headlines. Field: ring theory, rank functions on matrices (mathematics). 6.6, 8.2, 8.3 and 9.4 are carried only by AAC26, a GitHub formalisation repository, machine-written and unrefereed; no refereed source found for labelled, two-sided or shift-preorder functionals (the roadmap's own terms). Only 6.4 meets Li, J. Lond. Math. Soc. (2) 103 (2021), 222–249, venue verified on the arXiv record of 1901.07158.

## Not verifiable

- Nothing in the changed passages. As in the previous review: AAC26 files outside its sample were not opened, and the published numbering of Li21 was not compared with arXiv v2, which the README says it uses.

## Source issues

- none

## For the human reviewers

- Scope: AAC26 (38 of 41 locator lines) is a machine-written, unrefereed Lean repository, and it alone carries the headlines 6.6, 8.2, 8.3 and 9.4; the consumers named are planned roadmaps. Li21 (refereed) covers only the one-label comparison of 6.4.
- Licence: `IsOneSidedFunctional`, `IsTwoSidedFunctional` and `IsShiftPreorderFunctional` agree field by field (renamed, over a general commutative ring) with three structures of AAC26: files PreorderMatrixRowFromRowsData.lean, TagPreorder.lean and ShiftPreorder.lean of repository AndrewVSutherland/alpoge-anon-claude at 91ea0fd.
- Licence: the manifest records AAC26 as Apache-2.0 and classes its copy as an author's page; the repository's licence file was not opened in this review.
