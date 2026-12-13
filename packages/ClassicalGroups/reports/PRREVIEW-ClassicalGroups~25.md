# Review of ClassicalGroups (pull request #4629 at 233ef48)
Folder: `TauCetiRoadmap/RepresentationTheory/ClassicalGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `66d1f26`. The change cuts Layer 6A into §§6A.1–6A.6 and moves the connectedness of `GLₙ(ℂ)` and `SLₙ(ℂ)` forward into §6A.2, ahead of §6A.3, which uses it. It removes no statement, and the new *Needs:* lines give an order with no forward edge. The supplier citations, the Mathlib and Tau Ceti names in the changed lines, the dependency check and the elaboration of `Suggested.lean` (unchanged) were all checked. Accepted, with no finding. There are three small corrections: one about a *Needs:* line the change writes, and two carried over from the previous review about untouched text. There are also two format notes. Nothing is left for a human to decide.

## C01 — The *Needs:* line of §6A.3 leaves out the algebraic-group dictionary that its regularity clause uses.

§6A.3 says that the coordinate maps `H → N × G` and back are "regular inverses for closed algebraic H" (line 1411). Its rewritten *Needs:* paragraph (line 1432) cites §§6A.1–6A.2, Goursat, conjugation and quotients, but not ReductiveGroups Layers 0–3. So someone who starts from this section is not pointed to the coordinate and Hopf-ideal dictionary that regularity needs. §6A.1 lists that input for the same kind of regularity ("for regularity and topology, ReductiveGroups Layers 0–3", line 1392). The fix is to add "for regularity of the coordinate maps, ReductiveGroups Layers 0–3" to the line.

## C02 — Untouched text: README §4.2 (line 818) and the *From Tau Ceti* contract (lines 1872–1876) name three character theorems that the pinned Tau Ceti does not have.

This is carried from the previous review and is unchanged. `TauCeti.char_weylFDRepOfShape_diagramOf_diagonal_eq_sum_spechtChar`, `TauCeti.char_weylFDRepOfShape_diagonal_of_colLen_le_one` and `TauCeti.char_weylFDRepOfShape_diagonal_of_rowLen_le_one` occur nowhere at the pin. What the pin has is `TauCeti.char_weylFDRepOfShape_ofPartition_diagonal_eq_sum_spechtChar` (`TauCeti/RepresentationTheory/ClassicalGroups/WeylModule/SchurWeyl.lean`), which looks like the first theorem under a new name. It has no one-row or one-column special case. A separate pull request could name the pinned declaration instead, and describe the two special cases in prose if they are meant as targets.

## C03 — Untouched text: the *From Tau Ceti* contract (lines 1845 and 1862) gives a file that the pin does not have.

Both lines give `TauCeti/RepresentationTheory/ClassicalGroups/TensorPower.lean`. At the pin, `TauCeti.commute_permTensorAction_tensorPowerRep` and `TauCeti.char_tensorPowerRep` are both in `TauCeti/RepresentationTheory/ClassicalGroups/TensorPower/Basic.lean`. A separate pull request could change the path in both places, and could drop the `:198`-style line numbers after file names in that paragraph, since they go out of date with every change to the library.

## N01 — The new *Needs:* line of §6A.2 (line 1402) writes `SpecialLinearGroup.diagonal_transvection_induction'` without its namespace.

The full Mathlib name is `Matrix.SpecialLinearGroup.diagonal_transvection_induction'`, in `Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`.

## N02 — Some bold labels no longer fit their new headings.

