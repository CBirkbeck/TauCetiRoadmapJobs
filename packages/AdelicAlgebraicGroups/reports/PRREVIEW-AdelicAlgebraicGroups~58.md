# Review of AdelicAlgebraicGroups (pull request #4856 at 7ca2867)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `1dbdbda`, whose review accepted it with no remark, so this round reads the pull request's title and description against this head. Every sentence of the description that concerns AdelicAlgebraicGroups agrees with the head: the four new units §2.8, §2.9, §3.9 and §4.15, the archimedean condition added to the definition of an admissible maximal compact subgroup in §3.1, the entries added to the roadmap's own lists, and the conflict with #3027 at the end of Layer 2. There are no findings, no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

- none: the review of `1dbdbda` raised no finding, no small correction and no format note, and the folder is unchanged since.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: "the definition of an admissible maximal compact subgroup in AdelicAlgebraicGroups §3.1 gains a condition at the archimedean places" | diff of §3.1 against `main` | one sentence replaced: "a maximal compact subgroup" becomes "fixed points of a Cartan involution … that stabilises `S_0(F_v)`"; `S_0` is the maximal `F`-split torus with centraliser `M_0` | agrees | none |
| §3.1 Check that separates the new condition (which the description's sentence describes) | `GL_2/ℚ`, `K_∞ = n(x) O(2) n(−x)`, `x ≠ 0` | `n(−x) diag(a,b) n(x) = [[a, x(a−b)], [0, b]]`; orthogonal and upper triangular forces `x(a−b) = 0`, `a = b = ±1`; intersection `{±I}` against `{diag(±1,±1)}` of order 4 | true and discriminating | none |
| Description: "then `K ∩ M_R(𝔸)` is admissible in `M_R(𝔸)` for each standard parabolic `R`" | §3.1 at this head; `GL_2`, `R = P_0`, `K_∞ = O(2)` | §3.1 states it for every standard `P`; `O(2) ∩ M_0(ℝ) = {diag(±1,±1)}`, the maximal compact subgroup of `(ℝ^×)²` | agrees | none |
| Description: table entry "AdelicAlgebraicGroups: §2.8, §2.9, §3.9, §4.15" | headings added against `main` | 4 added (2.8, 2.9, 3.9, 4.15), 0 removed; Layer ids unchanged (6 layers on both sides) | agrees | none |
| Description: nine contracts of AutomorphicSpectralTheoryPartII, five of them citing §3.9 and §4.15 | labels removed from that README by the pull request | 9 labels removed: 4 cite §3.9, 1 cites §4.15, 4 cite AutomorphicFormsOnReductiveGroups; `4 + 1 + 4 = 9` | agrees | none |
| §2.8 as BorelRegulators §3.5 uses it (consumer row of this README) | index-three subgroup of `SL₂(ℤ₂)`, `ω = 2ω_std` | `#SL₂(𝔽₂)/2³ = 6/8`; `|2|₂ · 6/8 = 3/8`; `(3/8)/3 = 1/8 ∈ ℤ[1/2]`, positive | consistent with §2.8 | none |
| Description: "AdelicAlgebraicGroups is no longer a supplier" of SelmerIwasawaCohomologyPartII | both READMEs at this head | 0 mentions of AdelicAlgebraicGroups in that README; 0 mentions of that roadmap in this one | agrees | none |
| Description: Layer 2 "states no such theorem" (extension of characters from closed subgroups) | search of Layer 2, §§2.1–2.9 | 0 statements extending a continuous character from a closed subgroup | agrees | none |
| Description: "51 README files and eight Lean files"; conflict with #3027 only | file list of the pull request against `main`; open heads | 51 READMEs, 8 Lean files, 59 files, none outside the roadmap folders; #3027 conflicts in this README, #5417 merges cleanly | agrees | none |

The rows for the roadmap's statements stand as in the previous review, of `1dbdbda`: the diff since then changes none.

- No section of the folder changed, so no supplier citation was added or altered; the table of citations of the previous review stands. The consumer rows this pull request added were resolved again: AutomorphicSpectralTheoryPartII §§2.1–2.4 cite §3.9 and its Layer 4 cites §4.15; GanGrossPrasadUnitaryGroups cites §2.9 on 15 lines; BorelRegulators §3.5 cites §2.8.
- Source locators checked against the text: 0 this round (the seeded sample falls in no changed passage).
- Library declarations opened at the pin: 0 this round.
- Cross-roadmap citations resolved: 4 (the consumer citations above and the absence of the SelmerIwasawaCohomologyPartII edge).
- Record: against `main` the folder has 4 headings added and none removed, no layer removed or retitled, and `Suggested.lean` is `main`'s.
- Automatic checks at this head: every check passed. Dependency check: `depcheck: 29 roadmaps, 126 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error.
- No file outside the pull request's roadmap folders is changed.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; nothing shared. #3027 conflicts with this head in this README at the end of Layer 2, which the description states with the order of the rebase; #5417 merges cleanly.

Source independence: 0 passages compared with 0 sources (changed passages only: the folder has no changed passage since `1dbdbda`), none shared; largest share [Borel], 51 of about 300 locators; arrangement not compared, as the change adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel–Harish-Chandra as in Arthur (2005), §8; unit 3.9 states the parabolic-quotient estimates of Beuzart-Plessis–Chaudouard–Zydor (2022), §2.4, and unit 2.9 their measures of §2.3, used by GanGrossPrasadUnitaryGroups; 2.8 feeds BorelRegulators. Rests on the README, the consumers' READMEs, Arthur §8 and BPCZ §§2.3–2.4.

## Not verifiable

- The sentences of the description about the other roadmap folders of the pull request, and its counts over the whole pull request (149 declarations, 106 units, 27 suppliers), were not checked here: each folder has a review of its own.
- That #3027 numbers its insertion at the end of Layer 2 as §2.6 was not read at that head; the conflict itself was confirmed.
- The five declarations of `Suggested.lean` that may have lost a section binder were not compared with the README: the file is `main`'s and the pull request does not touch it.

## Source issues

- none

## For the human reviewers

- none
