# Review of ArithmeticGaloisRepresentations (pull request #4656 at 4e8b9f1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `dbc05b1`, and this round read the pull request's title and description, as they stand now, against the head. For this folder they agree with the head: its one change against `main` is the cell of the ownership table that cites PadicPeriodRings (`README.md`, line 5350), the 33 section ids of that cell all exist in PadicPeriodRings at this head with the subjects the cell names, and they match the description's section-number correspondence. No finding; three small corrections and one format note, all carried from the previous review and all in text this pull request does not touch, none blocking. One decision of the human reviewers was applied; nothing else is left for a human to decide.

## C01 — Untouched text: `AbsoluteValue.toValuation` (`README.md`, §2.1 *Absolute-value places*, line 1176) is in neither library

The sentence gives the valuation of a finite place as "`AbsoluteValue.toValuation`, defined for every nonarchimedean real absolute value", in the indicative, beside names that are library declarations. Neither pinned library has a declaration of that name, so a reader who searches for it finds nothing. Saying that the target defines it would settle it. For a separate pull request.

## C02 — Untouched text: four declarations cited as library declarations (`README.md`, §2.1, lines 1210–1211 and 1243–1244) are not at the pins

`NumberField.nonempty_setOf_liesOver_infinitePlace`, `NumberField.exists_smul_eq_of_liesOver_infinitePlace`, `AbsoluteValue.isNonarchimedean_iff_of_liesOver` and `NumberField.isInfinitePlace_iff_of_liesOver` occur nowhere in Tau Ceti or Mathlib at the pins. Either say that they are in Tau Ceti after the pin, or move the pin when the roadmap is next built. For a separate pull request.

## C03 — Untouched text: the supplier SubspaceTheorem (`README.md`, §2.1 *Needs:*, line 1235) appears in no supplier contract

The *Needs:* line consumes SubspaceTheorem §§0.1 and 0.2, and that is the only mention of the roadmap in the README. A short `### From TauCetiRoadmap.SubspaceTheorem` under `## Exact supplier contracts`, naming the two sections and what is assumed of each, would close it. For a separate pull request.

## N01 — Untouched text: the References entry for Neukirch (`README.md`, line 5902) lists only Ch. VII

§2.1 cites Neukirch Ch. I and Ch. II, while the entry gives "Ch. VII, §§7–8" only.

## Questions for the author

- The description states a merge order only against #4629 ("Whichever PR lands second must be rebased on the first"). The index of open pull requests reports conflicts of this pull request with seven further open ones (#4172, #4186, #4189, #4349, #4355, #4396, #4628), all in files of other folders (`TauCetiRoadmap/PadicPeriodRings/README.md` among them), none in this folder. Does the same rule hold for them? I did not merge the heads myself, so this is a question. In this folder each of those heads leaves the cell at line 5350 as it is on `main`, so this pull request's cell merges with them unchanged.

## Previous findings

- The previous review (of `dbc05b1`) had no finding. Its small corrections C01, C02, C03 and its format note N01 concern text this pull request does not touch; they stand at this head and are written again above under the same numbers.

## Verified sound

| Statement | Instances and computed values | Result |
| --- | --- | --- |
| Ownership cell (line 5350): PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | Headings at this head: 9+8+3+6+3+4 = 33, all present; PadicPeriodRings has 6+9+8+3+3+6+3+4 = 42 sections in 8 layers, as the description says. | Every id resolves |
| Cell against the description's correspondence table | main's "§§1.1–1.5, 2, 4.1–4.3": 1.1–1.4 → 1.1–1.9; 1.5 → 3.1–3.3; 2 → 2.1–2.8; 4.1 → 3.1–3.3, 5.1–5.6; 4.2 → 6.1–6.3; 4.3 → 7.1–7.4. Old §§1.6, 3 uncited before; §§0.4–0.6, Layer 4 uncited now. | Same subjects cited |
| Cited statement, PadicPeriodRings §1.6 ("normalized traces"), Check on `X^{p²} − p` | `π = p^{1/p²}`, `v_M(π) = 1`, `v_M(p) = p²`: `v_M(f′(π)) = 2p² + p² − 1 = 3p² − 1`; trace ideal `p^⌊(3p²−1)/p²⌋ = p²`; `p ∉ p²𝒪`. `p = 2`: `11`, `⌊11/4⌋ = 2`. | Holds |
| Same section, Check on the unramified tower | Trace onto integers gives `x` with `Tr x = 1`, `|x| ≤ 1`: `|R_n x| = |p^{−(m−n)}| = p^{m−n}`; upper bound from `|Tr x| ≤ |x|`. | Holds |
| Cited statement, PadicPeriodRings §3.1, Check on `X² − p` | Residue field of `B_dR⁺` is `C_K`, characteristic 0: roots `±√p` have distinct residues for every `p`, including 2 (`√2 ≠ −√2`); Hensel lift unique per residue. | Holds |

