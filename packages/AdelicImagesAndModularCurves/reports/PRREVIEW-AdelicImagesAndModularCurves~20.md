# Review of AdelicImagesAndModularCurves (pull request #4629 at 37ab830)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `721f407`, whose purpose is to read the pull request's title and description against this head. The folder is identical to the one accepted at `721f407`, and the description's paragraph on this roadmap agrees, sentence by sentence, with the folder's change against the base: no layer divided, the four supplier gaps replaced by citations and the new 7.4, the gaps subsection and the scope exclusion removed, four new suppliers, two docstrings shortened. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report, of `721f407`, has no finding, small correction or format note to account for; the four points it recorded as repaired (R01, C01, C02, C03 of the review before it) stand, since the folder has not changed.

## Verified sound

The pull request's text against the folder's change (the description's paragraph "In AdelicImagesAndModularCurves no layer is divided, and text is also rewritten …"):

| sentence of the description | what the change against the base shows | result |
|---|---|---|
| "no layer is divided" | 8 layers at the merge base, 8 at the head, none removed or retitled; headings: one removed (`### Supplier gaps`), one added (`### 7.4 …`) | agrees |
| the points of the genus-two models of `X₁(16)`, `X₁(18)` cite EffectiveDiophantineMethods §§3.30–3.31 | 6.4 steps 3–4, its *Needs:* line, Layer 6 Dependencies, scope and contracts replace the two `gap:x1-…` tokens by ED §§3.30–3.31; both headings exist on `main` | agrees |
| finiteness of `A_f(ℚ)` at level 25 cites KatoEulerSystems §7.9 (Kato's Corollary 14.3, any nebentypus) | 6.4 and contracts replace `gap:nebentypus-rank-zero`; KatoEulerSystems §7.9 states Corollary 14.3 for `A` isogenous to a product of `A_f` of weight-two newforms, no condition on the character | agrees |
| a new §7.4, which says its statement belongs in ArithmeticGaloisRepresentations Layer 7 | 7.4 opens "This section belongs to ArithmeticGaloisRepresentations Layer 7, beside its big-image sections §§7.11–7.14; it is stated here for 7.2" | agrees |
| the gaps subsection and the scope exclusion are removed | `### Supplier gaps` (35 lines) and the scope bullet "The large-image half of Serre's theorem for abelian surfaces … is not proved here" are deleted; `gap:` occurs 0 times in the folder | agrees |
| KatoEulerSystems, FiniteFlatGroupsAndIntegralPadicHodgeTheory (§R07.1.32), AbelianSchemesAndArithmeticModuli (§A3.2), NeronModelsAndSemistableAbelianVarieties (§§1.9, 5.0a) are new suppliers | occurrences in the README at the merge base / at the head: 0 / 8, 0 / 6, 0 / 6, 0 / 7; the last three are cited by 7.4 only | agrees |
| two docstrings of `Suggested.lean` drop their sentences on the gaps | the module docstring loses its "Conditional route" paragraph, the docstring of `mazur_torsion` its last sentence; 0 declarations removed, added or restated | agrees |
| (general paragraph) citations that name a single section's title now name that section | SerreModularityByCompatibleSystems Layer S6 → §S6.3 in six places; §S6.3, "Serre's modularity conjecture, strong form", is a heading of that roadmap at this head (the pull request divides its Layer S6) | agrees |

The description does not say that FaltingsFinitenessAndIsogenyTheorems, a supplier already, is now also cited for R28.1.4 and R28.6.7 (in 7.4); it is no new supplier, and no reader is misled.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 6.4 at `N = 25`, cited by the description: the four-dimensional `A_f` of the newforms with character of order 5, finite by KatoEulerSystems §7.9 | even characters of `(ℤ/25)ˣ` (cyclic of order 20) by order; genus of `X₁(25)` | 10 even characters: orders 1, 2, 5, 10 with 1, 1, 4, 4 characters; genus `X₁(25) = 12`, `X₀(25)` genus 0; order 5: `4 × 1 = 4`, order 10: `4 × 2 = 8`; `4 + 8 = 12` | one Galois orbit of four conjugate forms, `dim A_f = 4`; §7.9 needs no trivial-character hypothesis | none |

The rows for the untouched statements stand as in the previous review, of `721f407`.

No section changed since `721f407`, so no supplier citation of a changed section is to be tabulated. The sections the description names were resolved again at this head and on `main`:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 | EffectiveDiophantineMethods §§3.30–3.31 | yes | yes, under their arithmetic-data hypotheses | unchanged since `721f407` |
| 6.4 | KatoEulerSystems §7.9 | yes | yes | unchanged |
| 7.4 | FaltingsFinitenessAndIsogenyTheorems R28.1.4, R28.6.7 | yes | yes | unchanged |
| 7.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.32 | yes | yes | unchanged |
| 7.4 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | unchanged |
| 7.4 | NeronModelsAndSemistableAbelianVarieties §§1.9, 5.0a | yes | yes | unchanged |
| 3.4 | SerreModularityByCompatibleSystems §S6.3 | yes, at this head | yes: the strong form for continuous, odd, absolutely irreducible `ρ̄` | the section id is given by this pull request |

- Source locators checked: 0 new. No passage changed, so no sampled target lies in changed text; the README flags no locator as unverified.
- Cross-roadmap citations resolved: 11 section ids (table above), ten on `main` and at this head, §S6.3 at this head.
- Record: the folder at this head is byte-identical to `721f407` (`git diff --stat` empty); no layer or heading added, removed or renumbered.
- Dependency check: `depcheck: 29 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed on this head; the bare `import Mathlib` note is about form. Run on this folder alone, the check of changes outside the folder lists the other roadmap folders of the pull request; they are its own, each with its own review, and all 88 changed folders lie under `TauCetiRoadmap/`.
- `lake env lean` on `TauCetiRoadmap/AdelicImagesAndModularCurves/Suggested.lean`: 25 `declaration uses sorry` warnings, no other warning, no error.
- Pull request text: 8 sentences or clauses on this folder compared with the diff against the merge base `72435ad` (first table); the description has no summary block, and its merge-order block is generated.
- Files changed outside the folder since `721f407`: 24 files in 19 roadmap folders, all of them folders of this pull request; none of the eleven section headings above changed.

Overlap check: read CanonicalModelsAndGonality, NoncongruenceModularForms, ArithmeticGaloisRepresentations, BianchiModularForms; owners as in the previous review (gonality and models of `X_H` — CanonicalModelsAndGonality; Tate modules and open-image predicates — ArithmeticGaloisRepresentations §§6.1, 6.4; the large residual image of abelian surfaces with `End = ℤ` — this roadmap's 7.4). Nothing new is shared. The one other open pull request changing this folder (the marking of core roadmaps) merges cleanly with this head; no cited id is dropped by an open pull request.

Source independence: changed passages only; no passage changed since `721f407`, so 0 passages compared. Contents not compared, since no layer is added, removed or reordered; locator shares not recounted.

Research link: the roadmap is the group theory and arithmetic behind Serre's open image theorem (Serre 1972), its analogue for abelian surfaces (Serre 1986; Dieulefait 2002), the image classifications over `ℚ` of Rouse–Sutherland–Zureick-Brown (2022) and Zywina (2022), and Mazur's torsion theorem (1977). Rests on the README Summary and References.

## Not verifiable

- Bray–Holt–Roney-Dougal 2013, Table 8.12 (cited by 7.3, untouched): not in the sources at hand, so the `PGSp₄` form of Mitchell's list, a target of 7.4, was read in Dieulefait 2002, §2.1 only, which states it without proof.
- The description is longer than the copy quoted to the reviewer; the paragraph on this roadmap was read in the live description, in full.

Automatic checks set aside as false positives: the listing of names found nowhere reports nineteen dotted names such as `ec.q.serre_invariants` and `modcurve.point_degree` as Lean names; they are identifiers of LMFDB knowls quoted in code font, not declarations. The listing of elaborated signatures reports one definition as having lost a section binder; it is `adelicTateModule`, whose type mentions neither hypothesis, and the theorem about it carries both.

## Source issues

- none

## For the human reviewers

- none