The labels that open §6A.1 (line 1343) and §6A.6 (line 1558) repeat their new headings word for word. The label opening §6A.4, "Category and complete classification" (line 1444), names a classification that is now in §6A.5. One option would be to drop the two repeated labels and shorten the third to "The analytic category".

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| §6A.2: `GLₙ(ℂ)` and `SLₙ(ℂ)` connected (moved text) | n = 0, 1, 2; over ℝ as a negative control | n=0: both `{1}`; n=1: `ℂˣ` path-connected, `SL₁={1}`; n=2: `t↦[[1,t],[0,1]]` joins T to I, `diag(γ,γ⁻¹)` joins `diag(c,c⁻¹)` to I; `GL₂(ℝ)` has 2 components | holds over ℂ; the diagonal step needs `ℂˣ` connected | none |
| §6A.2 route inputs | the two Mathlib induction lemmas at the pin | `..._of_det_ne_zero` needs `det M ≠ 0`, with no nontriviality; the SL version needs `[Nontrivial ι]`, so n ≤ 1 (trivial `SLₙ`) is direct | route sound | N01 (name only) |
| §6A.3: H connected iff N connected (now uses §6A.2) | `H_det`, `H_sc`, `H_sc ∩ H_det` at n=2 | N = `SL₂` connected / `ℂˣI` connected / `{±I}` disconnected; the last agrees with §6A.5's "not connected when n≥2" | consistent | none |
| §6A.3: coordinate product `(a,h)(b,k)=(ahbh⁻¹,hk)` | a=I, h=D=diag(2,1), b=T, k=I | `(ah)(bk)(hk)⁻¹ = DTD⁻¹ = [[1,2],[0,1]]`; the Check says `[[1,2],[0,1]]` | holds | none |
| §6A.4 Checks on real directions | `(I,0)` in `H_det` at n=2; `(iI,0)` in `r⁻¹(S¹)` | ratio `e^{2t}`, at t=1 `e²≠1`; ratio `e^{2it}`, modulus 1; times i gives `e^{-2}` < 1 | holds | none |
| §6A.5 headline `connected_complex_overgroup` | n = 0, 1, 2 | n=2 dims 4, 5, 7, 8 = `n², n²+1, 2n²−1, 2n²`; n=1: `H_det=Δ` (g/h=1), `H_sc=P`; `(λI,I)∈H_det` iff `λ²=1` | holds; `IsPreconnected` with `Δ ≤ H` gives connected | none |
| §6A.1 Checks on the scalar map `(g,u)↦(ug,g)` | rank 1 (3, 2/3); rank 2 (T, 2) | (2, 3) / (2, 3); (2T, T) / (2T, T); matches `scalarDiagonalMap` in Lean | holds | none |
| §6A.6 Checks on the external action | rank-one weights a=−1, b=2 | (3,2): `3⁻¹·2² = 4/3`; (3,3): 3; scalar image of (3,2) = (6,3): `6⁻¹·9 = 3/2 = u⁻¹g` | holds | none |
| Order of the sections of Layer 6A | *Needs:* edges at this head | 6A.2 → Layer 0; 6A.3 → 6A.1, 6A.2; 6A.4 → 6A.1; 6A.5 → 6A.1–6A.4; 6A.6 → 6A.1 | no forward edge or cycle | C01 (one omitted supplier) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6A.1 | ReductiveGroups Layers 0–3 | yes (§§3.1, 3.5 at this head) | yes: closed subgroups by Hopf ideals, kernels, identity components | this pull request divides only ReductiveGroups Layer 5 |
| §6A.4 | LieGroups Layers 0–2 | yes (§§0.3, 2.2, on main) | yes: one-parameter subgroups; closed-subgroup theorem and Lie algebra | unchanged citation, moved |
| §6A.5 | LieGroups Layers 0–4 | yes (§4.1) | yes: Lie subalgebras ↔ connected immersed subgroups, injective by uniqueness | unchanged citation |
| §6A.5 | ReductiveGroups Layers 0–3 | yes | yes: Hopf-ideal dictionary, kernels, components, smoothness interfaces | unchanged citation |
| §6A.6 | SemisimpleAlgebras Layers 1/3 | yes (§1.1 Schur, §3.1 density, on main) | yes | unchanged citation |

