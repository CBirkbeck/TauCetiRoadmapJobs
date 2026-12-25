# Review of ClassicalGroups (pull request #4629 at ff00df2)
Folder: `TauCetiRoadmap/RepresentationTheory/ClassicalGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 38 changed lines since `b25317f`. The change cuts Layer 6A into §§6A.1–6A.6 and moves the connectedness of `GLₙ(ℂ)` and `SLₙ(ℂ)` into §6A.2, ahead of §6A.3, which uses it; the statements and Checks of the six sections, their *Needs:* lines as the project's tools read them, the supplier citations, the library names, the dependency and section checks and the elaboration of `Suggested.lean` (unchanged) were checked, and the previous review's one remark on the changed text is repaired. Accepted, with no finding. There is one small correction, on inherited words of a *Needs:* line, and two format notes; nothing is left for a human to decide.

## C01 — Untouched text: in the *Needs:* paragraph of §6A.6 (README line 1890), "SemisimpleAlgebras Layers 1/3" is read as Layer 1 alone, so the density theorem the section uses is not among its recorded needs.

§6A.6 proves the external restriction to `H_det` irreducible "by Burnside's density theorem" and identifies the generated image with `End(V)⊗End(W)`, which is SemisimpleAlgebras Layer 3 (§3.1). Read with the repository's goal tools, the section's supplier edges are SemisimpleAlgebras §§1.1–1.3 only; with the words changed to "SemisimpleAlgebras Layers 1 and 3" (tried on a trial copy) the edges to §§3.1 and 3.2 appear as well. The words are `main`'s, where the unsectioned layer had the same reading, so this pull request loses nothing; but §6A.6 can now be scheduled alone, and it would be scheduled without its density input. Writing "SemisimpleAlgebras Layers 1 and 3" repairs it, here or in a separate pull request.

## N01 — The *Needs:* line of §6A.2 (line 1678) writes `SpecialLinearGroup.diagonal_transvection_induction'` without its namespace.

The Mathlib name is `Matrix.SpecialLinearGroup.diagonal_transvection_induction'` (`Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`).

## N02 — Three bold labels no longer fit the headings above them.

The labels opening §6A.1 (line 1619) and §6A.6 (line 1835) repeat their new headings word for word, and the label opening §6A.4, "Category and complete classification" (line 1721), names a classification that now stands in §6A.5. The two repeated labels could go and the third could read "The analytic category".

## Verified sound

