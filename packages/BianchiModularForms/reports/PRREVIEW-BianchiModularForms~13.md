# Review of BianchiModularForms (pull request #3391 at 30bbd1b)

**Verdict:** accepted

**Summary.** Accepted: the folder has not changed since the head the previous review accepted (`344f8b7`), and its one change against `main` is still the repaired link to the archived global-number-fields roadmap in the supplier contracts (README line 2478). This round read the pull request's title and description as they stand now against the head: the sentences about this folder hold, the file counts and the list of changed `Suggested.lean` files are right, and the omission the previous review reported is repaired. No findings, no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

- C01 (small correction; the previous report had no findings) — repaired: the opening sentence now reads "the edits made beside the repaired links in `AbelianVarietiesOverFiniteFields`, `ArtinRepresentations`, `ArithmeticStatisticsPartV`, `SatoTateGroups` and `StableHomotopyKTheory`, also noted under S7".

<details><summary>What was checked</summary>

- Incremental re-review of 0 changed lines since `344f8b7`: `git diff 344f8b7 HEAD` touches nine files, none in this folder.
- The title and description, against the head and the diff from `main` (merge base `e4921d5`): "18 roadmap READMEs" (18 READMEs changed); "the diff (21 files)" (the diffstat gives 21 files); "changes three `Suggested.lean` files" (`LinearFormsInLogarithms`, `ExpanderGraphs`, `LocalVariationalFieldTheory`, and no other); "no `STATUS.md`/`PROGRESS.md`, nothing under `umbrellas/` or `.github/`" (0 such files); S7 "all 20" with the per-folder counts 3, 1, 1, 3, 1, 1, 1, 9 (counted in the diff: the same); "`BianchiModularForms` (1)" (line 2478); "nine heading anchors" (nine links of `LocalVariationalFieldTheory` repointed to layer headings); "removes one section that is not a layer" (the only `##` heading the diff removes is "Downstream consumers" of `LinearFormsInLogarithms`); the two real-field theorems dropped from `LocalVariationalFieldTheory/Suggested.lean` (the two `theorem` lines removed are those, and both Tau Ceti names stand in its docstring). The text says the pull request revises roadmaps on `main`; for this folder it names no removed section, headline or supplier because there is none (0 headings and 0 Lean declarations changed). The description's quote is cut inside "Left for a human decision" (item S4); what follows was not read.
- Automatic checks: all passed on this head. The check that every supplier this roadmap names is on `main` or earlier in the merge order was rerun: it read 22 roadmaps and 104 edges and reported 0 problems, with no upward edge, no cycle and no move. `lake env lean` on `Suggested.lean`: exit 0, two `declaration uses sorry` warnings (lines 140 and 160), nothing else.
- The pull request changes nothing outside the 18 roadmap folders it names as its own.
- The seeded sample: none of its fifteen targets falls in a changed passage; no source locator was re-read. The README flags no locator as unverified.

</details>

## Verified sound

| Statement | Instances tried and values on each side | Result |
|---|---|---|
| Line 2478, the link `../../Completed/GlobalNumberFields/README.md` (the folder's one change against `main`) | Resolves to `Completed/GlobalNumberFields/README.md`, present at head. | Sound |
| Same bullet, "(Layers 2 and 9)" | Archived README: Layer 2 at line 279 (moduli and ray class carriers), Layer 9 at line 508 (Hecke and ray class characters); `rayClassQuotient` is Layer 7 (line 459), given no layer in the bullet. | Sound |
| Cited `HeckeCharacter.isFiniteOrder_iff_exists_rayClassCharacter` | K = ℚ, χ from the quadratic character mod 4: order 2, and factors through the ray class group of (4)∞ ≅ (ℤ/4)^×: both sides true. χ = ‖·‖^{it}, t ≠ 0: infinite order, nontrivial on ℝ_{>0}: both false. | Holds |

The rows for the untouched statements (the two headline theorems of `Suggested.lean`, `ker_rayClassQuotient`) stand as in the previous review, of `344f8b7`.

- Library declarations opened at the pin: 3 (`rayClassQuotient` and `ker_rayClassQuotient` in `NumberTheory/NumberField/Global/Ideles/Ray/ClassQuotient.lean`; `isFiniteOrder_iff_exists_rayClassCharacter` in `NumberTheory/NumberField/Global/HeckeCharacter/FiniteOrder.lean`).
- Cross-roadmap citations resolved: GlobalNumberFields Layers 2, 7 and 9 as headings of the archived README; the citation resolver lists no unresolved cross-roadmap citation (its eight unresolved names are database knowl identifiers such as `mf.bianchi.weight2`, not Lean names).
- Source locators checked against the text: 0 (no sourced statement changed).
- Merge base against head: 10 layers at both, none removed, retitled or added; 0 headings and 0 Lean declarations changed.
- Elaborated signatures: unchanged since `344f8b7`; the four definitions whose elaborated types lack `[NumberField K]` (`cusps`, `cuspidalHom`, `cuspidalH1`, `sl2Image`) are stated for a field `K` and a subgroup of `GL₂(K)` and need no such hypothesis.
- Description sentences checked against the diff: 11, none wrong.

Overlap check: read HilbertModularForms, MaassForms and EllipticCurvePeriodsAndModularParametrizations (main), AutomorphicLFunctionsAndLocalFactors, AutomorphicFormsOnReductiveGroups, CongruenceSpectralGap and QuasiRiemannHypothesis (open), as the previous reviews did; the folder is unchanged and no open pull request changes it or drops an id it cites; nothing shared.

Source independence: changed passages only; 1 passage compared with 0 sources (a relative link path, which the cited folder forces), none shared. The arrangement was not compared (no layer added, removed or reordered).

Research link: the roadmap builds the weight-two Bianchi forms, Hecke theory and `L`-functions used by the imaginary-quadratic elliptic-curve modularity work, and states Cremona's (1984) and Vogtmann's (1985) results on cuspidal cohomology of Bianchi groups; README Summary and References.

## Not verifiable

- Swan 1971 (Adv. Math. 6): recorded `uncertified` and cited by locator; no changed passage cites it.

## Source issues

- none

## For the human reviewers

- none
