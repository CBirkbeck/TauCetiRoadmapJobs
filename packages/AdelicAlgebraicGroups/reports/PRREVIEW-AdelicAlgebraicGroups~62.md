# Review of AdelicAlgebraicGroups (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review: since `bdfdddf` this folder has not changed by a single line, and the commits since then touch six other folders without changing any line that names this roadmap. The title and the description were read as they stand now against this head: every sentence about this roadmap agrees with it, including the file count, which now reads 51 README files and twelve Lean files. There are no findings, no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

- none: the review of `bdfdddf` raised no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.1 Check, cited by the description's sentence on admissible `K`: `K_∞ = n(x) O(2) n(−x)` is not admissible | `n(−x) diag(a, b) n(x)` multiplied out; `x ≠ 0` | `[[a, x(a − b)], [0, b]]`; orthogonal forces `x(a − b) = 0` and `a² = b² = 1`, so `a = b = ±1`; intersection `{±I}`, order 2, against `{diag(±1, ±1)}`, order 4 | true; the archimedean condition excludes it | none |
| §2.9 Check, cited by the description for GanGrossPrasadUnitaryGroups: `U(1)` at an inert place, `q_v = 2` | `#U(1)(𝔽₂)`, `L_v(1, η)` with `η(ϖ) = −1`, and `ζ_v(1)` as the wrong factor | `3/2 = 1 + 1/2 = L_v(1, η)^{−1}`; `ζ_v(1)^{−1} = 1/2 ≠ 3/2` | true | none |
| The folder's change since `bdfdddf` | diff of the folder; diff of the whole head | folder: 0 lines; whole head: 10 files, 131 insertions, 235 deletions, 0 changed lines naming this roadmap | no statement changed | none |
| Folder against the merge base `72435ad` | diff against `main` | `README.md` 330 insertions, 3 deletions; headings 4 added (§2.8, §2.9, §3.9, §4.15), 0 removed; Lean declarations 0 changed | as at `bdfdddf` | none |
| Description: "two are changed: the definition of an admissible maximal compact subgroup in AdelicAlgebraicGroups §3.1 gains a condition at the archimedean places" | the 3 removed lines of the README | 1 in the §3.1 definition (fixed points of a Cartan involution stabilising `S_0(F_v)`); 2 in lists (Layer 4 dependencies, Mathlib contract: Pontryagin duals for §4.15) | agrees: one statement changed, two list entries | none |
| Description: "stabilising the maximal split torus whose centraliser is `M_0`" | §3.1 definition of the minimal parabolic data | `M_0` is the centraliser of the maximal `F`-split torus `S_0`; the involution stabilises `S_0(F_v)` | agrees | none |
| Description: "51 README files and twelve Lean files" | file list against the merge base | 51 + 12 = 63 files, 0 outside the roadmap folders | agrees | none |
| Description: #3027 "inserts a §2.6 at the end of Layer 2 … the only conflict of an open pull request with this head in that README" | trial merges with #3027 (`bc61eb1`), #5417 (`0cf3975`) and `main` (`dfd280e`) | #3027: 1 conflict block in this README, `### 2.8`/`### 2.9` against `### 2.6`; #5417: 0; `main`: 0, and `main` has not changed the folder since the merge base | agrees; order stated | none |
| Description: list entry "AdelicAlgebraicGroups: §2.8, §2.9, §3.9, §4.15" and the consumers named for them | added lines of the consumers' READMEs naming this roadmap | AutomorphicSpectralTheoryPartII: §3.9 and §4.15; GanGrossPrasadUnitaryGroups: §2.9 (15 lines); BorelRegulators: §2.8; SelmerIwasawaCohomologyPartII: 0 mentions of this roadmap | agrees | none |
| Title and body: 154 closed declarations | the description's own breakdown | 129 citations + 25 statements of the consumer = 154 | title and body agree with each other | none |

The rows for the roadmap's own statements stand as in the previous review, of `bdfdddf`: the diff since then changes none.

- No section of the README changed, so no supplier citation was added or altered and the table of supplier citations has no row this round.
- Source locators checked against the text: 0 this round (the seeded sample falls in no changed passage). Library declarations opened at the pin: 0; the pins are unchanged since `bdfdddf`.
- Cross-roadmap citations resolved: the 15 mentions of this roadmap in the description, each against the README of the folder it names at this head.
- Record: against `main` no layer is removed or retitled, no heading is removed, and `Suggested.lean` is `main`'s.
- Automatic checks at this head: every check of the worker passed. Dependency check: `depcheck: 26 roadmaps, 114 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error.
- The description was read in full at the live head of the pull request, which is this head.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; nothing shared (as at `bdfdddf`; no id this README cites is dropped by an open pull request, and this one drops none).

Source independence: 0 passages compared with 0 sources (changed passages only: the README and the Lean file have no changed passage since `bdfdddf`), none shared; largest share [Borel], 51 of about 300 locators; arrangement not compared, as the change adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel–Harish-Chandra as in Arthur (2005), §8; unit 3.9 states the parabolic-quotient estimates of Beuzart-Plessis–Chaudouard–Zydor (2022), §2.4, and unit 2.9 their measures of §2.3, used by GanGrossPrasadUnitaryGroups; 2.8 feeds BorelRegulators. Rests on the README, the consumers' READMEs, Arthur §8 and BPCZ §§2.3–2.4.

## Not verifiable

- The sentences of the description about the other roadmap folders of the pull request, and its counts over the whole pull request (154 declarations beyond their own breakdown, 106 units, 27 suppliers, 28 consumers), were not checked here: each folder has a review of its own.
- The five declarations of `Suggested.lean` that may have lost a section binder were not compared with the README: the file is `main`'s and the pull request does not touch it.

## Source issues

- none

## For the human reviewers

- none
