# Review of BianchiModularForms (pull request #3391 at 344f8b7)

**Verdict:** accepted

**Summary.** Accepted: the folder has not changed since the head the previous review accepted (`673e3d9`), and its one change against `main` is still the repaired link to the archived global-number-fields roadmap in the supplier contracts (README line 2478). This round read the pull request's title and description against the head: everything they say about this folder holds, and the diffstat, the count of repaired links and the list of changed `Suggested.lean` files are right. No findings; one small correction (the description's opening sentence omits one edit that its own table describes) and no format notes; nothing is left for a human to decide.

## C01 — The description's opening list of edits not tied to one finding omits the reworded Gorenstein credit in `AbelianVarietiesOverFiniteFields`

A reader who relies on the first paragraph to know which edits go beyond a numbered finding would miss one. The sentence reads "Each edit is traceable to one finding number, except six heading anchors noted under S7, the edits made beside the repaired links in `ArtinRepresentations` and `ArithmeticStatisticsPartV`, also noted under S7, and one comment line of `ExpanderGraphs/Suggested.lean`." The diff against `main` also rewords the bullet that carries the repaired link in `AbelianVarietiesOverFiniteFields/README.md` ("`O.IsGorenstein` with the trace-dual criterion" becomes the Gorenstein orders of that layer, defined in Tau Ceti by invertibility of the trace dual), which is more than the link repair of S7; the S7 row of the table says so itself.

The smallest change: add `AbelianVarietiesOverFiniteFields` to that sentence, "the edits made beside the repaired links in `AbelianVarietiesOverFiniteFields`, `ArtinRepresentations` and `ArithmeticStatisticsPartV`".

## Previous findings

- none: the previous report (of `673e3d9`) had no findings, small corrections or format notes.

<details><summary>What was checked</summary>

- Incremental re-review of 0 changed lines since `673e3d9`: `git diff 673e3d9 HEAD` touches eleven files, none in this folder.
- The title and description, against the head and the diff from `main` (merge base `e4921d5`): "18 roadmap READMEs" (18 READMEs changed), "20 files, 94 insertions, 69 deletions" (the diffstat gives exactly that), "changes two `Suggested.lean` files" (`LinearFormsInLogarithms`, `ExpanderGraphs`), "no `STATUS.md`/`PROGRESS.md`, nothing under `umbrellas/` or `.github/`" (0 such files), S7 "all 20" with the per-folder counts 3, 1, 1, 3, 1, 1, 1, 9 (counted in the diff: the same), "`BianchiModularForms` (1)" (line 2478), "does not add, remove or restate any target" (this folder: 0 headings and 0 Lean declarations changed). The text says the pull request revises roadmaps on `main`, and it names no removed section, headline or supplier for this folder because there is none.
- Automatic checks: all passed on this head. The check that every supplier this roadmap names is on `main` or earlier in the merge order (so that nothing it consumes is planned after it, and no two roadmaps supply each other) was rerun: 42 roadmaps, 354 edges, 0 problems, with no upward edge, no cycle and no move of this roadmap in the order. `lake env lean` on `Suggested.lean`: exit 0, two `declaration uses sorry` warnings (lines 140 and 160), nothing else.
- The pull request changes nothing outside the 18 roadmap folders it names as its own.
- The seeded sample: none of its fifteen targets falls in a changed passage; no source locator was re-read. The README flags no locator as unverified.

</details>

## Verified sound

| Statement | Instances tried and values on each side | Result |
|---|---|---|
| Line 2478, the link `../../Completed/GlobalNumberFields/README.md` (the folder's one change against `main`) | Resolves to `Completed/GlobalNumberFields/README.md`, present at head; every other relative link of the README also has its target (0 missing). | Sound |
| Same bullet, "(Layers 2 and 9)" | Archived README: Layer 2 at line 279 (moduli and ray class carriers), Layer 9 at line 508 (Hecke and ray class characters); `rayClassQuotient` is Layer 7 (line 459), given no layer in the bullet. | Sound |
| Cited `HeckeCharacter.isFiniteOrder_iff_exists_rayClassCharacter` | K = ℚ, χ the idelic character of the quadratic character mod 4: order 2; factors through the ray class group of (4)∞ ≅ (ℤ/4)^×, order 2: both sides true. χ = ‖·‖^{it}, t ≠ 0: infinite order, nontrivial on ℝ_{>0}: both false. | Holds |

The rows for the untouched statements (the two headline theorems of `Suggested.lean`, `ker_rayClassQuotient`) stand as in the previous review, of `673e3d9`.

- Library declarations opened at the pin: 3 (`rayClassQuotient`, `Ideles/Ray/ClassQuotient.lean:214`; `ker_rayClassQuotient`, `:316`; `isFiniteOrder_iff_exists_rayClassCharacter`, `HeckeCharacter/FiniteOrder.lean:81`).
- Cross-roadmap citations resolved: GlobalNumberFields Layers 2, 7 and 9 as headings of the archived README; the citation resolver lists no unresolved cross-roadmap citation.
- Source locators checked against the text: 0 (no sourced statement changed).
- Merge base against head: 10 layers at both, none removed, retitled or added; 0 headings and 0 Lean declarations changed.
- Elaborated signatures: unchanged; both theorems carry `[IsTotallyComplex K]` and `Fact (finrank ℚ K = 2)` explicitly. The four definitions whose elaborated types lack `[NumberField K]` (`cusps`, `cuspidalHom`, `cuspidalH1`, `sl2Image`) are stated for a field `K` and a subgroup of `GL₂(K)` and need no such hypothesis.
- Description sentences checked against the diff: 8, one incomplete (C01).

Overlap check: read HilbertModularForms, MaassForms and EllipticCurvePeriodsAndModularParametrizations (main), SiegelModularForms, AutomorphicLFunctionsAndLocalFactors, CongruenceSpectralGap and QuasiRiemannHypothesis (open), as the previous review did; the folder is unchanged and no open pull request changes it or drops an id it cites; nothing shared.

Source independence: changed passages only; 1 passage compared with 0 sources (a relative link path, which the cited folder forces), none shared. The arrangement was not compared (no layer added, removed or reordered).

Research link: the roadmap builds the weight-two Bianchi forms, Hecke theory and `L`-functions used by the imaginary-quadratic elliptic-curve modularity work, and states Cremona's (1984) and Vogtmann's (1985) results on cuspidal cohomology of Bianchi groups; README Summary and References.

## Not verifiable

- Swan 1971 (Adv. Math. 6): recorded `uncertified` and cited by locator; no changed passage cites it.

## Source issues

- none

## For the human reviewers

- none
