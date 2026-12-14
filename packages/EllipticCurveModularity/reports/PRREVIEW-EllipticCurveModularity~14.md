# Review of EllipticCurveModularity (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 46 lines changed since `1fc077c`: two *Needs:* lines of Layer R29.3 in the README, and the generated `PROGRESS.md` and `STATUS.md` brought in from `main`. Both repairs are correct: the *Needs:* line of §R29.3.3 now names the conductor identification of R29.4 and its supplier section, and that of §R29.3.4 names the two pinned Tau Ceti declarations for the conjugate newform and for integrality. There is no finding. There are three small corrections (one follows from the repair, two are carried on untouched text) and two format notes on untouched text; none blocks, and nothing is left for the human reviewers to decide.

## C01 — The Dependencies of Layer R29.3 in the README do not list the two inputs that the *Needs:* line of §R29.3.3 now names

A reader who plans Layer R29.3 from its Dependencies paragraph (README lines 650–656) still does not see that existence at level `N_E` rests on the "Conductor specialization" of R29.4 and on NeronModelsAndSemistableAbelianVarieties §5.3a: the paragraph lists, "for existence", EllipticCurveModularityTotallyReal §§4.2 and 4.4, GL2AutomorphicRepresentationsAndTransfer R16.6.1–R16.6.2 and AutomorphicGaloisRepresentations §3.10 only, while the *Needs:* line of §R29.3.3 (lines 554–557) now adds the other two.

Adding "R29.4, *Conductor specialization* (which uses nothing of R29.3), and NeronModelsAndSemistableAbelianVarieties §5.3a" to the "for existence" clause would make the two agree; the parenthesis matters there, because R29.4's later sections do use R29.3. The 37a1 Check of §R29.3.2 (lines 501–508) also takes its obstruction from "the theorem in R29.4 giving the exact conductor"; its *Needs:* line (lines 514–515) could mark that as "R29.4, used by the Check only".

## C02 — Untouched text: §R29.3.2 of the README is proved in the pinned Tau Ceti but names no declaration

A reader of §R29.3.2 (README lines 462–515) cannot tell that the section is already realised. The pinned `TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/Newform.lean` defines `WeierstrassCurve.IsNewformOf` and proves cross-level uniqueness as `WeierstrassCurve.IsNewformOf.level_eq_and_coe_eq`, `WeierstrassCurve.IsNewformOf.qExpansion_coeff_eq` and `WeierstrassCurve.IsNewformOf.eq`, and dependence on almost all coefficients only as `WeierstrassCurve.isNewformOf_congr`. The section would keep its statements and add the line `*In Tau Ceti:*` with those five names.

## C03 — Untouched text: the Dependencies of Layer R29.1 in the README miss two suppliers that §R29.1.3 uses

The layer's Dependencies (lines 343–345) list EllipticCurves Layers 1, 2 and 4 and ModularCurves Layer 1.3. They omit ModularCurvesPartII §§3.9 and 5.6 and EllipticCurves Layer 6, which the *Needs:* line of §R29.1.3 names. Adding them to the layer's line would make the two agree.

## N01 — Untouched text: three links into ModularForms in the README point at headings that no longer exist

Lines 492, 585 and 1370: the anchors `#layer-5-strong-multiplicity-one-and-the-eigenform-characterization`, `#layer-8g-galois-stability-the-character-field-and-rationality` and `#layer-7-l-functions` match no ModularForms heading. Its Layers 5, 7 and 8 are "cross-level strong multiplicity one", "sharp L-series convergence" and "weight-one arithmetic and Galois stability"; the Galois-stability statement is its §8.2.

## N02 — Untouched text: "Scope and ownership" in the README names a consumer that is not a roadmap

Line 1607, "EllipticCurves Layer 7 and RankZeroOneBSD": no roadmap of that name is on `main` or in the merge order; RankZeroOneBSDPartII is.

## Previous findings

The previous report had no finding (R); its small corrections and format notes are accounted for here.

- C01 (previous) — repaired: "§3.10; R29.4, **Conductor specialization**, for `N_E` (it uses nothing of R29.3); NeronModelsAndSemistableAbelianVarieties §5.3a." The layer's Dependencies do not follow (C01 above); the offered mark on the 37a1 Check was not taken.
- C02 (previous) — repaired: "Tau Ceti `HeckeRing.GL2.Newform.exists_χ_eq_and_qExpansion_eq_map` (the conjugate newform) and `HeckeRing.GL2.Newform.isIntegral_qExpansion_coeff` (integrality of every coefficient)." Both exist at the pin with those statements.
- C03 (previous) — not repaired: §R29.3.2 still has no `*In Tau Ceti:*` line; carried as C02.
- C04 (previous) — not repaired: "*Needs:* EllipticCurves Layers 1, 2 and 4; … ModularCurves Layer 1.3; ArithmeticGaloisRepresentations §§6.1–6.3."; carried as C03.
- N01 (previous) — not repaired: the three ModularForms anchors stand at lines 492, 585 and 1370; carried as N01.
- N02 (previous) — not repaired: "consumers include EllipticCurves Layer 7 and RankZeroOneBSD"; carried as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conductor specialization (R29.4; cited by the new *Needs:* item of §R29.3.3) | 11a1, 37a1, `y²=x³−x`; its inputs | 11 and 37 (multiplicative, exponent 1); 32 against bad-prime product 2. Inputs: NMSAV §§5.3a, 5.3g, ArithmeticGaloisRepresentations §§2.1, 3.3; none of R29.3 | holds; "uses nothing of R29.3" is true | none |
| Existence at level `N_E` (§R29.3.3) | 11a1; order of sections | level = Artin conductor = 11 = `N_E`; `t₃=a₃=−1`; Conductor specialization precedes "The level is the conductor", so no cycle | holds; inputs now listed | C01 (layer line) |
| Rationality (§R29.3.4, `IsNewformOf.coeff_int`) | f₁₁; a rational non-integer 1/2 | `σ(a_n)=a_n` gives ℚ; `IsIntegral ℤ` of each coefficient gives ℤ; a₂(f₁₁)=−2; 1/2 is rational, not integral, so integrality is needed | holds; inputs now listed | none |

