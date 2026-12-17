# Review of AdelicImagesAndModularCurves (pull request #4629 at d6ad8f0)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `70f8b4d`, whose object is the pull request's title and description as they stand now. The folder's files are byte for byte those of `70f8b4d`; the description's paragraph on this roadmap was read in full in the live description and each of its clauses agrees with the folder's change against the merge base `05dde72`, and every supplier section it names exists at this head and states what is used. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report, of `70f8b4d`, has no finding, small correction or format note to account for.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 6.4 at `N = 16`, cited by the description (rational points of the genus-two model, EffectiveDiophantineMethods §3.30) | `u = 0, 1, −1` in `v² = u(u² + 1)(1 + 2u − u²)`; the degree of the model | `u = 0`: `0`. `u = 1`: `1·2·2 = 4`, `v = ±2`. `u = −1`: `(−1)·2·(−2) = 4`, `v = ±2`. Degree 5: one point at infinity. Total 6 = the six rational cusps | §3.30 lists exactly these six, under its rank datum `rank J(ℚ) ≤ 0`, which 6.4 names | none |
| 6.4 at `N = 18`, cited by the description (EffectiveDiophantineMethods §3.31) | `x = 0, −1` in `y² = x⁶ + 2x⁵ + 5x⁴ + 10x³ + 10x² + 4x + 1`; leading coefficient | `x = 0`: `1`, `y = ±1`. `x = −1`: `1 − 2 + 5 − 10 + 10 − 4 + 1 = 1`, `y = ±1`. Leading coefficient `1`, a square: two points at infinity. Total 6 | §3.31 lists exactly these six; `|J(ℚ)| = 21` there, against 20 at level 16 | none |
| 7.4, class 5 step, named by the description as the new section | tame characters with digits in `{0, 1}` and `χ² = χ̄_ℓ` on inertia, level 1 and level 2 | level 1: `χ = χ̄_ℓ^a`, `a ∈ {0, 1}`, `χ² = χ̄_ℓ^{2a} ∈ {1, χ̄_ℓ²} ≠ χ̄_ℓ` for `ℓ ≥ 5`. Level 2, exponent `a + bℓ`: `2(a + bℓ) ≡ ℓ + 1 mod ℓ² − 1` has left sides `0, 2, 2ℓ, 2ℓ + 2`, none `≡ ℓ + 1` | no solution, as 7.4 says | none |

The rows for the untouched statements stand as in the previous review, of `70f8b4d`.

No section of the README changed since `70f8b4d`, so no supplier citation of a changed section is to be tabulated. The sections the description names were resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 | EffectiveDiophantineMethods §§3.30–3.31 | yes | yes | the six points of each curve, under the rank datum 6.4 names |
| 6.4 | KatoEulerSystems §7.9 | yes | yes | heading present; README not changed since `70f8b4d` |
| 7.4 | FaltingsFinitenessAndIsogenyTheorems R28.1.4, R28.6.7 | yes | yes | both headings present |
| 7.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.32 | yes | yes | Raynaud's exponent bound; only the Part II folder changed since `70f8b4d` |
| 7.4 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | unchanged |
| 7.4 | NeronModelsAndSemistableAbelianVarieties §§1.9, 5.0a | yes | yes | only the Part II folder changed since `70f8b4d` |
| 3.4 | SerreModularityByCompatibleSystems §S6.3 | yes, at this head | yes | that README changed by one line since `70f8b4d`, in the Check of §S2.2; §S6.3 is untouched |

- The change since `70f8b4d`: none in the folder (`git diff --stat` empty); the thirteen files changed outside it are in other folders of this pull request, each with a review of its own.
- Pull request text, read in the live description (62,917 characters; the copy given to the reviewer is cut before the paragraph): title "Divide the remaining large layers into sections"; the paragraph "In AdelicImagesAndModularCurves no layer is divided, and text is also rewritten. …". Checked against the diff from `05dde72`: four `gap:` slugs on the base and none at the head; §§3.30–3.31 and §7.9 cited in 6.4; the new heading 7.4, which says it belongs to ArithmeticGaloisRepresentations Layer 7; the subsection `### Supplier gaps` and the scope bullet on the large-image half removed; KatoEulerSystems, FiniteFlatGroupsAndIntegralPadicHodgeTheory, AbelianSchemesAndArithmeticModuli and NeronModelsAndSemistableAbelianVarieties named 0 times in the README at the base and 8, 6, 6 and 7 times at the head; two docstrings of `Suggested.lean` shortened (the module docstring and that of `mazur_torsion`), 0 declarations removed or added. The move of three citations from SerreModularityByCompatibleSystems Layer S6 to §S6.3 is covered by the description's general sentence on citations that name a single section. The opening's "merge base `05dde72`" and "91 READMEs" agree with the head (91 READMEs among 108 changed files).
- Record: 8 layers at the merge base, 8 at the head, none removed or retitled; one heading removed (`### Supplier gaps`), one added (`### 7.4 …`).
- Source locators checked: 0 new; no sampled target lies in a changed passage, and the README flags no locator as unverified.
- Library declarations opened: none new; the pins did not move since `70f8b4d`.
- Cross-roadmap citations resolved: 11 section ids (table above), all present at this head.
- Dependency check: `depcheck: 41 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed on this head; the bare `import Mathlib` note is about form. `lake env lean` on `TauCetiRoadmap/AdelicImagesAndModularCurves/Suggested.lean`: 25 `declaration uses sorry` warnings, no other warning, no error.

Overlap check: read CanonicalModelsAndGonality, NoncongruenceModularForms, ArithmeticGaloisRepresentations, BianchiModularForms; owners as in the previous review (gonality and models of `X_H` — CanonicalModelsAndGonality; Tate modules and open-image predicates — ArithmeticGaloisRepresentations §§6.1, 6.4; the large residual image of abelian surfaces with `End = ℤ` — this roadmap's 7.4). Nothing new is shared. The one other open pull request changing this folder (the marking of core roadmaps) merges cleanly with this head, and the description's shared-folder list names it; no id this README cites is dropped by an open pull request. The ids that two open pull requests both add (IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11; ReductiveGroups §3A.8) are in other folders of the pull request; this README cites none of them.

Source independence: changed passages only; no passage of the README or of `Suggested.lean` changed, so 0 passages compared. Contents not compared, since no layer is added, removed or reordered; locator shares not recounted.

Research link: the roadmap is the group theory and arithmetic behind Serre's open image theorem (Serre 1972), its analogue for abelian surfaces (Serre 1986; Dieulefait 2002), the image classifications over `ℚ` of Rouse–Sutherland–Zureick-Brown (2022) and Zywina (2022), and Mazur's torsion theorem (1977). Rests on the README Summary and References.

## Not verifiable

- Bray–Holt–Roney-Dougal 2013, Table 8.12 (cited by 7.3, untouched): not in the sources at hand, so the `PGSp₄` form of Mitchell's list, a target of 7.4, was read in Dieulefait 2002, §2.1 only, which states it without proof.

Automatic checks set aside as false positives: the listing of names found nowhere reports nineteen dotted names such as `ec.q.serre_invariants` and `modcurve.point_degree` as Lean names; they are identifiers of LMFDB knowls quoted in code font, not declarations. The listing of elaborated signatures reports one definition as having lost a section binder; it is `adelicTateModule`, whose type mentions neither hypothesis, and the theorem about it carries both.

## Source issues

- none

## For the human reviewers

- none
