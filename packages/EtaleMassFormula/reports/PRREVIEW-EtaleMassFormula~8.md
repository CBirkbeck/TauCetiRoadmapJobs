# Review of EtaleMassFormula (pull request #1820 at 758c04f)

**Verdict:** accepted

**Summary.** Accepted: no finding. Since the head read last time (`3be13a5`) the branch was rebased on main; `README.md` and `Suggested.lean` are byte-identical, and the only change in the folder is the generated `STATUS.md` and `PROGRESS.md` that main now carries. `Suggested.lean` still elaborates with its 23 `sorry` warnings only, the dependency check is clean, and the supplier citations still resolve against MassFormula as revised on main. There are six small corrections (the five of the previous review, which this head does not take up, and a description that still says the branch is stacked on #1818) and three format notes, none blocking. For the humans: Bhargava's published article could not be read.

## C01 — The description still says the branch is stacked on #1818 and names commits that are no longer in it

"**Stacked on #1818.** This branch contains #1818, so until #1818 merges, this diff also shows #1818's changes … They are in commits b9fab3a and 3be13a5." #1818 is on main (commit `7e8b8aa`, "EtaleMassFormula: address post-merge reviews (#1818)"), and the branch is now two commits on top of main, `fc7f382` and `758c04f`; its diff against main is Layer 4 alone (`README.md` +194, `Suggested.lean` +178, seven headings and seventeen declarations added, none removed). A reader looking for `b9fab3a` or `3be13a5` in the branch finds neither.

Replace the paragraph by, for example: "Rebased on main after #1818 merged; the diff is Layer 4 only: the `## Layer 4` section, its Long horizon, Conventions, References and Mathlib-contract entries, and the Layer 4 declarations in `Suggested.lean` (commits fc7f382 and 758c04f)."

## C02 — The LocalFieldsRamification contract names three layers that roadmap does not have

Not taken up since the previous review. "Layer 2 (unramified extensions and Frobenius)", "Layer 3 (the discriminant)" and "Layer 0 (residue degree and the structure adapters)" in the supplier contracts (README lines 573, 586, 593) lead a reader to other subjects: `Completed/LocalFieldsRamification/README.md` on main has Layer 0 "complements on the native carriers" (line 299), Layer 1 "lower breaks of cyclic `p`-power extensions" (line 367) and Layer 2 "the Hasse–Arf theorem" (line 476), and no Layer 3. What is consumed is listed there under "From Tau Ceti" (line 151) and "Names imported by other roadmaps" (line 591).

Drop the three labels or point to "Names imported by other roadmaps", keeping the three groups of Tau Ceti names.

## C03 — The orbit count of §1.3 closes in one step from the pinned theorem, so as a target it asks an implementer for nothing

Not taken up. `ncard_isomorphic_mul_natCard_algEquiv_eq_finrank` (`Suggested.lean` line 272) is `IntermediateField.ncard_isomorphic_mul_natCard_algEquiv_of_isSepClosed K L (SeparableClosure K)` (`TauCeti/FieldTheory/IntermediateField/Isomorphic.lean` at the pin, unchanged), as the README (line 226) and the docstring already say. In the Lean file, either mark it as a sanity check that the general theorem specialises to this carrier, or let it leave the file; §1.3 keeps its statement.

## C04 — Two definitions of `Suggested.lean` are definitions the pinned Tau Ceti already has

Not taken up. `homMulAction` (line 170) is `AlgEquiv.mulActionAlgHom` (`TauCeti/Algebra/GroupAction/AlgHom.lean`, postcomposition on `L →ₐ[K] M`), and `intermediateFieldDiscriminantExponent` has the body of `IntermediateField.discriminantExponent` (`TauCeti/NumberTheory/LocalField/MassFormula/Basic.lean`). §0.4 does not name the first. Name `AlgEquiv.mulActionAlgHom` in §0.4 and in the Tau Ceti contract; for the weight, import the library's definition or keep the copy with its docstring.

## C05 — §0.4 derives the correspondence between étale algebras and Galois sets without naming the pinned equivalence

Not taken up. The pinned Tau Ceti has `TauCeti.galoisFiber K Ω : (FiniteEtale K)ᵒᵖ ⥤ ContAction FintypeCat Gal(Ω/K)` and proves it an equivalence (`TauCeti/RingTheory/Etale/Galois.lean`); the README does not mention it, so an implementer may prove the classification again. Add it to the *Needs* line of §0.4 and to the supplier contracts as an available input; the elementary route may stay as the sketch.

## C06 — The last Check of §4.5 holds for `n ≥ 1` only

Not taken up. "`K = 𝔽_2((t))`, `m = 2`: infinitely many wreath Galois sets" (README line 495) leaves `n` free, and for `n = 0` there is exactly one (the §4.1 Check says so). Write "for `n ≥ 1`".

## N01 — Four theorem statements open an instance inside the statement

`GaloisSet.finrank_fixedField_stabilizer`, `GaloisSet.discriminantExponent_of_isTransitive`, `tsum_isTransitive` and `WreathGaloisSet.natCard_base_fibre` (`Suggested.lean` lines 124, 145, 161, 484) write `letI := ρ.mulAction` inside the statement. The statements are right; a named definition for the fixed field of the stabilizer of a point would let them be stated without it. Offered, not required.

## N02 — The *Needs* line of §4.3 omits §4.1 and §4.2

The fibre count is stated on the wreath carrier of §4.1 and on a Galois set over `L` of §4.2, but its *Needs* line (README line 427) lists only 0.2 and two Mathlib declarations.

## N03 — Line length

30 lines of the README exceed 100 characters, and so do lines 74, 272 and 344 of `Suggested.lean`.

## Questions for the author

- The locator for the general local field is "the Appendix" of Bhargava's article (README lines 338, 624), with "Thm. 1.1, Props. 2.1–2.3, eqs. (2.1)–(2.4)". The article is behind the publisher's paywall, and the two texts I could read cite it as "Theorem 1", "Proposition 1" and "Section 8.2". Was the numbering read from the published text?
- `## Scope and ownership` (README line 544) hands "the archimedean mass" to the arithmetic statistics roadmaps; a search of those roadmaps finds no statement of it. Which section owns it?

## Previous findings

- none — the previous report (at `3be13a5`) had no finding; its five small corrections stand as C02–C06 and its three format notes as N01–N03, since `README.md` and `Suggested.lean` did not change.

## Verified sound

The diff since `3be13a5` changes no statement: it is the generated `STATUS.md` (32 lines) and `PROGRESS.md` (7 lines) that came with the rebase on main. The row below is for the statements that changed text cites.

| statement | instances | values computed on each side | result |
|---|---|---|---|
| 3.3 `etaleMass_eq`, as `STATUS.md` now cites it (`M_2 = 1 + q⁻¹`, `M_3 = 1 + q⁻¹ + q⁻²`) | `n = 2`, `n = 3`; `n = 2` over `ℚ_2` directly | `q(0,2)+q(1,1)x+q(2,0)x² = 1 + x`; `1 + x + x² + 0·x³`; `1/2 + 1/2 + (2/4 + 4/8)/2 = 3/2 = 1 + 2⁻¹` | holds; agrees with README §3.3 |
| 2.3 transitive mass `q^{−f(e−1)}/f`, as `STATUS.md` cites it | `(f,e) = (1,2)` over `ℚ_2`; `(2,1)` | `(2·2⁻² + 4·2⁻³)/2! = 1/2 = 2⁻¹/1`; one field, `1/2` | holds |

The rows for all other statements stand as in the previous review, of `3be13a5`.

- Folder diff `3be13a5..758c04f`: `PROGRESS.md` +7, `STATUS.md` +16 −16; `README.md`, `Suggested.lean`, `metadata.toml`, `lake-manifest.json` unchanged (Tau Ceti pin still `2fd255d`). The pull request changes nothing outside the folder; against main it changes `README.md` and `Suggested.lean` only, and removes no heading, layer or declaration.
- The Tau Ceti proofs `STATUS.md` reports (to `d25d526`, 24 November) are later than the pin (`2fd255d`, 4 November): the pinned library has no `NumberTheory/LocalField/EtaleMassFormula` folder, so no statement of `Suggested.lean` is proved at the pin beyond C03. The generated coverage block lists Layers 0–3 and its "Long horizon" line describes main's README; both are regenerated by the progress tools.
- Cross-roadmap citations resolved again, because MassFormula was revised on main since the last review: `## Layer 4: the mass formulas` (README line 265, anchor kept), `## Layer 0: the counting invariants` (line 100), `tsum_one_div_natCard_residueField_pow_wildExponent` and `ncard_isomorphic_mul_natCard_algEquiv` (`Suggested.lean` lines 238, 255), and its hand-over of Bhargava's formula to this roadmap (lines 32–33, 337–340). LocalFieldsRamification on main: layers at lines 299, 367, 476 (C02).
- Library declarations reopened at the pin: `IntermediateField.ncard_isomorphic_mul_natCard_algEquiv_of_isSepClosed`, `AlgEquiv.mulActionAlgHom`, `TauCeti.galoisFiber`.
- Dependency check output: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 23 `declaration uses sorry` and nothing else.
- Automatic checks: all pass except the note on `letI` in four statements, kept as N01.
- Overlaps: no other open pull request changes this roadmap, no cited id is dropped, no second copy.

Overlap check: read MassFormula (main, as revised), PadicExtensionFamilies (main and its open revision), LocalFieldsRamification (main); shared objects: the discriminant exponent of a subextension, Serre's formula and the totally ramified orbit count, owner MassFormula (cited); the classification by unramified part, owner this roadmap (PadicExtensionFamilies cites it); unramified extensions, residue degree and the discriminant tower law, owner LocalFieldsRamification (cited).

Source independence: changed passages only; 0 passages compared, since the change adds no roadmap prose (`README.md` and `Suggested.lean` are identical to `3be13a5`); largest share wood2008, 9 of 18 bracketed citations, and the arrangement was not compared again (no layer added, removed or reordered since). Bhargava 2007 could not be read; wording and arrangement were not compared with it.

Research link: The summit of Layer 3 is the mass formula of Bhargava (2007), the local input to his density heuristics for number-field discriminants; Layer 4 states its extensions by Kedlaya (2007) to `W(B_n)` and Wood (2008) to `S_m ≀ S_n`. Rests on the README's references and on kedlaya2007b and wood2008 as read.

## Not verifiable

- Bhargava 2007 (IMRN rnm052): the publisher's page refuses access and no open or author copy was found; "Props. 2.1–2.3", "(2.1)–(2.4)" and "the Appendix" are unchecked. Its statements are confirmed through kedlaya2007b (Thm. 1.1, Remark 4.1) and wood2008.
- Serre 1978: not re-read; consumed through the mass formula roadmap and Tau Ceti's proved theorem.
- The seeded sample falls in no changed passage, so no source locator was re-read in this round.

## Source issues

- none

## For the human reviewers

- **Not tested.** Bhargava 2007 (IMRN rnm052) carries the located citations of README §§2.3 and 3.1–3.3; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