- Downstream use: `connected_complex_overgroup`, 6 clauses. G and P → Mathlib `Matrix.GeneralLinearGroup`. Δ, `H_sc`, `H_det` → §6A.1 (defined in `Suggested.lean`). Closed → Mathlib topology on units. Connected → §§6A.2–6A.3. Complex closure → §6A.4 (`pairExp` via `TauCeti.expUnit`, `realDirections`). The four-way conclusion → §6A.5.
- Record: no layer, item, Check or *Needs:* clause on `main` is removed. The one deleted sentence (the connectedness of G and `SLₙ`) is §6A.2 word for word. No layer id changes and no anchor is renamed. `Suggested.lean` is the same as on `main`.
- Library declarations opened at the pin: `Matrix.diagonal_transvection_induction_of_det_ne_zero` (`Mathlib/LinearAlgebra/Matrix/Transvection.lean`); `Matrix.SpecialLinearGroup.diagonal_transvection_induction'` (`Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`); `TauCeti.slIdeal_le_or_le_center`, which needs `(2 : K) ≠ 0` over a field (`TauCeti/Algebra/Lie/GeneralLinear/Radical.lean`); `TauCeti.isCompl_center_derivedSeries_one_matrix` and `TauCeti.slIdeal` (`.../GeneralLinear/Basic.lean`); `Subgroup.goursatFst`, `Matrix.GeneralLinearGroup.center_eq_range_scalar`, `Matrix.SpecialLinearGroup.toGLKerEquiv`.
- Cross-roadmap citations resolved: 5 (table above). No other roadmap cites a section id of Layer 6A, so the new ids break nothing.
- Source locators checked: none. Layer 6A cites no source ("no published statement is cited for them"), and none of the seeded sample falls in the changed passages. The README flags no locator as unverified.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 146 edges, 0 problem(s)`. Outside this folder the pull request changes only folders named as its own; the family index `TauCetiRoadmap/RepresentationTheory/` is unchanged.
- Elaboration: `lake env lean` on `Suggested.lean` gives 11 `declaration uses sorry` warnings and nothing else. The file is unchanged, so the one-tactic probe had nothing new to test. The elaborated types of the four Layer 6A declarations match §§6A.5–6A.6.
- Previous review (of `61d121e`, another pull request on this folder): no findings. Its C01 and C02 stand in untouched text and are C02 and C03 above.

Overlap check: read SchurWeyl, LieHighestWeight and TensorProductCombinatorics. Of these, only TensorProductCombinatorics shares objects with Layer 6A. The diagonal-overgroup classification and the restrictions are owned here (Layer 6A) and consumed by TensorProductCombinatorics §2.7. That roadmap's text on `main` still calls them gaps of ClassicalGroups (its lines 969–970 and 2598–2607), though §§6A.3, 6A.5 and 6A.6 now state them; fixing that belongs to a pull request on that roadmap. The other open pull request on this folder conflicts with this one only in another folder, and the description's merge-order paragraph gives the rule for which one rebases.

Source independence: changed passages only. 7 passages compared (the six new headings with the moved connectedness sentence, and the five rewritten or new *Needs:* paragraphs) with 0 sources: they cite none and are bookkeeping in the roadmap's own words. No layer is added, removed or reordered, so the contents were not compared. Largest share of locators in the README: Molev (arXiv:math/0211289v2), 26 of 42 mentions of a source by name. Result: independent.

Research link: the Gelfand–Tsetlin layers follow the bases surveyed by Molev (2002). Layer 6A, the changed text, supplies the subgroup and restriction comparison that TensorProductCombinatorics §2.7 combines with the Knutson–Tao hive counts of tensor multiplicities. This rests on the README's References and Downstream consumers and on TensorProductCombinatorics' README.

## Not verifiable

- none

Automatic checks set aside as false positives: the citation resolver lists ten Layer 6A names (`DiagonalOvergroups.determinantEqual` and nine more) as found nowhere, but this roadmap's own `Suggested.lean` declares each of them; the resolver does not read that file.

## Source issues

- none

## For the human reviewers

- none