Earlier remarks, against this head. C01 of the previous review (§6A.3's *Needs:* line omitted the algebraic-group dictionary): repaired, the line now reads "for regularity of the coordinate maps, ReductiveGroups Layers 0–3" (lines 1709–1710). Its C02 and C03 (untouched text: three Tau Ceti character theorems and a file path absent at the pin): the names and the path no longer occur in the README, which took `main`'s text for those lines. Its N01 and N02: not taken up, written again above.

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| §6A.1 Checks: diagonal map, `r`, scalar map | n = 0, 1, 2; T=[[1,1],[0,1]], D=diag(2,1) | TD=[[2,1],[0,1]], DT=[[2,2],[0,1]]; r(D,I)=2, r(I,D)=1/2, r(2I,I)=4; n=1: (3,2/3)↦(2,3) | hold | none |
| §6A.2: `GLₙ(ℂ)`, `SLₙ(ℂ)` connected (moved sentence) | n = 0, 1, 2; ℝ as negative control | n=0: both trivial; n=1: `ℂˣ` connected, `SL₁={1}`; n=2: `t↦[[1,t],[0,1]]` joins T to I; `GL₂(ℝ)` has 2 components | holds over ℂ | none |
| §6A.2 route inputs at the pin | the two induction lemmas | GL lemma: hypothesis `det M ≠ 0`; SL lemma: `[Nontrivial ι]`, so n ≤ 1 is treated directly (trivial group) | route sound | N01 |
| §6A.3: H connected iff N connected | `H_det`, `H_sc`, `H_sc ∩ H_det`, n=2 | N = `SL₂` connected / `ℂˣI` connected / `{±I}` not; agrees with §6A.5 "NOT connected when n≥2" | consistent; uses §6A.2 | none |
| §6A.3 transported product | a=I, h=D, b=T, k=I | `DTD⁻¹` = [[2,2],[0,1]]·diag(1/2,1) = [[1,2],[0,1]] / Check: [[1,2],[0,1]] | holds | none |
| §6A.3: `N_P(Δ)=H_sc` | (a,b), c=b⁻¹a | `aga⁻¹=bgb⁻¹` for all g iff c central iff (a,b)=(λb,b) | holds | none |
| §6A.4 Checks on real directions | `(I,0)` in `H_det`; `(iI,0)` in `r⁻¹(S¹)`; n=2 | ratio `e^{2t}`, `e²≠1` at t=1; ratio `e^{2it}`, modulus 1; times i: `e^{-2}<1` | hold | none |
| §6A.5 four subalgebras; `connected_complex_overgroup` | n = 0, 1, 2 | ideals of `gl₂`: 0, ℂI, `sl₂`, `gl₂`; dims 4, 5, 7, 8 = n², n²+1, 2n²−1, 2n²; n=1: `H_det=Δ`, `H_sc=P`; `(λI,I)∈H_det` iff λ²=1 | holds | none |
| §6A.5 *Needs:* item `TauCeti.slIdeal_le_or_le_center` | hypothesis at the pin | `(2 : K) ≠ 0`; true over ℂ | usable as cited | none |
| §6A.6 Checks | rank-one weights a=−1, b=2 | (3,2): 3⁻¹·2²=4/3; (3,3): 3; image of (g,u)=(3,2) is (6,3): 6⁻¹·3²=3/2 | hold | none |
| Order of §§6A.1–6A.6 as the goal tools read it | *Needs:* edges at this head | 6A.2→Layer 0; 6A.3→6A.1, 6A.2; 6A.4→6A.1; 6A.5→6A.1–6A.4; 6A.6→6A.1, Layer 3 | no forward edge, none lost within the roadmap | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6A.1 | ReductiveGroups Layers 0–3 | yes, at this head | yes: functor of points and Hopf-ideal dictionary, closed subgroups, kernels, quotients, components | edges read to all four layers |
| §6A.3 | ReductiveGroups Layers 0–3 | yes, at this head | yes: regular maps and closed algebraic subgroups | added by this head |
| §6A.4 | LieGroups Layers 0–2 | yes, on main | yes: one-parameter subgroups, Lie algebra of a closed subgroup | citation unchanged |
| §6A.5 | LieGroups Layers 0–4 | yes, on main | yes: integral subgroups and their uniqueness | citation unchanged |
| §6A.5 | ReductiveGroups Layers 0–3 | yes, at this head | yes: coordinate dictionary, kernels, components | citation unchanged |
| §6A.6 | SemisimpleAlgebras Layers 1/3 | yes, on main (§1.1 Schur, §3.1 density) | yes | Layer 3 edge not read: C01 |

- Downstream use: `DiagonalOvergroups.connected_complex_overgroup`, 6 clauses: G, P → Mathlib `Matrix.GeneralLinearGroup`; Δ, `H_sc`, `H_det` → §6A.1; closed → Mathlib topology on units; connected → §§6A.2–6A.3; complex closure → §6A.4; the four-way conclusion → §6A.5.
- Record: against the README at `b25317f` no layer, item, Check or heading is removed and no layer id changes; the one deleted sentence is §6A.2 word for word; six headings added; `Suggested.lean` and the family index equal `main`'s. No roadmap in the tree cites a section id of this roadmap's Layer 6A.
- Library declarations opened at the pin (3 named in changed lines): `Matrix.diagonal_transvection_induction_of_det_ne_zero` (`Mathlib/LinearAlgebra/Matrix/Transvection.lean`), `Matrix.SpecialLinearGroup.diagonal_transvection_induction'` (`Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`), `TauCeti.slIdeal_le_or_le_center` (`TauCeti/Algebra/Lie/GeneralLinear/Radical.lean`).
- Cross-roadmap citations resolved: 6 (table) and TensorProductCombinatorics §2.7 (exists on main).
- Source locators checked: 0. Layer 6A cites no source, none of the seeded sample falls in the changed passages, and the README flags no locator as unverified.
- Automatic checks: all passed. Dependency check: `depcheck: 125 roadmaps, 564 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. Changes outside the folder all lie in folders named as the pull request's own.
- Elaboration of `Suggested.lean`: 25 `declaration uses sorry` warnings, nothing else. The file equals `main`'s, so the one-tactic probe and the signature comparison had nothing new to test.
- Pull request text: "RepresentationTheory/ClassicalGroups: 6A → 6" and "Text is moved, not rewritten, except the *Needs:* paragraphs" agree with the diff; the merge-order block names the other open pull request on this folder.
- Filed text: none found.

Overlap check: read SchurWeyl, LieHighestWeight, TensorProductCombinatorics; only TensorProductCombinatorics shares objects with Layer 6A: the diagonal-overgroup classification and restrictions are owned here and consumed by its §2.7. Of the two other open pull requests that change this roadmap, one merges cleanly with this head and the other conflicts in other folders and is named in the merge-order block.

Source independence: changed passages only; 7 passages compared (six headings with the moved sentence, five *Needs:* paragraphs) with 0 sources, since they cite none and are the roadmap's own bookkeeping; no layer added, removed or reordered, so contents not compared; largest share of the README's locators: Molev (2002); independent.

Research link: Layer 6A supplies the subgroup and restriction comparison that TensorProductCombinatorics §2.7 combines with hive counts; the Gelfand–Tsetlin layers state the bases surveyed by Molev (2002). Rests on the README's References and on TensorProductCombinatorics' README.

Scope: mainstream mathematics — the change adds no target and no source (a division of one layer into sections). The roadmap's headlines are the classical highest-weight, character and branching theorems of Fulton–Harris (Springer GTM 129, 1991) and Molev's survey (Handbook of Algebra, Elsevier; the arXiv copy read says so); venues as the README's References give them, Molev's from its first page.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the worker's fingerprint report could not be made at this head, so they were not compared.

## Source issues

- none

## For the human reviewers

- none
