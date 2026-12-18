# Review of AdelicAlgebraicGroups (pull request #4856 at e8feaff)
**Verdict:** accepted

**Summary.** An incremental re-review: since `05a3627` this folder has not changed by a single line, so this round reads the pull request's title and description, as they stand now, against this head. Every sentence about this roadmap agrees with it: the four new sections, the changed definition in §3.1, the consumers named for them, the one conflict with #3027 and its stated order, and the counts in the title and the body (183 declarations; 51 README files and fifteen Lean files). There are no findings, no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

- none: the review of `05a3627` raised no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.1, admissible `K` and its Check, cited by the description ("each archimedean factor be the fixed points of a Cartan involution stabilising the maximal split torus"; "`K ∩ M_R(𝔸)` is admissible") | `GL₂(ℝ)`, `M_0` diagonal: `K = O(2)` and `K = n(x) O(2) n(−x)`, `x ≠ 0` | `O(2) ∩ M_0 = {diag(±1, ±1)}`, order 4, maximal compact in `(ℝ^×)²`; conjugate: `n(−x) diag(a, b) n(x) = [[a, x(a − b)], [0, b]]` orthogonal only for `a = b = ±1`, order 2 | true; the archimedean condition is what makes the Levi intersection maximal | none |
| §2.8 Check, the unit BorelRegulators cites: mass of `1 + pⁿℤ_p` for `dT/T` | `p` general, `n ≥ 1`; `p = 2`, `n = 1` | `(1 − 1/p) / ((p − 1)p^{n−1}) = p^{−n}`; `p = 2, n = 1`: `1 + 2ℤ₂ = ℤ₂^×`, `1/2` on both sides; `p·dT/T`: `p^{−n−1}` | true, in `ℤ[1/p]` | none |
| §2.9 Check, cited by the description for GanGrossPrasadUnitaryGroups: `U(1)` at an inert place, `q_v = 2` | `#U(1)(𝔽₂) / q`, `L_v(1, η)^{−1}` with `η(ϖ) = −1`, `ζ_v(1)^{−1}` | `3/2 = 1 + 1/2`; `ζ_v(1)^{−1} = 1/2 ≠ 3/2` | true | none |
| The folder's change since `05a3627` | diff of the folder | 0 insertions, 0 deletions | no statement changed | none |
| Folder against the merge base `5cf9e1b` | diff against `main` | `README.md` 330 insertions, 3 deletions; headings added §2.8, §2.9, §3.9, §4.15, removed 0; layers removed or retitled 0; Lean declarations changed 0 | as the description's "New units" entry says | none |
| Description: "two are changed: the definition of an admissible maximal compact subgroup in AdelicAlgebraicGroups §3.1 gains a condition at the archimedean places" | the 3 removed lines of the README | 1 in the §3.1 definition; 2 in lists (Layer 4 dependencies; Mathlib contract) | agrees | none |
| Title "Close 183" and the body's counts | the body's own breakdown | 136 citations + 47 statements of the consumer = 183; 107 + 29 = 136 | title and body agree with each other | none |
| Description: "51 README files and fifteen Lean files" | file list against the merge base | 51 `README.md`, 15 `Suggested.lean`, 0 other files, 0 outside the 51 roadmap folders | agrees | none |
| Description: #3027 "inserts a §2.6 at the end of Layer 2, where this one inserts §§2.8–2.9: the only conflict of an open pull request with this head in that README" | trial merges with #3027 (`5181fd7`), #6701 (`e1411a3`), #7167 (`01b395a`), #5417 (`fc54031`), `main` (`1089c02`) | #3027: 1 conflict block in this README, `### 2.8`/`### 2.9` against `### 2.6`; #6701, #7167, #5417: 0 in this folder; `main`: 0 | agrees; order stated ("#3027 is rebased on this one") | none |
| Description: consumers of the new units | added lines of the consumers' READMEs at this head | AutomorphicSpectralTheoryPartII: §§3.9 and 4.15 (14 lines); GanGrossPrasadUnitaryGroups: §2.9 (15 lines); BorelRegulators: §2.8; SelmerIwasawaCohomologyPartII: 0 mentions of this roadmap, its supplier subsection removed | agrees, including "no longer a supplier of that roadmap" | none |
| Description: EndoscopicTransferAndUnitaryTraceComparison no longer cites §§2.1 and 2.4 for extending characters ("neither of which extends characters") | §§2.1–2.5 of this README searched for an extension theorem for characters | none stated; §2.1 is characters, logarithms and the split centre, §2.4 gauge forms | agrees | none |

The rows for the roadmap's own statements stand as in the previous review, of `05a3627`: the diff since then changes none.

- No section of the README changed, so no supplier citation was added or altered and the table of supplier citations has no row this round.
- Source locators checked against the text: 0 this round (the seeded sample falls in no changed passage); the venue and printed page range of [BPCZ] were read from the publisher's file for the `Scope:` line.
- Library declarations opened at the pin: 0; the pins are unchanged since `05a3627`.
- Cross-roadmap citations resolved: the 14 mentions of this roadmap in the description, each against the README of the folder it names at this head.
- Record: against `main` no layer is removed or retitled, no heading is removed, and `Suggested.lean` is `main`'s.
- Automatic checks at this head: every check of the worker passed. Dependency check: `depcheck: 42 roadmaps, 140 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error.
- The description was read in full at the live head of the pull request, which is this head.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; nothing shared (as at `05a3627`; no id this README cites is dropped by an open pull request, and this one drops none).

Source independence: 0 passages compared with 0 sources (changed passages only: the README and the Lean file have no changed passage since `05a3627`), none shared; largest share [Borel], 51 of about 300 locators; arrangement not compared, as the change adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel–Harish-Chandra as in Arthur (2005), §8; unit 3.9 states the parabolic-quotient estimates of Beuzart-Plessis–Chaudouard–Zydor (2022), §2.4, and unit 2.9 their measures of §2.3, used by GanGrossPrasadUnitaryGroups; 2.8 feeds BorelRegulators. Rests on the README, the consumers' READMEs, Arthur §8 and BPCZ §§2.3–2.4.

Scope: mainstream mathematics — the additions §§3.9 and 2.9 are stated in Beuzart-Plessis–Chaudouard–Zydor, Publ. Math. IHÉS 135 (2022), read in the publisher's file; §§2.8 and 4.15, without locator, are derived from §§2.1, 2.4, 3.1, 3.4 and close contracts consumers declare on main. No cited work is the author's.

## Not verifiable

- The sentences of the description about the other roadmap folders of the pull request, and its counts over the whole pull request beyond their own arithmetic (183 declarations, 106 units, 27 suppliers, 28 consumers), were not checked here: each folder has a review of its own.
- No refereed locator was looked up for §§2.8 and 4.15, which cite none; their routes rest on sections of this roadmap, and earlier reviews read them.
- The five declarations of `Suggested.lean` that may have lost a section binder were not compared with the README: the file is `main`'s and the pull request does not touch it.

## Source issues

- none

## For the human reviewers

- none
