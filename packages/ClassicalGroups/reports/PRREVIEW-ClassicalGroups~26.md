# Review of ClassicalGroups (pull request #4629 at 84083f4)
Folder: `TauCetiRoadmap/RepresentationTheory/ClassicalGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `66d1f26`. The change cuts Layer 6A into §§6A.1–6A.6 and moves the connectedness of `GLₙ(ℂ)` and `SLₙ(ℂ)` into §6A.2, ahead of §6A.3, which uses it; the statements, the new *Needs:* lines, their supplier citations, the library names in the changed lines, the dependency check and the elaboration of `Suggested.lean` (unchanged) were checked, and the folder is the same as at the head the previous review read. Accepted, with no finding. There are three small corrections (one on a *Needs:* line the change writes, two on untouched text) and two format notes; nothing is left for a human to decide.

## C01 — The *Needs:* line of §6A.3 leaves out the algebraic-group dictionary that its regularity clause uses.

§6A.3 says the coordinate maps `H → N × G` and back are "regular inverses for closed algebraic H" (line 1411). Its rewritten *Needs:* paragraph (line 1432) lists §§6A.1–6A.2, the Goursat kernels, conjugation and quotients, but not ReductiveGroups Layers 0–3, so an implementer who starts from this section is not pointed to the coordinate and Hopf-ideal dictionary in which "regular" and "closed algebraic" are defined. §6A.1 names that input for the same kind of claim ("for regularity and topology, ReductiveGroups Layers 0–3", line 1392). Adding "for regularity of the coordinate maps, ReductiveGroups Layers 0–3" to the line repairs it.

## C02 — Untouched text: README §4.2 (line 818) and the *From Tau Ceti* contract (lines 1870–1876) name three character theorems that the pinned Tau Ceti does not have.

`TauCeti.char_weylFDRepOfShape_diagramOf_diagonal_eq_sum_spechtChar`, `TauCeti.char_weylFDRepOfShape_diagonal_of_colLen_le_one` and `TauCeti.char_weylFDRepOfShape_diagonal_of_rowLen_le_one` occur nowhere at the pin. The pin has `TauCeti.char_weylFDRepOfShape_ofPartition_diagonal_eq_sum_spechtChar` (`TauCeti/RepresentationTheory/ClassicalGroups/WeylModule/SchurWeyl.lean`), which appears to be the first under another name, and no one-row or one-column special case. For a separate pull request: name the pinned declaration, and describe the two special cases in prose if they are meant as targets.

## C03 — Untouched text: the *From Tau Ceti* contract (lines 1845 and 1862) gives a file that the pin does not have.

Both lines give `TauCeti/RepresentationTheory/ClassicalGroups/TensorPower.lean`; at the pin `TauCeti.commute_permTensorAction_tensorPowerRep` and `TauCeti.char_tensorPowerRep` are in `TauCeti/RepresentationTheory/ClassicalGroups/TensorPower/Basic.lean`. A separate pull request could correct the path in both places and drop the line numbers written after file names there (`:198`, `:49`, `:93,132`), which drift with the library.

## N01 — The *Needs:* line of §6A.2 (line 1402) writes `SpecialLinearGroup.diagonal_transvection_induction'` without its namespace.

The Mathlib name is `Matrix.SpecialLinearGroup.diagonal_transvection_induction'` (`Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`).

## N02 — Three bold labels no longer fit the headings above them.

