# Review of ArithmeticGaloisRepresentations (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `a7a9df2`, and this round read the pull request's title and description against the head. The description agrees with the head for this folder: its one change against `main` is the cell of the ownership table that cites PadicPeriodRings (`README.md`, line 5350), and all 33 section ids of that cell still exist in PadicPeriodRings at this head, with the subjects the cell names and in agreement with the description's migration table. No finding; three small corrections and one format note, all carried from the previous review and all in text this pull request does not touch, none blocking. One decision of the human reviewers was applied; nothing else is left for a human to decide.

## C01 — Untouched text: `AbsoluteValue.toValuation` (`README.md`, §2.1 *Absolute-value places*, line 1176) is in neither library

The sentence gives the valuation of a finite place as "`AbsoluteValue.toValuation`, defined for every nonarchimedean real absolute value", in the indicative, beside names that are library declarations. Neither pinned library has a declaration of that name, so a reader who searches for it finds nothing. Saying that the target defines it would settle it. For a separate pull request.

## C02 — Untouched text: four declarations cited as library declarations (`README.md`, §2.1, lines 1210–1211 and 1243–1244) are not at the pins

`NumberField.nonempty_setOf_liesOver_infinitePlace`, `NumberField.exists_smul_eq_of_liesOver_infinitePlace`, `AbsoluteValue.isNonarchimedean_iff_of_liesOver` and `NumberField.isInfinitePlace_iff_of_liesOver` occur nowhere in Tau Ceti or Mathlib at the pins. Either say that they are in Tau Ceti after the pin, or move the pin when the roadmap is next built. For a separate pull request.

## C03 — Untouched text: the supplier SubspaceTheorem (`README.md`, §2.1 *Needs:*, line 1235) appears in no supplier contract

The *Needs:* line consumes SubspaceTheorem §§0.1 and 0.2, and that is the only mention of the roadmap in the README. A short `### From TauCetiRoadmap.SubspaceTheorem` under `## Exact supplier contracts`, naming the two sections and what is assumed of each, would close it. For a separate pull request.

## N01 — Untouched text: the References entry for Neukirch (`README.md`, line 5902) lists only Ch. VII

§2.1 cites Neukirch Ch. I and Ch. II, while the entry gives "Ch. VII, §§7–8" only.

## Previous findings

- The previous review (of `a7a9df2`) had no finding. Its small corrections C01, C02, C03 and its format note N01 concern text this pull request does not touch; they stand at this head and are written again above under the same numbers.

## Verified sound

| Statement | Instances and computed values | Result |
| --- | --- | --- |
| Ownership cell (line 5350): PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | Headings at this head: 9+8+3+6+3+4 = 33 sections, all present; PadicPeriodRings has 42 numbered sections in 8 layers, as the description says. | Every id resolves |
| Cell against the description's migration table | main's "§§1.1–1.5, 2, 4.1–4.3": 1.1–1.4 → 1.1–1.9; 1.5 → 3.1–3.3; 2 → 2.1–2.8; 4.1 → 3.1–3.3, 5.1–5.6; 4.2 → 6.1–6.3; 4.3 → 7.1–7.4. Old §3 and §1.6 uncited before; Layer 4 and §§0.4–0.6 uncited now. | Same subjects cited |
| Cited statement, PadicPeriodRings §1.9: `H⁰`, `H¹(G_K, C_K(i))` | `K = ℚ_p`, `p` odd, `χ(γ_m) = 1 + p^m`: `i = 1` gives `p^m ≠ 0`, invertible, both groups 0; `i = 0` gives 0, `H⁰ = K`, `H¹ = K·log χ`. `p = 2`, `m = 2`: `5 − 1 = 4 ≠ 0`. | Holds |
| Cited statement, PadicPeriodRings §7.4, Check on `ℚ_p(n)` | `g(t⁻ⁿ) = χ(g)⁻ⁿ t⁻ⁿ` against `g·e = χ(g)ⁿ e`: product invariant; `φ(t⁻ⁿ) = p⁻ⁿ t⁻ⁿ`; `t⁻ⁿ ∈ Fil⁻ⁿ ∖ Fil⁻ⁿ⁺¹`, jump `−n`. `φ(t) = pt ≠ t`, so the kernel is the constants. | Consistent |

The rows for the roadmap's untouched statements stand as in the previous review, of `a7a9df2`.

- Pull request text against the head: 14 statements of the description checked (merge base `e13c39f`; 8 layer titles; 42 sections; the migration table's new section numbers against the headings; §7.3 owning the implications and its import by PadicHodgeTheory §§3.3, 3.5 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P5; §7.2 imported by PadicHodgeTheory §3.1; PadicLocalLanglandsForGL2Qp §0.2; NoncommutativeAndEquivariantIwasawa §F.6; the Colmez locator in §5.6; the revision `f98bd9c`; "two READMEs" in the last repair; every `Suggested.lean` change of the pull request confined to comments; nothing changed outside `TauCetiRoadmap/`). None contradicted. The counts of the open-pull-request audit and of the validation tools were not recomputed.
- Cross-roadmap citations resolved: 33 section ids of PadicPeriodRings at this head; the cell is the folder's only mention of PadicPeriodRings; `Suggested.lean` has none.
- Record: against the merge base no layer, heading, item or Lean declaration is removed, retitled or added (7 layers at both); `Suggested.lean` is identical to the merge base.
- Source locators: no changed passage; no target of the seeded sample lies in changed or affected text; the README flags no locator as unverified.
- Library declarations: the five names of C01 and C02 searched again in the pinned Mathlib and Tau Ceti, absent.
- Dependency check: `depcheck: 45 roadmaps, 167 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 20 `declaration uses sorry` warnings and nothing else. Automatic checks: all passed.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties; each cites this roadmap for its Galois-representation objects and leaves period rings to PadicPeriodRings and PadicHodgeTheory, as the cell does; nothing shared. The eight open pull requests that conflict with this one do so in other folders' files, not in this folder; the description names them and the order.

Source independence: changed passages only; 0 passages changed since `a7a9df2` (the one changed cell against `main` is a list of section numbers, no prose from any source), 0 sources, none shared; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap supplies the Galois-representation language (Frobenius polynomials, Weil–Deligne representations, conductors, image conditions) in which Serre's modularity conjecture (Khare–Wintenberger 2009) and automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021) are stated; rests on the README's summary and its cited sources.

## Not verifiable

- The description's counts for its audit of open pull requests and its validation tools (406 pull requests, 309 files, 977 roadmaps, 2,326 citations): not recomputed here.
- The sources behind PadicPeriodRings §§1.9 and 7.4 (Fontaine–Ouyang, Brinon–Conrad, Colmez–Fontaine) belong to that folder's review and were not read here.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new numbering of PadicPeriodRings was applied: the cell at `README.md` line 5350 cites the new numbers, each resolves to the section stating what is cited, and the head does nothing beyond that in this folder.