The rows for the roadmap's untouched statements stand as in the previous review, of `dbc05b1`.

- Pull request text against the head: 16 statements of the description checked (merge base `0898baf`; main's five top-level sections with §§2 and 3 undivided; 8 layer titles; 42 sections; the correspondence table's new numbers against the headings; Colmez's example in §5.6; Brinon–Conrad Proposition 9.1.6 in §7.2; §7.3 imported by PadicHodgeTheory and FiniteFlatGroupsAndIntegralPadicHodgeTheory; §3.1 holding the lift and the density theorem, VectorBundlesAndIsocrystalsPartII §0.8 citing it; CstConjectureForDaggerVarieties §5.1 citing VectorBundlesAndIsocrystalsPartII §0.9; PadicLocalLanglandsForGL2Qp §0.2; NoncommutativeAndEquivariantIwasawa §F.6; the `Frac W(𝔽_p(s)^perf)` examples; five changed Lean files, identical to main once comments and whitespace are stripped; 1,001 roadmaps with metadata; no generated progress report or list changed). None contradicted. The count of 2,359 parsed citations was not recomputed.
- Change outside the listed folders: none; the 51 files the pull request changes against `main` all lie in the folders named as its own.
- Cross-roadmap citations resolved: 33 section ids of PadicPeriodRings at this head; the cell is the folder's only mention of PadicPeriodRings; `Suggested.lean` has none.
- Record: against the merge base no layer, heading, item or Lean declaration is removed, retitled or added (7 layers at both); `Suggested.lean` is identical to the merge base.
- Source locators: no changed passage; no target of the seeded sample lies in changed or affected text; the README flags no locator as unverified.
- Library declarations: the five names of C01 and C02 searched again in the pinned Mathlib and Tau Ceti, absent.
- Dependency check: `depcheck: 50 roadmaps, 207 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 20 `declaration uses sorry` warnings and nothing else. Automatic checks: all passed.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties; each cites this roadmap for its Galois-representation objects and leaves period rings to PadicPeriodRings and PadicHodgeTheory, as the cell does; nothing shared. No open pull request drops an id this README cites, and this pull request drops no id of this roadmap.

Source independence: changed passages only; 0 passages changed since `dbc05b1` (the one changed cell against `main` is a list of section numbers, no prose from any source), 0 sources, none shared; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap supplies the Galois-representation language (Frobenius polynomials, Weil–Deligne representations, conductors, image conditions) in which Serre's modularity conjecture (Khare–Wintenberger 2009) and automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021) are stated; rests on the README's summary and its cited sources.

## Not verifiable

- The description's count of 2,359 parsed external citations of PadicPeriodRings: not recomputed here.
- Whether the seven further open pull requests conflict with this one: taken from the index of open pull requests, not from a merge of the heads (hence a question, not a correction).
- The sources behind PadicPeriodRings §§1.6 and 3.1 (Fontaine–Ouyang, Brinon–Conrad, Colmez) belong to that folder's review and were not read here.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new numbering of PadicPeriodRings was applied: the cell at `README.md` line 5350 cites the new numbers, each resolves to the section stating what is cited, and the head does nothing beyond that in this folder.
- The decision of 2026-12-08 on VectorBundlesAndIsocrystalsPartII §0.8 does not bear on this folder: it cites neither the lift nor the density theorem; its cell cites PadicPeriodRings §3.1 for the de Rham foundations only.