The labels opening §6A.1 (line 1343) and §6A.6 (line 1558) repeat their new headings word for word, and the label opening §6A.4, "Category and complete classification" (line 1444), names a classification that now stands in §6A.5. The two repeated labels could go and the third could read "The analytic category".

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| §6A.2: `GLₙ(ℂ)`, `SLₙ(ℂ)` connected (moved sentence) | n = 0, 1, 2; ℝ as negative control | n=0: both `{1}`; n=1: `ℂˣ` connected, `SL₁={1}`; n=2: `t↦[[1,t],[0,1]]` joins T to I; `GL₂(ℝ)` has 2 components | holds over ℂ | none |
| §6A.2 route inputs at the pin | the two induction lemmas | GL lemma: hypothesis `det M ≠ 0` only; SL lemma: `[Nontrivial ι]`, so n ≤ 1 (trivial group) is direct | route sound | N01 |
| §6A.3: H connected iff N connected | `H_det`, `H_sc`, `H_sc ∩ H_det` at n=2 | N = `SL₂` connected / `ℂˣI` connected / `{±I}` not; agrees with §6A.5 "NOT connected when n≥2" | consistent; uses G connected (§6A.2) | none |
| §6A.3 transported product | a=I, h=D=diag(2,1), b=T, k=I | `DTD⁻¹ = [[1,2],[0,1]]` / Check states `[[1,2],[0,1]]` | holds | none |
| §6A.3: `N_P(Δ)=H_sc`; `N_P(H_sc)=H_sc` for n≥2 | (a,b) with c=b⁻¹a | `aga⁻¹=bgb⁻¹ ∀g` iff c central; `[c,g]∈μₙ·I`, continuous on connected G, so trivial | holds (second uses §6A.2) | none |
| §6A.4 Checks on real directions | `(I,0)` in `H_det`, `(iI,0)` in `r⁻¹(S¹)`, n=2 | ratio `e^{2t}`, `e²≠1` at t=1; ratio `e^{2it}`, modulus 1; times i: `e^{-2}<1` | holds | none |
| §6A.5 four subalgebras / `connected_complex_overgroup` | n = 0, 1, 2 | ideals of `gl₂`: 0, ℂI, `sl₂`, `gl₂`; dims 4, 5, 7, 8 = `n², n²+1, 2n²−1, 2n²`; n=1: `H_det=Δ`, `H_sc=P`; `(λI,I)∈H_det` iff `λ²=1` | holds | none |
| §6A.5 new *Needs:* item `TauCeti.slIdeal_le_or_le_center` | hypothesis at the pin | needs `(2 : K) ≠ 0`; over ℂ, 2 ≠ 0 | usable as cited | none |
| §6A.6 Checks (uses §6A.1 maps) | rank-one weights a=−1, b=2 | (3,2): `3⁻¹·2² = 4/3`; (3,3): 3; image of (g,u)=(3,2) is (6,3): `6⁻¹·9 = 3/2` | holds | none |
| Order of §§6A.1–6A.6 | *Needs:* edges at this head | 6A.2→Layer 0; 6A.3→6A.1, 6A.2; 6A.4→6A.1; 6A.5→6A.1–6A.4; 6A.6→6A.1 | no forward edge | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6A.1 | ReductiveGroups Layers 0–3 | yes (Layers 0–3, §§3.1–3.5 at this head) | yes: Hopf ideals and closed subgroups, kernels, quotients, identity components | this pull request divides only ReductiveGroups Layer 5 |
| §6A.4 | LieGroups Layers 0–2 | yes (§§0.3, 2.1, 2.2 on main) | yes: one-parameter subgroups, the Lie subalgebra of a subgroup, closed-subgroup theorem | citation unchanged |
| §6A.5 | LieGroups Layers 0–4 | yes (§§3.2, 4.1) | yes: subalgebra–immersed-subgroup correspondence, injectivity on connected groups | citation unchanged |
| §6A.5 | ReductiveGroups Layers 0–3 | yes | yes: coordinate/Hopf-ideal dictionary, kernels, components | citation unchanged |
| §6A.6 | SemisimpleAlgebras Layers 1/3 | yes (§1.1 Schur, §3.1 density, on main) | yes | citation unchanged |

- Downstream use: `DiagonalOvergroups.connected_complex_overgroup`, 6 clauses: G, P → Mathlib `Matrix.GeneralLinearGroup`; Δ, `H_sc`, `H_det` → §6A.1; closed → Mathlib topology on units; connected → §§6A.2–6A.3; complex closure → §6A.4; the four-way conclusion → §6A.5.
- Record: against the README at `66d1f26` no layer, item, Check or heading is removed and no layer id changes; the one deleted sentence is §6A.2 word for word; `Suggested.lean` is unchanged. Previous review (at `233ef48`): no findings; the folder has not changed since, so its C01–C03, N01, N02 stand as above.
- Library declarations opened at the pin (8): `Matrix.diagonal_transvection_induction_of_det_ne_zero` (`Mathlib/LinearAlgebra/Matrix/Transvection.lean`), `Matrix.SpecialLinearGroup.diagonal_transvection_induction'`, `Subgroup.goursatFst` and `normal_goursatFst` (`Mathlib/GroupTheory/Goursat.lean`), `Matrix.GeneralLinearGroup.center_eq_range_scalar`, `Matrix.SpecialLinearGroup.toGLKerEquiv`, `Matrix.ProjGenLinGroup`, `TauCeti.slIdeal_le_or_le_center` (`TauCeti/Algebra/Lie/GeneralLinear/Radical.lean`), `TauCeti.isCompl_center_derivedSeries_one_matrix`.
- Cross-roadmap citations resolved: 5 (table) and TensorProductCombinatorics §2.7 (exists). No roadmap in the tree cites a section id of Layer 6A.
- Source locators checked: 0. Layer 6A cites no source, none of the seeded sample falls in the changed passages, and the README flags no locator as unverified.
- Automatic checks: all passed. Dependency check output: `depcheck: 29 roadmaps, 122 edges, 0 problem(s)`. Changes outside the folder are all in folders named as the pull request's own; the family index is unchanged.
- Elaboration of `Suggested.lean`: 11 `declaration uses sorry` warnings, nothing else. The file equals `main`'s, so the one-tactic probe and the signature comparison had nothing new to test.
- Pull request text: "RepresentationTheory/ClassicalGroups: 6A → 6" and "Text is moved, not rewritten, except the *Needs:* paragraphs" both agree with the diff; the merge-order list names the other open pull request on this folder.

Overlap check: read SchurWeyl, LieHighestWeight, TensorProductCombinatorics; only TensorProductCombinatorics shares objects with Layer 6A: the diagonal-overgroup classification and restrictions are owned here and consumed by its §2.7 (whose text on `main` still calls them gaps of ClassicalGroups, a matter for that roadmap). The other open pull request that changes this roadmap conflicts with this one only in another folder.

Source independence: changed passages only; 7 passages compared (six headings with the moved sentence, five *Needs:* paragraphs) with 0 sources, since they cite none and are the roadmap's own bookkeeping; no layer added, removed or reordered, so contents not compared; largest share of the README's locators: Molev (2002); independent.

Research link: Layer 6A supplies the subgroup and restriction comparison that TensorProductCombinatorics §2.7 combines with Knutson–Tao hive counts; the Gelfand–Tsetlin layers state the bases surveyed by Molev (2002). Rests on the README's References and on TensorProductCombinatorics' README.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
