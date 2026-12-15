# Review of EllipticCurveModularity (pull request #4629 at 161049f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `279a23c`, all in the README: the Dependencies of Layers R29.1 and R29.3, and the *Needs:* line and a new *In Tau Ceti:* line of §R29.3.2. The three small corrections of the previous review are repaired correctly, and the pull request's title and description agree with this head. There is no finding. There is one small correction, which the new *In Tau Ceti:* line brings out, and two format notes carried on untouched text; none blocks, and nothing is left for the human reviewers to decide.

## C01 — `Suggested.lean` still defines its own `IsNewformOf`, which §R29.3.2 of the README now says the pinned Tau Ceti declares

A reader who goes from the new *In Tau Ceti:* line of §R29.3.2 (README line 517) to `TauCetiRoadmap/EllipticCurveModularity/Suggested.lean` finds the headlines of Layers R29.3–R29.5 stated on a second predicate of the same name, `TauCetiRoadmap.EllipticCurveModularity.IsNewformOf` (line 67 of the Lean file), and cannot tell whether a proof about one applies to the other. They are the same: with the module `TauCeti.AlgebraicGeometry.EllipticCurve.Modularity.Newform` imported, the equivalence of the file's predicate with `WeierstrassCurve.IsNewformOf` elaborates by `Iff.rfl` (both say `F.χ = 1` and agreement of the `ℓ`-th coefficient of `qExpansion 1 F` with `E.LFunction ℓ` for all but finitely many primes `ℓ`).

The file would import that module and state its headlines on `WeierstrassCurve.IsNewformOf`, dropping its own definition; the sentence of "Suggested Lean forms" that lists the file's definitions (README line 1770) would then lose `IsNewformOf`. The statement of §R29.3.2 stays as it is.

## N01 — Untouched text: three links into ModularForms in the README point at headings that no longer exist

Lines 492, 588 and 1377: the anchors `#layer-5-strong-multiplicity-one-and-the-eigenform-characterization`, `#layer-8g-galois-stability-the-character-field-and-rationality` and `#layer-7-l-functions` match no ModularForms heading. Its Layers 5, 7 and 8 are "cross-level strong multiplicity one", "sharp L-series convergence" and "weight-one arithmetic and Galois stability"; the Galois-stability statement is its §8.2.

## N02 — Untouched text: "Scope and ownership" in the README names a consumer that is not a roadmap

Line 1611, "EllipticCurves Layer 7 and RankZeroOneBSD": no roadmap of that name is on `main` or in the merge order; RankZeroOneBSDPartII is, and line 1499 already cites it.

## Previous findings

The previous report had no finding (R); its small corrections and format notes are accounted for here.

