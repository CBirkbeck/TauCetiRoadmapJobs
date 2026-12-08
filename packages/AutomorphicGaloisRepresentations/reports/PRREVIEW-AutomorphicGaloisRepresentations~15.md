# Review of AutomorphicGaloisRepresentations (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review: the folder has not changed since `a7a9df2`, and the round reads the pull request's title and description against this head. The three citations of PadicPeriodRings in this README still point, under the new numbering, to sections that state what is cited, although the PadicPeriodRings README itself changed since the last round; the description's statements that bear on this folder agree with the head. No finding, no small correction and no format note. One question of ownership in untouched text is left for a human, as before.

## Previous findings

- none: the previous report (of `a7a9df2`) had no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.5 *Needs:* line, PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 (cited by the description's migration table) | `T=ℤ_p(−1)` | §0.5 Check: Frobenius `q ≡ p mod π`, jump 1. PadicPeriodRings §7.3 Check at this head: `ℚ_p(1)` has period `t⁻¹`, `φ=p⁻¹σ`, jump −1; dual gives `t`, `φ=pσ`, jump +1 | same convention | none |
| §0.4 *Needs:* line and the supplier contract “period rings, topologies, actions, invariant functors and dimension predicates” | each noun against a section heading at this head | rings §§3.1, 5.1–5.5; topologies §§3.2, 5.6; functors §§6.1–6.3 (`D_cris`, `D_st`, `D_dR` defined in 6.1); dimension equality for continuous finite-dimensional `V` in §7.3; bounds §7.2 | each has a provider | none |
| Description: “eight layers with 42 numbered sections” | count of `###` sections per layer | 6+9+8+3+3+6+3+4 = 42; layers 0–7, titles as the description lists them | agrees | none |
| Description: migration rows for main's §§4.1–4.3 | the three rows against this folder's diff | §4.1 → §§3.1–3.3, 5.1–5.6; §4.2 → §§6.1–6.3; §4.3 → §§7.1–7.4; this folder's three citations read exactly §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | agrees | none |
| `fixedSquarefreeForm_ordinary_density_one` (§7.7), untouched | elaborated type | `∀ {N} [NeZero N] (f : Newform N 2), Squarefree N → f.χ = 1 → HasNaturalDensity (ordinaryGoodPrimes f) 1` | unchanged | none |

The rows for untouched statements stand as in the previous review, of `a7a9df2`.

- Folder change since `a7a9df2`: 0 lines. Against the merge base `e13c39f`: 6 lines (3 insertions, 3 deletions) in the README, the three citations above; 8 layers at the base, 8 at the head; no heading or Lean declaration removed, added or retitled.
- Cross-roadmap citations resolved: 16 section ids of PadicPeriodRings (3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4), each a heading of that README at this head; the README has no other citation of PadicPeriodRings and `Suggested.lean` none.
- Pull request text, sentences checked against the head (12): the layer list and the count of 42 sections; the base `e13c39f`; the three migration rows used here and the rows for main's §§1.3–1.6, 2, 3; §5.6 carrying the Colmez §III.2 example; §7.3 owning crystalline ⇒ semistable ⇒ de Rham, imported by PadicHodgeTheory §§3.3, 3.5 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P5; the `Frac W(𝔽_p(s)^perf)` test (§7.3 Checks); the companion sequence attributed to NoncommutativeAndEquivariantIwasawa §F.6 in SelmerLengthBoundsAndLocalLifting; no `DerivedModuleAlgebra §1.T.1` citation left in PadicPeriodRings (2 on main, 0 at head); the five changed `Suggested.lean` files differ in comment text only. None is contradicted; the sentence “updates the affected roadmap and Suggested.lean citations” and the migration table state the whole change to this folder.
- Changes outside the folder: every one of the 48 files the pull request changes against `origin/main` lies in a roadmap folder that is the pull request's own; none elsewhere.
- Dependency check: `depcheck: 45 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: exit 0, the only warning `declaration uses sorry` (line 89). The padding probe and the downstream-use check were not repeated: the folder is unchanged.
- Source locators: none in a changed passage (there is none); the fifteen sampled targets lie in untouched text and were not reopened.
- Other open pull requests that change this roadmap (#4186, #4189, #4349, #4355, #4396, #4628, #4629): their conflicts with this pull request lie in other folders, none in this one.

Overlap check: read QuaternionicModularForms, SerreWeightAndLevelOptimisation, ClassicalSerreModularity (on main) and PadicFamilies (open); nothing changed in this folder, so nothing newly shared. Period rings and invariant functors: PadicPeriodRings (cited, not restated). In untouched text, analytic quaternionic forms, the compact operator and classicality stand both in §§0.2a–0.2f here and in QuaternionicModularForms Layers 1–5 (see the last section).

Source independence: changed passages only: 0 passages compared with 0 sources (the folder has no changed passage since `a7a9df2`; the three lines changed against main hold section numbers of another roadmap and no source wording); none shared. The arrangement was not compared: no layer is added, removed or reordered.

Research link: Galois representations of Hilbert modular forms and their local properties: Deligne–Serre 1974 (weight one), Carayol 1986 (existence, compatibility away from ℓ), Scholl 1990 (motives), Saito 1997 and Kisin 2008 (compatibility at ℓ), Skinner's Documenta note (remaining cases by p-adic families); from the README's summary and sources.

## Not verifiable

- The description's counts from the author's own tooling (977 roadmaps validated, 2,326 external citations resolved, 406 open pull requests audited) were not recomputed; they state nothing about this folder.
- The texts earlier rounds could not read (Jacobs's thesis for §§0.2a and 0.2d; the printed page of Skinner's Annals article for §§7.6–7.7; Saito 1997, recorded as uncertified) concern untouched text and were not reopened.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new numbering of PadicPeriodRings was applied: this folder's three citations were checked by subject against the new sections, and the numbers of main were not asked for.
- Ownership, untouched text: README §§0.2a–0.2f here and QuaternionicModularForms Layers 1–5 (on main; its scope section claims them, and its consumer list names §0.3 here) state the same analytic quaternionic forms, compact operator and classicality. This pull request changes neither.
