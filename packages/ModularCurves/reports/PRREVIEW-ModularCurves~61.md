# Review of ModularCurves (pull request #4687 at 3b31ce5)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `608f067` (0 lines), so this round read the pull request's title and description against the head, the one file changed outside the folder since then (two citations of §0.10 in FiniteFlatGroupsAndIntegralPadicHodgeTheory), the dependency check and the elaboration of `Suggested.lean`. Accepted with no finding: every sentence of the description about ModularCurves agrees with the head, and the two small corrections of the previous review that concerned the description are repaired. One small correction remains, on the description's closing paragraph about three other pull requests, which their present heads no longer bear out; no format note. Left for the human reviewers: Katz–Mazur, the source cited most, could not be read.

## C01 — The description's closing paragraph says three other pull requests conflict with this one and carry an older §0.10; at their present heads they carry this text and merge cleanly

The Context paragraph says of #4186, #4189 and #4349 that "their heads conflict with this one: in ModularCurves they carry a different text of §0.10 (representability under §0.3's hypotheses, with no class of `G`)", and repeats in its last sentence that they "carry an older text of this pull request's changes to `LFunctions` and `ModularCurves` and conflict with it in both folders". A reader deciding the merge order would hold those three back for a rebase that is no longer needed. I compared `TauCetiRoadmap/ModularCurves/README.md` at the heads of all eight open pull requests that change this roadmap (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629) with this head: zero differing lines in each, and each merges cleanly with this one; `TauCetiRoadmap/LFunctions/README.md` at #4186, #4189 and #4349 is likewise identical to this head's.

The four sentences from "Pull requests #4186, #4189 and #4349 also change …" to the end of the paragraph would be right as one: "Pull requests #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 also change ModularCurves; their heads carry this pull request's text of the roadmap and merge cleanly with it."

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding (no R01); its three small corrections are accounted for here.

- C01 (order against #4186, #4189, #4349) — repaired: the description now names the three and says they are rebased on this one; their heads have since taken this text (so the new sentences are out of date: C01 above).
- C02 (description silent on §0.10's changed claim) — repaired: "§0.10 requires the subgroup to be normal … and states representability of the quotient by a scheme for `G` affine over `S`; the quotient of an elliptic curve is §2.2's."
- C03 (SmallRamificationAndAbelianVarietyBaseCases cites Layers 0B–0C alone) — not repaired: deferred (D01); its supplier-table row on `main` is unchanged.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.10 (cited by the changed FiniteFlatGroupsAndIntegralPadicHodgeTheory lines and described in the pull request's text): fppf quotient by a closed finite locally free normal `C`, a scheme for `G` affine over `S` | `C = 1`, `C = G`; `𝔾_m/μ_p` over `𝔽_p`, `p = 2, 3`; `E[N] ⊆ E` | `G/1 = G`, `G/G = S`; `t ↦ t^p` has degree `p` (bases `{1,t}`, `{1,t,t²}`), kernel one point; `E` not affine, sent to §2.2 | holds; description's sentence agrees with lines 1151–1163 | none |
| Description: "§0.10 … names Tau Ceti's affine quotient declarations and gains a Check" | README lines 1156–1174, supplier contracts | five `fppfQuotient…` names in §0.10, its *Needs:* and `### From Tau Ceti`; one Check | agrees | none |
| Description: "§10.5 also gains two Checks … §10.1 keeps properness" | headings and *Needs:* at the head | §10.5 at line 4682; 10.1 ← 10.2 ← 10.5 ← 10.3 ← 10.4; 2 headings added, 0 removed, 0 Lean declarations changed | agrees | none |
| Description: three sibling roadmaps "add §0.10" | citations at this head | CyclotomicClassGroupsAndStickelberger 3 lines; LubinTateFormalModulesAndQuasiCanonicalLifts 3; FiniteFlatGroupsAndIntegralPadicHodgeTheory 16 lines, incl. the two changed since `608f067` (§R07.1.9 *Needs:*, Layer R07.6 Dependencies) | all resolve to §0.10 | none |
| Description, Context paragraph: #4186, #4189, #4349 conflict and carry an older §0.10 | ModularCurves README at 8 open heads; LFunctions README at 3 | 0 differing lines in each of 8; 0 in each of 3; all merge cleanly | out of date | C01 |

The rows of the previous review, of `608f067`, stand for every statement of the folder: no line of it changed.

- Source locators checked against the text: 0 this round (no passage of the folder changed; the seeded sample falls in no changed passage).
- Library declarations opened at the pins: 0 new; the five `fppfQuotient…` names of §0.10 stand as opened in the previous review.
- Cross-roadmap citations resolved: 22 citing lines of ModularCurves §0.10 in the three sibling folders at this head; the SmallRamificationAndAbelianVarietyBaseCases row on `main` (D01).
- Record: 11 layers at the merge base and at the head, none removed or retitled; `Suggested.lean` unchanged.
- Other open pull requests changing this roadmap: 8, all carrying this head's text of the README.
- Automatic checks: all pass; no file changed outside the pull request's own folders. Dependency check output: `depcheck: 45 roadmaps, 193 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` exits 0 with 32 warnings, all `declaration uses sorry`; `import Mathlib` plus `TauCeti.*` modules, no `set_option`.

Overlap check: read SchemeAndStackFoundations (on main and at its open head), JacobianChallenge, PurityForFlatCohomology as in the previous review; nothing changed in the folder, so ownership stands: finite locally free group schemes and the affine quotient by a finite locally free equivalence relation are owned by ModularCurves; quotients of abelian schemes by AbelianSchemesAndArithmeticModuli §A3.3; nothing newly shared.

Source independence: changed passages only; 0 passages changed in the folder, so none compared this round (previous round: 7 passages against Mazur 1977, none shared); largest share KM (Katz–Mazur 1985), text not readable; contents not compared (no layer added, removed or reordered).

Research link: Layer 10's compactified curves, cusps, ramification table and Shimura covering are the geometric inputs of Mazur, *Modular curves and the Eisenstein ideal* (1977), II §§1–2; Layers 0–9 build the moduli theory of Katz–Mazur (1985). Rests on the README's summary and Mazur interface, and on the Mazur text read.

## Not verifiable

- Katz–Mazur, *Arithmetic Moduli of Elliptic Curves* (1985): the locators of the sampled sections and of §10.5 (Notes Added in Proof, 8.5). The book is not among the texts held and has no open copy.
- SGA 3, Exposé V, Théorème 4.1, behind §0.10's representability route through §0.3 item 3: not opened; the statement used was read in Tau Ceti's `Quotient/EquivalenceRelation.lean` at the pin in the previous review.

## Source issues

- none

## For the human reviewers

- Not tested: Katz–Mazur, the source with the largest share of the locators, could not be read legally. The passages that cite it (§10.5: Notes Added in Proof, 8.5) were not compared with it.