- C01 (previous) — repaired: "…§3.10, R29.4, **Conductor specialization** (which uses nothing of R29.3), and NeronModelsAndSemistableAbelianVarieties §5.3a, for existence"; §R29.3.2's *Needs:* adds "R29.4, used by the 37a1 Check only".
- C02 (previous) — repaired: "*In Tau Ceti:* `WeierstrassCurve.IsNewformOf`, `….level_eq_and_coe_eq`, `….qExpansion_coeff_eq`, `WeierstrassCurve.IsNewformOf.eq`, `WeierstrassCurve.isNewformOf_congr`." All five are at the pin; the repair brings out C01 above.
- C03 (previous) — repaired: "*Needs:* EllipticCurves Layers 1, 2, 4 and 6; … ModularCurves Layer 1.3; ModularCurvesPartII §§3.9 and 5.6; ArithmeticGaloisRepresentations §§6.1–6.3."
- N01 (previous) — not repaired: the three ModularForms anchors stand at lines 492, 588 and 1377; carried as N01.
- N02 (previous) — not repaired: "consumers include EllipticCurves Layer 7 and RankZeroOneBSD"; carried as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Attachment predicate and its uniqueness (§R29.3.2; the new *In Tau Ceti:* line) | the pinned definition against the README's and the Lean file's; 11a1/11a3 with `f₁₁`; 37a1 | pin: `F.χ = 1 ∧ ∀ᶠ ℓ, ℓ.Prime → coeff ℓ = E.LFunction ℓ`, any level `M`; file's predicate ↔ pin's by `Iff.rfl`; `level_eq_and_coe_eq` gives `M = M′` and equal functions; a₃: −3 (37a1) against −1 (`f₁₁`) | the five names realise the section | C01 |
| 37a1 Check of §R29.3.2 (now "R29.4, used by the Check only") | conductors of 37a1 and 11a1 | 37 ≠ 11; the single discrepancy at 3 does not refute an almost-all condition, the conductor does | the mark is true; statement and route of §R29.3.2 use nothing of R29.4 | none |
| Conductor specialization (R29.4; cited by the changed Dependencies of R29.3) | 11a1, 37a1, `y² = x³ − x`; its inputs | 11, 37 (multiplicative, exponent 1); 32 against bad-prime product 2; text unchanged since `279a23c`, inputs none of R29.3 | "uses nothing of R29.3" holds; no cycle R29.3 ↔ R29.4 | none |
| The 15-isogeny boundary (§R29.1.3; its suppliers now in the layer's Dependencies) | the four j-values at 5; `u = 0`, `v = 0` | `v₅(j)` = 2, 2, 1, 1 (numerators 25, 349938025 = 5²·13997521, 121945 = 5·24389, 46969655 = 5·9393931): not a nonnegative multiple of 3 and not negative | holds; Layer 6 and ModularCurvesPartII §§3.9, 5.6 are what its *Needs:* names | none |

The rows of the previous review, of `279a23c`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer R29.1 Dependencies | EllipticCurves Layers 1, 2, 4 and 6 | yes, at this head | yes | Layer 6 (Mordell–Weil, descent) is the item added; §R29.1.3 uses it for the rational points of `X₀(15)` |
| Layer R29.1 Dependencies | ModularCurvesPartII §§3.9, 5.6 | yes, on main | yes | §3.9 level-H structures away from the level; §5.6 the cyclic modular polynomial and the isogeny criterion over K |
| Layer R29.1 Dependencies | FaltingsFinitenessAndIsogenyTheorems §R28.6.1 | yes, on main | yes | unchanged item |
| Layer R29.1 Dependencies | AbelianSchemesAndArithmeticModuli A0.2, A1.6 | yes, on main | yes | unchanged items |
| Layer R29.1 Dependencies | ModularCurves Layer 1.3 | yes, on main | yes | unchanged item |
| Layer R29.1 Dependencies | ArithmeticGaloisRepresentations §§6.1–6.3 | yes, on main | yes | unchanged items |
| §R29.3.2 | ModularForms Layer 5 | yes, on main | yes | §5.1: cross-level strong multiplicity one with finitely many exceptional primes |
| Layer R29.3 Dependencies | EllipticCurveModularityTotallyReal §§4.2, 4.4 | yes, at this head | yes | unchanged items |
| Layer R29.3 Dependencies | GL2AutomorphicRepresentationsAndTransfer R16.6.1–R16.6.2 | yes, on main | yes | unchanged items |
| Layer R29.3 Dependencies | AutomorphicGaloisRepresentations §3.10 | yes, at this head | yes | unchanged item |
| Layer R29.3 Dependencies | NeronModelsAndSemistableAbelianVarieties §5.3a | yes, on main | yes | the elliptic conductor exponent; the item added, as §R29.3.3's *Needs:* has it |
| Layer R29.3 Dependencies | ModularForms Layers 4, 5 and §8.2 | yes, on main | yes | unchanged items |

- Changed passages: four in the README (the Dependencies of Layers R29.1 and R29.3, the *Needs:* line of §R29.3.2 and its new *In Tau Ceti:* line); `Suggested.lean` unchanged. Six layers at the merge base, six at the head, none retitled, no item removed.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`), all in `TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/Newform.lean`: `WeierstrassCurve.IsNewformOf`, `WeierstrassCurve.IsNewformOf.level_eq_and_coe_eq`, `WeierstrassCurve.IsNewformOf.qExpansion_coeff_eq`, `WeierstrassCurve.IsNewformOf.eq`, `WeierstrassCurve.isNewformOf_congr`: 5.
- Source locators: none in the changed passages. Of the seeded sample, "The 15-isogeny boundary" and "Conductor specialization" are cited by changed lines; their text and locators are unchanged since the review of `279a23c`, and the other five targets lie in untouched text.
- Cross-roadmap citations resolved: the 12 rows above.
- Dependency check: `depcheck: 33 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` gives 12 `sorry` warnings and nothing else; no `set_option`, no sorry'd data. All automatic checks passed; the one note (a bare `import Mathlib`) is form and is not raised. The equivalence of C01, elaborated on a separate copy, closed by `Iff.rfl`.
- Pull request text: the title and the entry "EllipticCurveModularity: R29.1 → 4, R29.3 → 5. §R29.3.2 also names on an *In Tau Ceti:* line the declarations of the pinned Tau Ceti that realise it" agree with the head (nine headings gain the ids R29.1.1–R29.1.4 and R29.3.1–R29.3.5; no Lean declaration changes; the other edits are *Needs:* paragraphs, as the opening paragraph says). Every file the pull request changes lies in one of its own roadmap folders or family indexes.
- Overlaps: the one other open pull request changing this folder (the core-roadmap marking) merges cleanly; no cited id is dropped and none is defined only by an open revision. The ids two pull requests add to one supplier lie in other folders (ReductiveGroups, IgusaVarietiesAndTorsionConcentrationPartII), each with a review of its own.

Overlap check: read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, AlgebraicModularFormsAndSerreWeights, EllipticCurveModularityTotallyReal; the change adds no object and nothing is owned twice (TotallyReal §4.4 owns the endpoint that §R29.3.3 specialises at `K=ℚ`; NeronModelsAndSemistableAbelianVarieties §5.3a owns the conductor exponent).

Source independence: changed passages only: 4 changed passages (dependency lines and a line of declaration names) hold citations and names, no source prose; compared with 0 sources, none shared. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline is the modularity theorem for elliptic curves over ℚ with its equivalent forms (newform of level N_E, J₀ quotient, parametrisation, functional equation), as in Serre 1987 §4.6 and Darmon–Diamond–Taylor 2007 §3.6; existence is the `K=ℚ` case of EllipticCurveModularityTotallyReal §4.4. Rests on the README and that supplier's text.

## Not verifiable

- Silverman, AEC, and Cremona §§2.6–2.7 (cited in untouched text of the changed sections): no legal copy is held for this roadmap; not needed for the change.

## Source issues

- none

## For the human reviewers

- none
