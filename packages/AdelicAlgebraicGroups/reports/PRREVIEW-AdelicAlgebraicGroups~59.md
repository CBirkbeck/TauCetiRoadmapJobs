# Review of AdelicAlgebraicGroups (pull request #4856 at 94f6fb5)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `7ca2867`, whose review accepted it with no remark, so this round reads the pull request's title and the whole description against this head. Every sentence that concerns AdelicAlgebraicGroups agrees with the head: the four new units §2.8, §2.9, §3.9 and §4.15, the archimedean condition added to the admissible maximal compact subgroup of §3.1, the entries added to the roadmap's own lists, and the single conflict with #3027 at the end of Layer 2 with its stated order. The two READMEs changed outside the folder since `7ca2867` leave their citations of this roadmap as they were. There are no findings, no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

- none: the review of `7ca2867` raised no finding, no small correction and no format note, and the folder is unchanged since.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: §3.1 "gains a condition at the archimedean places" | diff of §3.1 against `main` | one line replaced: "a maximal compact subgroup" becomes the fixed points of a Cartan involution stabilising `S_0(F_v)`; 9 lines and one Check added after it | agrees | none |
| §3.1 Check separating the new condition | `GL_2/ℚ`, `K_∞ = n(x) O(2) n(−x)`, `x ≠ 0` | `n(−x) diag(a,b) n(x) = [[a, ax − xb], [0, b]]`; orthogonal forces `x(a−b) = 0`, `a = b = ±1`: `{±I}` of order 2 against `{diag(±1,±1)}` of order 4 | true, discriminating | none |
| Description: "then `K ∩ M_R(𝔸)` is admissible in `M_R(𝔸)` for each standard parabolic `R`" | §3.1 at this head; `GL_2`, `R = P_0`, `K_∞ = O(2)` | stated for every standard `P`; `O(2) ∩ M_0(ℝ) = {diag(±1,±1)}`, maximal compact in `(ℝ^×)²` | agrees | none |
| Description: list entry "AdelicAlgebraicGroups: §2.8, §2.9, §3.9, §4.15"; "no existing statement … moved or renumbered" | headings against `main` | 4 added, 0 removed; 330 insertions, 3 deletions (the §3.1 line and two list lines extended); 6 layers on both sides | agrees | none |
| §2.9 as GanGrossPrasadUnitaryGroups cites it (its README changed since `7ca2867`) | `U(1)`, `U(2)` inert, `G_m`, all at `q_v = 2` | `3/2 = 1 + 1/2 = L_v(1,η)^{−1}`; `#U(2)(𝔽₂) = 2·3·3 = 18`, `18/16 = 9/8 = (3/2)(3/4)`; `ζ_v(1)ζ_v(2) = 2·4/3 = 8/3 ≠ 2` | Checks true | none |
| Consumer line of this README: GanGrossPrasadUnitaryGroups §§4.1, 5.4, 5.5, 6.1, 6.1a, 6.2a, 6.4, 7.3, 7.4 use §2.9 | sections of that README citing §2.9, at `7ca2867` and at this head | the same nine sections on both sides, 15 citing lines each (11 in sections, 4 in Dependencies) | still true | none |
| Description: AutomorphicSpectralTheoryPartII cites §3.9 and §4.15; BorelRegulators adds §2.8 | those READMEs at this head | §3.9 on 8 lines (§§2.1–2.4 and contract), §4.15 on 7 (§§4.1, 4.5, 4.8 and contract); §2.8 once, in BorelRegulators §3.5 | agrees | none |
| Description: "AdelicAlgebraicGroups is no longer a supplier" of SelmerIwasawaCohomologyPartII | both READMEs | 0 mentions in that README; 0 of it here | agrees | none |
| Description: Layer 2 "states no such theorem" (extension of characters from closed subgroups) | search of Layer 2 at this head | 1 line matches "character … exten…": the quadratic extension `E/F` of §2.9; 0 extension statements | agrees | none |
| Description: #3027 "inserts a §2.6 at the end of Layer 2 … the only conflict of an open pull request with this head in that README" | trial merge with the live heads of #3027 (`a51df65`) and #5417 (`0cf3975`); `main` (`8a3bb96`) | #3027: 1 conflict block, at its `### 2.6` against `### 2.8`; #5417: 0; `main`: 0 | agrees | none |
| Description: "51 README files and eight Lean files" | file list against `main` | 51 READMEs + 8 Lean files = 59 files, 0 outside the roadmap folders | agrees | none |

The rows for the roadmap's own statements stand as in the previous review, of `7ca2867`: the diff since then changes none.

- No section of the folder changed, so no supplier citation was added or altered and the table of supplier citations has no row this round.
- Changed outside the folder since `7ca2867`: the READMEs of AutomorphicSpectralTheory and GanGrossPrasadUnitaryGroups. The only changed lines that name this roadmap are three *Needs:* lists of GanGrossPrasadUnitaryGroups whose citation "AdelicAlgebraicGroups §2.9 (Artin–Tate convergence factors)" is unchanged.
- Source locators checked against the text: 0 this round (the seeded sample falls in no changed passage).
- Library declarations opened at the pin: 0 this round.
- Cross-roadmap citations resolved: 4 (the three consumer rows above and the absent SelmerIwasawaCohomologyPartII edge).
- Record: against `main` no layer is removed or retitled, no heading is removed, and `Suggested.lean` is `main`'s.
- Automatic checks at this head: every check passed. Dependency check: `depcheck: 24 roadmaps, 105 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error.
- The description was read in full at the live head `94f6fb5` (11 mentions of this roadmap), not only its quoted opening.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; nothing shared (each cites this roadmap for Layers 0–4 and states none of §§2.8, 2.9, 3.9, 4.15).

Source independence: 0 passages compared with 0 sources (changed passages only: the folder has no changed passage since `7ca2867`), none shared; largest share [Borel], 51 of about 300 locators; arrangement not compared, as the change adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel–Harish-Chandra as in Arthur (2005), §8; unit 3.9 states the parabolic-quotient estimates of Beuzart-Plessis–Chaudouard–Zydor (2022), §2.4, and unit 2.9 their measures of §2.3, used by GanGrossPrasadUnitaryGroups; 2.8 feeds BorelRegulators. Rests on the README, the consumers' READMEs, Arthur §8 and BPCZ §§2.3–2.4.

## Not verifiable

- The sentences of the description about the other roadmap folders of the pull request, and its counts over the whole pull request (149 declarations, 106 units, 27 suppliers), were not checked here: each folder has a review of its own.
- The five declarations of `Suggested.lean` that may have lost a section binder were not compared with the README: the file is `main`'s and the pull request does not touch it.

## Source issues

- none

## For the human reviewers

- none
