# Review of GlobalFields (pull request #7167 at 43ce76d)
**Verdict:** accepted

**Summary.** Accepted: the folder has not changed since the review of `76264a5`, and the pull request's title and description, read against this head, agree with it; the earlier small correction (the description's sentence on GlobalFields §4.3) is repaired. No finding and no small correction; two format notes in untouched text, neither blocking. The supplier sections §4.3 cites (AnalyticNumberTheoryPartII §5.3j, AdelicAlgebraicGroups §0.4), which changed elsewhere in this pull request, still state what §4.3 uses. For the human reviewers: the two main sources could not be read.

## N01 — Untouched text: five theorems of `Suggested.lean` have no docstring

`Place.normAbs_mul`, `IsGlobalField.finite_isArchimedean`, `IsGlobalField.finite_mulSupport_normAbs`, `ideleNorm_mul` and `continuous_ideleNorm` have no docstring. One line each, naming the README section, would be enough. This is for a separate pull request.

## N02 — Untouched text: the module docstring of `Suggested.lean` does not mention the idele class group decomposition

The Summary states `C_K ≅ C_K¹ × ℝ_(>0)` and `C_K ≅ C_K¹ × ℤ` (§3.4). The file neither states the decomposition nor lists it as left to the README. This is for a separate pull request.

## Previous findings

- C01 — repaired: the description now reads "GlobalFields §4.3 identifies its `μ_K^×` for a number field with the unit-mass measure of §5.3j, and keeps its comparison `μ_K^× = D_K^(1/2) μ_ψ^×`", which is what §4.3 states (lines 1466–1477).
- N01 — not repaired: untouched text; written again as N01.
- N02 — not repaired: untouched text; written again as N02.

## Verified sound

Supplier citations of the passages this pull request changes in the folder, resolved again at this head (the two suppliers changed since `76264a5`, by record lines and consumer entries only):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.3, number-field sentence | AnalyticNumberTheoryPartII §5.3j | yes | yes: `d^×x_v` with `O_v^×` of mass 1, `dx/\|x\|`, `2dxdy/\|z\|_ℂ`; `d^×x` their restricted product | §5.3j's statement unchanged since `76264a5`; it gained an *In Tau Ceti:* line |
| §4.3, Check on ℚ(i) | AnalyticNumberTheoryPartII §5.3j | yes | yes: self-dual version is `N(𝔇_v)^(−1/2)d^×x_v` | |
| §4.3, second bullet | AdelicAlgebraicGroups §0.4, *Normalized Haar measure on the ideles* | yes | yes: takes `d^×x` from §5.3j, `vol(𝒪_v^×) = 1` | §0.4's statement unchanged; its record line now names Tau Ceti declarations |
| Contracts, *From AnalyticNumberTheoryPartII* | AnalyticNumberTheoryPartII §5.3j | yes | yes: the measure and the ratio `\|d_F\|^(−1/2)` to the one built on self-dual measures | |
| Contracts, *From AdelicAlgebraicGroups* | AdelicAlgebraicGroups §0.4 | yes | yes: `vol(𝒪_v) = 1`, `vol(𝒪_v^×) = 1`, volume `\|d_K\|^(1/2)` | |

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.3: for a number field `μ_K^×` is §5.3j's measure, and the factor to `μ_ψ^×` for the standard character is `\|d_K\|^(1/2)` (the statement the description's sentence cites) | ℚ(i) at the place above 2 and globally; ℚ | self-dual mass of `O_v^×`: `4^(−1/2) = 1/2`; `μ_v^×`: 1; ratio `2 = \|−4\|^(1/2)`; §5.3j: `\|d_F\|^(−1/2)d^×x`, inverse `2`; ℚ: 1 = 1 | holds | none |

The rows for the untouched statements stand as in the previous review, of `76264a5`.

- Folder diff since `76264a5`: 0 lines. Diff against the merge base: 15 lines in three hunks of the README (the §4.3 sentence and two contract entries); no heading, layer or Lean declaration removed or added.
- Title and description read against this head: the sentence on GlobalFields §4.3 and the sentence that AnalyticNumberTheoryPartII's consumer list gains a GlobalFields entry are both true at this head (that entry names §§5.3f, 5.3g–5.3h, 5.3j and 5.3k with the same sections of this roadmap as its supplier contracts do); nothing the folder's change does is left unstated.
- Cross-roadmap citations resolved: the 5 of the first table. Source locators: none checked (the change adds none; see below).
- Changes outside the folder: only the six other roadmap folders of this pull request.
- Automatic checks: all passed; the bare `import Mathlib` is form only.
- Dependency check: `depcheck: 51 roadmaps, 181 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Elaboration: `lake env lean` on `TauCetiRoadmap/GlobalFields/Suggested.lean` gives 35 `sorry` warnings and nothing else.

Overlap check: read GlobalNumberFields, AdelicAlgebraicGroups, AlgebraicCurves; the number-field idele measure with `O_v^×` of mass 1 is owned by AnalyticNumberTheoryPartII §5.3j (AdelicAlgebraicGroups §0.4 identifies it on Mathlib's idele group), and §4.3 owns only the global-field measure and cites both; number-field adeles and ideles are GlobalNumberFields's (compared here); function-field places are AlgebraicCurves's (consumed). No other open pull request changes this folder's text.

Source independence: changed passages only. The folder did not change since `76264a5`, so no passage was compared again; the three passages the pull request changes add no locator and no source text was readable. Largest share: Cassels, 14 of 37 locators (Weil 13). The arrangement was not compared, because no layer was added, removed or reordered.

Research link: Layers 1 and 3 are the theorems of Artin and Whaples (1945) and the adelic compactness theorems (Cassels 1967; Weil 1974). Layer 4, including the measures of §4.3, is the measure input to Tate's thesis (1950), which the explicit formula and function-field class field theory use. This line rests on the README.

Scope: mainstream mathematics — headline targets in Artin–Whaples, Bull. Amer. Math. Soc. 51 (1945) 469–492, and Weil, Basic Number Theory, Springer 1974 (both venues verified from Crossref metadata), and Cassels, "Global fields", Academic Press 1967 (not re-verified). The change adds no section, target or source.

## Not verifiable

- Tate's thesis (§§2.3, 3.3, 4.3), cited by §4.3: no legal open copy found.
- Weil, *Basic Number Theory*, Chapter VII, cited by §4.3: paywalled; recorded as uncertified.
- Cassels, "Global fields", Artin, and the two Artin–Whaples notes: no legal open copy. They carry the seeded sample, which lies outside the change.

## Source issues

- none

## For the human reviewers

- Not tested: Cassels, "Global fields", has the largest share of the locators (14 of 37) and Weil, *Basic Number Theory*, has 13. Neither text, nor Cassels's table of contents, could be read legally, so wording and arrangement were not compared with either. The change adds no locator.