The rows of the previous review, of `1fc077c`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §R29.3.3 | R29.4, Conductor specialization (own roadmap) | yes, README line 711 | yes | defines `N_E`; proves `a_ℓ(V_r(E)) = v_ℓ(N_E)` |
| §R29.3.3 | NeronModelsAndSemistableAbelianVarieties §5.3a | yes, on main ("The elliptic conductor exponent") | yes | `f(E)=a(V_ℓE)` for every `ℓ≠p`; `N_E` over a number field |
| §R29.3.3 | EllipticCurveModularityTotallyReal §§4.2, 4.4 | yes, at this head | yes | unchanged items; sections still present |
| §R29.3.3 | GL2AutomorphicRepresentationsAndTransfer R16.6.1–R16.6.2 | yes, on main | yes | unchanged items |
| §R29.3.3 | AutomorphicGaloisRepresentations §3.10 | yes, at this head | yes | unchanged item |
| §R29.3.4 | ModularForms Layer 5; §8.2 | yes, on main | yes | unchanged items; integrality and the conjugate now also by pinned declarations |

- Changed passages: two *Needs:* lines of the README (§§R29.3.3 and R29.3.4); `PROGRESS.md` and `STATUS.md` are the generated files as on `main` (the folder differs from `main` in `README.md` only). Six layers at the merge base, six at the head, none retitled, no item removed; `Suggested.lean` unchanged.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `HeckeRing.GL2.Newform.exists_χ_eq_and_qExpansion_eq_map` (`TauCeti/NumberTheory/ModularForms/Newforms/GaloisConjugate.lean`: same level and weight, character `σ∘χ`, q-expansion mapped by `σ`); `HeckeRing.GL2.Newform.isIntegral_qExpansion_coeff` (`Newforms/NumberField.lean`: `IsIntegral ℤ` of every coefficient): 2. The summability theorem that `PROGRESS.md` reports is not at the pin, so `LFunction_LSeriesSummable` is no duplicate.
- Source locators: none in the changed passages. Of the seeded sample, only "Conductor specialization" is cited by a changed passage; its locators (Serre 1970 n° 2.4; Brumer–Kramer §6, (6.1), p. 243; DDT Proposition 2.12, p. 57) were read by the previous review and its text is unchanged.
- Cross-roadmap citations resolved: the 6 rows above.
- Dependency check: `depcheck: 24 roadmaps, 111 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` gives 12 `sorry` warnings and nothing else; no `set_option`, no sorry'd data. All automatic checks passed; the one note (a bare `import Mathlib`) is form and is not raised.
- Pull request text: "EllipticCurveModularity: R29.1 → 4, R29.3 → 5" and "Text is moved, not rewritten, except the *Needs:* paragraphs" agree with the head: the two repaired lines are *Needs:* paragraphs. Every file the pull request changes lies in one of its own roadmap folders or family indexes.

Overlap check: read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, AlgebraicModularFormsAndSerreWeights, EllipticCurveModularityTotallyReal; the change adds no object and nothing is owned twice (TotallyReal §4.4 owns the endpoint that §R29.3.3 specialises at `K=ℚ`; NeronModelsAndSemistableAbelianVarieties §5.3a owns the conductor). The one other open pull request changing this folder (the core-roadmap marking) merges cleanly and drops no cited id.

Source independence: changed passages only: 2 changed passages (two *Needs:* lines) hold citations and declaration names, no source prose; compared with 0 sources, none shared. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline is the modularity theorem for elliptic curves over ℚ with its equivalent forms (newform of level N_E, J₀ quotient, parametrisation, functional equation), as in Serre 1987 §4.6 and Darmon–Diamond–Taylor 2007 §3.6; existence is the `K=ℚ` case of EllipticCurveModularityTotallyReal §4.4. Rests on the README and that supplier's text.

## Not verifiable

- Silverman, AEC, and Cremona §§2.6–2.7 (cited in untouched text of the changed sections): no legal copy is held for this roadmap; not needed for the change.

## Source issues

- none

## For the human reviewers

- none
